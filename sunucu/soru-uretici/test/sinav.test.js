import { test } from "node:test";
import assert from "node:assert/strict";
import worker from "../src/index.js";
import { cleanSinav, parseSinavRequest, sinavCost, sinavModel, sinavPrompt } from "../src/sinav.js";

function fakeKv() {
  const m = new Map();
  return { m, get: async (k) => m.get(k) ?? null, put: async (k, v) => void m.set(k, v) };
}

const post = (body, app = "netice-sinav-1") =>
  new Request("https://x/sinav", {
    method: "POST",
    headers: { "content-type": "application/json", "x-netice-app": app, "x-netice-device": "sinav-cihaz-01" },
    body: JSON.stringify(body),
  });

const explain = { kind: "explain", lang: "tr", exam: "KPSS", question: { text: "İlk Osmanlı parası hangi dönemde basıldı?", options: ["Osman", "Orhan", "Murat"], answer: 1, chosen: 0 } };

test("istek ayrıştırma: anlatım, plan, fotoğraf", () => {
  const r = parseSinavRequest(explain);
  assert.equal(r.question.chosen, 0);
  assert.throws(() => parseSinavRequest({ kind: "explain", question: { text: "x", options: [] } }));
  const p = parseSinavRequest({ kind: "plan", daysLeft: 20, weak: ["Tarih", ""], dailyGoal: 1 });
  assert.deepEqual(p.weak, ["Tarih"]);
  assert.equal(p.dailyGoal, 5);
  assert.throws(() => parseSinavRequest({ kind: "photo", image: { data: "@@" } }));
  assert.throws(() => parseSinavRequest({ kind: "x" }));
});

test("model ve kota birimi", () => {
  assert.equal(sinavModel({}, "photo"), "claude-sonnet-5-5");
  assert.equal(sinavModel({}, "explain"), "claude-haiku-5-5");
  assert.equal(sinavCost("photo"), 3);
  assert.match(sinavPrompt(parseSinavRequest(explain))[0].text, /why A is wrong/);
});

test("temizleme sınırları", () => {
  const c = cleanSinav("plan", { advice: "a", days: Array(9).fill({ title: "Gün", tasks: ["x"], minutes: 9999 }) });
  assert.equal(c.days.length, 7);
  assert.equal(c.days[0].minutes, 600);
});

test("Netice Sınav anahtarı olmadan reddedilir", async () => {
  const res = await worker.fetch(post(explain, "netice-app-1"), { ANTHROPIC_API_KEY: "t", KOTA: fakeKv() });
  assert.equal(res.status, 403);
});

test("cihaz kotası dolunca Claude'a gitmeden durur", async () => {
  const kv = fakeKv();
  const { periods } = await import("../src/lib.js");
  kv.m.set(`sd:sinav-cihaz-01:${periods().month}`, "60");
  const res = await worker.fetch(post(explain), { ANTHROPIC_API_KEY: "t", KOTA: kv });
  assert.equal(res.status, 429);
  assert.equal((await res.json()).error, "quota");
});
