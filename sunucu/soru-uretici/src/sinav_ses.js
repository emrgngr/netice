// Netice Sınav stüdyo ses (POST /sinav/ses): podcast satırlarını ElevenLabs ile seslendirir.
//
// İstek: {"episode": "<bölüm kimliği>", "lines": [{"host": "A"|"B", "text": "…"}], "lang": "tr"}
// Cevap: {"audio": ["<base64 mp3>", …], "used": n, "limit": m}  (satır sırasıyla)
//
// Kota: cihaz başına ayda en fazla N farklı not podcasti (ücretsiz 2, Pro 10,
// Pro + YZ 30); aynı bölümün diğer satırları aynı hakla gelir. Uygulamadaki
// konuların podcastleri ("konu:" ile başlayan bölümler) herkes için aynıdır,
// sesleri süresiz saklanır ve Pro'da sınırsızdır. Herkes için aylık
// karakter üst sınırı (SES_MONTHLY_CHARS) ElevenLabs kredisini korur. Aynı satır
// 30 gün KV'de saklanır; tekrar istenirse ElevenLabs'a gidilmez, kotadan düşülmez.
//
// Gizli değer ELEVENLABS_API_KEY, Actions tarafından "wrangler secret put" ile eklenir.

export class SesError extends Error {
  constructor(code, message, status = 400) {
    super(message);
    this.code = code;
    this.status = status;
  }
}

export const SES_LIMITS = { maxLines: 24, maxLine: 900, maxBatchChars: 6000 };

/** Plana göre aylık stüdyo podcast hakkı. */
export function sesEpisodeLimit(env, plan) {
  if (plan === "pro_yz") return Number(env.SES_PRO_YZ_LIMIT) || 30;
  if (plan === "pro") return Number(env.SES_PRO_LIMIT) || 10;
  return Number(env.SES_FREE_LIMIT) || 2;
}

export function parseSesRequest(body) {
  if (!body || typeof body !== "object") throw new SesError("bad_request", "JSON body expected");
  const episode = typeof body.episode === "string" ? body.episode.trim().slice(0, 200) : "";
  if (!episode) throw new SesError("bad_request", "episode is required");
  const raw = Array.isArray(body.lines) ? body.lines : [];
  if (!raw.length || raw.length > SES_LIMITS.maxLines) throw new SesError("bad_request", `1-${SES_LIMITS.maxLines} lines expected`);
  const lines = raw.map((l) => ({
    host: l?.host === "B" ? "B" : "A",
    text: typeof l?.text === "string" ? l.text.replace(/\s+/g, " ").trim().slice(0, SES_LIMITS.maxLine) : "",
  }));
  if (lines.some((l) => !l.text)) throw new SesError("bad_request", "Empty line");
  const chars = lines.reduce((n, l) => n + l.text.length, 0);
  if (chars > SES_LIMITS.maxBatchChars) throw new SesError("too_long", "Too much text in one request");
  const lang = /^[a-z]{2}$/.test(body.lang || "") ? body.lang : "tr";
  return { episode, lines, lang, chars };
}

/** Sesler: SES_VOICE_A (öğretmen) ve SES_VOICE_B (öğrenci); yoksa hazır sesler. */
export function sesVoices(env) {
  return {
    A: env.SES_VOICE_A || "JBFqnCBsd6RMkjVDRZzb", // George
    B: env.SES_VOICE_B || "EXAVITQu4vr4xnSDxMaL", // Sarah
  };
}

async function sha(text) {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return [...new Uint8Array(d)].map((b) => b.toString(16).padStart(2, "0")).join("").slice(0, 40);
}

function toBase64(buf) {
  const bytes = new Uint8Array(buf);
  let s = "";
  for (let i = 0; i < bytes.length; i += 0x8000) s += String.fromCharCode(...bytes.subarray(i, i + 0x8000));
  return btoa(s);
}

/** Tek satırı seslendirir (önce/sonraki metin tonlamayı doğal yapar). */
export async function elevenTts(env, { voice, text, previous, next, lang, fetcher = fetch }) {
  const model = env.SES_MODEL || "eleven_multilingual_v2";
  const body = {
    text,
    model_id: model,
    voice_settings: { stability: 0.45, similarity_boost: 0.8, style: 0.15, use_speaker_boost: true },
    ...(previous ? { previous_text: previous } : {}),
    ...(next ? { next_text: next } : {}),
    ...(model.includes("flash") || model.includes("turbo") ? { language_code: lang } : {}),
  };
  for (let attempt = 0; attempt < 3; attempt++) {
    const r = await fetcher(`https://api.elevenlabs.io/v1/text-to-speech/${voice}?output_format=mp3_44100_64`, {
      method: "POST",
      headers: { "xi-api-key": env.ELEVENLABS_API_KEY, "content-type": "application/json", accept: "audio/mpeg" },
      body: JSON.stringify(body),
    });
    if (r.ok) return await r.arrayBuffer();
    if (r.status === 429 || r.status >= 500) {
      await new Promise((res) => setTimeout(res, 800 * (attempt + 1)));
      continue;
    }
    const msg = await r.text().catch(() => "");
    console.error("elevenlabs", r.status, msg.slice(0, 300));
    if (r.status === 401 || /quota|credits/i.test(msg)) throw new SesError("busy", "Voice service quota reached", 503);
    throw new SesError("upstream", "Voice service error", 502);
  }
  throw new SesError("busy", "Voice service is busy", 503);
}

/**
 * /sinav/ses isteğini işler. [deps] testlerde KV sayaçları ve ElevenLabs yerine sahte işlevler verir.
 * Dönüş: {status, body}.
 */
export async function handleSesRequest(req, { env, kv, device, plan, month, fetcher, readCount, addCount }) {
  const voices = sesVoices(env);
  const limit = sesEpisodeLimit(env, plan);
  const epKey = `sse:${device}:${month}:${await sha(req.episode)}`;
  const countKey = `ssn:${device}:${month}`;
  const charKey = `ssc:${month}`;
  const shared = req.episode.startsWith("konu:");
  const unlimited = shared && plan !== "free" && plan;
  const known = unlimited ? "1" : kv ? await kv.get(epKey) : null;
  const used = await readCount(kv, countKey);
  if (!known && used >= limit) return { status: 429, body: { error: "quota", message: "Monthly studio voice limit reached", used, limit } };

  // Önbellekteki satırlar ücretsiz; kalanlar seslendirilir.
  const keys = await Promise.all(req.lines.map((l) => sha(`${voices[l.host]}|${env.SES_MODEL || ""}|${l.text}`)));
  const cached = kv ? await Promise.all(keys.map((k) => kv.get(`ssa:${k}`, { type: "arrayBuffer" }))) : keys.map(() => null);
  const newChars = req.lines.reduce((n, l, i) => n + (cached[i] ? 0 : l.text.length), 0);
  const usedChars = await readCount(kv, charKey);
  const capChars = Number(env.SES_MONTHLY_CHARS) || 300000;
  if (newChars > 0 && usedChars + newChars > capChars) return { status: 429, body: { error: "busy", message: "Monthly voice budget reached" } };

  const audio = [];
  for (let i = 0; i < req.lines.length; i++) {
    let buf = cached[i];
    if (!buf) {
      const l = req.lines[i];
      buf = await elevenTts(env, {
        voice: voices[l.host],
        text: l.text,
        previous: i > 0 && req.lines[i - 1].host === l.host ? req.lines[i - 1].text : "",
        next: i + 1 < req.lines.length && req.lines[i + 1].host === l.host ? req.lines[i + 1].text : "",
        lang: req.lang,
        fetcher,
      });
      if (kv) await kv.put(`ssa:${keys[i]}`, buf, shared ? {} : { expirationTtl: 30 * 24 * 3600 });
    }
    audio.push(toBase64(buf));
  }
  const ops = [];
  if (!known) {
    if (kv) ops.push(kv.put(epKey, "1", { expirationTtl: 40 * 24 * 3600 }));
    ops.push(addCount(kv, countKey, 1, 40 * 24 * 3600));
  }
  if (newChars > 0) ops.push(addCount(kv, charKey, newChars, 40 * 24 * 3600));
  await Promise.all(ops);
  return { status: 200, body: { audio, used: known ? used : used + 1, limit } };
}
