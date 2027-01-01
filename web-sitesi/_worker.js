// /sosyal.json: uygulamanın Reklam yönetimi > Ayarlar'da girilen sosyal medya
// adresleri (reklamlar dalındaki reklam/reklamlar.json → ayarlar.sosyal). Sunucu
// tarafında okunur; ziyaretçinin tarayıcısı GitHub'a bağlanmaz. 10 dk önbellek.
const SOSYAL_KAYNAK = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/reklamlar.json';
const SOSYAL_ALAN = {
  instagram: /^https:\/\/(www\.)?instagram\.com\//,
  facebook: /^https:\/\/((www|m)\.)?(facebook|fb)\.com\//,
  youtube: /^https:\/\/((www|m)\.)?(youtube\.com|youtu\.be)\//,
  x: /^https:\/\/(www\.)?(x|twitter)\.com\//,
};
async function sosyal() {
  let out = {};
  try {
    const r = await fetch(SOSYAL_KAYNAK, { cf: { cacheTtl: 600, cacheEverything: true } });
    if (r.ok) {
      const s = ((await r.json()).ayarlar || {}).sosyal || {};
      for (const [k, re] of Object.entries(SOSYAL_ALAN)) if (typeof s[k] === 'string' && re.test(s[k])) out[k] = s[k];
    }
  } catch (e) { out = {}; }
  return new Response(JSON.stringify(out), {
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'public, max-age=600' },
  });
}

// Reklam Merkezi (/yonetim/merkez.html) → Çook Tatlı Hayat'ın reklam yönetim ucu. O uç başka sitelerin
// tarayıcısından çağrılamadığı için istek buradan geçer. Yalnız uygulama sahibinin GitHub anahtarıyla,
// yalnız bu sabit adrese; şifre, jeton ve dosyalar saklanmaz, günlüğe yazılmaz.
const COOK_UC = 'https://www.cooktatlihayat.com/mobil-yonetim/index.php';
const sahipler = new Map();
async function sahipMi(anahtar) {
  if (!/^[A-Za-z0-9_]{20,255}$/.test(anahtar)) return false;
  const ozet = [...new Uint8Array(await crypto.subtle.digest('SHA-256', new TextEncoder().encode(anahtar)))].map((b) => b.toString(16).padStart(2, '0')).join('');
  if ((sahipler.get(ozet) || 0) > Date.now()) return true;
  const r = await fetch('https://api.github.com/user', { headers: { authorization: `Bearer ${anahtar}`, 'user-agent': 'netice-site', accept: 'application/vnd.github+json' } });
  if (!r.ok || String((await r.json()).login).toLowerCase() !== 'emrgngr') return false;
  sahipler.set(ozet, Date.now() + 10 * 60 * 1000);
  return true;
}
async function yonetimCook(request, url) {
  const yanit = (durum, hata) => new Response(JSON.stringify({ ok: false, hata }), { status: durum, headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' } });
  if (request.method === 'GET') { // sağlık denetimi: Çook sunucusuna buradan ulaşılıyor mu? Geçersiz oturuma 401 döner (giriş denemesi sayılmaz).
    try {
      const f = new FormData(); f.append('islem', 'liste'); f.append('jeton', 'denetim');
      const r = await fetch(COOK_UC, { method: 'POST', body: f, redirect: 'manual' });
      const j = await r.json().catch(() => null);
      return new Response(JSON.stringify({ ok: r.status === 401 && !!j, durum: r.status }), { headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'public, max-age=60' } });
    } catch (e) { return yanit(502, 'Çook Tatlı Hayat sunucusuna ulaşılamadı'); }
  }
  if (request.method !== 'POST') return yanit(405, 'Yalnız POST');
  const kaynak = request.headers.get('Origin');
  if (kaynak && kaynak !== url.origin) return yanit(403, 'İzin yok');
  const tur = request.headers.get('Content-Type') || '';
  if (!tur.startsWith('multipart/form-data')) return yanit(400, 'Geçersiz istek');
  if (!(await sahipMi((request.headers.get('Authorization') || '').replace(/^Bearer\s+/i, '').trim()))) return yanit(403, 'Yayın anahtarı kabul edilmedi');
  if (Number(request.headers.get('Content-Length') || 0) > 45 * 1024 * 1024) return yanit(413, 'Dosya çok büyük');
  try {
    const r = await fetch(COOK_UC, { method: 'POST', headers: { 'Content-Type': tur }, body: await request.arrayBuffer(), redirect: 'manual' });
    return new Response(r.body, { status: r.status >= 300 && r.status < 400 ? 502 : r.status, headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' } });
  } catch (e) { return yanit(502, 'Çook Tatlı Hayat sunucusuna ulaşılamadı'); }
}

// Sitenin kendi reklam alanları (reklam.js): yönetim panelinin `reklamlar` dalına
// yayınladığı reklam/site_reklamlar.json ve görselleri. Sunucu tarafında okunur;
// ziyaretçinin tarayıcısı GitHub'a bağlanmaz. Liste 2 dk, görseller 1 gün önbellekte.
const REKLAM_KOK = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/';
const MEDYA_TUR = { webp: 'image/webp', png: 'image/png', jpg: 'image/jpeg', jpeg: 'image/jpeg', gif: 'image/gif', svg: 'image/svg+xml', mp4: 'video/mp4', webm: 'video/webm' };
async function siteReklam(request) {
  let veri = {};
  const ulke = (request.cf && request.cf.country) || '';
  try {
    const r = await fetch(REKLAM_KOK + 'site_reklamlar.json', { cf: { cacheTtl: 120, cacheEverything: true } });
    if (r.ok) veri = await r.json();
  } catch (e) { veri = {}; }
  // Taslak ve durdurulmuş kampanyalar ziyaretçiye gönderilmez; iç notlar ve fiyatlar çıkarılır.
  const kampanyalar = (Array.isArray(veri.kampanyalar) ? veri.kampanyalar : [])
    .filter((k) => k && k.durum === 'aktif')
    // Ülke hedefi (Reklam Merkezi): Türkçe reklamlar yalnız Türkiye'den gelen ziyaretçiye gider.
    .filter((k) => !Array.isArray(k.ulkeler) || !k.ulkeler.length || !ulke || k.ulkeler.includes(ulke))
    .map(({ not: _n, ucret: _u, iletisim: _i, ulkeler: _l, ...k }) => k);
  const out = { ayarlar: veri.ayarlar || {}, alanlar: veri.alanlar || undefined, kampanyalar };
  return new Response(JSON.stringify(out), {
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'private, max-age=120' },
  });
}
async function siteReklamMedya(ad, request, klasor = 'site_medya/') {
  const m = /^[A-Za-z0-9_.-]{1,120}\.([a-z0-9]{2,4})$/.exec(ad);
  if (!m || ad.includes('..') || !MEDYA_TUR[m[1]]) return new Response('Not found', { status: 404 });
  const r = await fetch(REKLAM_KOK + klasor + ad, { cf: { cacheTtl: 86400, cacheEverything: true } });
  if (!r.ok) return new Response('Not found', { status: 404, headers: { 'Cache-Control': 'no-store' } });
  const h = new Headers({ 'Content-Type': MEDYA_TUR[m[1]], 'Cache-Control': 'public, max-age=86400', 'Accept-Ranges': 'bytes', 'X-Content-Type-Options': 'nosniff' });
  if (m[1] === 'svg') h.set('Content-Security-Policy', "default-src 'none'; style-src 'unsafe-inline'");
  const range = request.headers.get('Range');
  const buf = await r.arrayBuffer();
  const rm = range && /^bytes=(\d*)-(\d*)$/.exec(range.trim());
  if (!rm) return new Response(buf, { headers: h });
  const size = buf.byteLength;
  let start = rm[1] === '' ? Math.max(0, size - Number(rm[2] || 0)) : Number(rm[1]);
  let end = rm[1] === '' || rm[2] === '' ? size - 1 : Math.min(Number(rm[2]), size - 1);
  if (start >= size || start > end) return new Response(null, { status: 416, headers: { 'Content-Range': `bytes */${size}` } });
  h.set('Content-Range', `bytes ${start}-${end}/${size}`);
  return new Response(buf.slice(start, end + 1), { status: 206, headers: h });
}

// Kullanıcı yorumları şeridi (yorumlar.js): gerçek mağaza yorumları (yorumlar.yml →
// reklamlar dalı reklam/magaza_yorumlar.json, çevirileriyle), sitedeki formdan gelen ve
// panelde onaylanan yorumlar (reklam sayacı /yorumlar/yayinda) ve panel ayarları
// (reklam/yorum_ayar.json: gizlenen yorumlar, en az yıldız, şeridin açılacağı en az sayı).
// Hiçbir yorum burada üretilmez ya da değiştirilmez; yalnız birleştirilir ve süzülür.
const YORUM_SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev/yorumlar/yayinda';
async function jsonAl(url, ttl) {
  try {
    const r = await fetch(url, { cf: { cacheTtl: ttl, cacheEverything: true } });
    return r.ok ? await r.json() : null;
  } catch (e) { return null; }
}
async function yorumlar() {
  const [magaza, ayarHam, site] = await Promise.all([
    jsonAl(REKLAM_KOK + 'magaza_yorumlar.json', 600),
    jsonAl(REKLAM_KOK + 'yorum_ayar.json', 120),
    jsonAl(YORUM_SAYAC, 60),
  ]);
  const ayar = ayarHam || {};
  const gizli = new Set(Array.isArray(ayar.gizli) ? ayar.gizli : []);
  const one = new Set(Array.isArray(ayar.one) ? ayar.one : []);
  const enAzYildiz = Math.max(1, Math.min(5, Number(ayar.enAzYildiz) || 4));
  const ceviri = (magaza && magaza.ceviri) || {};
  const liste = [].concat((magaza && magaza.yorumlar) || [], (site && site.yorumlar) || [])
    .filter((y) => y && y.id && y.metin && !gizli.has(y.id) && Number(y.yildiz) >= enAzYildiz && (y.kaynak !== 'site' || ayar.siteKapali !== true))
    .map((y) => {
      const c = ceviri[y.id];
      const o = {
        id: y.id, kaynak: y.kaynak, uygulama: y.uygulama, yildiz: Number(y.yildiz) || 0, baslik: y.baslik || '',
        metin: y.metin, ad: y.ad || '', ulke: y.ulke || '', dil: y.dil || (c && c.dil) || '', tarih: y.tarih || '',
        one: one.has(y.id) || y.one === 1 ? 1 : 0,
      };
      if (y.rol) o.rol = y.rol;
      if (y.yanit) o.yanit = y.yanit;
      if (c && c.c) o.c = c.c;
      return o;
    })
    .sort((a, b) => b.one - a.one || (b.tarih > a.tarih ? 1 : b.tarih < a.tarih ? -1 : 0))
    .slice(0, 400);
  const out = {
    ayar: { enAz: Math.max(1, Number(ayar.enAz) || 6), enAzYildiz, hiz: ['yavas', 'orta', 'hizli'].includes(ayar.hiz) ? ayar.hiz : 'orta' },
    yorumlar: liste,
  };
  return new Response(JSON.stringify(out), {
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'public, max-age=120' },
  });
}

// Videolarda ileri/geri sarma: tarayıcı videonun bir parçasını (Range) ister;
// sunucu 206 ile yalnız o parçayı vermezse video sarılamaz. Yalnız /video/* için
// çalışır (_routes.json); diğer her şey doğrudan statik dosyadır.
export default {
  async fetch(request, env) {
    // Google Search Console doğrulama dosyası: Pages "/x.html"i "/x"e
    // yönlendirir; Google dosyayı yönlendirmesiz, tam adıyla görmek ister.
    const url = new URL(request.url);
    if (url.pathname === '/sosyal.json') return sosyal();
    if (url.pathname === '/site-reklam.json') return siteReklam(request);
    if (url.pathname === '/yorumlar.json') return yorumlar();
    if (url.pathname.startsWith('/site-reklam/merkez/')) return siteReklamMedya(url.pathname.slice('/site-reklam/merkez/'.length), request, 'site_merkez/');
    if (url.pathname === '/yonetim-cook') return yonetimCook(request, url);
    if (url.pathname.startsWith('/site-reklam/medya/')) return siteReklamMedya(url.pathname.slice('/site-reklam/medya/'.length), request);
    if (/^\/google[0-9a-f]+\.html$/.test(url.pathname)) {
      const r = await env.ASSETS.fetch(new Request(new URL(url.pathname.slice(0, -5), url), request));
      return new Response(r.status === 200 ? r.body : null, {
        status: r.status === 200 ? 200 : 404,
        headers: { 'Content-Type': 'text/html; charset=utf-8' },
      });
    }
    const res = await env.ASSETS.fetch(request);
    const range = request.headers.get('Range');
    if (res.status === 206 || res.status >= 300 || request.method !== 'GET' && request.method !== 'HEAD') return res;
    const h = new Headers(res.headers);
    h.set('Accept-Ranges', 'bytes');
    h.set('Cache-Control', 'public, max-age=86400');
    const m = range && /^bytes=(\d*)-(\d*)$/.exec(range.trim());
    if (!m || request.method === 'HEAD') return new Response(request.method === 'HEAD' ? null : res.body, { status: res.status, headers: h });
    const buf = await res.arrayBuffer();
    const size = buf.byteLength;
    let start, end;
    if (m[1] === '') {
      start = Math.max(0, size - Number(m[2] || 0));
      end = size - 1;
    } else {
      start = Number(m[1]);
      end = m[2] === '' ? size - 1 : Math.min(Number(m[2]), size - 1);
    }
    if (start >= size || start > end) {
      return new Response(null, { status: 416, headers: { 'Content-Range': `bytes */${size}` } });
    }
    h.set('Content-Range', `bytes ${start}-${end}/${size}`);
    h.set('Content-Length', String(end - start + 1));
    h.delete('Content-Encoding');
    return new Response(buf.slice(start, end + 1), { status: 206, headers: h });
  },
};
