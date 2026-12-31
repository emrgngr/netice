// Netice reklam sayacı — Cloudflare Worker.
//
// Uygulama, kendi tanıtımlarının günlük toplam görülme ve tıklanma sayısını
// POST /olay ile gönderir. Cihaz kimliği, IP adresi ya da kişisel bilgi
// alınmaz ve saklanmaz; yalnız (gün, reklam, A/B sürümü, tür, adet) toplamları
// tutulur. Özeti (GET /ozet) yalnız uygulama sahibinin GitHub yayın anahtarı
// okuyabilir.
//
// Ayrıca "Burada reklamınız olsun" kartındaki form, reklam vermek isteyen
// firmanın kendi yazdığı başvuruyu POST /basvuru ile bırakır (ad, firma,
// telefon/e-posta, mesaj). IP adresi saklanmaz. Başvuruları yalnız uygulama
// sahibi görür ve siler; 365 günden eskiler kendiliğinden silinir.
//
// Kullanıcı yorumları: web sitesindeki "Yorum yazın" formu POST /yorum ile yorumu
// bırakır (görünen ad, ülke, uygulama, yıldız, metin, yayın izni). E-posta ya da IP
// alınmaz. Yorum, uygulama sahibi panelden onaylayana kadar yayımlanmaz:
//   GET  /yorumlar          (sahip) tüm yorumlar
//   POST /yorum/<id>        (sahip) {durum:"onayli"|"reddedildi"|"bekliyor", yanit, one}
//   DELETE /yorum/<id>      (sahip) kalıcı siler
//   GET  /yorumlar/yayinda  (herkes) yalnız onaylı yorumlar
//
// Öneri ve sorun iletileri: sitedeki /oneri formu POST /oneri ile bırakır (ürün, sürüm, ileti,
// isteğe bağlı e-posta). Site sahibine e-postayla da gider. IP saklanmaz, hiçbir ileti yayımlanmaz, 365 günden eskiler silinir.
//   GET /oneriler, POST /oneri/<id> {durum}, DELETE /oneri/<id>  (yalnız sahip)

import { DurableObject } from "cloudflare:workers";
import {
  BASVURU_ID_RE,
  RequestError,
  dayString,
  newApplicationId,
  parseApplication,
  parseEvents,
  parseReview,
  parseReviewUpdate,
  publicReview,
  newReviewId,
  YORUM_ID_RE,
  summarize,
  parseSuggestion,
  parseSuggestionUpdate,
  suggestionMail,
  newSuggestionId,
  ONERI_ID_RE,
} from "./lib.js";

const APP_KEY = "netice-app-1";

const cors = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "content-type, authorization, x-netice-app",
  "access-control-allow-methods": "GET, POST, DELETE, OPTIONS",
};

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...cors },
  });

const fail = (code, message, status) => json({ error: code, message }, status);

/** Sayaçların tutulduğu tek nesne (SQLite). */
// Günlük toplamlar üç yıl tutulur: paneldeki yıllık karşılaştırma geçmiş yılları da ister.
const SAKLANAN_GUN = 1100;

export class Sayac extends DurableObject {
  constructor(ctx, env) {
    super(ctx, env);
    this.sql = ctx.storage.sql;
    this.sql.exec(`CREATE TABLE IF NOT EXISTS olay (
      gun TEXT NOT NULL, reklam TEXT NOT NULL, surum TEXT NOT NULL, tur TEXT NOT NULL, n INTEGER NOT NULL,
      PRIMARY KEY (gun, reklam, surum, tur))`);
    this.sql.exec(`CREATE TABLE IF NOT EXISTS basvuru (
      id TEXT PRIMARY KEY, zaman TEXT NOT NULL, ad TEXT NOT NULL, firma TEXT NOT NULL, telefon TEXT NOT NULL,
      eposta TEXT NOT NULL, mesaj TEXT NOT NULL, alan TEXT NOT NULL, dil TEXT NOT NULL, ulke TEXT NOT NULL)`);
    this.sql.exec(`CREATE TABLE IF NOT EXISTS yorum (
      id TEXT PRIMARY KEY, zaman TEXT NOT NULL, ad TEXT NOT NULL, ulke TEXT NOT NULL, uygulama TEXT NOT NULL,
      yildiz INTEGER NOT NULL, baslik TEXT NOT NULL, metin TEXT NOT NULL, rol TEXT NOT NULL, dil TEXT NOT NULL,
      durum TEXT NOT NULL, yanit TEXT NOT NULL DEFAULT '', one INTEGER NOT NULL DEFAULT 0, onay_zaman TEXT)`);
    this.sql.exec(`CREATE TABLE IF NOT EXISTS oneri (
      id TEXT PRIMARY KEY, zaman TEXT NOT NULL, tur TEXT NOT NULL, urun TEXT NOT NULL, surum TEXT NOT NULL,
      metin TEXT NOT NULL, eposta TEXT NOT NULL, dil TEXT NOT NULL, durum TEXT NOT NULL)`);
  }

  oneriEkle(o, limit) {
    const row = this.sql.exec("SELECT COUNT(*) AS c FROM oneri WHERE substr(zaman, 1, 10) = ?", dayString(new Date())).one();
    if (row.c >= limit) return null;
    const id = newSuggestionId();
    this.sql.exec(
      "INSERT INTO oneri (id, zaman, tur, urun, surum, metin, eposta, dil, durum) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'yeni')",
      id, new Date().toISOString(), o.tur, o.urun, o.surum, o.metin, o.eposta, o.dil,
    );
    this.oneriEskiSil();
    return id;
  }

  oneriEskiSil() {
    this.sql.exec("DELETE FROM oneri WHERE zaman < ?", new Date(Date.now() - 365 * 86400000).toISOString());
  }

  oneriler() {
    this.oneriEskiSil();
    return this.sql.exec("SELECT * FROM oneri ORDER BY zaman DESC LIMIT 1000").toArray();
  }

  oneriGuncelle(id, durum) {
    this.sql.exec("UPDATE oneri SET durum = ? WHERE id = ?", durum, id);
    return this.sql.exec("SELECT * FROM oneri WHERE id = ?", id).toArray()[0] || null;
  }

  oneriSil(id) {
    this.sql.exec("DELETE FROM oneri WHERE id = ?", id);
    return true;
  }

  yorumEkle(y, limit) {
    const today = dayString(new Date());
    const row = this.sql.exec("SELECT COUNT(*) AS c FROM yorum WHERE substr(zaman, 1, 10) = ?", today).one();
    if (row.c >= limit) return null;
    const id = newReviewId();
    this.sql.exec(
      "INSERT INTO yorum (id, zaman, ad, ulke, uygulama, yildiz, baslik, metin, rol, dil, durum) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'bekliyor')",
      id, new Date().toISOString(), y.ad, y.ulke, y.uygulama, y.yildiz, y.baslik, y.metin, y.rol, y.dil,
    );
    // Yayımlanmamış (bekleyen ya da reddedilen) yorumlar 90 gün sonra kendiliğinden silinir.
    this.sql.exec("DELETE FROM yorum WHERE durum != 'onayli' AND zaman < ?", new Date(Date.now() - 90 * 86400000).toISOString());
    return id;
  }

  yorumlar(yalnizOnayli) {
    return this.sql.exec(yalnizOnayli
      ? "SELECT * FROM yorum WHERE durum = 'onayli' ORDER BY one DESC, zaman DESC LIMIT 500"
      : "SELECT * FROM yorum ORDER BY zaman DESC LIMIT 1000").toArray();
  }

  yorumGuncelle(id, d) {
    if (d.durum !== undefined) this.sql.exec("UPDATE yorum SET durum = ?, onay_zaman = ? WHERE id = ?", d.durum, d.durum === "onayli" ? new Date().toISOString() : null, id);
    if (d.yanit !== undefined) this.sql.exec("UPDATE yorum SET yanit = ? WHERE id = ?", d.yanit, id);
    if (d.one !== undefined) this.sql.exec("UPDATE yorum SET one = ? WHERE id = ?", d.one, id);
    return this.sql.exec("SELECT * FROM yorum WHERE id = ?", id).toArray()[0] || null;
  }

  yorumSil(id) {
    this.sql.exec("DELETE FROM yorum WHERE id = ?", id);
    return true;
  }

  basvuruEkle(b, limit) {
    const today = dayString(new Date());
    const row = this.sql.exec("SELECT COUNT(*) AS c FROM basvuru WHERE substr(zaman, 1, 10) = ?", today).one();
    if (row.c >= limit) return null;
    const id = newApplicationId();
    this.sql.exec(
      "INSERT INTO basvuru (id, zaman, ad, firma, telefon, eposta, mesaj, alan, dil, ulke) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      id, new Date().toISOString(), b.ad, b.firma, b.telefon, b.eposta, b.mesaj, b.alan, b.dil, b.ulke,
    );
    this.sql.exec("DELETE FROM basvuru WHERE zaman < ?", new Date(Date.now() - 365 * 86400000).toISOString());
    return id;
  }

  basvurular() {
    return this.sql.exec("SELECT * FROM basvuru ORDER BY zaman DESC LIMIT 500").toArray();
  }

  basvuruSil(id) {
    this.sql.exec("DELETE FROM basvuru WHERE id = ?", id);
    return true;
  }

  ekle(items, limit) {
    const today = dayString(new Date());
    const row = this.sql.exec("SELECT COALESCE(SUM(n), 0) AS s FROM olay WHERE gun = ?", today).one();
    if (row.s >= limit) return 0;
    for (const e of items) {
      this.sql.exec(
        `INSERT INTO olay (gun, reklam, surum, tur, n) VALUES (?, ?, ?, ?, ?)
         ON CONFLICT (gun, reklam, surum, tur) DO UPDATE SET n = n + excluded.n`,
        e.gun, e.reklam, e.surum, e.tur, e.n,
      );
    }
    // SAKLANAN_GUN'den eski kayıtlar silinir.
    this.sql.exec("DELETE FROM olay WHERE gun < ?", dayString(new Date(Date.now() - SAKLANAN_GUN * 86400000)));
    return items.length;
  }

  ozet(days) {
    const from = dayString(new Date(Date.now() - (days - 1) * 86400000));
    return summarize(this.sql.exec("SELECT gun, reklam, surum, tur, n FROM olay WHERE gun >= ?", from).toArray());
  }
}

// Doğrulanmış anahtarlar (özet) birkaç dakika hatırlanır.
const verified = new Map();

async function sha256(s) {
  const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

/** Anahtar, uygulama sahibinin GitHub hesabına mı ait? */
async function isOwner(token, env) {
  if (!/^[A-Za-z0-9_]{20,255}$/.test(token)) return false;
  const h = await sha256(token);
  const hit = verified.get(h);
  if (hit && hit > Date.now()) return true;
  const r = await fetch("https://api.github.com/user", {
    headers: { authorization: `Bearer ${token}`, "user-agent": "netice-reklam-sayac", accept: "application/vnd.github+json" },
  });
  if (!r.ok) return false;
  const u = await r.json();
  const ok = String(u.login || "").toLowerCase() === String(env.OWNER || "emrgngr").toLowerCase();
  if (ok) verified.set(h, Date.now() + 10 * 60 * 1000);
  return ok;
}

export default {
  async fetch(request, env, ctx) {
    const url = new URL(request.url);
    if (request.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });
    if (request.method === "GET" && url.pathname === "/") return json({ ok: true, service: "netice-reklam-sayac" });
    const stub = env.SAYAC.get(env.SAYAC.idFromName("sayac"));

    if (request.method === "POST" && url.pathname === "/olay") {
      if (request.headers.get("x-netice-app") !== APP_KEY) return fail("forbidden", "Unknown client", 403);
      if (Number(request.headers.get("content-length") || 0) > 32768) return fail("too_large", "Too large", 413);
      let items;
      try {
        items = parseEvents(await request.json());
      } catch (e) {
        if (e instanceof RequestError) return fail(e.code, e.message, e.status);
        return fail("bad_request", "Invalid JSON", 400);
      }
      const saved = items.length ? await stub.ekle(items, Number(env.DAILY_LIMIT) || 2000000) : 0;
      return json({ ok: true, kayit: saved });
    }

    if (request.method === "GET" && url.pathname === "/ozet") {
      const token = (request.headers.get("authorization") || "").replace(/^Bearer\s+/i, "").trim();
      if (!(await isOwner(token, env))) return fail("forbidden", "Owner key required", 403);
      const days = Math.max(1, Math.min(SAKLANAN_GUN, Math.floor(Number(url.searchParams.get("gun")) || 30)));
      return json({ gun: days, reklamlar: await stub.ozet(days) });
    }
    if (request.method === "POST" && url.pathname === "/basvuru") {
      if (request.headers.get("x-netice-app") !== APP_KEY) return fail("forbidden", "Unknown client", 403);
      if (Number(request.headers.get("content-length") || 0) > 8192) return fail("too_large", "Too large", 413);
      let b;
      try {
        b = parseApplication(await request.json());
      } catch (e) {
        if (e instanceof RequestError) return fail(e.code, e.message, e.status);
        return fail("bad_request", "Invalid JSON", 400);
      }
      const id = await stub.basvuruEkle(b, Number(env.APPLICATION_LIMIT) || 200);
      if (!id) return fail("limit", "Daily limit reached", 429);
      return json({ ok: true, id });
    }

    if (request.method === "POST" && url.pathname === "/yorum") {
      if (request.headers.get("x-netice-app") !== APP_KEY) return fail("forbidden", "Unknown client", 403);
      if (Number(request.headers.get("content-length") || 0) > 8192) return fail("too_large", "Too large", 413);
      let y;
      try {
        y = parseReview(await request.json());
      } catch (e) {
        if (e instanceof RequestError) return fail(e.code, e.message, e.status);
        return fail("bad_request", "Invalid JSON", 400);
      }
      const id = await stub.yorumEkle(y, Number(env.REVIEW_LIMIT) || 300);
      if (!id) return fail("limit", "Daily limit reached", 429);
      return json({ ok: true, id });
    }

    if (request.method === "POST" && url.pathname === "/oneri") {
      if (request.headers.get("x-netice-app") !== APP_KEY) return fail("forbidden", "Unknown client", 403);
      // 2000 karakter, Arapça ya da Hintçede üç kat bayt tutar.
      if (Number(request.headers.get("content-length") || 0) > 16384) return fail("too_large", "Too large", 413);
      let o;
      try {
        o = parseSuggestion(await request.json());
      } catch (e) {
        if (e instanceof RequestError) return fail(e.code, e.message, e.status);
        return fail("bad_request", "Invalid JSON", 400);
      }
      const id = await stub.oneriEkle(o, Number(env.SUGGESTION_LIMIT) || 300);
      if (!id) return fail("limit", "Daily limit reached", 429);
      // İleti kayıtlı; e-posta gitmese de gönderen etkilenmez.
      if (env.EPOSTA) ctx.waitUntil(env.EPOSTA.send(suggestionMail(o)).catch((e) => console.error("öneri e-postası gitmedi", e.code || e.name)));
      return json({ ok: true, id });
    }

    if (url.pathname === "/oneriler" || url.pathname.startsWith("/oneri/")) {
      const token = (request.headers.get("authorization") || "").replace(/^Bearer\s+/i, "").trim();
      if (!(await isOwner(token, env))) return fail("forbidden", "Owner key required", 403);
      if (request.method === "GET" && url.pathname === "/oneriler") return json({ oneriler: await stub.oneriler() });
      const id = url.pathname.slice("/oneri/".length);
      if (ONERI_ID_RE.test(id)) {
        if (request.method === "DELETE") {
          await stub.oneriSil(id);
          return json({ ok: true });
        }
        if (request.method === "POST") {
          let durum;
          try {
            durum = parseSuggestionUpdate(await request.json());
          } catch (e) {
            if (e instanceof RequestError) return fail(e.code, e.message, e.status);
            return fail("bad_request", "Invalid JSON", 400);
          }
          const r = await stub.oneriGuncelle(id, durum);
          return r ? json({ ok: true, oneri: r }) : fail("not_found", "Not found", 404);
        }
      }
    }

    if (request.method === "GET" && url.pathname === "/yorumlar/yayinda") {
      const rows = await stub.yorumlar(true);
      return new Response(JSON.stringify({ yorumlar: rows.map(publicReview) }), {
        headers: { "content-type": "application/json; charset=utf-8", "cache-control": "public, max-age=60", ...cors },
      });
    }

    if (url.pathname === "/yorumlar" || url.pathname.startsWith("/yorum/")) {
      const token = (request.headers.get("authorization") || "").replace(/^Bearer\s+/i, "").trim();
      if (!(await isOwner(token, env))) return fail("forbidden", "Owner key required", 403);
      if (request.method === "GET" && url.pathname === "/yorumlar") return json({ yorumlar: await stub.yorumlar(false) });
      const id = url.pathname.slice("/yorum/".length);
      if (YORUM_ID_RE.test(id)) {
        if (request.method === "DELETE") {
          await stub.yorumSil(id);
          return json({ ok: true });
        }
        if (request.method === "POST") {
          let d;
          try {
            d = parseReviewUpdate(await request.json());
          } catch (e) {
            if (e instanceof RequestError) return fail(e.code, e.message, e.status);
            return fail("bad_request", "Invalid JSON", 400);
          }
          const r = await stub.yorumGuncelle(id, d);
          return r ? json({ ok: true, yorum: r }) : fail("not_found", "Not found", 404);
        }
      }
    }

    if (url.pathname === "/basvurular" || url.pathname.startsWith("/basvuru/")) {
      const token = (request.headers.get("authorization") || "").replace(/^Bearer\s+/i, "").trim();
      if (!(await isOwner(token, env))) return fail("forbidden", "Owner key required", 403);
      if (request.method === "GET" && url.pathname === "/basvurular") {
        return json({ basvurular: await stub.basvurular() });
      }
      const id = url.pathname.slice("/basvuru/".length);
      if (request.method === "DELETE" && BASVURU_ID_RE.test(id)) {
        await stub.basvuruSil(id);
        return json({ ok: true });
      }
    }
    return fail("not_found", "Not found", 404);
  },
};
