// Netice Sınav yapay zekâ asistanı (POST /sinav): öğrenci uygulaması için.
//
// İşler:
//   explain  "Yanlışımı açıkla": soru, şıklar, doğru cevap ve öğrencinin cevabı → adım adım anlatım
//   photo    "Fotoğraftan soru": çözemediği sorunun fotoğrafı → adım adım çözüm (cevabı en sonda)
//   plan     "Haftalık plan": sınav, kalan gün, zayıf konular, günlük hedef → 7 günlük plan
//   podcast  "Podcast": not ya da konu metni → iki sunuculu, gerçekten özetlenmiş sohbet metni
//   summary  "Özet çıkar": ders notu → konu özeti, hap bilgi kartları, anahtar kavramlar ve 5 şıklı sorular
//   solve    "Çözüm yolu" (Netice Çözüm Yöntemi): soruyu anla → kademeli ipucu → adım adım çözüm →
//            şık şık inceleme → tuzak ve sınav taktiği → benzer soru. mode: full | simple | deep
//            (deep: Pro, daha güçlü model). Uygulamadaki sorularda (shared) sonuç herkes için aynıdır,
//            sunucuda saklanır ve tekrar istenince kotadan düşülmez.
//   tutanak  Netice Kolluk "Sesle tutanak" (Pro): görevlinin sesle anlattığı metin → tutanak alanlarına
//            yerleştirilmiş, resmî tutanak diliyle düzenlenmiş değerler. Bilgi uydurulmaz; metin saklanmaz.
//            Uygulama T.C. kimlik ve telefon numaralarını göndermeden önce [TC1] gibi işaretlerle gizler.
//
// Soru ve fotoğraflar saklanmaz; yalnız kota sayaçları tutulur (cihaz kimliği, ay, adet).
// Maliyet: anlatım ve plan en ucuz modelle (MODEL_LIGHT), fotoğraf çözümü orta modelle (MODEL).

export class SinavError extends Error {
  constructor(code, message, status = 400) {
    super(message);
    this.code = code;
    this.status = status;
  }
}

export const SINAV_LIMITS = {
  maxText: 4000,
  maxImageChars: 4_000_000, // ~3 MB görsel (base64)
  maxTopics: 20,
  maxPodcastText: 24000,
  maxTutanakText: 12000,
  maxTutanakFields: 40,
};

/** Podcast süresi (dakika) → hedef kelime (Türkçe ~130 kelime/dk). */
export const podcastWords = (minutes) => Math.round(minutes * 130);

/** İş başına kota birimi (fotoğraf çözümü daha pahalı model kullanır). */
export const sinavCost = (kind, req) =>
  kind === "photo" ? 3 : kind === "podcast" ? (req?.minutes >= 12 ? 3 : 2) : kind === "summary" ? 2 : kind === "solve" && req?.mode === "deep" ? 2 : 1;

/** Çözüm yolu biçimleri: full (öğretmen anlatımı), simple (daha basit), deep (derin çözüm, Pro). */
export const SOLVE_MODES = ["full", "simple", "deep"];

const str = (v, max) => (typeof v === "string" ? v.trim().slice(0, max) : "");

export function parseSinavRequest(body) {
  if (!body || typeof body !== "object") throw new SinavError("bad_request", "JSON body expected");
  const kind = body.kind;
  const lang = /^[a-z]{2}$/.test(body.lang || "") ? body.lang : "tr";
  const exam = str(body.exam, 80);
  if (kind === "explain") {
    const q = body.question && typeof body.question === "object" ? body.question : {};
    const text = str(q.text, SINAV_LIMITS.maxText);
    const options = Array.isArray(q.options) ? q.options.slice(0, 6).map((o) => str(o, 600)) : [];
    const answer = Number(q.answer);
    const chosen = q.chosen === null || q.chosen === undefined ? -1 : Number(q.chosen);
    if (text.length < 5 || options.length < 2 || !(answer >= 0 && answer < options.length)) {
      throw new SinavError("bad_question", "Question, options and answer are required");
    }
    return { kind, lang, exam, question: { text, options, answer, chosen: chosen >= 0 && chosen < options.length ? chosen : -1, explanation: str(q.explanation, 2000) } };
  }
  if (kind === "solve") {
    const q = body.question && typeof body.question === "object" ? body.question : {};
    const text = str(q.text, SINAV_LIMITS.maxText);
    const options = Array.isArray(q.options) ? q.options.slice(0, 6).map((o) => str(o, 600)) : [];
    const answer = Number(q.answer);
    const chosen = q.chosen === null || q.chosen === undefined ? -1 : Number(q.chosen);
    if (text.length < 5 || options.length < 2 || !(answer >= 0 && answer < options.length)) {
      throw new SinavError("bad_question", "Question, options and answer are required");
    }
    const mode = SOLVE_MODES.includes(body.mode) ? body.mode : "full";
    return {
      kind,
      lang,
      exam,
      mode,
      shared: body.shared === true,
      topic: str(body.topic, 160),
      subject: str(body.subject, 80),
      question: { text, options, answer, chosen: chosen >= 0 && chosen < options.length ? chosen : -1, explanation: str(q.explanation, 2000) },
    };
  }
  if (kind === "photo") {
    const im = body.image && typeof body.image === "object" ? body.image : {};
    const data = typeof im.data === "string" ? im.data : "";
    if (!data || data.length > SINAV_LIMITS.maxImageChars || !/^[A-Za-z0-9+/=]+$/.test(data)) {
      throw new SinavError("bad_image", "Image is missing or too large");
    }
    const type = im.type === "image/png" ? "image/png" : "image/jpeg";
    return { kind, lang, exam, image: { type, data }, note: str(body.note, 500) };
  }
  if (kind === "plan") {
    const days = Math.max(0, Math.min(1000, Math.round(Number(body.daysLeft) || 0)));
    const goal = Math.max(5, Math.min(300, Math.round(Number(body.dailyGoal) || 40)));
    const list = (v) => (Array.isArray(v) ? v.slice(0, SINAV_LIMITS.maxTopics).map((x) => str(x, 120)).filter(Boolean) : []);
    return { kind, lang, exam, daysLeft: days, dailyGoal: goal, weak: list(body.weak), unread: list(body.unread), subjects: list(body.subjects) };
  }
  if (kind === "podcast") {
    const text = str(body.text, SINAV_LIMITS.maxPodcastText);
    if (text.split(/\s+/).filter(Boolean).length < 15) throw new SinavError("too_short", "Text is too short");
    const minutes = [4, 8, 15].includes(Number(body.minutes)) ? Number(body.minutes) : 8;
    return { kind, lang, exam, title: str(body.title, 160), text, minutes, quiz: Math.max(0, Math.min(4, Math.round(Number(body.quiz) || 0))), shared: body.shared === true };
  }
  if (kind === "summary") {
    const text = str(body.text, SINAV_LIMITS.maxPodcastText);
    if (text.split(/\s+/).filter(Boolean).length < 15) throw new SinavError("too_short", "Text is too short");
    const depth = ["kisa", "orta", "detayli"].includes(body.depth) ? body.depth : "orta";
    return { kind, lang, exam, title: str(body.title, 160), text, depth, questions: Math.max(0, Math.min(10, Math.round(Number(body.questions) || 0))) };
  }
  if (kind === "tutanak") {
    const text = str(body.text, SINAV_LIMITS.maxTutanakText);
    if (text.length < 10) throw new SinavError("too_short", "Text is too short");
    const fields = (Array.isArray(body.fields) ? body.fields : []).map((f) => str(f, 120)).filter(Boolean).slice(0, SINAV_LIMITS.maxTutanakFields);
    if (!fields.length) throw new SinavError("bad_request", "fields are required");
    const long = (Array.isArray(body.long) ? body.long : []).map((f) => str(f, 120)).filter((f) => fields.includes(f));
    const current = body.current && typeof body.current === "object" ? body.current : {};
    const filled = Object.fromEntries(fields.map((f) => [f, str(current[f], 1500)]).filter(([, v]) => v));
    return { kind, lang: "tr", exam, title: str(body.title, 160), text, fields, long, filled };
  }
  throw new SinavError("bad_kind", "kind must be explain, solve, photo, plan, podcast, summary or tutanak");
}

const LANG_RULE = (lang) =>
  lang === "tr"
    ? "Write in Turkish."
    : `Write in the language with ISO code "${lang}", but keep exam names, subject terms and quoted options exactly as given.`;

export const SINAV_SYSTEM = `You are the study assistant inside "Netice Sınav", an exam preparation app for students in Turkey (KPSS, YKS, YDS, ALES, DGS, LGS and others).
You teach; you never just hand over an answer. Be accurate, short and encouraging, like a good private tutor. Use plain text (no Markdown headings, no tables); short numbered steps are fine.
Never invent facts. If the question is ambiguous or the given answer key looks wrong, say so politely in "note".`;

/** "Sesle tutanak" için ayrı sistem metni (öğrenci asistanı değil, tutanak kâtibi). */
export const TUTANAK_SYSTEM = `Sen Türkiye'deki kolluk personeli (polis, jandarma, sahil güvenlik, bekçi) için çalışan "Netice Kolluk" uygulamasında tutanak kâtibisin.
Görevli olayı sesle anlatır; konuşma yazıya çevrilmiştir (noktalama eksik, yazım hatalı olabilir). Senin işin bu anlatımı tutanağın alanlarına doğru yerleştirmek ve resmî tutanak diliyle düzgün yazmaktır.
Kurallar: Anlatımda olmayan hiçbir bilgiyi uydurma, tahmin etme, tamamlama. Ad, numara, plaka, adres, saat ve miktarları aynen koru. [TC1], [TEL1] gibi işaretleri aynen bırak.
Resmî tutanak dili: geçmiş zaman, sade ve nesnel anlatım ("… olduğu görüldü", "… beyan etti", "… el konuldu"); duygu ve yorum katma. Yazım ve noktalamayı düzelt, Türkçe karakterleri doğru kullan.`;

export function sinavPrompt(req) {
  if (req.kind === "tutanak") {
    const filled = Object.entries(req.filled || {});
    return [
      {
        type: "text",
        text: `Tutanak: ${req.title || "tutanak"}
Alanlar (adlarını aynen kullan):
${req.fields.map((f) => `- ${f}${req.long.includes(f) ? " (uzun, paragraf olabilir)" : ""}`).join("\n")}
${filled.length ? `\nŞu an dolu olan alanlar (anlatımda daha doğrusu yoksa koru):\n${filled.map(([k, v]) => `- ${k}: ${v}`).join("\n")}\n` : ""}
Görevlinin sesle anlattığı metin:
"""
${req.text}
"""

Her alan için anlatımdaki bilgiyi "fields" listesine yaz (name: alanın adı aynen, value: düzenlenmiş değer). Anlatımda bilgisi olmayan alanı listeye koyma, adını "missing" listesine yaz.
Uzun alanlarda (olayın özeti, beyan, sonuç gibi) anlatımı resmî tutanak diliyle, olay sırasına göre, kısa paragraflar halinde yaz. Kısa alanlarda yalnız değeri yaz (etiket tekrarı yok).
Tarih ve saati 19.12.2026 14:30 biçiminde yaz. Anlatımda çelişki ya da eksik kritik bilgi (ör. kanuni hakların bildirilmediği) varsa "note" alanında bir cümleyle uyar; yoksa note boş kalsın.`,
      },
    ];
  }
  if (req.kind === "explain") {
    const q = req.question;
    const L = (i) => String.fromCharCode(65 + i);
    return [
      {
        type: "text",
        text: `${LANG_RULE(req.lang)}
Exam: ${req.exam || "unknown"}
Question: ${q.text}
${q.options.map((o, i) => `${L(i)}) ${o}`).join("\n")}
Correct answer: ${L(q.answer)}
Student's answer: ${q.chosen >= 0 ? L(q.chosen) : "left blank"}
${q.explanation ? `Short official explanation: ${q.explanation}` : ""}

Explain to the student, step by step, why ${L(q.answer)} is correct${q.chosen >= 0 && q.chosen !== q.answer ? ` and exactly why ${L(q.chosen)} is wrong (the likely misconception)` : ""}. Then give one memorable tip ("remember") that prevents the same mistake, and one similar mini question with its answer so the student can test themselves.`,
      },
    ];
  }
  if (req.kind === "solve") {
    const q = req.question;
    const L = (i) => String.fromCharCode(65 + i);
    const wrongChoice = q.chosen >= 0 && q.chosen !== q.answer;
    const style = {
      full: "Explain like a patient, expert private tutor: clear, exact and complete.",
      simple:
        "The student did not understand the normal explanation. Explain it again much more simply, as to a 13-year-old: everyday words, very short steps, one concrete everyday analogy or example, no jargon (or explain each term in brackets).",
      deep: "Give a deep expert solution: the full reasoning, the underlying rule or formula and why it works, a second (shorter or faster) solution method when one exists, and the exam-time shortcut.",
    }[req.mode];
    return [
      {
        type: "text",
        text: `${LANG_RULE(req.lang)}
Exam: ${req.exam || "unknown"}${req.subject ? `\nSubject: ${req.subject}` : ""}${req.topic ? `\nTopic: ${req.topic}` : ""}
Question: ${q.text}
${q.options.map((o, i) => `${L(i)}) ${o}`).join("\n")}
Correct answer (answer key): ${L(q.answer)}
Student's answer: ${q.chosen >= 0 ? L(q.chosen) : "left blank / could not solve"}
${q.explanation ? `Short official explanation: ${q.explanation}` : ""}

Teach the student how to solve this question with the Netice solving method. ${style}
Fill every field:
- "question_type": a 2-5 word name of the question type (e.g. "negative stem knowledge question", "percentage problem", "premise (I-II-III) question", "paragraph main idea", "tense / grammar gap").
- "asked": one sentence: what exactly is being asked. If the stem is negative (not, cannot, false, except, değildir, yoktur, olamaz...), say so clearly.
- "given": the key data / clues in the stem (0-6 short items; numbers with units, key words, conditions).
- "key_words": 0-5 words or short phrases copied exactly from the question text that decide the answer (the student's app highlights them), e.g. "değildir", "ilk", "kesinlikle".
- "strategy": the solving method for this type in one or two sentences (what to do first and why).
- "hints": exactly 3 graded hints that do NOT reveal the answer letter: 1 = where to look / what to think about, 2 = the needed rule, fact or formula, 3 = an almost-final push (e.g. which options can be eliminated and why).
- "steps": 3-7 solution steps, each {"title": 2-6 words, "detail": 1-3 sentences}. For calculations show every operation with numbers. The last step states the answer as "${L(q.answer)}" with its text.
- "check": one sentence on how to verify the answer (substitute back, estimate, re-read the stem, check units...).
- "options": one item per option in order A, B, C...: {"letter","verdict": "correct" or "wrong","why": one sentence}.
- "misconception": ${wrongChoice ? `why a student would pick ${L(q.chosen)} - the exact misconception or trap - in 1-2 sentences.` : "the most common wrong reasoning for this question in 1-2 sentences."}
- "trap": the typical trap of this question type in one sentence.
- "remember": one memorable rule, formula or mnemonic to keep.
- "exam_tip": one time-saving tactic for this question type in the real exam.
- "similar": one NEW similar practice question (same skill, different numbers/content) with exactly 5 options, "answer" index 0-4 and a one-sentence "explanation". Never copy a real ÖSYM/MEB question.
- "note": empty, unless the question is ambiguous or the answer key looks wrong - then say so politely.
Never invent facts; if unsure about a fact, say so in "note". Plain text only (no Markdown).`,
      },
    ];
  }
  if (req.kind === "photo") {
    return [
      { type: "image", source: { type: "base64", media_type: req.image.type, data: req.image.data } },
      {
        type: "text",
        text: `${LANG_RULE(req.lang)}
Exam: ${req.exam || "unknown"}. ${req.note ? `Student's note: ${req.note}` : ""}
The photo shows a question the student could not solve. Read it carefully (transcribe it in "question"). Solve it step by step, explaining the idea behind each step so the student learns the method, and give the final answer last. If the photo is unreadable or is not a question, set "problem" and leave the rest empty.`,
      },
    ];
  }
  if (req.kind === "podcast") {
    const words = podcastWords(req.minutes);
    return [
      {
        type: "text",
        text: `${LANG_RULE(req.lang)}
Exam: ${req.exam || "unknown"}
Title: ${req.title || "(none)"}

<source>
${req.text}
</source>

Turn the source into a study podcast episode of about ${words} spoken words (≈${req.minutes} minutes), for a student who will only LISTEN (no screen).
Two hosts talk: "A" is the teacher-host who explains, "B" is a curious student-host who asks the questions a real student would ask, reacts briefly, and sometimes summarises in their own words.
Rules:
- Really summarise: rewrite in natural spoken language, do not read the source sentence by sentence. Keep every fact correct and taken from the source; never add facts that are not in the source.
- Order: what matters most for the exam first. Group into 3-6 chapters with short titles.
- Explain hard terms simply, give one memorable example or mnemonic per chapter, and point out typical exam traps.
- Lines are short (1-3 sentences) so they sound natural when read by text-to-speech. Write numbers, dates, abbreviations and symbols the way they are spoken (e.g. "yüzde 40", "on dokuzuncu yüzyıl", "milattan önce"). No Markdown, emojis, brackets or lists.
- "key_points": 3-6 must-remember sentences for the final recap.
${req.quiz > 0 ? `- "quiz": ${req.quiz} short multiple-choice questions (A-D) testing the most important points, answer index 0-3 and a one-sentence explanation.` : `- "quiz": empty array.`}
Do not write a greeting or a goodbye; the app adds them.`,
      },
    ];
  }
  if (req.kind === "summary") {
    const size = { kisa: "about 150 words", orta: "about 350 words", detayli: "about 700 words" }[req.depth];
    return [
      {
        type: "text",
        text: `${LANG_RULE(req.lang)}
Exam: ${req.exam || "unknown"}
Title: ${req.title || "(none)"}

<source>
${req.text}
</source>

The student pasted their own lecture notes. Produce a study summary of the source for exam revision.
Rules:
- Use only facts that are in the source; never add facts. Rewrite clearly and compactly; do not copy long sentences.
- "summary": ${size}, split into 2-6 sections with short headings; each section has 2-6 short bullet sentences. Most exam-relevant points first.
- "haps": 4-10 flashcard-style "must know" items: a short title (front) and one or two sentences (back). Dates, numbers, definitions, lists to memorise, typical traps.
- "terms": up to 10 key terms with a one-sentence meaning.
- "mnemonic": one memorable trick for the hardest list or sequence in the source, or empty.
${req.questions > 0 ? `- "questions": ${req.questions} multiple-choice questions with exactly 5 options (A-E), one correct answer (index 0-4) and a one-sentence explanation, each answerable from the source.` : `- "questions": empty array.`}
Plain text only: no Markdown, emojis or tables.`,
      },
    ];
  }
  return [
    {
      type: "text",
      text: `${LANG_RULE(req.lang)}
Make a 7-day study plan for a student preparing for ${req.exam || "an exam"}.
Days left until the exam: ${req.daysLeft}. Daily question goal: ${req.dailyGoal}.
Subjects: ${req.subjects.join(", ") || "unknown"}.
Weakest topics (from practice tests): ${req.weak.join(", ") || "none yet"}.
Topics not read yet: ${req.unread.join(", ") || "none"}.
Each day: a short title, 2-4 concrete tasks (read a topic summary, review haps, solve N questions on a topic, a timed mini test, wrong-answer review), and the total minutes. Put the weakest topics first, keep one lighter day, and if fewer than 30 days are left focus on review and timed tests ("short time left" mode).`,
    },
  ];
}

const SOLVE_SCHEMA = (() => {
  const str = { type: "string" };
  return {
    type: "object",
    additionalProperties: false,
    required: ["question_type", "asked", "given", "key_words", "strategy", "hints", "steps", "check", "options", "misconception", "trap", "remember", "exam_tip", "similar", "note"],
    properties: {
      question_type: str,
      asked: str,
      given: { type: "array", items: str },
      key_words: { type: "array", items: str },
      strategy: str,
      hints: { type: "array", items: str },
      steps: {
        type: "array",
        items: { type: "object", additionalProperties: false, required: ["title", "detail"], properties: { title: str, detail: str } },
      },
      check: str,
      options: {
        type: "array",
        items: {
          type: "object",
          additionalProperties: false,
          required: ["letter", "verdict", "why"],
          properties: { letter: str, verdict: { type: "string", enum: ["correct", "wrong"] }, why: str },
        },
      },
      misconception: str,
      trap: str,
      remember: str,
      exam_tip: str,
      similar: {
        type: "object",
        additionalProperties: false,
        required: ["question", "options", "answer", "explanation"],
        properties: { question: str, options: { type: "array", items: str }, answer: { type: "integer" }, explanation: str },
      },
      note: str,
    },
  };
})();

export function sinavSchema(kind) {
  if (kind === "solve") return SOLVE_SCHEMA;
  if (kind === "tutanak") {
    return {
      type: "object",
      additionalProperties: false,
      required: ["fields", "missing", "note"],
      properties: {
        fields: {
          type: "array",
          items: { type: "object", additionalProperties: false, required: ["name", "value"], properties: { name: { type: "string" }, value: { type: "string" } } },
        },
        missing: { type: "array", items: { type: "string" } },
        note: { type: "string" },
      },
    };
  }
  if (kind === "explain") {
    return {
      type: "object",
      additionalProperties: false,
      required: ["steps", "why_wrong", "remember", "practice_question", "practice_answer", "note"],
      properties: {
        steps: { type: "array", items: { type: "string" } },
        why_wrong: { type: "string" },
        remember: { type: "string" },
        practice_question: { type: "string" },
        practice_answer: { type: "string" },
        note: { type: "string" },
      },
    };
  }
  if (kind === "photo") {
    return {
      type: "object",
      additionalProperties: false,
      required: ["question", "steps", "answer", "remember", "problem"],
      properties: {
        question: { type: "string" },
        steps: { type: "array", items: { type: "string" } },
        answer: { type: "string" },
        remember: { type: "string" },
        problem: { type: "string" },
      },
    };
  }
  if (kind === "podcast") {
    return {
      type: "object",
      additionalProperties: false,
      required: ["chapters", "key_points", "quiz"],
      properties: {
        chapters: {
          type: "array",
          items: {
            type: "object",
            additionalProperties: false,
            required: ["title", "lines"],
            properties: {
              title: { type: "string" },
              lines: {
                type: "array",
                items: {
                  type: "object",
                  additionalProperties: false,
                  required: ["host", "text"],
                  properties: { host: { type: "string", enum: ["A", "B"] }, text: { type: "string" } },
                },
              },
            },
          },
        },
        key_points: { type: "array", items: { type: "string" } },
        quiz: {
          type: "array",
          items: {
            type: "object",
            additionalProperties: false,
            required: ["question", "options", "answer", "explanation"],
            properties: { question: { type: "string" }, options: { type: "array", items: { type: "string" } }, answer: { type: "integer" }, explanation: { type: "string" } },
          },
        },
      },
    };
  }
  if (kind === "summary") {
    const pair = (a, b) => ({ type: "object", additionalProperties: false, required: [a, b], properties: { [a]: { type: "string" }, [b]: { type: "string" } } });
    return {
      type: "object",
      additionalProperties: false,
      required: ["summary", "haps", "terms", "mnemonic", "questions"],
      properties: {
        summary: {
          type: "array",
          items: { type: "object", additionalProperties: false, required: ["heading", "points"], properties: { heading: { type: "string" }, points: { type: "array", items: { type: "string" } } } },
        },
        haps: { type: "array", items: pair("title", "text") },
        terms: { type: "array", items: pair("term", "meaning") },
        mnemonic: { type: "string" },
        questions: {
          type: "array",
          items: {
            type: "object",
            additionalProperties: false,
            required: ["question", "options", "answer", "explanation"],
            properties: { question: { type: "string" }, options: { type: "array", items: { type: "string" } }, answer: { type: "integer" }, explanation: { type: "string" } },
          },
        },
      },
    };
  }
  return {
    type: "object",
    additionalProperties: false,
    required: ["days", "advice"],
    properties: {
      advice: { type: "string" },
      days: {
        type: "array",
        items: {
          type: "object",
          additionalProperties: false,
          required: ["title", "tasks", "minutes"],
          properties: { title: { type: "string" }, tasks: { type: "array", items: { type: "string" } }, minutes: { type: "integer" } },
        },
      },
    },
  };
}

/** Yanıtı temizler: uzunluk sınırları, boş alanlar. */
export function cleanSinav(kind, o) {
  const s = (v, n = 2000) => (typeof v === "string" ? v.trim().slice(0, n) : "");
  const arr = (v, n, m = 800) => (Array.isArray(v) ? v.map((x) => s(x, m)).filter(Boolean).slice(0, n) : []);
  if (kind === "tutanak") {
    const fields = (Array.isArray(o.fields) ? o.fields : [])
      .slice(0, SINAV_LIMITS.maxTutanakFields)
      .map((f) => ({ name: s(f?.name, 120), value: s(f?.value, 4000) }))
      .filter((f) => f.name && f.value);
    return { fields, missing: arr(o.missing, SINAV_LIMITS.maxTutanakFields, 120), note: s(o.note, 400) };
  }
  if (kind === "explain") {
    return { steps: arr(o.steps, 8), why_wrong: s(o.why_wrong), remember: s(o.remember, 400), practice_question: s(o.practice_question, 800), practice_answer: s(o.practice_answer, 600), note: s(o.note, 400) };
  }
  if (kind === "solve") {
    const steps = (Array.isArray(o.steps) ? o.steps : [])
      .slice(0, 8)
      .map((x) => ({ title: s(x?.title, 80), detail: s(x?.detail, 900) }))
      .filter((x) => x.detail);
    const options = (Array.isArray(o.options) ? o.options : [])
      .slice(0, 6)
      .map((x, i) => ({ letter: String.fromCharCode(65 + i), verdict: x?.verdict === "correct" ? "correct" : "wrong", why: s(x?.why, 500) }));
    const sq = o.similar && typeof o.similar === "object" ? o.similar : {};
    const sOpts = arr(sq.options, 5, 300);
    const sAns = Math.round(Number(sq.answer));
    const similar =
      s(sq.question, 900) && sOpts.length === 5 && sAns >= 0 && sAns < 5
        ? { question: s(sq.question, 900), options: sOpts, answer: sAns, explanation: s(sq.explanation, 600) }
        : null;
    return {
      question_type: s(o.question_type, 80),
      asked: s(o.asked, 400),
      given: arr(o.given, 6, 200),
      key_words: arr(o.key_words, 5, 60),
      strategy: s(o.strategy, 500),
      hints: arr(o.hints, 3, 400),
      steps,
      check: s(o.check, 400),
      options,
      misconception: s(o.misconception, 500),
      trap: s(o.trap, 400),
      remember: s(o.remember, 400),
      exam_tip: s(o.exam_tip, 400),
      similar,
      note: s(o.note, 400),
    };
  }
  if (kind === "photo") {
    return { question: s(o.question, 3000), steps: arr(o.steps, 12), answer: s(o.answer, 600), remember: s(o.remember, 400), problem: s(o.problem, 400) };
  }
  if (kind === "podcast") {
    const chapters = (Array.isArray(o.chapters) ? o.chapters : []).slice(0, 10).map((c) => ({
      title: s(c?.title, 120),
      lines: (Array.isArray(c?.lines) ? c.lines : []).slice(0, 120).map((l) => ({ host: l?.host === "B" ? "B" : "A", text: s(l?.text, 900) })).filter((l) => l.text),
    })).filter((c) => c.lines.length);
    const quiz = (Array.isArray(o.quiz) ? o.quiz : []).slice(0, 4).map((q) => {
      const options = arr(q?.options, 5, 300);
      const answer = Math.round(Number(q?.answer));
      return { question: s(q?.question, 800), options, answer, explanation: s(q?.explanation, 600) };
    }).filter((q) => q.question && q.options.length >= 2 && q.answer >= 0 && q.answer < q.options.length);
    return { chapters, key_points: arr(o.key_points, 8, 400), quiz };
  }
  if (kind === "summary") {
    const list = (v, n) => (Array.isArray(v) ? v.slice(0, n) : []);
    const summary = list(o.summary, 8).map((x) => ({ heading: s(x?.heading, 120), points: arr(x?.points, 8, 500) })).filter((x) => x.points.length);
    const haps = list(o.haps, 12).map((x) => ({ title: s(x?.title, 120), text: s(x?.text, 500) })).filter((x) => x.title && x.text);
    const terms = list(o.terms, 12).map((x) => ({ term: s(x?.term, 100), meaning: s(x?.meaning, 400) })).filter((x) => x.term && x.meaning);
    const questions = list(o.questions, 10).map((q) => {
      const options = arr(q?.options, 5, 300);
      const answer = Math.round(Number(q?.answer));
      return { question: s(q?.question, 800), options, answer, explanation: s(q?.explanation, 600) };
    }).filter((q) => q.question && q.options.length === 5 && q.answer >= 0 && q.answer < 5);
    return { summary, haps, terms, mnemonic: s(o.mnemonic, 400), questions };
  }
  const days = Array.isArray(o.days) ? o.days.slice(0, 7) : [];
  return {
    advice: s(o.advice, 600),
    days: days.map((d) => ({ title: s(d?.title, 120), tasks: arr(d?.tasks, 5, 200), minutes: Math.max(0, Math.min(600, Math.round(Number(d?.minutes) || 0))) })),
  };
}

/** İşe göre model: fotoğraftan çözüm MODEL, diğerleri MODEL_LIGHT. */
export const sinavModel = (env, kind, req) =>
  kind === "photo" || (kind === "solve" && req?.mode === "deep") ? env.MODEL || "claude-sonnet-5-5" : env.MODEL_LIGHT || "claude-haiku-5-5";
