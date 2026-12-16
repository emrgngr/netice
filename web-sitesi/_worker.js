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

// Sitenin kendi reklam alanları (reklam.js): yönetim panelinin `reklamlar` dalına
// yayınladığı reklam/site_reklamlar.json ve görselleri. Sunucu tarafında okunur;
// ziyaretçinin tarayıcısı GitHub'a bağlanmaz. Liste 2 dk, görseller 1 gün önbellekte.
const REKLAM_KOK = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/';
const MEDYA_TUR = { webp: 'image/webp', png: 'image/png', jpg: 'image/jpeg', jpeg: 'image/jpeg', gif: 'image/gif', svg: 'image/svg+xml', mp4: 'video/mp4', webm: 'video/webm' };
async function siteReklam() {
  let veri = {};
  try {
    const r = await fetch(REKLAM_KOK + 'site_reklamlar.json', { cf: { cacheTtl: 120, cacheEverything: true } });
    if (r.ok) veri = await r.json();
  } catch (e) { veri = {}; }
  // Taslak ve durdurulmuş kampanyalar ziyaretçiye gönderilmez; iç notlar ve fiyatlar çıkarılır.
  const kampanyalar = (Array.isArray(veri.kampanyalar) ? veri.kampanyalar : [])
    .filter((k) => k && k.durum === 'aktif')
    .map(({ not: _n, ucret: _u, iletisim: _i, ...k }) => k);
  const out = { ayarlar: veri.ayarlar || {}, alanlar: veri.alanlar || undefined, kampanyalar };
  return new Response(JSON.stringify(out), {
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'public, max-age=120' },
  });
}
async function siteReklamMedya(ad, request) {
  const m = /^[A-Za-z0-9_.-]{1,120}\.([a-z0-9]{2,4})$/.exec(ad);
  if (!m || ad.includes('..') || !MEDYA_TUR[m[1]]) return new Response('Not found', { status: 404 });
  const r = await fetch(REKLAM_KOK + 'site_medya/' + ad, { cf: { cacheTtl: 86400, cacheEverything: true } });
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

// Videolarda ileri/geri sarma: tarayıcı videonun bir parçasını (Range) ister;
// sunucu 206 ile yalnız o parçayı vermezse video sarılamaz. Yalnız /video/* için
// çalışır (_routes.json); diğer her şey doğrudan statik dosyadır.
export default {
  async fetch(request, env) {
    // Google Search Console doğrulama dosyası: Pages "/x.html"i "/x"e
    // yönlendirir; Google dosyayı yönlendirmesiz, tam adıyla görmek ister.
    const url = new URL(request.url);
    if (url.pathname === '/sosyal.json') return sosyal();
    if (url.pathname === '/site-reklam.json') return siteReklam();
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
