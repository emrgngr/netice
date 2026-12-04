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
import { SLIDES_PROMPT, buildSlidesContent, cleanSlides, slidesSchema } from "./slides.js";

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
  await kv.put(key, String(v), { expirationTtl: ttlSeconds });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "GET" && url.pathname === "/") {
      return json({ ok: true, service: "netice-soru", model: pickModel(env, "generate", {}) });
    }
    if (request.method !== "POST" || url.pathname !== "/uret") return fail("not_found", "Not found", 404);

    if (request.headers.get("x-netice-app") !== (env.APP_KEY || DEFAULT_APP_KEY)) {
      return fail("forbidden", "Unknown client", 403);
    }
    const device = request.headers.get("x-netice-device") || "";
    if (!/^[A-Za-z0-9-]{8,64}$/.test(device)) return fail("bad_device", "Device id missing", 400);
    if (!env.ANTHROPIC_API_KEY) return fail("not_configured", "Service is not configured yet", 503);

    let req;
    try {
      req = parseRequest(await request.json());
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
    const need = quotaCost(req, req.count);
    if (usedDevice + need > limits.device) {
      return json({ error: "quota", message: "Monthly limit reached", used: usedDevice, limit: limits.device }, 429);
    }
    if (usedIp + need > limits.ip || usedAll + need > limits.all || usedAllMonth + need > limits.allMonth) {
      return fail("busy", "Daily limit reached, try again tomorrow", 429);
    }

    const client = new Anthropic({ apiKey: env.ANTHROPIC_API_KEY, maxRetries: 2, timeout: 280_000 });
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
