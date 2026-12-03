// Netice web sitesi: mobil menü, e-posta kopyalama ve video sekmeleri.
(function () {
  var btn = document.querySelector('.menu-btn');
  var menu = document.querySelector('.menu');
  // Masaüstünde menü (özellikle çevrilmiş dillerde) tek satıra sığmıyorsa iki satıra geç; logo hiç sıkışmasın.
  var navWrap = document.querySelector('.nav .wrap');
  function menuOlc() {
    if (!navWrap || !menu) return;
    var kok = document.documentElement;
    kok.classList.remove('nav-dar', 'nav-sik', 'nav-acilir');
    if (window.innerWidth <= 820) return; // telefonda zaten açılır menü
    var sigmiyor = navWrap.scrollWidth > navWrap.clientWidth + 1;
    var logo = navWrap.querySelector('.brand img.logo');
    if (logo && logo.naturalWidth) {
      var dogal = logo.naturalWidth / logo.naturalHeight * logo.getBoundingClientRect().height;
      if (logo.getBoundingClientRect().width < dogal - 2) sigmiyor = true;
    }
    var son = menu.lastElementChild, dil = navWrap.lastElementChild;
    if (son && son.getBoundingClientRect().right > navWrap.getBoundingClientRect().right + 1) sigmiyor = true;
    if (dil && dil !== menu && dil.getBoundingClientRect().right > window.innerWidth) sigmiyor = true;
    if (!sigmiyor) return;
    // İki satır: altta bütün menü. Menü satırı da kırılırsa önce sıkılaştır, yine sığmazsa açılır menü.
    kok.classList.add('nav-dar');
    var tekSatir = function () {
      var ilk = menu.firstElementChild, son2 = menu.lastElementChild;
      return !ilk || Math.abs(ilk.getBoundingClientRect().top - son2.getBoundingClientRect().top) < 8;
    };
    if (tekSatir()) return;
    kok.classList.add('nav-sik');
    if (tekSatir()) return;
    kok.classList.remove('nav-dar', 'nav-sik');
    kok.classList.add('nav-acilir');
  }
  menuOlc();
  window.addEventListener('resize', menuOlc);
  window.addEventListener('load', menuOlc);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(menuOlc);
  if (btn && menu) {
    btn.addEventListener('click', function () {
      var open = menu.classList.toggle('open');
      btn.setAttribute('aria-expanded', open ? 'true' : 'false');
    });
  }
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
