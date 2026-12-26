// Netice soru üretici — Cloudflare Worker.
//
// Uygulama ders notunu (metin + görseller) POST /uret adresine gönderir;
// bu sunucu Claude API ile çoktan seçmeli soru önerileri üretir ve geri
// döndürür. Not ve sorular burada saklanmaz; yalnız kota sayaçları (cihaz
// kimliği, ay, adet) tutulur. Claude API anahtarı uygulamada değil, burada
// gizli değer (ANTHROPIC_API_KEY) olarak durur.

import Anthropic from "@anthropic-ai/sdk";
import {
  EXTRACT_PROMPT,
  RequestError,
  SYSTEM_PROMPT,
  buildContent,
  buildExtractContent,
  cleanExtract,
  cleanOutput,
  extractSchema,
  outputSchema,
  parseRequest,
  periods,
  quotaCost,
} from "./lib.js";
import { cleanNote, noteCost, parseNoteRequest, writeNote } from "./note.js";
import { SLIDES_PROMPT, buildSlidesContent, cleanSlides, slidesSchema } from "./slides.js";
import { SesError, handleSesOrnek, handleSesRequest, parseSesRequest } from "./sinav_ses.js";
import { SINAV_SYSTEM, SinavError, TUTANAK_SYSTEM, cleanSinav, parseSinavRequest, sinavCost, sinavModel, sinavPrompt, sinavSchema } from "./sinav.js";

const DEFAULT_APP_KEY = "netice-app-1";

// Maliyet: soru yazmak (ve çözüm gerektiren ayıklama) orta model, sunum ve
// cevaplı belgeden ayıklama en ucuz model ile yapılır. wrangler.toml'dan değişir.
const DEFAULT_MODEL = "claude-sonnet-5-5";
const DEFAULT_LIGHT_MODEL = "claude-haiku-5-5";
// Yanıt için üst sınır (yalnız yazılan kadar ücretlenir; 40 soruluk ayıklama sığsın diye yüksek).
const MAX_TOKENS = 32000;

/** İşe göre model: soru üretme MODEL, sunum ve ayıklama MODEL_LIGHT. */
export function pickModel(env, mode, req) {
  const main = env.MODEL || DEFAULT_MODEL;
  const light = env.MODEL_LIGHT || DEFAULT_LIGHT_MODEL;
  if (mode === "slides") return light;
  if (mode === "extract") return req?.solve ? main : light;
  return main;
}

/** Sunucu tarafı fallback yalnız Sonnet/Opus/Fable'da var; Haiku'da gönderilmez. */
const hasFallback = (model) => !/haiku/.test(model);

/** Aynı belge/ayar tekrar gönderilirse (ör. iki kez dokunma) Claude'a sormadan önceki yanıt. */
async function cacheKey(req) {
  const data = new TextEncoder().encode(JSON.stringify(req));
  const hash = await crypto.subtle.digest("SHA-256", data);
  return "c:" + [...new Uint8Array(hash)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });

const fail = (code, message, status) => json({ error: code, message }, status);

async function readCount(kv, key) {
  if (!kv) return 0;
  return Number(await kv.get(key)) || 0;
}

async function addCount(kv, key, n, ttlSeconds) {
  if (!kv || n <= 0) return;
  const v = (await readCount(kv, key)) + n;
  await kv.put(key, String(v), ttlSeconds ? { expirationTtl: ttlSeconds } : {});
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "GET" && url.pathname === "/") {
      return json({ ok: true, service: "netice-soru", model: pickModel(env, "generate", {}) });
    }
    if (request.method === "POST" && url.pathname === "/sinav") return handleSinav(request, env);
    if (request.method === "POST" && url.pathname === "/sinav/ses") return handleSes(request, env);
    if (request.method === "GET" && url.pathname === "/sinav/ses/ornek") return handleOrnek(url, env);
    if (request.method !== "POST" || url.pathname !== "/uret") return fail("not_found", "Not found", 404);

    if (request.headers.get("x-netice-app") !== (env.APP_KEY || DEFAULT_APP_KEY)) {
      return fail("forbidden", "Unknown client", 403);
    }
    const device = request.headers.get("x-netice-device") || "";
    if (!/^[A-Za-z0-9-]{8,64}$/.test(device)) return fail("bad_device", "Device id missing", 400);
    if (!env.ANTHROPIC_API_KEY) return fail("not_configured", "Service is not configured yet", 503);

    let req;
    try {
      const body = await request.json();
      req = body?.mode === "note" ? parseNoteRequest(body) : parseRequest(body);
    } catch (e) {
      if (e instanceof RequestError) return fail(e.code, e.message, e.status);
      return fail("bad_request", "Invalid JSON", 400);
    }

    // Kota: cihaz başına aylık, IP başına günlük, herkes için günlük üst sınır.
    const kv = env.KOTA;
    const { month, day } = periods();
    const ip = request.headers.get("cf-connecting-ip") || "unknown";
    const keys = {
      device: `d:${device}:${month}`,
      ip: `i:${ip}:${day}`,
      all: `g:${day}`,
      allMonth: `gm:${month}`,
    };
    const limits = {
      device: Number(env.MONTHLY_DEVICE_LIMIT) || 600,
      ip: Number(env.DAILY_IP_LIMIT) || 200,
      all: Number(env.DAILY_LIMIT) || 400,
      allMonth: Number(env.MONTHLY_LIMIT) || 4000,
    };

    // Önbellek: ayıklama ve sunumda aynı istek 7 gün içinde yeniden gelirse
    // Claude'a sorulmaz, kotadan da düşülmez. (Soru üretmede her seferinde yeni sorular istenir.)
    const cacheable = kv && (req.mode === "extract" || req.mode === "slides");
    const ck = cacheable ? await cacheKey(req) : null;
    if (ck) {
      const hit = await kv.get(ck);
      if (hit) {
        const usedNow = await readCount(kv, keys.device);
        return json({ ...JSON.parse(hit), cost: 0, used: usedNow, limit: limits.device, cached: true });
      }
    }

    const [usedDevice, usedIp, usedAll, usedAllMonth] = await Promise.all([
      readCount(kv, keys.device),
      readCount(kv, keys.ip),
      readCount(kv, keys.all),
      readCount(kv, keys.allMonth),
    ]);
    const need = req.mode === "note" ? noteCost(req) : quotaCost(req, req.count);
    if (usedDevice + need > limits.device) {
      return json({ error: "quota", message: "Monthly limit reached", used: usedDevice, limit: limits.device }, 429);
    }
    if (usedIp + need > limits.ip || usedAll + need > limits.all || usedAllMonth + need > limits.allMonth) {
      return fail("busy", "Daily limit reached, try again tomorrow", 429);
    }

    const client = new Anthropic({ apiKey: env.ANTHROPIC_API_KEY, maxRetries: 2, timeout: 280_000 });
    if (req.mode === "note") {
      return handleNote(client, env, req, { kv, keys, need, usedDevice, limit: limits.device, month });
    }
    const m = {
      extract: [EXTRACT_PROMPT, buildExtractContent, extractSchema, "low"],
      slides: [SLIDES_PROMPT, buildSlidesContent, slidesSchema, "medium"],
      generate: [SYSTEM_PROMPT, buildContent, outputSchema, "medium"],
    }[req.mode];
    // 20 soruya kadar uzun yanıt: akış (stream) ile alınır, zaman aşımı olmaz.
    const model = pickModel(env, req.mode, req);
    const ask = (simple) => {
      const params = {
        model,
        max_tokens: MAX_TOKENS,
        system: m[0],
        messages: [{ role: "user", content: m[1](req) }],
        output_config: {
          effort: simple ? "low" : m[3],
          format: { type: "json_schema", schema: m[2]() },
        },
      };
      if (simple || !hasFallback(model)) return client.messages.stream(params).finalMessage();
      // Yanlışlıkla reddedilen isteklerde başka modelle yeniden dener.
      return client.beta.messages
        .stream({ ...params, betas: ["server-side-fallback-2026-07-01"], fallbacks: "default" })
        .finalMessage();
    };
    let response;
    try {
      try {
        response = await ask(false);
      } catch (e) {
        // Sunum: hizmet hatasında (hız sınırı dışında) bir kez sade istekle yeniden dener.
        if (req.mode !== "slides" || e instanceof Anthropic.RateLimitError) throw e;
        console.error("slides first try failed", e?.status, String(e?.message || e));
        response = await ask(true);
      }
    } catch (e) {
      if (e instanceof Anthropic.RateLimitError) return fail("busy", "Service is busy, try again shortly", 503);
      if (e instanceof Anthropic.BadRequestError) {
        console.error("bad request", e.message);
        return fail("bad_request", "The note could not be processed", 400);
      }
      if (e instanceof Anthropic.APIError) {
        console.error("api error", e.status, e.message);
        return fail("upstream", "Question service error, try again", 502);
      }
      console.error("network", String(e));
      return fail("upstream", "Question service unreachable", 502);
    }

    if (response.stop_reason === "refusal") {
      return fail("refused", "No questions could be written from this note", 422);
    }
    const text = response.content
      .filter((b) => b.type === "text")
      .map((b) => b.text)
      .join("");
    let parsed;
    try {
      parsed = JSON.parse(text);
    } catch {
      console.error("unparsable output", response.stop_reason);
      return fail("incomplete", "The answer was incomplete, try fewer questions", 502);
    }
    const result =
      req.mode === "extract" ? cleanExtract(parsed, req) : req.mode === "slides" ? cleanSlides(parsed, req) : cleanOutput(parsed, req);
    const made = req.mode === "slides" ? result.slides.length : result.questions.length;
    if (req.mode === "slides" && made === 0) {
      return json({ error: "refused", message: result.problem || "No slides could be made from this document" }, 422);
    }

    const n = quotaCost(req, made);
    await Promise.all([
      addCount(kv, keys.device, n, 40 * 24 * 3600),
      addCount(kv, keys.ip, n, 2 * 24 * 3600),
      addCount(kv, keys.all, n, 2 * 24 * 3600),
      addCount(kv, keys.allMonth, n, 40 * 24 * 3600),
      ck ? kv.put(ck, JSON.stringify(result), { expirationTtl: 7 * 24 * 3600 }) : null,
    ]);
    console.log(JSON.stringify({ month, mode: req.mode, model, count: made, in: response.usage?.input_tokens, out: response.usage?.output_tokens }));

    return json({ ...result, cost: n, used: usedDevice + n, limit: limits.device });
  },
};

/** Yapay zekâyla sıfırdan ders notu (kaynakçalı). */
async function handleNote(client, env, req, { kv, keys, need, usedDevice, limit, month }) {
  const model = pickModel(env, "generate", req);
  let out;
  try {
    out = await writeNote(client, model, req, { hasFallback: hasFallback(model) });
  } catch (e) {
    if (e instanceof Anthropic.RateLimitError) return fail("busy", "Service is busy, try again shortly", 503);
    if (e instanceof Anthropic.BadRequestError) {
      console.error("note bad request", e.message);
      return fail("bad_request", "The note could not be written", 400);
    }
    console.error("note upstream", e?.status, String(e?.message || e));
    return fail("upstream", "Note service error, try again", 502);
  }
  const { response, sources, webOk } = out;
  if (response.stop_reason === "refusal") return fail("refused", "No note could be written on this topic", 422);
  let parsed;
  try {
    parsed = JSON.parse(response.content.filter((b) => b.type === "text").map((b) => b.text).join(""));
  } catch {
    return fail("incomplete", "The answer was incomplete, try a shorter note", 502);
  }
  const result = cleanNote(parsed, sources);
  if (!result.sections.length) return json({ error: "refused", message: result.problem || "No note could be written on this topic" }, 422);
  await Promise.all([
    addCount(kv, keys.device, need, 40 * 24 * 3600),
    addCount(kv, keys.ip, need, 2 * 24 * 3600),
    addCount(kv, keys.all, need, 2 * 24 * 3600),
    addCount(kv, keys.allMonth, need, 40 * 24 * 3600),
  ]);
  console.log(JSON.stringify({ month, mode: "note", model, web: webOk, sources: result.sources.length, out: response.usage?.output_tokens }));
  return json({ ...result, web: webOk, cost: need, used: usedDevice + need, limit });
}

/**
 * Netice Sınav asistanı: yanlışımı açıkla, çözüm yolu, fotoğraftan soru, haftalık plan.
 * Ayrı kota: cihaz başına aylık SINAV_DEVICE_LIMIT birim, IP başına günlük,
 * herkes için aylık SINAV_MONTHLY_LIMIT (maliyet emniyeti).
 */
/**
 * Plana göre aylık cihaz hakkı: free 60, pro 200, pro_yz 600 (uygulamadaki
 * SinavPro sabitleriyle aynı). Plan uygulamanın bildirdiği addır; kötüye
 * kullanıma karşı toplam aylık sınır (SINAV_MONTHLY_LIMIT) maliyeti korur.
 */
export function sinavDeviceLimit(env, plan) {
  if (plan === "pro_yz") return Number(env.SINAV_PRO_YZ_LIMIT) || 600;
  if (plan === "pro") return Number(env.SINAV_PRO_LIMIT) || 200;
  // free ve "deneme" (kartsız Pro denemesi: derin çözüm ve sesle tutanak açık, hak ücretsizdeki kadar).
  return Number(env.SINAV_DEVICE_LIMIT) || 60;
}

export async function handleSinav(request, env) {
  if (request.headers.get("x-netice-app") !== (env.SINAV_APP_KEY || "netice-sinav-1")) return fail("forbidden", "Unknown client", 403);
  const device = request.headers.get("x-netice-device") || "";
  if (!/^[A-Za-z0-9-]{8,64}$/.test(device)) return fail("bad_device", "Device id missing", 400);
  if (!env.ANTHROPIC_API_KEY) return fail("not_configured", "Service is not configured yet", 503);
  let req;
  try {
    req = parseSinavRequest(await request.json());
  } catch (e) {
    if (e instanceof SinavError) return fail(e.code, e.message, e.status);
    return fail("bad_request", "Invalid JSON", 400);
  }
  const kv = env.KOTA;
  const { month, day } = periods();
  const ip = request.headers.get("cf-connecting-ip") || "unknown";
  const keys = { device: `sd:${device}:${month}`, ip: `si:${ip}:${day}`, allMonth: `sgm:${month}` };
  const limits = {
    device: sinavDeviceLimit(env, request.headers.get("x-netice-plan")),
    ip: Number(env.SINAV_DAILY_IP_LIMIT) || 100,
    allMonth: Number(env.SINAV_MONTHLY_LIMIT) || 3000,
  };
  const need = sinavCost(req.kind, req);
  // Uygulamadaki konuların podcast metni herkes için aynıdır: 90 gün saklanır,
  // böylece stüdyo sesleri de paylaşılır ve tekrar istenince kotadan düşülmez.
  // Çözüm yolu da uygulamadaki sorularda (shared) herkes için aynıdır: bir kez yazılır, 180 gün saklanır.
  const plan = request.headers.get("x-netice-plan") || "free";
  if (req.kind === "solve" && req.mode === "deep" && plan === "free") return fail("pro_only", "Deep solution is a Pro feature", 403);
  if (req.kind === "tutanak" && plan === "free") return fail("pro_only", "Voice report is a Pro feature", 403);
  const shareKey = !kv
    ? null
    : req.kind === "podcast" && req.shared
      ? `spc:${await sha40(JSON.stringify([req.lang, req.minutes, req.quiz, req.title, req.text]))}`
      : req.kind === "solve" && req.shared
        ? `ssv:${await sha40(JSON.stringify([req.lang, req.mode, req.question.text, req.question.options, req.question.answer, req.question.chosen]))}`
        : null;
  if (shareKey) {
    const hit = await kv.get(shareKey);
    if (hit) {
      const usedNow = await readCount(kv, keys.device);
      return json({ ...JSON.parse(hit), cost: 0, used: usedNow, limit: limits.device, cached: true });
    }
  }
  const [usedDevice, usedIp, usedAll] = await Promise.all([readCount(kv, keys.device), readCount(kv, keys.ip), readCount(kv, keys.allMonth)]);
  if (usedDevice + need > limits.device) return json({ error: "quota", message: "Monthly limit reached", used: usedDevice, limit: limits.device }, 429);
  if (usedIp + need > limits.ip || usedAll + need > limits.allMonth) return fail("busy", "Daily limit reached, try again tomorrow", 429);

  const model = sinavModel(env, req.kind, req);
  const client = new Anthropic({ apiKey: env.ANTHROPIC_API_KEY, maxRetries: 2, timeout: 120_000 });
  let response;
  try {
    response = await client.messages
      .stream({
        model,
        max_tokens: req.kind === "podcast" ? 16000 : 4000,
        system: req.kind === "tutanak" ? TUTANAK_SYSTEM : SINAV_SYSTEM,
        messages: [{ role: "user", content: sinavPrompt(req) }],
        output_config: { effort: "low", format: { type: "json_schema", schema: sinavSchema(req.kind) } },
      })
      .finalMessage();
  } catch (e) {
    if (e instanceof Anthropic.RateLimitError) return fail("busy", "Service is busy, try again shortly", 503);
    if (e instanceof Anthropic.BadRequestError) {
      console.error("sinav bad request", e.message);
      return fail("bad_request", "The request could not be processed", 400);
    }
    console.error("sinav upstream", e?.status, String(e?.message || e));
    return fail("upstream", "Assistant unreachable, try again", 502);
  }
  if (response.stop_reason === "refusal") return fail("refused", "The assistant cannot help with this", 422);
  let parsed;
  try {
    parsed = JSON.parse(response.content.filter((b) => b.type === "text").map((b) => b.text).join(""));
  } catch {
    return fail("incomplete", "The answer was incomplete, try again", 502);
  }
  const result = cleanSinav(req.kind, parsed);
  await Promise.all([
    shareKey ? kv.put(shareKey, JSON.stringify(result), { expirationTtl: (req.kind === "solve" ? 180 : 90) * 24 * 3600 }) : null,
    addCount(kv, keys.device, need, 40 * 24 * 3600),
    addCount(kv, keys.ip, need, 2 * 24 * 3600),
    addCount(kv, keys.allMonth, need, 40 * 24 * 3600),
  ]);
  console.log(JSON.stringify({ month, app: "sinav", kind: req.kind, model, in: response.usage?.input_tokens, out: response.usage?.output_tokens }));
  return json({ ...result, cost: need, used: usedDevice + need, limit: limits.device });
}

async function sha40(text) {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return [...new Uint8Array(d)].map((b) => b.toString(16).padStart(2, "0")).join("").slice(0, 40);
}

/** Netice Sınav stüdyo ses: podcast satırlarını ElevenLabs ya da Google ile seslendirir (bkz. sinav_ses.js). */
export async function handleSes(request, env) {
  if (request.headers.get("x-netice-app") !== (env.SINAV_APP_KEY || "netice-sinav-1")) return fail("forbidden", "Unknown client", 403);
  const device = request.headers.get("x-netice-device") || "";
  if (!/^[A-Za-z0-9-]{8,64}$/.test(device)) return fail("bad_device", "Device id missing", 400);
  if (!env.ELEVENLABS_API_KEY && !env.GOOGLE_TTS_KEY) return fail("not_configured", "Voice service is not configured yet", 503);
  let req;
  try {
    req = parseSesRequest(await request.json());
  } catch (e) {
    if (e instanceof SesError) return fail(e.code, e.message, e.status);
    return fail("bad_request", "Invalid JSON", 400);
  }
  const { month } = periods();
  try {
    const r = await handleSesRequest(req, { env, kv: env.KOTA, device, plan: request.headers.get("x-netice-plan") || "free", month, fetcher: fetch, readCount, addCount });
    return json(r.body, r.status);
  } catch (e) {
    if (e instanceof SesError) return fail(e.code, e.message, e.status);
    console.error("ses", String(e?.message || e));
    return fail("upstream", "Voice service error", 502);
  }
}

/** Ses örneği (mp3): ses seçicideki "Dinle" düğmesi. Önbellekten gelir, herkese açık. */
export async function handleOrnek(url, env) {
  const key = (url.searchParams.get("v") || "").slice(0, 40);
  const lang = /^[a-z]{2}$/.test(url.searchParams.get("lang") || "") ? url.searchParams.get("lang") : "tr";
  const { month } = periods();
  try {
    const r = await handleSesOrnek({ key, lang }, { env, kv: env.KOTA, month, fetcher: fetch, readCount, addCount });
    if (r.status !== 200) return json(r.body, r.status);
    return new Response(r.body, { headers: { "content-type": "audio/mpeg", "cache-control": "public, max-age=604800" } });
  } catch (e) {
    if (e instanceof SesError) return fail(e.code, e.message, e.status);
    return fail("upstream", "Voice service error", 502);
  }
}
