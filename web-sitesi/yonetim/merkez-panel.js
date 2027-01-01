/* Reklam Merkezi — özet sayfaları: genel bakış, reklam yerleri, takvim, raporlar ve Excel çıktısı. */
window.MerkezPanel = function (M) {
  'use strict';
  var C = M.C, S = M.S, esc = M.esc, sayi = M.sayi, $ = M.$, $$ = M.$$, yuzde = M.yuzde;
  var GUN = 864e5, AYLAR = 'Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık'.split('|');
  function gunFarki(a, b) { return Math.round((Date.parse(b) - Date.parse(a)) / GUN); }
  function kampanyalar() { return S.merkez.kampanyalar || []; }
  function eskiler() { var l = []; M.PROJELER.forEach(function (p) { (M.projeKayitlari(p) || []).forEach(function (r) { if (!r.merkez) l.push({ p: p, r: r }); }); }); return l; }

  // ---------- Sayılar ----------
  /** Sayaç kaydının seçili dönemdeki toplamı. */
  function kayitToplami(o, tut) {
    var x = { g: 0, t: 0 };
    Object.keys((o || {}).gunluk || {}).forEach(function (d) { if (tut(d)) { x.g += o.gunluk[d].g; x.t += o.gunluk[d].t; } });
    return x;
  }
  /** Bütün reklamların seçili dönemdeki satırları: {ad, projeler, g, t, k | p+r}. g null: o sayı buraya gelmiyor. */
  function satirlar(tut) {
    var l = kampanyalar().map(function (k) {
      var r = M.rapor(k, tut).projeler, x = { ad: k.ad, k: k, projeler: [], pay: r, g: 0, t: 0 }, bilinen = false;
      M.PROJELER.forEach(function (p) { if (!(k.hedefler[p.id] || []).length) return; x.projeler.push(p); if (r[p.id]) bilinen = true; });
      M.PROJELER.forEach(function (p) { if (r[p.id]) { x.g += r[p.id].g; x.t += r[p.id].t; } });
      if (!bilinen && !x.g) x.g = x.t = null;
      return x;
    });
    eskiler().forEach(function (e) {
      var d = e.p.tip === 'cook' || e.p.tip === 'sepetmix' ? null : kayitToplami(S.ozet[(e.p.tip === 'site' ? 'w_' : '') + e.r.id], tut), pay = {};
      pay[e.p.id] = d;
      l.push({ ad: e.r.ad, projeler: [e.p], p: e.p, r: e.r, pay: pay, g: d && d.g, t: d && d.t });
    });
    return l;
  }
  /** Proje proje toplam. null: o proje dönem dönem sayı vermiyor. */
  function projeToplam(l) {
    var t = {};
    M.PROJELER.forEach(function (p) { t[p.id] = p.tip === 'sepetmix' || p.tip === 'cook' ? null : { g: 0, t: 0 }; });
    l.forEach(function (x) { Object.keys(x.pay).forEach(function (p) { if (t[p] && x.pay[p]) { t[p].g += x.pay[p].g; t[p].t += x.pay[p].t; } }); });
    return t;
  }
  /** Birden çok uygulamada aynı kimlikle duran eski reklamlar: sayaç bunların sayısını uygulamalara ayıramaz. */
  function ortakSayisi() {
    var v = {}; eskiler().forEach(function (e) { if (e.p.tip === 'uygulama') v[e.r.id] = (v[e.r.id] || 0) + 1; });
    return Object.keys(v).filter(function (id) { return v[id] > 1; }).length;
  }
  /** Çook'un son 30 günlük toplamı (panelindeki bütün reklamlar); giriş yoksa null. */
  function cookToplam() {
    if (!S.izin.cook) return null;
    var c = { g: 0, t: 0 }; Object.keys(S.cookOzet).forEach(function (id) { var o = S.cookOzet[id]; c.g += o.a.gor + o.b.gor; c.t += o.a.tik + o.b.tik; }); return c;
  }
  /** Gün gün toplam: Netice uygulamaları ve site (Çook ve SepetMix günlük sayı vermez). */
  function gunluk() {
    var g = {}, var_ = {};
    var ekle = function (l) { Object.keys(l || {}).forEach(function (d) { var x = g[d] = g[d] || { g: 0, t: 0 }; x.g += l[d].g; x.t += l[d].t; }); };
    kampanyalar().forEach(function (k) { ekle(M.rapor(k).gun); });
    eskiler().forEach(function (e) { var id = (e.p.tip === 'site' ? 'w_' : '') + e.r.id; if (e.p.tip === 'cook' || e.p.tip === 'sepetmix' || var_[id]) return; var_[id] = 1; ekle((S.ozet[id] || {}).gunluk); });
    return g;
  }

  // ---------- Genel bakış ----------
  function uyarilar() {
    var l = [], bugun = M.bugun();
    kampanyalar().forEach(function (k) {
      M.PROJELER.forEach(function (p) { var s = (k.sonuc || {})[p.id]; if (s && !s.ok) l.push({ on: 0, ad: k.ad, not: p.ad + ': ' + (s.hata || 'yayınlanamadı'), dugme: 'Yeniden dene', is: function () { M.yenidenDene(k); } }); });
      if (k.aktif && k.bitis && k.bitis >= bugun && gunFarki(bugun, k.bitis) <= 3) { var g = gunFarki(bugun, k.bitis); l.push({ on: 1, ad: k.ad, not: g ? g + ' gün sonra bitiyor' : 'Bugün bitiyor', dugme: 'Süreyi uzat', is: function () { M.duzenleyici(k); } }); }
    });
    M.PROJELER.forEach(function (p) { if (S.izin[p.id] === false) l.push({ on: 1, ad: p.ad, not: 'Bağlantı gerekli. Bağlanana kadar bu projeye reklam gitmez.', dugme: 'Bağla', is: function () { var e = $('[data-kart="' + p.id + '"]'); if (e) e.scrollIntoView({ behavior: 'smooth', block: 'center' }); } }); });
    var b = M.yeniBasvuru(); if (b) l.push({ on: 2, ad: b + ' yeni reklam başvurusu', not: 'Yanıt bekliyor', dugme: 'Gör', is: function () { M.sekmeAc('verenler'); } });
    return l.sort(function (a, c) { return a.on - c.on; });
  }
  function genel(kap) {
    var d = M.donem(), acik = 0, bugun = M.bugun();
    kampanyalar().forEach(function (k) { if (C.durum(k, bugun)[0] === 'yayinda') acik++; });
    eskiler().forEach(function (e) { if (e.r.aktif && !(e.r.bitis && e.r.bitis < bugun)) acik++; });
    var u = uyarilar(), g = gunluk(), iyi = satirlar(d.tut).filter(function (x) { return x.g; }).sort(function (a, b) { return b.g - a.g; }).slice(0, 5);
    kap.innerHTML = '<div class="rm-yayinda"><b>' + sayi(acik) + '</b> reklam şu anda yayında</div>' + M.donemKartlari(g) + M.donemToplami(g) +
      '<div class="rm-iki"><section class="ry-kart">' + M.grafik(g, 'g', 'görülme') + '</section><section class="ry-kart">' + M.grafik(g, 't', 'tıklama') + '</section></div><p class="ry-ipucu">' + M.DONEM_NOTU + '</p>' +
      '<div class="rm-iki"><section class="ry-kart"><h2 class="rm-h2">İlgilenmeniz gerekenler</h2>' + (u.length ? '<ul class="rm-liste">' + u.slice(0, 8).map(function (x, i) { return '<li><div><b>' + esc(x.ad) + '</b><small>' + esc(x.not) + '</small></div><button class="btn ghost" type="button" data-uyari="' + i + '">' + x.dugme + '</button></li>'; }).join('') + '</ul>' + (u.length > 8 ? '<span class="ry-ipucu">ve ' + (u.length - 8) + ' tane daha</span>' : '') : '<p class="ry-ipucu">Her şey yolunda.</p>') + '</section>' +
      '<section class="ry-kart"><h2 class="rm-h2">En çok görülen reklamlar</h2><span class="ry-ipucu">' + d.aralik + '</span>' + (iyi.length ? '<ul class="rm-liste">' + iyi.map(function (x, i) { return '<li><div><button class="rm-bag" type="button" data-iyi="' + i + '">' + esc(x.ad) + '</button><small>' + x.projeler.map(function (p) { return esc(p.ad); }).join(', ') + '</small></div><span class="rm-sayi2"><b>' + sayi(x.g) + '</b><small>' + yuzde(x.t, x.g) + ' tıklama</small></span></li>'; }).join('') + '</ul>' : '<p class="ry-ipucu">Bu dönemde sayı gelmedi.</p>') + '</section></div>';
    M.donemBagla(kap, M.ciz);
    $$('[data-uyari]', kap).forEach(function (b) { b.onclick = function () { u[+b.dataset.uyari].is(); }; });
    $$('[data-iyi]', kap).forEach(function (b) { b.onclick = function () { ac(iyi[+b.dataset.iyi]); }; });
  }
  function ac(x) { if (x.k) M.onizle.kampanya(x.k); else M.onizle.eski(x.p, x.r); }

  // ---------- Reklam yerleri ----------
  var yerSuz = { proje: 'netice', durum: '', ara: '' };
  function yerler(kap) {
    var p = M.proje(yerSuz.proje), bugun = M.bugun(), dolu = {};
    (M.projeKayitlari(p) || []).forEach(function (r) { if (r.aktif && !(r.bitis && r.bitis < bugun)) r.alanlar.forEach(function (a) { (dolu[a] = dolu[a] || []).push(r); }); });
    var say = p.alanlar.filter(function (a) { return dolu[a.id]; }).length;
    kap.innerHTML = '<div class="ry-suzgec">' + M.PROJELER.map(function (x) { return '<button class="ry-cip rm-logolu" type="button" data-yp="' + x.id + '" aria-pressed="' + (x.id === p.id) + '">' + M.nisan(x) + esc(x.ad) + '<span class="n">' + x.alanlar.length + '</span></button>'; }).join('') + '</div>' +
      '<div class="ry-kart"><div class="rm-arac"><input type="search" id="yer-ara" placeholder="Yer ara" aria-label="Yer ara" value="' + esc(yerSuz.ara) + '"><div class="ry-suzgec">' + [['', 'Hepsi', p.alanlar.length], ['dolu', 'Dolu', say], ['bos', 'Boş', p.alanlar.length - say]].map(function (x) { return '<button class="ry-cip" type="button" data-yd="' + x[0] + '" aria-pressed="' + (yerSuz.durum === x[0]) + '">' + x[1] + '<span class="n">' + x[2] + '</span></button>'; }).join('') + '</div></div>' +
      '<div class="ry-doluluk"><div class="ry-doluluk-cubuk"><i style="width:' + 100 * say / p.alanlar.length + '%"></i></div><span>' + p.alanlar.length + ' yerin ' + say + ' tanesinde reklam var.</span></div><div class="ry-suzgec yr-suz"><span>Orana göre:</span>' + [['', 'Hepsi', p.alanlar.length]].concat(Object.keys(C.OLCULER).map(function (o) { return [o, C.oranYazi(o), p.alanlar.filter(function (a) { return a.olcu === o; }).length]; }).filter(function (x) { return x[2]; })).map(function (x) { return '<button class="ry-cip" type="button" data-yo="' + x[0] + '" aria-pressed="' + ((yerSuz.olcu || '') === x[0]) + '">' + x[1] + '<span class="n">' + x[2] + '</span></button>'; }).join('') + '</div><div id="yer-liste" class="rm-yerlistesi"></div></div>';
    function liste() {
      var ara = yerSuz.ara.toLocaleLowerCase('tr');
      var l = p.alanlar.filter(function (a) { return (!yerSuz.olcu || a.olcu === yerSuz.olcu) && (!yerSuz.durum || !!dolu[a.id] === (yerSuz.durum === 'dolu')) && (!ara || (a.ad + ' ' + a.aciklama).toLocaleLowerCase('tr').indexOf(ara) >= 0); });
      $('#yer-liste', kap).innerHTML = l.length ? l.map(function (a) {
        var d = dolu[a.id] || [], ekran = window.YerResim.ekranlar(p.id, a.id);
        var resim = '<span class="yr-sahne">' + (ekran || (p.tip === 'sepetmix' ? '' : M.nisan(p))) + '</span>';
        return '<article class="rm-yerkart" data-alan="' + esc(a.id) + '"><button type="button" class="rm-minik-dugme" data-yer-on aria-label="' + esc(a.ad) + ' önizlemesi">' + resim + '</button><div class="rm-yerbilgi"><b>' + esc(a.ad) + '</b><small>' + esc(a.aciklama || '') + '</small><div class="yr-olculer">' + C.yerOlculeri(p, a).map(function (x) { var u = C.OLCULER[x[1]]; return window.YerResim.olcu(x[0], C.oranYazi(x[1]), u.en, u.boy); }).join('') + '</div>' +
          (d.length ? '<div class="rm-yerler">' + d.slice(0, 3).map(function (r2, i) { return '<button type="button" class="rm-yer rm-yerbag" style="--renk:' + p.renk + '" data-dolu="' + i + '">' + esc(r2.ad) + '</button>'; }).join('') + (d.length > 3 ? '<span class="rm-yer" style="--renk:' + p.renk + '">+' + (d.length - 3) + '</span>' : '') + '</div>' : '') + '</div>' +
          (a.kilit ? '<span class="ry-ipucu" title="' + esc(a.kilit) + '">Şimdilik kapalı</span>' : '<button class="btn ' + (d.length ? 'ghost' : 'primary') + '" type="button" data-yer-ekle>Reklam ekle</button>') + '</article>';
      }).join('') : '<div class="ry-bos">Bu süzgece uyan yer yok.</div>';
      $$('.rm-yerkart', kap).forEach(function (el) {
        if (p.tip === 'sepetmix') $('.yr-sahne', el).appendChild(M.onizle.sepetKucuk(el.dataset.alan));
        var id = el.dataset.alan, ek = $('[data-yer-ekle]', el);
        $('[data-yer-on]', el).onclick = function () { if (dolu[id]) M.kayitOnizle(p, dolu[id][0], id); else M.onizle.yer(p, id); };
        $$('[data-dolu]', el).forEach(function (b) { b.onclick = function () { M.kayitOnizle(p, dolu[id][+b.dataset.dolu], id); }; });
        if (ek) ek.onclick = function () { var h = {}; h[p.id] = [id]; M.duzenleyici(null, { hedefler: h }); };
      });
    }
    $$('[data-yp]', kap).forEach(function (b) { b.onclick = function () { yerSuz.proje = b.dataset.yp; yerSuz.olcu = ''; yerler(kap); }; });
    $$('[data-yo]', kap).forEach(function (b) { b.onclick = function () { yerSuz.olcu = b.dataset.yo; yerler(kap); }; });
    $$('[data-yd]', kap).forEach(function (b) { b.onclick = function () { yerSuz.durum = b.dataset.yd; yerler(kap); }; });
    $('#yer-ara', kap).oninput = function (e) { yerSuz.ara = e.target.value; liste(); };
    liste();
  }

  // ---------- Takvim ----------
  var ay = null;
  function takvim(kap) {
    var bugun = M.bugun(); ay = ay || bugun.slice(0, 7);
    var y = +ay.slice(0, 4), a = +ay.slice(5), gunSay = new Date(y, a, 0).getDate(), ilk = ay + '-01', son = ay + '-' + gunSay;
    var l = kampanyalar().map(function (k) { return { ad: k.ad, alt: M.PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length; }).map(function (p) { return p.ad; }).join(', '), bas: k.baslangic || '', bit: k.bitis, durum: C.durum(k, bugun), is: function () { M.duzenleyici(k); } }; });
    eskiler().forEach(function (e) { if (e.r.baslangic || e.r.bitis) l.push({ ad: e.r.ad, alt: e.p.ad + ' · eski reklam', bas: e.r.baslangic || '', bit: e.r.bitis, durum: C.durum({ aktif: e.r.aktif, baslangic: e.r.baslangic, bitis: e.r.bitis }, bugun), is: function () { M.onizle.eski(e.p, e.r); } }); });
    l = l.filter(function (x) { return (!x.bas || x.bas <= son) && (!x.bit || x.bit >= ilk); });
    var RENK = { yayinda: '#0F6B52', planli: '#B45309', durduruldu: '#5B6670', bitti: '#5B6670' }, gunler = '';
    for (var g = 1; g <= gunSay; g++) { var h = new Date(y, a - 1, g).getDay(); gunler += '<span class="' + (h % 6 ? '' : 'hs') + '">' + g + '</span>'; }
    var izgara = '<div class="ry-tk-gunler" style="grid-template-columns:repeat(' + gunSay + ',1fr)">', bugunCizgi = bugun.slice(0, 7) === ay ? '<i class="ry-tk-bugun" style="left:' + 100 * (+bugun.slice(8) - 0.5) / gunSay + '%"></i>' : '';
    kap.innerHTML = '<div class="ry-kart"><div class="ry-kart-bas"><h2>' + AYLAR[a - 1] + ' ' + y + '</h2><div class="ry-islem"><button class="btn ghost" type="button" data-ay="-1" aria-label="Önceki ay">‹</button><button class="btn ghost" type="button" data-ay="0">Bugün</button><button class="btn ghost" type="button" data-ay="1" aria-label="Sonraki ay">›</button></div></div>' +
      '<div class="rm-takvim"><div class="rm-takvim-ic"><div class="ry-tk-satir"><span class="ry-tk-ad"></span><div class="ry-tk-serit">' + izgara + gunler + '</div>' + bugunCizgi + '</div></div>' + l.map(function (x, i) {
        var b = !x.bas || x.bas < ilk ? 1 : +x.bas.slice(8), s = !x.bit || x.bit > son ? gunSay : +x.bit.slice(8);
        return '<div class="ry-tk-satir"><span class="ry-tk-ad">' + esc(x.ad) + '<small>' + esc(x.alt) + '</small></span><div class="ry-tk-serit">' + izgara + gunler.replace(/>\d+</g, '><') + '</div>' + bugunCizgi + '<button type="button" class="ry-tk-cubuk" data-tk="' + i + '" style="border:0;left:' + 100 * (b - 1) / gunSay + '%;width:' + 100 * (s - b + 1) / gunSay + '%;background:' + RENK[x.durum[0]] + '" title="' + esc(x.ad + ': ' + (M.trTarih(x.bas) || 'başından beri') + ' – ' + (M.trTarih(x.bit) || 'süresiz')) + '">' + x.durum[1] + (x.bit ? ' · bitiş ' + M.trTarih(x.bit) : ' · süresiz') + '</button></div></div>';
      }).join('') + '</div></div>' + (l.length ? '' : '<div class="ry-bos">Bu ay görünecek reklam yok.</div>') + '<p class="ry-ipucu">Buradan yayınlanan reklamlar ve tarihi olan eski reklamlar görünür. Çubuğa dokununca reklam açılır.</p></div>';
    $$('[data-ay]', kap).forEach(function (d) { d.onclick = function () { var n = +d.dataset.ay; if (!n) ay = bugun.slice(0, 7); else { var t = new Date(y, a - 1 + n, 1); ay = t.getFullYear() + '-' + ('0' + (t.getMonth() + 1)).slice(-2); } takvim(kap); }; });
    $$('[data-tk]', kap).forEach(function (d) { d.onclick = l[+d.dataset.tk].is; });
  }

  // ---------- Raporlar ----------
  var rap = { proje: '', sira: 'g' };
  function raporlar(kap) {
    var d = M.donem(), butun = satirlar(d.tut), t = projeToplam(butun), gunler = gunluk(), cook = cookToplam(), ortak = ortakSayisi(), en = Math.max.apply(null, Object.keys(t).map(function (p) { return t[p] ? t[p].g : 0; })) || 1;
    var l = butun.filter(function (x) { return !rap.proje || x.projeler.some(function (p) { return p.id === rap.proje; }); });
    var oran = function (x) { return x.g ? x.t / x.g : -1; };
    l.sort(function (a, b) { return rap.sira === 'oran' ? oran(b) - oran(a) : (b[rap.sira] == null ? -1 : b[rap.sira]) - (a[rap.sira] == null ? -1 : a[rap.sira]); });
    var gor = l.slice(0, 100);
    kap.innerHTML = '<div class="ry-kart-bas"><span class="ry-ipucu">' + M.DONEM_NOTU + '</span><button class="btn primary" type="button" id="excel">Excel olarak indir</button></div>' + M.donemKartlari(gunler) + M.donemToplami(gunler) +
      '<div class="rm-iki"><section class="ry-kart">' + M.grafik(gunler, 'g', 'görülme') + '</section><section class="ry-kart">' + M.grafik(gunler, 't', 'tıklama') + '</section></div>' +
      '<div class="ry-kart"><h2 class="rm-h2">Projelerin karşılaştırması</h2><span class="ry-ipucu">' + d.aralik + '</span><div class="ry-tablo-kap"><table class="ry-tablo rm-rapor"><thead><tr><th>Proje</th><th style="width:34%">Görülme payı</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th></tr></thead><tbody>' + M.PROJELER.map(function (p) {
        var x = t[p.id]; return '<tr><td><span class="rm-projead">' + M.nisan(p) + esc(p.ad) + '</span></td>' + (x ? '<td><span class="rm-pay"><i style="width:' + 100 * x.g / en + '%"></i></span></td><td class="sayi">' + sayi(x.g) + '</td><td class="sayi">' + sayi(x.t) + '</td><td class="sayi">' + yuzde(x.t, x.g) + '</td>' : '<td colspan="4" class="rm-yok">' + M.sayisizNot(p, cook) + '</td>') + '</tr>';
      }).join('') + '</tbody></table></div>' + (ortak ? '<span class="ry-ipucu">' + ortak + ' reklam birden çok uygulamada aynı kayıtla duruyor. Sayıları ayrılamadığı için her uygulamada yazılır, yukarıdaki toplamda bir kez sayılır.</span>' : '') + '</div>' +
      '<div class="ry-kart"><div class="ry-kart-bas"><div><h2>Reklamların karşılaştırması</h2><span class="ry-ipucu">' + d.aralik + '</span></div><div class="rm-arac"><select id="r-proje" aria-label="Proje"><option value="">Bütün projeler</option>' + M.PROJELER.map(function (p) { return '<option value="' + p.id + '"' + (rap.proje === p.id ? ' selected' : '') + '>' + esc(p.ad) + '</option>'; }).join('') + '</select><select id="r-sira" aria-label="Sıralama">' + [['g', 'Çok görülenden aza'], ['t', 'Çok tıklanandan aza'], ['oran', 'Tıklama oranına göre']].map(function (x) { return '<option value="' + x[0] + '"' + (rap.sira === x[0] ? ' selected' : '') + '>' + x[1] + '</option>'; }).join('') + '</select></div></div>' +
      (l.length ? '<div class="ry-tablo-kap"><table class="ry-tablo rm-rapor"><thead><tr><th>Reklam</th><th>Projeler</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th></tr></thead><tbody>' + gor.map(function (x, i) { return '<tr><td><button type="button" class="rm-bag" data-rr="' + i + '">' + esc(x.ad) + '</button></td><td><div class="rm-yerler">' + x.projeler.map(function (p) { return '<span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span>'; }).join('') + '</div></td><td class="sayi">' + (x.g == null ? '—' : sayi(x.g)) + '</td><td class="sayi">' + (x.t == null ? '—' : sayi(x.t)) + '</td><td class="sayi">' + yuzde(x.t, x.g) + '</td></tr>'; }).join('') + '</tbody></table></div>' + (l.length > 100 ? '<span class="ry-ipucu">İlk 100 reklam görünüyor; Excel dosyasında ' + l.length + ' reklamın hepsi var.</span>' : '') : '<div class="ry-bos">Reklam yok.</div>') + '</div>';
    M.donemBagla(kap, function () { raporlar(kap); });
    $('#r-proje', kap).onchange = function (e) { rap.proje = e.target.value; raporlar(kap); };
    $('#r-sira', kap).onchange = function (e) { rap.sira = e.target.value; raporlar(kap); };
    $$('[data-rr]', kap).forEach(function (b) { b.onclick = function () { var x = gor[+b.dataset.rr]; if (x.k) M.raporAc(x.k); else ac(x); }; });
    $('#excel', kap).onclick = function () {
      var yok = function (v) { return v == null ? '' : v; }, orn = function (x) { return x && x.g ? Math.round(10000 * x.t / x.g) / 100 : ''; }, ilk = Object.keys(gunler).sort()[0] || '';
      // Her dönem ayrı sayfadır; ilk sayının geldiği döneme kadar, yeniden eskiye.
      var sayfa = function (p) { return [p.ad, [[p.id === 'gun' ? 'Gün' : p.id === 'hafta' ? 'Hafta' : p.id === 'ay' ? 'Ay' : 'Yıl', 'Görülme', 'Tıklama', 'Tıklama oranı (%)']].concat(C.donemDizi(gunler, p.id, new Date().toISOString().slice(0, 10), p.id === 'gun' ? 400 : p.id === 'hafta' ? 156 : p.id === 'ay' ? 36 : 3).filter(function (x) { return ilk && x.anahtar >= C.donemAnahtar(p.id, ilk); }).reverse().map(function (x) { return [x.ad, x.g, x.t, orn(x)]; }))]; };
      var b = excel([
        ['Projeler', [['Proje (' + d.aralik + ')', 'Görülme', 'Tıklama', 'Tıklama oranı (%)']].concat(M.PROJELER.map(function (p) { var x = t[p.id]; return [p.ad, x ? x.g : '', x ? x.t : '', orn(x)]; }))],
        ['Reklamlar', [['Reklam (' + d.aralik + ')', 'Projeler', 'Durum', 'Başlangıç', 'Bitiş', 'Görülme', 'Tıklama', 'Tıklama oranı (%)']].concat(l.map(function (x) { var k = x.k || x.r; return [x.ad, x.projeler.map(function (p) { return p.ad; }).join(', '), C.durum(k, M.bugun())[1], M.trTarih(k.baslangic), M.trTarih(k.bitis), yok(x.g), yok(x.t), orn(x)]; }))]
      ].concat(C.DONEMLER.map(sayfa))), a = document.createElement('a');
      a.href = URL.createObjectURL(b); a.download = 'reklam-raporu-' + M.bugun() + '.xlsx'; a.click(); setTimeout(function () { URL.revokeObjectURL(a.href); }, 10000);
    };
  }

  // ---------- Excel (.xlsx: sıkıştırmasız zip içinde XML) ----------
  var TABLO = (function () { var t = []; for (var n = 0; n < 256; n++) { var c = n; for (var k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; t[n] = c >>> 0; } return t; })();
  function crc(b) { var c = -1; for (var i = 0; i < b.length; i++) c = TABLO[(c ^ b[i]) & 255] ^ (c >>> 8); return (c ^ -1) >>> 0; }
  function zip(dosyalar) {
    var enc = new TextEncoder(), parca = [], dizin = [], yer = 0, sayac = 0;
    var bas = function (imza, alanlar) { var v = new DataView(new ArrayBuffer(alanlar.reduce(function (n, a) { return n + a[0]; }, 4))), o = 4; v.setUint32(0, imza, true); alanlar.forEach(function (a) { if (a[0] === 2) v.setUint16(o, a[1], true); else v.setUint32(o, a[1], true); o += a[0]; }); return new Uint8Array(v.buffer); };
    dosyalar.forEach(function (d) {
      var ad = enc.encode(d[0]), v = enc.encode(d[1]), c = crc(v), ortak = [[2, 20], [2, 0x800], [2, 0], [2, 0], [2, 0x21], [4, c], [4, v.length], [4, v.length], [2, ad.length], [2, 0]];
      var h = bas(0x04034b50, ortak);
      dizin.push(bas(0x02014b50, [[2, 20]].concat(ortak, [[2, 0], [2, 0], [2, 0], [4, 0], [4, yer]])), ad);
      parca.push(h, ad, v); yer += h.length + ad.length + v.length; sayac++;
    });
    var boy = dizin.reduce(function (n, x) { return n + x.length; }, 0);
    return new Blob(parca.concat(dizin, [bas(0x06054b50, [[2, 0], [2, 0], [2, sayac], [2, sayac], [4, boy], [4, yer], [2, 0]])]), { type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' });
  }
  function excel(sayfalar) {
    var x = function (s) { return esc(s).replace(/[\u0000-\u0008\u000b\u000c\u000e-\u001f]/g, ''); }, B = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>', N = 'http://schemas.openxmlformats.org/';
    var harf = function (n) { return String.fromCharCode(65 + n); };
    return zip([
      ['[Content_Types].xml', B + '<Types xmlns="' + N + 'package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>' + sayfalar.map(function (s, i) { return '<Override PartName="/xl/worksheets/sheet' + (i + 1) + '.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'; }).join('') + '</Types>'],
      ['_rels/.rels', B + '<Relationships xmlns="' + N + 'package/2006/relationships"><Relationship Id="rId1" Type="' + N + 'officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>'],
      ['xl/workbook.xml', B + '<workbook xmlns="' + N + 'spreadsheetml/2006/main" xmlns:r="' + N + 'officeDocument/2006/relationships"><sheets>' + sayfalar.map(function (s, i) { return '<sheet name="' + x(s[0]) + '" sheetId="' + (i + 1) + '" r:id="rId' + (i + 1) + '"/>'; }).join('') + '</sheets></workbook>'],
      ['xl/_rels/workbook.xml.rels', B + '<Relationships xmlns="' + N + 'package/2006/relationships">' + sayfalar.map(function (s, i) { return '<Relationship Id="rId' + (i + 1) + '" Type="' + N + 'officeDocument/2006/relationships/worksheet" Target="worksheets/sheet' + (i + 1) + '.xml"/>'; }).join('') + '<Relationship Id="rIdS" Type="' + N + 'officeDocument/2006/relationships/styles" Target="styles.xml"/></Relationships>'],
      ['xl/styles.xml', B + '<styleSheet xmlns="' + N + 'spreadsheetml/2006/main"><fonts count="2"><font><sz val="11"/><name val="Calibri"/></font><font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font></fonts><fills count="3"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill><fill><patternFill patternType="solid"><fgColor rgb="FF0F6B52"/></patternFill></fill></fills><borders count="1"><border/></borders><cellStyleXfs count="1"><xf/></cellStyleXfs><cellXfs count="2"><xf/><xf fontId="1" fillId="2" applyFont="1" applyFill="1"/></cellXfs></styleSheet>'],
    ].concat(sayfalar.map(function (s, i) {
      var l = s[1];
      return ['xl/worksheets/sheet' + (i + 1) + '.xml', B + '<worksheet xmlns="' + N + 'spreadsheetml/2006/main"><sheetViews><sheetView workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews><cols>' + l[0].map(function (b, n) { var en = Math.min(46, Math.max.apply(null, l.map(function (r) { return String(r[n]).length; })) + 3); return '<col min="' + (n + 1) + '" max="' + (n + 1) + '" width="' + en + '" customWidth="1"/>'; }).join('') + '</cols><sheetData>' +
        l.map(function (r, n) { return '<row r="' + (n + 1) + '">' + r.map(function (v, m) { var h = harf(m) + (n + 1), st = n ? '' : ' s="1"'; return v === '' ? '' : typeof v === 'number' ? '<c r="' + h + '"' + st + '><v>' + v + '</v></c>' : '<c r="' + h + '"' + st + ' t="inlineStr"><is><t xml:space="preserve">' + x(v) + '</t></is></c>'; }).join('') + '</row>'; }).join('') + '</sheetData><autoFilter ref="A1:' + harf(l[0].length - 1) + l.length + '"/></worksheet>'];
    })));
  }
  return { genel: genel, yerler: yerler, takvim: takvim, raporlar: raporlar, excel: excel };
};
