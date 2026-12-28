/* Reklam Merkezi — hazır reklam şablonları.
 *
 * E-ticaret sitelerinde görülen reklam türleri: ürün, vitrin, flaş indirim, kupon, marka, kategori…
 * Şablon her ölçüyü ayrı ayrı dizer (kırpılmış tek görsel değildir); çıktı sıradan görseldir,
 * bu yüzden bütün projelerde uygulama güncellemesi gerekmeden görünür.
 */
(function () {
  'use strict';
  var YAZI = '"Plus Jakarta Sans", system-ui, sans-serif';

  var TEMALAR = [
    { id: 'zumrut', ad: 'Zümrüt', a: '#0F6B52', b: '#06382B', vurgu: '#F3C64B' },
    { id: 'gece', ad: 'Gece mavisi', a: '#1E3A8A', b: '#0B1437', vurgu: '#38BDF8' },
    { id: 'turuncu', ad: 'Turuncu', a: '#F97316', b: '#C2410C', vurgu: '#FFE08A' },
    { id: 'kirmizi', ad: 'Kırmızı', a: '#DC2626', b: '#7F1D1D', vurgu: '#FFD84D' },
    { id: 'pembe', ad: 'Pembe', a: '#DB2777', b: '#7E1146', vurgu: '#9BE7FF' },
    { id: 'mor', ad: 'Mor', a: '#7C3AED', b: '#3B1580', vurgu: '#FDE047' },
    { id: 'siyah', ad: 'Siyah altın', a: '#2A2622', b: '#0B0A09', vurgu: '#E7B75B' },
    { id: 'beyaz', ad: 'Beyaz', a: '#FFFFFF', b: '#EEF1F4', vurgu: '#EA580C' },
  ];

  // foto: [en az, en çok]. alanlar: formda sorulanlar; kampanya: şablonun kampanyaya önerdikleri.
  var ALAN = {
    ust: ['Küçük üst yazı', 28], baslik: ['Başlık', 60], metin: ['Açıklama', 90], fiyat: ['Fiyat (isteğe bağlı)', 16], eskiFiyat: ['Eski fiyat (isteğe bağlı)', 16],
    rozet: ['Rozet', 14], dugme: ['Düğme yazısı', 22], oran: ['İndirim', 8], kod: ['Kupon kodu', 16], imza: ['Yorumu yazan', 30], m1: ['1. avantaj', 26], m2: ['2. avantaj', 26], m3: ['3. avantaj', 26],
  };
  var SABLONLAR = [
    { id: 'urun', ad: 'Ürün reklamı', acik: 'Tek ürünü fotoğrafı ve fiyatıyla öne çıkarır.', foto: [1, 1], tema: 'turuncu', alanlar: ['ust', 'baslik', 'metin', 'fiyat', 'eskiFiyat', 'rozet', 'dugme'],
      ornek: { ust: 'Öne çıkan ürün', baslik: 'Kablosuz kulaklık', metin: 'Gün boyu pil, net ses', rozet: 'YENİ', dugme: 'Hemen incele' } },
    { id: 'vitrin', ad: 'Ürün vitrini', acik: 'Bir koleksiyondan 2–4 ürünü yan yana gösterir.', foto: [2, 4], tema: 'gece', alanlar: ['ust', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Koleksiyon', baslik: 'Kış sezonu seçkisi', metin: 'Yüzlerce ürün tek yerde', dugme: 'Ürünleri gör' } },
    { id: 'flas', ad: 'Flaş indirim', acik: 'Süreli kampanya. Bitiş tarihi girerseniz geri sayım açılır.', foto: [0, 1], tema: 'kirmizi', alanlar: ['ust', 'oran', 'baslik', 'metin', 'dugme'], geriSayim: true,
      ornek: { ust: 'Flaş indirim', oran: '%40', baslik: 'Seçili ürünlerde', metin: 'Stoklarla sınırlı', dugme: 'Fırsatı yakala' } },
    { id: 'kupon', ad: 'Kupon', acik: 'İndirim kodu. Netice uygulamalarında ve sitede koda dokununca kopyalanır.', foto: [0, 1], tema: 'mor', alanlar: ['ust', 'oran', 'baslik', 'kod', 'metin', 'dugme'],
      ornek: { ust: 'Size özel kupon', oran: '%20', baslik: 'İlk alışverişe indirim', kod: 'HOSGELDIN20', metin: 'Sepette kodu girin', dugme: 'Alışverişe başla' } },
    { id: 'marka', ad: 'Marka ve mağaza', acik: 'Logo ve sloganla markayı tanıtır.', foto: [1, 2], fotoAd: ['Logo', 'Marka görseli (isteğe bağlı)'], tema: 'beyaz', alanlar: ['ust', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Resmî mağaza', baslik: 'Aradığınız her şey burada', metin: 'Güvenli alışveriş, hızlı teslimat', dugme: 'Mağazayı gez' } },
    { id: 'kategori', ad: 'Kategori afişi', acik: 'Fotoğraf bütün alanı kaplar, yazı üstüne gelir.', foto: [1, 1], tema: 'siyah', alanlar: ['ust', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Kategori', baslik: 'Ev ve yaşam', metin: 'Evinizi yenileyin', dugme: 'Keşfet' } },
    { id: 'cokal', ad: 'Çok al az öde', acik: '3 al 2 öde, 2. ürün %50 gibi adet kampanyaları.', foto: [0, 1], tema: 'pembe', alanlar: ['ust', 'oran', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Sepette fırsat', oran: '3 AL 2 ÖDE', baslik: 'Tüm bakım ürünlerinde', metin: 'En uygun ürün hediye', dugme: 'Sepeti doldur' } },
    { id: 'avantaj', ad: 'Avantaj bandı', acik: 'Ücretsiz kargo, kolay iade gibi güven veren üç söz.', foto: [0, 1], fotoAd: ['Logo (isteğe bağlı)'], tema: 'zumrut', alanlar: ['baslik', 'm1', 'm2', 'm3', 'dugme'],
      ornek: { baslik: 'Alışverişin kolay yolu', m1: 'Ücretsiz kargo', m2: 'Güvenli ödeme', m3: 'Kolay iade', dugme: 'Alışverişe başla' } },
    { id: 'uygulama', ad: 'Uygulama indir', acik: 'Uygulamanın ekran görüntüsü telefon içinde görünür.', foto: [1, 2], fotoAd: ['Ekran görüntüsü', 'Uygulama simgesi (isteğe bağlı)'], tema: 'gece', alanlar: ['ust', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Ücretsiz uygulama', baslik: 'Cebinizde taşıyın', metin: 'iPhone ve Android', dugme: 'Hemen indir' } },
    { id: 'once', ad: 'Önce ve sonra', acik: 'İki fotoğrafı yan yana karşılaştırır.', foto: [2, 2], fotoAd: ['Önce', 'Sonra'], tema: 'zumrut', alanlar: ['ust', 'baslik', 'metin', 'dugme'],
      ornek: { ust: 'Farkı görün', baslik: 'Tek kullanımda sonuç', metin: '', dugme: 'Ürünü incele' } },
    { id: 'yorum', ad: 'Müşteri yorumu', acik: 'Beş yıldız ve kısa bir alıntı. Yalnız gerçek bir müşterinin sözünü yazın.', foto: [0, 1], tema: 'beyaz', alanlar: ['baslik', 'imza', 'dugme'],
      ornek: { baslik: '', imza: '', dugme: 'Yorumları oku' } },
    { id: 'duyuru', ad: 'Yeni ürün ve duyuru', acik: 'Yeni çıkan ürün, açılış ya da etkinlik haberi.', foto: [0, 1], tema: 'mor', alanlar: ['rozet', 'baslik', 'metin', 'dugme'],
      ornek: { rozet: 'ÇOK YAKINDA', baslik: 'Yeni koleksiyon geliyor', metin: 'İlk siz haberdar olun', dugme: 'Haber ver' } },
  ];
  function bul(l, id) { return l.filter(function (x) { return x.id === id; })[0] || l[0]; }

  // ---------- çizim yardımcıları ----------
  function acikMi(renk) { var n = parseInt(renk.slice(1), 16), f = function (v) { v /= 255; return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4); }; return 0.2126 * f(n >> 16) + 0.7152 * f(n >> 8 & 255) + 0.0722 * f(n & 255) > 0.42; }
  function yuvarlak(c, x, y, w, h, r) { r = Math.min(r, w / 2, h / 2); c.beginPath(); c.moveTo(x + r, y); c.arcTo(x + w, y, x + w, y + h, r); c.arcTo(x + w, y + h, x, y + h, r); c.arcTo(x, y + h, x, y, r); c.arcTo(x, y, x + w, y, r); c.closePath(); }
  function boyut(e) { return { w: e.naturalWidth || e.videoWidth || e.width, h: e.naturalHeight || e.videoHeight || e.height }; }
  function kapla(c, e, x, y, w, h, ustten) { var b = boyut(e), s = Math.max(w / b.w, h / b.h); c.drawImage(e, x + (w - b.w * s) / 2, ustten ? y : y + (h - b.h * s) / 2, b.w * s, b.h * s); }
  function sigdir(c, e, x, y, w, h) { var b = boyut(e), s = Math.min(w / b.w, h / b.h); c.drawImage(e, x + (w - b.w * s) / 2, y + (h - b.h * s) / 2, b.w * s, b.h * s); }
  function satirla(c, metin, en) { var out = [], s = ''; String(metin).split(/\s+/).forEach(function (k) { var d = s ? s + ' ' + k : k; if (s && c.measureText(d).width > en) { out.push(s); s = k; } else s = d; }); if (s) out.push(s); return out; }
  function golge(c, b, renk) { c.shadowColor = renk || 'rgba(0,0,0,.28)'; c.shadowBlur = b; c.shadowOffsetY = b * 0.35; }
  function golgesiz(c) { c.shadowColor = 'transparent'; c.shadowBlur = 0; c.shadowOffsetY = 0; }
  function kart(c, e, x, y, w, h, bos) { // beyaz ürün kartı
    var r = Math.min(w, h) * 0.1;
    c.save(); golge(c, Math.min(w, h) * 0.12); c.fillStyle = '#fff'; yuvarlak(c, x, y, w, h, r); c.fill(); golgesiz(c);
    c.clip();
    if (e) sigdir(c, e, x + w * 0.05, y + h * 0.05, w * 0.9, h * 0.9);
    else { c.fillStyle = '#E3E8EC'; yuvarlak(c, x + w * 0.2, y + h * 0.2, w * 0.6, h * 0.6, r); c.fill(); c.fillStyle = '#8A97A3'; c.font = '600 ' + Math.min(w, h) * 0.09 + 'px ' + YAZI; c.textAlign = 'center'; c.textBaseline = 'middle'; c.fillText(bos || 'Fotoğraf', x + w / 2, y + h / 2); }
    c.restore();
  }

  /** Yazı öbeği: önce ölçülür, alana sığana dek küçültülür, sonra çizilir. */
  function obek(c, parcalar, x, y, w, h, orta, taban) {
    var olc = taban, plan, top;
    for (; olc > 6; olc *= 0.94) {
      plan = []; top = 0; var tamam = true;
      parcalar.forEach(function (p, i) {
        var b = olc * p.b, s;
        c.font = p.k + ' ' + b + 'px ' + YAZI;
        if (p.t === 'yazi') { s = satirla(c, p.m, w); if (s.length > (p.satir || 2) || s.some(function (z) { return c.measureText(z).width > w; })) tamam = false; }
        else { s = [p.m]; if (c.measureText(p.m).width + (p.t === 'fiyat' ? (p.eski ? c.measureText(p.eski).width * 0.6 + b * 0.5 : 0) : b * 2.2) > w) tamam = false; }
        var yuk = p.t === 'yazi' ? s.length * b * 1.14 : p.t === 'fiyat' ? b * 1.15 : b * 2.1, ara = i ? olc * (p.ara == null ? 0.42 : p.ara) : 0;
        plan.push({ p: p, b: b, s: s, y: top + ara, yuk: yuk }); top += ara + yuk;
      });
      if (tamam && top <= h) break;
    }
    var bas = y + (h - top) / 2;
    c.textBaseline = 'alphabetic';
    plan.forEach(function (q) {
      var p = q.p, b = q.b, yy = bas + q.y; c.font = p.k + ' ' + b + 'px ' + YAZI;
      if (p.t === 'yazi') { c.fillStyle = p.r; c.textAlign = orta ? 'center' : 'left'; q.s.forEach(function (z, i) { c.fillText(z, orta ? x + w / 2 : x, yy + b * 0.9 + i * b * 1.14); }); return; }
      if (p.t === 'fiyat') {
        var g = c.measureText(p.m).width, ge = 0; if (p.eski) { c.font = '600 ' + b * 0.6 + 'px ' + YAZI; ge = c.measureText(p.eski).width; }
        var x0 = orta ? x + (w - g - (ge ? ge + b * 0.35 : 0)) / 2 : x; c.textAlign = 'left';
        c.font = p.k + ' ' + b + 'px ' + YAZI; c.fillStyle = p.r; c.fillText(p.m, x0, yy + b * 0.92);
        if (ge) { c.font = '600 ' + b * 0.6 + 'px ' + YAZI; c.globalAlpha = 0.75; c.fillStyle = p.r2; var xe = x0 + g + b * 0.35; c.fillText(p.eski, xe, yy + b * 0.88); c.fillRect(xe, yy + b * 0.66, ge, Math.max(1.5, b * 0.05)); c.globalAlpha = 1; }
        return;
      }
      var gen = c.measureText(p.m).width + b * 2.2, x1 = orta ? x + (w - gen) / 2 : x; // düğme, rozet, kupon
      if (p.t === 'kupon') { c.strokeStyle = p.z; c.lineWidth = Math.max(2, b * 0.09); c.setLineDash([b * 0.35, b * 0.25]); yuvarlak(c, x1, yy, gen, q.yuk, b * 0.35); c.stroke(); c.setLineDash([]); c.fillStyle = p.z; }
      else { c.fillStyle = p.z; yuvarlak(c, x1, yy, gen, q.yuk, p.t === 'rozet' ? b * 0.45 : 999); c.fill(); c.fillStyle = p.r; }
      c.textAlign = 'center'; c.textBaseline = 'middle'; c.fillText(p.m, x1 + gen / 2, yy + q.yuk / 2 + b * 0.05); c.textBaseline = 'alphabetic';
    });
  }
  function simge(c, i, x, y, r, renk, zemin) { // avantaj simgeleri: kargo, kalkan, iade
    c.save(); c.fillStyle = zemin; c.beginPath(); c.arc(x, y, r, 0, 7); c.fill();
    c.translate(x - r * 0.6, y - r * 0.6); c.scale(r * 1.2 / 24, r * 1.2 / 24); c.strokeStyle = renk; c.lineWidth = 2.1; c.lineCap = c.lineJoin = 'round';
    c.stroke(new Path2D(['M1 6h13v10H1zM14 9h4l4 4v3h-8M5.5 19a2 2 0 1 0 0-.1M17 19a2 2 0 1 0 0-.1', 'M12 2l8 3v6c0 5-3.500 9-8 11-4.500-2-8-6-8-11V5zM8.500 12l2.500 2.500 4.500-5', 'M4 9h11a5 5 0 0 1 0 10H8M4 9l4-4M4 9l4 4'][i])); c.restore();
  }
  function yildizlar(c, x, y, b, renk) { c.fillStyle = renk; for (var i = 0; i < 5; i++) { c.beginPath(); for (var j = 0; j < 10; j++) { var r = j % 2 ? b * 0.22 : b * 0.5, a = -Math.PI / 2 + j * Math.PI / 5; c.lineTo(x + b * (0.5 + i * 1.15) + r * Math.cos(a), y + b / 2 + r * Math.sin(a)); } c.fill(); } }

  /** d: {tip, tema, renk, v: {alan: yazı}}, f: hazır görsel öğeleri. */
  function ciz(tuval, d, f, W, H) {
    tuval.width = W; tuval.height = H;
    var c = tuval.getContext('2d'), s = bul(SABLONLAR, d.tip), v = d.v || {}, T = Object.assign({}, bul(TEMALAR, d.tema));
    if (d.renk && /^#[0-9a-f]{6}$/i.test(d.renk)) { T.a = d.renk; T.b = karart(d.renk, 0.55); T.vurgu = acikMi(d.renk) ? '#1F2937' : '#FFD84D'; }
    var acik = acikMi(T.a), yazi = acik ? '#14202B' : '#FFFFFF', soluk = acik ? '#4A5763' : 'rgba(255,255,255,.86)';
    var vYazi = acikMi(T.vurgu) ? '#1A1405' : '#FFFFFF', oran = W / H, dik = oran < 1.3, serit = oran > 3.4, m = Math.min(W, H) * (serit ? 0.1 : 0.075);
    c.imageSmoothingQuality = 'high';
    var g = c.createLinearGradient(0, 0, W, H); g.addColorStop(0, T.a); g.addColorStop(1, T.b); c.fillStyle = g; c.fillRect(0, 0, W, H);
    // sakin süs: iki büyük daire
    c.globalAlpha = acik ? 0.06 : 0.1; c.fillStyle = T.vurgu; c.beginPath(); c.arc(W * (dik ? 0.9 : 0.8), H * (dik ? 0.2 : 0.5), Math.min(W, H) * 0.62, 0, 7); c.fill(); c.globalAlpha = 1;

    var varFoto = f.filter(Boolean).length, P = [];
    var y1 = function (metin, b, k, r, satir, ara) { if (metin) P.push({ t: 'yazi', m: metin, b: b, k: k, r: r, satir: satir, ara: ara }); };
    var dugme = function () { if (v.dugme) P.push({ t: 'dugme', m: v.dugme, b: 0.5, k: 800, z: T.vurgu, r: vYazi, ara: 0.6 }); };
    var afis = s.id === 'kategori';
    if (afis && f[0]) {
      kapla(c, f[0], 0, 0, W, H);
      var k = dik ? c.createLinearGradient(0, H * 0.3, 0, H) : c.createLinearGradient(0, 0, W * 0.8, 0), kr = rgb(karart(T.b, 0.8));
      if (dik) { k.addColorStop(0, 'rgba(' + kr + ',0)'); k.addColorStop(1, 'rgba(' + kr + ',.94)'); } else { k.addColorStop(0, 'rgba(' + kr + ',.93)'); k.addColorStop(0.55, 'rgba(' + kr + ',.6)'); k.addColorStop(1, 'rgba(' + kr + ',0)'); }
      c.fillStyle = k; c.fillRect(0, 0, W, H); yazi = '#fff'; soluk = 'rgba(255,255,255,.88)';
    }
    var ust = serit ? null : v.ust;
    if (ust) y1(ust.toLocaleUpperCase('tr'), 0.36, 800, acik ? karart(T.vurgu, 0.8) : T.vurgu, 1);
    if (v.rozet && s.id === 'duyuru') P.push({ t: 'rozet', m: v.rozet, b: 0.42, k: 800, z: T.vurgu, r: vYazi });
    if (v.oran) y1(v.oran, v.oran.length > 6 ? 1.35 : 2.1, 800, acik ? karart(T.vurgu, 0.85) : T.vurgu, 1, 0.2);
    if (s.id === 'yorum') y1(v.baslik ? '“' + v.baslik + '”' : 'Müşterinizin sözünü yazın', 0.8, 700, yazi, serit ? 2 : 4); else y1(v.baslik, 1, 800, yazi, serit ? 1 : dik ? 3 : 2, v.oran ? 0.1 : 0.3);
    if (v.imza) y1(v.imza, 0.46, 600, soluk, 1);
    if (v.metin && !(serit && (v.oran || v.fiyat || v.kod))) y1(v.metin, 0.5, 500, soluk, serit ? 1 : 2, 0.32);
    if (v.fiyat) P.push({ t: 'fiyat', m: v.fiyat, eski: v.eskiFiyat, b: 1, k: 800, r: acik ? karart(T.vurgu, 0.85) : T.vurgu, r2: yazi, ara: 0.4 });
    if (v.kod && !serit) P.push({ t: 'kupon', m: v.kod, b: 0.62, k: 800, z: acik ? karart(T.vurgu, 0.85) : T.vurgu, ara: 0.5 });
    if (!serit) dugme();

    // Görsel alanı: yatayda sağda, dikeyde üstte. Yazı alanı kalan yer.
    var gorsel = !afis && s.id !== 'avantaj' && (varFoto || s.foto[0] > 0), G = null, Y;
    if (dik) { G = gorsel ? { x: m, y: m, w: W - 2 * m, h: H * (H / W > 1.5 ? 0.5 : 0.47) - m } : null; Y = { x: m, y: G ? G.y + G.h + m * 0.6 : afis ? H * 0.5 : m, w: W - 2 * m, h: 0 }; Y.h = H - m - Y.y; } else {
      var pay = !gorsel ? 0 : s.id === 'vitrin' ? (serit ? 0.42 : 0.52) : s.id === 'once' ? (serit ? 0.4 : 0.5) : serit ? (s.id === 'marka' ? 0.26 : 0.18) : oran > 2.2 ? 0.34 : 0.42;
      G = gorsel ? { x: W * (1 - pay), y: m, w: W * pay - m, h: H - 2 * m } : null; Y = { x: m * (serit ? 1.4 : 1), y: m * 0.8, w: 0, h: H - 1.6 * m }; Y.w = (G ? G.x : W) - Y.x - m;
      if (!G) Y.w = W * (afis ? 0.6 : 1) - 2 * m;
    }
    if (serit && v.dugme) { // şeritte düğme yazının yanında
      c.font = '800 ' + H * 0.13 + 'px ' + YAZI; var dg = Math.min(W * 0.26, c.measureText(v.dugme).width + H * 0.36);
      if (v.kod) { var kg = c.measureText(v.kod).width + H * 0.36; obek(c, [{ t: 'kupon', m: v.kod, b: 1, k: 800, z: acik ? karart(T.vurgu, 0.85) : T.vurgu }], Y.x + Y.w - dg - kg, Y.y, kg, Y.h, true, H * 0.13); Y.w -= kg + m * 0.5; obek(c, [{ t: 'dugme', m: v.dugme, b: 1, k: 800, z: T.vurgu, r: vYazi }], Y.x + Y.w + kg + m * 0.5 - dg, Y.y, dg, Y.h, true, H * 0.13); }
      else obek(c, [{ t: 'dugme', m: v.dugme, b: 1, k: 800, z: T.vurgu, r: vYazi }], Y.x + Y.w - dg, Y.y, dg, Y.h, true, H * 0.13);
      Y.w -= dg + m * 0.8;
    }
    var orta = !G && !afis && !serit;
    if (s.id === 'avantaj') { avantaj(); return tuval; }
    if (s.id === 'yorum' && !serit) { var yb = Math.min(W, H) * 0.085, gy = yb * 5.6; yildizlar(c, orta ? (W - gy) / 2 : Y.x, Y.y + m * 0.2, yb, '#F5B301'); Y.y += yb * 1.6; Y.h -= yb * 1.6; }
    if (serit && v.oran && P.length > 1) { // büyük oran solda, başlık yanında
      var o = P.filter(function (p) { return p.m === v.oran; }), kalan = P.filter(function (p) { return p.m !== v.oran; }); c.font = '800 ' + H * 0.46 + 'px ' + YAZI; var og = Math.min(Y.w * 0.45, c.measureText(v.oran).width);
      o[0].b = 1; obek(c, o, Y.x, Y.y, og + 2, Y.h, false, H * 0.46); obek(c, kalan, Y.x + og + m, Y.y, Y.w - og - m, Y.h, false, H * 0.24);
    } else obek(c, P, Y.x, Y.y, Y.w, Y.h, orta || (dik && !afis), Math.min(W * (dik ? 0.1 : 0.075), H * (serit ? 0.3 : 0.17)));
    if (G) gorselCiz();
    if (v.rozet && s.id === 'urun' && G) { // ürün kartının köşesinde
      var rb = Math.min(G.w, G.h) * (serit ? 0.16 : 0.085); c.font = '800 ' + rb + 'px ' + YAZI; var rw = c.measureText(v.rozet).width + rb * 1.4;
      c.fillStyle = '#E11D48'; yuvarlak(c, G.kx - rb * 0.3, G.ky - rb * 0.3, rw, rb * 1.9, rb * 0.5); c.fill(); c.fillStyle = '#fff'; c.textAlign = 'center'; c.textBaseline = 'middle'; c.fillText(v.rozet, G.kx - rb * 0.3 + rw / 2, G.ky + rb * 0.68);
    }
    return tuval;

    function gorselCiz() {
      if (s.id === 'vitrin') {
        var n = Math.max(2, Math.min(4, f.length || 3)), sut = G.w / G.h > n * 0.75 ? n : n === 4 ? 2 : G.w / G.h < 0.75 ? 1 : n, sat = Math.ceil(n / sut), ar = m * 0.35;
        for (var i = 0; i < n; i++) { var kw = (G.w - ar * (sut - 1)) / sut, kh = (G.h - ar * (sat - 1)) / sat; kart(c, f[i], G.x + (i % sut) * (kw + ar), G.y + Math.floor(i / sut) * (kh + ar), kw, kh, 'Ürün ' + (i + 1)); }
      } else if (s.id === 'once') {
        for (var j = 0; j < 2; j++) {
          var w2 = (G.w - m * 0.25) / 2, x2 = G.x + j * (w2 + m * 0.25); c.save(); yuvarlak(c, x2, G.y, w2, G.h, m * 0.4); c.clip(); c.fillStyle = '#E3E8EC'; c.fillRect(x2, G.y, w2, G.h); if (f[j]) kapla(c, f[j], x2, G.y, w2, G.h); c.restore();
          var eb = Math.min(w2, G.h) * (serit ? 0.13 : 0.085); c.font = '800 ' + eb + 'px ' + YAZI; var et = j ? 'SONRA' : 'ÖNCE', ew = c.measureText(et).width + eb * 1.2; c.fillStyle = j ? T.vurgu : 'rgba(0,0,0,.7)'; yuvarlak(c, x2 + m * 0.2, G.y + m * 0.2, ew, eb * 1.8, eb * 0.4); c.fill(); c.fillStyle = j ? vYazi : '#fff'; c.textAlign = 'center'; c.textBaseline = 'middle'; c.fillText(et, x2 + m * 0.2 + ew / 2, G.y + m * 0.2 + eb * 0.95);
        }
      } else if (s.id === 'uygulama') {
        var tb = serit ? H * 1.5 : G.h * (dik ? 1 : 1.12), tw = tb * 0.49; if (tw > G.w) { tw = G.w; tb = tw / 0.49; }
        var tx = G.x + (G.w - tw) / 2, ty = serit ? H * 0.14 : G.y; c.save(); golge(c, tw * 0.15); c.fillStyle = '#0B0F14'; yuvarlak(c, tx, ty, tw, tb, tw * 0.13); c.fill(); golgesiz(c);
        yuvarlak(c, tx + tw * 0.035, ty + tw * 0.035, tw * 0.93, tb - tw * 0.07, tw * 0.1); c.fillStyle = '#E3E8EC'; c.fill(); c.clip(); if (f[0]) kapla(c, f[0], tx + tw * 0.035, ty + tw * 0.035, tw * 0.93, tb - tw * 0.07, true); c.restore();
        if (f[1] && !serit) { var ib = tw * 0.36; c.save(); golge(c, ib * 0.2); yuvarlak(c, tx - ib * 0.45, ty + tb * 0.16, ib, ib, ib * 0.22); c.fillStyle = '#fff'; c.fill(); golgesiz(c); c.clip(); kapla(c, f[1], tx - ib * 0.45, ty + tb * 0.16, ib, ib); c.restore(); }
      } else if (s.id === 'marka') {
        if (f[1] && !serit) { c.save(); yuvarlak(c, G.x, G.y, G.w, G.h, m * 0.6); c.clip(); kapla(c, f[1], G.x, G.y, G.w, G.h); c.restore(); var lw = G.w * 0.5, lh = Math.min(G.h * 0.28, lw * 0.6); kart(c, f[0], G.x + m * 0.3, G.y + G.h - lh - m * 0.3, lw, lh, 'Logo'); }
        else { var gh = Math.min(G.h, G.w * 0.7); kart(c, f[0], G.x, G.y + (G.h - gh) / 2, G.w, gh, 'Logo'); }
      } else {
        var kn = Math.min(G.w, G.h * 1.25), kb = Math.min(G.h, G.w * 1.25); G.kx = G.x + (G.w - kn) / 2; G.ky = G.y + (G.h - kb) / 2; kart(c, f[0], G.kx, G.ky, kn, kb, 'Ürün fotoğrafı');
      }
    }
    function avantaj() {
      var l = [v.m1, v.m2, v.m3].filter(Boolean), logo = f[0], n = l.length || 1;
      if (dik) {
        var yy = m; if (logo) { kart(c, logo, W * 0.3, yy, W * 0.4, W * 0.2, 'Logo'); yy += W * 0.2 + m * 0.6; }
        var bh = H * 0.2; obek(c, [{ t: 'yazi', m: v.baslik || '', b: 1, k: 800, r: yazi, satir: 3 }], m, yy, W - 2 * m, bh, true, W * 0.095); yy += bh + m * 0.5;
        var db = v.dugme ? H * 0.12 : 0, sh = (H - m - db - yy) / n; l.forEach(function (t, i) { var r = Math.min(sh * 0.32, W * 0.075); simge(c, i, m + r * 1.6, yy + sh * (i + 0.5), r, vYazi, T.vurgu); obek(c, [{ t: 'yazi', m: t, b: 1, k: 700, r: yazi, satir: 2 }], m + r * 3.4, yy + sh * i, W - 2 * m - r * 3.4, sh, false, W * 0.062); });
        if (db) obek(c, [{ t: 'dugme', m: v.dugme, b: 1, k: 800, z: T.vurgu, r: vYazi }], m, H - m - db, W - 2 * m, db, true, W * 0.045);
      } else {
        var bas = m; if (serit && logo) { kart(c, logo, m, m, H * 1.2, H - 2 * m, 'Logo'); bas += H * 1.2 + m; }
        var bb = serit ? 0 : H * 0.36, sag = 0;
        if (serit && v.dugme) { c.font = '800 ' + H * 0.12 + 'px ' + YAZI; sag = c.measureText(v.dugme).width + H * 0.12 * 2.4 + m; }
        if (!serit) obek(c, [{ t: 'yazi', m: v.baslik || '', b: 1, k: 800, r: yazi, satir: 2 }], m, m, W - 2 * m, bb - m * 0.4, true, H * 0.13);
        var alt = !serit && v.dugme ? H * 0.2 : 0, sw = (W - bas - m - sag) / n, y0 = serit ? 0 : m + bb, hh = H - y0 - (serit ? 0 : m) - alt;
        l.forEach(function (t, i) { var r = serit ? H * 0.17 : Math.min(hh * 0.27, sw * 0.16), x0 = bas + sw * i; if (serit) { simge(c, i, x0 + r * 1.2, H / 2, r, vYazi, T.vurgu); obek(c, [{ t: 'yazi', m: t, b: 1, k: 700, r: yazi, satir: 2 }], x0 + r * 2.7, 0, sw - r * 3.1, H, false, H * 0.15); } else { simge(c, i, x0 + sw / 2, y0 + r, r, vYazi, T.vurgu); obek(c, [{ t: 'yazi', m: t, b: 1, k: 700, r: yazi, satir: 2 }], x0 + sw * 0.05, y0 + r * 2.1, sw * 0.9, hh - r * 2.1, true, H * 0.062); } });
        if (sag) obek(c, [{ t: 'dugme', m: v.dugme, b: 1, k: 800, z: T.vurgu, r: vYazi }], W - sag - m * 0.4, 0, sag, H, true, H * 0.12); else if (alt) obek(c, [{ t: 'dugme', m: v.dugme, b: 1, k: 800, z: T.vurgu, r: vYazi }], m, H - m - alt * 0.9, W - 2 * m, alt * 0.9, true, H * 0.055);
      }
    }
  }
  function rgb(r) { var n = parseInt(r.slice(1), 16); return [n >> 16, n >> 8 & 255, n & 255].join(','); }
  function karart(r, k) { return '#' + rgb(r).split(',').map(function (x) { return ('0' + Math.round(x * k).toString(16)).slice(-2); }).join(''); }
  /** Tuval yazı tipini beklemez: çizmeden önce bir kez yüklenir. */
  function yaziTipi() { return document.fonts ? Promise.all([500, 600, 700, 800].map(function (k) { return document.fonts.load(k + ' 20px "Plus Jakarta Sans"', 'Şğıİöüç'); })).catch(function () {}) : Promise.resolve(); }

  window.ReklamSablon = { SABLONLAR: SABLONLAR, TEMALAR: TEMALAR, ALAN: ALAN, bul: function (id) { return bul(SABLONLAR, id); }, ciz: ciz, yaziTipi: yaziTipi };
})();
