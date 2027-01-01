/* Reklam Merkezi — önizleme penceresi: bir reklamı, çıkacağı yerin kendi ekranında gösterir.
 *
 * Netice Optik, Sınav, Kolluk, Berrak ve Çook: uygulamanın gerçek ekran görüntüsü (yer/, üretici: tool/site/reklam_yerleri.py),
 * reklam tam yerine çizilir. neticeoptik.com: sayfanın kendisi (?reklam-onizle=1). SepetMix: temsilî ekran.
 */
window.MerkezOnizle = function (M) {
  'use strict';
  var C = M.C, esc = M.esc, YER = window.ReklamYerleri || {}, zamanlar = [], kap = null, geri = null;
  var BOY = { tel: [412, 892], pc: [1440, 900] };

  // ---------- Kayıt → çizilecek içerik ----------
  function videoMu(u) { return /\.(mp4|mov|m4v|webm)(\?|$)/i.test(u || ''); }
  /** Projenin listesindeki bir kaydı ortak biçime çevirir. */
  function icerik(p, r, alan) {
    if (p.tip === 'site') return { site: r };
    if (p.tip === 'cook') {
      var cv = r.tur === 'video';
      return { tur: cv ? 'video' : (r.dosyalar || []).length > 1 ? 'slider' : 'gorsel', resimler: r.dosyalar || [r.dosya], video: r.dosya, poster: r.kapak, gecis: C.GECISLER[(Number(r.gecis) || 1) - 1] ? C.GECISLER[(Number(r.gecis) || 1) - 1].id : 'kaydir', sure: Number(r.sure) || 3, yerlesim: r.kirp ? 'doldur' : 'renkli', zemin: '#000', oran: cv ? 16 / 9 : 0, dugme: r.buton, kod: r.indirim };
    }
    var video = r.tur === 'video' || videoMu(r.dosya);
    if (p.tip === 'sepetmix') {
      var ayar = ((M.S.listeler.sepetmix || {}).alanlar || {})[alan] || {}, l = [r.dosya].concat((r.ekler || []).map(function (e) { return e.dosya; }));
      var o = /^(\d+):(\d+)$/.exec(r.oran || '');
      return { tur: video ? 'video' : l.length > 1 ? 'slider' : 'gorsel', resimler: l, video: r.dosya, gecis: (C.GECISLER.filter(function (g) { return g.sepet === ayar.efekt; })[0] || C.GECISLER[0]).id, sure: ayar.sure || 4, yerlesim: video && r.yerlesim !== 'sigdir' ? 'doldur' : 'renkli', zemin: '#000', oran: o ? o[1] / o[2] : 0 };
    }
    return { tur: video ? 'video' : (r.gorseller || []).length > 1 ? 'slider' : 'gorsel', resimler: r.gorseller || [r.dosya], video: r.dosya, gecis: r.gecis || 'kaydir', sure: r.sure || 4, yerlesim: r.videoYerlesim || 'doldur', odak: r.videoOdak, zemin: r.videoZemin, dugme: r.dugme, kod: r.kod };
  }
  /** Kampanyanın bir yerdeki içeriği; dosyalar(k, ölçü) o ölçünün adreslerini verir (yayında ya da henüz yüklenmemiş). */
  async function kampanyaIcerigi(k, p, alan, dosyalar) {
    var x = C.parcalar(k).filter(function (y) { return (y.hedefler[p.id] || []).indexOf(alan) >= 0; })[0] || C.parcalar(k)[0];
    x = Object.assign({}, x, { hedefler: {}, dosya: {}, aktif: true, baslangic: '', bitis: '', geriSayim: false });
    x.hedefler[p.id] = [alan];
    for (var o of C.gerekenOlculer(x, M.PROJELER)) x.dosya[o] = await dosyalar(x, o);
    if (x.tur === 'video') x.poster = await dosyalar(x, 'poster');
    if (p.tip === 'cook') {
      var olcu = C.alanOlcu(x, p, C.alanBul(p, alan));
      return icerik(p, { tur: x.tur === 'video' ? 'video' : 'gorsel', dosya: x.dosya[olcu][0], dosyalar: x.dosya[olcu], kapak: x.poster, gecis: C.secenek(C.GECISLER, x.gecis).cook, sure: x.sure, kirp: /^(kirp|uzat)$/.test(C.videoModu(x, olcu)), buton: x.dugme, indirim: x.kod }, alan);
    }
    var r = C.kayitlar(x, p, [])[0], i = icerik(p, r, alan);
    if (p.tip === 'sepetmix' && x.tur === 'slider' && x.ortakGecis) i.gecis = C.secenek(C.GECISLER, x.gecis).id;
    return i;
  }

  // ---------- Reklamın çizimi ----------
  function el(tag, cls, metin) { var e = document.createElement(tag); if (cls) e.className = cls; if (metin) e.textContent = metin; return e; }
  function resim(u) { var i = el('img'); i.alt = ''; i.src = u; return i; }
  function reklam(i) {
    var k = el('div', 'oz-reklam'); if (i.tur === 'bos') { k.classList.add('bos'); k.appendChild(el('span', '', 'Reklamınız burada')); return k; }
    if (i.tur === 'video') {
      if (i.yerlesim === 'bulanik' && i.poster) { var z = resim(i.poster); z.className = 'oz-zemin'; k.appendChild(z); }
      k.style.background = i.yerlesim === 'renkli' ? i.zemin || '#000' : '#111';
      var v = el('video'); v.muted = v.loop = v.playsInline = v.autoplay = true; if (i.poster) v.poster = i.poster; v.src = i.video;
      v.style.objectFit = { doldur: 'cover', uzat: 'fill' }[i.yerlesim] || 'contain';
      v.style.objectPosition = { ust: 'top', alt: 'bottom', sol: 'left', sag: 'right' }[i.odak] || 'center';
      k.appendChild(v); v.play().catch(function () {});
    } else if (i.tur === 'slider') M.slaytKur(k, i.resimler.map(resim), i.gecis, i.sure, zamanlar);
    else k.appendChild(resim(i.resimler[0]));
    if (i.dugme) k.appendChild(el('span', 'oz-dugme', i.dugme));
    if (i.kod) k.appendChild(el('span', 'oz-kod', i.kod));
    k.appendChild(el('span', 'oz-etiket', 'Reklam')); k.appendChild(el('span', 'oz-carpi', '✕'));
    return k;
  }

  // ---------- Ekranlar ----------
  function goruntuVar(p, cihaz, alan) { return !!(((YER[p.id] || {})[cihaz] || {})[alan]); }
  function gercekEkran(p, cihaz, alan, i) {
    var b = BOY[cihaz], y = YER[p.id][cihaz][alan], s = el('div', 'oz-ekran');
    var g = resim('yer/' + p.id + '_' + cihaz + '_' + String(alan).replace(/\//g, '_') + '.webp?v=' + YER.surum); g.className = 'oz-goruntu'; s.appendChild(g);
    var x = y[0] * b[0], w = y[2] * b[0], h = i.oran ? w / i.oran : y[3] * b[1], u = Math.min(y[1] * b[1], b[1] - h);
    if (h > b[1] * 0.9) { w = w * b[1] * 0.9 / h; x += (y[2] * b[0] - w) / 2; h = b[1] * 0.9; u = b[1] * 0.05; }
    var r = reklam(i); r.style.cssText += ';left:' + x + 'px;top:' + Math.max(0, u) + 'px;width:' + w + 'px;height:' + h + 'px';
    if (h < 90) r.classList.add('ince');
    s.appendChild(r); return s;
  }
  function sepetEkran(alan, i) {
    var a = C.alanBul(M.proje('sepetmix'), alan), o = C.OLCULER[a.olcu], oran = i.oran || o.en / o.boy;
    var s = el('div', 'oz-ekran oz-sepet'), yer = function () { var r = reklam(i); r.classList.add('akista'); r.style.aspectRatio = String(oran); if (oran > 4) r.classList.add('ince'); return r; };
    var urunler = function (n) { var g = el('div', 'oz-urunler'); for (var j = 0; j < n; j++) g.innerHTML += '<div><i></i><b></b><b style="width:55%"></b></div>'; return g; };
    var ekle = function (l) { l.forEach(function (x) { govde.appendChild(x); }); }, baslik = function (t) { return el('h4', '', t); }, govde = el('div', 'oz-govde');
    s.innerHTML = '<div class="oz-sepet-ust"><img src="/img/diger/sepetmix_yazi.png" alt=""><div class="oz-arama">Ürün, kategori ya da marka ara</div></div>';
    if (alan === 'ust') s.appendChild(yer());
    if (alan === 'vitrin') { ekle([baslik('Kategoriler'), yer()]); var k = el('div', 'oz-kategoriler'); 'Ev ve Yaşam|Elektronik|Moda|Oto|Bahçe|Kozmetik|Spor|Oyuncak|Kırtasiye'.split('|').forEach(function (t) { k.appendChild(el('span', '', t)); }); ekle([k]); }
    else if (alan === 'hesap') { ekle([baslik('Hesabım'), yer()]); 'Siparişlerim|Favorilerim|Adreslerim|Kuponlarım|Yardım|Ayarlar'.split('|').forEach(function (t) { ekle([el('div', 'oz-satir', t)]); }); }
    else if (alan === 'ana_ici') ekle([baslik('Öne çıkanlar'), urunler(2), yer(), baslik('Yeni gelenler'), urunler(4)]);
    else if (alan === 'liste_arasi') ekle([baslik('Ev ve Yaşam'), urunler(4), yer(), urunler(2)]);
    else if (alan === 'urun_ici') ekle([el('div', 'oz-buyuk'), baslik('Ürün ayrıntısı'), el('div', 'oz-satir', 'Açıklama'), yer(), el('div', 'oz-satir', 'Yorumlar')]);
    else ekle([baslik('Öne çıkanlar'), urunler(6)]);
    s.appendChild(govde);
    if (alan === 'alt') s.appendChild(yer());
    var alt = el('div', 'oz-sepet-alt'); 'Ana sayfa|Kategoriler|Sepet|Hesabım'.split('|').forEach(function (t, n) { var x = el('span', (alan === 'vitrin' ? n === 1 : alan === 'hesap' ? n === 3 : n === 0) ? 'on' : '', t); alt.appendChild(x); }); s.appendChild(alt);
    if (alan === 'acilis') { var p = el('div', 'oz-perde'), y = yer(); if (oran > 1) y.style.width = '92%'; p.appendChild(y); s.appendChild(p); }
    return s;
  }
  /** Reklam yerleri listesi için SepetMix ekranının küçültülmüş hâli. */
  function sepetKucuk(alan) {
    var k = el('span', 'yr yr-tel yr-canli'), s = sepetEkran(alan, { tur: 'bos' }); s.setAttribute('aria-hidden', 'true');
    k.appendChild(s); k.appendChild(el('em', '', 'Telefon')); return k;
  }
  function siteEkran(p, cihaz, alan, i) {
    var a = C.alanBul(p, alan), sayfa = alan.replace(/_(ust|orta|alt|yapiskan|kose)$/, ''), f = el('iframe', 'oz-site');
    var tam = function (u) { return !u || /^(blob|data|https):/.test(u) ? u : C.RAW + 'reklam/site_' + u; };
    var k = i.site ? JSON.parse(JSON.stringify(i.site)) : { tur: 'metin', baslik: 'Reklamınız burada', metin: a.ad, tema: 'zumrut' };
    ['gorsel', 'mobilGorsel', 'geceGorsel', 'video', 'videoMobil', 'poster', 'logo'].forEach(function (x) { if (k[x]) k[x] = tam(k[x]); });
    (k.slaytlar || []).forEach(function (x) { x.gorsel = tam(x.gorsel); x.mobil = tam(x.mobil); });
    Object.assign(k, { id: 'onizleme', durum: 'aktif', alanlar: [alan], baslangic: '', bitis: '', diller: [], ulkeler: [], cihaz: 'hepsi', gunler: [], saat: null, siklik: 0, gorselB: '' });
    sessionStorage.setItem('netice_reklam_onizle', JSON.stringify(k));
    f.title = 'neticeoptik.com'; f.src = '/' + (sayfa === 'tum' ? 'index' : sayfa) + '.html?reklam-onizle=1';
    return f;
  }

  // ---------- Pencere ----------
  function kapat() { zamanlar.forEach(clearInterval); zamanlar = []; if (kap) kap.remove(); kap = null; document.removeEventListener('keydown', tus); window.removeEventListener('resize', sigdir); if (geri && geri.isConnected) geri.focus(); }
  var git = function () {}, sigdir = function () {};
  function tus(e) { if (e.key === 'Escape') { e.stopPropagation(); kapat(); } else if (e.key === 'ArrowRight' && !/SELECT|INPUT/.test(e.target.tagName)) git(1); else if (e.key === 'ArrowLeft' && !/SELECT|INPUT/.test(e.target.tagName)) git(-1); }
  /** yerler: [{p: projeId, alan, icerik: () => içerik | söz}] */
  function ac(baslik, yerler, sec) {
    kapat(); geri = document.activeElement;
    if (!yerler.length) { M.bildir('Bu reklam şu an hiçbir yerde görünmüyor: seçildiği yer uygulamada yok.', true); return; }
    var su = Math.max(0, sec || 0), cihaz = window.__ozCihaz || 'tel', sira = 0;
    kap = el('div', 'oz'); kap.setAttribute('role', 'dialog'); kap.setAttribute('aria-modal', 'true'); kap.setAttribute('aria-label', 'Önizleme');
    var ad = function (y) { var a = C.alanBul(M.proje(y.p), y.alan); return a ? a.ad : y.alan; };
    var gruplar = M.PROJELER.map(function (p) { return [p, yerler.map(function (y, n) { return [y, n]; }).filter(function (x) { return x[0].p === p.id; })]; }).filter(function (g) { return g[1].length; });
    kap.innerHTML = '<div class="oz-bas"><div><b>' + esc(baslik) + '</b><small id="oz-alt"></small></div><div class="oz-cihaz" role="group" aria-label="Cihaz"><button type="button" data-cihaz="tel">Telefon</button><button type="button" data-cihaz="pc">Bilgisayar</button></div><button class="ry-ikon" type="button" data-oz-kapat aria-label="Önizlemeyi kapat">✕</button></div>' +
      '<div class="oz-orta"><nav class="oz-liste" aria-label="Reklam yerleri">' + gruplar.map(function (g) { return '<div class="oz-grup">' + M.nisan(g[0]) + '<b>' + esc(g[0].ad) + '</b></div>' + g[1].map(function (x) { return '<button type="button" data-n="' + x[1] + '">' + esc(ad(x[0])) + '</button>'; }).join(''); }).join('') + '</nav>' +
      '<div class="oz-alan"><div class="oz-kutu"><div class="oz-sahne"></div></div></div></div>' +
      '<div class="oz-dip"><button class="btn ghost" type="button" data-git="-1">‹ Önceki yer</button><select aria-label="Reklam yeri">' + gruplar.map(function (g) { return '<optgroup label="' + esc(g[0].ad) + '">' + g[1].map(function (x) { return '<option value="' + x[1] + '">' + esc(ad(x[0])) + '</option>'; }).join('') + '</optgroup>'; }).join('') + '</select><span class="oz-not" id="oz-not"></span><button class="btn ghost" type="button" data-git="1">Sonraki yer ›</button></div>';
    document.body.appendChild(kap);
    sigdir = function () {
      if (!kap) return; var alan = M.$('.oz-alan', kap), c = M.$('.oz-sahne', kap).dataset.cihaz || 'tel', b = BOY[c], s = Math.min(1, (alan.clientWidth - 32) / b[0], (alan.clientHeight - 32) / b[1]);
      var ku = M.$('.oz-kutu', kap), sa = M.$('.oz-sahne', kap); ku.className = 'oz-kutu ' + c; ku.style.width = b[0] * s + 'px'; ku.style.height = b[1] * s + 'px'; sa.style.width = b[0] + 'px'; sa.style.height = b[1] + 'px'; sa.style.transform = 'scale(' + s + ')';
    };
    function ciz() {
      var y = yerler[su], p = M.proje(y.p), a = C.alanBul(p, y.alan), bu = ++sira, sahne = M.$('.oz-sahne', kap), c = cihaz, not = '';
      if (p.tip === 'sepetmix') c = 'tel';
      else if (p.tip !== 'site' && !goruntuVar(p, c, y.alan)) c = c === 'tel' ? 'pc' : 'tel';
      if (p.tip === 'site' && a && a.bicim === 'kose' && c === 'tel') { c = 'pc'; not = 'Köşe kutusu telefonda çıkmaz.'; }
      if (p.tip === 'sepetmix') not = 'SepetMix ekranı temsilîdir; reklamın yeri ve oranı gerçektir.';
      else if (p.tip === 'site') not = 'Sitenin kendisi.';
      else if (!not) not = 'Uygulamanın gerçek ekranı.' + (c !== cihaz ? ' Bu yer yalnız ' + (c === 'tel' ? 'telefonda' : 'bilgisayarda') + ' gösterilebiliyor.' : '');
      if (p.id === 'cook' && y.alan === '37') not = 'Bu bölüm yalnız Ramazan ayında açılır; reklam burada ana sayfadaki en yakın yerde gösteriliyor.';
      if (a && a.kilit) not = a.kilit;
      M.$$('[data-cihaz]', kap).forEach(function (b) { if (b.tagName === 'BUTTON') { b.setAttribute('aria-pressed', String(b.dataset.cihaz === c)); b.disabled = p.tip === 'sepetmix' && b.dataset.cihaz === 'pc'; } });
      M.$$('.oz-liste button', kap).forEach(function (b) { var bu_ = +b.dataset.n === su; if (bu_) { b.setAttribute('aria-current', 'true'); b.scrollIntoView({ block: 'nearest' }); } else b.removeAttribute('aria-current'); });
      M.$('select', kap).value = su; M.$('#oz-not', kap).textContent = not; M.$('#oz-alt', kap).textContent = p.ad + ' · ' + ad(y) + (a && a.aciklama ? ' · ' + a.aciklama : '') + (a ? ' · ' + C.yerOlculeri(p, a).map(function (x) { var u = C.OLCULER[x[1]]; return (x[0] ? x[0] + ' ' : '') + C.oranYazi(x[1]) + ' (' + u.en + '×' + u.boy + ')'; }).join(', ') : '');
      zamanlar.forEach(clearInterval); zamanlar = []; sahne.innerHTML = '<div class="oz-bekle">Hazırlanıyor…</div>'; sahne.dataset.cihaz = c; sigdir();
      Promise.resolve().then(y.icerik).then(function (i) {
        if (!kap || bu !== sira) return;
        i = i || { tur: 'bos' };
        var e = p.tip === 'site' ? siteEkran(p, c, y.alan, i) : p.tip === 'sepetmix' ? sepetEkran(y.alan, i) : goruntuVar(p, c, y.alan) ? gercekEkran(p, c, y.alan, i) : el('div', 'oz-bekle', 'Bu yerin ekran görüntüsü yok.');
        sahne.innerHTML = ''; sahne.appendChild(e);
      }).catch(function (e) { if (kap && bu === sira) { sahne.innerHTML = ''; sahne.appendChild(el('div', 'oz-bekle', e.message)); } });
    }
    git = function (n) { su = (su + n + yerler.length) % yerler.length; ciz(); };
    M.$$('.oz-liste button', kap).forEach(function (b) { b.onclick = function () { su = +b.dataset.n; ciz(); }; });
    M.$$('button[data-cihaz]', kap).forEach(function (b) { b.onclick = function () { cihaz = window.__ozCihaz = b.dataset.cihaz; ciz(); }; });
    M.$$('[data-git]', kap).forEach(function (b) { b.onclick = function () { git(+b.dataset.git); }; });
    M.$('select', kap).onchange = function (e) { su = +e.target.value; ciz(); };
    M.$('[data-oz-kapat]', kap).onclick = kapat; kap.onclick = function (e) { if (e.target.classList.contains('oz-alan')) kapat(); };
    document.addEventListener('keydown', tus); window.addEventListener('resize', sigdir);
    M.$('[data-oz-kapat]', kap).focus(); ciz();
  }

  /** Kampanya: seçili yerlerin hepsi. dosyalar verilmezse yayındaki dosyalar kullanılır. */
  function kampanya(k, dosyalar, sec) {
    var yayindan = function (x, o) { var y = o === 'poster' ? x._d.poster : x._d.dosya[o]; if (!y) throw new Error('Bu ölçü henüz hazırlanmamış.'); return Array.isArray(y) ? y.map(function (u) { return C.RAW + u; }) : C.RAW + y; };
    var l = [], su = 0;
    M.PROJELER.forEach(function (p) { (k.hedefler[p.id] || []).forEach(function (a) {
      if (!C.alanBul(p, a)) return;
      if (sec && sec.p === p.id && sec.alan === a) su = l.length;
      l.push({ p: p.id, alan: a, icerik: function () {
        var asil = C.parcalar(k).filter(function (y) { return (y.hedefler[p.id] || []).indexOf(a) >= 0; })[0];
        return kampanyaIcerigi(k, p, a, dosyalar || function (x, o) { x._d = asil; return yayindan(x, o); });
      } });
    }); });
    ac(k.ad || 'Yeni reklam', l, su);
  }
  /** Projenin kendi panelinden girilmiş kayıt (M.projeKayitlari satırı). */
  function eski(p, r, sec) { ac(r.ad, r.alanlar.map(function (a) { return { p: p.id, alan: a, icerik: function () { return icerik(p, r.ham, a); } }; }), Math.max(0, r.alanlar.indexOf(sec))); }
  function yer(p, alan) { ac('Reklam yeri', p.alanlar.map(function (a) { return { p: p.id, alan: a.id, icerik: function () { return { tur: 'bos' }; } }; }), p.alanlar.map(function (a) { return a.id; }).indexOf(alan)); }
  return { sepetKucuk: sepetKucuk, kampanya: kampanya, eski: eski, yer: yer, kapat: kapat, acik: function () { return !!kap; } };
};
