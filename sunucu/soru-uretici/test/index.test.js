import { test } from "node:test";
import assert from "node:assert/strict";
import worker, { pickModel } from "../src/index.js";

test("pickModel: soru üretme ana model, sunum ve cevaplı ayıklama ucuz model", () => {
  const env = {};
  assert.equal(pickModel(env, "generate", {}), "claude-sonnet-5-5");
  assert.equal(pickModel(env, "slides", {}), "claude-haiku-5-5");
  assert.equal(pickModel(env, "extract", { solve: false }), "claude-haiku-5-5");
  assert.equal(pickModel(env, "extract", { solve: true }), "claude-sonnet-5-5");
  assert.equal(pickModel({ MODEL: "x", MODEL_LIGHT: "y" }, "slides", {}), "y");
});

function fakeKv() {
  const m = new Map();
  return { m, get: async (k) => m.get(k) ?? null, put: async (k, v) => void m.set(k, v) };
}

const post = (body) =>
  new Request("https://x/uret", {
    method: "POST",
    headers: { "content-type": "application/json", "x-netice-app": "netice-app-1", "x-netice-device": "deneme-cihaz-01" },
    body: JSON.stringify(body),
  });

test("aylık genel sınır dolunca Claude'a gitmeden durur", async () => {
  const kv = fakeKv();
  const env = { ANTHROPIC_API_KEY: "test", KOTA: kv, MONTHLY_LIMIT: "5" };
  const { periods } = await import("../src/lib.js");
  kv.m.set(`gm:${periods().month}`, "5");
  const res = await worker.fetch(post({ note: { text: "Fotosentez ışıkla olur. ".repeat(10) }, count: 2, lang: "tr" }), env);
  assert.equal(res.status, 429);
  assert.equal((await res.json()).error, "busy");
});

test("aynı ayıklama isteği önbellekten, kota düşmeden döner", async () => {
  const kv = fakeKv();
  const env = { ANTHROPIC_API_KEY: "test", KOTA: kv };
  const body = { mode: "extract", solve: false, lang: "tr", note: { text: "1) Hücrenin enerji santrali hangisidir? A) Ribozom B) Mitokondri. ".repeat(3) } };
  // İlk yanıtı önbelleğe elle koy (gerçek çağrı yapılmaz).
  const { parseRequest } = await import("../src/lib.js");
  const data = new TextEncoder().encode(JSON.stringify(parseRequest(body)));
  const h = [...new Uint8Array(await crypto.subtle.digest("SHA-256", data))].map((b) => b.toString(16).padStart(2, "0")).join("");
  kv.m.set("c:" + h, JSON.stringify({ questions: [{ number: 1 }], problem: "" }));
  const res = await worker.fetch(post(body), env);
  assert.equal(res.status, 200);
  const j = await res.json();
  assert.equal(j.cached, true);
  assert.equal(j.cost, 0);
  assert.equal(j.questions.length, 1);
});
