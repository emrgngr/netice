/* Netice web sitesi — reklam yönetim paneli.
 *
 * Veri: depodaki `reklamlar` dalında reklam/site_reklamlar.json; görseller reklam/site_medya/.
 * Yayın: GitHub yayın anahtarı (uygulamadaki Reklam yönetimi > Ayarlar > Yayın anahtarı) ile
 * GitHub'a yazılır. Site listeyi 2 dakikada bir tazeler (_worker.js /site-reklam.json).
 * İstatistik ve başvurular: reklam sayacı (Cloudflare Worker) /ozet ve /basvurular.
 * Kampanya ücreti, iç notlar ve başvuru durumları yalnız bu tarayıcıda tutulur (depo herkese açık).
 */
(function () {
  'use strict';
  var NR = window.NeticeReklam;
  var DEPO = 'emrgngr/netice';
  var DAL = 'reklamlar';
  var DOSYA = 'reklam/site_reklamlar.json';
  var MEDYA_KLASOR = 'reklam/site_medya/';
  var RAW = 'https://raw.githubusercontent.com/' + DEPO + '/' + DAL + '/reklam/site_';
  var SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev';
  var TASLAK_ANAHTAR = 'netice_reklam_taslak';
  var IC_ANAHTAR = 'netice_reklam_ic';
  var GUN_ADLARI = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
  var DIL_ADLARI = { tr: 'Türkçe', en: 'English', de: 'Deutsch', fr: 'Français', es: 'Español', it: 'Italiano', pt: 'Português', ru: 'Русский', ar: 'العربية', az: 'Azərbaycanca', zh: '中文', ja: '日本語', ko: '한국어', hi: 'हिन्दी', id: 'Indonesia' };
  var RENKLER = ['#047857', '#B45309', '#1D4ED8', '#BE185D', '#7C3AED', '#0E7490', '#4D7C0F', '#C2410C'];

  var S = {
    anahtar: '', kullanici: null, veri: bosVeri(), yayinli: '', sha: null,
    ozet: null, ozetGun: 30, basvurular: null, sekme: 'genel', suzgec: 'hepsi', ara: '',
    ic: okuJSON(localStorage, IC_ANAHTAR) || { k: {}, b: {} }, blob: {},
  };

  // ---------- yardımcılar ----------
  function bosVeri() { return { surum: 1, ayarlar: {}, alanlar: null, kampanyalar: [] }; }
  function okuJSON(dep, k) { try { return JSON.parse(dep.getItem(k) || 'null'); } catch (e) { return null; } }
  function $(s, k) { return (k || document).querySelector(s); }
  function $$(s, k) { return Array.prototype.slice.call((k || document).querySelectorAll(s)); }
  function esc(s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }
  function sayi(n) { return Math.round(n || 0).toLocaleString('tr-TR'); }
  function oran(t, g) { return g ? (100 * t / g).toLocaleString('tr-TR', { maximumFractionDigits: 2, minimumFractionDigits: 2 }) + '%' : '—'; }
  function gunStr(d) { var p = function (n) { return (n < 10 ? '0' : '') + n; }; return d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate()); }
  function tarihGoster(s) { if (!s) return '—'; var p = s.split('-'); return p[2] + '.' + p[1] + '.' + p[0]; }
  function gunEkle(d, n) { var x = new Date(d); x.setDate(x.getDate() + n); return x; }
  function yeniId() { return 'k' + Date.now().toString(36) + Math.random().toString(36).slice(2, 5); }
  function icKaydet() { localStorage.setItem(IC_ANAHTAR, JSON.stringify(S.ic)); }
  function alanBul(id) { return NR.ALANLAR.filter(function (a) { return a.id === id; })[0]; }
  function medyaUrl(yol) {
    if (!yol) return '';
    if (/^(https:|data:|blob:)/.test(yol)) return yol;
    if (S.blob[yol]) return S.blob[yol];
    if (/^\//.test(yol)) return yol;
    return RAW + yol.replace(/^\/+/, '');
  }
  NR.medyaCoz = medyaUrl;

  var bildirimZ;
  function bildir(m, hata) {
    var b = $('#bildirim');
    b.textContent = m;
    b.className = 'ry-bildirim acik' + (hata ? ' hata' : '');
    clearTimeout(bildirimZ);
    bildirimZ = setTimeout(function () { b.className = 'ry-bildirim'; }, hata ? 6000 : 3200);
  }

  var IKON = {
    genel: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="9" rx="2"/><rect x="14" y="3" width="7" height="5" rx="2"/><rect x="14" y="12" width="7" height="9" rx="2"/><rect x="3" y="16" width="7" height="5" rx="2"/></svg>',
    kampanyalar: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 11l15-6v14L3 13z"/><path d="M7 13v5a2 2 0 0 0 4 0v-4"/></svg>',
    alanlar: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="3"/><path d="M3 9h18M9 21V9"/></svg>',
    takvim: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="5" width="18" height="16" rx="3"/><path d="M3 10h18M8 3v4M16 3v4"/></svg>',
    istatistik: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/></svg>',
    yorumlar: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 12a8 8 0 0 1-11.6 7.1L4 20.5l1.4-5A8 8 0 1 1 21 12z"/><path d="M9 10.5l1.5 1.5L15 8"/></svg>',
    oneriler: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18h6M10 21h4"/><path d="M12 3a6 6 0 0 0-3.8 10.6c.6.6.8 1.2.8 2.4h6c0-1.2.2-1.8.8-2.4A6 6 0 0 0 12 3z"/></svg>',
    basvurular: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16v12H8l-4 4z"/><path d="M8 9h8M8 12h5"/></svg>',
    ayarlar: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/></svg>',
    duzenle: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 20h4L20 8l-4-4L4 16z"/></svg>',
    cogalt: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="8" y="8" width="13" height="13" rx="2"/><path d="M16 8V5a2 2 0 0 0-2-2H5a2 2 0 0 0-2 2v9a2 2 0 0 0 2 2h3"/></svg>',
    durdur: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M8 5v14M16 5v14"/></svg>',
    baslat: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M7 4l13 8-13 8z"/></svg>',
    sil: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13"/></svg>',
    goz: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 12s4-7 10-7 10 7 10 7-4 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/></svg>',
    gorsel: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="5" width="18" height="14" rx="2"/><circle cx="8.5" cy="10" r="1.6"/><path d="M21 16l-5-5-9 8"/></svg>',
    slider: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="6" y="5" width="12" height="14" rx="2"/><path d="M3 8v8M21 8v8"/></svg>',
    video: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="5" width="14" height="14" rx="2"/><path d="M17 10l4-2v8l-4-2"/></svg>',
    metin: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 6h16M4 11h16M4 16h10"/></svg>',
  };
  var SEKMELER = [
    ['genel', 'Genel bakış', 'Reklamlarınızın bugünkü durumu'],
    ['kampanyalar', 'Kampanyalar', 'Reklamları ekleyin, düzenleyin, durdurun'],
    ['alanlar', 'Reklam alanları', 'Sitedeki yerler: aç/kapat, boşken ne görünsün'],
    ['takvim', 'Takvim', 'Hangi reklam ne zaman yayında'],
    ['istatistik', 'İstatistik', 'Görülme, tıklama ve tıklama oranı'],
    ['basvurular', 'Başvurular', '"Reklam verin" formundan gelenler'],
    ['yorumlar', 'Yorumlar', 'Kullanıcı yorumları: onaylayın, gizleyin, şeridi ayarlayın'],
    ['oneriler', 'Öneriler', 'Ürün sayfalarındaki formdan gelen öneri ve sorunlar'],
    ['ayarlar', 'Ayarlar', 'Genel ayarlar, fiyat listesi, yedek'],
  ];

  // ---------- kampanya durumu ----------
  function durum(k) {
    var bugun = gunStr(new Date());
    if (k.durum === 'taslak') return ['taslak', 'Taslak'];
    if (k.durum === 'durduruldu') return ['durduruldu', 'Durduruldu'];
    if (k.bitis && bugun > k.bitis) return ['bitti', 'Bitti'];
    if (k.baslangic && bugun < k.baslangic) return ['planli', 'Planlı'];
    return ['yayinda', 'Yayında'];
  }
  function rozet(k) { var d = durum(k); return '<span class="ry-rozet-durum d-' + d[0] + '">' + d[1] + '</span>'; }
  function kucukResim(k) {
    var src = k.tur === 'slider' ? (k.slaytlar && k.slaytlar[0] && k.slaytlar[0].gorsel) : k.tur === 'video' ? k.poster : k.tur === 'metin' ? '' : k.gorsel;
    if (!src) return '<span class="ry-kucukresim metin">' + (k.tur === 'video' ? 'VİDEO' : k.tur === 'metin' ? 'METİN' : '—') + '</span>';
    return '<img class="ry-kucukresim" src="' + esc(medyaUrl(src)) + '" alt="">';
  }
  function istat(id) {
    var o = S.ozet && S.ozet['w_' + id];
    if (!o) return { g: 0, t: 0, a: { g: 0, t: 0 }, b: { g: 0, t: 0 } };
    return { g: o.a.g + o.b.g, t: o.a.t + o.b.t, a: o.a, b: o.b, gunluk: o.gunluk };
  }

  // ---------- GitHub ----------
  function gh(yol, ayar) {
    ayar = ayar || {};
    var h = { Authorization: 'Bearer ' + S.anahtar, Accept: 'application/vnd.github+json', 'X-GitHub-Api-Version': '2022-11-28' };
    if (ayar.body) h['Content-Type'] = 'application/json';
    return fetch('https://api.github.com' + yol, { method: ayar.method || 'GET', headers: h, body: ayar.body ? JSON.stringify(ayar.body) : undefined, cache: 'no-store' });
  }
  function b64(str) {
    var bytes = new TextEncoder().encode(str), s = '';
    for (var i = 0; i < bytes.length; i += 0x8000) s += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
    return btoa(s);
  }
  function b64Coz(b) {
    var bin = atob(b.replace(/\s/g, '')), arr = new Uint8Array(bin.length);
    for (var i = 0; i < bin.length; i++) arr[i] = bin.charCodeAt(i);
    return new TextDecoder().decode(arr);
  }
  function bufB64(buf) {
    var bytes = new Uint8Array(buf), s = '';
    for (var i = 0; i < bytes.length; i += 0x8000) s += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
    return btoa(s);
  }
  function dalHazir() {
    return gh('/repos/' + DEPO + '/branches/' + DAL).then(function (r) {
      if (r.ok) return;
      if (r.status !== 404) throw new Error('Reklam dalı okunamadı (' + r.status + ')');
      return gh('/repos/' + DEPO).then(function (x) { return x.json(); }).then(function (repo) {
        return gh('/repos/' + DEPO + '/git/ref/heads/' + (repo.default_branch || 'main'));
      }).then(function (x) { return x.json(); }).then(function (ref) {
        return gh('/repos/' + DEPO + '/git/refs', { method: 'POST', body: { ref: 'refs/heads/' + DAL, sha: ref.object.sha } });
      }).then(function (x) { if (!x.ok) throw new Error('Reklam dalı oluşturulamadı (' + x.status + ')'); });
    });
  }
  function veriYukle() {
    return gh('/repos/' + DEPO + '/contents/' + DOSYA + '?ref=' + DAL).then(function (r) {
      if (r.status === 404) { S.sha = null; return bosVeri(); }
      if (!r.ok) throw new Error('Reklam listesi okunamadı (' + r.status + ')');
      return r.json().then(function (j) { S.sha = j.sha; return JSON.parse(b64Coz(j.content || '') || '{}'); });
    }).then(function (v) {
      v = v || {};
      S.veri = { surum: 1, ayarlar: v.ayarlar || {}, alanlar: v.alanlar || null, kampanyalar: Array.isArray(v.kampanyalar) ? v.kampanyalar : [] };
      S.yayinli = JSON.stringify(S.veri);
      // Yayınlanmamış yerel taslak varsa sor.
      var t = okuJSON(localStorage, TASLAK_ANAHTAR + '_kaynak');
      if (t && JSON.stringify(t) !== S.yayinli && t._kayit && confirm('Bu bilgisayarda yayınlanmamış değişiklikler var (' + new Date(t._kayit).toLocaleString('tr-TR') + '). Devam edilsin mi?\n\nTamam: taslağa devam · İptal: yayındaki hâli kullan')) {
        delete t._kayit;
        S.veri = t;
      }
      taslakYaz();
    });
  }
  function degisti() { return JSON.stringify(S.veri) !== S.yayinli; }
  function taslakYaz(onizlenen) {
    var v = JSON.parse(JSON.stringify(S.veri));
    var kaynak = JSON.parse(JSON.stringify(S.veri));
    kaynak._kayit = Date.now();
    if (degisti()) localStorage.setItem(TASLAK_ANAHTAR + '_kaynak', JSON.stringify(kaynak)); else localStorage.removeItem(TASLAK_ANAHTAR + '_kaynak');
    // Site önizlemesi (?reklam-taslak=1) için: önizlenen kampanya plan ve süzgeçten bağımsız en öne alınır.
    if (onizlenen) {
      v.kampanyalar = v.kampanyalar.map(function (k) {
        if (k.id !== onizlenen.id) return k;
        var x = JSON.parse(JSON.stringify(onizlenen));
        x.durum = 'aktif'; x.baslangic = ''; x.bitis = ''; x.gunler = []; x.saat = null; x.siklik = 0; x.oncelik = 99; x.diller = []; x.cihaz = 'hepsi';
        return x;
      });
      if (!v.kampanyalar.some(function (k) { return k.id === onizlenen.id; })) {
        var y = JSON.parse(JSON.stringify(onizlenen));
        y.durum = 'aktif'; y.baslangic = ''; y.bitis = ''; y.gunler = []; y.saat = null; y.siklik = 0; y.oncelik = 99; y.diller = []; y.cihaz = 'hepsi';
        v.kampanyalar.push(y);
      }
    }
    localStorage.setItem(TASLAK_ANAHTAR, JSON.stringify(v));
    durumGuncelle();
  }
  function degisiklik() { taslakYaz(); }
  function durumGuncelle() {
    var d = $('#yayin-durum'), b = $('#yayinla-dugme');
    if (!d) return;
    if (degisti()) { d.textContent = 'Yayınlanmamış değişiklik var'; d.className = 'ry-durum bekliyor'; b.disabled = false; }
    else { d.textContent = 'Sitedekiyle aynı'; d.className = 'ry-durum'; b.disabled = true; }
  }
  function yayinla() {
    var b = $('#yayinla-dugme');
    b.disabled = true; b.textContent = 'Yayınlanıyor…';
    var v = JSON.parse(JSON.stringify(S.veri));
    v.guncelleme = new Date().toISOString();
    var metin = JSON.stringify(v, null, 1);
    dalHazir().then(function () {
      return gh('/repos/' + DEPO + '/contents/' + DOSYA + '?ref=' + DAL).then(function (r) { return r.ok ? r.json() : null; });
    }).then(function (j) {
      var shaNow = j ? j.sha : null;
      if (S.sha && shaNow && shaNow !== S.sha && !confirm('Reklam listesi siz bu sayfayı açtıktan sonra başka bir yerden (ör. başka bir bilgisayardan) değiştirilmiş. Yine de sizin hâliniz yayınlansın mı?')) throw new Error('Yayın iptal edildi');
      return gh('/repos/' + DEPO + '/contents/' + DOSYA, { method: 'PUT', body: { message: 'Site reklamları güncellendi (panel)', content: b64(metin), branch: DAL, sha: shaNow || undefined } });
    }).then(function (r) {
      if (!r.ok) return r.json().catch(function () { return {}; }).then(function (e) { throw new Error('Yayınlanamadı (' + r.status + ') ' + (e.message || '')); });
      return r.json();
    }).then(function (j) {
      S.sha = j.content && j.content.sha;
      S.yayinli = JSON.stringify(S.veri);
      localStorage.removeItem(TASLAK_ANAHTAR + '_kaynak');
      taslakYaz();
      bildir('Yayınlandı. Sitede en geç 5 dakika içinde görünür.');
    }).catch(function (e) { bildir(e.message, true); }).then(function () { b.textContent = 'Yayınla'; durumGuncelle(); });
  }

  // Görsel: tarayıcıda WebP'ye çevrilir (en çok 2400 px), sonra depoya yüklenir.
  function gorselHazirla(dosya) {
    return new Promise(function (ok, hata) {
      if (/svg|gif/.test(dosya.type)) { dosya.arrayBuffer().then(function (b) { ok({ buf: b, uzanti: dosya.type.indexOf('svg') >= 0 ? 'svg' : 'gif', tur: dosya.type }); }); return; }
      var img = new Image();
      img.onload = function () {
        var en = img.naturalWidth, boy = img.naturalHeight, max = 2400;
        if (en > max) { boy = Math.round(boy * max / en); en = max; }
        var c = document.createElement('canvas'); c.width = en; c.height = boy;
        c.getContext('2d').drawImage(img, 0, 0, en, boy);
        c.toBlob(function (bl) {
          if (!bl) { hata(new Error('Görsel çevrilemedi')); return; }
          bl.arrayBuffer().then(function (b) { ok({ buf: b, uzanti: 'webp', tur: 'image/webp', en: en, boy: boy }); });
        }, 'image/webp', 0.88);
      };
      img.onerror = function () { hata(new Error('Görsel açılamadı')); };
      img.src = URL.createObjectURL(dosya);
    });
  }
  function medyaYukle(dosya) {
    var video = /^video\//.test(dosya.type);
    if (video && dosya.size > 20 * 1024 * 1024) return Promise.reject(new Error('Video en çok 20 MB olabilir. Daha kısa ya da sıkıştırılmış bir video seçin.'));
    if (!video && dosya.size > 15 * 1024 * 1024) return Promise.reject(new Error('Görsel çok büyük (en çok 15 MB).'));
    var hazir = video
      ? dosya.arrayBuffer().then(function (b) { return { buf: b, uzanti: /webm/.test(dosya.type) ? 'webm' : 'mp4', tur: dosya.type }; })
      : gorselHazirla(dosya);
    return dalHazir().then(function () { return hazir; }).then(function (h) {
      var ad = Date.now().toString(36) + '-' + Math.random().toString(36).slice(2, 7) + '.' + h.uzanti;
      return gh('/repos/' + DEPO + '/contents/' + MEDYA_KLASOR + ad, { method: 'PUT', body: { message: 'Site reklam görseli: ' + ad, content: bufB64(h.buf), branch: DAL } }).then(function (r) {
        if (!r.ok) throw new Error('Yüklenemedi (' + r.status + ')');
        var yol = 'medya/' + ad;
        S.blob[yol] = URL.createObjectURL(new Blob([h.buf], { type: h.tur }));
        return { yol: yol, en: h.en, boy: h.boy };
      });
    });
  }

  // ---------- Reklam sayacı ----------
  function ozetAl(zorla) {
    if (S.ozet && !zorla) return Promise.resolve(S.ozet);
    return fetch(SAYAC + '/ozet?gun=' + S.ozetGun, { headers: { Authorization: 'Bearer ' + S.anahtar } })
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (j) { S.ozet = j.reklamlar || {}; return S.ozet; })
      .catch(function () { S.ozet = S.ozet || {}; S.ozetHata = true; return S.ozet; });
  }
  function basvuruAl(zorla) {
    if (S.basvurular && !zorla) return Promise.resolve(S.basvurular);
    return fetch(SAYAC + '/basvurular', { headers: { Authorization: 'Bearer ' + S.anahtar } })
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (j) { S.basvurular = j.basvurular || []; return S.basvurular; })
      .catch(function () { S.basvurular = S.basvurular || []; S.basvuruHata = true; return S.basvurular; });
  }
  function siteBasvurulari() { return (S.basvurular || []).filter(function (b) { return /\/site$/.test(b.alan || ''); }); }
  function yeniBasvuruSayisi() { return (S.basvurular || []).filter(function (b) { return !(S.ic.b[b.id]); }).length; }

  // ---------- Giriş ----------
  function girisGoster(hata) {
    $('#uygulama').hidden = true;
    $('#giris').hidden = false;
    $('#giris-hata').textContent = hata || '';
    $('#giris-anahtar').focus();
  }
  function girisYap(anahtar, hatirla) {
    S.anahtar = anahtar.trim();
    return gh('/user').then(function (r) {
      if (r.status === 401) throw new Error('Anahtar geçersiz ya da süresi dolmuş.');
      if (!r.ok) throw new Error('GitHub\'a bağlanılamadı (' + r.status + ').');
      return r.json();
    }).then(function (u) {
      S.kullanici = u;
      return gh('/repos/' + DEPO).then(function (r) { if (!r.ok) throw new Error('Bu anahtar ' + DEPO + ' deposunu göremiyor.'); });
    }).then(function () {
      if (hatirla) localStorage.setItem('netice_reklam_anahtar', S.anahtar); else sessionStorage.setItem('netice_reklam_anahtar', S.anahtar);
      return veriYukle();
    }).then(function () {
      $('#giris').hidden = true;
      $('#uygulama').hidden = false;
      $('#kullanici').innerHTML = '<span>Giriş: <b>' + esc(S.kullanici.login) + '</b></span><button type="button" id="cikis">Çıkış yap</button>';
      $('#cikis').onclick = function () {
        localStorage.removeItem('netice_reklam_anahtar'); sessionStorage.removeItem('netice_reklam_anahtar');
        location.reload();
      };
      menuCiz();
      git(location.hash.slice(1) || 'genel');
      ozetAl().then(function () { ciz(); });
      basvuruAl().then(function () { menuCiz(); if (S.sekme === 'genel' || S.sekme === 'basvurular') ciz(); });
      yorumAl().then(function () { menuCiz(); if (S.sekme === 'yorumlar') ciz(); });
      oneriAl().then(function () { menuCiz(); if (S.sekme === 'oneriler') ciz(); });
    });
  }

  // ---------- İskelet ----------
  function menuCiz() {
    var yeni = S.basvurular ? yeniBasvuruSayisi() : 0;
    $('#menu').innerHTML = SEKMELER.map(function (s) {
      return '<button type="button" data-sekme="' + s[0] + '"' + (S.sekme === s[0] ? ' aria-current="page"' : '') + '>' + IKON[s[0]] + '<span class="etiket">' + s[1] + '</span>' + (s[0] === 'basvurular' && yeni ? '<span class="ry-rozet">' + yeni + '</span>' : '') + (s[0] === 'yorumlar' && yorumBekleyen() ? '<span class="ry-rozet">' + yorumBekleyen() + '</span>' : '') + (s[0] === 'oneriler' && oneriYeni() ? '<span class="ry-rozet">' + oneriYeni() + '</span>' : '') + '</button>';
    }).join('');
    $$('#menu button').forEach(function (b) { b.onclick = function () { git(b.dataset.sekme); }; });
  }
  function git(sekme) {
    if (!SEKMELER.some(function (s) { return s[0] === sekme; })) sekme = 'genel';
    S.sekme = sekme;
    if (location.hash.slice(1) !== sekme) history.replaceState(null, '', '#' + sekme);
    menuCiz();
    ciz();
    window.scrollTo(0, 0);
  }
  function ciz() {
    var s = SEKMELER.filter(function (x) { return x[0] === S.sekme; })[0];
    $('#baslik').textContent = s[1];
    $('#altbaslik').textContent = s[2];
    var f = { genel: genelCiz, kampanyalar: kampanyalarCiz, alanlar: alanlarCiz, takvim: takvimCiz, istatistik: istatistikCiz, basvurular: basvurularCiz, yorumlar: yorumlarCiz, oneriler: onerilerCiz, ayarlar: ayarlarCiz }[S.sekme];
    $('#icerik').innerHTML = '';
    f($('#icerik'));
    durumGuncelle();
  }

  // ---------- Genel bakış ----------
  function genelCiz(kap) {
    var ks = S.veri.kampanyalar;
    var yayinda = ks.filter(function (k) { return durum(k)[0] === 'yayinda'; });
    var bugun = new Date().toISOString().slice(0, 10);
    var bg = 0, bt = 0, tg = 0, tt = 0;
    Object.keys(S.ozet || {}).forEach(function (id) {
      if (id.indexOf('w_') !== 0) return;
      var o = S.ozet[id];
      tg += o.a.g + o.b.g; tt += o.a.t + o.b.t;
      var d = o.gunluk[bugun]; if (d) { bg += d.g; bt += d.t; }
    });
    var doluAlan = NR.ALANLAR.filter(function (a) { return yayinda.some(function (k) { return (k.alanlar || []).indexOf(a.id) >= 0; }); }).length;
    var gelir = yayinda.reduce(function (s, k) { return s + (Number((S.ic.k[k.id] || {}).ucret) || 0); }, 0);
    kap.innerHTML =
      '<div class="ry-kpiler">' +
      kpi('Yayındaki kampanya', yayinda.length, ks.length + ' kampanyanın', true) +
      kpi('Bugün görülme', sayi(bg), 'tıklama: ' + sayi(bt)) +
      kpi('Son ' + S.ozetGun + ' gün görülme', sayi(tg), 'tıklama ' + sayi(tt) + ' · oran ' + oran(tt, tg)) +
      kpi('Dolu alan', doluAlan + ' / ' + NR.ALANLAR.length, 'boş alan: ' + (NR.ALANLAR.length - doluAlan)) +
      kpi('Yeni başvuru', S.basvurular ? yeniBasvuruSayisi() : '…', 'site formu: ' + siteBasvurulari().length) +
      (gelir ? kpi('Yayındaki anlaşmalar', sayi(gelir) + ' ₺', 'bu bilgisayardaki ücret notlarından') : '') +
      '</div>' +
      (S.ozetHata ? '<div class="ry-uyari">İstatistik sunucusuna şu an ulaşılamadı; sayılar sonra görünecek.</div>' : '') +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Son ' + S.ozetGun + ' gün</h2><div class="ry-lejant"><span><i style="background:var(--mint)"></i>Görülme</span><span><i style="background:var(--gold)"></i>Tıklama</span></div></div><div class="ry-grafik" id="g-grafik"></div></div>' +
      '<div class="ry-iki">' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Şu an yayında</h2><button class="btn primary" type="button" id="g-yeni">+ Yeni kampanya</button></div>' + kampanyaTablosu(yayinda, true) + '</div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Yaklaşanlar ve bitenler</h2></div>' + yaklasanlar() + '</div>' +
      '</div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Kısayollar</h2></div><div class="row">' +
      '<a class="btn ghost" href="/?reklam-alanlari=1" target="_blank" rel="noopener">Sitede tüm reklam alanlarını göster</a>' +
      '<a class="btn ghost" href="/?reklam-taslak=1" target="_blank" rel="noopener">Taslağı ana sayfada gör</a>' +
      '<a class="btn ghost" href="/reklam-ver.html" target="_blank" rel="noopener">"Reklam verin" sayfası</a>' +
      '</div></div>';
    grafik($('#g-grafik'), gunlukToplam(function (id) { return id.indexOf('w_') === 0; }));
    $('#g-yeni').onclick = function () { duzenleyici(null); };
    tabloBagla(kap);
  }
  function kpi(ad, deger, alt, vurgu) { return '<div class="ry-kpi' + (vurgu ? ' vurgu' : '') + '"><span>' + esc(ad) + '</span><b>' + esc(deger) + '</b><small>' + esc(alt || '') + '</small></div>'; }
  function yaklasanlar() {
    var bugun = new Date(), b7 = gunStr(gunEkle(bugun, 7)), bs = gunStr(bugun);
    var l = S.veri.kampanyalar.filter(function (k) { return k.durum === 'aktif' && ((k.bitis && k.bitis >= bs && k.bitis <= b7) || (k.baslangic && k.baslangic > bs && k.baslangic <= b7)); });
    if (!l.length) return '<div class="ry-bos">Önümüzdeki 7 günde başlayan ya da biten kampanya yok.</div>';
    return '<div class="ry-tablo-kap"><table class="ry-tablo"><tbody>' + l.map(function (k) {
      var bas = k.baslangic && k.baslangic > bs;
      return '<tr><td><div class="ry-ad">' + esc(k.ad) + '<small>' + esc(k.reklamveren || '') + '</small></div></td><td>' + (bas ? 'Başlıyor: ' + tarihGoster(k.baslangic) : 'Bitiyor: ' + tarihGoster(k.bitis)) + '</td></tr>';
    }).join('') + '</tbody></table></div>';
  }
  function gunlukToplam(suz) {
    var gunler = [];
    for (var i = S.ozetGun - 1; i >= 0; i--) gunler.push({ gun: new Date(Date.now() - i * 86400000).toISOString().slice(0, 10), g: 0, t: 0 });
    var idx = {}; gunler.forEach(function (g, i) { idx[g.gun] = i; });
    Object.keys(S.ozet || {}).forEach(function (id) {
      if (!suz(id)) return;
      var gl = S.ozet[id].gunluk || {};
      Object.keys(gl).forEach(function (d) { if (idx[d] != null) { gunler[idx[d]].g += gl[d].g; gunler[idx[d]].t += gl[d].t; } });
    });
    return gunler;
  }
  function grafik(kap, gunler) {
    var W = 900, H = 220, P = 34, n = gunler.length;
    var mg = Math.max(10, Math.max.apply(null, gunler.map(function (g) { return g.g; })));
    var mt = Math.max(2, Math.max.apply(null, gunler.map(function (g) { return g.t; })));
    var bw = (W - P * 2) / n;
    var s = '<svg viewBox="0 0 ' + W + ' ' + (H + 24) + '" role="img" aria-label="Günlük görülme ve tıklama">';
    for (var i = 0; i <= 4; i++) { var y = P / 2 + (H - P) * i / 4; s += '<line class="izgara" x1="' + P + '" x2="' + (W - P) + '" y1="' + y + '" y2="' + y + '"/><text x="' + (P - 6) + '" y="' + (y + 3) + '" text-anchor="end">' + sayi(mg * (1 - i / 4)) + '</text>'; }
    var nokt = [];
    gunler.forEach(function (g, i) {
      var h = (H - P) * g.g / mg, x = P + i * bw;
      s += '<rect class="bar" x="' + (x + bw * 0.15) + '" y="' + (H - P / 2 - h) + '" width="' + (bw * 0.7) + '" height="' + Math.max(0, h) + '" rx="2"><title>' + tarihGoster(g.gun) + ': ' + sayi(g.g) + ' görülme, ' + sayi(g.t) + ' tıklama</title></rect>';
      nokt.push([x + bw / 2, H - P / 2 - (H - P) * g.t / mt]);
      if (n <= 31 ? i % Math.ceil(n / 10) === 0 : i % 15 === 0) s += '<text x="' + (x + bw / 2) + '" y="' + (H + 8) + '" text-anchor="middle">' + g.gun.slice(8) + '.' + g.gun.slice(5, 7) + '</text>';
    });
    s += '<polyline class="cizgi" points="' + nokt.map(function (p) { return p[0].toFixed(1) + ',' + p[1].toFixed(1); }).join(' ') + '"/>';
    s += '<text x="' + (W - P + 6) + '" y="' + (P / 2 + 3) + '" fill="var(--gold-ink)">' + sayi(mt) + '</text>';
    s += '</svg>';
    kap.innerHTML = s;
  }

  // ---------- Kampanyalar ----------
  function kampanyaTablosu(liste, kisa) {
    if (!liste.length) return '<div class="ry-bos">' + (kisa ? 'Şu an yayında reklam yok.' : 'Bu süzgeçte kampanya yok.') + '</div>';
    return '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th></th><th>Kampanya</th>' + (kisa ? '' : '<th>Durum</th><th>Tarih</th><th>Alan</th>') + '<th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th><th></th></tr></thead><tbody>' +
      liste.map(function (k) {
        var st = istat(k.id);
        return '<tr data-id="' + esc(k.id) + '"><td>' + kucukResim(k) + '</td><td><div class="ry-ad">' + esc(k.ad || '(adsız)') + '<small>' + esc(k.reklamveren || '') + '</small></div></td>' +
          (kisa ? '' : '<td>' + rozet(k) + '</td><td style="white-space:nowrap">' + tarihGoster(k.baslangic) + ' – ' + (k.bitis ? tarihGoster(k.bitis) : 'süresiz') + '</td><td>' + (k.alanlar || []).length + '</td>') +
          '<td class="sayi">' + sayi(st.g) + '</td><td class="sayi">' + sayi(st.t) + '</td><td class="sayi">' + oran(st.t, st.g) + '</td>' +
          '<td><div class="ry-islem">' +
          '<button class="ry-ikon" type="button" data-is="duzenle" title="Düzenle">' + IKON.duzenle + '</button>' +
          (kisa ? '' : '<button class="ry-ikon" type="button" data-is="onizle" title="Sitede önizle">' + IKON.goz + '</button>' +
            '<button class="ry-ikon" type="button" data-is="cogalt" title="Çoğalt">' + IKON.cogalt + '</button>' +
            (k.durum === 'aktif' ? '<button class="ry-ikon" type="button" data-is="durdur" title="Durdur">' + IKON.durdur + '</button>' : '<button class="ry-ikon" type="button" data-is="baslat" title="Yayına al">' + IKON.baslat + '</button>') +
            '<button class="ry-ikon tehlike" type="button" data-is="sil" title="Sil">' + IKON.sil + '</button>') +
          '</div></td></tr>';
      }).join('') + '</tbody></table></div>';
  }
  function kampanyaBul(id) { return S.veri.kampanyalar.filter(function (k) { return k.id === id; })[0]; }
  function tabloBagla(kap) {
    $$('tr[data-id] [data-is]', kap).forEach(function (b) {
      b.onclick = function () {
        var k = kampanyaBul(b.closest('tr').dataset.id);
        if (!k) return;
        var is = b.dataset.is;
        if (is === 'duzenle') duzenleyici(k);
        else if (is === 'onizle') siteOnizle(k);
        else if (is === 'cogalt') {
          var y = JSON.parse(JSON.stringify(k)); y.id = yeniId(); y.ad = k.ad + ' (kopya)'; y.durum = 'taslak';
          S.veri.kampanyalar.unshift(y); degisiklik(); ciz(); bildir('Kopya taslak olarak eklendi.');
        } else if (is === 'durdur') { k.durum = 'durduruldu'; degisiklik(); ciz(); bildir('Durduruldu. Sitede kalkması için Yayınla\'ya basın.'); }
        else if (is === 'baslat') { k.durum = 'aktif'; degisiklik(); ciz(); bildir('Yayına alındı. Sitede görünmesi için Yayınla\'ya basın.'); }
        else if (is === 'sil') {
          if (!confirm('"' + k.ad + '" silinsin mi? (Yayınla\'ya basana kadar sitede durur.)')) return;
          S.veri.kampanyalar = S.veri.kampanyalar.filter(function (x) { return x !== k; }); degisiklik(); ciz();
        }
      };
    });
  }
  function kampanyalarCiz(kap) {
    var ks = S.veri.kampanyalar;
    var say = { hepsi: ks.length };
    ks.forEach(function (k) { var d = durum(k)[0]; say[d] = (say[d] || 0) + 1; });
    var suz = [['hepsi', 'Tümü'], ['yayinda', 'Yayında'], ['planli', 'Planlı'], ['taslak', 'Taslak'], ['durduruldu', 'Durduruldu'], ['bitti', 'Bitti']];
    var ara = S.ara.toLocaleLowerCase('tr');
    var liste = ks.filter(function (k) {
      if (S.suzgec !== 'hepsi' && durum(k)[0] !== S.suzgec) return false;
      return !ara || ((k.ad || '') + ' ' + (k.reklamveren || '')).toLocaleLowerCase('tr').indexOf(ara) >= 0;
    });
    kap.innerHTML = '<div class="ry-kart"><div class="ry-kart-bas"><div class="ry-suzgec">' +
      suz.map(function (s) { return '<button class="ry-cip" type="button" data-suz="' + s[0] + '" aria-pressed="' + (S.suzgec === s[0]) + '">' + s[1] + '<span class="n">' + (say[s[0]] || 0) + '</span></button>'; }).join('') +
      '</div><div class="row"><input class="ry-ara" type="search" id="k-ara" placeholder="Kampanya ya da reklamveren ara" value="' + esc(S.ara) + '"><button class="btn primary" type="button" id="k-yeni">+ Yeni kampanya</button></div></div>' +
      kampanyaTablosu(liste, false) + '</div>' +
      '<p class="ry-ipucu">Değişiklikler önce bu bilgisayarda taslak olarak tutulur. Sitede görünmeleri için üstteki <b>Yayınla</b> düğmesine basın. "Sitede önizle" (göz) düğmesi reklamı yayınlamadan gerçek sayfada gösterir.</p>';
    $$('[data-suz]', kap).forEach(function (b) { b.onclick = function () { S.suzgec = b.dataset.suz; ciz(); }; });
    $('#k-ara').oninput = function (e) { S.ara = e.target.value; var p = e.target.selectionStart; ciz(); var a = $('#k-ara'); a.focus(); a.setSelectionRange(p, p); };
    $('#k-yeni').onclick = function () { duzenleyici(null); };
    tabloBagla(kap);
  }
  function siteOnizle(k) {
    taslakYaz(k);
    var alan = alanBul((k.alanlar || [])[0] || 'index_ust') || alanBul('index_ust');
    var sayfa = alan.sayfa === '*' ? 'index' : alan.sayfa;
    window.open('/' + (sayfa === 'index' ? '' : sayfa + '.html') + '?reklam-taslak=1#' , '_blank', 'noopener');
  }

  // ---------- Düzenleyici ----------
  function yeniKampanya() {
    var b = new Date();
    return { id: yeniId(), ad: '', reklamveren: '', durum: 'aktif', tur: 'gorsel', tema: 'zumrut', alanlar: [], baslangic: gunStr(b), bitis: gunStr(gunEkle(b, 30)), gunler: [], saat: null, diller: [], cihaz: 'hepsi', oncelik: 3, agirlik: 5, siklik: 0, baglanti: '', utm: true, dugme: '', kod: '', alt: '', gorsel: '', mobilGorsel: '', geceGorsel: '', gorselB: '', slaytlar: [], sure: 4, gecis: 'kaydir', video: '', poster: '', baslik: '', metin: '', logo: '' };
  }
  function duzenleyici(asil) {
    var k = asil ? JSON.parse(JSON.stringify(asil)) : yeniKampanya();
    if (!k.slaytlar) k.slaytlar = [];
    var ic = JSON.parse(JSON.stringify(S.ic.k[k.id] || {}));
    var cihazOn = 'masaustu', alanOn = (k.alanlar && k.alanlar[0]) || 'index_ust';
    var m = $('#modal');
    m.hidden = false;
    document.body.style.overflow = 'hidden';
    function kapat() { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; document.removeEventListener('keydown', esck); }
    function esck(e) { if (e.key === 'Escape') kapat(); }
    document.addEventListener('keydown', esck);

    function yukleKutusu(alanAdi, baslik, ipucu, kabul) {
      var deger = k[alanAdi];
      var gor = deger ? (/\.(mp4|webm)$/.test(deger) ? '<video src="' + esc(medyaUrl(deger)) + '" muted></video>' : '<img src="' + esc(medyaUrl(deger)) + '" alt="">') : '<span class="bos">yok</span>';
      return '<div class="ry-yukle">' + gor + '<div class="ry-yukle-bilgi"><b>' + baslik + '</b><span class="ry-ipucu">' + ipucu + '</span><div class="row">' +
        '<label class="btn ghost" style="display:inline-flex">' + (deger ? 'Değiştir' : 'Dosya seç') + '<input type="file" accept="' + (kabul || 'image/*') + '" data-yukle="' + alanAdi + '" hidden></label>' +
        (deger ? '<button class="btn ghost" type="button" data-kaldir="' + alanAdi + '">Kaldır</button>' : '') + '</div></div></div>';
    }
    function alanSecici() {
      var gruplar = {};
      NR.ALANLAR.filter(function (a) { return !a.yok || (k.alanlar || []).indexOf(a.id) >= 0; }).forEach(function (a) { (gruplar[a.sayfaAd] = gruplar[a.sayfaAd] || []).push(a); });
      return '<div class="ry-hizli">' +
        '<button type="button" data-hizli="ust">Tüm sayfaların üst bandı</button><button type="button" data-hizli="hepsi-bant">Tüm bantlar</button><button type="button" data-hizli="ana">Yalnız ana sayfa</button><button type="button" data-hizli="temizle">Temizle</button></div>' +
        '<div class="ry-alan-sec">' + Object.keys(gruplar).map(function (g) {
          return '<div class="ry-alan-sec-grup"><b>' + esc(g) + '</b><div class="ry-secim">' + gruplar[g].map(function (a) {
            return '<label title="' + esc(a.aciklama) + ' · ' + NR.BICIMLER[a.bicim].olcu + '"><input type="checkbox" name="alan" value="' + a.id + '"' + ((k.alanlar || []).indexOf(a.id) >= 0 ? ' checked' : '') + '>' + esc(a.konumAd) + ' <small class="yr-oran">' + a_oran(a) + '</small></label>';
          }).join('') + '</div></div>';
        }).join('') + '</div>';
    }
    function turAlanlari() {
      if (k.tur === 'metin') {
        return '<div class="ry-satir"><label>Başlık<input data-k="baslik" value="' + esc(k.baslik) + '" maxlength="90" placeholder="ör. Yeni dönem deneme setleri %20 indirimde"></label></div>' +
          '<label>Kısa açıklama<textarea data-k="metin" rows="2" maxlength="180" placeholder="Bir iki cümle">' + esc(k.metin) + '</textarea></label>' +
          '<label>Renk teması<select data-k="tema">' + [['zumrut', 'Zümrüt (beyaz yazı)'], ['acik', 'Açık'], ['altin', 'Altın'], ['gece', 'Gece mavisi']].map(function (o) { return '<option value="' + o[0] + '"' + (k.tema === o[0] ? ' selected' : '') + '>' + o[1] + '</option>'; }).join('') + '</select></label>' +
          yukleKutusu('logo', 'Logo (isteğe bağlı)', 'Kare, şeffaf zeminli PNG en iyisi');
      }
      if (k.tur === 'slider') {
        return '<div class="ry-slaytlar">' + k.slaytlar.map(function (s, i) {
          return '<div class="ry-yukle"><img src="' + esc(medyaUrl(s.gorsel)) + '" alt=""><div class="ry-yukle-bilgi"><b>Görsel ' + (i + 1) + '</b><input data-slayt-bag="' + i + '" placeholder="Bu görselin bağlantısı (boşsa ana bağlantı)" value="' + esc(s.baglanti || '') + '"><div class="row">' +
            '<button class="btn ghost" type="button" data-slayt-yukari="' + i + '"' + (i ? '' : ' disabled') + '>↑</button><button class="btn ghost" type="button" data-slayt-asagi="' + i + '"' + (i < k.slaytlar.length - 1 ? '' : ' disabled') + '>↓</button><button class="btn ghost" type="button" data-slayt-sil="' + i + '">Kaldır</button></div></div></div>';
        }).join('') + '<label class="btn ghost" style="display:inline-flex;justify-self:start">+ Görsel ekle (birden çok seçebilirsiniz)<input type="file" accept="image/*" multiple data-slayt-ekle hidden></label></div>' +
          '<div class="ry-satir"><label>Her görsel kaç saniye<input type="number" min="2" max="20" data-k="sure" value="' + esc(k.sure || 4) + '"></label><label>Geçiş<select data-k="gecis"><option value="kaydir"' + (k.gecis === 'kaydir' ? ' selected' : '') + '>Kaydır</option><option value="solma"' + (k.gecis === 'solma' ? ' selected' : '') + '>Solma (yumuşak geçiş)</option><option value="yakinlas"' + (k.gecis === 'yakinlas' ? ' selected' : '') + '>Yakınlaş</option></select></label></div>';
      }
      if (k.tur === 'video') {
        return yukleKutusu('video', 'Video (MP4, en çok 20 MB)', 'Sessiz ve döngüde oynar. 16:9, 10–20 sn önerilir.', 'video/mp4,video/webm') +
          yukleKutusu('poster', 'Kapak görseli', 'Video yüklenene kadar görünür');
      }
      return yukleKutusu('gorsel', 'Ana görsel', 'Önerilen: ' + olcuOnerisi()) +
        yukleKutusu('mobilGorsel', 'Telefon görseli (isteğe bağlı)', 'Telefonda bunun yerine gösterilir. 1280 × 720 önerilir.') +
        yukleKutusu('geceGorsel', 'Gece görseli (isteğe bağlı)', 'Koyu temalı cihazlarda gösterilir') +
        yukleKutusu('gorselB', 'A/B testi ikinci görsel (isteğe bağlı)', 'Ziyaretçilerin yarısı bunu görür; hangisinin daha çok tıklandığı İstatistik\'te çıkar.');
    }
    function olcuOnerisi() {
      var b = {};
      (k.alanlar || []).forEach(function (id) { var a = alanBul(id); if (a) b[a.bicim] = NR.BICIMLER[a.bicim].olcu; });
      var l = Object.keys(b).map(function (x) { return b[x]; });
      return l.length ? l.join(' · ') : '1200 × 300 (4:1)';
    }
    function kontrol() {
      var u = [];
      if (!k.ad) u.push('Kampanya adı yazın.');
      if (!(k.alanlar || []).length) u.push('En az bir reklam alanı seçin.');
      if (k.tur === 'gorsel' && !k.gorsel) u.push('Ana görsel yükleyin.');
      if (k.tur === 'slider' && k.slaytlar.length < 2) u.push('Slider için en az 2 görsel ekleyin.');
      if (k.tur === 'video' && !k.video) u.push('Video yükleyin.');
      if (k.tur === 'metin' && !k.baslik) u.push('Başlık yazın.');
      if (k.baglanti && !/^(https?:\/\/[^\s.]+\.[^\s]+|\/[^\s]*)$/.test(k.baglanti)) u.push('Bağlantı https:// ile başlamalı.');
      if (!k.baglanti) u.push('Bilgi: bağlantı yok, reklam tıklanınca bir yer açmaz.');
      if (k.bitis && k.baslangic && k.bitis < k.baslangic) u.push('Bitiş tarihi başlangıçtan önce olamaz.');
      return u;
    }
    function govde() {
      var gunler = k.gunler || [];
      var saat = k.saat || [0, 24];
      return '<div class="ry-cekmece"><div class="ry-cekmece-bas"><div><h2>' + (asil ? 'Kampanyayı düzenle' : 'Yeni kampanya') + '</h2><span class="ry-ipucu">Kaydettikten sonra üstteki Yayınla ile siteye gönderin.</span></div><button class="ry-ikon" type="button" data-kapat title="Kapat">✕</button></div>' +
        '<div class="ry-cekmece-govde"><div class="ry-form">' +
        '<section class="ry-bolum"><h3><i>1</i>Temel bilgiler</h3><div class="ry-satir"><label>Kampanya adı *<input data-k="ad" value="' + esc(k.ad) + '" maxlength="80" placeholder="ör. Kırtasiye Aralık kampanyası"></label><label>Reklamveren<input data-k="reklamveren" value="' + esc(k.reklamveren) + '" maxlength="80" placeholder="Firma adı"></label></div>' +
        '<div class="ry-satir"><label>Durum<select data-k="durum"><option value="aktif"' + (k.durum === 'aktif' ? ' selected' : '') + '>Yayında (tarihler içinde)</option><option value="durduruldu"' + (k.durum === 'durduruldu' ? ' selected' : '') + '>Durduruldu</option><option value="taslak"' + (k.durum === 'taslak' ? ' selected' : '') + '>Taslak (sitede görünmez)</option></select></label>' +
        '<label>Anlaşma ücreti (₺) <span class="ry-ipucu">yalnız bu bilgisayarda</span><input type="number" min="0" data-ic="ucret" value="' + esc(ic.ucret || '') + '"></label></div>' +
        '<label>İç not <span class="ry-ipucu">yalnız bu bilgisayarda, sitede görünmez</span><textarea data-ic="not" rows="2">' + esc(ic.not || '') + '</textarea></label></section>' +

        '<section class="ry-bolum"><h3><i>2</i>Reklam türü ve görsel</h3><div class="ry-tur">' +
        [['gorsel', 'Görsel'], ['slider', 'Kayan görseller'], ['video', 'Video'], ['metin', 'Metin reklamı']].map(function (t) {
          return '<label>' + IKON[t[0]] + '<input type="radio" name="tur" value="' + t[0] + '"' + (k.tur === t[0] ? ' checked' : '') + '>' + t[1] + '</label>';
        }).join('') + '</div><div id="tur-alanlari" style="display:grid;gap:12px">' + turAlanlari() + '</div>' +
        '<div class="ry-satir"><label>Düğme yazısı (isteğe bağlı)<input data-k="dugme" value="' + esc(k.dugme) + '" maxlength="24" placeholder="ör. Hemen incele"></label><label>İndirim kodu (isteğe bağlı)<input data-k="kod" value="' + esc(k.kod) + '" maxlength="24" placeholder="ör. NETICE20"></label></div>' +
        '<label>Görsel açıklaması (erişilebilirlik)<input data-k="alt" value="' + esc(k.alt) + '" maxlength="140"></label></section>' +

        '<section class="ry-bolum"><h3><i>3</i>Bağlantı</h3><label>Tıklayınca açılacak adres<input data-k="baglanti" value="' + esc(k.baglanti) + '" placeholder="https://"></label>' +
        '<label class="ry-onay"><input type="checkbox" data-k="utm"' + (k.utm !== false ? ' checked' : '') + '> Adrese UTM etiketi ekle (reklamveren Google Analytics\'te "neticeoptik.com" kaynağını görür)</label></section>' +

        '<section class="ry-bolum"><h3><i>4</i>Reklam alanları *</h3>' + alanSecici() + '</section>' +

        '<section class="ry-bolum"><h3><i>5</i>Plan</h3><div class="ry-satir"><label>Başlangıç<input type="date" data-k="baslangic" value="' + esc(k.baslangic) + '"></label><label>Bitiş (boş = süresiz)<input type="date" data-k="bitis" value="' + esc(k.bitis) + '"></label></div>' +
        '<div><span class="ry-ipucu">Haftanın günleri (hiçbiri seçili değilse her gün)</span><div class="ry-secim">' + GUN_ADLARI.map(function (g, i) { return '<label><input type="checkbox" name="gun" value="' + (i + 1) + '"' + (gunler.indexOf(i + 1) >= 0 ? ' checked' : '') + '>' + g + '</label>'; }).join('') + '</div></div>' +
        '<div class="ry-satir"><label>Saat başlangıcı<select data-saat="0">' + saatSecenek(saat[0], 0, 23) + '</select></label><label>Saat bitişi<select data-saat="1">' + saatSecenek(saat[1], 1, 24) + '</select></label></div></section>' +

        '<section class="ry-bolum"><h3><i>6</i>Hedefleme</h3><div><span class="ry-ipucu">Sitenin dilleri (hiçbiri seçili değilse tüm diller)</span><div class="ry-secim">' + NR.DILLER.map(function (d) { return '<label><input type="checkbox" name="dil" value="' + d + '"' + ((k.diller || []).indexOf(d) >= 0 ? ' checked' : '') + '>' + DIL_ADLARI[d] + '</label>'; }).join('') + '</div></div>' +
        '<label>Cihaz<select data-k="cihaz"><option value="hepsi"' + (k.cihaz === 'hepsi' ? ' selected' : '') + '>Telefon ve bilgisayar</option><option value="mobil"' + (k.cihaz === 'mobil' ? ' selected' : '') + '>Yalnız telefon</option><option value="masaustu"' + (k.cihaz === 'masaustu' ? ' selected' : '') + '>Yalnız bilgisayar</option></select></label></section>' +

        '<section class="ry-bolum"><h3><i>7</i>Gösterim kuralları</h3><div class="ry-satir">' +
        '<label>Öncelik<select data-k="oncelik">' + [1, 2, 3, 4, 5].map(function (n) { return '<option value="' + n + '"' + (Number(k.oncelik) === n ? ' selected' : '') + '>' + n + (n === 5 ? ' (en yüksek)' : n === 1 ? ' (en düşük)' : '') + '</option>'; }).join('') + '</select><span class="ry-ipucu">Aynı alanda yüksek öncelikli reklam önce gösterilir.</span></label>' +
        '<label>Ağırlık (1–10)<input type="number" min="1" max="10" data-k="agirlik" value="' + esc(k.agirlik || 5) + '"><span class="ry-ipucu">Aynı öncelikte reklamlar bu oranda dönüşümlü çıkar.</span></label>' +
        '<label>Ziyaret başına en çok<input type="number" min="0" max="100" data-k="siklik" value="' + esc(k.siklik || 0) + '"><span class="ry-ipucu">Bir ziyarette kaç kez görünsün (0 = sınırsız).</span></label></div></section>' +
        '</div>' +

        '<aside class="ry-onizleme"><h3>Canlı önizleme</h3><div class="ry-suzgec"><button class="ry-cip" type="button" data-cihaz="masaustu" aria-pressed="' + (cihazOn === 'masaustu') + '">Bilgisayar</button><button class="ry-cip" type="button" data-cihaz="mobil" aria-pressed="' + (cihazOn === 'mobil') + '">Telefon</button></div>' +
        '<label>Alan<select id="on-alan">' + NR.ALANLAR.map(function (a) { return '<option value="' + a.id + '"' + (a.id === alanOn ? ' selected' : '') + '>' + esc(a.sayfaAd + ' · ' + a.konumAd) + '</option>'; }).join('') + '</select></label>' +
        '<div class="ry-cihaz ' + cihazOn + '"><div class="ry-cihaz-ic" id="on-kutu"></div></div>' +
        '<div id="on-uyari"></div>' +
        '<button class="btn ghost" type="button" id="on-site">Gerçek sayfada önizle</button></aside></div>' +
        '<div class="ry-cekmece-alt"><button class="btn ghost" type="button" data-kapat>Vazgeç</button><button class="btn primary" type="button" id="kaydet">Kaydet</button></div></div>';
    }
    function saatSecenek(sec, a, b) { var s = ''; for (var i = a; i <= b; i++) s += '<option value="' + i + '"' + (i === sec ? ' selected' : '') + '>' + (i < 10 ? '0' : '') + i + ':00</option>'; return s; }
    function onizlemeCiz() {
      var kutu = $('#on-kutu', m);
      if (!kutu) return;
      var alan = alanBul(alanOn) || NR.ALANLAR[0];
      kutu.innerHTML = '<div class="sahte"></div><div class="sahte k"></div>';
      var ayar = S.veri.ayarlar || {};
      // Telefon önizlemesinde telefon görseli kullanılır (sayfa genişliğinden bağımsız).
      var kk0 = JSON.parse(JSON.stringify(k));
      if (cihazOn === 'mobil' && kk0.mobilGorsel) kk0.gorsel = kk0.mobilGorsel;
      kk0.mobilGorsel = '';
      var r = NR.ciz(kk0, alan.id, ayar);
      r.addEventListener('click', function (e) { if (!e.target.closest('.nr-kod')) e.preventDefault(); }, true);
      if (alan.konum === 'yapiskan') { var y = document.createElement('div'); y.className = 'nr-yapiskan nr-acik'; y.appendChild(r); kutu.appendChild(document.createElement('div')).className = 'sahte'; kutu.appendChild(y); }
      else if (alan.konum === 'kose') { var kk = document.createElement('div'); kk.className = 'nr-kose nr-acik'; kk.style.maxWidth = '70%'; kk.style.justifySelf = 'end'; kk.appendChild(r); kutu.appendChild(kk); }
      else { kutu.appendChild(r); var s2 = document.createElement('div'); s2.className = 'sahte'; kutu.appendChild(s2); }
      var u = kontrol();
      $('#on-uyari', m).innerHTML = u.length ? '<div class="ry-uyari">' + u.map(esc).join('<br>') + '</div>' : '<div class="ry-uyari iyi">Hazır. Kaydedip Yayınla\'ya basabilirsiniz.</div>';
    }
    function tazele(tumu) {
      if (tumu) { m.innerHTML = govde(); bagla(); }
      else { $('#tur-alanlari', m).innerHTML = turAlanlari(); bagla(true); }
      onizlemeCiz();
    }
    function bagla(yalnizTur) {
      var oku = function (e) {
        var el = e.target, a = el.dataset.k;
        if (!a) return;
        if (el.type === 'checkbox') k[a] = el.checked;
        else if (el.type === 'number' || a === 'oncelik') k[a] = el.value === '' ? 0 : Number(el.value);
        else k[a] = el.value.trim();
        onizlemeCiz();
      };
      $$('[data-k]', m).forEach(function (el) { el.oninput = oku; el.onchange = oku; });
      $$('[data-ic]', m).forEach(function (el) { el.oninput = function () { ic[el.dataset.ic] = el.value; }; });
      $$('[data-yukle]', m).forEach(function (inp) {
        inp.onchange = function () {
          var f = inp.files[0]; if (!f) return;
          var lb = inp.closest('label'); lb.firstChild.textContent = 'Yükleniyor…';
          medyaYukle(f).then(function (r) {
            k[inp.dataset.yukle] = r.yol;
            if (inp.dataset.yukle === 'gorsel' && r.en && r.boy) {
              var o = r.en / r.boy, istenen = (k.alanlar || []).map(function (id) { var a = alanBul(id); return a && NR.BICIMLER[a.bicim].oran; }).filter(Boolean)[0] || 4;
              if (Math.abs(o - istenen) / istenen > 0.25) bildir('Bilgi: görselin oranı ' + o.toFixed(2) + ':1, seçilen alan için önerilen ' + istenen.toFixed(2) + ':1. Görsel kesilmez, boş kalan kenarlar görselin bulanık hâliyle dolar. Telefonda ayrıca 16:9 görsel ekleyebilirsiniz.');
            }
            tazele(false);
          }).catch(function (e) { bildir(e.message, true); tazele(false); });
        };
      });
      $$('[data-kaldir]', m).forEach(function (b) { b.onclick = function () { k[b.dataset.kaldir] = ''; tazele(false); }; });
      var ekle = $('[data-slayt-ekle]', m);
      if (ekle) ekle.onchange = function () {
        var dosyalar = Array.prototype.slice.call(ekle.files, 0, 20 - k.slaytlar.length);
        ekle.closest('label').firstChild.textContent = 'Yükleniyor… (' + dosyalar.length + ')';
        dosyalar.reduce(function (p, f) { return p.then(function () { return medyaYukle(f).then(function (r) { k.slaytlar.push({ gorsel: r.yol }); }); }); }, Promise.resolve())
          .catch(function (e) { bildir(e.message, true); }).then(function () { tazele(false); });
      };
      $$('[data-slayt-sil]', m).forEach(function (b) { b.onclick = function () { k.slaytlar.splice(+b.dataset.slaytSil, 1); tazele(false); }; });
      $$('[data-slayt-yukari]', m).forEach(function (b) { b.onclick = function () { var i = +b.dataset.slaytYukari; k.slaytlar.splice(i - 1, 0, k.slaytlar.splice(i, 1)[0]); tazele(false); }; });
      $$('[data-slayt-asagi]', m).forEach(function (b) { b.onclick = function () { var i = +b.dataset.slaytAsagi; k.slaytlar.splice(i + 1, 0, k.slaytlar.splice(i, 1)[0]); tazele(false); }; });
      $$('[data-slayt-bag]', m).forEach(function (el) { el.oninput = function () { k.slaytlar[+el.dataset.slaytBag].baglanti = el.value.trim(); }; });
      if (yalnizTur) return;
      $$('[name=tur]', m).forEach(function (r) { r.onchange = function () { k.tur = r.value; tazele(false); }; });
      var alanOku = function () { k.alanlar = $$('[name=alan]:checked', m).map(function (x) { return x.value; }); onizlemeCiz(); };
      $$('[name=alan]', m).forEach(function (c) { c.onchange = alanOku; });
      $$('[data-hizli]', m).forEach(function (b) {
        b.onclick = function () {
          var h = b.dataset.hizli;
          $$('[name=alan]', m).forEach(function (c) {
            var a = alanBul(c.value);
            c.checked = h === 'temizle' ? false : h === 'ust' ? a.konum === 'ust' : h === 'ana' ? a.sayfa === 'index' : a.bicim === 'bant';
          });
          alanOku();
        };
      });
      $$('[name=gun]', m).forEach(function (c) { c.onchange = function () { k.gunler = $$('[name=gun]:checked', m).map(function (x) { return +x.value; }); }; });
      $$('[name=dil]', m).forEach(function (c) { c.onchange = function () { k.diller = $$('[name=dil]:checked', m).map(function (x) { return x.value; }); }; });
      $$('[data-saat]', m).forEach(function (s) { s.onchange = function () { var a = +$('[data-saat="0"]', m).value, b = +$('[data-saat="1"]', m).value; k.saat = a === 0 && b === 24 ? null : [a, b]; }; });
      $$('[data-cihaz]', m).forEach(function (b) { b.onclick = function () { cihazOn = b.dataset.cihaz; $$('[data-cihaz]', m).forEach(function (x) { x.setAttribute('aria-pressed', x === b); }); $('.ry-cihaz', m).className = 'ry-cihaz ' + cihazOn; onizlemeCiz(); }; });
      $('#on-alan', m).onchange = function (e) { alanOn = e.target.value; onizlemeCiz(); };
      $('#on-site', m).onclick = function () { siteOnizle(k); };
      $$('[data-kapat]', m).forEach(function (b) { b.onclick = function () { if (JSON.stringify(k) !== JSON.stringify(asil || {}) && asil && !confirm('Kaydedilmemiş değişiklikler kaybolsun mu?')) return; kapat(); }; });
      $('#kaydet', m).onclick = function () {
        var u = kontrol().filter(function (x) { return x.indexOf('Bilgi:') !== 0; });
        if (u.length && k.durum !== 'taslak') { bildir(u[0], true); return; }
        if (asil) { var i = S.veri.kampanyalar.indexOf(asil); S.veri.kampanyalar[i] = k; } else S.veri.kampanyalar.unshift(k);
        if (ic.ucret || ic.not) S.ic.k[k.id] = ic; else delete S.ic.k[k.id];
        icKaydet();
        degisiklik();
        kapat();
        ciz();
        bildir('Kaydedildi. Siteye göndermek için Yayınla\'ya basın.');
      };
    }
    tazele(true);
  }

  // ---------- Alanlar ----------
  function a_oran(a) { return /\((.+)\)/.exec(NR.BICIMLER[a.bicim].olcu)[1]; }
  function olculer(a) {
    var b = NR.BICIMLER[a.bicim], r = function (ad, m) { var x = /(\d+) × (\d+) \((.+)\)/.exec(m); return window.YerResim.olcu(ad, x[3], x[1], x[2]); };
    return '<div class="yr-olculer">' + (b.mobil === b.olcu ? r('', b.olcu) : r('Bilgisayar', b.olcu) + r('Telefon', b.mobil)) + '</div>';
  }
  function alanlarCiz(kap) {
    if (!S.veri.alanlar) S.veri.alanlar = null;
    var aa = S.veri.alanlar || {};
    var gruplar = [];
    NR.ALANLAR.filter(function (a) { return !a.yok; }).forEach(function (a) { var g = gruplar.filter(function (x) { return x.ad === a.sayfaAd; })[0]; if (!g) gruplar.push(g = { ad: a.sayfaAd, sayfa: a.sayfa, l: [] }); g.l.push(a); });
    var yayinda = S.veri.kampanyalar.filter(function (k) { return durum(k)[0] === 'yayinda'; });
    kap.innerHTML = '<div class="ry-kart"><div class="ry-kart-bas"><h2>Sitedeki reklam alanları</h2><div class="row"><a class="btn ghost" href="/?reklam-alanlari=1" target="_blank" rel="noopener">Sitede çerçeveyle göster</a></div></div>' +
      '<p class="ry-ipucu">Her sayfada üst, orta ve alt bant otomatik yerleşir (kısa sayfalarda orta bant çıkmaz). Yapışkan şerit ve köşe kutusu tüm sayfalarda geçerlidir. Bir alan boşken ne görüneceğini seçebilirsiniz: hiçbir şey, "Burada reklamınız olsun" daveti ya da Google AdSense reklamı (AdSense\'te oluşturduğunuz reklam biriminin numarasıyla).</p>' +
      gruplar.map(function (g) {
        return '<div class="ry-alan-grup"><h3>' + esc(g.ad) + (g.sayfa !== '*' ? ' <a href="/' + (g.sayfa === 'index' ? '' : g.sayfa + '.html') + '?reklam-alanlari=1" target="_blank" rel="noopener">sayfada gör ↗</a>' : '') + '</h3>' +
          g.l.map(function (a) {
            var x = aa[a.id] || {};
            var acik = x.acik !== false;
            var bos = x.bos || (!S.veri.alanlar && NR.VARSAYILAN_DAVET[a.id] ? 'davet' : '');
            var dolu = yayinda.filter(function (k) { return (k.alanlar || []).indexOf(a.id) >= 0; });
            var z = S.ozet && S.ozet['z_' + a.id];
            var zg = z ? z.a.g + z.b.g : 0, zt = z ? z.a.t + z.b.t : 0;
            return '<div class="ry-alan-satir' + (acik ? '' : ' kapali') + '" data-alan="' + a.id + '">' +
              '<label class="ry-anahtar" title="Alan açık/kapalı"><input type="checkbox" data-ac' + (acik ? ' checked' : '') + '><span></span></label>' +
              '<div class="ry-alan-ad"><b>' + esc(a.konumAd) + '</b><small>' + esc(a.aciklama) + '</small>' + olculer(a) + '<span class="yr-sahne">' + window.YerResim.ekranlar('site', a.id) + '</span></div>' +
              '<div class="ry-doluluk"><span>' + (dolu.length ? dolu.length + ' kampanya yayında' : 'Boş') + '</span><div class="ry-doluluk-cubuk"><i style="width:' + Math.min(100, dolu.length * 34) + '%"></i></div><span>' + sayi(zg) + ' görülme · ' + sayi(zt) + ' tıklama</span></div>' +
              '<label>Boşken<select data-bos' + (a.sayfa === '*' ? ' disabled' : '') + '><option value="gizle"' + (bos === 'gizle' || !bos ? ' selected' : '') + '>Gizle</option><option value="davet"' + (bos === 'davet' ? ' selected' : '') + '>"Burada reklamınız olsun"</option><option value="google"' + (bos === 'google' ? ' selected' : '') + '>Google AdSense</option></select></label>' +
              '<label>AdSense birim no<input data-google inputmode="numeric" placeholder="1234567890" value="' + esc(x.google || '') + '"' + (bos === 'google' ? '' : ' disabled') + '></label>' +
              '</div>';
          }).join('') + '</div>';
      }).join('') + '</div>';
    var yaz = function (satir, f) {
      if (!S.veri.alanlar) {
        // İlk düzenlemede varsayılan davet alanları korunur.
        S.veri.alanlar = {};
        Object.keys(NR.VARSAYILAN_DAVET).forEach(function (id) { S.veri.alanlar[id] = { bos: 'davet' }; });
      }
      var id = satir.dataset.alan;
      var x = S.veri.alanlar[id] = S.veri.alanlar[id] || {};
      f(x);
      if (x.acik !== false) delete x.acik;
      if (!x.bos || x.bos === 'gizle') delete x.bos;
      if (!x.google) delete x.google;
      if (!Object.keys(x).length) delete S.veri.alanlar[id];
      degisiklik();
    };
    $$('.ry-alan-satir', kap).forEach(function (s) {
      $('[data-ac]', s).onchange = function (e) { yaz(s, function (x) { x.acik = e.target.checked; }); s.classList.toggle('kapali', !e.target.checked); };
      $('[data-bos]', s).onchange = function (e) { yaz(s, function (x) { x.bos = e.target.value; }); $('[data-google]', s).disabled = e.target.value !== 'google'; };
      $('[data-google]', s).oninput = function (e) { var v = e.target.value.replace(/\D/g, ''); yaz(s, function (x) { x.google = v; }); };
    });
  }

  // ---------- Takvim ----------
  function takvimCiz(kap) {
    var GUN = 42;
    var bas = gunEkle(new Date(), -7);
    bas.setHours(0, 0, 0, 0);
    var gunler = [];
    for (var i = 0; i < GUN; i++) gunler.push(gunEkle(bas, i));
    var ilk = gunStr(gunler[0]), son = gunStr(gunler[GUN - 1]);
    var ks = S.veri.kampanyalar.filter(function (k) { return k.durum !== 'taslak' && (!k.bitis || k.bitis >= ilk) && (!k.baslangic || k.baslangic <= son); });
    var konum = function (s, uc) {
      if (!s) return uc ? GUN : 0;
      var d = new Date(s + 'T00:00:00');
      var n = Math.round((d - bas) / 86400000);
      return Math.max(0, Math.min(GUN, uc ? n + 1 : n));
    };
    var ust = '<div class="ry-tk-gunler" style="grid-template-columns:repeat(' + GUN + ',1fr)">' + gunler.map(function (d) {
      var hs = d.getDay() === 0 || d.getDay() === 6;
      return '<span class="' + (hs ? 'hs ' : '') + (d.getDate() === 1 ? 'ay' : '') + '">' + d.getDate() + (d.getDate() === 1 ? '.' + (d.getMonth() + 1) : '') + '</span>';
    }).join('') + '</div>';
    var bugunX = (konum(gunStr(new Date())) + 0.5) / GUN * 100;
    kap.innerHTML = '<div class="ry-kart"><div class="ry-kart-bas"><h2>6 haftalık takvim</h2><span class="ry-ipucu">Pembe çizgi bugündür. Çubuğa tıklayınca kampanya açılır.</span></div><div class="ry-takvim"><div class="ry-takvim-ic">' +
      '<div class="ry-tk-satir"><div class="ry-tk-ad"></div><div class="ry-tk-serit">' + ust + '</div></div>' +
      (ks.length ? ks.map(function (k, i) {
        var a = konum(k.baslangic), b = konum(k.bitis, true);
        var renk = k.durum === 'durduruldu' ? '#9CA3AF' : RENKLER[i % RENKLER.length];
        return '<div class="ry-tk-satir"><div class="ry-tk-ad">' + esc(k.ad) + '<small>' + esc((k.reklamveren || '') + ' · ' + (k.alanlar || []).length + ' alan') + '</small></div><div class="ry-tk-serit">' +
          '<div class="ry-tk-gunler" style="grid-template-columns:repeat(' + GUN + ',1fr)">' + gunler.map(function (d) { return '<span class="' + (d.getDay() === 0 || d.getDay() === 6 ? 'hs' : '') + '"></span>'; }).join('') + '</div>' +
          (b > a ? '<div class="ry-tk-cubuk" data-id="' + esc(k.id) + '" style="left:' + (a / GUN * 100) + '%;width:' + ((b - a) / GUN * 100) + '%;background:' + renk + '">' + esc(k.ad) + (k.bitis ? '' : ' →') + '</div>' : '') +
          '<div class="ry-tk-bugun" style="left:' + bugunX + '%"></div></div></div>';
      }).join('') : '<div class="ry-bos" style="margin-top:12px">Bu aralıkta kampanya yok.</div>') +
      '</div></div></div>' + dolulukTablosu();
    $$('.ry-tk-cubuk', kap).forEach(function (c) { c.onclick = function () { var k = kampanyaBul(c.dataset.id); if (k) duzenleyici(k); }; });
  }
  function dolulukTablosu() {
    var haftalar = [];
    var b = new Date(); b.setHours(0, 0, 0, 0); b = gunEkle(b, -((b.getDay() + 6) % 7));
    for (var i = 0; i < 6; i++) haftalar.push(gunEkle(b, i * 7));
    var ozel = NR.ALANLAR.filter(function (a) { return a.konum === 'ust' || a.sayfa === '*'; });
    return '<div class="ry-kart"><div class="ry-kart-bas"><h2>Haftalık doluluk</h2><span class="ry-ipucu">Her hücre o hafta o alanda yayında olacak kampanya sayısı. Satış yaparken boş haftaları görmek için.</span></div><div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th>Alan</th>' +
      haftalar.map(function (h) { return '<th class="sayi">' + h.getDate() + '.' + (h.getMonth() + 1) + '</th>'; }).join('') + '</tr></thead><tbody>' +
      ozel.map(function (a) {
        return '<tr><td>' + esc(a.sayfaAd + ' · ' + a.konumAd) + '</td>' + haftalar.map(function (h) {
          var hs = gunStr(h), he = gunStr(gunEkle(h, 6));
          var n = S.veri.kampanyalar.filter(function (k) { return k.durum === 'aktif' && (k.alanlar || []).indexOf(a.id) >= 0 && (!k.baslangic || k.baslangic <= he) && (!k.bitis || k.bitis >= hs); }).length;
          return '<td class="sayi"><span class="ry-rozet-durum ' + (n ? 'd-yayinda' : 'd-bitti') + '">' + (n || 'boş') + '</span></td>';
        }).join('') + '</tr>';
      }).join('') + '</tbody></table></div></div>';
  }

  // ---------- İstatistik ----------
  function abSonuc(st) {
    var n1 = st.a.g, n2 = st.b.g;
    if (n2 < 1) return '';
    if (n1 < 100 || n2 < 100) return 'A/B: veri az (her görsel en az 100 görülme)';
    var p1 = st.a.t / n1, p2 = st.b.t / n2, p = (st.a.t + st.b.t) / (n1 + n2);
    var se = Math.sqrt(p * (1 - p) * (1 / n1 + 1 / n2));
    if (!se) return 'A/B: fark yok';
    var z = (p2 - p1) / se;
    if (Math.abs(z) < 1.96) return 'A/B: henüz belirgin fark yok (A ' + oran(st.a.t, n1) + ' · B ' + oran(st.b.t, n2) + ')';
    return 'A/B kazanan: ' + (z > 0 ? 'B' : 'A') + ' görseli (A ' + oran(st.a.t, n1) + ' · B ' + oran(st.b.t, n2) + ', %95 güven)';
  }
  function istatistikCiz(kap) {
    var ks = S.veri.kampanyalar;
    var tg = 0, tt = 0;
    var satirlar = ks.map(function (k) { var st = istat(k.id); tg += st.g; tt += st.t; return { k: k, st: st }; }).sort(function (a, b) { return b.st.g - a.st.g; });
    var alanSatir = NR.ALANLAR.map(function (a) { var z = S.ozet && S.ozet['z_' + a.id]; return { a: a, g: z ? z.a.g + z.b.g : 0, t: z ? z.a.t + z.b.t : 0 }; }).filter(function (x) { return x.g || x.t; }).sort(function (a, b) { return b.g - a.g; });
    kap.innerHTML = '<div class="ry-kart-bas"><div class="ry-suzgec">' + [7, 30, 90, 365].map(function (g) { return '<button class="ry-cip" type="button" data-gun="' + g + '" aria-pressed="' + (S.ozetGun === g) + '">Son ' + g + ' gün</button>'; }).join('') +
      '</div><div class="row"><button class="btn ghost" type="button" id="i-yenile">Yenile</button><button class="btn ghost" type="button" id="i-csv">Excel (CSV) indir</button></div></div>' +
      (S.ozetHata ? '<div class="ry-uyari">İstatistik sunucusuna ulaşılamadı. Biraz sonra Yenile\'ye basın.</div>' : '') +
      '<div class="ry-kpiler">' + kpi('Görülme', sayi(tg), 'reklamın yarısı 1 sn ekranda kaldığında', true) + kpi('Tıklama', sayi(tt), '') + kpi('Tıklama oranı', oran(tt, tg), 'sektör ortalaması ~%0,5–1') + kpi('Kampanya', ks.length, '') + '</div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Günlük</h2><div class="ry-lejant"><span><i style="background:var(--mint)"></i>Görülme</span><span><i style="background:var(--gold)"></i>Tıklama</span></div></div><div class="ry-grafik" id="i-grafik"></div></div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Kampanyalar</h2></div>' + (satirlar.length ? '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th>Kampanya</th><th>Durum</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th><th>A/B</th></tr></thead><tbody>' +
        satirlar.map(function (s) { return '<tr><td><div class="ry-ad">' + esc(s.k.ad) + '<small>' + esc(s.k.reklamveren || '') + '</small></div></td><td>' + rozet(s.k) + '</td><td class="sayi">' + sayi(s.st.g) + '</td><td class="sayi">' + sayi(s.st.t) + '</td><td class="sayi">' + oran(s.st.t, s.st.g) + '</td><td class="ry-ipucu">' + esc(abSonuc(s.st)) + '</td></tr>'; }).join('') +
        '</tbody></table></div>' : '<div class="ry-bos">Henüz kampanya yok.</div>') + '</div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Alanlara göre</h2></div>' + (alanSatir.length ? '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th>Alan</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th></tr></thead><tbody>' +
        alanSatir.map(function (x) { return '<tr><td>' + esc(x.a.sayfaAd + ' · ' + x.a.konumAd) + '</td><td class="sayi">' + sayi(x.g) + '</td><td class="sayi">' + sayi(x.t) + '</td><td class="sayi">' + oran(x.t, x.g) + '</td></tr>'; }).join('') +
        '</tbody></table></div>' : '<div class="ry-bos">Bu dönemde sayım yok.</div>') + '</div>' +
      '<p class="ry-ipucu">Sayım kimliksizdir: ziyaretçi, IP adresi ya da çerez tutulmaz; yalnız günlük toplamlar. Önizleme adresleri (?reklam-taslak, ?reklam-demo, ?reklam-alanlari) sayılmaz.</p>';
    grafik($('#i-grafik'), gunlukToplam(function (id) { return id.indexOf('w_') === 0; }));
    $$('[data-gun]', kap).forEach(function (b) { b.onclick = function () { S.ozetGun = +b.dataset.gun; S.ozetHata = false; ozetAl(true).then(ciz); }; });
    $('#i-yenile').onclick = function () { S.ozetHata = false; ozetAl(true).then(ciz); };
    $('#i-csv').onclick = function () {
      var satir = [['Kampanya', 'Reklamveren', 'Gün', 'Görülme', 'Tıklama']];
      ks.forEach(function (k) { var gl = (istat(k.id).gunluk) || {}; Object.keys(gl).sort().forEach(function (d) { satir.push([k.ad, k.reklamveren || '', d, gl[d].g, gl[d].t]); }); });
      var csv = '﻿' + satir.map(function (r) { return r.map(function (c) { return '"' + String(c).replace(/"/g, '""') + '"'; }).join(';'); }).join('\r\n');
      var a = document.createElement('a'); a.href = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' })); a.download = 'netice-site-reklam-istatistik.csv'; a.click();
    };
  }

  // ---------- Başvurular ----------
  var BASVURU_DURUM = [['', 'Yeni'], ['gorusuluyor', 'Görüşülüyor'], ['anlasildi', 'Anlaşıldı'], ['olumsuz', 'Olumsuz']];
  function basvurularCiz(kap) {
    if (!S.basvurular) { kap.innerHTML = '<div class="ry-bos">Yükleniyor…</div>'; basvuruAl().then(ciz); return; }
    S.bSuz = S.bSuz || 'site';
    var l = S.basvurular.filter(function (b) { return S.bSuz === 'hepsi' || (S.bSuz === 'site' ? /\/site$/.test(b.alan || '') : !/\/site$/.test(b.alan || '')); });
    kap.innerHTML = '<div class="ry-kart-bas"><div class="ry-suzgec">' + [['site', 'Web sitesinden'], ['uygulama', 'Uygulamadan'], ['hepsi', 'Tümü']].map(function (s) { return '<button class="ry-cip" type="button" data-bs="' + s[0] + '" aria-pressed="' + (S.bSuz === s[0]) + '">' + s[1] + '</button>'; }).join('') + '</div><button class="btn ghost" type="button" id="b-yenile">Yenile</button></div>' +
      (S.basvuruHata ? '<div class="ry-uyari">Başvurular okunamadı. Biraz sonra Yenile\'ye basın.</div>' : '') +
      (l.length ? '<div class="ry-basvurular">' + l.map(function (b) {
        var alan = (b.alan || '').replace(/\/(site|card|banner)$/, '');
        var a = alanBul(alan);
        var tel = (b.telefon || '').replace(/[^\d+]/g, '');
        var wa = tel.replace(/^\+/, '').replace(/^0/, '90');
        return '<article class="ry-basvuru" data-id="' + esc(b.id) + '"><div class="ry-basvuru-bas"><div><b>' + esc(b.ad) + '</b><small>' + esc(b.firma || '') + '</small></div><small>' + new Date(b.zaman).toLocaleString('tr-TR', { dateStyle: 'medium', timeStyle: 'short' }) + '</small></div>' +
          '<div class="ry-ipucu">' + (a ? esc(a.sayfaAd + ' · ' + a.konumAd) : esc(alan || 'Alan belirtilmedi')) + (b.dil ? ' · ' + esc(DIL_ADLARI[b.dil] || b.dil) : '') + '</div>' +
          '<p>' + esc(b.mesaj) + '</p><div class="row">' +
          (b.eposta ? '<a class="btn ghost" href="mailto:' + esc(b.eposta) + '?subject=' + encodeURIComponent('Netice reklam başvurunuz') + '">E-posta</a>' : '') +
          (tel ? '<a class="btn ghost" href="tel:' + esc(tel) + '">Ara</a><a class="btn ghost" href="https://wa.me/' + esc(wa) + '" target="_blank" rel="noopener">WhatsApp</a>' : '') +
          '<select data-bd>' + BASVURU_DURUM.map(function (d) { return '<option value="' + d[0] + '"' + ((S.ic.b[b.id] || '') === d[0] ? ' selected' : '') + '>' + d[1] + '</option>'; }).join('') + '</select>' +
          '<button class="btn primary" type="button" data-bk>Kampanya oluştur</button><button class="ry-ikon tehlike" type="button" data-bsil title="Sil">' + IKON.sil + '</button></div></article>';
      }).join('') + '</div>' : '<div class="ry-bos">Başvuru yok. Ziyaretçiler "Reklam verin" sayfasındaki formu doldurunca burada görünür.</div>') +
      '<p class="ry-ipucu">Başvurular reklam sayacı sunucusunda saklanır, 365 gün sonra kendiliğinden silinir. Durum seçimi yalnız bu bilgisayarda tutulur.</p>';
    $$('[data-bs]', kap).forEach(function (b) { b.onclick = function () { S.bSuz = b.dataset.bs; ciz(); }; });
    $('#b-yenile').onclick = function () { S.basvuruHata = false; basvuruAl(true).then(function () { menuCiz(); ciz(); }); };
    $$('.ry-basvuru', kap).forEach(function (el) {
      var id = el.dataset.id, b = S.basvurular.filter(function (x) { return x.id === id; })[0];
      $('[data-bd]', el).onchange = function (e) { if (e.target.value) S.ic.b[id] = e.target.value; else delete S.ic.b[id]; icKaydet(); menuCiz(); };
      $('[data-bk]', el).onclick = function () {
        var k = yeniKampanya();
        k.ad = (b.firma || b.ad) + ' kampanyası'; k.reklamveren = b.firma || b.ad; k.durum = 'taslak';
        var alan = (b.alan || '').replace(/\/(site|card|banner)$/, '');
        if (alanBul(alan)) k.alanlar = [alan];
        S.ic.k[k.id] = { not: 'Başvuru: ' + b.ad + (b.telefon ? ' · ' + b.telefon : '') + (b.eposta ? ' · ' + b.eposta : '') };
        S.ic.b[id] = S.ic.b[id] || 'gorusuluyor'; icKaydet();
        S.veri.kampanyalar.unshift(k); degisiklik();
        duzenleyici(k);
      };
      $('[data-bsil]', el).onclick = function () {
        if (!confirm(b.ad + ' başvurusu kalıcı olarak silinsin mi?')) return;
        fetch(SAYAC + '/basvuru/' + id, { method: 'DELETE', headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) {
          if (!r.ok) throw new Error('Silinemedi (' + r.status + ')');
          S.basvurular = S.basvurular.filter(function (x) { return x.id !== id; }); delete S.ic.b[id]; icKaydet(); menuCiz(); ciz();
        }).catch(function (e) { bildir(e.message, true); });
      };
    });
  }

  // ---------- Öneri ve sorunlar (/oneri formu) ----------
  var ONERI_URUN = { netice: 'Netice', sinavuyg: 'Netice Sınav', kolluk: 'Netice Kolluk', kitabe: 'Netice Kitabe', kunye: 'Netice Künye', mihman: 'Netice Mihman', nizam: 'Netice Nizam', ekip: 'Netice Ekip', berrak: 'Netice Berrak' };
  var ONERI_DURUM = [['yeni', 'Yeni'], ['bakiliyor', 'Bakılıyor'], ['eklendi', 'Eklendi'], ['olmaz', 'Eklenmeyecek']];
  function oneriYeni() { return (S.oneriler || []).filter(function (o) { return o.durum === 'yeni'; }).length; }
  function oneriIste(yol, secenek) {
    return fetch(SAYAC + yol, Object.assign({ headers: { Authorization: 'Bearer ' + S.anahtar, 'content-type': 'application/json' } }, secenek))
      .then(function (r) { if (!r.ok) throw new Error('İşlem yapılamadı (' + r.status + ')'); return r.json(); });
  }
  function oneriAl(zorla) {
    if (S.oneriler && !zorla) return Promise.resolve();
    return oneriIste('/oneriler').then(function (j) { S.oneriler = j.oneriler || []; S.oneriHata = false; })
      .catch(function () { S.oneriler = S.oneriler || []; S.oneriHata = true; });
  }
  function onerilerCiz(kap) {
    if (!S.oneriler) { kap.innerHTML = '<div class="ry-bos">Yükleniyor…</div>'; oneriAl().then(function () { menuCiz(); ciz(); }); return; }
    S.oSuz = S.oSuz || 'hepsi'; S.oUrun = S.oUrun || 'hepsi';
    var l = S.oneriler.filter(function (o) { return (S.oSuz === 'hepsi' || o.durum === S.oSuz) && (S.oUrun === 'hepsi' || o.urun === S.oUrun); });
    kap.innerHTML = '<div class="ry-kart-bas"><div class="ry-suzgec">' + [['hepsi', 'Tümü']].concat(ONERI_DURUM).map(function (d) {
        return '<button class="ry-cip" type="button" data-od="' + d[0] + '" aria-pressed="' + (S.oSuz === d[0]) + '">' + d[1] + '</button>';
      }).join('') + '</div><div class="row"><select id="o-urun"><option value="hepsi">Tüm ürünler</option>' + Object.keys(ONERI_URUN).map(function (k) { return '<option value="' + k + '"' + (S.oUrun === k ? ' selected' : '') + '>' + ONERI_URUN[k] + '</option>'; }).join('') + '</select>' +
      '<button class="btn ghost" type="button" id="o-yenile">Yenile</button></div></div>' +
      (S.oneriHata ? '<div class="ry-uyari">Öneriler okunamadı. Biraz sonra Yenile\'ye basın.</div>' : '') +
      (l.length ? '<div class="ry-basvurular">' + l.map(function (o) {
        return '<article class="ry-basvuru" data-id="' + esc(o.id) + '"><div class="ry-basvuru-bas"><div><b>' + esc(ONERI_URUN[o.urun] || o.urun) + (o.surum ? ' ' + esc(o.surum) : '') + '</b><small>' + (o.tur === 'sorun' ? 'Sorun' : 'Öneri') + (o.dil ? ' · ' + esc(DIL_ADLARI[o.dil] || o.dil) : '') + '</small></div><small>' + new Date(o.zaman).toLocaleString('tr-TR', { dateStyle: 'medium', timeStyle: 'short' }) + '</small></div>' +
          '<p style="white-space:pre-line">' + esc(o.metin) + '</p><div class="row">' +
          (o.eposta ? '<a class="btn ghost" href="mailto:' + esc(encodeURIComponent(o.eposta).replace('%40', '@')) + '">' + esc(o.eposta) + '</a>' : '') +
          (o.dil && o.dil !== 'tr' ? '<a class="btn ghost" target="_blank" rel="noopener noreferrer" href="https://translate.google.com/?sl=auto&tl=tr&op=translate&text=' + encodeURIComponent(o.metin.slice(0, 1500)) + '">Türkçeye çevir</a>' : '') +
          '<select data-odurum>' + ONERI_DURUM.map(function (d) { return '<option value="' + d[0] + '"' + (o.durum === d[0] ? ' selected' : '') + '>' + d[1] + '</option>'; }).join('') + '</select>' +
          '<button class="ry-ikon tehlike" type="button" data-osil title="Sil">' + IKON.sil + '</button></div></article>';
      }).join('') + '</div>' : '<div class="ry-bos">Burada ileti yok. Ziyaretçiler ürün sayfasındaki "Öneri gönder" ya da "Sorun bildir" düğmesini kullanınca görünür.</div>') +
      '<p class="ry-ipucu">İletiler sitede yayımlanmaz. 365 gün sonra kendiliğinden silinir.</p>';
    $$('[data-od]', kap).forEach(function (b) { b.onclick = function () { S.oSuz = b.dataset.od; ciz(); }; });
    $('#o-urun').onchange = function (e) { S.oUrun = e.target.value; ciz(); };
    $('#o-yenile').onclick = function () { oneriAl(true).then(function () { menuCiz(); ciz(); }); };
    $$('.ry-basvuru', kap).forEach(function (el) {
      var id = el.dataset.id;
      $('[data-odurum]', el).onchange = function (e) {
        oneriIste('/oneri/' + id, { method: 'POST', body: JSON.stringify({ durum: e.target.value }) })
          .then(function (j) { S.oneriler = S.oneriler.map(function (o) { return o.id === id ? j.oneri : o; }); })
          .catch(function (h) { bildir(h.message, true); }).then(function () { menuCiz(); ciz(); });
      };
      $('[data-osil]', el).onclick = function () {
        if (!confirm('Bu ileti kalıcı olarak silinsin mi?')) return;
        oneriIste('/oneri/' + id, { method: 'DELETE' })
          .then(function () { S.oneriler = S.oneriler.filter(function (o) { return o.id !== id; }); menuCiz(); ciz(); })
          .catch(function (h) { bildir(h.message, true); });
      };
    });
  }

  // ---------- Kullanıcı yorumları ----------
  // Site formundan gelenler reklam sayacında (onay bekler); mağaza yorumları `reklamlar` dalında
  // reklam/magaza_yorumlar.json (yorumlar.yml her gün çeker); şerit ayarları reklam/yorum_ayar.json.
  var YORUM_AYAR = 'reklam/yorum_ayar.json';
  var MAGAZA_YORUM = 'reklam/magaza_yorumlar.json';
  var UYG_AD = { netice: 'Netice', sinav: 'Netice Sınav', kolluk: 'Netice Kolluk' };
  var ROL_AD = { ogretmen: 'Öğretmen', ogrenci: 'Öğrenci', yonetici: 'Okul yöneticisi', akademisyen: 'Akademisyen', veli: 'Veli', kolluk: 'Kolluk personeli', diger: 'Diğer' };
  function yorumBekleyen() { return (S.yorumSite || []).filter(function (y) { return y.durum === 'bekliyor'; }).length; }
  function ghJson(yol) {
    return gh('/repos/' + DEPO + '/contents/' + yol + '?ref=' + DAL).then(function (r) {
      if (r.status === 404) return { veri: null, sha: null };
      if (!r.ok) throw new Error(yol + ' okunamadı (' + r.status + ')');
      return r.json().then(function (j) {
        if (j.content) return { veri: JSON.parse(b64Coz(j.content) || 'null'), sha: j.sha };
        // 1 MB'tan büyük dosyada içerik gelmez: ham hâli indirilir.
        return gh('/repos/' + DEPO + '/git/blobs/' + j.sha).then(function (x) { return x.json(); }).then(function (b) { return { veri: JSON.parse(b64Coz(b.content || '') || 'null'), sha: j.sha }; });
      });
    });
  }
  function yorumAl(zorla) {
    if (S.yorumSite && !zorla) return Promise.resolve();
    S.yorumHata = '';
    var a = fetch(SAYAC + '/yorumlar', { headers: { Authorization: 'Bearer ' + S.anahtar } })
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (j) { S.yorumSite = j.yorumlar || []; })
      .catch(function () { S.yorumSite = S.yorumSite || []; S.yorumHata = 'Site yorumları okunamadı (reklam sayacı). Biraz sonra Yenile\'ye basın.'; });
    var b = ghJson(MAGAZA_YORUM).then(function (x) { S.yorumMagaza = x.veri || { yorumlar: [], ceviri: {} }; }).catch(function () { S.yorumMagaza = S.yorumMagaza || { yorumlar: [], ceviri: {} }; });
    var c = ghJson(YORUM_AYAR).then(function (x) { S.yorumAyar = x.veri || {}; S.yorumAyarSha = x.sha; }).catch(function () { S.yorumAyar = S.yorumAyar || {}; });
    return Promise.all([a, b, c]);
  }
  function yorumAyarKaydet(mesaj) {
    var v = JSON.parse(JSON.stringify(S.yorumAyar || {}));
    v.guncelleme = new Date().toISOString();
    return dalHazir().then(function () { return ghJson(YORUM_AYAR); }).then(function (x) {
      return gh('/repos/' + DEPO + '/contents/' + YORUM_AYAR, { method: 'PUT', body: { message: mesaj || 'Site yorum ayarları (panel)', content: b64(JSON.stringify(v, null, 1)), branch: DAL, sha: x.sha || undefined } });
    }).then(function (r) {
      if (!r.ok) throw new Error('Kaydedilemedi (' + r.status + ')');
      return r.json();
    }).then(function (j) { S.yorumAyarSha = j.content && j.content.sha; bildir('Kaydedildi. Sitede en geç 5 dakika içinde görünür.'); })
      .catch(function (e) { bildir(e.message, true); });
  }
  function yorumGuncelle(id, veri) {
    return fetch(SAYAC + '/yorum/' + id, { method: 'POST', headers: { Authorization: 'Bearer ' + S.anahtar, 'content-type': 'application/json' }, body: JSON.stringify(veri) })
      .then(function (r) { if (!r.ok) throw new Error('Kaydedilemedi (' + r.status + ')'); return r.json(); })
      .then(function (j) {
        S.yorumSite = S.yorumSite.map(function (y) { return y.id === id ? j.yorum : y; });
        menuCiz(); ciz();
      }).catch(function (e) { bildir(e.message, true); });
  }
  function yildizYaz(n) { var s = ''; for (var i = 1; i <= 5; i++) s += i <= n ? '★' : '☆'; return '<span class="ry-yildiz" title="' + n + '/5">' + s + '</span>'; }
  function ulkeYaz(k) { if (!k) return ''; try { return new Intl.DisplayNames(['tr'], { type: 'region' }).of(k); } catch (e) { return k; } }
  function yorumKarti(y, tur) {
    var ayar = S.yorumAyar || {};
    var gizli = (ayar.gizli || []).indexOf(y.id) >= 0;
    var one = (ayar.one || []).indexOf(y.id) >= 0 || y.one === 1;
    var esik = ayar.enAzYildiz || 4;
    var kaynak = y.kaynak === 'appstore' ? 'App Store' : y.kaynak === 'play' ? 'Google Play' : 'Site formu';
    var cev = (S.yorumMagaza && S.yorumMagaza.ceviri || {})[y.id];
    var durumEt = tur === 'site' ? ({ bekliyor: '<span class="ry-rozet-durum d-planli">Onay bekliyor</span>', onayli: '<span class="ry-rozet-durum d-yayinda">Yayında</span>', reddedildi: '<span class="ry-rozet-durum d-durduruldu">Reddedildi</span>' }[y.durum] || '')
      : (gizli ? '<span class="ry-rozet-durum d-durduruldu">Gizli</span>' : y.yildiz < esik ? '<span class="ry-rozet-durum d-taslak">' + esik + '★ altı: gösterilmez</span>' : '<span class="ry-rozet-durum d-yayinda">Yayında</span>');
    var dugmeler = tur === 'site'
      ? (y.durum !== 'onayli' ? '<button class="btn primary" type="button" data-yd="onayli">Onayla ve yayımla</button>' : '<button class="btn ghost" type="button" data-yd="bekliyor">Yayından kaldır</button>') +
        (y.durum !== 'reddedildi' ? '<button class="btn ghost" type="button" data-yd="reddedildi">Reddet</button>' : '') +
        '<button class="btn ghost" type="button" data-yone>' + (one ? 'Öne çıkarmayı kaldır' : 'Öne çıkar') + '</button>' +
        '<button class="btn ghost" type="button" data-yyanit>' + (y.yanit ? 'Yanıtı düzenle' : 'Yanıt yaz') + '</button>' +
        '<button class="ry-ikon tehlike" type="button" data-ysil title="Kalıcı sil">' + IKON.sil + '</button>'
      : '<button class="btn ghost" type="button" data-ygizle>' + (gizli ? 'Sitede göster' : 'Sitede gizle') + '</button>' +
        '<button class="btn ghost" type="button" data-yone>' + (one ? 'Öne çıkarmayı kaldır' : 'Öne çıkar') + '</button>';
    return '<article class="ry-basvuru ry-yorum' + (gizli || y.durum === 'reddedildi' ? ' soluk' : '') + '" data-id="' + esc(y.id) + '" data-tur="' + tur + '">' +
      '<div class="ry-basvuru-bas"><div><b>' + esc(y.ad || 'Adsız') + '</b><small>' + esc([ulkeYaz(y.ulke), ROL_AD[y.rol] || '', kaynak].filter(Boolean).join(' · ')) + '</small></div>' + durumEt + '</div>' +
      '<div class="ry-ipucu">' + yildizYaz(y.yildiz) + ' · ' + esc(UYG_AD[y.uygulama] || y.uygulama) + ' · ' + esc(String(y.tarih || y.zaman || '').slice(0, 10)) + (y.dil ? ' · ' + esc(DIL_ADLARI[y.dil] || y.dil) : '') + (one ? ' · ★ öne çıkarıldı' : '') + (cev ? ' · 15 dile çevrildi' : '') + '</div>' +
      (y.baslik ? '<b>' + esc(y.baslik) + '</b>' : '') + '<p style="white-space:pre-line">' + esc(y.metin) + '</p>' +
      (y.yanit ? '<div class="ry-ipucu"><b>Yanıtınız:</b> ' + esc(y.yanit) + '</div>' : '') +
      '<div class="row">' + dugmeler + '</div></article>';
  }
  function yorumlarCiz(kap) {
    if (!S.yorumSite || !S.yorumMagaza) { kap.innerHTML = '<div class="ry-bos">Yükleniyor…</div>'; yorumAl().then(function () { menuCiz(); ciz(); }); return; }
    var ayar = S.yorumAyar = S.yorumAyar || {};
    S.ySuz = S.ySuz || (yorumBekleyen() ? 'bekliyor' : 'yayinda');
    var magaza = (S.yorumMagaza.yorumlar || []);
    var site = S.yorumSite;
    var esik = ayar.enAzYildiz || 4;
    var gizli = ayar.gizli || [];
    var yayinda = site.filter(function (y) { return y.durum === 'onayli' && y.yildiz >= esik && ayar.siteKapali !== true; }).length +
      magaza.filter(function (y) { return gizli.indexOf(y.id) < 0 && y.yildiz >= esik; }).length;
    var enAz = ayar.enAz || 6;
    var sek = [['bekliyor', 'Onay bekleyen', site.filter(function (y) { return y.durum === 'bekliyor'; }).length],
      ['yayinda', 'Yayındaki site yorumları', site.filter(function (y) { return y.durum === 'onayli'; }).length],
      ['reddedildi', 'Reddedilen', site.filter(function (y) { return y.durum === 'reddedildi'; }).length],
      ['magaza', 'Mağaza yorumları', magaza.length]];
    var l = S.ySuz === 'magaza' ? magaza : site.filter(function (y) { return y.durum === (S.ySuz === 'yayinda' ? 'onayli' : S.ySuz); });
    var uSuz = S.yUyg || 'hepsi';
    if (uSuz !== 'hepsi') l = l.filter(function (y) { return y.uygulama === uSuz; });
    kap.innerHTML =
      '<div class="ry-kpiler">' +
        kpi('Sitede gösterilen', sayi(yayinda), yayinda >= enAz ? 'şerit açık (en az ' + enAz + ')' : 'şerit gizli: ' + (enAz - yayinda) + ' yorum daha gerekli', yayinda >= enAz) +
        kpi('Onay bekleyen', sayi(yorumBekleyen()), 'site formundan', yorumBekleyen() > 0) +
        kpi('Mağaza yorumu', sayi(magaza.length), S.yorumMagaza.guncelleme ? 'son çekme ' + new Date(S.yorumMagaza.guncelleme).toLocaleString('tr-TR', { dateStyle: 'short', timeStyle: 'short' }) : 'henüz çekilmedi') +
      '</div>' +
      (S.yorumHata ? '<div class="ry-uyari">' + esc(S.yorumHata) + '</div>' : '') +
      '<div class="ry-kart"><div class="ry-kart-bas"><div class="ry-suzgec">' + sek.map(function (s) { return '<button class="ry-cip" type="button" data-ys="' + s[0] + '" aria-pressed="' + (S.ySuz === s[0]) + '">' + s[1] + ' (' + s[2] + ')</button>'; }).join('') + '</div>' +
      '<div class="row"><select id="y-uyg"><option value="hepsi">Tüm uygulamalar</option>' + Object.keys(UYG_AD).map(function (k) { return '<option value="' + k + '"' + (uSuz === k ? ' selected' : '') + '>' + UYG_AD[k] + '</option>'; }).join('') + '</select><button class="btn ghost" type="button" id="y-yenile">Yenile</button></div></div>' +
      (l.length ? '<div class="ry-basvurular">' + l.map(function (y) { return yorumKarti(y, S.ySuz === 'magaza' ? 'magaza' : 'site'); }).join('') + '</div>'
        : '<div class="ry-bos">' + (S.ySuz === 'magaza' ? 'Henüz mağaza yorumu yok. Yorumlar App Store ve Google Play\'den her gün kendiliğinden çekilir.' : S.ySuz === 'bekliyor' ? 'Onay bekleyen yorum yok. Ziyaretçiler "Kullanıcı yorumları" sayfasındaki formu doldurunca burada görünür.' : 'Bu bölümde yorum yok.') + '</div>') +
      '</div>' +
      '<div class="ry-iki"><div class="ry-kart"><div class="ry-kart-bas"><h2>Şerit ayarları</h2></div>' +
        '<label>Şerit en az kaç yorumla görünsün<input type="number" min="1" max="50" data-ya="enAz" value="' + esc(ayar.enAz || 6) + '"><span class="ry-ipucu">Daha azsa şerit sitede hiç görünmez (boş ya da yapay görünmesin diye). Ana sayfada üç uygulamanın toplamı, uygulama sayfalarında o uygulamanınki sayılır.</span></label>' +
        '<label>En az kaç yıldızlı yorumlar gösterilsin<select data-ya="enAzYildiz">' + [1, 2, 3, 4, 5].map(function (n) { return '<option value="' + n + '"' + (esik === n ? ' selected' : '') + '>' + n + ' yıldız ve üzeri' + (n === 1 ? ' (hepsi)' : '') + '</option>'; }).join('') + '</select><span class="ry-ipucu">Şeridin altında ziyaretçiye "Gösterilen en düşük puan" olarak açıkça yazılır.</span></label>' +
        '<label>Kayma hızı<select data-ya="hiz">' + [['yavas', 'Yavaş'], ['orta', 'Orta'], ['hizli', 'Hızlı']].map(function (h) { return '<option value="' + h[0] + '"' + ((ayar.hiz || 'orta') === h[0] ? ' selected' : '') + '>' + h[1] + '</option>'; }).join('') + '</select></label>' +
        '<label class="ry-onay"><input type="checkbox" data-ya="siteKapali"' + (ayar.siteKapali ? ' checked' : '') + '> Site formundan gelen yorumları geçici olarak gösterme</label>' +
        '<div class="row"><button class="btn primary" type="button" id="y-ayar-kaydet">Ayarları kaydet</button></div></div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><h2>Mağaza yorumları ve önizleme</h2></div><p class="ry-ipucu">App Store ve Google Play yorumları her sabah kendiliğinden çekilir ve 15 dile çevrilir. Google Play yalnız son 7 günün yorumlarını verdiği için bu iş her gün çalışır; eski yorumlar saklanır.</p>' +
        '<div class="row"><button class="btn ghost" type="button" id="y-cek">Mağaza yorumlarını şimdi çek</button><a class="btn ghost" href="/?yorum-demo=1#yorumlar" target="_blank" rel="noopener">Şeridin görünüşü (örnekle)</a><a class="btn ghost" href="/yorumlar.html" target="_blank" rel="noopener">Tüm yorumlar sayfası</a></div>' +
        '<p class="ry-ipucu">Kural: yalnız gerçek kullanıcı yorumları yayımlanır. Örnek görünüm yalnız sizin için, her kartta "ÖRNEK" yazar.</p></div></div>';
    $$('[data-ys]', kap).forEach(function (b) { b.onclick = function () { S.ySuz = b.dataset.ys; ciz(); }; });
    $('#y-uyg').onchange = function (e) { S.yUyg = e.target.value; ciz(); };
    $('#y-yenile').onclick = function () { yorumAl(true).then(function () { menuCiz(); ciz(); }); };
    $$('[data-ya]', kap).forEach(function (el) {
      el.onchange = function () {
        var k = el.dataset.ya;
        if (el.type === 'checkbox') ayar[k] = el.checked; else if (el.type === 'number' || k === 'enAzYildiz') ayar[k] = Number(el.value); else ayar[k] = el.value;
      };
    });
    $('#y-ayar-kaydet').onclick = function () { yorumAyarKaydet().then(ciz); };
    $('#y-cek').onclick = function () {
      gh('/repos/' + DEPO).then(function (r) { return r.json(); }).then(function (repo) {
        return gh('/repos/' + DEPO + '/actions/workflows/yorumlar.yml/dispatches', { method: 'POST', body: { ref: repo.default_branch || 'main' } });
      }).then(function (r) {
        if (r.status === 204) bildir('Başlatıldı. Birkaç dakika sonra Yenile\'ye basın.');
        else bildir('Başlatılamadı (' + r.status + '). Anahtarın "Actions: yazma" izni olmayabilir; iş her sabah kendiliğinden çalışır.', true);
      }).catch(function (e) { bildir(e.message, true); });
    };
    $$('.ry-yorum', kap).forEach(function (el) {
      var id = el.dataset.id, tur = el.dataset.tur;
      var y = (tur === 'site' ? site : magaza).filter(function (x) { return x.id === id; })[0];
      $$('[data-yd]', el).forEach(function (b) { b.onclick = function () { yorumGuncelle(id, { durum: b.dataset.yd }); }; });
      var yone = $('[data-yone]', el);
      if (yone) yone.onclick = function () {
        if (tur === 'site') { yorumGuncelle(id, { one: !(y.one === 1) }); return; }
        var o = ayar.one = ayar.one || [];
        var i = o.indexOf(id); if (i >= 0) o.splice(i, 1); else o.push(id);
        yorumAyarKaydet(i >= 0 ? 'Yorum öne çıkarma kaldırıldı' : 'Yorum öne çıkarıldı').then(ciz);
      };
      var gz = $('[data-ygizle]', el);
      if (gz) gz.onclick = function () {
        var g = ayar.gizli = ayar.gizli || [];
        var i = g.indexOf(id); if (i >= 0) g.splice(i, 1); else g.push(id);
        yorumAyarKaydet(i >= 0 ? 'Mağaza yorumu yeniden gösterildi' : 'Mağaza yorumu gizlendi').then(ciz);
      };
      var yy = $('[data-yyanit]', el);
      if (yy) yy.onclick = function () {
        var t = prompt('Sitede yorumun altında "Netice ekibinin yanıtı" olarak görünür (boş bırakırsanız kaldırılır):', y.yanit || '');
        if (t !== null) yorumGuncelle(id, { yanit: t.trim() });
      };
      var ys = $('[data-ysil]', el);
      if (ys) ys.onclick = function () {
        if (!confirm((y.ad || 'Bu') + ' yorumu kalıcı olarak silinsin mi?')) return;
        fetch(SAYAC + '/yorum/' + id, { method: 'DELETE', headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) {
          if (!r.ok) throw new Error('Silinemedi (' + r.status + ')');
          S.yorumSite = S.yorumSite.filter(function (x) { return x.id !== id; }); menuCiz(); ciz();
        }).catch(function (e) { bildir(e.message, true); });
      };
    });
  }

  // ---------- Ayarlar ----------
  function ayarlarCiz(kap) {
    var a = S.veri.ayarlar = S.veri.ayarlar || {};
    var fy = a.fiyatlar = a.fiyatlar || [];
    kap.innerHTML = '<div class="ry-iki">' +
      '<div class="ry-kart"><h2>Genel</h2>' +
      '<label class="ry-onay"><input type="checkbox" data-a="kapali"' + (a.kapali ? ' checked' : '') + '> Sitedeki tüm kendi reklamlarımı geçici olarak kapat</label>' +
      '<label>Boş alanlarda varsayılan<select data-a="bosAlan"><option value="gizle"' + (a.bosAlan !== 'davet' ? ' selected' : '') + '>Gizle</option><option value="davet"' + (a.bosAlan === 'davet' ? ' selected' : '') + '>"Burada reklamınız olsun"</option></select><span class="ry-ipucu">Alanlar sekmesinde alan alan değiştirilebilir.</span></label>' +
      '<label>Köşe kutusu kaç saniye sonra açılsın<input type="number" min="0" max="120" data-a="koseGecikme" value="' + esc(a.koseGecikme == null ? 8 : a.koseGecikme) + '"></label>' +
      '<label class="ry-onay"><input type="checkbox" data-a="altBilgiBaglanti"' + (a.altBilgiBaglanti !== false ? ' checked' : '') + '> Sitenin alt bilgisine "Reklam verin" bağlantısı ekle</label>' +
      '<label>Davet kartı başlığı (Türkçe)<input data-a="davetBaslik" value="' + esc(a.davetBaslik || '') + '" placeholder="Burada reklamınız olsun"></label>' +
      '<label>Davet kartı metni (Türkçe)<input data-a="davetMetin" value="' + esc(a.davetMetin || '') + '" placeholder="Öğretmenlere, okullara ve kurumlara 15 dilde ulaşın."></label>' +
      '<span class="ry-ipucu">Diğer 14 dilde hazır çeviriler kullanılır.</span></div>' +
      '<div class="ry-kart"><h2>Fiyat listesi</h2><p class="ry-ipucu">Doldurursanız "Reklam verin" sayfasında gösterilir. Boş bırakırsanız sayfada yalnız "Teklif isteyin" yazar.</p><div id="fiyatlar" style="display:grid;gap:10px"></div><button class="btn ghost" type="button" id="f-ekle" style="justify-self:start">+ Fiyat ekle</button></div>' +
      '</div>' +
      '<div class="ry-iki"><div class="ry-kart"><h2>Yedek</h2><p class="ry-ipucu">Tüm kampanya ve ayarları bir dosyaya indirip başka zaman geri yükleyebilirsiniz.</p><div class="row"><button class="btn ghost" type="button" id="y-indir">Yedeği indir</button><label class="btn ghost" style="display:inline-flex">Yedekten yükle<input type="file" accept="application/json" id="y-yukle" hidden></label></div></div>' +
      '<div class="ry-kart"><h2>Yayın anahtarı</h2><p class="ry-ipucu">Giriş: <b>' + esc(S.kullanici && S.kullanici.login) + '</b>. Anahtarın süresi dolunca uygulamadaki gibi GitHub\'da yenisini oluşturup burada çıkış yapıp yeniden girin.</p>' +
      '<p class="ry-ipucu">Google AdSense yayıncı kimliği: <code>' + esc(a.adsenseYayinci || 'ca-pub-1366926624731215') + '</code></p></div></div>';
    $$('[data-a]', kap).forEach(function (el) {
      var f = function () {
        var k = el.dataset.a;
        if (el.type === 'checkbox') a[k] = el.checked; else if (el.type === 'number') a[k] = Number(el.value); else a[k] = el.value.trim();
        if (a[k] === '' ) delete a[k];
        degisiklik();
      };
      el.oninput = f; el.onchange = f;
    });
    var fyCiz = function () {
      $('#fiyatlar').innerHTML = fy.length ? fy.map(function (x, i) {
        return '<div class="ry-satir" data-f="' + i + '" style="grid-template-columns:2fr 1fr 1fr auto;align-items:end"><label>Ad<input data-fk="ad" value="' + esc(x.ad) + '" placeholder="Ana sayfa üst bant"></label><label>Fiyat<input data-fk="fiyat" value="' + esc(x.fiyat) + '" placeholder="2.500 ₺"></label><label>Birim<input data-fk="birim" value="' + esc(x.birim || '') + '" placeholder="/ hafta"></label><button class="ry-ikon tehlike" type="button" data-fsil title="Kaldır">' + IKON.sil + '</button><label style="grid-column:1/-1">Açıklama<input data-fk="aciklama" value="' + esc(x.aciklama || '') + '"></label></div>';
      }).join('') : '<div class="ry-bos">Fiyat girilmedi.</div>';
      $$('[data-f]').forEach(function (r) {
        var i = +r.dataset.f;
        $$('[data-fk]', r).forEach(function (el) { el.oninput = function () { fy[i][el.dataset.fk] = el.value; degisiklik(); }; });
        $('[data-fsil]', r).onclick = function () { fy.splice(i, 1); degisiklik(); fyCiz(); };
      });
    };
    fyCiz();
    $('#f-ekle').onclick = function () { fy.push({ ad: '', fiyat: '', birim: '/ hafta', aciklama: '' }); fyCiz(); };
    $('#y-indir').onclick = function () {
      var a2 = document.createElement('a');
      a2.href = URL.createObjectURL(new Blob([JSON.stringify(S.veri, null, 1)], { type: 'application/json' }));
      a2.download = 'netice-site-reklamlar-' + gunStr(new Date()) + '.json'; a2.click();
    };
    $('#y-yukle').onchange = function (e) {
      var f = e.target.files[0]; if (!f) return;
      f.text().then(function (t) {
        var v = JSON.parse(t);
        if (!v || !Array.isArray(v.kampanyalar)) throw new Error('Bu dosya bir reklam yedeği değil.');
        if (!confirm(v.kampanyalar.length + ' kampanya yüklenecek ve şimdiki liste değişecek. Devam edilsin mi?')) return;
        S.veri = { surum: 1, ayarlar: v.ayarlar || {}, alanlar: v.alanlar || null, kampanyalar: v.kampanyalar };
        degisiklik(); ciz(); bildir('Yedek yüklendi. Siteye göndermek için Yayınla\'ya basın.');
      }).catch(function (er) { bildir(er.message, true); });
    };
  }

  // ---------- Başlat ----------
  $('#yayinla-dugme').onclick = yayinla;
  $('#onizle-dugme').onclick = function () { taslakYaz(); };
  window.addEventListener('beforeunload', function (e) { if (degisti()) { e.preventDefault(); e.returnValue = ''; } });
  window.addEventListener('hashchange', function () { var h = location.hash.slice(1); if (h && h !== S.sekme) git(h); });
  $('#giris-form').onsubmit = function (e) {
    e.preventDefault();
    var b = $('#giris-form button'); b.disabled = true; b.textContent = 'Kontrol ediliyor…';
    girisYap($('#giris-anahtar').value, $('#giris-hatirla').checked).catch(function (er) { girisGoster(er.message); }).then(function () { b.disabled = false; b.textContent = 'Giriş yap'; });
  };
  var kayitli = localStorage.getItem('netice_reklam_anahtar') || sessionStorage.getItem('netice_reklam_anahtar');
  if (kayitli) girisYap(kayitli, !!localStorage.getItem('netice_reklam_anahtar')).catch(function (er) { girisGoster(er.message); });
  else girisGoster();
})();
