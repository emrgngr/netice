/* Netice web sitesi — kendi reklam alanları.
 *
 * Reklamlar sitenin yönetim panelinden (/yonetim/reklam.html) girilir ve depodaki
 * `reklamlar` dalına reklam/site_reklamlar.json olarak yayınlanır. Site bu listeyi
 * kendi sunucusundan okur (/site-reklam.json, _worker.js); ziyaretçinin tarayıcısı
 * GitHub'a bağlanmaz. Görseller /site-reklam/medya/… adresinden gelir.
 *
 * Alanlar sayfaya bu betikle yerleşir: her sayfada "üst / orta / alt" bantları,
 * tüm sitede alttaki yapışkan şerit ve köşe kutusu. Bir sayfaya elle yer açmak için
 * <div data-reklam-alani="index_ust"></div> yazılabilir; betik o yeri kullanır.
 *
 * Sayım: yalnız günlük toplam görülme/tıklama (kampanya ve alan başına) reklam
 * sayacına gider; çerez, kimlik ya da IP saklanmaz. Sıklık sınırı ve "kapat"
 * tercihi yalnız bu sekmenin oturumunda (sessionStorage) tutulur.
 *
 * Adres seçenekleri: ?reklam-alanlari=1 (tüm alanları çerçeveyle göster),
 * ?reklam-demo=1 (örnek reklamlar), ?reklam-taslak=1 (panelde yayınlanmamış taslak),
 * ?reklam-onizle=1 (Reklam Merkezi'nin önizleme penceresi).
 * Bu üç durumda hiçbir sayım gönderilmez.
 */
(function () {
  'use strict';

  var SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev';
  var UYGULAMA_ANAHTARI = 'netice-app-1';

  // ---- Alan kataloğu (panel de bunu kullanır) ----
  var SAYFALAR = [
    ['index', 'Ana sayfa'],
    ['netice', 'Netice'],
    ['masaustu', 'Masaüstü programlar'],
    ['fiyatlar', 'Fiyatlar'],
    ['ozellikler', 'Özellikler ve fiyatlar'],
    ['ornek-raporlar', 'Kılavuz ve örnekler'],
    ['ekranlar', 'Ekranlar'],
    ['akademi', 'Netice Akademi'],
    ['neden-netice', 'Neden Netice?'],
    ['sinav', 'Netice Sınav'],
    ['netice-kolluk', 'Netice Kolluk'],
    ['kilavuzlar', 'Kullanım kılavuzları'],
    ['indir', 'İndir ve SSS'],
    ['duello', 'Düello'],
  ];
  var KONUMLAR = [
    ['ust', 'Üst bant', 'İlk bölümün hemen altı (en çok görülen yer)'],
    ['orta', 'Orta bant', 'Sayfanın ortası, içerik arasında'],
    ['alt', 'Alt bant', 'Son bölümden önce'],
  ];
  // Biçimler: önerilen görsel ölçüleri.
  var BICIMLER = {
    bant: { ad: 'Geniş bant', olcu: '1200 × 300 (4:1)', mobil: '1280 × 720 (16:9)', oran: 4 },
    serit: { ad: 'Yapışkan şerit', olcu: '1200 × 240 (5:1)', mobil: '1200 × 240 (5:1)', oran: 5 },
    kose: { ad: 'Köşe kutusu', olcu: '1280 × 720 (16:9)', mobil: '1280 × 720 (16:9)', oran: 16 / 9 },
  };
  // Bu sayfalarda bölüm az olduğu için bu bantlar oluşmuyor (bkz. yerler()); paneller bu yerleri önermez.
  var OLUSMAYAN = ['ekranlar_orta', 'akademi_orta', 'kilavuzlar_ust', 'kilavuzlar_orta', 'duello_ust', 'duello_orta'];
  var ALANLAR = [];
  SAYFALAR.forEach(function (s) {
    KONUMLAR.forEach(function (k) {
      ALANLAR.push({ id: s[0] + '_' + k[0], sayfa: s[0], sayfaAd: s[1], konum: k[0], konumAd: k[1], aciklama: k[2], bicim: 'bant', yok: OLUSMAYAN.indexOf(s[0] + '_' + k[0]) >= 0 });
    });
  });
  ALANLAR.push({ id: 'tum_yapiskan', sayfa: '*', sayfaAd: 'Tüm sayfalar', konum: 'yapiskan', konumAd: 'Yapışkan alt şerit', aciklama: 'Ekranın altında sabit, kapatılabilir', bicim: 'serit' });
  ALANLAR.push({ id: 'tum_kose', sayfa: '*', sayfaAd: 'Tüm sayfalar', konum: 'kose', konumAd: 'Köşe kutusu', aciklama: 'Sağ alt köşede birkaç saniye sonra açılır, kapatılabilir', bicim: 'kose' });

  // Hiç ayar yayınlanmamışsa: bu alanlar boşken "Burada reklamınız olsun" gösterir.
  var VARSAYILAN_DAVET = { index_orta: 1, ozellikler_alt: 1, sinav_alt: 1, 'netice-kolluk_alt': 1 };

  var DILLER = ['tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'ar', 'az', 'zh', 'ja', 'ko', 'hi', 'id'];
  var METIN = {
    reklam: { tr: 'Reklam', en: 'Ad', de: 'Anzeige', fr: 'Publicité', es: 'Anuncio', it: 'Pubblicità', pt: 'Anúncio', ru: 'Реклама', ar: 'إعلان', az: 'Reklam', zh: '广告', ja: '広告', ko: '광고', hi: 'विज्ञापन', id: 'Iklan' },
    kapat: { tr: 'Kapat', en: 'Close', de: 'Schließen', fr: 'Fermer', es: 'Cerrar', it: 'Chiudi', pt: 'Fechar', ru: 'Закрыть', ar: 'إغلاق', az: 'Bağla', zh: '关闭', ja: '閉じる', ko: '닫기', hi: 'बंद करें', id: 'Tutup' },
    davetBaslik: { tr: 'Burada reklamınız olsun', en: 'Advertise here', de: 'Hier werben', fr: 'Votre publicité ici', es: 'Anúnciese aquí', it: 'La tua pubblicità qui', pt: 'Anuncie aqui', ru: 'Ваша реклама здесь', ar: 'أعلن هنا', az: 'Reklamınız burada olsun', zh: '在此投放广告', ja: 'ここに広告を掲載', ko: '여기에 광고하세요', hi: 'यहाँ विज्ञापन दें', id: 'Pasang iklan di sini' },
    davetMetin: { tr: 'Öğretmenlere, okullara ve kurumlara 15 dilde ulaşın.', en: 'Reach teachers, schools and institutions in 15 languages.', de: 'Erreichen Sie Lehrkräfte, Schulen und Einrichtungen in 15 Sprachen.', fr: 'Touchez enseignants, écoles et institutions en 15 langues.', es: 'Llegue a docentes, escuelas e instituciones en 15 idiomas.', it: 'Raggiungi docenti, scuole e istituti in 15 lingue.', pt: 'Alcance professores, escolas e instituições em 15 idiomas.', ru: 'Охват учителей, школ и учреждений на 15 языках.', ar: 'تواصل مع المعلمين والمدارس والمؤسسات بـ15 لغة.', az: 'Müəllimlərə, məktəblərə və qurumlara 15 dildə çatın.', zh: '以 15 种语言触达教师、学校和机构。', ja: '15言語で教師・学校・機関に届けます。', ko: '15개 언어로 교사·학교·기관에 다가가세요.', hi: '15 भाषाओं में शिक्षकों, स्कूलों और संस्थानों तक पहुँचें।', id: 'Jangkau guru, sekolah, dan lembaga dalam 15 bahasa.' },
    davetDugme: { tr: 'Reklam verin', en: 'Advertise', de: 'Jetzt werben', fr: 'Annoncer', es: 'Anunciar', it: 'Pubblicizza', pt: 'Anunciar', ru: 'Разместить', ar: 'أعلن الآن', az: 'Reklam verin', zh: '投放广告', ja: '広告を出す', ko: '광고 문의', hi: 'विज्ञापन दें', id: 'Pasang iklan' },
  };

  var html = document.documentElement;
  var dil = (html.lang || 'tr').slice(0, 2).toLowerCase();
  if (DILLER.indexOf(dil) < 0) dil = 'en';
  var t = function (k) { return (METIN[k] && (METIN[k][dil] || METIN[k].en)) || k; };

  // Panelin kullanması için dışa açılır.
  // ciz(): panelin canlı önizlemesi için kreatifi sayım yapmadan çizer.
  window.NeticeReklam = {
    ALANLAR: ALANLAR, SAYFALAR: SAYFALAR, KONUMLAR: KONUMLAR, BICIMLER: BICIMLER, DILLER: DILLER,
    VARSAYILAN_DAVET: VARSAYILAN_DAVET, METIN: METIN, uygunMu: uygunMu, medyaCoz: null, slaytDondur: slaytDondur,
    ciz: function (k, alanId, ayar) {
      var alan = ALANLAR.filter(function (a) { return a.id === alanId; })[0] || ALANLAR[0];
      return kreatif(k, alan, ayar || {}, 'a');
    },
    davet: function (alanId, ayar) {
      var alan = ALANLAR.filter(function (a) { return a.id === alanId; })[0] || ALANLAR[0];
      return davet(alan, ayar || {});
    },
  };

  var yol = location.pathname;
  if (/^\/yonetim\//.test(yol) || /sonuc(\.html)?$/.test(yol)) return; // panel ve öğrenci sonuç sayfası reklamsız
  var sayfa = (yol.split('/').pop() || 'index').replace(/\.html$/, '') || 'index';

  var q = new URLSearchParams(location.search);
  var MOD_ALANLAR = q.has('reklam-alanlari');
  var MOD_DEMO = q.has('reklam-demo');
  var MOD_TASLAK = q.has('reklam-taslak');
  var MOD_ONIZLE = q.has('reklam-onizle'); // Reklam Merkezi: tek reklam, tek yerde (sessionStorage'dan)
  var SAYMA = !(MOD_ALANLAR || MOD_DEMO || MOD_TASLAK || MOD_ONIZLE);

  // Stil dosyası (yalnız reklam varsa ya da önizlemede yüklenir).
  var stilYuklendi = false;
  function stil() {
    if (stilYuklendi) return;
    stilYuklendi = true;
    var l = document.createElement('link');
    l.rel = 'stylesheet';
    l.href = '/reklam.css?v=4';
    document.head.appendChild(l);
  }

  // ---- Uygunluk (panel önizlemesi de kullanır) ----
  function gunStr(d) {
    var p = function (n) { return (n < 10 ? '0' : '') + n; };
    return d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate());
  }
  function uygunMu(k, ortam) {
    ortam = ortam || {};
    var simdi = ortam.simdi || new Date();
    if (!k || k.durum !== 'aktif') return false;
    var bugun = gunStr(simdi);
    if (k.baslangic && bugun < k.baslangic) return false;
    if (k.bitis && bugun > k.bitis) return false;
    if (k.gunler && k.gunler.length) {
      var g = simdi.getDay() || 7; // 1 = pazartesi … 7 = pazar
      if (k.gunler.indexOf(g) < 0) return false;
    }
    if (k.saat && k.saat.length === 2 && !(k.saat[0] === 0 && k.saat[1] === 24)) {
      var h = simdi.getHours();
      var a = k.saat[0], b = k.saat[1];
      if (a <= b ? (h < a || h >= b) : (h < a && h >= b)) return false;
    }
    if (k.diller && k.diller.length && ortam.dil && k.diller.indexOf(ortam.dil) < 0) return false;
    if (k.cihaz && k.cihaz !== 'hepsi' && ortam.cihaz && k.cihaz !== ortam.cihaz) return false;
    return true;
  }

  // ---- Oturum (sıklık sınırı, kapatılan alanlar) ----
  var oturum = {};
  try { oturum = JSON.parse(sessionStorage.getItem('netice_reklam') || '{}') || {}; } catch (e) { oturum = {}; }
  oturum.g = oturum.g || {};
  oturum.k = oturum.k || {};
  function oturumYaz() { try { sessionStorage.setItem('netice_reklam', JSON.stringify(oturum)); } catch (e) {} }

  // ---- Sayım ----
  var kuyruk = {};
  function say(reklam, surum, tur) {
    if (!SAYMA || !reklam) return;
    var anahtar = reklam + '|' + surum + '|' + tur;
    kuyruk[anahtar] = (kuyruk[anahtar] || 0) + 1;
    clearTimeout(say.z);
    say.z = setTimeout(gonder, tur === 't' ? 50 : 4000);
  }
  function gonder() {
    var olaylar = [];
    var gun = new Date().toISOString().slice(0, 10);
    Object.keys(kuyruk).forEach(function (k) {
      var p = k.split('|');
      olaylar.push({ gun: gun, reklam: p[0], surum: p[1], tur: p[2], n: kuyruk[k] });
    });
    kuyruk = {};
    if (!olaylar.length) return;
    try {
      fetch(SAYAC + '/olay', {
        method: 'POST', keepalive: true, mode: 'cors',
        headers: { 'content-type': 'application/json', 'x-netice-app': UYGULAMA_ANAHTARI },
        body: JSON.stringify({ olaylar: olaylar }),
      }).catch(function () {});
    } catch (e) {}
  }
  document.addEventListener('visibilitychange', function () { if (document.visibilityState === 'hidden') gonder(); });

  // ---- Veri ----
  function veriAl() {
    if (MOD_ONIZLE) {
      var o = null;
      try { o = JSON.parse(sessionStorage.getItem('netice_reklam_onizle') || 'null'); } catch (e) {}
      var cz = document.getElementById('cerez'); if (cz) cz.hidden = true;
      oturum.k = {};
      return Promise.resolve({ ayarlar: { evReklam: false, koseGecikme: 0 }, alanlar: {}, kampanyalar: o ? [o] : [] });
    }
    if (MOD_TASLAK) {
      try {
        var v = JSON.parse(localStorage.getItem('netice_reklam_taslak') || 'null');
        if (v) return Promise.resolve(v);
      } catch (e) {}
    }
    var adres = MOD_DEMO ? '/reklam-demo.json' : '/site-reklam.json';
    return fetch(adres, { credentials: 'omit' })
      .then(function (r) { return r.ok ? r.json() : {}; })
      .catch(function () { return {}; });
  }

  function medya(yol) {
    if (!yol) return '';
    if (window.NeticeReklam && window.NeticeReklam.medyaCoz) return window.NeticeReklam.medyaCoz(yol);
    if (/^(https:|data:|blob:|\/)/.test(yol)) return yol;
    return '/site-reklam/' + yol.replace(/^\/+/, '');
  }

  var cihaz = window.matchMedia('(max-width: 760px)').matches ? 'mobil' : 'masaustu';

  // ---- Alanları sayfaya yerleştir ----
  function yerler() {
    var out = {};
    document.querySelectorAll('[data-reklam-alani]').forEach(function (el) { out[el.getAttribute('data-reklam-alani')] = el; });
    var main = document.querySelector('main');
    if (!main) return out;
    var bolumler = Array.prototype.filter.call(main.children, function (c) { return c.tagName === 'SECTION'; });
    var n = bolumler.length;
    if (!n) return out;
    var yap = function (id, ref, once) {
      if (out[id]) return;
      var b = document.createElement('div');
      b.className = 'nr-bant';
      b.setAttribute('data-reklam-alani', id);
      if (once) ref.parentNode.insertBefore(b, ref); else ref.parentNode.insertBefore(b, ref.nextSibling);
      out[id] = b;
    };
    // Sıra önemli: önce alt, sonra orta, sonra üst (aynı bölüme iki bant düşmesin).
    var ustI = 0, ortaI = Math.floor((n - 1) / 2), altI = n - 1;
    if (n >= 3) yap(sayfa + '_alt', bolumler[altI], true);
    else yap(sayfa + '_alt', bolumler[n - 1], false);
    if (n >= 4 && ortaI > ustI && ortaI + 1 < altI) yap(sayfa + '_orta', bolumler[ortaI], false);
    if (n >= 2) yap(sayfa + '_ust', bolumler[ustI], false);
    return out;
  }

  function el(tag, cls, metin) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (metin != null) e.textContent = metin;
    return e;
  }

  function hedefAdres(k, alanId, adres) {
    adres = adres || k.baglanti || '';
    if (!/^https?:\/\//.test(adres)) return adres || null;
    if (k.utm === false) return adres;
    try {
      var u = new URL(adres);
      if (!u.searchParams.has('utm_source')) {
        u.searchParams.set('utm_source', 'neticeoptik.com');
        u.searchParams.set('utm_medium', 'display');
        u.searchParams.set('utm_campaign', k.utmKampanya || k.id);
        u.searchParams.set('utm_content', alanId);
      }
      return u.toString();
    } catch (e) { return adres; }
  }

  function etiket(ayar) {
    var e = el('span', 'nr-etiket', (ayar.etiket && ayar.etiket[dil]) || (dil === 'tr' && ayar.etiket && ayar.etiket.tr) || t('reklam'));
    return e;
  }

  function resim(k, kaynak, mobilKaynak, geceKaynak, alt) {
    var p = document.createElement('picture');
    if (mobilKaynak) {
      var s = document.createElement('source');
      s.media = '(max-width: 760px)';
      s.srcset = medya(mobilKaynak);
      p.appendChild(s);
    }
    if (geceKaynak) {
      var g = document.createElement('source');
      g.media = '(prefers-color-scheme: dark)';
      g.srcset = medya(geceKaynak);
      p.appendChild(g);
    }
    var i = document.createElement('img');
    i.src = medya(kaynak);
    i.alt = alt || k.ad || '';
    i.loading = 'lazy';
    i.decoding = 'async';
    // Görselin şekli yere uymuyorsa kesilmez: tamamı görünür, kalan yer görselin bulanık hâliyle dolar.
    var zemin = function () {
      if (!i.naturalWidth || !i.clientHeight) return;
      var o = (i.clientWidth / i.clientHeight) / (i.naturalWidth / i.naturalHeight), var_ = Math.abs(o - 1) > 0.02;
      p.classList.toggle('nr-sigdi', var_);
      if (var_) p.style.setProperty('--nr-zemin', 'url("' + i.currentSrc.replace(/["\\\n]/g, encodeURIComponent) + '")');
    };
    i.addEventListener('load', zemin);
    if ('ResizeObserver' in window) new ResizeObserver(zemin).observe(i);
    p.appendChild(i);
    return p;
  }

  // Slider geçişi: çıkan slayt "cik", giren "on" sınıfını alır; hareketin kendisi reklam.css'tedir.
  // Dönen işlev istenen slayta geçirir. Reklam Merkezi'nin önizlemesi de bunu kullanır.
  function slaytDondur(ser, slaytlar, noktalar) {
    var cur = 0, zm = 0;
    var yukle = function (i) { var r = slaytlar[i].querySelector('img'); if (r) r.loading = 'eager'; }; // kutunun dışında bekleyen görsel tembel yüklenmez
    if (slaytlar.length > 1) yukle(1);
    return function (i) {
      i = (i + slaytlar.length) % slaytlar.length;
      if (i === cur) return;
      clearTimeout(zm);
      slaytlar.forEach(function (s) { s.classList.remove('cik'); });
      ser.classList.add('nr-dondu');
      slaytlar[cur].classList.remove('on'); slaytlar[cur].classList.add('cik');
      if (noktalar) { noktalar.children[cur].classList.remove('on'); noktalar.children[i].classList.add('on'); }
      slaytlar[i].classList.add('on');
      cur = i;
      yukle((cur + 1) % slaytlar.length);
      zm = setTimeout(function () { slaytlar.forEach(function (s) { s.classList.remove('cik'); }); }, 750);
    };
  }

  // Videoyu kutusuna yerleştirir: doldur | bulanik | renkli | uzat (uygulamalardaki videoYerlesim ile aynı).
  function videoKutusu(k, v) {
    var mob = cihaz === 'mobil';
    var yer = (mob && k.videoYerlesimMobil) || k.videoYerlesim, odak = mob && k.videoYerlesimMobil ? k.videoOdakMobil : k.videoOdak;
    var kutu = el('div', 'nr-video-kutu nr-yer-' + yer);
    if (yer === 'renkli' && /^#[0-9a-f]{6}$/i.test(k.videoZemin || '')) kutu.style.background = k.videoZemin;
    if (yer === 'bulanik' && k.poster) { var z = el('span', 'nr-video-zemin'); z.style.backgroundImage = 'url("' + medya(k.poster).replace(/["\\\n]/g, encodeURIComponent) + '")'; kutu.appendChild(z); }
    v.style.objectPosition = { ust: 'top', alt: 'bottom', sol: 'left', sag: 'right' }[odak] || 'center';
    kutu.appendChild(v);
    return kutu;
  }
  function sesDugmesi(v) {
    var d = el('button', 'nr-ses');
    var ciz = function () { d.innerHTML = '<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M4 9v6h4l5 4V5L8 9z"/>' + (v.muted ? '<path d="M17 9l5 6M22 9l-5 6"/>' : '<path d="M17 8a5 5 0 0 1 0 8"/>') + '</svg>'; d.setAttribute('aria-pressed', String(!v.muted)); };
    d.type = 'button'; d.setAttribute('aria-label', dil === 'tr' ? 'Ses' : 'Sound');
    d.addEventListener('click', function (e) { e.preventDefault(); e.stopPropagation(); v.muted = !v.muted; if (v.paused) v.play(); ciz(); });
    ciz();
    return d;
  }

  // Bir kampanyanın kreatifini çizer; tıklama ve görülme sayımı bağlanır.
  function kreatif(k, alan, ayar, surum) {
    var kutu = el('div', 'nr-reklam nr-' + (k.tur || 'gorsel') + ' nr-bicim-' + alan.bicim);
    if (k.tema) kutu.classList.add('nr-tema-' + k.tema);
    var bag = function (a, adres) {
      var h = hedefAdres(k, alan.id, adres);
      if (!h) return a;
      a.href = h;
      a.target = '_blank';
      a.rel = 'sponsored noopener';
      a.addEventListener('click', function () { say('w_' + k.id, surum, 't'); say('z_' + alan.id, 'a', 't'); });
      return a;
    };
    var tur = k.tur || 'gorsel';
    if (tur === 'metin') {
      var a = bag(el('a', 'nr-metin-ic'));
      if (k.logo) { var lg = el('img', 'nr-logo'); lg.src = medya(k.logo); lg.alt = ''; lg.loading = 'lazy'; a.appendChild(lg); }
      var yazi = el('div', 'nr-yazi');
      if (k.reklamveren) yazi.appendChild(el('span', 'nr-marka', k.reklamveren));
      yazi.appendChild(el('strong', 'nr-baslik', k.baslik || k.ad || ''));
      if (k.metin) yazi.appendChild(el('span', 'nr-aciklama', k.metin));
      a.appendChild(yazi);
      if (k.dugme) a.appendChild(el('span', 'nr-dugme', k.dugme));
      kutu.appendChild(a);
    } else if (tur === 'slider' && k.slaytlar && k.slaytlar.length) {
      var ser = el('div', 'nr-slider');
      var noktalar = el('div', 'nr-noktalar');
      var basla;
      var slaytlar = k.slaytlar.map(function (s, i) {
        var sa = bag(el('a', 'nr-slayt' + (i ? '' : ' on')), s.baglanti);
        sa.appendChild(resim(k, s.gorsel, s.mobil, null, s.alt));
        ser.appendChild(sa);
        var nk = el('button', i ? '' : 'on');
        nk.type = 'button';
        nk.setAttribute('aria-label', String(i + 1));
        nk.addEventListener('click', function () { git(i); if (basla) basla(); }); // elle geçince süre baştan sayılır
        noktalar.appendChild(nk);
        return sa;
      });
      var cur = 0, dondur = slaytDondur(ser, slaytlar, noktalar);
      var git = function (i) { cur = (i + slaytlar.length) % slaytlar.length; dondur(cur); };
      if (slaytlar.length > 1) {
        var sure = Math.max(2, Number(k.sure) || 4) * 1000;
        // Fare üstündeyken durur, ayrılınca sürer.
        var zm = 0;
        basla = function () { clearInterval(zm); zm = setInterval(function () { if (!document.hidden) git(cur + 1); }, sure); };
        kutu.addEventListener('mouseenter', function () { clearInterval(zm); });
        kutu.addEventListener('mouseleave', basla);
        basla();
        ser.appendChild(noktalar);
      }
      ser.classList.add('nr-gecis-' + (k.gecis || 'kaydir'));
      kutu.appendChild(ser);
    } else if (tur === 'video' && k.video) {
      var va = bag(el('a', 'nr-video-ic'));
      var v = document.createElement('video');
      v.muted = true; v.autoplay = true; v.loop = k.tekrar !== false; v.playsInline = true;
      v.setAttribute('muted', ''); v.setAttribute('playsinline', '');
      v.preload = 'metadata';
      if (k.poster) v.poster = medya(k.poster);
      v.src = medya((cihaz === 'mobil' && k.videoMobil) || k.video);
      va.appendChild(k.videoYerlesim ? videoKutusu(k, v) : v);
      if (k.dugme) va.appendChild(el('span', 'nr-dugme nr-dugme-ust', k.dugme));
      kutu.appendChild(va);
      if (k.sesDugmesi) kutu.appendChild(sesDugmesi(v));
    } else {
      var ga = bag(el('a', 'nr-gorsel-ic'));
      var kaynak = surum === 'b' && k.gorselB ? k.gorselB : k.gorsel;
      ga.appendChild(resim(k, kaynak, k.mobilGorsel, k.geceGorsel, k.alt));
      if (k.dugme) ga.appendChild(el('span', 'nr-dugme nr-dugme-ust', k.dugme));
      kutu.appendChild(ga);
    }
    if (k.kod) {
      var kod = el('button', 'nr-kod', k.kod);
      kod.type = 'button';
      kod.title = 'Kopyala';
      kod.addEventListener('click', function (e) {
        e.preventDefault();
        try { navigator.clipboard.writeText(k.kod); kod.classList.add('kopyalandi'); setTimeout(function () { kod.classList.remove('kopyalandi'); }, 1500); } catch (er) {}
      });
      kutu.appendChild(kod);
    }
    kutu.appendChild(etiket(ayar));
    return kutu;
  }

  function davet(alan, ayar) {
    var a = el('a', 'nr-davet');
    a.href = (dil === 'tr' ? '/' : '/' + dil + '/') + 'reklam-ver.html?alan=' + encodeURIComponent(alan.id);
    var ic = el('span', 'nr-davet-ic');
    ic.appendChild(el('strong', '', (ayar.davetBaslik && dil === 'tr' && ayar.davetBaslik) || t('davetBaslik')));
    ic.appendChild(el('span', '', (ayar.davetMetin && dil === 'tr' && ayar.davetMetin) || t('davetMetin')));
    a.appendChild(ic);
    a.appendChild(el('span', 'nr-dugme', t('davetDugme')));
    var olcu = el('span', 'nr-olcu', BICIMLER[alan.bicim].olcu);
    a.appendChild(olcu);
    return a;
  }

  function google(alan, ayar, slot) {
    var yayinci = ayar.adsenseYayinci || 'ca-pub-1366926624731215';
    var ins = document.createElement('ins');
    ins.className = 'adsbygoogle nr-google';
    ins.style.display = 'block';
    ins.setAttribute('data-ad-client', yayinci);
    ins.setAttribute('data-ad-slot', slot);
    ins.setAttribute('data-ad-format', alan.bicim === 'serit' ? 'horizontal' : 'auto');
    ins.setAttribute('data-full-width-responsive', 'true');
    setTimeout(function () { try { (window.adsbygoogle = window.adsbygoogle || []).push({}); } catch (e) {} }, 0);
    return ins;
  }

  // Görülme: alanın en az yarısı 1 saniye ekranda kalınca bir kez sayılır.
  var gozcu = 'IntersectionObserver' in window ? new IntersectionObserver(function (girdiler) {
    girdiler.forEach(function (g) {
      var e = g.target;
      if (g.isIntersecting && g.intersectionRatio >= 0.5) {
        e._nrZ = setTimeout(function () {
          gozcu.unobserve(e);
          say('w_' + e._nrK, e._nrS, 'g');
          say('z_' + e._nrA, 'a', 'g');
          var c = oturum.g[e._nrK] = (oturum.g[e._nrK] || 0) + 1;
          oturumYaz();
          return c;
        }, 1000);
      } else clearTimeout(e._nrZ);
    });
  }, { threshold: [0, 0.5] }) : null;
  function izle(kutu, k, alan, surum) {
    kutu._nrK = k.id; kutu._nrA = alan.id; kutu._nrS = surum;
    if (gozcu) gozcu.observe(kutu);
  }

  function sec(adaylar, kullanilan) {
    if (!adaylar.length) return null;
    var enYuksek = Math.max.apply(null, adaylar.map(function (k) { return Number(k.oncelik) || 3; }));
    var grup = adaylar.filter(function (k) { return (Number(k.oncelik) || 3) === enYuksek; });
    var taze = grup.filter(function (k) { return !kullanilan[k.id]; });
    if (taze.length) grup = taze;
    var top = grup.reduce(function (s, k) { return s + Math.max(1, Number(k.agirlik) || 1); }, 0);
    var r = Math.random() * top;
    for (var i = 0; i < grup.length; i++) {
      r -= Math.max(1, Number(grup[i].agirlik) || 1);
      if (r < 0) return grup[i];
    }
    return grup[grup.length - 1];
  }

  function kapatDugmesi(kap, alanId) {
    var x = el('button', 'nr-kapat');
    x.type = 'button';
    x.setAttribute('aria-label', t('kapat'));
    x.innerHTML = '<svg viewBox="0 0 24 24" width="16" height="16" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/></svg>';
    x.addEventListener('click', function () {
      kap.classList.add('nr-gizle');
      oturum.k[alanId] = 1; oturumYaz();
      setTimeout(function () { kap.remove(); document.body.classList.remove('nr-yapiskan-var'); }, 300);
    });
    return x;
  }


  // ---- Ev reklamları: kendi diğer sitelerimiz ----
  // Sayfanın alt bandı boşsa (ücretli reklam yoksa) arada bir (varsayılan %35) bu iki siteden
  // biri gösterilir. Ücretli reklam her zaman önce gelir. Panelde Ayarlar'a
  // "evReklam": false yazılırsa kapanır, "evReklamOrani": 0–1 sıklığı değiştirir.
  var EV_REKLAMLARI = [
    { id: 'ev_cooktatlihayat', ev: true, durum: 'aktif', tur: 'metin', tema: 'altin', reklamveren: 'Çook Tatlı Hayat',
      logo: '/img/diger/cooktatlihayat_yazi.png', baglanti: 'https://www.cooktatlihayat.com/', utmKampanya: 'ev_cooktatlihayat',
      baslik: { tr: 'Hayatın kolay hali', en: 'Life made easy', de: 'Das Leben leicht gemacht', fr: 'La vie en plus simple', es: 'La vida, más fácil', it: 'La vita resa facile', pt: 'A vida mais fácil', ru: 'Жизнь — проще', ar: 'الحياة بسهولة', az: 'Həyatın asan halı', zh: '让生活更轻松', ja: 'もっと簡単な毎日', ko: '더 쉬운 일상', hi: 'ज़िंदगी आसान', id: 'Hidup jadi mudah' },
      metin: { tr: 'Güncel haberler, ekonomi, borsa, sinema, gezi rehberi ve yemek tarifleri tek yerde.', en: 'Latest news, economy, stock market, cinema, travel guide and recipes in one place.', de: 'Aktuelle Nachrichten, Wirtschaft, Börse, Kino, Reiseführer und Rezepte an einem Ort.', fr: 'Actualités, économie, bourse, cinéma, guide de voyage et recettes au même endroit.', es: 'Noticias, economía, bolsa, cine, guía de viajes y recetas en un solo lugar.', it: 'Notizie, economia, borsa, cinema, guida di viaggio e ricette in un unico posto.', pt: 'Notícias, economia, bolsa, cinema, guia de viagem e receitas num só lugar.', ru: 'Свежие новости, экономика, биржа, кино, путеводитель и рецепты в одном месте.', ar: 'آخر الأخبار والاقتصاد والبورصة والسينما ودليل السفر ووصفات الطعام في مكان واحد.', az: 'Son xəbərlər, iqtisadiyyat, birja, kino, səyahət bələdçisi və yemək reseptləri bir yerdə.', zh: '最新新闻、经济、股市、电影、旅行指南和美食菜谱，一站汇集。', ja: '最新ニュース、経済、株式、映画、旅行ガイド、料理レシピをひとつに。', ko: '최신 뉴스, 경제, 증시, 영화, 여행 가이드, 요리 레시피를 한곳에서.', hi: 'ताज़ा ख़बरें, अर्थव्यवस्था, शेयर बाज़ार, सिनेमा, यात्रा गाइड और व्यंजन विधियाँ एक ही जगह।', id: 'Berita terkini, ekonomi, bursa, sinema, panduan wisata, dan resep dalam satu tempat.' } },
    { id: 'ev_sepetmix', ev: true, durum: 'aktif', tur: 'metin', tema: 'acik', reklamveren: 'SepetMix',
      logo: '/img/diger/sepetmix_yazi.png', baglanti: 'https://www.sepetmix.com/', utmKampanya: 'ev_sepetmix',
      baslik: { tr: '200.000+ çeşit ürün', en: '200,000+ products', de: 'Über 200.000 Produkte', fr: 'Plus de 200 000 produits', es: 'Más de 200.000 productos', it: 'Oltre 200.000 prodotti', pt: 'Mais de 200.000 produtos', ru: 'Более 200 000 товаров', ar: 'أكثر من 200,000 منتج', az: '200.000+ çeşid məhsul', zh: '20 万余种商品', ja: '20万点以上の商品', ko: '20만 개 이상의 상품', hi: '2,00,000+ उत्पाद', id: '200.000+ produk' },
      metin: { tr: 'Aradığınız her şey, en uygun fiyatlarla güvenli alışverişte.', en: 'Everything you need, at the best prices, with safe shopping.', de: 'Alles, was Sie suchen, zu besten Preisen und sicher einkaufen.', fr: 'Tout ce que vous cherchez, aux meilleurs prix, en toute sécurité.', es: 'Todo lo que buscas, al mejor precio y con compra segura.', it: 'Tutto ciò che cerchi, ai prezzi migliori e in sicurezza.', pt: 'Tudo o que você procura, pelos melhores preços e com compra segura.', ru: 'Всё нужное по лучшим ценам и с безопасной покупкой.', ar: 'كل ما تبحث عنه بأفضل الأسعار وتسوق آمن.', az: 'Axtardığınız hər şey, ən uyğun qiymətlərlə təhlükəsiz alış-verişdə.', zh: '所需一切，超值价格，安全购物。', ja: '欲しいものが、お得な価格で安心のお買い物。', ko: '찾는 모든 것을 최저가로, 안전하게.', hi: 'आपकी ज़रूरत की हर चीज़, बेहतरीन दाम पर, सुरक्षित ख़रीदारी के साथ।', id: 'Semua yang Anda cari, harga terbaik, belanja aman.' } },
  ];
  var EV_METIN = {
    etiket: { tr: 'Sitelerimizden', en: 'Our other sites', de: 'Unsere Websites', fr: 'Nos autres sites', es: 'Nuestros sitios', it: 'I nostri siti', pt: 'Nossos sites', ru: 'Наши сайты', ar: 'مواقعنا الأخرى', az: 'Saytlarımızdan', zh: '我们的其他网站', ja: '姉妹サイト', ko: '자매 사이트', hi: 'हमारी अन्य साइटें', id: 'Situs kami lainnya' },
    dugme: { tr: 'Siteyi ziyaret et', en: 'Visit site', de: 'Website besuchen', fr: 'Visiter le site', es: 'Visitar sitio', it: 'Visita il sito', pt: 'Visitar site', ru: 'Перейти на сайт', ar: 'زيارة الموقع', az: 'Sayta keçin', zh: '访问网站', ja: 'サイトを見る', ko: '사이트 방문', hi: 'साइट देखें', id: 'Kunjungi situs' },
  };
  function evSec(ayar) {
    if (ayar.evReklam === false || MOD_DEMO || MOD_TASLAK) return null;
    var oran = ayar.evReklamOrani == null ? 0.35 : Number(ayar.evReklamOrani);
    if (!MOD_ALANLAR && !(Math.random() < oran)) return null;
    // Sırayla dönsün: bu oturumda en son gösterilmeyeni seç.
    var sira = (oturum.ev = ((oturum.ev || 0) + 1) % EV_REKLAMLARI.length);
    oturumYaz();
    var e = EV_REKLAMLARI[sira];
    var y = function (o) { return (o && (o[dil] || o.en)) || ''; };
    return { id: e.id, durum: e.durum, tur: e.tur, tema: e.tema, reklamveren: e.reklamveren, logo: e.logo, baglanti: e.baglanti,
      utmKampanya: e.utmKampanya, baslik: y(e.baslik), metin: y(e.metin), dugme: y(EV_METIN.dugme), ev: true };
  }

  function calistir(veri) {
    veri = veri || {};
    var ayar = veri.ayarlar || {};
    var alanAyar = veri.alanlar || {};
    var kampanyalar = (veri.kampanyalar || []).filter(function (k) { return k && k.id; });
    var ortam = { dil: dil, cihaz: cihaz };
    var konumlar = yerler();
    var kullanilan = {};
    var ozelAlanlar = ALANLAR.filter(function (a) { return a.sayfa === '*'; });
    var sayfaAlanlari = ALANLAR.filter(function (a) { return a.sayfa === sayfa && konumlar[a.id]; });
    // Panelde tanımsız ama sayfada elle açılmış yerler.
    Object.keys(konumlar).forEach(function (id) {
      if (!sayfaAlanlari.some(function (a) { return a.id === id; }) && !ALANLAR.some(function (a) { return a.id === id; })) {
        sayfaAlanlari.push({ id: id, sayfa: sayfa, konumAd: id, bicim: 'bant' });
      }
    });
    if (ayar.kapali && !MOD_ALANLAR) { Object.keys(konumlar).forEach(function (id) { if (konumlar[id].className === 'nr-bant') konumlar[id].remove(); }); return; }
    var herhangi = false;
    var evGosterildi = false;

    sayfaAlanlari.concat(ozelAlanlar).forEach(function (alan) {
      var aa = alanAyar[alan.id] || {};
      var yer = konumlar[alan.id];
      var acik = aa.acik !== false;
      if (alan.sayfa === '*' && oturum.k[alan.id] && !MOD_ALANLAR) return;
      if (alan.konum === 'kose' && cihaz === 'mobil') return; // telefonda köşe kutusu yok (ekranı kapatmasın)
      var adaylar = acik ? kampanyalar.filter(function (k) {
        if (!k.alanlar || k.alanlar.indexOf(alan.id) < 0) return false;
        if (!uygunMu(k, ortam)) return false;
        var sinir = Number(k.siklik) || 0;
        if (sinir && (oturum.g[k.id] || 0) >= sinir) return false;
        if (k.tur === 'gorsel' && !k.gorsel) return false;
        return true;
      }) : [];
      var k = sec(adaylar, kullanilan);
      var evAyar = ayar;
      if (!k && acik && alan.konum === 'alt' && !evGosterildi) {
        k = evSec(ayar);
        if (k) { evGosterildi = true; evAyar = Object.assign({}, ayar, { etiket: EV_METIN.etiket }); }
      }
      var bos = aa.bos || (VARSAYILAN_DAVET[alan.id] && !veri.alanlar ? 'davet' : (ayar.bosAlan || 'gizle'));
      if (alan.sayfa === '*' && bos === 'davet') bos = 'gizle';
      var icerik = null;
      if (k) {
        kullanilan[k.id] = 1;
        var surum = k.gorselB && k.tur === 'gorsel' ? (Math.random() < 0.5 ? 'a' : 'b') : 'a';
        icerik = kreatif(k, alan, evAyar, surum);
        if (k.ev) icerik.classList.add('nr-ev');
        izle(icerik, k, alan, surum);
      } else if (acik && bos === 'davet') {
        icerik = davet(alan, ayar);
      } else if (acik && bos === 'google' && aa.google && /^\d{6,20}$/.test(aa.google)) {
        icerik = google(alan, ayar, aa.google);
      }
      if (MOD_ALANLAR) {
        stil();
        var cer = el('div', 'nr-cerceve');
        cer.appendChild(el('span', 'nr-cerceve-ad', alan.id + ' · ' + (alan.konumAd || '') + ' · ' + BICIMLER[alan.bicim || 'bant'].olcu + (acik ? '' : ' · KAPALI')));
        if (icerik) cer.appendChild(icerik);
        icerik = cer;
      }
      if (!icerik) { if (yer && yer.className === 'nr-bant') yer.remove(); return; }
      stil();
      herhangi = true;
      if (alan.konum === 'yapiskan') {
        var y = el('div', 'nr-yapiskan');
        y.setAttribute('role', 'complementary');
        y.setAttribute('aria-label', t('reklam'));
        var yi = el('div', 'nr-yapiskan-ic');
        yi.appendChild(icerik);
        yi.appendChild(kapatDugmesi(y, alan.id));
        y.appendChild(yi);
        // Çerez kutusu açıksa şerit, kutu kapanınca çıkar (üst üste binmesin).
        var goster = function () {
          document.body.appendChild(y);
          document.body.classList.add('nr-yapiskan-var');
          requestAnimationFrame(function () { requestAnimationFrame(function () { y.classList.add('nr-acik'); }); });
        };
        var cerez = document.getElementById('cerez');
        if (cerez && !cerez.hidden && 'MutationObserver' in window) {
          var mo = new MutationObserver(function () { if (cerez.hidden) { mo.disconnect(); goster(); } });
          mo.observe(cerez, { attributes: true, attributeFilter: ['hidden'] });
        } else goster();
      } else if (alan.konum === 'kose') {
        var kk = el('div', 'nr-kose');
        kk.setAttribute('role', 'complementary');
        kk.setAttribute('aria-label', t('reklam'));
        kk.appendChild(icerik);
        kk.appendChild(kapatDugmesi(kk, alan.id));
        var gec = MOD_ALANLAR ? 0 : Math.max(0, Number(ayar.koseGecikme == null ? 8 : ayar.koseGecikme)) * 1000;
        setTimeout(function () {
          document.body.appendChild(kk);
          requestAnimationFrame(function () { kk.classList.add('nr-acik'); });
        }, gec);
      } else if (yer) {
        yer.innerHTML = '';
        var w = el('div', 'nr-wrap');
        w.appendChild(icerik);
        yer.appendChild(w);
      }
    });
    if (herhangi) html.classList.add('nr-reklam-var');
    // Alt bilgide "Reklam verin" bağlantısı yoksa ekle (Ayarlar'dan kapatılabilir). Menü üreticisi
    // (tool/site/menu.py) bağlantıyı Destek grubuna zaten koyar; ikincisi dipte tek başına kalırdı.
    if (ayar.altBilgiBaglanti !== false) {
      var nav = document.querySelector('footer nav');
      if (nav && !nav.querySelector('[data-reklam-ver], a[href*="reklam-ver"]')) {
        var a = el('a', '', t('davetDugme'));
        a.href = 'reklam-ver.html';
        a.setAttribute('data-reklam-ver', '');
        nav.appendChild(a);
      }
    }
  }

  function basla() {
    veriAl().then(calistir).then(function () {
      if (!MOD_ONIZLE) return;
      // Görseller geldikçe sayfa uzar: reklamın yerine birkaç kez kaydırılır.
      [100, 700, 1800].forEach(function (ms) { setTimeout(function () { var r = document.querySelector('.nr-bant .nr-reklam'); if (r) r.scrollIntoView({ block: 'center', behavior: 'instant' }); }, ms); });
    });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', basla); else basla();
})();
