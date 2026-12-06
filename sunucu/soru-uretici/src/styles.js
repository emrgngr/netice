// Soru tarzları: öğretmen "Hangi sınavın tarzında?" seçer. Sorular hiçbir
// sınavdan KOPYALANMAZ; yalnız biçim, dil, bilişsel düzey ve kurgu örnek alınır.
// Öğretmenin kendi tarzı (tarif + örnek sorular) "custom" ile gelir.

/** Hazır tarzlar: kısa, İngilizce, modelin bildiği genel özellikler. */
export const EXAM_STYLES = {
  classroom: "an ordinary classroom quiz or school exam written by a teacher",
  // Türkiye
  meb_written:
    "Turkish Ministry of National Education (MEB) school written exams (ortak yazılı): clear stems tied to curriculum learning outcomes, skill-based items with short real-life contexts, a mix of recall and reasoning",
  lgs:
    "Turkey's LGS (high-school entrance exam, grade 8): 4 choices; skill-based 'new generation' items with a real-life scenario, table, graph or diagram to read and interpret, multi-step reasoning, a heavy reading load, few pure-recall items",
  tyt:
    "Turkey's ÖSYM TYT (basic proficiency test): 5 choices; concise but reasoning-heavy stems, interpretation of short texts, tables and graphs, premise items (I, II, III with combined choices) where natural",
  ayt:
    "Turkey's ÖSYM AYT (field proficiency test): 5 choices; deeper field knowledge, multi-step problems, premise items (I, II, III), careful distractors built on common misconceptions",
  kpss:
    "Turkey's ÖSYM KPSS (public personnel selection exam): 5 choices; precise factual and conceptual knowledge, premise items (I, II, III), 'which of the following is NOT …' stems emphasised in capitals",
  ales: "Turkey's ÖSYM ALES (graduate admission test): 5 choices; verbal reasoning and quantitative reasoning, problem solving with short data sets",
  yds: "Turkey's ÖSYM YDS / YÖKDİL (foreign language proficiency): 5 choices; vocabulary in context, grammar, cloze, sentence completion, reading comprehension, translation and paragraph completion",
  msu: "Turkey's MSÜ (military schools entrance): 5 choices, TYT-like reasoning items across subjects",
  pa: "Turkish Police Academy entrance exams: 5 choices; general ability, general culture and field items with clear, unambiguous stems",
  // Uluslararası
  pisa:
    "OECD PISA: an authentic real-world stimulus (text, table, chart or diagram) followed by items that test applying knowledge and reasoning; open responses ask students to explain or justify",
  timss: "IEA TIMSS: curriculum-based mathematics and science items at knowing, applying and reasoning levels, many with diagrams or data",
  pirls: "IEA PIRLS: reading literacy items about a short literary or informational passage (retrieve, infer, interpret, evaluate)",
  sat: "the US SAT: 4 choices; evidence-based reading and writing, data and graph interpretation, algebra and problem solving in context",
  act: "the US ACT: straightforward but time-pressured items in English, mathematics, reading and science reasoning with data representations",
  ap: "US Advanced Placement exams: college-level multiple choice built on stimulus material plus free-response questions that require explanation",
  ib: "International Baccalaureate (IB) Diploma exams: command terms (define, explain, evaluate, discuss), structured multi-part questions with marks",
  igcse: "Cambridge IGCSE / O Level: structured questions with mark allocations, command words, diagrams and calculations",
  alevel: "UK A-Level: structured and extended-response questions with mark schemes, multi-step calculations and evaluation",
  gcse: "UK GCSE: graded structured questions with command words and mark allocations, from short recall to extended answers",
  abitur: "German Abitur: complex tasks with operators (nennen, erläutern, beurteilen), material-based analysis and justification",
  bac: "French baccalauréat: structured exercises and document-based questions requiring justified reasoning",
  maturita: "Italian Maturità: written tests with structured problems and analysis of given texts or data",
  selectividad: "Spanish PAU / Selectividad (university entrance): structured problems and short essay questions on the national curriculum",
  enem: "Brazil's ENEM: 5 choices; interdisciplinary, contextualised items with a text, image, chart or real-life situation, competence-based",
  gaokao: "China's Gaokao: rigorous curriculum-based items, multi-step problems, high precision and difficulty",
  suneung: "South Korea's CSAT (Suneung): 5 choices; demanding reasoning with long passages, data and multi-condition problems",
  kyotsu: "Japan's Common Test for University Admissions (Kyōtsū Tesuto): thinking-skill items based on dialogues, documents and data, multi-part",
  jee: "India's JEE: 4 choices plus numerical-answer items; multi-concept physics, chemistry and mathematics problems",
  neet: "India's NEET: 4 choices; NCERT-based biology, chemistry and physics with assertion-reason and statement-based items",
  cbse: "India's CBSE board exams: competency-based items, case-based questions, assertion-reason and short/long answer questions",
  utbk: "Indonesia's UTBK-SNBT: 5 choices; scholastic reasoning, literacy and quantitative reasoning in context",
  ege: "Russia's EGE (Unified State Exam): short-answer tasks followed by extended-answer tasks with full solutions",
  az_dim: "Azerbaijan's DİM (State Examination Center) entrance and graduation exams: 5 choices plus open items, curriculum-based",
  arab_thanawiya: "Arab secondary-school leaving exams (Thanawiya Amma / Tawjihi): curriculum-based items with direct recall and structured problems",
  gre: "GRE: verbal and quantitative reasoning, text completion, sentence equivalence, data interpretation",
  gmat: "GMAT: data insights, quantitative and verbal reasoning, critical reasoning arguments",
  ielts: "IELTS / TOEFL style language items: reading passages with question sets, vocabulary and grammar in context",
  university: "university course midterm and final exams: conceptual depth, problem solving, application and analysis",
  vocational: "vocational and professional training exams: practical, workplace-based scenarios and procedures",
};

/** Biçim ekleri: öğretmen işaretler. */
export const FORMATS = {
  premise: "premise items: list statements I, II, III (and IV if useful) in the stem and give combined choices such as 'I and II only'",
  context: "context / scenario items: start from a short realistic situation, case or story that the student must reason about",
  data: "data items: include a small table (as plain text rows) or a described chart in the stem that must be read and interpreted",
  passage: "passage-based items: give a short passage and ask about it",
  negative: "some negative stems ('which is NOT…'), with the negation in CAPITALS",
  assertion: "assertion–reason items (statement A, reason R; choices on whether each is true and whether R explains A)",
  multi_step: "multi-step problems that need two or more reasoning steps",
  misconception: "distractors built on well-known student misconceptions",
  real_life: "real-life, everyday applications of the topic",
};

export const COGNITIVE = ["remember", "understand", "apply", "analyze", "evaluate", "create"];

const str = (v, max) => (typeof v === "string" ? v.trim().slice(0, max) : "");

/** Tarz seçeneklerini doğrular. */
export function parseStyle(body) {
  const style = EXAM_STYLES[body?.style] ? body.style : "classroom";
  const formats = Array.isArray(body?.formats) ? Object.keys(FORMATS).filter((f) => body.formats.includes(f)) : [];
  const cognitive = Array.isArray(body?.cognitive) ? COGNITIVE.filter((c) => body.cognitive.includes(c)) : [];
  const c = body?.custom_style && typeof body.custom_style === "object" ? body.custom_style : null;
  const custom = c
    ? {
        name: str(c.name, 120),
        description: str(c.description, 3000),
        examples: str(c.examples, 12000),
      }
    : null;
  const hasCustom = custom && (custom.description || custom.examples);
  const focus = str(body?.focus, 1500);
  const sections = Array.isArray(body?.sections)
    ? body.sections.filter((s) => typeof s === "string" && s.trim()).slice(0, 40).map((s) => s.trim().slice(0, 200))
    : [];
  const figures = body?.figures === true;
  return { style, formats, cognitive, custom: hasCustom ? custom : null, focus, sections, figures };
}

/** İsteme eklenecek tarz, odak ve şekil yönergeleri (boşsa ""). */
export function styleText(s) {
  if (!s) return "";
  const out = [];
  if (s.custom) {
    out.push(
      `Question style: the teacher defined their own style${s.custom.name ? ` ("${s.custom.name}")` : ""}. Follow it closely: the same structure, length of stems, kind of context, tone, choice format and cognitive demand.` +
        (s.custom.description ? `\n<teacher_style_description>\n${s.custom.description}\n</teacher_style_description>` : "") +
        (s.custom.examples
          ? `\n<teacher_example_questions>\n${s.custom.examples}\n</teacher_example_questions>\nThese examples only show the STYLE. Never copy them, never reuse their content or numbers; write new questions about the note.`
          : ""),
    );
  } else if (s.style !== "classroom") {
    out.push(
      `Question style: write in the style of ${EXAM_STYLES[s.style]}. Model only the form, language, structure and cognitive demand of that exam. Never copy, quote or reconstruct any real exam question; every question must be original and based on the note.`,
    );
  }
  if (s.formats.length) out.push(`Include these item formats where the material allows: ${s.formats.map((f) => FORMATS[f]).join("; ")}.`);
  if (s.cognitive.length)
    out.push(`Target these thinking levels (revised Bloom's taxonomy), spread over the set: ${s.cognitive.join(", ")}.`);
  if (s.sections.length) out.push(`Write questions ONLY about these parts of the note: ${s.sections.map((x) => `"${x}"`).join(", ")}.`);
  if (s.focus) out.push(`The teacher asks to focus on: ${s.focus}`);
  if (s.figures) out.push(FIGURE_RULES);
  return out.join("\n\n");
}

export const FIGURE_RULES = `Figures: where a figure makes the question better (geometry shapes, function graphs, bar/line/pie charts, number lines, coordinate planes, diagrams of processes, circuits, maps of simple layouts, tables drawn as a figure), draw it in "figure_svg" as one self-contained SVG and refer to it in the stem (e.g. "In the figure, …"). Aim for about a third to a half of the questions with a figure when the topic is visual or numerical; none when it adds nothing.
SVG rules: root <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 W H"> with W ≤ 640 and H ≤ 420; only basic shapes, paths, lines, polylines, polygons, circles, ellipses, rect, text, g; black or dark grey strokes (stroke-width 1.5–2.5) on a white or transparent background, at most one light fill colour; font-family="sans-serif", font-size 13–16; label points, axes and values clearly; everything drawn must be mathematically and factually correct and consistent with the stem and the answer; no scripts, no images, no links, no foreignObject, no CSS. If a question has no figure, "figure_svg" is an empty string.`;

/** Modelin döndürdüğü SVG'yi güvenli hale getirir; uygun değilse "". */
export function cleanSvg(v) {
  if (typeof v !== "string") return "";
  let s = v.trim();
  if (!s || s.length > 40000) return "";
  const start = s.indexOf("<svg");
  const end = s.lastIndexOf("</svg>");
  if (start < 0 || end < start) return "";
  s = s.slice(start, end + 6);
  if (/<\s*(script|foreignObject|image|iframe|object|embed|use|style|a)\b/i.test(s)) return "";
  if (/\son[a-z]+\s*=/i.test(s) || /javascript:|data:|https?:\/\/(?!www\.w3\.org)/i.test(s)) return "";
  if (!/xmlns=/.test(s.slice(0, 200))) s = s.replace("<svg", '<svg xmlns="http://www.w3.org/2000/svg"');
  return s;
}
