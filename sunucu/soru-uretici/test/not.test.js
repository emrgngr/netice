import { test } from "node:test";
import assert from "node:assert/strict";
import { buildContent, cleanOutput, parseRequest, outputSchema } from "../src/lib.js";
import { cleanSvg, styleText } from "../src/styles.js";
import { cleanNote, collectSources, noteContent, parseNoteRequest } from "../src/note.js";

const note = { title: "Hücre", subject: "Biyoloji", grade: "9", topic: "Hücre zarı", text: "Hücre zarı seçici geçirgendir. ".repeat(5) };

test("soru tarzı, odak ve şekil isteme eklenir", () => {
  const r = parseRequest({ count: 5, note, style: "lgs", formats: ["premise", "data", "x"], cognitive: ["apply", "zz"], focus: "Osmoz", sections: ["Zar"], figures: true });
  assert.equal(r.style.style, "lgs");
  assert.deepEqual(r.style.formats, ["premise", "data"]);
  assert.deepEqual(r.style.cognitive, ["apply"]);
  const t = buildContent(r).at(-1).text;
  assert.match(t, /LGS/);
  assert.match(t, /Never copy/);
  assert.match(t, /Osmoz/);
  assert.match(t, /"Zar"/);
  assert.match(t, /figure_svg/);
});

test("öğretmenin kendi tarzı hazır tarzın yerine geçer", () => {
  const r = parseRequest({ count: 5, note, style: "tyt", custom_style: { name: "Benim", description: "Kısa kökler", examples: "1) Örnek" } });
  const t = styleText(r.style);
  assert.match(t, /Benim/);
  assert.match(t, /teacher_example_questions/);
  assert.doesNotMatch(t, /ÖSYM TYT/);
});

test("bilinmeyen tarz sınıf içine düşer, eski istemci aynı istemi alır", () => {
  const r = parseRequest({ count: 5, note, style: "??" });
  assert.equal(r.style.style, "classroom");
  assert.equal(styleText(r.style), "");
});

test("şema bilişsel düzey ve şekil ister; SVG temizlenir", () => {
  assert.ok(outputSchema().properties.questions.items.required.includes("figure_svg"));
  const svg = '<svg viewBox="0 0 100 100"><circle cx="5" cy="5" r="4"/></svg>';
  assert.match(cleanSvg(svg), /xmlns/);
  assert.equal(cleanSvg('<svg><script>x</script></svg>'), "");
  assert.equal(cleanSvg('<svg onload="x()"></svg>'), "");
  assert.equal(cleanSvg('<svg><image href="https://a.b/c.png"/></svg>'), "");
  const req = parseRequest({ count: 1, choices: 4, note, figures: true });
  const out = cleanOutput({ questions: [{ type: "multiple", text: "Şekilde?", topic: "t", choices: ["a", "b", "c", "d"], correct_index: 1, answer: "", items: [], item_keys: [], difficulty: "easy", solution: "", source_quote: "", source_section: "", source_image: 0, cognitive: "apply", figure_svg: svg }] }, req);
  assert.equal(out.questions[0].cognitive, "apply");
  assert.match(out.questions[0].figure_svg, /circle/);
});

test("not isteği doğrulanır", () => {
  assert.throws(() => parseNoteRequest({ topic: "a" }));
  const r = parseNoteRequest({ topic: "Fotosentez", kind: "tip", length: "long", extras: ["glossary", "nope"], lang: "en", materials: [{ title: "Kitabım", text: "Bitkiler ışıkla..." }] });
  assert.equal(r.kind, "tip");
  assert.deepEqual(r.extras, ["glossary"]);
  assert.equal(r.web, true);
  const t = noteContent(r, [{ title: "Kitabım", url: "", text: "x" }, { title: "Site", url: "https://a.org" }], "notes").at(0).text;
  assert.match(t, /\[1\] Kitabım/);
  assert.match(t, /\[2\] Site — https:\/\/a\.org/);
  assert.match(t, /in English/);
});

test("kaynaklar yalnız aramada bulunanlardan alınır, atıflar yeniden numaralanır", () => {
  const msgs = [{ content: [
    { type: "web_search_tool_result", content: [{ type: "web_search_result", url: "https://a.org/1", title: "A" }, { type: "web_search_result", url: "https://b.org/2", title: "B" }] },
    { type: "text", text: "x", citations: [{ url: "https://b.org/2", title: "B" }] },
  ] }];
  const src = collectSources(msgs);
  assert.equal(src[0].url, "https://b.org/2");
  const out = cleanNote({ title: "T", intro: "Giriş [2].", sections: [{ heading: "H", body: "Bir [9]. İki [1, 2]. Üç [1–2]." }], key_terms: [], summary: [], sources_used: [1, 2, 9], problem: "" }, src);
  assert.equal(out.intro, "Giriş [1].");
  assert.equal(out.sections[0].body, "Bir. İki [1, 2]. Üç [1, 2].");
  assert.deepEqual(out.sources.map((s) => s.url), ["https://a.org/1", "https://b.org/2"]);
});
