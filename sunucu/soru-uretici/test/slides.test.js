import { test } from "node:test";
import assert from "node:assert/strict";
import { parseRequest, quotaCost, RequestError } from "../src/lib.js";
import { buildSlidesContent, cleanSlides, slidesSchema } from "../src/slides.js";

const note = { title: "Hücre", subject: "Biyoloji", text: "Hücre zarı seçici geçirgendir. Mitokondri enerji üretir. ".repeat(6) };

test("sunum isteği: adet, biçim, soru ve dil", () => {
  const r = parseRequest({ mode: "slides", count: 15, style: "tekrar", questions: 3, lang: "ko", note });
  assert.equal(r.mode, "slides");
  assert.equal(r.slides.count, 15);
  assert.equal(r.slides.style, "tekrar");
  assert.equal(r.slides.questions, 3);
  const t = buildSlidesContent(r).at(-1).text;
  assert.match(t, /in Korean/);
  assert.match(t, /exactly 3 "question"/);
  assert.equal(quotaCost(r, 16), 4);
  assert.throws(() => parseRequest({ mode: "slides", count: 80, note }), RequestError);
  assert.equal(parseRequest({ mode: "slides", style: "?", note }).slides.style, "hap");
});

test("yeni diller (pt, hi, id, ko) Türkçeye düşmez", () => {
  for (const l of ["pt", "hi", "id", "ko"]) assert.equal(parseRequest({ count: 5, lang: l, note }).lang, l);
});

test("bozuk slaytlar atılır, soru sayısı sınırlanır", () => {
  const r = parseRequest({ mode: "slides", count: 6, questions: 1, note });
  const base = { title: "", text: "", term: "", points: [], left: { title: "", points: [] }, right: { title: "", points: [] }, stats: [], choices: [], answer: -1, explanation: "", notes: "n", source: "" };
  const out = cleanSlides(
    {
      title: "Hücre",
      subtitle: "",
      note_problem: "",
      slides: [
        { ...base, type: "key_fact", title: "Hap bilgi", text: "**Mitokondri** enerji üretir." },
        { ...base, type: "definition", term: "", text: "eksik terim" },
        { ...base, type: "question", text: "Hangisi?", choices: ["a", "b", "c", "d"], answer: 1 },
        { ...base, type: "question", text: "İkinci?", choices: ["a", "b"], answer: 0 },
        { ...base, type: "nope", text: "x" },
        { ...base, type: "summary", points: ["Zar seçici geçirgendir"] },
      ],
    },
    r,
  );
  assert.deepEqual(out.slides.map((s) => s.type), ["key_fact", "question", "summary"]);
  assert.equal(out.slides[1].answer, 1);
  assert.ok(slidesSchema().properties.slides.items.properties.type.enum.includes("compare"));
});

test("anlatım dili: varsayılan akademik, istenirse sade, çocukta çocuk dili", () => {
  const a = parseRequest({ mode: "slides", count: 8, note });
  assert.equal(a.slides.tone, "academic");
  assert.match(buildSlidesContent(a).at(-1).text, /formal, academic and professional/);
  const p = parseRequest({ mode: "slides", count: 8, tone: "plain", note });
  assert.match(buildSlidesContent(p).at(-1).text, /clear, friendly and plain/);
  const k = parseRequest({ mode: "slides", count: 8, tone: "academic", audience: "kids", note });
  assert.doesNotMatch(buildSlidesContent(k).at(-1).text, /formal, academic/);
});

test("görsel slaytlar: zaman çizelgesi, grafik, kavram haritası, döngü", () => {
  const r = parseRequest({ mode: "slides", count: 8, questions: 0, note });
  const base = { title: "T", text: "", term: "", points: [], left: { title: "", points: [] }, right: { title: "", points: [] }, stats: [], choices: [], answer: -1, explanation: "", notes: "", source: "" };
  const st = (n) => Array.from({ length: n }, (_, i) => ({ value: `${1900 + i}`, label: `olay ${i}` }));
  const out = cleanSlides(
    {
      slides: [
        { ...base, type: "timeline", stats: st(7) },
        { ...base, type: "chart", stats: [{ value: "%40", label: "a" }, { value: "%60", label: "b" }] },
        { ...base, type: "chart", stats: [{ value: "çok", label: "a" }, { value: "az", label: "b" }] },
        { ...base, type: "concept_map", term: "Hücre", points: ["Zar: sınır", "Çekirdek: yönetim"] },
        { ...base, type: "cycle", points: ["a", "b"] },
        { ...base, type: "cycle", points: ["a", "b", "c"] },
      ],
    },
    r,
  ).slides;
  assert.deepEqual(out.map((s) => s.type), ["timeline", "chart", "concept_map", "cycle"]);
  assert.equal(out[0].stats.length, 7);
  assert.ok(slidesSchema().properties.slides.items.properties.type.enum.includes("concept_map"));
});
