// Saf yardımcılar (testlerde Node ile çalışır).

export const ID_RE = /^[A-Za-z0-9_-]{1,40}$/;
export const MAX_ITEMS = 200;
export const MAX_COUNT = 1000;

export class RequestError extends Error {
  constructor(code, message, status = 400) {
    super(message);
    this.code = code;
    this.status = status;
  }
}

/** YYYY-MM-DD (UTC). */
export function dayString(date) {
  return date.toISOString().slice(0, 10);
}

/**
 * Uygulamadan gelen olay listesini doğrular ve birleştirir.
 * Biçim: {"olaylar":[{"gun":"2026-11-26","reklam":"r1","surum":"a","tur":"g","n":3}]}
 * surum: a | b (A/B testi), tur: g (görülme) | t (tıklama).
 * Gün, bugünden en çok 3 gün önce ya da 1 gün sonra olabilir (saat farkı).
 */
export function parseEvents(body, now = new Date()) {
  const list = body && Array.isArray(body.olaylar) ? body.olaylar : null;
  if (!list) throw new RequestError("bad_request", "olaylar missing");
  if (list.length === 0) return [];
  if (list.length > MAX_ITEMS) throw new RequestError("too_many", "Too many items");
  const allowed = new Set();
  for (let d = -3; d <= 1; d++) allowed.add(dayString(new Date(now.getTime() + d * 86400000)));
  const merged = new Map();
  for (const e of list) {
    if (!e || typeof e !== "object") continue;
    const gun = String(e.gun ?? "");
    const reklam = String(e.reklam ?? "");
    const surum = e.surum === "b" ? "b" : "a";
    const tur = e.tur === "t" ? "t" : e.tur === "g" ? "g" : null;
    const n = Math.floor(Number(e.n));
    if (!allowed.has(gun) || !ID_RE.test(reklam) || !tur || !(n >= 1)) continue;
    const key = `${gun}|${reklam}|${surum}|${tur}`;
    merged.set(key, Math.min(MAX_COUNT, (merged.get(key) || 0) + Math.min(n, MAX_COUNT)));
  }
  return [...merged.entries()].map(([k, n]) => {
    const [gun, reklam, surum, tur] = k.split("|");
    return { gun, reklam, surum, tur, n };
  });
}

/** Veritabanı satırlarını reklam başına özet hâline getirir. */
export function summarize(rows) {
  const out = {};
  for (const r of rows) {
    const ad = (out[r.reklam] ??= { a: { g: 0, t: 0 }, b: { g: 0, t: 0 }, gunluk: {} });
    const v = r.surum === "b" ? "b" : "a";
    const k = r.tur === "t" ? "t" : "g";
    ad[v][k] += r.n;
    const day = (ad.gunluk[r.gun] ??= { g: 0, t: 0 });
    day[k] += r.n;
  }
  return out;
}

// ---- Reklam başvuruları ("Burada reklamınız olsun" formu) ----

export const BASVURU_LIMITS = { ad: 80, firma: 100, telefon: 30, eposta: 120, mesaj: 1000 };

const clean = (v, max) =>
  String(v ?? "")
    .replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]/g, "")
    .trim()
    .slice(0, max);

/**
 * Formdan gelen başvuruyu doğrular.
 * Biçim: {"ad":"…","firma":"…","telefon":"…","eposta":"…","mesaj":"…","alan":"home/card","dil":"tr","ulke":"TR"}
 * Web sitesinin "Reklam verin" formu alanı "<alan kimliği>/site" olarak yollar (ör. index_ust/site).
 * Ad ve mesaj zorunlu; telefon ya da e-postadan en az biri gerekir.
 * "web" alanı (görünmez tuzak) doluysa istek yok sayılır.
 */
export function parseApplication(body) {
  if (!body || typeof body !== "object") throw new RequestError("bad_request", "Invalid body");
  if (String(body.web ?? "").trim()) throw new RequestError("spam", "Rejected", 400);
  const out = {
    ad: clean(body.ad, BASVURU_LIMITS.ad),
    firma: clean(body.firma, BASVURU_LIMITS.firma),
    telefon: clean(body.telefon, BASVURU_LIMITS.telefon),
    eposta: clean(body.eposta, BASVURU_LIMITS.eposta).toLowerCase(),
    mesaj: clean(body.mesaj, BASVURU_LIMITS.mesaj),
    alan: /^[a-z0-9_-]{2,40}\/(card|banner|site)$/.test(String(body.alan ?? "")) ? String(body.alan) : "",
    dil: /^[a-z]{2}$/.test(String(body.dil ?? "")) ? String(body.dil) : "",
    ulke: /^[A-Z]{2}$/.test(String(body.ulke ?? "")) ? String(body.ulke) : "",
  };
  if (out.ad.length < 2) throw new RequestError("name_required", "Name required");
  if (out.mesaj.length < 5) throw new RequestError("message_required", "Message required");
  if (out.telefon && !/^[0-9+()\-.\s]{6,30}$/.test(out.telefon)) throw new RequestError("bad_phone", "Invalid phone");
  if (out.eposta && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(out.eposta)) throw new RequestError("bad_email", "Invalid email");
  if (!out.telefon && !out.eposta) throw new RequestError("contact_required", "Phone or email required");
  return out;
}

/** Başvuru kimliği: ba_ + 12 harf/rakam. */
export const BASVURU_ID_RE = /^ba_[a-z0-9]{12}$/;

export function newApplicationId(rand = Math.random) {
  const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
  let s = "ba_";
  for (let i = 0; i < 12; i++) s += chars[Math.floor(rand() * chars.length)];
  return s;
}

// ---- Kullanıcı yorumları (web sitesindeki "Yorum yazın" formu) ----
// Yorum onaylanmadan yayımlanmaz. Yayın izni kutusu işaretlenmemişse kabul edilmez.

export const YORUM_LIMITS = { ad: 60, baslik: 100, metin: 1000 };
export const YORUM_UYGULAMALAR = ["netice", "sinav", "kolluk"];
export const YORUM_ROLLER = ["ogretmen", "ogrenci", "yonetici", "veli", "kolluk", "diger", ""];
export const YORUM_DURUMLAR = ["bekliyor", "onayli", "reddedildi"];

/**
 * Formdan gelen yorumu doğrular.
 * Biçim: {"ad":"Ayşe K.","ulke":"DE","uygulama":"netice","yildiz":5,"baslik":"…","metin":"…",
 *         "rol":"ogretmen","dil":"de","izin":true,"web":""}
 */
export function parseReview(body) {
  if (!body || typeof body !== "object") throw new RequestError("bad_request", "Invalid body");
  if (String(body.web ?? "").trim()) throw new RequestError("spam", "Rejected", 400);
  if (body.izin !== true) throw new RequestError("consent_required", "Publishing consent required");
  const out = {
    ad: clean(body.ad, YORUM_LIMITS.ad).replace(/\s+/g, " "),
    ulke: /^[A-Z]{2}$/.test(String(body.ulke ?? "")) ? String(body.ulke) : "",
    uygulama: YORUM_UYGULAMALAR.includes(body.uygulama) ? body.uygulama : "",
    yildiz: Math.floor(Number(body.yildiz)),
    baslik: clean(body.baslik, YORUM_LIMITS.baslik).replace(/\s+/g, " "),
    metin: clean(body.metin, YORUM_LIMITS.metin).replace(/\n{3,}/g, "\n\n"),
    rol: YORUM_ROLLER.includes(body.rol) ? body.rol : "",
    dil: /^[a-z]{2}$/.test(String(body.dil ?? "")) ? String(body.dil) : "",
  };
  if (out.ad.length < 2) throw new RequestError("name_required", "Name required");
  if (!out.ulke) throw new RequestError("country_required", "Country required");
  if (!out.uygulama) throw new RequestError("app_required", "App required");
  if (!(out.yildiz >= 1 && out.yildiz <= 5)) throw new RequestError("stars_required", "Stars 1-5 required");
  if (out.metin.length < 15) throw new RequestError("text_required", "Review text too short");
  if (/https?:\/\/|www\./i.test(out.metin + " " + out.baslik + " " + out.ad)) throw new RequestError("no_links", "Links are not allowed");
  return out;
}

/** Panelin yaptığı değişiklik: durum ve (yazım düzeltmesi için) metinler. */
export function parseReviewUpdate(body) {
  if (!body || typeof body !== "object") throw new RequestError("bad_request", "Invalid body");
  const out = {};
  if (body.durum !== undefined) {
    if (!YORUM_DURUMLAR.includes(body.durum)) throw new RequestError("bad_status", "Invalid status");
    out.durum = body.durum;
  }
  if (body.yanit !== undefined) out.yanit = clean(body.yanit, 600);
  if (body.one !== undefined) out.one = body.one ? 1 : 0;
  return out;
}

/** Yayındaki yorumun ziyaretçiye giden hâli (kişisel olmayan alanlar). */
export function publicReview(r) {
  return {
    id: r.id, kaynak: "site", uygulama: r.uygulama, yildiz: r.yildiz, baslik: r.baslik, metin: r.metin,
    ad: r.ad, ulke: r.ulke, rol: r.rol, dil: r.dil, tarih: String(r.zaman || "").slice(0, 10),
    yanit: r.yanit || "", one: r.one ? 1 : 0,
  };
}

/** Yorum kimliği: yo_ + 12 harf/rakam. */
export const YORUM_ID_RE = /^yo_[a-z0-9]{12}$/;

export function newReviewId(rand = Math.random) {
  return "yo_" + newApplicationId(rand).slice(3);
}

// ---- Öneri ve sorun iletileri (web sitesindeki /oneri formu) ----
// Yayımlanmaz; yalnız uygulama sahibi görür. E-posta isteğe bağlıdır.

export const ONERI_LIMITS = { surum: 20, metin: 2000, eposta: 120 };
export const ONERI_URUNLER = ["netice", "sinavuyg", "kolluk", "kitabe", "kunye", "mihman", "nizam", "ekip", "berrak"];
export const ONERI_DURUMLAR = ["yeni", "bakiliyor", "eklendi", "olmaz"];

/** Biçim: {"tur":"oneri","urun":"nizam","surum":"1.8.0","metin":"…","eposta":"","dil":"tr","web":""} */
export function parseSuggestion(body) {
  if (!body || typeof body !== "object") throw new RequestError("bad_request", "Invalid body");
  if (String(body.web ?? "").trim()) throw new RequestError("spam", "Rejected", 400);
  const out = {
    tur: body.tur === "sorun" ? "sorun" : "oneri",
    urun: ONERI_URUNLER.includes(body.urun) ? body.urun : "",
    surum: /^[0-9A-Za-z.+ -]{1,20}$/.test(String(body.surum ?? "")) ? String(body.surum).trim() : "",
    metin: clean(body.metin, ONERI_LIMITS.metin).replace(/\n{3,}/g, "\n\n"),
    eposta: clean(body.eposta, ONERI_LIMITS.eposta).toLowerCase(),
    dil: /^[a-z]{2}$/.test(String(body.dil ?? "")) ? String(body.dil) : "",
  };
  if (!out.urun) throw new RequestError("urun", "Product required");
  if (out.metin.length < 10) throw new RequestError("metin", "Text too short");
  if (out.eposta && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(out.eposta)) throw new RequestError("eposta", "Invalid email");
  return out;
}

export function parseSuggestionUpdate(body) {
  if (!body || !ONERI_DURUMLAR.includes(body.durum)) throw new RequestError("bad_status", "Invalid status");
  return body.durum;
}

/** Öneri kimliği: on_ + 12 harf/rakam. */
export const ONERI_ID_RE = /^on_[a-z0-9]{12}$/;

export function newSuggestionId(rand = Math.random) {
  return "on_" + newApplicationId(rand).slice(3);
}

const ONERI_URUN_AD = {
  netice: "Netice", sinavuyg: "Netice Sınav", kolluk: "Netice Kolluk", kitabe: "Netice Kitabe",
  kunye: "Netice Künye", mihman: "Netice Mihman", nizam: "Netice Nizam", ekip: "Netice Ekip", berrak: "Netice Berrak",
};

/** Site sahibine giden e-posta. Yalnız düz metindir; konuya ziyaretçinin yazdığı ileti girmez. */
export function suggestionMail(o) {
  const tur = o.tur === "sorun" ? "Sorun" : "Öneri";
  const urun = ONERI_URUN_AD[o.urun] + (o.surum ? " " + o.surum : "");
  const m = {
    from: { email: "bildirim@neticeoptik.com", name: "Netice öneri formu" },
    to: "info@neticeoptik.com",
    subject: `${tur}: ${urun}`,
    text: `${tur} · ${urun}${o.dil && o.dil !== "tr" ? " · sayfa dili: " + o.dil : ""}\n\n${o.metin}\n\n--\n` +
      (o.eposta ? `Yanıt için: ${o.eposta} (bu e-postayı yanıtlamanız yeterli)` : "Gönderen e-posta adresi bırakmadı."),
  };
  if (o.eposta) m.replyTo = o.eposta;
  return m;
}
