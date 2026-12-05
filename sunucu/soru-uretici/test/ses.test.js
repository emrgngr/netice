import { test } from "node:test";
import assert from "node:assert/strict";
import { handleSesRequest, parseSesRequest, sesEpisodeLimit } from "../src/sinav_ses.js";

function fakeKv() {
  const m = new Map();
  return { m, get: async (k) => m.get(k) ?? null, put: async (k, v) => void m.set(k, v) };
}
const readCount = async (kv, k) => Number(await kv.get(k)) || 0;
const addCount = async (kv, k, n) => kv.put(k, String((await readCount(kv, k)) + n));

function fakeEleven() {
  const calls = [];
  const fetcher = async (url, init) => {
    calls.push({ url, body: JSON.parse(init.body) });
    return new Response(new Uint8Array([1, 2, 3]), { status: 200 });
  };
  return { calls, fetcher };
}

const lines = [
  { host: "A", text: "Bugün Osmanlı'nın kuruluşunu konuşuyoruz." },
  { host: "B", text: "Ne zaman kuruldu?" },
];

test("ses isteği ayrıştırma ve plan sınırları", () => {
  assert.throws(() => parseSesRequest({ episode: "", lines }));
  assert.throws(() => parseSesRequest({ episode: "x", lines: [] }));
  assert.throws(() => parseSesRequest({ episode: "x", lines: [{ host: "A", text: " " }] }));
  const r = parseSesRequest({ episode: "not:1", lines });
  assert.equal(r.lines[1].host, "B");
  assert.equal(sesEpisodeLimit({}, "free"), 2);
  assert.equal(sesEpisodeLimit({}, "pro"), 10);
  assert.equal(sesEpisodeLimit({}, "pro_yz"), 30);
});

test("not podcasti: ayda 2 bölüm, aynı bölüm ve önbellek hak düşmez", async () => {
  const kv = fakeKv();
  const { calls, fetcher } = fakeEleven();
  const env = { ELEVENLABS_API_KEY: "k" };
  const deps = { env, kv, device: "d1", plan: "free", month: "2026-12", fetcher, readCount, addCount };
  let r = await handleSesRequest(parseSesRequest({ episode: "not:1", lines }), deps);
  assert.equal(r.status, 200);
  assert.equal(r.body.audio.length, 2);
  assert.equal(r.body.used, 1);
  assert.equal(calls.length, 2);
  r = await handleSesRequest(parseSesRequest({ episode: "not:1", lines }), deps);
  assert.equal(r.body.used, 1);
  assert.equal(calls.length, 2, "önbellekten");
  await handleSesRequest(parseSesRequest({ episode: "not:2", lines: [{ host: "A", text: "İkinci" }] }), deps);
  r = await handleSesRequest(parseSesRequest({ episode: "not:3", lines: [{ host: "A", text: "Üçüncü" }] }), deps);
  assert.equal(r.status, 429);
  assert.equal(r.body.error, "quota");
});

test("konu podcasti Pro'da sınırsız; aylık karakter bütçesi korunur", async () => {
  const kv = fakeKv();
  const { fetcher } = fakeEleven();
  const env = { ELEVENLABS_API_KEY: "k", SES_PRO_LIMIT: "1", SES_MONTHLY_CHARS: "60" };
  const deps = { env, kv, device: "d2", plan: "pro", month: "2026-12", fetcher, readCount, addCount };
  for (const ep of ["konu:a", "konu:b", "konu:c"]) {
    const r = await handleSesRequest(parseSesRequest({ episode: ep, lines: [{ host: "A", text: ep }] }), deps);
    assert.equal(r.status, 200, ep);
  }
  const r = await handleSesRequest(parseSesRequest({ episode: "konu:d", lines: [{ host: "A", text: "x".repeat(80) }] }), deps);
  assert.equal(r.status, 429);
  assert.equal(r.body.error, "busy");
});
