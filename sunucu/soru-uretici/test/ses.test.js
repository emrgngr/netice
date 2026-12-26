import { test } from "node:test";
import assert from "node:assert/strict";
import { handleSesOrnek, handleSesRequest, parseSesRequest, sesEngine, sesEpisodeLimit } from "../src/sinav_ses.js";

function fakeKv() {
  const m = new Map();
  return { m, get: async (k) => m.get(k) ?? null, put: async (k, v) => void m.set(k, v) };
}
const readCount = async (kv, k) => Number(await kv.get(k)) || 0;
const addCount = async (kv, k, n) => kv.put(k, String((await readCount(kv, k)) + n));

/** ElevenLabs ve Google'ı taklit eder; çağrıları kaydeder. */
function fakeProviders() {
  const calls = [];
  const fetcher = async (url, init) => {
    const body = JSON.parse(init.body);
    calls.push({ url, body, headers: init.headers });
    if (url.includes("googleapis")) return new Response(JSON.stringify({ audioContent: btoa("gg") }), { status: 200 });
    return new Response(new Uint8Array([1, 2, 3]), { status: 200 });
  };
  return { calls, fetcher };
}

const lines = [
  { host: "A", text: "Bugün Osmanlı'nın kuruluşunu konuşuyoruz." },
  { host: "B", text: "Ne zaman kuruldu?" },
];
const both = { ELEVENLABS_API_KEY: "e", GOOGLE_TTS_KEY: "g" };

test("ses isteği ayrıştırma, plan sınırları ve motor seçimi", () => {
  assert.throws(() => parseSesRequest({ episode: "", lines }));
  assert.throws(() => parseSesRequest({ episode: "x", lines: [] }));
  assert.throws(() => parseSesRequest({ episode: "x", lines: [{ host: "A", text: " " }] }));
  const r = parseSesRequest({ episode: "not:1", lines, voices: { A: "g_kore" }, rate: 1.15 });
  assert.equal(r.lines[1].host, "B");
  assert.equal(r.voices.A, "g_kore");
  assert.equal(r.rate, 1.15);
  assert.equal(parseSesRequest({ episode: "x", lines, rate: 9 }).rate, 1);
  assert.equal(sesEpisodeLimit({}, "free"), 1);
  assert.equal(sesEpisodeLimit({}, "deneme"), 1, "Pro denemesinde stüdyo ses ücretsizdeki kadar");
  assert.equal(sesEpisodeLimit({}, "pro"), 10);
  assert.equal(sesEpisodeLimit({}, "pro_yz"), 30);
  assert.equal(sesEngine(both, "konu:a"), "eleven");
  assert.equal(sesEngine(both, "not:a"), "google");
  assert.equal(sesEngine({ ELEVENLABS_API_KEY: "e" }, "not:a"), "eleven", "Google anahtarı yoksa ElevenLabs");
  assert.equal(sesEngine({ GOOGLE_TTS_KEY: "g" }, "konu:a"), "google");
  assert.equal(sesEngine({}, "not:a"), null);
});

test("ücretsiz: bir kerelik deneme; aynı bölüm ve önbellek hak düşmez", async () => {
  const kv = fakeKv();
  const { calls, fetcher } = fakeProviders();
  const deps = { env: both, kv, device: "d1", plan: "free", month: "2026-12", fetcher, readCount, addCount };
  let r = await handleSesRequest(parseSesRequest({ episode: "not:1", lines }), deps);
  assert.equal(r.status, 200);
  assert.equal(r.body.engine, "google");
  assert.equal(r.body.audio.length, 2);
  assert.equal(r.body.used, 1);
  assert.equal(calls.length, 2);
  r = await handleSesRequest(parseSesRequest({ episode: "not:1", lines }), deps);
  assert.equal(r.body.used, 1);
  assert.equal(calls.length, 2, "önbellekten");
  // Ertesi ay da deneme bitmiş sayılır.
  r = await handleSesRequest(parseSesRequest({ episode: "not:2", lines: [{ host: "A", text: "İkinci" }] }), { ...deps, month: "2027-01" });
  assert.equal(r.status, 429);
  assert.equal(r.body.error, "trial");
  // Ücretsizde konu podcasti de denemeye sayılır.
  r = await handleSesRequest(parseSesRequest({ episode: "konu:x", lines }), deps);
  assert.equal(r.status, 429);
});

test("Pro: not podcasti Google'da seçilen sesle ve dille; ayda 10", async () => {
  const kv = fakeKv();
  const { calls, fetcher } = fakeProviders();
  const env = { ...both, SES_PRO_LIMIT: "2" };
  const deps = { env, kv, device: "d3", plan: "pro", month: "2026-12", fetcher, readCount, addCount };
  const r = await handleSesRequest(parseSesRequest({ episode: "not:1", lines, lang: "de", voices: { A: "g_sulafat", B: "g_puck" }, rate: 1.1 }), deps);
  assert.equal(r.status, 200);
  assert.equal(calls[0].body.voice.name, "de-DE-Chirp3-HD-Sulafat");
  assert.equal(calls[1].body.voice.name, "de-DE-Chirp3-HD-Puck");
  assert.equal(calls[0].body.audioConfig.speakingRate, 1.1);
  assert.equal(calls[0].headers["x-goog-api-key"], "g");
  // Bilinmeyen ses anahtarı varsayılana döner; ElevenLabs anahtarı Google'da geçmez.
  await handleSesRequest(parseSesRequest({ episode: "not:2", lines: [{ host: "A", text: "x" }], voices: { A: "adam" } }), deps);
  assert.equal(calls[2].body.voice.name, "tr-TR-Chirp3-HD-Charon");
  const q = await handleSesRequest(parseSesRequest({ episode: "not:3", lines: [{ host: "A", text: "y" }] }), deps);
  assert.equal(q.body.error, "quota");
});

test("konu podcasti ElevenLabs Türkçe sesle, Pro'da sınırsız; aylık karakter bütçesi korunur", async () => {
  const kv = fakeKv();
  const { calls, fetcher } = fakeProviders();
  const env = { ...both, SES_PRO_LIMIT: "1", SES_MONTHLY_CHARS: "60" };
  const deps = { env, kv, device: "d2", plan: "pro", month: "2026-12", fetcher, readCount, addCount };
  for (const ep of ["konu:a", "konu:b", "konu:c"]) {
    const r = await handleSesRequest(parseSesRequest({ episode: ep, lines: [{ host: "A", text: ep }], voices: { A: "gonul" } }), deps);
    assert.equal(r.status, 200, ep);
    assert.equal(r.body.engine, "eleven");
  }
  assert.ok(calls[0].url.includes("xsGHrtxT5AdDzYXTQT0d"), "Gönül Filiz");
  assert.ok(calls[0].url.includes("mp3_44100_128"), "yüksek kalite");
  const r = await handleSesRequest(parseSesRequest({ episode: "konu:d", lines: [{ host: "A", text: "x".repeat(80) }] }), deps);
  assert.equal(r.status, 429);
  assert.equal(r.body.error, "busy");
});

test("ses örneği: bir kez üretilir, sonra önbellekten", async () => {
  const kv = fakeKv();
  const { calls, fetcher } = fakeProviders();
  const deps = { env: both, kv, month: "2026-12", fetcher, readCount, addCount };
  let r = await handleSesOrnek({ key: "g_kore", lang: "ja" }, deps);
  assert.equal(r.status, 200);
  assert.equal(calls[0].body.voice.name, "ja-JP-Chirp3-HD-Kore");
  r = await handleSesOrnek({ key: "g_kore", lang: "ja" }, deps);
  assert.equal(calls.length, 1);
  r = await handleSesOrnek({ key: "eda", lang: "en" }, deps);
  assert.equal(r.status, 200);
  assert.ok(calls[1].url.includes("mBUB5zYuPwfVE6DTcEjf"));
  assert.match(calls[1].body.text, /Merhaba/, "Türkçe ses Türkçe örnek okur");
  r = await handleSesOrnek({ key: "yok", lang: "tr" }, deps);
  assert.equal(r.status, 404);
});
