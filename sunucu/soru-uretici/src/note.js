// Yapay zekâyla sıfırdan ders notu: öğretmen konuyu yazar, isterse kendi
// kaynaklarını (metin) verir. 1) Claude web aramasıyla güvenilir kaynak bulur
// (yalnız gerçekten bulunan adresler kaynakçaya girer, uydurma kaynak olmaz),
// 2) notu bu kaynaklara [n] atıflarıyla yazar. Kaynakça biçimi (APA, MLA…)
// uygulamada uygulanır; sunucu yalnız kaynak bilgilerini döndürür.

import { LANGUAGES, RequestError } from "./lib.js";

export const NOTE_KINDS = {
  lecture: "a full lesson text that explains the topic step by step (konu anlatımı), with headings, explanations and worked examples",
  summary: "a concise topic summary (konu özeti) with the key ideas under short headings",
  tip: "a one-page 'key facts' cheat sheet (hap bilgi): short bullet points, rules, formulas and memory hooks",
  worksheet: "a student worksheet: short explanations followed by practice tasks and exercises (no answer key inside the text; put answers in a final section titled for the teacher)",
  lesson_plan: "a lesson plan for the teacher: objectives, materials, timing, opening, activities, assessment and homework",
  study_guide: "an exam study guide: what to know, typical question types, common mistakes, and a short self-check",
  qa: "a question-and-answer style note: the topic explained through clear questions each followed by its answer",
  case_study: "a case-study based note: a realistic case or scenario that the topic is taught through, followed by analysis",
};

export const NOTE_LENGTHS = { short: 450, medium: 1000, long: 1900, very_long: 3200 };

export const NOTE_EXTRAS = {
  examples: "worked examples",
  glossary: "a glossary of key terms (also return them in key_terms)",
  summary: "a short summary at the end (also return its points in summary)",
  check: "3–6 self-check questions at the end with short answers",
  misconceptions: "common misconceptions and why they are wrong",
  activities: "classroom activities or experiments",
  timeline: "a timeline or ordered steps where the topic allows",
  formulas: "a formula / rule box",
  real_life: "real-life connections and applications",
  differentiation: "notes for support and extension (easier / more advanced learners)",
};

export const NOTE_LIMITS = { maxMaterials: 4, maxMaterialChars: 60000, maxSources: 12 };

const str = (v, max = 400) => (typeof v === "string" ? v.trim().slice(0, max) : "");

/** "Not yaz" isteğini doğrular. */
export function parseNoteRequest(body) {
  if (!body || typeof body !== "object") throw new RequestError("bad_request", "JSON body expected");
  const topic = str(body.topic, 400);
  if (topic.length < 3) throw new RequestError("too_short", "Write the topic of the note");
  const mats = Array.isArray(body.materials) ? body.materials.slice(0, NOTE_LIMITS.maxMaterials) : [];
  let total = 0;
  const materials = [];
  for (const m of mats) {
    const text = str(m?.text, NOTE_LIMITS.maxMaterialChars);
    if (!text) continue;
    total += text.length;
    if (total > NOTE_LIMITS.maxMaterialChars) throw new RequestError("too_long", "Source materials are too long");
    materials.push({ title: str(m?.title, 200) || "Teacher material", text });
  }
  const c = body.custom_style && typeof body.custom_style === "object" ? body.custom_style : null;
  return {
    mode: "note",
    topic,
    subject: str(body.subject, 120),
    grade: str(body.grade, 120),
    curriculum: str(body.curriculum, 300),
    outcomes: str(body.outcomes, 2000),
    kind: NOTE_KINDS[body.kind] ? body.kind : "lecture",
    length: NOTE_LENGTHS[body.length] ? body.length : "medium",
    extras: Array.isArray(body.extras) ? Object.keys(NOTE_EXTRAS).filter((e) => body.extras.includes(e)) : [],
    lang: LANGUAGES[body.lang] ? body.lang : "tr",
    kids: body.audience === "kids",
    web: body.web !== false,
    instructions: str(body.instructions, 2000),
    style: c ? { description: str(c.description, 3000), example: str(c.example, 8000) } : null,
    materials,
    count: 1,
  };
}

/** Not yazmanın kotadan düşen hakkı (soru hakkı cinsinden). */
export const noteCost = (req) => (req.length === "very_long" ? 8 : 5);

export const RESEARCH_PROMPT = `You are a careful research assistant for a teacher who is preparing lesson notes. Use web search to find reliable, citable sources on the topic: official curriculum and ministry pages, university and museum pages, scientific bodies, reputable encyclopedias and textbooks, government statistics. Prefer sources in the requested language and the teacher's country when they are reliable, plus strong international sources. Avoid forums, content farms, AI-generated pages and pages selling test answers.
Then write compact research notes: the key facts, definitions, numbers, dates and explanations a teacher needs, each followed by the URL it came from in square brackets. Do not invent anything a source does not support.`;

export const NOTE_PROMPT = `You are an expert teacher and textbook author. Write an original lesson note for another teacher, who will publish it under their own name and use it to teach and to write exam questions.

Rules:
- Accurate, age-appropriate and well structured: an introduction, sections with clear headings, then the requested extras. Explain, do not just list.
- Base the facts on the numbered sources given. After every sentence or bullet that uses a source, put its number in square brackets, e.g. [2] or [1, 3]. Use only the numbers in the source list; never invent a source, author, title, URL or year. General classroom knowledge that needs no source may stay uncited.
- If no sources are given, write from well-established knowledge and leave the citations out; do not make up references.
- Do not copy long passages from sources; write in your own words (short quoted definitions are fine, in quotation marks, with a citation).
- Plain text in "body": paragraphs separated by a blank line; bullet lines start with "• "; numbered steps "1. ". No Markdown symbols (#, **, _), no LaTeX; formulas with ordinary characters (x², √, π, ≤, →). Small tables as lines with " | " between cells.
- "sources_used" lists every source number you cited.
- If the topic is not suitable for school or professional teaching, return empty sections and explain in "problem". Otherwise "problem" is an empty string.`;

/** 1. adım: web aramasıyla araştırma isteği. */
export function researchContent(req) {
  const lang = LANGUAGES[req.lang];
  const meta = [
    `Topic: ${req.topic}`,
    req.subject && `Subject: ${req.subject}`,
    req.grade && `Grade / level: ${req.grade}`,
    req.curriculum && `Curriculum / exam: ${req.curriculum}`,
    req.outcomes && `Learning outcomes:\n${req.outcomes}`,
  ].filter(Boolean);
  return `${meta.join("\n")}\n\nThe note will be written in ${lang}. Search the web (at most 5 searches) and write the research notes.`;
}

/** Arama yanıtından gerçekten bulunan kaynakları toplar (alıntılananlar önce). */
export function collectSources(messages) {
  const cited = new Map();
  const found = new Map();
  for (const msg of messages) {
    for (const b of msg?.content ?? []) {
      if (b?.type === "web_search_tool_result" && Array.isArray(b.content)) {
        for (const r of b.content) {
          if (r?.type === "web_search_result" && typeof r.url === "string" && /^https?:\/\//.test(r.url) && !found.has(r.url)) {
            found.set(r.url, { title: str(r.title, 300), url: r.url, page_age: str(r.page_age, 60) });
          }
        }
      }
      if (b?.type === "text" && Array.isArray(b.citations)) {
        for (const c of b.citations) {
          if (typeof c?.url === "string" && /^https?:\/\//.test(c.url) && !cited.has(c.url)) {
            cited.set(c.url, { title: str(c.title, 300), url: c.url, page_age: "" });
          }
        }
      }
    }
  }
  const out = [...cited.values()];
  for (const [u, s] of found) {
    if (!cited.has(u)) out.push(s);
    else Object.assign(cited.get(u), { page_age: s.page_age, title: cited.get(u).title || s.title });
  }
  return out.slice(0, NOTE_LIMITS.maxSources);
}

/** Araştırma yanıtının metni (atıf blokları birleştirilir). */
export function researchText(messages) {
  return messages
    .flatMap((m) => m?.content ?? [])
    .filter((b) => b?.type === "text")
    .map((b) => b.text)
    .join("")
    .slice(0, 40000);
}

/** 2. adım: notu yazdırma isteği. sources: [{title,url,kind}] numaralı liste. */
export function noteContent(req, sources, research) {
  const lang = LANGUAGES[req.lang];
  const words = NOTE_LENGTHS[req.length];
  let t = "";
  t += [
    `Topic: ${req.topic}`,
    req.subject && `Subject: ${req.subject}`,
    req.grade && `Grade / level: ${req.grade}`,
    req.curriculum && `Curriculum / exam: ${req.curriculum} (align the scope and terminology with it)`,
    req.outcomes && `Learning outcomes to cover:\n${req.outcomes}`,
  ]
    .filter(Boolean)
    .join("\n");
  t += `\n\nKind of note: ${NOTE_KINDS[req.kind]}.`;
  t += `\nLength: about ${words} words in the sections.`;
  if (req.extras.length) t += `\nInclude: ${req.extras.map((e) => NOTE_EXTRAS[e]).join("; ")}.`;
  if (req.kids) t += `\nAudience: young primary-school children; very simple sentences and everyday examples.`;
  if (req.style?.description) t += `\n\nThe teacher's own note style (follow it):\n<style>\n${req.style.description}\n</style>`;
  if (req.style?.example) t += `\n\nAn example of the teacher's notes, for STYLE only (do not copy its content):\n<style_example>\n${req.style.example}\n</style_example>`;
  if (req.instructions) t += `\n\nThe teacher's extra instructions:\n${req.instructions}`;
  if (sources.length) {
    t += `\n\nNumbered sources (cite only these numbers):\n`;
    t += sources.map((s, i) => `[${i + 1}] ${s.title || s.url}${s.url ? ` — ${s.url}` : " (teacher's own material)"}`).join("\n");
  } else {
    t += `\n\nNo sources are available; do not add citations or references.`;
  }
  for (const [i, s] of sources.entries()) {
    if (s.text) t += `\n\n<source n="${i + 1}" title="${s.title.replace(/"/g, "'")}">\n${s.text}\n</source>`;
  }
  if (research) t += `\n\n<research_notes>\n${research}\n</research_notes>\nIn the research notes, a URL in brackets tells you which numbered source a fact comes from.`;
  t += `\n\nWrite everything (title, sections, terms, summary, problem) in ${lang}.`;
  return [{ type: "text", text: t }];
}

export function noteSchema() {
  return {
    type: "object",
    additionalProperties: false,
    required: ["title", "intro", "sections", "key_terms", "summary", "sources_used", "problem"],
    properties: {
      title: { type: "string" },
      intro: { type: "string" },
      sections: {
        type: "array",
        items: {
          type: "object",
          additionalProperties: false,
          required: ["heading", "body"],
          properties: { heading: { type: "string" }, body: { type: "string" } },
        },
      },
      key_terms: {
        type: "array",
        items: {
          type: "object",
          additionalProperties: false,
          required: ["term", "definition"],
          properties: { term: { type: "string" }, definition: { type: "string" } },
        },
      },
      summary: { type: "array", items: { type: "string" } },
      sources_used: { type: "array", items: { type: "integer" } },
      problem: { type: "string" },
    },
  };
}

/** Atıf numaralarını yalnız kullanılan kaynaklara göre yeniden sıralar. */
export function cleanNote(parsed, sources) {
  const used = [];
  const map = new Map();
  const note = (n) => {
    if (!Number.isInteger(n) || n < 1 || n > sources.length) return null;
    if (!map.has(n)) {
      map.set(n, used.length + 1);
      used.push(sources[n - 1]);
    }
    return map.get(n);
  };
  // Önce metindeki sıraya göre numaralandır (okuyucu [1]'den başlasın).
  const fix = (text) =>
    str(text, 30000).replace(/\s*\[(\d+(?:\s*[,;–-]\s*\d+)*)\]/g, (_, list) => {
      const nums = list
        .split(/[,;]/)
        .flatMap((p) => {
          const r = p.split(/[–-]/).map((x) => parseInt(x, 10));
          if (r.length === 2 && r[1] >= r[0] && r[1] - r[0] < 10) return Array.from({ length: r[1] - r[0] + 1 }, (_, k) => r[0] + k);
          return [r[0]];
        })
        .map(note)
        .filter((x) => x != null);
      const uniq = [...new Set(nums)].sort((a, b) => a - b);
      return uniq.length ? ` [${uniq.join(", ")}]` : "";
    });
  const intro = fix(parsed?.intro);
  const sections = (Array.isArray(parsed?.sections) ? parsed.sections : [])
    .map((s) => ({ heading: str(s?.heading, 200), body: fix(s?.body) }))
    .filter((s) => s.heading || s.body)
    .slice(0, 40);
  return {
    title: str(parsed?.title, 200),
    intro,
    sections,
    key_terms: (Array.isArray(parsed?.key_terms) ? parsed.key_terms : [])
      .map((k) => ({ term: str(k?.term, 120), definition: str(k?.definition, 600) }))
      .filter((k) => k.term && k.definition)
      .slice(0, 40),
    summary: (Array.isArray(parsed?.summary) ? parsed.summary : []).map((x) => str(x, 600)).filter(Boolean).slice(0, 20),
    sources: used.map((s) => ({ title: s.title, url: s.url || "", page_age: s.page_age || "", material: !s.url })),
    problem: str(parsed?.problem, 600),
  };
}

/**
 * Notu yazar: araştırma (web araması, isteğe bağlı) + yazma. client: Anthropic.
 * Web araması kullanılamazsa (kapalı ya da hata) yalnız öğretmenin kaynaklarıyla yazar.
 */
export async function writeNote(client, model, req, { hasFallback = false } = {}) {
  let webSources = [];
  let research = "";
  let webOk = false;
  if (req.web) {
    try {
      const messages = [{ role: "user", content: researchContent(req) }];
      const transcript = [];
      for (let i = 0; i < 4; i++) {
        const r = await client.messages
          .stream({
            model,
            max_tokens: 16000,
            system: RESEARCH_PROMPT,
            messages,
            tools: [{ type: "web_search_20260318", name: "web_search", max_uses: 5 }],
            output_config: { effort: "low" },
          })
          .finalMessage();
        transcript.push(r);
        if (r.stop_reason !== "pause_turn") break;
        messages.push({ role: "assistant", content: r.content });
      }
      webSources = collectSources(transcript);
      research = researchText(transcript);
      webOk = webSources.length > 0;
    } catch (e) {
      console.error("note research failed", e?.status, String(e?.message || e));
    }
  }
  const sources = [...req.materials.map((m) => ({ title: m.title, url: "", text: m.text })), ...webSources];
  const params = {
    model,
    max_tokens: 32000,
    system: NOTE_PROMPT,
    messages: [{ role: "user", content: noteContent(req, sources, research) }],
    output_config: { effort: "medium", format: { type: "json_schema", schema: noteSchema() } },
  };
  const response = hasFallback
    ? await client.beta.messages.stream({ ...params, betas: ["server-side-fallback-2026-07-01"], fallbacks: "default" }).finalMessage()
    : await client.messages.stream(params).finalMessage();
  return { response, sources, webOk };
}
