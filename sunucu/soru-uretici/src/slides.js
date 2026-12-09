// Netice sunum hazırlayıcı: kütüphanedeki belgeden (metin + sayfa görselleri)
// ders sunumu çıkarır. Sunum belgenin en can alıcı yerlerinden oluşur:
// hap bilgiler, tanımlar, karşılaştırmalar, sayılar, adımlar, "unutma"
// uyarıları ve sonda özet. İstenirse kontrol soruları da eklenir.

import { LANGUAGES } from "./lib.js";

export const SLIDE_TYPES = [
  "section", // bölüm ara başlığı
  "bullets", // başlık + 3–6 kısa madde
  "key_fact", // hap bilgi: tek, akılda kalan cümle
  "definition", // kavram + tanım
  "compare", // iki sütunlu karşılaştırma
  "stats", // 1–4 önemli sayı / tarih
  "steps", // sıralı süreç
  "remember", // "Unutma!" / sık yapılan hata
  "quote", // belgeden alıntı
  "example", // çözümlü örnek
  "question", // kontrol sorusu (çoktan seçmeli)
  "summary", // özet maddeleri
  "timeline", // zaman çizelgesi (tarih/dönem + olay)
  "chart", // sayısal karşılaştırma grafiği (çubuk)
  "concept_map", // kavram haritası (merkez kavram + ilişkili kavramlar)
  "cycle", // döngü şeması (birbirini izleyen evreler)
];

// Anlatım dili. Varsayılan akademik: kullanıcı (2026-12-09) sunumların daha
// profesyonel ve akademik bir dille hazırlanmasını istedi.
export const SLIDE_TONES = {
  academic:
    "Register: formal, academic and professional, as in a university lecture or an official training seminar. Use precise disciplinary terminology, objective third-person statements and complete, well-formed noun phrases; no slang, no exclamation marks, no emojis, no rhetorical questions, no chatty or motivational wording. Prefer neutral labels such as \"Key principle\", \"Important consideration\", \"Conclusion and evaluation\" over informal ones like \"Don't forget!\" or \"Fun fact\" (translated into the deck language). For legal and regulatory texts cite the article, paragraph and clause numbers exactly (e.g. \"Art. 12/2\") and keep the legal terms verbatim. Speaker notes are written as a concise, scholarly explanation.",
  plain: "Register: clear, friendly and plain; short everyday sentences that are easy to follow.",
};

export const SLIDE_STYLES = {
  // Hap bilgi ağırlıklı: kısa, vurucu, ezber kartı gibi.
  hap: "Make it a rapid-review deck of bite-size key facts (\"hap bilgi\"). Prefer key_fact, definition, stats, remember and compact bullets; every slide must be readable in 10 seconds.",
  // Özet: konunun bütününü kısa tutarak anlatır.
  ozet: "Make it a concise summary deck that covers the whole document in order, one main idea per slide, ending with a summary slide.",
  // Anlatım: derste anlatmak için, örnek ve açıklamalarla.
  anlatim: "Make it a teaching deck for presenting the lesson in class: introduce each idea, give an example or comparison where useful, and put the explanation the presenter will say in the speaker notes.",
  // Tekrar: sınav öncesi; sık hatalar ve kontrol soruları öne çıkar.
  tekrar: "Make it an exam-review deck: highlight the most testable points, common mistakes (remember slides) and short check questions.",
};

export const SLIDES_LIMITS = { min: 4, max: 40, maxQuestions: 10 };

const str = (v, max = 400) => (typeof v === "string" ? v.trim().slice(0, max) : "");

/** Sunum isteğinin ek alanları (parseRequest'in çıktısına eklenir). */
export function parseSlidesOptions(body) {
  const count = Math.round(Number(body.count) || 12);
  if (count < SLIDES_LIMITS.min || count > SLIDES_LIMITS.max) {
    const e = new Error(`count must be ${SLIDES_LIMITS.min}-${SLIDES_LIMITS.max}`);
    e.code = "bad_count";
    throw e;
  }
  const questions = Math.max(0, Math.min(SLIDES_LIMITS.maxQuestions, Math.round(Number(body.questions) || 0)));
  return {
    count,
    style: SLIDE_STYLES[body.style] ? body.style : "hap",
    questions,
    notes: body.notes !== false,
    audience: str(body.audience_level, 60),
    tone: SLIDE_TONES[body.tone] ? body.tone : "academic",
  };
}

export const SLIDES_PROMPT = `You are an expert instructional designer and subject-matter academic who turns a teacher's or student's document into a clear, professional lesson presentation.

Principles:
- Build the deck from the MOST IMPORTANT, most emphasised and most testable parts of the document: core concepts, definitions, rules, formulas, key dates and numbers, cause–effect links, contrasts, processes and typical mistakes. Skip filler, repetition, page headers, exercises lists and administrative text.
- Stay faithful to the document. Do not add facts that are not in it (you may rephrase, shorten and structure).
- One idea per slide. Titles are short (max 8 words). Bullets are short phrases (max ~14 words), 3–6 per slide, never full paragraphs.
- Mark the single most important word or phrase of a line with **double asterisks** so it can be highlighted (at most one or two highlights per line, never whole sentences).
- Vary the slide types so the deck is engaging: section, bullets, key_fact, definition, compare, stats, steps, remember, quote, example, question, summary.
- "key_fact" is a "hap bilgi": one memorable sentence (max ~25 words) with a short label in "title" (e.g. "Key principle", or the concept name, in the deck language).
- "definition": "term" is the concept, "text" its definition in one or two sentences.
- "compare": two columns in "left" and "right", each with a short "title" and 2–5 "points".
- "stats": 1–4 items in "stats", each a short "value" (number, date, formula) and a "label".
- "steps": the ordered steps in "points" (3–7).
- "remember": a warning or common mistake in "text" ("title" such as "Important consideration" in the academic register or "Don't forget!" in the plain register, in the deck language).
- "quote": a short, important sentence copied from the document in "text", with its place (section/page) in "source".
- "example": a worked example: the task in "text", the solution steps in "points".
- "question": a multiple-choice check question in "text", 4 "choices" without letters, "answer" = 0-based index of the right choice, a one-sentence "explanation".
- "summary" (always the last slide): 3–7 takeaway points.
- Visualise wherever the content allows it; a good deck has at least one visual slide for every 5 content slides when the document offers suitable material:
  - "timeline": chronological events, periods, legal amendments or historical stages: 3–8 items in "stats", "value" = date or period, "label" = the event (max ~12 words).
  - "chart": numeric data that can be compared (amounts, percentages, durations, penalties, populations): 2–8 items in "stats", "value" = the number with its unit (all items in the same unit), "label" = the category; "text" = one-line caption naming the measure.
  - "concept_map": a central concept and its related concepts: "term" = central concept, 3–6 "points" of the form "Related concept: relation in a few words".
  - "cycle": a recurring process whose last stage leads back to the first: 3–6 short stage names in "points".
  Use these only with real data from the document; never invent numbers or dates.
- "notes": what the presenter can say for this slide, 1–4 sentences (empty string if notes are not wanted).
- "source": where in the document this comes from (heading or page), or empty.
- Every field must be present; use "" or [] for fields that do not apply to the slide type, and -1 for "answer" when the slide is not a question.
- Plain text only besides the ** highlights: no Markdown headings, no LaTeX (write x², √, π, ≤).`;

export function buildSlidesContent(req) {
  const n = req.note;
  const o = req.slides;
  const blocks = [];
  for (const im of n.images) {
    blocks.push({ type: "image", source: { type: "base64", media_type: im.type, data: im.data } });
  }
  const meta = [
    n.subject && `Subject: ${n.subject}`,
    n.grade && `Grade / level: ${n.grade}`,
    n.topic && `Topic: ${n.topic}`,
    n.outcome && `Learning outcome: ${n.outcome}`,
    n.title && `Document title: ${n.title}`,
    o.audience && `Audience: ${o.audience}`,
  ].filter(Boolean);
  let text = "";
  if (meta.length) text += meta.join("\n") + "\n\n";
  if (n.text) text += `<document>\n${n.text}\n</document>\n\n`;
  if (n.images.length) text += `The document also has ${n.images.length} page image(s) above.\n\n`;
  if (req.kids) text += "Audience: young primary-school children. Use very simple words, short lines and friendly titles.\n\n";
  else text += `${SLIDE_TONES[o.tone] || SLIDE_TONES.academic}\n\n`;
  text += `${SLIDE_STYLES[o.style]}\n`;
  text += `Write about ${o.count} content slides (not counting the cover, which you describe only with "title" and "subtitle").`;
  text += o.questions > 0 ? ` Include exactly ${o.questions} "question" slide(s), spread through the deck after the related content.` : ` Do not include "question" slides.`;
  text += o.notes ? " Fill \"notes\" for every slide." : " Leave \"notes\" empty.";
  text += ` Write everything in ${LANGUAGES[req.lang]}.`;
  blocks.push({ type: "text", text });
  return blocks;
}

export function slidesSchema() {
  const strArr = { type: "array", items: { type: "string" } };
  const column = {
    type: "object",
    additionalProperties: false,
    required: ["title", "points"],
    properties: { title: { type: "string" }, points: strArr },
  };
  return {
    type: "object",
    additionalProperties: false,
    required: ["title", "subtitle", "slides", "note_problem"],
    properties: {
      title: { type: "string" },
      subtitle: { type: "string" },
      note_problem: { type: "string" },
      slides: {
        type: "array",
        items: {
          type: "object",
          additionalProperties: false,
          required: ["type", "title", "text", "term", "points", "left", "right", "stats", "choices", "answer", "explanation", "notes", "source"],
          properties: {
            type: { type: "string", enum: SLIDE_TYPES },
            title: { type: "string" },
            text: { type: "string" },
            term: { type: "string" },
            points: strArr,
            left: column,
            right: column,
            stats: {
              type: "array",
              items: {
                type: "object",
                additionalProperties: false,
                required: ["value", "label"],
                properties: { value: { type: "string" }, label: { type: "string" } },
              },
            },
            choices: strArr,
            answer: { type: "integer" },
            explanation: { type: "string" },
            notes: { type: "string" },
            source: { type: "string" },
          },
        },
      },
    },
  };
}

const list = (v, n, max) =>
  (Array.isArray(v) ? v : [])
    .map((s) => str(s, max))
    .filter(Boolean)
    .slice(0, n);

/** Modelin sunumunu temizler: boş ya da bozuk slaytları atar. */
export function cleanSlides(parsed, req) {
  const out = [];
  const o = req.slides;
  let questions = 0;
  for (const s of Array.isArray(parsed?.slides) ? parsed.slides : []) {
    const type = SLIDE_TYPES.includes(s?.type) ? s.type : "";
    if (!type) continue;
    const slide = {
      type,
      title: str(s.title, 160),
      text: str(s.text, 900),
      term: str(s.term, 160),
      points: list(s.points, 8, 300),
      left: { title: str(s.left?.title, 120), points: list(s.left?.points, 6, 240) },
      right: { title: str(s.right?.title, 120), points: list(s.right?.points, 6, 240) },
      stats: (Array.isArray(s.stats) ? s.stats : [])
        .map((x) => ({ value: str(x?.value, 40), label: str(x?.label, 160) }))
        .filter((x) => x.value)
        .slice(0, type === "timeline" || type === "chart" ? 8 : 4),
      choices: [],
      answer: -1,
      explanation: "",
      notes: o.notes ? str(s.notes, 1500) : "",
      source: str(s.source, 160),
    };
    const ok = {
      section: () => slide.title,
      bullets: () => slide.points.length > 0,
      key_fact: () => slide.text,
      definition: () => slide.term && slide.text,
      compare: () => slide.left.points.length && slide.right.points.length,
      stats: () => slide.stats.length > 0,
      steps: () => slide.points.length >= 2,
      remember: () => slide.text,
      quote: () => slide.text,
      example: () => slide.text,
      summary: () => slide.points.length > 0,
      timeline: () => slide.stats.length >= 2,
      chart: () => slide.stats.filter((x) => /\d/.test(x.value)).length >= 2,
      concept_map: () => slide.term && slide.points.length >= 2,
      cycle: () => slide.points.length >= 3,
      question: () => {
        const ch = list(s.choices, 5, 300);
        const a = Number.isInteger(s.answer) ? s.answer : -1;
        if (!slide.text || ch.length < 2 || a < 0 || a >= ch.length) return false;
        if (questions >= o.questions) return false;
        questions++;
        slide.choices = ch;
        slide.answer = a;
        slide.explanation = str(s.explanation, 600);
        return true;
      },
    }[type]();
    if (!ok) continue;
    out.push(slide);
    if (out.length >= SLIDES_LIMITS.max + SLIDES_LIMITS.maxQuestions) break;
  }
  return {
    title: str(parsed?.title, 200),
    subtitle: str(parsed?.subtitle, 300),
    slides: out,
    problem: str(parsed?.note_problem, 600),
  };
}

/** Kotadan düşülecek: 5 slayt = 1 hak (yukarı yuvarlanır), en az 1. */
export const slidesCost = (n) => Math.max(1, Math.ceil(n / 5));
