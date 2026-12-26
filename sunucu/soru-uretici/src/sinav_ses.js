// Netice Sınav stüdyo ses (POST /sinav/ses): podcast satırlarını profesyonel seslerle seslendirir.
//
// İstek: {"episode": "<bölüm kimliği>", "lines": [{"host": "A"|"B", "text": "…"}], "lang": "tr",
//         "voices": {"A": "<katalog anahtarı>", "B": "<katalog anahtarı>"}}
// Cevap: {"audio": ["<base64 mp3>", …], "used": n, "limit": m, "engine": "eleven"|"google"}
//
// İki motor:
//  - "eleven" (ElevenLabs, Türkçe anadili sesler): uygulamadaki konuların podcastleri ("konu:").
//    Sesler herkes için aynıdır, KV'de süresiz saklanır; Pro'da sınırsız.
//  - "google" (Google Chirp 3 HD, 30 ses, 15 dil): kişinin kendi notlarından podcastler ("not:").
//    GOOGLE_TTS_KEY yoksa bu bölümler de ElevenLabs ile seslendirilir.
//
// Hak: ücretsiz sürümde cihaz başına BİR KEZ deneme podcasti; Pro'da ayda 10, Pro + YZ'de 30
// not podcasti. Aynı bölümün diğer satırları aynı hakla gelir. Her motorun herkes için aylık
// karakter üst sınırı (SES_MONTHLY_CHARS, SES_GOOGLE_MONTHLY_CHARS) faturayı korur. Aynı satır
// KV'de saklanır; tekrar istenirse sağlayıcıya gidilmez, kotadan düşülmez.
//
// GET /sinav/ses/ornek?v=<anahtar>&lang=tr: sesin kısa tanıtım cümlesi (mp3, süresiz önbellek).
//
// Gizli değerler ELEVENLABS_API_KEY ve GOOGLE_TTS_KEY, Actions tarafından "wrangler secret put" ile eklenir.

export class SesError extends Error {
  constructor(code, message, status = 400) {
    super(message);
    this.code = code;
    this.status = status;
  }
}

export const SES_LIMITS = { maxLines: 24, maxLine: 900, maxBatchChars: 6000 };

/**
 * Ses kataloğu. Anahtarlar uygulamadaki listeyle aynıdır (sinav/lib/core/studio_voice.dart).
 * ElevenLabs: hesaba eklenmiş Türkçe anadili sesler + çok dilli hazır sesler.
 * Google: Chirp 3 HD'nin 30 sesi; dil koduyla birleşir (tr-TR-Chirp3-HD-Kore).
 */
export const ELEVEN_VOICES = {
  // Türkçe anadili (kadın)
  eda: "mBUB5zYuPwfVE6DTcEjf",
  fusun: "cbqdgvVi3C6sgxIWpqIh",
  gonul: "xsGHrtxT5AdDzYXTQT0d",
  meloxia: "axtmxCPnqPghs9C5SjJ8",
  // Türkçe anadili (erkek)
  adam: "J17lijyP1BHYcM7ld0Rg",
  adilcan: "RXCCWbOxP7Hisa63Xsv5",
  doga: "ctoYieZ4J7WwcdhujpMq",
  mustafa: "fg8pljYEn5ahwjyOQaro",
  kadir: "j82ax9yhzfYwq9lDvRWL",
  seyfullah: "mF7tIc9VLrznhGooGjaT",
  serin: "slwjSpcKF6oy5Uc2pyud",
  mert: "01p4omegjS2n3rSDCM5u",
  // Çok dilli hazır sesler
  alice: "Xb7hH8MSUJpSbSDYk0k2",
  matilda: "XrExE9yKIg1WjnnlVkGX",
  sarah: "EXAVITQu4vr4xnSDxMaL",
  bella: "hpp4J3VqNfWAUOO0d1Us",
  george: "JBFqnCBsd6RMkjVDRZzb",
  daniel: "onwK4e9ZLuTAKqWW03F9",
  brian: "nPczCjzI2devNBz1zQrb",
};

export const GOOGLE_VOICES = [
  "Achernar", "Aoede", "Autonoe", "Callirrhoe", "Despina", "Erinome", "Gacrux", "Kore", "Laomedeia", "Leda",
  "Pulcherrima", "Sulafat", "Vindemiatrix", "Zephyr",
  "Achird", "Algenib", "Algieba", "Alnilam", "Charon", "Enceladus", "Fenrir", "Iapetus", "Orus", "Puck",
  "Rasalgethi", "Sadachbia", "Sadaltager", "Schedar", "Umbriel", "Zubenelgenubi",
].reduce((m, n) => ((m[`g_${n.toLowerCase()}`] = n), m), {});

export const DEFAULT_VOICES = {
  eleven: { A: "adam", B: "eda" },
  google: { A: "g_charon", B: "g_kore" },
};

/** Uygulama dili → Google dil kodu (Azerbaycancada Chirp 3 HD yok, Türkçe ses okur). */
export const GOOGLE_LOCALES = {
  tr: "tr-TR", en: "en-US", de: "de-DE", fr: "fr-FR", es: "es-ES", it: "it-IT", pt: "pt-BR", ru: "ru-RU",
  ar: "ar-XA", zh: "cmn-CN", ja: "ja-JP", ko: "ko-KR", hi: "hi-IN", id: "id-ID", az: "tr-TR",
};

/** Plana göre aylık not podcasti hakkı (ücretsizde ömür boyu deneme sayısı). */
export function sesEpisodeLimit(env, plan) {
  if (plan === "pro_yz") return Number(env.SES_PRO_YZ_LIMIT) || 30;
  if (plan === "pro") return Number(env.SES_PRO_LIMIT) || 10;
  return Number(env.SES_FREE_TRIAL) || 1;
}

/** Bölüm hangi motorla seslendirilir. */
export function sesEngine(env, episode) {
  if (episode.startsWith("konu:")) return env.ELEVENLABS_API_KEY ? "eleven" : env.GOOGLE_TTS_KEY ? "google" : null;
  return env.GOOGLE_TTS_KEY ? "google" : env.ELEVENLABS_API_KEY ? "eleven" : null;
}

function pickVoice(engine, key, host) {
  const table = engine === "eleven" ? ELEVEN_VOICES : GOOGLE_VOICES;
  if (key && table[key]) return key;
  // Eski sürümler ses göndermez: varsayılan.
  return DEFAULT_VOICES[engine][host];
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
  const v = body.voices && typeof body.voices === "object" ? body.voices : {};
  const voices = { A: typeof v.A === "string" ? v.A.slice(0, 40) : "", B: typeof v.B === "string" ? v.B.slice(0, 40) : "" };
  const rate = Number(body.rate);
  return { episode, lines, lang, chars, voices, rate: rate >= 0.7 && rate <= 1.4 ? Math.round(rate * 100) / 100 : 1 };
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

function fromBase64(b64) {
  const s = atob(b64);
  const out = new Uint8Array(s.length);
  for (let i = 0; i < s.length; i++) out[i] = s.charCodeAt(i);
  return out.buffer;
}

/** Tek satırı ElevenLabs ile seslendirir (önce/sonraki metin tonlamayı doğal yapar). */
export async function elevenTts(env, { voice, text, previous, next, lang, rate = 1, fetcher = fetch }) {
  const model = env.SES_MODEL || "eleven_multilingual_v2";
  const body = {
    text,
    model_id: model,
    voice_settings: { stability: 0.5, similarity_boost: 0.8, style: 0.2, use_speaker_boost: true, ...(rate !== 1 ? { speed: rate } : {}) },
    ...(previous ? { previous_text: previous } : {}),
    ...(next ? { next_text: next } : {}),
    ...(model.includes("flash") || model.includes("turbo") ? { language_code: lang } : {}),
  };
  const fmt = env.SES_FORMAT || "mp3_44100_128";
  for (let attempt = 0; attempt < 3; attempt++) {
    const r = await fetcher(`https://api.elevenlabs.io/v1/text-to-speech/${voice}?output_format=${fmt}`, {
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

/** Tek satırı Google Chirp 3 HD ile seslendirir (mp3). */
export async function googleTts(env, { voice, text, lang, rate = 1, fetcher = fetch }) {
  const loc = GOOGLE_LOCALES[lang] || "tr-TR";
  const body = {
    input: { text },
    voice: { languageCode: loc, name: `${loc}-Chirp3-HD-${voice}` },
    audioConfig: { audioEncoding: "MP3", ...(rate !== 1 ? { speakingRate: rate } : {}) },
  };
  for (let attempt = 0; attempt < 3; attempt++) {
    const r = await fetcher("https://texttospeech.googleapis.com/v1/text:synthesize", {
      method: "POST",
      headers: { "x-goog-api-key": env.GOOGLE_TTS_KEY, "content-type": "application/json" },
      body: JSON.stringify(body),
    });
    if (r.ok) {
      const m = await r.json();
      if (!m?.audioContent) throw new SesError("upstream", "Voice service error", 502);
      return fromBase64(m.audioContent);
    }
    if (r.status === 429 || r.status >= 500) {
      await new Promise((res) => setTimeout(res, 800 * (attempt + 1)));
      continue;
    }
    const msg = await r.text().catch(() => "");
    console.error("google-tts", r.status, msg.slice(0, 300));
    if (r.status === 403 && /billing|quota/i.test(msg)) throw new SesError("busy", "Voice service quota reached", 503);
    throw new SesError("upstream", "Voice service error", 502);
  }
  throw new SesError("busy", "Voice service is busy", 503);
}

/** Motor + ses anahtarı → seslendiren işlev ve önbellek kimliği. */
function speaker(env, engine, key, host, fetcher) {
  if (engine === "eleven") {
    const id = ELEVEN_VOICES[key];
    return { cacheId: `e|${id}|${env.SES_MODEL || ""}|${env.SES_FORMAT || "128"}`, run: (o) => elevenTts(env, { ...o, voice: id, fetcher }) };
  }
  const name = GOOGLE_VOICES[key];
  return { cacheId: `g|${name}`, run: (o) => googleTts(env, { ...o, voice: name, fetcher }) };
}

/**
 * /sinav/ses isteğini işler. [deps] testlerde KV sayaçları ve sağlayıcılar yerine sahte işlevler verir.
 * Dönüş: {status, body}.
 */
export async function handleSesRequest(req, { env, kv, device, plan, month, fetcher, readCount, addCount }) {
  const engine = sesEngine(env, req.episode);
  if (!engine) return { status: 503, body: { error: "not_configured", message: "Voice service is not configured yet" } };
  const voices = { A: pickVoice(engine, req.voices?.A, "A"), B: pickVoice(engine, req.voices?.B, "B") };
  // "deneme": kartsız Pro denemesi; stüdyo ses maliyetli olduğu için ücretsiz sayılır.
  const isFree = !plan || plan === "free" || plan === "deneme";
  const limit = sesEpisodeLimit(env, plan);
  const shared = req.episode.startsWith("konu:");
  const unlimited = shared && !isFree;
  // Ücretsizde hak ömür boyu (ay yok); Pro'da aylık.
  const period = isFree ? "deneme" : month;
  const epKey = `sse:${device}:${period}:${await sha(req.episode)}`;
  const countKey = isFree ? `ssf:${device}` : `ssn:${device}:${month}`;
  const known = unlimited ? "1" : kv ? await kv.get(epKey) : null;
  const used = await readCount(kv, countKey);
  if (!known && used >= limit) {
    return { status: 429, body: { error: isFree ? "trial" : "quota", message: "Studio voice limit reached", used, limit, engine } };
  }

  const sp = { A: speaker(env, engine, voices.A, "A", fetcher), B: speaker(env, engine, voices.B, "B", fetcher) };
  const lang = engine === "google" ? req.lang : "tr";
  const tag = `${lang}|${req.rate}`;
  // Önbellekteki satırlar ücretsiz; kalanlar seslendirilir.
  const keys = await Promise.all(req.lines.map((l) => sha(`${sp[l.host].cacheId}|${tag}|${l.text}`)));
  const cached = kv ? await Promise.all(keys.map((k) => kv.get(`ssa:${k}`, { type: "arrayBuffer" }))) : keys.map(() => null);
  const newChars = req.lines.reduce((n, l, i) => n + (cached[i] ? 0 : l.text.length), 0);
  const charKey = engine === "google" ? `ssg:${month}` : `ssc:${month}`;
  const usedChars = await readCount(kv, charKey);
  const capChars = engine === "google" ? Number(env.SES_GOOGLE_MONTHLY_CHARS) || 3000000 : Number(env.SES_MONTHLY_CHARS) || 300000;
  if (newChars > 0 && usedChars + newChars > capChars) return { status: 429, body: { error: "busy", message: "Monthly voice budget reached", engine } };

  const audio = [];
  for (let i = 0; i < req.lines.length; i++) {
    let buf = cached[i];
    if (!buf) {
      const l = req.lines[i];
      buf = await sp[l.host].run({
        text: l.text,
        previous: i > 0 && req.lines[i - 1].host === l.host ? req.lines[i - 1].text : "",
        next: i + 1 < req.lines.length && req.lines[i + 1].host === l.host ? req.lines[i + 1].text : "",
        lang,
        rate: req.rate,
      });
      if (kv) await kv.put(`ssa:${keys[i]}`, buf, shared ? {} : { expirationTtl: 30 * 24 * 3600 });
    }
    audio.push(toBase64(buf));
  }
  const ops = [];
  if (!known) {
    if (kv) ops.push(kv.put(epKey, "1", isFree ? {} : { expirationTtl: 40 * 24 * 3600 }));
    ops.push(addCount(kv, countKey, 1, isFree ? 0 : 40 * 24 * 3600));
  }
  if (newChars > 0) ops.push(addCount(kv, charKey, newChars, 40 * 24 * 3600));
  await Promise.all(ops);
  return { status: 200, body: { audio, used: known ? used : used + 1, limit, engine } };
}

/** Sesi tanıtan kısa cümle (her dilde). */
export const SAMPLE_TEXT = {
  tr: "Merhaba! Ben Netice Sınav'ın stüdyo sesiyim. Konuları seninle birlikte, adım adım konuşarak çalışalım.",
  en: "Hi! I'm a Netice Sınav studio voice. Let's go through your topics together, step by step.",
  de: "Hallo! Ich bin eine Studiostimme von Netice Sınav. Lass uns deine Themen Schritt für Schritt gemeinsam durchgehen.",
  fr: "Bonjour ! Je suis une voix studio de Netice Sınav. Révisons ensemble tes sujets, étape par étape.",
  es: "¡Hola! Soy una voz de estudio de Netice Sınav. Repasemos juntos tus temas, paso a paso.",
  it: "Ciao! Sono una voce da studio di Netice Sınav. Ripassiamo insieme i tuoi argomenti, passo dopo passo.",
  pt: "Olá! Sou uma voz de estúdio do Netice Sınav. Vamos revisar seus temas juntos, passo a passo.",
  ru: "Привет! Я студийный голос Netice Sınav. Давай разберём твои темы вместе, шаг за шагом.",
  ar: "مرحبًا! أنا صوت الاستوديو في Netice Sınav. لنراجع موضوعاتك معًا خطوة بخطوة.",
  zh: "你好！我是 Netice Sınav 的录音室声音。让我们一起一步一步复习你的知识点。",
  ja: "こんにちは！Netice Sınav のスタジオボイスです。一緒に一歩ずつ学習を進めましょう。",
  ko: "안녕하세요! Netice Sınav의 스튜디오 음성입니다. 함께 한 단계씩 공부해 봐요.",
  hi: "नमस्ते! मैं Netice Sınav की स्टूडियो आवाज़ हूँ। आइए, आपके विषयों को साथ मिलकर कदम दर कदम दोहराएँ।",
  id: "Halo! Saya suara studio Netice Sınav. Mari kita pelajari topikmu bersama, langkah demi langkah.",
  az: "Salam! Mən Netice Sınav-ın studiya səsiyəm. Mövzuları birlikdə, addım-addım öyrənək.",
};

/**
 * GET /sinav/ses/ornek: sesin örnek cümlesi. Her ses + dil bir kez üretilir, süresiz saklanır.
 * Dönüş: {status, body: ArrayBuffer | {error}}.
 */
export async function handleSesOrnek({ key, lang }, { env, kv, month, fetcher, readCount, addCount }) {
  const engine = ELEVEN_VOICES[key] ? "eleven" : GOOGLE_VOICES[key] ? "google" : null;
  if (!engine) return { status: 404, body: { error: "not_found", message: "Unknown voice" } };
  if (engine === "eleven" && !env.ELEVENLABS_API_KEY) return { status: 503, body: { error: "not_configured" } };
  if (engine === "google" && !env.GOOGLE_TTS_KEY) return { status: 503, body: { error: "not_configured" } };
  // ElevenLabs Türkçe sesleri örneği Türkçe okur; Google sesi istenen dilde.
  const l = engine === "eleven" ? "tr" : SAMPLE_TEXT[lang] ? lang : "tr";
  const ck = `sso:${key}:${l}`;
  const hit = kv ? await kv.get(ck, { type: "arrayBuffer" }) : null;
  if (hit) return { status: 200, body: hit };
  const text = SAMPLE_TEXT[l];
  const charKey = engine === "google" ? `ssg:${month}` : `ssc:${month}`;
  const cap = engine === "google" ? Number(env.SES_GOOGLE_MONTHLY_CHARS) || 3000000 : Number(env.SES_MONTHLY_CHARS) || 300000;
  if ((await readCount(kv, charKey)) + text.length > cap) return { status: 429, body: { error: "busy" } };
  const buf = await speaker(env, engine, key, "A", fetcher).run({ text, lang: l, rate: 1 });
  if (kv) await kv.put(ck, buf);
  await addCount(kv, charKey, text.length, 40 * 24 * 3600);
  return { status: 200, body: buf };
}
