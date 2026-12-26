import { test } from "node:test";
import assert from "node:assert/strict";
import worker, { sinavDeviceLimit } from "../src/index.js";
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

test("podcast: ayrıştırma, kota, istem, temizleme", () => {
  const text = "Tanzimat Fermanı 1839 yılında ilan edildi. Can, mal ve namus güvenliği güvence altına alındı. Vergiler adil toplanacaktı.";
  const r = parseSinavRequest({ kind: "podcast", title: "Tanzimat", text, minutes: 15, quiz: 9 });
  assert.equal(r.minutes, 15);
  assert.equal(r.quiz, 4);
  assert.equal(parseSinavRequest({ kind: "podcast", text, minutes: 7 }).minutes, 8);
  assert.throws(() => parseSinavRequest({ kind: "podcast", text: "çok kısa" }));
  assert.equal(sinavCost("podcast", r), 3);
  assert.equal(sinavCost("podcast", { minutes: 4 }), 2);
  assert.equal(sinavModel({}, "podcast"), "claude-haiku-5-5");
  const p = sinavPrompt(r)[0].text;
  assert.match(p, /about 1950 spoken words/);
  assert.match(p, /<source>\nTanzimat/);
  const c = cleanSinav("podcast", {
    chapters: [{ title: "Giriş", lines: [{ host: "B", text: "Neden önemli?" }, { host: "X", text: "Çünkü..." }, { host: "A", text: "" }] }, { title: "Boş", lines: [] }],
    key_points: ["1839", ""],
    quiz: [{ question: "Ne zaman?", options: ["1839", "1856"], answer: 0, explanation: "" }, { question: "Bozuk", options: ["a"], answer: 3, explanation: "" }],
  });
  assert.equal(c.chapters.length, 1);
  assert.deepEqual(c.chapters[0].lines.map((l) => l.host), ["B", "A"]);
  assert.deepEqual(c.key_points, ["1839"]);
  assert.equal(c.quiz.length, 1);
});

test("plana göre aylık hak: ücretsiz 60, Pro 200, Pro + YZ 600", () => {
  assert.equal(sinavDeviceLimit({}, null), 60);
  assert.equal(sinavDeviceLimit({}, "free"), 60);
  assert.equal(sinavDeviceLimit({}, "deneme"), 60, "Pro denemesinde hak artmaz");
  assert.equal(sinavDeviceLimit({}, "pro"), 200);
  assert.equal(sinavDeviceLimit({}, "pro_yz"), 600);
  assert.equal(sinavDeviceLimit({ SINAV_PRO_LIMIT: "250" }, "pro"), 250);
});

test("özet çıkar: istek, kota ve temizlik", () => {
  const text = "Osmanlı Devleti 1299 yılında Söğüt ve Domaniç çevresinde kuruldu. Orhan Bey döneminde ilk para basıldı ve ilk düzenli ordu kuruldu.";
  const r = parseSinavRequest({ kind: "summary", text, depth: "x", questions: 50 });
  assert.equal(r.depth, "orta");
  assert.equal(r.questions, 10);
  assert.equal(sinavCost("summary", r), 2);
  assert.throws(() => parseSinavRequest({ kind: "summary", text: "kısa" }));
  assert.match(sinavPrompt(r)[0].text, /exactly 5 options/);
  const c = cleanSinav("summary", {
    summary: [{ heading: "Kuruluş", points: ["1299", ""] }, { heading: "boş", points: [] }],
    haps: [{ title: "Söğüt", text: "İlk merkez" }, { title: "", text: "x" }],
    terms: [{ term: "Tımar", meaning: "Toprak düzeni" }],
    mnemonic: "SÖĞÜT",
    questions: [
      { question: "Q", options: ["a", "b", "c", "d", "e"], answer: 2, explanation: "e" },
      { question: "Q2", options: ["a", "b"], answer: 0, explanation: "" },
    ],
  });
  assert.equal(c.summary.length, 1);
  assert.deepEqual(c.summary[0].points, ["1299"]);
  assert.equal(c.haps.length, 1);
  assert.equal(c.questions.length, 1);
});

const solve = { kind: "solve", lang: "tr", exam: "KPSS", mode: "simple", shared: true, topic: "Yüzdeler", question: { text: "120'nin %25'i kaçtır?", options: ["20", "25", "30", "35", "40"], answer: 2, chosen: 1, explanation: "120 × 25 / 100 = 30." } };

test("çözüm yolu: ayrıştırma, model, kota, istem", () => {
  const r = parseSinavRequest(solve);
  assert.equal(r.mode, "simple");
  assert.equal(r.shared, true);
  assert.equal(r.question.chosen, 1);
  assert.equal(parseSinavRequest({ ...solve, mode: "x" }).mode, "full");
  assert.equal(sinavModel({}, "solve", r), "claude-haiku-5-5");
  assert.equal(sinavModel({}, "solve", { mode: "deep" }), "claude-sonnet-5-5");
  assert.equal(sinavCost("solve", r), 1);
  assert.equal(sinavCost("solve", { mode: "deep" }), 2);
  const t = sinavPrompt(r)[0].text;
  assert.match(t, /why a student would pick B/);
  assert.match(t, /13-year-old/);
  assert.match(t, /Topic: Yüzdeler/);
});

test("çözüm yolu: temizleme", () => {
  const c = cleanSinav("solve", {
    question_type: "yüzde problemi",
    asked: "120'nin yüzde 25'i",
    given: ["120", "%25"],
    key_words: ["%25"],
    strategy: "Yüzdeyi kesre çevir.",
    hints: ["a", "b", "c", "d"],
    steps: [{ title: "Kesre çevir", detail: "25/100 = 1/4" }, { title: "", detail: "" }, { title: "Böl", detail: "120/4 = 30 → C" }],
    check: "30 × 4 = 120",
    options: [{ verdict: "wrong", why: "x" }, { verdict: "correct", why: "y" }],
    misconception: "m",
    trap: "t",
    remember: "r",
    exam_tip: "e",
    similar: { question: "80'in %25'i?", options: ["10", "15", "20", "25", "30"], answer: 2, explanation: "80/4" },
    note: "",
  });
  assert.equal(c.hints.length, 3);
  assert.equal(c.steps.length, 2);
  assert.equal(c.options[1].letter, "B");
  assert.equal(c.similar.answer, 2);
  assert.equal(cleanSinav("solve", { similar: { question: "x", options: ["a"], answer: 0 } }).similar, null);
});

test("çözüm yolu: derin çözüm ücretsiz planda reddedilir, paylaşılan sonuç kotadan düşmez", async () => {
  const deny = await worker.fetch(post({ ...solve, mode: "deep" }), { ANTHROPIC_API_KEY: "t", KOTA: fakeKv() });
  assert.equal(deny.status, 403);
  assert.equal((await deny.json()).error, "pro_only");
  const kv = fakeKv();
  const { periods } = await import("../src/lib.js");
  kv.m.set(`sd:sinav-cihaz-01:${periods().month}`, "60");
  const r = parseSinavRequest(solve);
  const enc = new TextEncoder().encode(JSON.stringify([r.lang, r.mode, r.question.text, r.question.options, r.question.answer, r.question.chosen]));
  const h = [...new Uint8Array(await crypto.subtle.digest("SHA-256", enc))].map((b) => b.toString(16).padStart(2, "0")).join("").slice(0, 40);
  kv.m.set(`ssv:${h}`, JSON.stringify({ steps: [{ title: "a", detail: "b" }] }));
  const res = await worker.fetch(post(solve), { ANTHROPIC_API_KEY: "t", KOTA: kv });
  assert.equal(res.status, 200);
  const j = await res.json();
  assert.equal(j.cost, 0);
  assert.equal(j.cached, true);
});

test("sesle tutanak: ayrıştırma, istem, temizleme, Pro", async () => {
  const body = { kind: "tutanak", title: "Üst araması tutanağı", text: "saat on dörtte Kızılay'da [TC1] kimlik nolu şahsın üstü arandı", fields: ["Tarih ve saat", "Yer (adres)", "Olayın özeti", 5], long: ["Olayın özeti", "Yok"], current: { "Tarih ve saat": "19.12.2026 14:00", Baska: "x" } };
  const r = parseSinavRequest(body);
  assert.equal(r.kind, "tutanak");
  assert.deepEqual(r.fields, ["Tarih ve saat", "Yer (adres)", "Olayın özeti"]);
  assert.deepEqual(r.long, ["Olayın özeti"]);
  assert.deepEqual(r.filled, { "Tarih ve saat": "19.12.2026 14:00" });
  const p = sinavPrompt(r)[0].text;
  assert.match(p, /- Olayın özeti \(uzun/);
  assert.match(p, /\[TC1\]/);
  assert.match(p, /Tarih ve saat: 19\.12\.2026 14:00/);
  assert.throws(() => parseSinavRequest({ ...body, text: "kısa" }), /short/);
  assert.throws(() => parseSinavRequest({ ...body, fields: [] }), /fields/);
  const c = cleanSinav("tutanak", { fields: [{ name: "Yer (adres)", value: " Kızılay " }, { name: "", value: "x" }, { name: "Olayın özeti", value: "" }], missing: ["Sonuç"], note: "" });
  assert.deepEqual(c, { fields: [{ name: "Yer (adres)", value: "Kızılay" }], missing: ["Sonuç"], note: "" });
  assert.equal(sinavCost("tutanak", r), 1);
  const env = { ANTHROPIC_API_KEY: "x", KOTA: fakeKv() };
  const res = await worker.fetch(post(body), env);
  assert.equal(res.status, 403);
  assert.equal((await res.json()).error, "pro_only");
});
