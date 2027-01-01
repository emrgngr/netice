import { test } from "node:test";
import assert from "node:assert/strict";
import { RequestError, parseEvents, summarize } from "../src/lib.js";

const now = new Date("2026-11-26T12:00:00Z");

test("olaylar doğrulanır ve birleştirilir", () => {
  const out = parseEvents(
    {
      olaylar: [
        { gun: "2026-11-26", reklam: "r1", surum: "a", tur: "g", n: 3 },
        { gun: "2026-11-26", reklam: "r1", surum: "a", tur: "g", n: 2 },
        { gun: "2026-11-26", reklam: "r1", surum: "b", tur: "t", n: 1 },
        { gun: "2026-11-25", reklam: "r2", tur: "g", n: 1 },
        { gun: "2026-10-01", reklam: "r1", tur: "g", n: 1 }, // çok eski
        { gun: "2026-11-26", reklam: "../x", tur: "g", n: 1 }, // geçersiz kimlik
        { gun: "2026-11-26", reklam: "r1", tur: "x", n: 1 }, // geçersiz tür
        { gun: "2026-11-26", reklam: "r3", tur: "g", n: 0 },
        { gun: "2026-11-26", reklam: "r4", tur: "g", n: 999999 },
      ],
    },
    now,
  );
  assert.deepEqual(out, [
    { gun: "2026-11-26", reklam: "r1", surum: "a", tur: "g", n: 5 },
    { gun: "2026-11-26", reklam: "r1", surum: "b", tur: "t", n: 1 },
    { gun: "2026-11-25", reklam: "r2", surum: "a", tur: "g", n: 1 },
    { gun: "2026-11-26", reklam: "r4", surum: "a", tur: "g", n: 1000 },
  ]);
});

test("kişisel alanlar yok sayılır, liste sınırı", () => {
  const out = parseEvents({ olaylar: [{ gun: "2026-11-26", reklam: "r1", tur: "t", n: 1, cihaz: "abc", ip: "1.2.3.4" }] }, now);
  assert.deepEqual(Object.keys(out[0]).sort(), ["gun", "n", "reklam", "surum", "tur"]);
  assert.throws(() => parseEvents({}, now), RequestError);
  assert.throws(() => parseEvents({ olaylar: new Array(201).fill({}) }, now), RequestError);
});

test("özet: sürüm ve gün toplamları", () => {
  const s = summarize([
    { gun: "2026-11-25", reklam: "r1", surum: "a", tur: "g", n: 10 },
    { gun: "2026-11-26", reklam: "r1", surum: "b", tur: "g", n: 8 },
    { gun: "2026-11-26", reklam: "r1", surum: "b", tur: "t", n: 2 },
  ]);
  assert.deepEqual(s.r1.a, { g: 10, t: 0 });
  assert.deepEqual(s.r1.b, { g: 8, t: 2 });
  assert.deepEqual(s.r1.gunluk["2026-11-26"], { g: 8, t: 2 });
});

import { BASVURU_ID_RE, newApplicationId, parseApplication } from "../src/lib.js";

test("başvuru doğrulanır ve temizlenir", () => {
  const b = parseApplication({
    ad: "  Ayşe Yılmaz ",
    firma: "Ayşe Kırtasiye",
    telefon: "+90 532 111 22 33",
    eposta: "AYSE@ornek.com",
    mesaj: "Ana sayfa kartı için fiyat alabilir miyim?",
    alan: "ana_sayfa/card",
    dil: "tr",
    ulke: "TR",
  });
  assert.equal(b.ad, "Ayşe Yılmaz");
  assert.equal(b.eposta, "ayse@ornek.com");
  assert.equal(b.alan, "ana_sayfa/card");
});

test("eksik ya da hatalı başvuru reddedilir", () => {
  const ok = { ad: "Ali", telefon: "05321112233", mesaj: "Merhaba, reklam" };
  assert.throws(() => parseApplication({ ...ok, ad: "" }), RequestError);
  assert.throws(() => parseApplication({ ...ok, mesaj: "hi" }), RequestError);
  assert.throws(() => parseApplication({ ...ok, telefon: "" }), RequestError);
  assert.throws(() => parseApplication({ ...ok, telefon: "abc" }), RequestError);
  assert.throws(() => parseApplication({ ...ok, eposta: "yok" }), RequestError);
  assert.throws(() => parseApplication({ ...ok, web: "http://spam" }), RequestError);
  assert.equal(parseApplication({ ...ok, alan: "../x" }).alan, "");
  assert.equal(parseApplication({ ...ok, mesaj: "x".repeat(5000) }).mesaj.length, 1000);
});

test("başvuru kimliği biçimi", () => {
  assert.match(newApplicationId(), BASVURU_ID_RE);
  assert.ok(!BASVURU_ID_RE.test("ba_../../x"));
});

test("web sitesi reklam formu alanı kabul edilir", () => {
  const ok = { ad: "Ali", telefon: "05321112233", mesaj: "Merhaba, reklam" };
  assert.equal(parseApplication({ ...ok, alan: "netice-kolluk_ust/site" }).alan, "netice-kolluk_ust/site");
  assert.equal(parseApplication({ ...ok, alan: "tum_yapiskan/site" }).alan, "tum_yapiskan/site");
  assert.equal(parseApplication({ ...ok, alan: "index_ust/../site" }).alan, "");
});

import { parseReview, parseReviewUpdate, publicReview, newReviewId, YORUM_ID_RE } from "../src/lib.js";

const iyiYorum = { ad: "  Ayşe   K. ", ulke: "DE", uygulama: "netice", yildiz: 5, baslik: "Harika", metin: "Optik formları saniyeler içinde okuyor.", rol: "ogretmen", dil: "de", izin: true };

test("yorum doğrulanır ve temizlenir", () => {
  const y = parseReview(iyiYorum);
  assert.equal(y.ad, "Ayşe K.");
  assert.equal(y.yildiz, 5);
  assert.equal(y.uygulama, "netice");
  assert.equal(y.ulke, "DE");
});

test("yorum: izin, yıldız, ülke, uygulama, bağlantı ve tuzak denetimi", () => {
  const hata = (ek) => { try { parseReview({ ...iyiYorum, ...ek }); return null; } catch (e) { return e.code; } };
  assert.equal(hata({ izin: false }), "consent_required");
  assert.equal(hata({ izin: "true" }), "consent_required");
  assert.equal(hata({ yildiz: 0 }), "stars_required");
  assert.equal(hata({ yildiz: 6 }), "stars_required");
  assert.equal(hata({ ulke: "Almanya" }), "country_required");
  assert.equal(hata({ uygulama: "baska" }), "app_required");
  assert.equal(hata({ metin: "kısa" }), "text_required");
  assert.equal(hata({ metin: "Çok iyi, bakın https://ornek.com adresine" }), "no_links");
  assert.equal(hata({ web: "bot" }), "spam");
  assert.equal(hata({ ad: "A" }), "name_required");
});

test("yorum güncelleme ve yayın hâli", () => {
  assert.deepEqual(parseReviewUpdate({ durum: "onayli" }), { durum: "onayli" });
  assert.throws(() => parseReviewUpdate({ durum: "x" }));
  const p = publicReview({ id: "yo_abc", zaman: "2026-12-16T10:00:00Z", ad: "A B", ulke: "TR", uygulama: "sinav", yildiz: 4, baslik: "", metin: "m", rol: "", dil: "tr", durum: "onayli", yanit: "", one: 0 });
  assert.equal(p.tarih, "2026-12-16");
  assert.equal(p.kaynak, "site");
  assert.equal(p.durum, undefined);
  assert.match(newReviewId(), YORUM_ID_RE);
});

import { parseSuggestion, parseSuggestionUpdate, newSuggestionId, ONERI_ID_RE } from "../src/lib.js";

test("öneri doğrulanır; ürün, ileti, e-posta ve tuzak denetlenir", () => {
  const iyi = { tur: "sorun", urun: "nizam", surum: "1.8.0", metin: "  Liste yazdırılınca son satır kesiliyor. ", eposta: "", dil: "tr" };
  assert.deepEqual(parseSuggestion(iyi), { tur: "sorun", urun: "nizam", surum: "1.8.0", metin: "Liste yazdırılınca son satır kesiliyor.", eposta: "", dil: "tr" });
  const hata = (ek) => { try { parseSuggestion({ ...iyi, ...ek }); return null; } catch (e) { return e.code; } };
  assert.equal(hata({ urun: "baska" }), "urun");
  assert.equal(hata({ metin: "kısa" }), "metin");
  assert.equal(hata({ eposta: "adres" }), "eposta");
  assert.equal(hata({ eposta: "a@b.co" }), null);
  assert.equal(hata({ web: "bot" }), "spam");
  assert.equal(parseSuggestion({ ...iyi, surum: "<b>1</b>", tur: "x" }).surum, "");
  assert.equal(parseSuggestion({ ...iyi, metin: "a".repeat(5000) }).metin.length, 2000);
  assert.equal(parseSuggestionUpdate({ durum: "eklendi" }), "eklendi");
  assert.throws(() => parseSuggestionUpdate({ durum: "x" }));
  assert.match(newSuggestionId(), ONERI_ID_RE);
});

import { suggestionMail } from "../src/lib.js";

test("öneri e-postası: konu, yanıt adresi ve metin", () => {
  const o = { tur: "sorun", urun: "kunye", surum: "4.5.0", metin: "Liste\r\nBcc: x@y.z", eposta: "a@b.co", dil: "de" };
  const m = suggestionMail(o);
  assert.equal(m.subject, "Sorun: Netice Künye 4.5.0");
  assert.equal(m.replyTo, "a@b.co");
  assert.equal(m.to, "info@neticeoptik.com");
  assert.ok(m.text.includes("Liste") && m.text.includes("de"));
  assert.equal("replyTo" in suggestionMail({ ...o, eposta: "" }), false);
});

test("öneri formu: Netice Berrak kabul edilir", () => {
  assert.equal(parseSuggestion({ tur: "oneri", urun: "berrak", metin: "Zamanlanmış temizlik eklensin" }).urun, "berrak");
});
