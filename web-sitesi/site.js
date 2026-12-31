// Netice web sitesi: mobil menü, e-posta kopyalama ve video sekmeleri.
(function () {
  // Premium menü: masaüstünde açılır paneller, dar ekranda (ya da menü sığmazsa) sağdan açılan çekmece.
  var kok = document.documentElement;
  var nav = document.querySelector('header.nav');
  var btn = document.querySelector('.menu-btn');
  var menu = document.querySelector('.menu');
  var navWrap = document.querySelector('.nav .wrap');
  var gruplar = [].slice.call(document.querySelectorAll('.m-grup'));
  var perde = null;
  if (nav && menu) { perde = document.createElement('div'); perde.className = 'm-perde'; nav.appendChild(perde); }
  function grupKapat(haric) {
    gruplar.forEach(function (g) { if (g !== haric) { g.classList.remove('acik'); var b = g.querySelector('.m-ac'); if (b) b.setAttribute('aria-expanded', 'false'); } });
  }
  function cekmeceKapat() {
    if (!menu) return;
    menu.classList.remove('open'); kok.classList.remove('menu-acik');
    if (btn) btn.setAttribute('aria-expanded', 'false');
  }
  // Panel ekran dışına taşmasın (sağdaki "Destek" gibi): yatayda kaydır.
  function hizala(g) {
    var p = g.querySelector('.m-panel'); if (!p || kok.classList.contains('nav-cekmece')) return;
    p.style.setProperty('--kay', '0px');
    var r = p.getBoundingClientRect(), bosluk = 12, kay = 0;
    if (r.right > window.innerWidth - bosluk) kay = window.innerWidth - bosluk - r.right;
    if (r.left + kay < bosluk) kay = bosluk - r.left;
    p.style.setProperty('--kay', Math.round(kay) + 'px');
  }
  function menuOlc() {
    if (!navWrap || !menu) return;
    if (nav) kok.style.setProperty('--nav-h', nav.getBoundingClientRect().height + 'px');
    // Dar ekranda (telefon) her zaman çekmece: sınıfı hiç kaldırma. Kaldırıp geri eklemek
    // kapalı çekmecenin kayarak görünmesine ve sayfanın kaymasına yol açıyordu (2026-12-16).
    if (window.innerWidth <= 1060) {
      kok.classList.add('nav-cekmece');
      if (nav) kok.style.setProperty('--nav-h', nav.getBoundingClientRect().height + 'px');
      return;
    }
    var onceki = kok.classList.contains('nav-cekmece');
    // Ölçüm sırasında geçiş efektleri çalışmasın (çekmece görünüp kaybolmasın).
    kok.classList.add('nav-olcum');
    kok.classList.remove('nav-cekmece');
    var dar = false;
    {
      // Masaüstü: uzun dillerde menü sığmıyorsa çekmeceye geç (logo hiç sıkışmasın).
      var sigmiyor = navWrap.scrollWidth > navWrap.clientWidth + 1;
      var logo = navWrap.querySelector('.brand img.logo');
      if (logo && logo.naturalWidth) {
        var dogal = logo.naturalWidth / logo.naturalHeight * logo.getBoundingClientRect().height;
        if (logo.getBoundingClientRect().width < dogal - 2) sigmiyor = true;
      }
      var son = navWrap.lastElementChild;
      if (son && son.getBoundingClientRect().right > window.innerWidth) sigmiyor = true;
      var ilk = menu.firstElementChild, cta = menu.lastElementChild;
      if (ilk && cta && Math.abs(ilk.getBoundingClientRect().top - cta.getBoundingClientRect().top) > 8) sigmiyor = true;
      dar = sigmiyor;
    }
    if (dar) kok.classList.add('nav-cekmece');
    else if (onceki) cekmeceKapat();
    if (nav) kok.style.setProperty('--nav-h', nav.getBoundingClientRect().height + 'px');
    requestAnimationFrame(function () { kok.classList.remove('nav-olcum'); });
  }
  menuOlc();
  // Telefonda adres çubuğu gizlenip açıldıkça yalnız yükseklik değişir: o zaman yeniden ölçme.
  var sonGen = window.innerWidth;
  window.addEventListener('resize', function () {
    if (window.innerWidth === sonGen) {
      if (nav && kok.classList.contains('nav-cekmece')) kok.style.setProperty('--nav-h', nav.getBoundingClientRect().height + 'px');
      return;
    }
    sonGen = window.innerWidth;
    menuOlc();
  });
  window.addEventListener('load', menuOlc);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(menuOlc);
  if (btn && menu) {
    btn.addEventListener('click', function () {
      var open = menu.classList.toggle('open');
      kok.classList.toggle('menu-acik', open);
      btn.setAttribute('aria-expanded', open ? 'true' : 'false');
      if (nav) kok.style.setProperty('--nav-h', nav.getBoundingClientRect().height + 'px');
    });
    menu.addEventListener('click', function (e) {
      if (e.target.closest('a') && kok.classList.contains('nav-cekmece')) cekmeceKapat();
    });
  }
  if (perde) perde.addEventListener('click', cekmeceKapat);
  gruplar.forEach(function (g) {
    var b = g.querySelector('.m-ac');
    if (!b) return;
    b.addEventListener('click', function () {
      if (kok.classList.contains('nav-cekmece')) return;
      var acik = !g.classList.contains('acik');
      grupKapat(g);
      g.classList.toggle('acik', acik);
      b.setAttribute('aria-expanded', acik ? 'true' : 'false');
      if (acik) hizala(g);
    });
    g.addEventListener('mouseenter', function () { hizala(g); });
  });
  document.addEventListener('click', function (e) { if (!e.target.closest('.m-grup')) grupKapat(); });
  document.addEventListener('keydown', function (e) {
    if (e.key !== 'Escape') return;
    var acikGrup = gruplar.filter(function (g) { return g.classList.contains('acik'); })[0];
    grupKapat();
    if (acikGrup) acikGrup.querySelector('.m-ac').focus();
    if (menu && menu.classList.contains('open')) { cekmeceKapat(); if (btn) btn.focus(); }
  });
  document.querySelectorAll('[data-copy]').forEach(function (b) {
    b.addEventListener('click', function () {
      var text = b.getAttribute('data-copy');
      var label = b.getAttribute('data-label') || 'Kopyala';
      var done = function () { b.textContent = b.getAttribute('data-ok') || 'Kopyalandı'; setTimeout(function () { b.textContent = label; }, 1800); };
      var select = function () {
        var code = b.parentElement.querySelector('code');
        if (!code) return;
        var r = document.createRange(); r.selectNodeContents(code);
        var s = window.getSelection(); s.removeAllRanges(); s.addRange(r);
        b.textContent = b.getAttribute('data-sel') || 'Seçildi, kopyalayın';
      };
      try {
        navigator.clipboard.writeText(text).then(done, select);
      } catch (e) { select(); }
    });
  });
  document.querySelectorAll('[data-video]').forEach(function (tab) {
    tab.addEventListener('click', function () {
      var key = tab.getAttribute('data-video');
      document.querySelectorAll('[data-video]').forEach(function (t) { t.setAttribute('aria-selected', t === tab ? 'true' : 'false'); });
      document.querySelectorAll('[data-video-panel]').forEach(function (v) {
        var on = v.getAttribute('data-video-panel') === key;
        v.hidden = !on;
        if (!on) v.pause();
      });
    });
  });
  // "Videoyu izle" bağlantısı ilgili video sekmesini de açar.
  document.querySelectorAll('[data-video-ac]').forEach(function (a) {
    a.addEventListener('click', function () {
      var t = document.querySelector('[data-video="' + a.getAttribute('data-video-ac') + '"]');
      if (t) t.click();
    });
  });
  // Neden Netice? süre hesaplayıcı: elle 1,5 dk, Netice ile 5 sn / kâğıt.
  var ogr = document.getElementById('c-ogr'), sinav = document.getElementById('c-sinav');
  if (ogr && sinav) {
    var fmt = function (n) { return Math.round(n).toLocaleString(document.documentElement.lang || 'tr'); };
    var calc = function () {
      var k = Math.max(0, +ogr.value || 0) * Math.max(0, +sinav.value || 0);
      var saat = k * (90 - 5) / 3600;
      document.getElementById('c-saat').textContent = fmt(saat);
      document.getElementById('c-gun').textContent = fmt(saat / 8);
      document.getElementById('c-kagit').textContent = fmt(k);
    };
    ogr.addEventListener('input', calc); sinav.addEventListener('input', calc); calc();
  }
  // Örnek raporlar: karta tıklayınca sayfa büyük açılır (tarayıcı desteklemiyorsa görsel ayrı açılır).
  var dlg = document.getElementById('buyut');
  if (dlg && typeof dlg.showModal === 'function') {
    var big = dlg.querySelector('img');
    document.querySelectorAll('[data-rapor]').forEach(function (a) {
      a.addEventListener('click', function (e) {
        e.preventDefault();
        var im = a.querySelector('img');
        big.src = a.getAttribute('href');
        big.alt = im ? im.alt : '';
        dlg.showModal();
      });
    });
    dlg.querySelector('.kapat').addEventListener('click', function () { dlg.close(); });
    dlg.addEventListener('click', function (e) { if (e.target === dlg) dlg.close(); });
  }
  // Paylaş: telefonda paylaşım menüsü (WhatsApp, e-posta…); yoksa bağlantı kopyalanır.
  document.querySelectorAll('[data-paylas]').forEach(function (b) {
    b.addEventListener('click', function () {
      var url = new URL(b.getAttribute('data-paylas'), location.href).href;
      var title = b.getAttribute('data-baslik') || document.title;
      var label = b.getAttribute('data-label') || b.textContent;
      var done = function () { b.textContent = b.getAttribute('data-ok') || label; setTimeout(function () { b.textContent = label; }, 1800); };
      if (navigator.share) {
        navigator.share({ title: title, url: url }).catch(function () {});
        return;
      }
      try {
        navigator.clipboard.writeText(url).then(done, function () { window.prompt('', url); });
      } catch (e) { window.prompt('', url); }
    });
  });
})();

// Bölümü tek başına yazdırma ya da PDF kaydetme (data-yazdir="<bölüm id>"): bölümün dışında kalanlar baskıda gizlenir.
(function () {
  document.querySelectorAll('[data-yazdir]').forEach(function (b) {
    b.addEventListener('click', function () {
      var hedef = document.getElementById(b.getAttribute('data-yazdir')), gizli = [];
      if (!hedef) return;
      for (var e = hedef; e && e !== document.body; e = e.parentElement) {
        Array.prototype.forEach.call(e.parentElement.children, function (k) {
          if (k !== e) { k.classList.add('baski-gizli'); gizli.push(k); }
        });
      }
      document.documentElement.classList.add('bolum-baski');
      var geri = function () {
        window.removeEventListener('afterprint', geri);
        document.documentElement.classList.remove('bolum-baski');
        gizli.forEach(function (k) { k.classList.remove('baski-gizli'); });
      };
      window.addEventListener('afterprint', geri);
      window.print();
    });
  });
})();

// Sosyal medya hesapları: Reklam yönetimi > Ayarlar'da girilen adresler (/sosyal.json).
(function () {
  var kutu = document.querySelector('[data-sosyal]');
  if (!kutu || !window.fetch) return;
  fetch('/sosyal.json').then(function (r) { return r.ok ? r.json() : {}; }).then(function (j) {
    // Simgeler her zaman görünür; adresi girilen hesap tıklanabilir olur.
    kutu.querySelectorAll('[data-sosyal-ag]').forEach(function (a) {
      var u = j && j[a.getAttribute('data-sosyal-ag')];
      if (typeof u === 'string' && /^https:\/\//.test(u)) { a.href = u; a.classList.add('acik'); }
    });
  }).catch(function () {});
})();

// Ölçüm: Google Analytics 4 (ziyaret, kanal, indirme tıklaması) ve Meta pikseli (reklam ölçümü).
// İkisi de ziyaretçi alttaki çerez kutusunda "Kabul et" demeden HİÇ yüklenmez (KVKK ve AB kuralları).
// Mağaza rozetine / indirme düğmesine tıklama: GA4'te "magaza_tiklama" (anahtar olay yapın), Meta'da "Lead".
// E-posta / WhatsApp tıklaması: GA4'te "iletisim", Meta'da "Contact". Video açma: GA4'te "video_izle".
// Kimlik boşsa o araç kapalıdır; ikisi de boşsa kutu görünmez.
(function () {
  var GA_OLCUM = 'G-XDLKK0RT3X';                    // Google Analytics 4 ölçüm kimliği (G-XXXXXXX); boşken kapalı
  var META_PIKSEL = '2096436494340054';   // Meta pikseli
  // Önizleme/deneme adreslerinden (pages.dev, localhost) Meta'ya olay gitmez; yalnız neticeoptik.com sayılır.
  if (!/(^|\.)neticeoptik\.com$/.test(location.hostname)) META_PIKSEL = '';
  var ANAHTAR = 'netice_cerez';           // 'evet' | 'hayir' (Analytics + Meta birlikte)
  var ESKI = 'netice_cerez_meta';         // yalnız Meta'yı soran eski kutu: yeni kapsam için yeniden sorulur
  var kutu = document.getElementById('cerez');
  if (!GA_OLCUM && !META_PIKSEL) return;
  // Sonuç sayfasının adresinde (# sonrası) şifreli öğrenci sonucu var: orada ölçüm asla çalışmaz.
  if (/\/sonuc(\.html)?$/.test(location.pathname)) return;
  var yuklendi = false;
  var yol = location.pathname.replace(/^\/[a-z]{2}\//, '/');
  function uygulamaOf(a) {
    var k = a.closest && a.closest('[data-uygulama]');
    if (k) return k.getAttribute('data-uygulama');
    if (/sinav/i.test(a.href)) return 'sinav';
    if (/kolluk/i.test(a.href)) return 'kolluk';
    return /netice/i.test(a.href) ? 'netice' : '';
  }
  function yukle() {
    if (yuklendi) return; yuklendi = true;
    if (GA_OLCUM) {
      var s = document.createElement('script'); s.async = true;
      s.src = 'https://www.googletagmanager.com/gtag/js?id=' + GA_OLCUM;
      document.head.appendChild(s);
      window.dataLayer = window.dataLayer || [];
      window.gtag = function () { window.dataLayer.push(arguments); };
      window.gtag('js', new Date());
      window.gtag('config', GA_OLCUM, { anonymize_ip: true, page_path: location.pathname });
    }
    if (META_PIKSEL) {
      /* Meta'nın resmî piksel yükleyicisi */
      !function(f,b,e,v,n,t,s){if(f.fbq)return;n=f.fbq=function(){n.callMethod?
      n.callMethod.apply(n,arguments):n.queue.push(arguments)};if(!f._fbq)f._fbq=n;
      n.push=n;n.loaded=!0;n.version='2.0';n.queue=[];t=b.createElement(e);t.async=!0;
      t.src=v;s=b.getElementsByTagName(e)[0];s.parentNode.insertBefore(t,s)}(window,
      document,'script','https://connect.facebook.net/en_US/fbevents.js');
      window.fbq('init', META_PIKSEL);
      window.fbq('track', 'PageView');
      if (/ozellikler|fiyatlar/.test(yol)) window.fbq('track', 'ViewContent', { content_name: 'Fiyatlar ve özellikler', content_category: 'netice' });
      else if (/sinav(\.html)?$/.test(yol)) window.fbq('track', 'ViewContent', { content_name: 'Netice Sınav', content_category: 'sinav' });
      else if (/kolluk/.test(yol)) window.fbq('track', 'ViewContent', { content_name: 'Netice Kolluk', content_category: 'kolluk' });
      else if (/indir/.test(yol)) window.fbq('track', 'ViewContent', { content_name: 'İndir', content_category: 'netice' });
      else if (/optik|rehber/.test(yol)) window.fbq('track', 'ViewContent', { content_name: yol, content_category: 'netice' });
    }
  }
  function magaza(h) {
    if (/apps\.apple\.com/.test(h)) return 'App Store';
    if (/play\.google\.com/.test(h)) return 'Google Play';
    if (/apps\.microsoft\.com|microsoft\.com\/store/.test(h)) return 'Microsoft Store';
    return '';
  }
  // Başka betikler (video, sabit indir çubuğu) olay göndermek için bunu kullanır.
  window.neticeOlay = function (ad, veri) {
    if (!yuklendi) return;
    if (window.gtag) window.gtag('event', ad, veri || {});
  };
  document.addEventListener('click', function (e) {
    if (!yuklendi) return;
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a) return;
    var h = a.href, m = magaza(h);
    var konum = a.closest('.indir-cubuk') ? 'sabit_cubuk' : a.closest('footer') ? 'altbilgi' : a.closest('.hero') ? 'ilk_ekran' : 'sayfa';
    if (m) {
      if (window.gtag) window.gtag('event', 'magaza_tiklama', { magaza: m, uygulama: uygulamaOf(a), konum: konum, sayfa: yol });
      if (window.fbq) window.fbq('track', 'Lead', { content_name: m });
    } else if (/^mailto:|wa\.me\//.test(h)) {
      if (window.gtag) window.gtag('event', 'iletisim', { yontem: /^mailto:/.test(h) ? 'e-posta' : 'whatsapp', sayfa: yol });
      if (window.fbq) window.fbq('track', 'Contact');
    } else if (/\/indir(\.html)?(#|$)/.test(a.pathname || '')) {
      if (window.gtag) window.gtag('event', 'indir_dugmesi', { konum: konum, sayfa: yol });
    }
  }, true);
  var secim = null;
  try { secim = localStorage.getItem(ANAHTAR); localStorage.removeItem(ESKI); } catch (e) {}
  if (secim === 'evet') yukle();
  function goster() { if (kutu) kutu.hidden = false; }
  if (!secim) goster();
  if (kutu) {
    var sakla = function (d) { try { localStorage.setItem(ANAHTAR, d); } catch (e) {} kutu.hidden = true; };
    var ok = kutu.querySelector('[data-cerez="evet"]'), no = kutu.querySelector('[data-cerez="hayir"]');
    if (ok) ok.addEventListener('click', function () { sakla('evet'); yukle(); });
    if (no) no.addEventListener('click', function () {
      sakla('hayir');
      if (yuklendi) location.reload(); // önceden kabul edilmişse bu sayfada da durdur
    });
  }
  document.querySelectorAll('[data-cerez-ayar]').forEach(function (b) {
    b.addEventListener('click', function (e) { e.preventDefault(); goster(); });
  });
})();

// Sabit "Ücretsiz indir" çubuğu (telefonda, ilk ekran geçilince) ve akıllı indirme bağlantısı:
// ziyaretçinin cihazına göre doğrudan doğru mağazayı açar (Android → Google Play, iPhone/iPad/Mac → App Store,
// Windows → Microsoft Store). Mağaza adresleri altbilgideki resmî rozetlerden okunur (tek kaynak: magazalar.py).
// [data-akilli-indir="netice|sinav|kolluk"] olan her bağlantı da aynı şekilde doğrudan mağazaya gider.
(function () {
  var ua = navigator.userAgent || '';
  var cihaz = /android/i.test(ua) ? 'android'
    : (/iphone|ipad|ipod/i.test(ua) || (/macintosh/i.test(ua) && navigator.maxTouchPoints > 1)) ? 'ios'
    : /windows/i.test(ua) ? 'windows' : /macintosh/i.test(ua) ? 'mac' : '';
  function adres(uyg) {
    if (!cihaz || !uyg) return '';
    var desen = { android: /play\.google\.com/, ios: /apps\.apple\.com/, mac: /apps\.apple\.com/, windows: /apps\.microsoft\.com/ }[cihaz];
    var ls = document.querySelectorAll('[data-uygulama="' + uyg + '"] a[href]');
    for (var i = 0; i < ls.length; i++) if (desen.test(ls[i].href)) return ls[i].href;
    return '';
  }
  document.querySelectorAll('[data-akilli-indir]').forEach(function (a) {
    var h = adres(a.getAttribute('data-akilli-indir'));
    if (h) { a.href = h; a.target = '_blank'; a.rel = 'noopener'; }
  });
  var cubuk = document.querySelector('.indir-cubuk');
  if (!cubuk) return;
  var yol = location.pathname.replace(/^\/[a-z]{2}\//, '/');
  var uyg = document.body.getAttribute('data-sayfa-uygulama') ||
    (/netice-kolluk/.test(yol) ? 'kolluk' : /\/sinav(\.html)?$/.test(yol) ? 'sinav' : /\/netice(\.html)?$|ozellikler|neden-netice|akademi|ornek-raporlar|optik|rehber/.test(yol) ? 'netice' : '');
  var a = cubuk.querySelector('a.ic-dugme');
  var h = adres(uyg);
  if (h && a) { a.href = h; a.target = '_blank'; a.rel = 'noopener'; a.setAttribute('data-uygulama-ad', uyg); }
  if (uyg) {
    var kart = document.querySelector('footer .f-' + uyg);
    var ad = kart && kart.querySelector('.f-uyg-ad b'), im = kart && kart.querySelector('.f-uyg-ad img');
    var yer = cubuk.querySelector('.ic-uyg');
    if (yer && ad) { yer.textContent = ad.textContent; }
    var gim = cubuk.querySelector('.ic-simge');
    if (gim && im) gim.src = im.getAttribute('src');
    cubuk.classList.add('ic-' + uyg);
  }
  // İlk ekran (hero) görünür durdukça çubuk gizli; cerez kutusu açıkken de gizli.
  var hero = document.querySelector('main .hero');
  var cerez = document.getElementById('cerez');
  var gecti = !hero;
  function guncelle() { cubuk.classList.toggle('gor', gecti && (!cerez || cerez.hidden)); }
  if (hero && 'IntersectionObserver' in window) {
    new IntersectionObserver(function (es) { gecti = !es[0].isIntersecting; guncelle(); }, { threshold: 0 }).observe(hero);
  } else gecti = true;
  if (cerez && 'MutationObserver' in window) new MutationObserver(guncelle).observe(cerez, { attributes: true, attributeFilter: ['hidden'] });
  cubuk.hidden = false;
  guncelle();
})();

// Kısa tanıtım videosu penceresi: [data-video-pencere] düğmesi <dialog id="video-pencere"> açar.
(function () {
  var dlg = document.getElementById('video-pencere');
  if (!dlg || !dlg.showModal) return;
  var v = dlg.querySelector('video');
  document.querySelectorAll('[data-video-pencere]').forEach(function (b) {
    b.addEventListener('click', function (e) {
      e.preventDefault();
      dlg.showModal();
      if (v) { try { v.currentTime = 0; v.play(); } catch (x) {} }
      if (window.neticeOlay) window.neticeOlay('video_izle', { video: 'tanitim_30sn' });
    });
  });
  function kapat() { if (v) v.pause(); if (dlg.open) dlg.close(); }
  var k = dlg.querySelector('.kapat'); if (k) k.addEventListener('click', kapat);
  dlg.addEventListener('click', function (e) { if (e.target === dlg) kapat(); });
  dlg.addEventListener('close', function () { if (v) v.pause(); });
})();

// Net hesaplayıcı (rehber-net-hesaplama.html): sınav türüne göre kaç yanlışın bir doğruyu götürdüğü.
(function () {
  var f = document.getElementById('net-hesap');
  if (!f) return;
  var tur = f.querySelector('[name=tur]'), d = f.querySelector('[name=dogru]'), y = f.querySelector('[name=yanlis]'), b = f.querySelector('[name=bos]');
  var cikti = f.querySelector('.nh-net'), kural = f.querySelector('.nh-kural'), kayip = f.querySelector('.nh-kayip');
  function sayi(i) { var n = parseInt(i.value, 10); return isNaN(n) || n < 0 ? 0 : n; }
  function hesap() {
    var k = parseInt(tur.value, 10); // 0 = yanlış doğruyu götürmez
    var D = sayi(d), Y = sayi(y);
    var net = k ? D - Y / k : D;
    var dil = document.documentElement.lang || 'tr';
    cikti.textContent = net.toLocaleString(dil, { minimumFractionDigits: 0, maximumFractionDigits: 2 });
    kural.textContent = tur.options[tur.selectedIndex].getAttribute('data-kural') || '';
    kayip.textContent = (k ? Y / k : 0).toLocaleString(dil, { maximumFractionDigits: 2 });
    var top = D + Y + sayi(b);
    var sn = f.querySelector('.nh-top'); if (sn) sn.textContent = top.toLocaleString(dil);
  }
  f.addEventListener('input', hesap); f.addEventListener('change', hesap);
  hesap();
})();

// Ekranlar sayfası: uygulama (Netice / Netice Sınav / Netice Kolluk), cihaz (telefon / bilgisayar) ve görünüm (gündüz / gece) seçimi,
// görsele dokununca büyük görünüm (önceki / sonraki, ok tuşları). Seçim adreste kalır (?urun=sinav&cihaz=pc&tema=gece).
(function () {
  var main = document.querySelector('[data-urun]') && document.querySelector('main');
  if (!main || !document.querySelector('.ek-grid')) return;
  var q = new URLSearchParams(location.search);
  var durum = { urun: q.get('urun') || 'netice', cihaz: q.get('cihaz') || 'tel', tema: q.get('tema') || 'gunduz' };
  var hashUrun = /^#(netice|sinav|kolluk)-/.exec(location.hash);
  if (hashUrun) durum.urun = hashUrun[1];
  function dosya(u) { return u.replace(/_(tel|pc)_(gunduz|gece)_/, '_' + durum.cihaz + '_' + durum.tema + '_'); }
  function uygula(kaydet) {
    main.setAttribute('data-ek-cihaz', durum.cihaz);
    ['urun', 'cihaz', 'tema'].forEach(function (k) {
      document.querySelectorAll('[data-' + k + ']').forEach(function (b) { b.setAttribute('aria-pressed', String(b.getAttribute('data-' + k) === durum[k])); });
    });
    document.querySelectorAll('[data-urun-panel]').forEach(function (p) { p.hidden = p.getAttribute('data-urun-panel') !== durum.urun; });
    document.querySelectorAll('.ek').forEach(function (f) {
      var var_ = (f.getAttribute('data-cihazlar') || '').split(' ').indexOf(durum.cihaz) >= 0;
      f.hidden = !var_;
      if (!var_) return;
      var a = f.querySelector('a'), im = f.querySelector('img');
      a.setAttribute('href', dosya(a.getAttribute('href')));
      im.setAttribute('src', dosya(im.getAttribute('src')));
      // O dilde bu ekran yoksa Türkçesi gösterilir (img/ekranlar/<dil>/ad.jpg → img/ekranlar/ad.jpg).
      im.onerror = function () {
        var t = im.getAttribute('src').replace(/img\/ekranlar\/[a-z]{2}\//, 'img/ekranlar/');
        if (t !== im.getAttribute('src')) { im.setAttribute('src', t); a.setAttribute('href', t); }
      };
      if (durum.cihaz === 'pc') { im.width = 1440; im.height = 900; } else { im.width = 540; im.height = 1169; }
    });
    if (kaydet && history.replaceState) {
      var p = new URLSearchParams(location.search);
      p.set('urun', durum.urun); p.set('cihaz', durum.cihaz); p.set('tema', durum.tema);
      history.replaceState(null, '', location.pathname + '?' + p.toString() + location.hash);
    }
  }
  ['urun', 'cihaz', 'tema'].forEach(function (k) {
    document.querySelectorAll('button[data-' + k + ']').forEach(function (b) {
      b.addEventListener('click', function () { durum[k] = b.getAttribute('data-' + k); uygula(true); });
    });
  });
  document.querySelectorAll('[data-urun-git]').forEach(function (a) {
    a.addEventListener('click', function () { durum.urun = a.getAttribute('data-urun-git'); uygula(true); });
  });
  uygula(false);
  if (location.hash) { var h = document.querySelector(location.hash); if (h) setTimeout(function () { h.scrollIntoView(); }, 60); }

  var dlg = document.getElementById('ek-buyut');
  if (!dlg || typeof dlg.showModal !== 'function') return;
  var big = dlg.querySelector('img'), bas = dlg.querySelector('.ek-yazi strong'), yazi = dlg.querySelector('.ek-yazi span');
  var liste = [], sira = 0;
  function goster(i) {
    sira = (i + liste.length) % liste.length;
    var f = liste[sira], im = f.querySelector('img');
    big.src = f.querySelector('a').getAttribute('href');
    big.alt = im.alt;
    bas.textContent = f.querySelector('figcaption strong').textContent;
    yazi.textContent = f.querySelector('figcaption span').textContent;
  }
  document.querySelectorAll('[data-ekran]').forEach(function (a) {
    a.addEventListener('click', function (e) {
      e.preventDefault();
      liste = Array.prototype.filter.call(document.querySelectorAll('.ek-urun:not([hidden]) .ek:not([hidden])'), function () { return true; });
      goster(liste.indexOf(a.parentNode));
      dlg.showModal();
    });
  });
  dlg.querySelector('.onceki').addEventListener('click', function () { goster(sira - 1); });
  dlg.querySelector('.sonraki').addEventListener('click', function () { goster(sira + 1); });
  dlg.querySelector('.kapat').addEventListener('click', function () { dlg.close(); });
  dlg.addEventListener('click', function (e) { if (e.target === dlg) dlg.close(); });
  dlg.addEventListener('keydown', function (e) {
    var rtl = document.documentElement.dir === 'rtl';
    if (e.key === 'ArrowRight') goster(sira + (rtl ? -1 : 1));
    if (e.key === 'ArrowLeft') goster(sira + (rtl ? 1 : -1));
  });
})();

// Sınav listelerinde arama (tool/site/sinav_listesi.py): yazdıkça eşleşmeyen sınavları gizler.
(function () {
  var sade = function (s) { return (s || '').toLocaleLowerCase('tr').normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/ı/g, 'i'); };
  document.querySelectorAll('[data-sinav-listesi]').forEach(function (kok) {
    var kutu = kok.querySelector('[data-sinav-ara]'); if (!kutu) return;
    var yok = kok.querySelector('.sl-yok');
    kok.querySelectorAll('.sl-daha').forEach(function (d) {
      var ilk = d.textContent;
      d.addEventListener('click', function () {
        var k = d.closest('.sl-kart'), acik = k.classList.toggle('kisa') === false;
        d.setAttribute('aria-expanded', acik ? 'true' : 'false');
        d.textContent = acik ? (d.getAttribute('data-label') || '−') : ilk;
      });
    });
    kutu.addEventListener('input', function () {
      var q = sade(kutu.value.trim()), toplam = 0;
      kok.classList.toggle('sl-araniyor', !!q);
      kok.querySelectorAll('.sl-bolum').forEach(function (b) {
        var bs = 0;
        b.querySelectorAll('.sl-kart').forEach(function (k) {
          var baslikUyar = q && sade(k.querySelector('h4').textContent).indexOf(q) >= 0, ks = 0;
          k.querySelectorAll('li').forEach(function (li) {
            var ok = !q || baslikUyar || sade(li.textContent).indexOf(q) >= 0;
            li.hidden = !ok; if (ok) ks++;
          });
          k.hidden = ks === 0; bs += ks;
        });
        b.hidden = bs === 0; toplam += bs;
      });
      if (yok) yok.hidden = toplam > 0;
    });
  });
})();

/* Altbilgi "Diğer sitelerimiz" slider'ları: havuzdan rastgele görseller, kendiliğinden geçiş (5 sn), noktalar,
   oklar, parmakla kaydırma (scroll-snap). Fare üstündeyken ve sekme gizliyken durur. */
(function () {
  var azHareket = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
  document.querySelectorAll('footer .ds-slider').forEach(function (sl) {
    var iz = sl.querySelector('.ds-iz');
    var slaytlar = iz ? iz.querySelectorAll('.ds-slayt') : [];
    // Görsel havuzu: her ziyarette içinden rastgele (slayt sayısı kadar) görsel seçilir.
    try {
      var havuz = JSON.parse(sl.getAttribute('data-havuz') || 'null');
      if (havuz && havuz.length > slaytlar.length) {
        for (var h = havuz.length - 1; h > 0; h--) {
          var r = Math.floor(Math.random() * (h + 1)), t = havuz[h]; havuz[h] = havuz[r]; havuz[r] = t;
        }
        slaytlar.forEach(function (s, k) {
          var img = s.querySelector('img');
          if (img) img.src = havuz[k][0];
          s.href = havuz[k][1];
        });
      }
    } catch (e) { /* havuz bozuksa sayfadaki ilk görseller kalır */ }
    var noktalar = sl.querySelectorAll('.ds-nokta');
    if (!iz || slaytlar.length < 2) return;
    var rtl = getComputedStyle(iz).direction === 'rtl';
    var simdiki = 0, dur = false, zaman = null;
    function git(i) {
      simdiki = (i + slaytlar.length) % slaytlar.length;
      iz.scrollTo({ left: (rtl ? -1 : 1) * simdiki * iz.clientWidth, behavior: azHareket ? 'auto' : 'smooth' });
      isaretle();
    }
    function isaretle() {
      noktalar.forEach(function (n, k) { n.classList.toggle('etkin', k === simdiki); n.setAttribute('aria-selected', k === simdiki); });
      slaytlar.forEach(function (s, k) { s.tabIndex = k === simdiki ? 0 : -1; });
    }
    var bekle = null;
    iz.addEventListener('scroll', function () {
      clearTimeout(bekle);
      bekle = setTimeout(function () {
        var i = Math.round(Math.abs(iz.scrollLeft) / iz.clientWidth);
        if (i !== simdiki && i < slaytlar.length) { simdiki = i; isaretle(); }
      }, 80);
    }, { passive: true });
    noktalar.forEach(function (n, k) { n.addEventListener('click', function () { git(k); yeniden(); }); });
    var geri = sl.querySelector('.ds-geri'), ileri = sl.querySelector('.ds-ileri');
    if (geri) geri.addEventListener('click', function () { git(simdiki - 1); yeniden(); });
    if (ileri) ileri.addEventListener('click', function () { git(simdiki + 1); yeniden(); });
    sl.addEventListener('mouseenter', function () { dur = true; });
    sl.addEventListener('mouseleave', function () { dur = false; });
    sl.addEventListener('focusin', function () { dur = true; });
    sl.addEventListener('focusout', function () { dur = false; });
    function yeniden() {
      clearInterval(zaman);
      if (azHareket) return;
      zaman = setInterval(function () { if (!dur && !document.hidden) git(simdiki + 1); }, 5000);
    }
    // Ekrana girince başlasın (altbilgi çoğu zaman görünmez).
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (e) {
        if (e[0].isIntersecting) yeniden(); else clearInterval(zaman);
      }).observe(sl);
    } else yeniden();
  });
})();

/* Kurum programları yardım sayfası: kılavuz ve soruların dili. Açılışta sayfanın dili (yoksa İngilizce),
   ?dil=xx ile doğrudan bağlantı verilebilir. */
(function () {
  var dugmeler = document.querySelectorAll('[data-yd-sec]');
  if (!dugmeler.length) return;
  function sec(dil) {
    dugmeler.forEach(function (b) { b.setAttribute('aria-pressed', String(b.getAttribute('data-yd-sec') === dil)); });
    document.querySelectorAll('[data-yd]').forEach(function (el) { el.hidden = el.getAttribute('data-yd') !== dil; });
    document.querySelectorAll('[data-yd][hidden] video').forEach(function (v) { v.pause(); });
  }
  function var_mi(dil) { return !!dil && !!document.querySelector('[data-yd-sec="' + dil.replace(/[^a-z]/g, '') + '"]'); }
  var istenen = new URLSearchParams(location.search).get('dil');
  var sayfa = document.documentElement.lang || 'tr';
  sec(var_mi(istenen) ? istenen : var_mi(sayfa) ? sayfa : 'en');
  dugmeler.forEach(function (b) {
    b.addEventListener('click', function () {
      var dil = b.getAttribute('data-yd-sec');
      sec(dil);
      try { history.replaceState(null, '', location.pathname + '?dil=' + dil + location.hash); } catch (x) { /* dosyadan açıldı */ }
    });
  });
  // Dil seçilince yükseklik değişir; bağlantıyla gelinen bölüme yeniden kaydır.
  if (location.hash) { var h = document.getElementById(location.hash.slice(1)); if (h) setTimeout(function () { h.scrollIntoView(); }, 60); }
})();
/* Kurum programları şeridi: açık olan program telefonda da görünsün. */
(function () { var a = document.querySelector('.ku-gecis a[aria-current]'), w = a && a.parentNode; if (w) w.scrollLeft = a.offsetLeft - (w.clientWidth - a.offsetWidth) / 2; })();

// Mağaza kampanya bağlantıları: reklamdan gelen ziyaretçi (adreste utm_campaign) bir mağaza düğmesine basınca
// bağlantıya hangi reklamdan geldiği eklenir. App Store Connect (ct, pt ile) ve Play Console (referrer) indirmeleri
// reklam reklam gösterir. Çerez ya da tarayıcı deposu kullanılmaz; etiket yalnız sitedeki iç bağlantılarla sayfadan
// sayfaya taşınır. Kişi bilgisi yoktur, bu yüzden çerez onayına bağlı değildir.
(function () {
  var APP_STORE_PT = '128460751';               // App Store Connect sağlayıcı kodu (pt); boşken Apple'a etiket eklenmez
  var ANAHTARLAR = ['utm_source', 'utm_medium', 'utm_campaign', 'utm_content'];
  var q = new URLSearchParams(location.search), etiket = {};
  ANAHTARLAR.forEach(function (k) { var v = q.get(k); if (v) etiket[k] = v.slice(0, 80); });
  if (!etiket.utm_campaign) return;
  var kampanya = etiket.utm_campaign.replace(/[^\w.-]/g, '_').slice(0, 40);
  function etiketle(a) {
    var u;
    try { u = new URL(a.href); } catch (e) { return; }
    if (u.hostname === 'apps.apple.com') {
      if (!APP_STORE_PT || !/\/id\d+/.test(u.pathname)) return;
      u.searchParams.set('pt', APP_STORE_PT); u.searchParams.set('ct', kampanya); u.searchParams.set('mt', '8');
    } else if (u.hostname === 'play.google.com' && u.pathname === '/store/apps/details') {
      var r = new URLSearchParams();
      ANAHTARLAR.forEach(function (k) { if (etiket[k]) r.set(k, etiket[k]); });
      u.searchParams.set('referrer', r.toString());
    } else if (u.origin === location.origin && !/\/(sonuc|yonetim\/)/.test(u.pathname)) {
      ANAHTARLAR.forEach(function (k) { if (etiket[k] && !u.searchParams.has(k)) u.searchParams.set(k, etiket[k]); });
    } else return;
    a.href = u.toString();
  }
  // Tıklama anında (ölçüm betiğinden önce) etiketlenir: sonradan eklenen düğmeler de kapsanır.
  ['mousedown', 'touchstart', 'keydown', 'click'].forEach(function (t) {
    document.addEventListener(t, function (e) {
      var a = e.target.closest && e.target.closest('a[href]');
      if (a && !a.hasAttribute('data-etiketli')) { etiketle(a); a.setAttribute('data-etiketli', ''); }
    }, { capture: true, passive: true });
  });
})();

// Reklam yönetimine geçiş: yalnız bu cihazda giriş yapılmışsa küçük bir düğme; giriş yoksa altbilgideki
// Netice logosuna 4 saniye içinde 5 dokunuş (uygulamalardaki gizli girişle aynı).
(function () {
  if (/\/yonetim\//.test(location.pathname) || window.top !== window) return;
  var ADRES = '/yonetim/merkez.html', girisli = false;
  try { girisli = !!(localStorage.getItem('netice_reklam_anahtar') || sessionStorage.getItem('netice_reklam_anahtar')); } catch (e) { /* depolama kapalı */ }
  if (girisli) {
    var a = document.createElement('a'); a.className = 'yonetim-gecis'; a.href = ADRES; a.textContent = 'Reklam yönetimi'; a.setAttribute('translate', 'no');
    document.body.appendChild(a);
  }
  var logo = document.querySelector('footer .f-marka-kol a.brand'), n = 0, ilk = 0, bekle;
  if (logo) logo.addEventListener('click', function (e) {
    var t = Date.now(), href = logo.href;
    e.preventDefault(); clearTimeout(bekle);
    if (t - ilk > 4000) { ilk = t; n = 0; }
    if (++n >= 5) { location.href = ADRES; return; }
    // Tek dokunuş her zamanki gibi ana sayfayı açar; ardından dokunuş gelirse sayılır.
    if (n === 1) bekle = setTimeout(function () { location.href = href; }, 600);
  });
})();
