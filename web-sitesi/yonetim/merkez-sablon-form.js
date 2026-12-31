/* Reklam Merkezi — "Şablondan hazırla" penceresi: şablon seç, yazıları ve fotoğrafları gir, kullan. */
window.MerkezSablonForm = function (M) {
  'use strict';
  var R = window.ReklamSablon, C = M.C, esc = M.esc, $ = M.$, $$ = M.$$;
  var GOR = ['16x9', '5x1', '4x5', '9x16'];
  /** mevcut: düzenlenen kaynak ({sablon, foto}) ya da null; bitince({sablon, foto}) çağrılır. */
  function ac(mevcut, bitince) {
    var kap = document.createElement('div'), d = mevcut ? JSON.parse(JSON.stringify(mevcut.sablon)) : null, foto = mevcut ? (mevcut.foto || []).slice() : [];
    kap.className = 'ry-modal rm-sablon'; kap.setAttribute('role', 'dialog'); kap.setAttribute('aria-modal', 'true'); kap.setAttribute('aria-label', 'Şablondan hazırla');
    document.body.appendChild(kap);
    function kapat() { document.removeEventListener('keydown', tus); kap.remove(); }
    function tus(e) { if (e.key === 'Escape') kapat(); }
    document.addEventListener('keydown', tus);
    function cerceve(baslik, alt, govde, dip) { kap.innerHTML = '<div class="ry-cekmece rm-cekmece"><div class="ry-cekmece-bas"><div><h2>' + baslik + '</h2><span class="ry-ipucu">' + alt + '</span></div><button class="ry-ikon" type="button" data-sk aria-label="Kapat">✕</button></div>' + govde + dip + '</div>'; $('[data-sk]', kap).onclick = kapat; }
    function galeri() {
      cerceve('Reklam türü seçin', 'E-ticaret sitelerinde kullanılan reklam türleri. Seçtiğiniz tür bütün ölçülerde ayrı ayrı dizilir.', '<div class="ry-form"><div class="rm-galeri">' + R.SABLONLAR.map(function (s) { return '<button type="button" data-tip="' + s.id + '"><canvas></canvas><b>' + s.ad + '</b><small>' + s.acik + '</small></button>'; }).join('') + '</div></div>', '<div class="ry-cekmece-alt"><span></span><button class="btn ghost" type="button" data-vaz>Vazgeç</button></div>');
      $('[data-vaz]', kap).onclick = kapat;
      R.yaziTipi().then(function () { $$('[data-tip]', kap).forEach(function (b) { var s = R.bul(b.dataset.tip); R.ciz($('canvas', b), { tip: s.id, tema: s.tema, v: Object.assign({}, s.ornek, s.id === 'yorum' ? { baslik: 'Çok hızlı geldi', imza: 'Örnek müşteri' } : {}) }, [], 480, 270); }); });
      $$('[data-tip]', kap).forEach(function (b) { b.onclick = function () { var s = R.bul(b.dataset.tip), eski = d; d = { tip: s.id, tema: s.tema, renk: '', v: Object.assign({}, s.ornek) }; if (eski) s.alanlar.forEach(function (a) { if (eski.v[a] && eski.v[a] !== R.bul(eski.tip).ornek[a]) d.v[a] = eski.v[a]; }); foto = foto.slice(0, s.foto[1]); form(); }; });
    }
    function form() {
      var s = R.bul(d.tip);
      cerceve(s.ad, s.acik, '<div class="ry-cekmece-govde"><div class="ry-form"><section class="ry-bolum"><button class="btn ghost" type="button" data-degis style="justify-self:start">‹ Başka tür seç</button>' +
        (s.foto[1] ? '<b>' + (s.fotoAd ? 'Görseller' : 'Fotoğraf' + (s.foto[0] ? '' : ' (isteğe bağlı)')) + '</b><div class="rm-fotolar" id="fotolar"></div>' : '') +
        '<div class="rm-alanlar">' + s.alanlar.map(function (a) { var A = R.ALAN[a]; return '<label>' + A[0] + '<input data-a="' + a + '" maxlength="' + A[1] + '" value="' + esc(d.v[a] || '') + '"></label>'; }).join('') + '</div>' +
        '<b>Renk</b><div class="rm-temalar">' + R.TEMALAR.map(function (t) { return '<button type="button" data-tema="' + t.id + '" aria-label="' + t.ad + '" title="' + t.ad + '" style="background:linear-gradient(135deg,' + t.a + ',' + t.b + ')"><i style="background:' + t.vurgu + '"></i></button>'; }).join('') + '<label class="rm-renk">Kendi rengim<input type="color" value="' + (d.renk || '#0F6B52') + '"></label></div>' +
        '</section></div><aside class="ry-onizleme"><h3>Önizleme</h3><div class="rm-olculer">' + GOR.map(function (o) { var u = C.OLCULER[o]; return '<div class="rm-olcu' + (u.boy > u.en ? ' dik' : '') + '"><div class="rm-olcu-bas">' + u.ad + '<span>' + u.en + '×' + u.boy + '</span></div><div class="rm-kutu" style="aspect-ratio:' + u.en + '/' + u.boy + '"><canvas data-o="' + o + '"></canvas></div></div>'; }).join('') + '</div></aside></div>',
        '<div class="ry-cekmece-alt"><span class="ry-ipucu" id="s-not"></span><div class="row"><button class="btn ghost" type="button" data-vaz>Vazgeç</button><button class="btn primary" type="button" data-kullan>Bu tasarımı kullan</button></div></div>');
      var zm;
      function ciz() { clearTimeout(zm); zm = setTimeout(function () { R.yaziTipi().then(function () { $$('canvas[data-o]', kap).forEach(function (t) { var u = C.OLCULER[t.dataset.o], o = Math.min(1, 720 / Math.max(u.en, u.boy)); R.ciz(t, d, foto.map(function (f) { return f && f.el; }), Math.round(u.en * o), Math.round(u.boy * o)); }); }); }, 60); }
      function temaCiz() { $$('[data-tema]', kap).forEach(function (b) { b.setAttribute('aria-pressed', String(!d.renk && b.dataset.tema === d.tema)); }); $('.rm-renk', kap).classList.toggle('secili', !!d.renk); }
      function fotoCiz() {
        var y = $('#fotolar', kap); if (!y) return;
        var n = Math.min(s.foto[1], Math.max(s.foto[0], s.fotoAd ? s.foto[1] : Math.min(s.foto[1], foto.filter(Boolean).length + 1))), h = '';
        for (var i = 0; i < n; i++) h += '<label class="rm-foto">' + (foto[i] && foto[i].el ? '<img src="' + esc(foto[i].el.src) + '" alt="">' : '<span>+</span>') + '<small>' + esc((s.fotoAd || [])[i] || (s.foto[1] > 1 ? (i + 1) + '. fotoğraf' : 'Fotoğraf seç')) + '</small><input type="file" accept="image/jpeg,image/png,image/webp" data-f="' + i + '" hidden>' + (foto[i] ? '<button type="button" data-fs="' + i + '">Kaldır</button>' : '') + '</label>';
        y.innerHTML = h;
        $$('[data-f]', y).forEach(function (g) { g.onchange = function () { if (!g.files[0]) return; M.fotoHazirla(g.files[0]).then(function (f) { foto[+g.dataset.f] = f; fotoCiz(); ciz(); }).catch(function (e) { M.bildir(e.message, true); }); }; });
        $$('[data-fs]', y).forEach(function (b) { b.onclick = function (e) { e.preventDefault(); if (s.fotoAd) foto[+b.dataset.fs] = null; else foto.splice(+b.dataset.fs, 1); fotoCiz(); ciz(); }; });
      }
      $$('[data-a]', kap).forEach(function (g) { g.oninput = function () { d.v[g.dataset.a] = g.value.trim(); ciz(); }; });
      $$('[data-tema]', kap).forEach(function (b) { b.onclick = function () { d.tema = b.dataset.tema; d.renk = ''; temaCiz(); ciz(); }; });
      $('.rm-renk input', kap).oninput = function (e) { d.renk = e.target.value; temaCiz(); ciz(); };
      $('[data-degis]', kap).onclick = galeri; $('[data-vaz]', kap).onclick = kapat;
      $('[data-kullan]', kap).onclick = function () {
        if (foto.filter(Boolean).length < s.foto[0]) return M.bildir(s.foto[0] > 1 ? 'En az ' + s.foto[0] + ' görsel seçin.' : (s.fotoAd ? s.fotoAd[0] : 'Fotoğraf') + ' seçin.', true);
        if (!d.v.baslik && !d.v.oran) return M.bildir('Başlık yazın.', true);
        kapat(); bitince({ sablon: d, foto: foto });
      };
      Promise.all(foto.map(function (f) { return f && !f.el ? M.fotoAc(f) : f; })).then(function () { fotoCiz(); ciz(); }).catch(function (e) { M.bildir(e.message, true); });
      temaCiz();
    }
    if (d) form(); else galeri();
  }
  return { ac: ac };
};
