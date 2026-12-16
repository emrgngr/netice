/* Netice web sitesi — kullanıcı yorumları (akan şerit + Tüm yorumlar sayfası + yorum formu).
 *
 * Yalnız GERÇEK yorumlar gösterilir:
 *   - App Store ve Google Play'deki yorumlar (yorumlar.yml her gün çeker, 15 dile çevirir),
 *   - sitedeki formdan gönderilen ve yönetim panelinde (Reklam yönetimi › Yorumlar) onaylanan yorumlar.
 * Liste: /yorumlar.json (_worker.js birleştirir). Yeterli sayıda yorum yoksa bölüm gizli kalır.
 *
 * Sayfadaki yer:  <section data-yorumlar="hepsi|netice|sinav|kolluk" hidden>…</section>
 *   "hepsi" ana sayfadır: üç uygulamanın yorumları, uygulama süzgeçleriyle.
 * Tüm yorumlar sayfası: <div data-yorum-liste></div>;  form: <form data-yorum-form>.
 * Metinler sayfadaki gizli <div class="yorum-metin"> içindedir (sitenin çevirisiyle 15 dile çevrilir).
 *
 * Önizleme: ?yorum-demo=1 → yorum-demo.json'daki ÖRNEK yorumlar, her kartta "ÖRNEK" etiketiyle.
 * Bu örnekler yalnız bu adres seçeneğiyle görünür; sitede asla gerçek yorum gibi gösterilmez.
 */
(function () {
  'use strict';
  var SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev';
  var ANAHTAR = 'netice-app-1';
  var demo = /[?&]yorum-demo=1/.test(location.search);
  var dil = (document.documentElement.lang || 'tr').slice(0, 2).toLowerCase();
  var UYG_SINIF = { netice: 'u-netice', sinav: 'u-sinav', kolluk: 'u-kolluk' };
  var HIZ = { yavas: 26, orta: 40, hizli: 60 }; // piksel / saniye

  function $(s, k) { return (k || document).querySelector(s); }
  function $$(s, k) { return Array.prototype.slice.call((k || document).querySelectorAll(s)); }
  function esc(s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }

  // Sayfadaki çevrilmiş metinler.
  var M = {};
  $$('.yorum-metin [data-k]').forEach(function (e) { if (!(e.dataset.k in M)) M[e.dataset.k] = e.textContent.trim(); });
  function m(k, yedek) { return M[k] || yedek || ''; }

  var ulkeAd = (function () {
    var dn = null;
    try { dn = new Intl.DisplayNames([dil], { type: 'region' }); } catch (e) { dn = null; }
    return function (k) { if (!k) return ''; try { return dn ? dn.of(k) : k; } catch (e) { return k; } };
  })();
  var dilAd = (function () {
    var dn = null;
    try { dn = new Intl.DisplayNames([dil], { type: 'language' }); } catch (e) { dn = null; }
    return function (k) { if (!k) return ''; try { return dn ? dn.of(k) : k; } catch (e) { return k; } };
  })();
  function tarihYaz(s) {
    if (!s) return '';
    try { return new Date(s + 'T12:00:00Z').toLocaleDateString(dil, { year: 'numeric', month: 'short' }); } catch (e) { return s; }
  }
  function yildizlar(n) {
    var s = '';
    for (var i = 1; i <= 5; i++) s += '<svg viewBox="0 0 20 20" aria-hidden="true" class="' + (i <= n ? 'dolu' : 'bos') + '"><path d="M10 1.6l2.6 5.3 5.8.8-4.2 4.1 1 5.8L10 14.9l-5.2 2.7 1-5.8L1.6 7.7l5.8-.8z"/></svg>';
    return '<span class="y-yildiz" role="img" aria-label="' + n + '/5">' + s + '</span>';
  }
  function kaynakYaz(y) {
    var k = y.kaynak === 'appstore' ? m('appstore', 'App Store') : y.kaynak === 'play' ? m('play', 'Google Play') : m('site', 'neticeoptik.com');
    return k + (y.ulke ? ' · ' + ulkeAd(y.ulke) : '');
  }
  function bayrak(k) {
    if (!/^[A-Z]{2}$/.test(k || '')) return '';
    return '<img class="y-bayrak" src="/img/bayrak/' + k.toLowerCase() + '.svg" alt="" width="20" height="15" loading="lazy" decoding="async" onerror="this.remove()">';
  }
  function ceviriVar(y) { return y.dil && y.dil !== dil; }
  function cevrilmis(y) { return y.c && y.c[dil]; }
  function googleCeviri(y) {
    return 'https://translate.google.com/?sl=auto&tl=' + encodeURIComponent(dil) + '&op=translate&text=' + encodeURIComponent((y.baslik ? y.baslik + '\n' : '') + y.metin);
  }

  function kart(y, uzun) {
    var adSatir = esc(y.ad || m('anonim', 'Kullanıcı'));
    var rol = y.rol && m('rol_' + y.rol) ? '<span class="y-rol">' + esc(m('rol_' + y.rol)) + '</span>' : '';
    var uygAd = m('u_' + y.uygulama, y.uygulama);
    var cevir = '';
    if (ceviriVar(y)) {
      cevir = cevrilmis(y)
        ? '<button type="button" class="y-cevir" data-cevir>' + esc(m('cevir', 'Çevir')) + '</button>'
        : '<a class="y-cevir" href="' + esc(googleCeviri(y)) + '" target="_blank" rel="noopener nofollow">' + esc(m('cevir', 'Çevir')) + '</a>';
    }
    return '<article class="y-kart' + (uzun ? ' uzun' : '') + '" data-id="' + esc(y.id) + '"' + (y.dil ? ' lang="' + esc(y.dil) + '"' : '') + '>' +
      (y.ornek ? '<span class="y-ornek">' + esc(m('ornek', 'ÖRNEK')) + '</span>' : '') +
      '<div class="y-ust">' + yildizlar(y.yildiz) + '<span class="y-uyg ' + (UYG_SINIF[y.uygulama] || '') + '">' + esc(uygAd) + '</span></div>' +
      '<div class="y-govde">' +
        (y.baslik ? '<h3 class="y-baslik" data-alan="baslik">' + esc(y.baslik) + '</h3>' : '') +
        '<p class="y-yazi" data-alan="metin">' + esc(y.metin) + '</p>' +
      '</div>' +
      (y.yanit && uzun ? '<div class="y-yanit"><b>' + esc(m('yanit', 'Netice ekibinin yanıtı')) + '</b><p>' + esc(y.yanit) + '</p></div>' : '') +
      '<div class="y-alt">' +
        '<div class="y-kim">' + bayrak(y.ulke) + '<div><b>' + adSatir + '</b>' + rol + '<span class="y-kaynak">' + esc(kaynakYaz(y)) + (y.tarih ? ' · ' + esc(tarihYaz(y.tarih)) : '') + '</span></div></div>' +
        '<div class="y-dugmeler">' + cevir + (uzun ? '' : '<button type="button" class="y-devam" data-devam>' + esc(m('devam', 'Devamını oku')) + '</button>') + '</div>' +
      '</div>' +
      '</article>';
  }

  // "Çevir" ↔ "Aslını göster"
  function cevirDegistir(el, y) {
    var c = cevrilmis(y);
    if (!c) return;
    var acik = el.classList.toggle('cevrildi');
    var b = $('[data-alan="baslik"]', el), t = $('[data-alan="metin"]', el), d = $('[data-cevir]', el);
    if (b) b.textContent = acik ? (c.baslik || y.baslik) : y.baslik;
    if (t) t.textContent = acik ? (c.metin || y.metin) : y.metin;
    el.setAttribute('lang', acik ? dil : (y.dil || ''));
    if (d) d.textContent = acik ? m('asil', 'Aslını göster') : m('cevir', 'Çevir');
    var not = $('.y-cevir-not', el);
    if (acik && !not) {
      var n = document.createElement('span');
      n.className = 'y-cevir-not';
      n.textContent = m('cevrildi', 'Otomatik çeviri') + (y.dil ? ' · ' + dilAd(y.dil) : '');
      $('.y-govde', el).appendChild(n);
    } else if (!acik && not) not.remove();
  }

  // Ayrıntı penceresi
  function pencere(y) {
    var d = document.createElement('div');
    d.className = 'y-pencere';
    d.setAttribute('role', 'dialog');
    d.setAttribute('aria-modal', 'true');
    d.innerHTML = '<div class="y-pencere-ic">' + kart(y, true) + '<button type="button" class="y-kapat" aria-label="' + esc(m('kapat', 'Kapat')) + '">×</button></div>';
    document.body.appendChild(d);
    document.documentElement.classList.add('y-kilit');
    var kapat = function () { d.remove(); document.documentElement.classList.remove('y-kilit'); document.removeEventListener('keydown', tus); };
    var tus = function (e) { if (e.key === 'Escape') kapat(); };
    document.addEventListener('keydown', tus);
    d.addEventListener('click', function (e) { if (e.target === d || e.target.closest('.y-kapat')) kapat(); });
    baglan(d);
    $('.y-kapat', d).focus();
  }

  var DIZIN = {};
  function baglan(kap) {
    kap.addEventListener('click', function (e) {
      var k = e.target.closest('.y-kart');
      if (!k) return;
      var y = DIZIN[k.dataset.id];
      if (!y) return;
      if (e.target.closest('[data-cevir]')) { e.preventDefault(); cevirDegistir(k, y); }
      else if (e.target.closest('[data-devam]')) pencere(y);
    });
  }

  // Ziyaretçinin dilindeki yorumlar önce; sonra öne çıkarılanlar ve en yeniler.
  function sirala(l) {
    return l.slice().sort(function (a, b) {
      var da = a.dil === dil ? 0 : 1, db = b.dil === dil ? 0 : 1;
      if (da !== db) return da - db;
      if ((b.one || 0) !== (a.one || 0)) return (b.one || 0) - (a.one || 0);
      return (b.tarih || '') > (a.tarih || '') ? 1 : (b.tarih || '') < (a.tarih || '') ? -1 : 0;
    });
  }

  function veriAl() {
    var url = demo ? '/yorum-demo.json' : '/yorumlar.json';
    return fetch(url, { cache: demo ? 'no-store' : 'default' }).then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (j) {
        var l = (j.yorumlar || []).filter(function (y) { return y && y.id && y.metin; });
        if (demo) l.forEach(function (y) { y.ornek = true; });
        l.forEach(function (y) { DIZIN[y.id] = y; });
        return { ayar: j.ayar || {}, yorumlar: l };
      })
      .catch(function () { return { ayar: {}, yorumlar: [] }; });
  }

  // ------------------------------------------------------------------ akan şerit
  function ozetCiz(kap, l) {
    if (!l.length) { kap.innerHTML = ''; return; }
    var ort = l.reduce(function (s, y) { return s + y.yildiz; }, 0) / l.length;
    var ulkeler = {};
    l.forEach(function (y) { if (y.ulke) ulkeler[y.ulke] = 1; });
    var nf = function (n, k) { try { return n.toLocaleString(dil, { maximumFractionDigits: k || 0, minimumFractionDigits: k || 0 }); } catch (e) { return String(n); } };
    var u = Object.keys(ulkeler);
    kap.innerHTML =
      '<div class="y-oz"><b>' + nf(ort, 1) + '</b>' + yildizlar(Math.round(ort)) + '<span>' + esc(m('ort', 'ortalama puan')) + '</span></div>' +
      '<div class="y-oz"><b>' + nf(l.length) + '</b><span>' + esc(m('yorum', 'yorum')) + '</span></div>' +
      (u.length ? '<div class="y-oz"><b>' + nf(u.length) + '</b><span class="y-bayraklar">' + u.slice(0, 8).map(bayrak).join('') + '</span><span>' + esc(m('ulke', 'ülke')) + '</span></div>' : '');
  }

  function seritCiz(bolum, l, ayar) {
    var kap = $('.yorum-serit', bolum);
    var sirali = sirala(l);
    var iki = sirali.length >= 10;
    var satirlar = iki ? [sirali.filter(function (_, i) { return i % 2 === 0; }), sirali.filter(function (_, i) { return i % 2 === 1; })] : [sirali];
    kap.innerHTML = satirlar.map(function (s, i) {
      var ic = s.map(function (y) { return kart(y); }).join('');
      return '<div class="y-satir' + (i ? ' ters' : '') + '"><div class="y-iz">' + ic + '<div class="y-kopya" aria-hidden="true">' + ic + '</div></div></div>';
    }).join('');
    $$('.y-kopya', kap).forEach(function (k) { $$('button, a', k).forEach(function (b) { b.tabIndex = -1; }); });
    var hiz = HIZ[ayar.hiz] || HIZ.orta;
    requestAnimationFrame(function () {
      $$('.y-iz', kap).forEach(function (iz) {
        var gen = iz.scrollWidth / 2;
        iz.style.setProperty('--y-sure', Math.max(20, gen / hiz).toFixed(1) + 's');
        // Bir satıra sığıyorsa kaydırmaya gerek yok.
        iz.parentNode.classList.toggle('durgun', gen <= kap.clientWidth);
      });
    });
  }

  // Şeridin altındaki açıklamaya gösterilen en düşük puanı ekler (şeffaflık).
  function esikYaz(kap, ayar) {
    var n = ayar.enAzYildiz || 4;
    if (!kap || n <= 1 || $('.y-esik', kap)) return;
    var s = document.createElement('span');
    s.className = 'y-esik';
    s.innerHTML = ' ' + esc(m('esik', 'Gösterilen en düşük puan:')) + ' ' + yildizlar(n) + ' (' + n + '/5)';
    kap.appendChild(s);
  }

  function seritKur(bolum, veri) {
    var tur = bolum.getAttribute('data-yorumlar') || 'hepsi';
    var enAz = demo ? 1 : (veri.ayar.enAz || 6);
    var hepsi = veri.yorumlar.filter(function (y) { return tur === 'hepsi' || y.uygulama === tur; });
    if (hepsi.length < enAz) { bolum.hidden = true; return; }
    bolum.hidden = false;
    if (demo) bolum.classList.add('y-demo');
    var secili = 'hepsi';
    var suz = $('.yorum-suzgec', bolum);
    function guncelle() {
      var l = secili === 'hepsi' ? hepsi : hepsi.filter(function (y) { return y.uygulama === secili; });
      ozetCiz($('.yorum-ozet', bolum), l);
      seritCiz(bolum, l, veri.ayar);
    }
    if (suz && tur === 'hepsi') {
      var var_ = {};
      hepsi.forEach(function (y) { var_[y.uygulama] = (var_[y.uygulama] || 0) + 1; });
      var secenek = [['hepsi', m('hepsi', 'Tümü'), hepsi.length]].concat(['netice', 'sinav', 'kolluk'].filter(function (u) { return var_[u]; }).map(function (u) { return [u, m('u_' + u, u), var_[u]]; }));
      if (secenek.length > 2) {
        suz.innerHTML = secenek.map(function (s) {
          return '<button type="button" data-u="' + s[0] + '" aria-pressed="' + (s[0] === secili) + '" class="' + (UYG_SINIF[s[0]] || '') + '">' + esc(s[1]) + '<span>' + s[2] + '</span></button>';
        }).join('');
        suz.addEventListener('click', function (e) {
          var b = e.target.closest('button[data-u]');
          if (!b) return;
          secili = b.dataset.u;
          $$('button', suz).forEach(function (x) { x.setAttribute('aria-pressed', String(x === b)); });
          guncelle();
        });
      } else suz.remove();
    } else if (suz) suz.remove();
    var dur = $('.yorum-dur', bolum);
    if (dur) {
      dur.addEventListener('click', function () {
        var d = bolum.classList.toggle('y-durdu');
        dur.setAttribute('aria-pressed', String(d));
        dur.textContent = d ? m('oynat', 'Oynat') : m('durdur', 'Durdur');
      });
    }
    baglan($('.yorum-serit', bolum));
    esikYaz($('.yorum-not', bolum), veri.ayar);
    guncelle();
    var z;
    var gen0 = window.innerWidth;
    // Telefonda kaydırırken adres çubuğu yüksekliği değiştirir: yalnız genişlik değişince yeniden çiz.
    window.addEventListener('resize', function () { if (window.innerWidth === gen0) return; gen0 = window.innerWidth; clearTimeout(z); z = setTimeout(guncelle, 250); });
  }

  // ------------------------------------------------------------------ tüm yorumlar sayfası
  function listeKur(kap, veri) {
    var l = sirala(veri.yorumlar);
    var S = { u: 'hepsi', k: 'hepsi', y: 0, d: false };
    var arac = $('.yl-arac', kap.parentNode) || document.createElement('div');
    var bos = $('.yl-bos', kap.parentNode);
    function ciz() {
      var x = l.filter(function (y) {
        return (S.u === 'hepsi' || y.uygulama === S.u) && (S.k === 'hepsi' || y.kaynak === S.k) && y.yildiz >= S.y && (!S.d || y.dil === dil);
      });
      kap.innerHTML = x.map(function (y) { return kart(y, true); }).join('');
      if (bos) bos.hidden = x.length > 0;
      var oz = $('.yl-ozet');
      if (oz) ozetCiz(oz, x);
    }
    if (demo) document.documentElement.classList.add('y-demo');
    // Hiç yorum yokken süzgeçler yerine açıklama ve "İlk yorumu yazın" gösterilir.
    var hic = $('.yl-hic', kap.parentNode);
    if (!l.length && hic) {
      hic.hidden = false;
      [arac, kap, bos, $('.yl-ozet', kap.parentNode), $('.yorum-not', kap.parentNode), $('.yl-suz-not', kap.parentNode)].forEach(function (e) { if (e) e.hidden = true; });
      return;
    }
    $$('[data-yl]', arac).forEach(function (s) {
      s.addEventListener('change', function () {
        var k = s.getAttribute('data-yl');
        S[k] = s.type === 'checkbox' ? s.checked : k === 'y' ? Number(s.value) : s.value;
        ciz();
      });
    });
    baglan(kap);
    esikYaz($('.yorum-not', kap.parentNode), veri.ayar);
    ciz();
  }

  // ------------------------------------------------------------------ form
  function formKur(f) {
    var ulke = $('[name="ulke"]', f);
    if (ulke && ulke.tagName === 'SELECT') {
      var kodlar = 'AD AE AF AG AL AM AO AR AT AU AZ BA BB BD BE BF BG BH BI BJ BN BO BR BS BT BW BY BZ CA CD CF CG CH CI CL CM CN CO CR CU CV CY CZ DE DJ DK DM DO DZ EC EE EG ER ES ET FI FJ FR GA GB GD GE GH GM GN GQ GR GT GW GY HK HN HR HT HU ID IE IL IN IQ IR IS IT JM JO JP KE KG KH KM KN KP KR KW KZ LA LB LC LI LK LR LS LT LU LV LY MA MC MD ME MG MK ML MM MN MO MR MT MU MV MW MX MY MZ NA NE NG NI NL NO NP NZ OM PA PE PG PH PK PL PS PT PY QA RO RS RU RW SA SB SC SD SE SG SI SK SL SM SN SO SR SS ST SV SY SZ TD TG TH TJ TL TM TN TO TR TT TW TZ UA UG US UY UZ VA VC VE VN VU WS XK YE ZA ZM ZW'.split(' ');
      var adlar = kodlar.map(function (k) { return [k, ulkeAd(k)]; }).sort(function (a, b) { return a[1].localeCompare(b[1], dil); });
      var tahmin = ((navigator.language || '').split('-')[1] || '').toUpperCase();
      var dilUlke = { tr: 'TR', de: 'DE', fr: 'FR', es: 'ES', it: 'IT', pt: 'BR', ru: 'RU', ar: 'SA', az: 'AZ', zh: 'CN', ja: 'JP', ko: 'KR', hi: 'IN', id: 'ID', en: 'US' };
      if (kodlar.indexOf(tahmin) < 0) tahmin = dilUlke[dil] || '';
      ulke.innerHTML = '<option value="">—</option>' + adlar.map(function (a) { return '<option value="' + a[0] + '"' + (a[0] === tahmin ? ' selected' : '') + '>' + esc(a[1]) + '</option>'; }).join('');
    }
    var uyg = new URLSearchParams(location.search).get('uygulama');
    if (uyg) { var r = $('[name="uygulama"][value="' + uyg + '"]', f); if (r) r.checked = true; }
    var metin = $('[name="metin"]', f), sayac = $('.yf-sayac', f);
    if (metin && sayac) metin.addEventListener('input', function () { sayac.textContent = metin.value.length + ' / 1000'; });
    f.addEventListener('submit', function (e) {
      e.preventDefault();
      var hata = $('.yf-hata', f), tamam = $('.yf-tamam', f.parentNode), btn = $('button[type="submit"]', f);
      hata.textContent = '';
      var fd = new FormData(f);
      var veri = {
        ad: fd.get('ad'), ulke: fd.get('ulke'), uygulama: fd.get('uygulama'), rol: fd.get('rol') || '',
        yildiz: Number(fd.get('yildiz')), baslik: fd.get('baslik') || '', metin: fd.get('metin'),
        dil: dil, izin: !!fd.get('izin'), web: fd.get('web') || '',
      };
      if (!veri.yildiz) { hata.textContent = m('h_stars_required', 'Lütfen yıldız verin.'); return; }
      if (!veri.izin) { hata.textContent = m('h_consent_required', 'Yayın iznini işaretleyin.'); return; }
      if (demo) { f.hidden = true; if (tamam) tamam.hidden = false; return; }
      btn.disabled = true;
      fetch(SAYAC + '/yorum', { method: 'POST', headers: { 'content-type': 'application/json', 'x-netice-app': ANAHTAR }, body: JSON.stringify(veri) })
        .then(function (r) { return r.json().catch(function () { return {}; }).then(function (j) { if (!r.ok) throw new Error(j.error || 'hata'); return j; }); })
        .then(function () { f.hidden = true; if (tamam) { tamam.hidden = false; tamam.scrollIntoView({ block: 'center', behavior: 'smooth' }); } })
        .catch(function (err) { hata.textContent = m('h_' + err.message, m('h_genel', 'Gönderilemedi. Lütfen biraz sonra yeniden deneyin.')); })
        .then(function () { btn.disabled = false; });
    });
  }

  var bolumler = $$('[data-yorumlar]');
  var liste = $('[data-yorum-liste]');
  $$('form[data-yorum-form]').forEach(formKur);
  if (!bolumler.length && !liste) return;
  veriAl().then(function (v) {
    bolumler.forEach(function (b) { seritKur(b, v); });
    if (liste) listeKur(liste, v);
  });
})();
