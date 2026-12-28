/* Reklam Merkezi — tek yerden bütün projelere reklam.
 *
 * GitHub'daki listeler (Netice, Sınav, Kolluk, site, SepetMix) yayın anahtarıyla doğrudan güncellenir;
 * Çook Tatlı Hayat'ın kendi yönetim ucuna sitemizin sunucusu üzerinden gidilir (_worker.js /yonetim-cook).
 * Kampanyanın kendisi `reklamlar` dalında reklam/merkez.json, dosyaları reklam/site_merkez/ içindedir.
 * Kurallar (hangi projeye hangi kayıt yazılır): merkez-cekirdek.js.
 */
(function () {
  'use strict';
  var C = window.ReklamCekirdek;
  var PROJELER = C.projeler(window.ReklamAlanlari, window.NeticeReklam.ALANLAR);
  var SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev';
  var COOK_LISTE = 'https://www.cooktatlihayat.com/mobil-reklam.php';
  var DILLER = { en: 'English', de: 'Deutsch', fr: 'Français', es: 'Español', it: 'Italiano', pt: 'Português', ru: 'Русский', ar: 'العربية', az: 'Azərbaycanca', zh: '中文', ja: '日本語', ko: '한국어', hi: 'हिन्दी', id: 'Indonesia' };
  // Tanıtılan ürün: hazır bağlantı; kendi uygulamasında gösterilmesin diye o proje kendiliğinden seçilmez.
  var TANITIM = [
    ['netice', 'Netice Optik', 'https://www.neticeoptik.com/'],
    ['sinav', 'Netice Sınav', 'https://www.neticeoptik.com/netice-sinav'],
    ['kolluk', 'Netice Kolluk', 'https://www.neticeoptik.com/netice-kolluk'],
    ['sepetmix', 'SepetMix', 'https://www.sepetmix.com/'],
    ['cook', 'Çook Tatlı Hayat', 'https://play.google.com/store/apps/details?id=co.median.android.yeexkkp'],
    ['', 'Başka bir marka', ''],
  ];
  var SEKMELER = [
    ['genel', 'Projeler', 'Bağlantılar ve yayındaki reklam sayıları', '<path d="M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z"/>'],
    ['reklamlar', 'Reklamlarım', 'Buradan yayınlanan reklamlar: düzenleyin, durdurun, silin', '<path d="M3 11l15-6v14L3 13z"/><path d="M7 13v5a2 2 0 0 0 4 0v-4"/>'],
    ['verenler', 'Reklam verenler', 'Sitede ve uygulamalarda "Reklam verin" formunu dolduranlar', '<path d="M4 4h16v12H8l-4 4z"/><path d="M8 9h8M8 12h5"/>'],
    ['digerleri', 'Eski reklamlar', 'Projelerin kendi panellerinden girilmiş reklamlar', '<path d="M4 6h16M4 12h16M4 18h16"/>'],
  ];

  var S = { anahtar: '', sepetAnahtar: '', cookJeton: '', kullanici: null, sekme: 'genel', merkez: { kampanyalar: [] }, listeler: {}, izin: {}, cook: null, ozet: {}, cookOzet: {}, basvurular: null, basvuruHata: false, blob: {}, suz: 'netice', mesgul: false };

  // ---------- yardımcılar ----------
  function $(s, k) { return (k || document).querySelector(s); }
  function $$(s, k) { return Array.prototype.slice.call((k || document).querySelectorAll(s)); }
  function esc(s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }
  function kopya(x) { return JSON.parse(JSON.stringify(x)); }
  function sayi(n) { return Math.round(n || 0).toLocaleString('tr-TR'); }
  function bekle(ms) { return new Promise(function (r) { setTimeout(r, ms); }); }
  function bugun() { var d = new Date(), p = function (n) { return (n < 10 ? '0' : '') + n; }; return d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate()); }
  function trTarih(s) { return s ? s.split('-').reverse().join('.') : ''; }
  function proje(id) { return PROJELER.filter(function (p) { return p.id === id; })[0]; }
  function nisan(p) { return '<span class="rm-nisan" style="--renk:' + p.renk + '">' + esc(p.ad.slice(0, 1).toUpperCase()) + '</span>'; }
  function sakla(ad, deger) {
    var kalici = localStorage.getItem('netice_reklam_anahtar') != null;
    [localStorage, sessionStorage].forEach(function (d) { d.removeItem(ad); });
    if (deger) (kalici ? localStorage : sessionStorage).setItem(ad, deger);
  }
  function oku(ad) { return localStorage.getItem(ad) || sessionStorage.getItem(ad) || ''; }
  var bz;
  function bildir(m, hata) {
    var b = $('#bildirim'); b.textContent = m; b.className = 'ry-bildirim acik' + (hata ? ' hata' : '');
    clearTimeout(bz); bz = setTimeout(function () { b.className = 'ry-bildirim'; }, hata ? 7000 : 3500);
  }
  function guvenliAdres(u) { return /^https:\/\//.test(u || '') ? u : ''; }

  // ---------- GitHub ----------
  function anahtarFor(depo) { return depo === C.DEPO ? S.anahtar : S.sepetAnahtar || S.anahtar; }
  function gh(depo, yol, ayar) {
    ayar = ayar || {};
    var h = { Authorization: 'Bearer ' + anahtarFor(depo), Accept: 'application/vnd.github+json', 'X-GitHub-Api-Version': '2022-11-28' };
    if (ayar.body) h['Content-Type'] = 'application/json';
    return fetch('https://api.github.com' + (depo ? '/repos/' + depo : '') + yol, { method: ayar.method || 'GET', headers: h, body: ayar.body ? JSON.stringify(ayar.body) : undefined, cache: 'no-store' });
  }
  function b64(buf) {
    var bytes = new Uint8Array(buf), s = '';
    for (var i = 0; i < bytes.length; i += 0x8000) s += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
    return btoa(s);
  }
  function b64Metin(b) {
    var bin = atob(b.replace(/\s/g, '')), arr = new Uint8Array(bin.length);
    for (var i = 0; i < bin.length; i++) arr[i] = bin.charCodeAt(i);
    return new TextDecoder().decode(arr);
  }
  async function dosyaOku(depo, dosya) {
    var r = await gh(depo, '/contents/' + dosya + '?ref=' + C.DAL);
    if (r.status === 404) return { veri: {}, sha: null };
    if (!r.ok) throw new Error('Liste okunamadı (' + r.status + ')');
    var j = await r.json(), icerik = j.content;
    if (!icerik) { // 1 MB'tan büyük dosya
      var b = await gh(depo, '/git/blobs/' + j.sha);
      if (!b.ok) throw new Error('Liste okunamadı (' + b.status + ')');
      icerik = (await b.json()).content;
    }
    // Bozuk ya da boş okunan listenin üstüne asla yazılmaz.
    var v = JSON.parse(b64Metin(icerik));
    if (!v || typeof v !== 'object' || Array.isArray(v)) throw new Error('Liste beklenen biçimde değil');
    return { veri: v, sha: j.sha };
  }
  /** Listeyi taze okur, değiştirir, yazar; arada başkası yazdıysa yeniden dener. */
  async function dosyaGuncelle(depo, dosya, mesaj, degistir) {
    for (var deneme = 0; ; deneme++) {
      var d = await dosyaOku(depo, dosya), yeni = degistir(d.veri);
      if (!yeni) return d.veri;
      var r = await gh(depo, '/contents/' + dosya, { method: 'PUT', body: { message: mesaj, branch: C.DAL, sha: d.sha || undefined, content: b64(new TextEncoder().encode(JSON.stringify(yeni, null, 1))) } });
      if (r.ok) return yeni;
      if ((r.status === 409 || r.status === 422) && deneme < 4) { await bekle(600 * (deneme + 1)); continue; }
      if (r.status === 401 || r.status === 403 || r.status === 404) throw new Error('Yayın anahtarının bu projeye yazma izni yok');
      throw new Error('Liste yazılamadı (' + r.status + ')');
    }
  }
  async function dosyaYukle(yol, blob) {
    var icerik = b64(await blob.arrayBuffer());
    for (var deneme = 0; ; deneme++) {
      var r = await gh(C.DEPO, '/contents/' + yol, { method: 'PUT', body: { message: 'Reklam Merkezi dosyası', branch: C.DAL, content: icerik } });
      if (r.ok) { S.blob[yol] = blob; return yol; }
      if (r.status === 409 && deneme < 4) { await bekle(600 * (deneme + 1)); continue; }
      throw new Error('Dosya yüklenemedi (' + r.status + ')');
    }
  }
  async function blobAl(yol) {
    if (S.blob[yol]) return S.blob[yol];
    var r = await fetch(C.RAW + yol);
    if (!r.ok) throw new Error('Reklam dosyası okunamadı (' + r.status + ')');
    var b = await r.blob();
    return S.blob[yol] = new Blob([b], { type: /\.mp4$/.test(yol) ? 'video/mp4' : 'image/jpeg' });
  }
  /** Kampanyanın artık kullanmadığı dosyaları siler (yalnız bu kampanyanın adını taşıyanlar). */
  async function temizle(k, silindi) {
    try {
      var r = await gh(C.DEPO, '/contents/' + C.MERKEZ_MEDYA.replace(/\/$/, '') + '?ref=' + C.DAL);
      if (!r.ok) return;
      var metin = silindi ? '' : JSON.stringify(k), l = await r.json();
      for (var e of l) {
        if (e.name.indexOf(k.id + '_') !== 0 || metin.indexOf(e.path) >= 0) continue;
        await gh(C.DEPO, '/contents/' + e.path, { method: 'DELETE', body: { message: 'Eski reklam dosyası silindi', branch: C.DAL, sha: e.sha } });
      }
    } catch (e2) { /* sonraki yayında yeniden denenir */ }
  }

  // ---------- Çook Tatlı Hayat ----------
  async function cook(islem, alanlar) {
    var f = new FormData();
    f.append('islem', islem);
    if (islem !== 'giris') f.append('jeton', S.cookJeton);
    Object.keys(alanlar || {}).forEach(function (a) {
      var v = alanlar[a];
      if (v instanceof Blob) f.append(a, v, a + (v.type === 'video/mp4' ? '.mp4' : '.jpg')); else f.append(a, v == null ? '' : v);
    });
    var r = await fetch('/yonetim-cook', { method: 'POST', headers: { Authorization: 'Bearer ' + S.anahtar }, body: f });
    var j = await r.json().catch(function () { return null; });
    if (r.status === 401 && islem !== 'giris') { S.cookJeton = ''; S.izin.cook = false; sakla('rm_cook_jeton', ''); }
    if (!j || !j.ok) throw new Error((j && j.hata) || 'Çook Tatlı Hayat sunucusu yanıt vermedi (' + r.status + ')');
    return j;
  }
  async function cookListe() {
    var acik = [];
    try { acik = await (await fetch(COOK_LISTE + '?t=' + Date.now())).json(); } catch (e) {}
    var l = (Array.isArray(acik) ? acik : []).map(function (r) {
      return { id: Number(String(r.id).replace(/^m/, '')), alan: r.alan, tur: r.video ? 'video' : 'gorsel', dosya: r.resim || r.video, kapak: r.resim, link: r.link, aktif: r.aktif, gosterim: r.gosterim, gecis: r.gecis, sure: r.sure, bitis: r.bitis };
    });
    if (S.cookJeton) {
      var tam = (await cook('liste')).reklamlar || [], var_ = {};
      tam.forEach(function (r) { var_[r.id] = 1; });
      // "liste" en yeni 200 kaydı verir; daha eskiler herkese açık listeden tamamlanır.
      var enEski = tam.length >= 200 ? Math.min.apply(null, tam.map(function (r) { return r.id; })) : 0;
      l = tam.concat(l.filter(function (r) { return !var_[r.id] && r.id < enEski; }));
    }
    return S.cook = l;
  }
  function cookImza(k, olcu) { // değişirse o yerdeki kayıtlar yenilenir
    var ek = k.tur === 'video' ? [k.ses === 'sesli', cookKirp(k, olcu)] : k.tur === 'slider' && k.ortakGecis ? [k.gecis, k.sure] : [];
    return [k.tur].concat(ek, k.dosya[olcu] || []).join('|');
  }
  function cookKirp(k, olcu) { return /^(kirp|uzat)$/.test(C.videoModu(k, olcu)) ? 1 : 0; }
  async function cookYayinla(k, p, kaydet, bilgi) {
    if (!S.cookJeton) throw new Error('Önce Projeler sayfasından Çook Tatlı Hayat\'a giriş yapın');
    k.cook = k.cook || {};
    var hedef = k.hedefler.cook || [], liste = await cookListe();
    var ortak = { link: k.baglanti, baslangic: trTarih(k.baslangic), bitis: trTarih(k.bitis), buton: k.dugme, indirim: k.kod, geri_sayim: k.geriSayim && k.bitis ? 1 : 0 };
    async function silHepsi(idler) { for (var id of idler) await cook('sil', { id: id }); }
    for (var alan of Object.keys(k.cook)) {
      if (hedef.indexOf(alan) >= 0) continue;
      await silHepsi(k.cook[alan].id); delete k.cook[alan];
    }
    var n = 0;
    for (var a of hedef) {
      bilgi('Yer ' + (++n) + '/' + hedef.length + ': ' + C.alanBul(p, a).ad);
      var olcu = C.alanOlcu(k, p, C.alanBul(p, a)), imza = cookImza(k, olcu), eski = k.cook[a];
      if (eski && eski.imza === imza && eski.tamam) {
        for (var e = 0; e < eski.id.length; e++) { await cook('duzenle', Object.assign({ id: eski.id[e] }, ortak, { link: C.slaytBaglantisi(k, e) })); await cook('durum', { id: eski.id[e], aktif: k.aktif ? 1 : 0 }); }
        continue;
      }
      // Yarım kalmış ya da dosyası değişmiş yer: eskisi, yenileri eklendikten sonra silinir.
      var silinecek = eski ? eski.id.concat(eski.silinecek || []) : [];
      var kayit = k.cook[a] = { id: [], imza: imza, tamam: false, silinecek: silinecek };
      // Slider ayarı alandaki bütün reklamlarla ortaktır: istenmedikçe oradaki geçiş ve süre korunur.
      var komsu = liste.filter(function (r) { return String(r.alan) === a && r.gosterim === 'slider' && Number(r.aktif) && silinecek.indexOf(r.id) < 0; })[0];
      var ayar = komsu && !(k.tur === 'slider' && k.ortakGecis) ? { gecis: komsu.gecis, sure: komsu.sure } : k.tur === 'slider' ? { gecis: C.secenek(C.GECISLER, k.gecis).cook, sure: k.sure } : { gecis: 1, sure: 3 };
      var slider = k.tur !== 'video' && (k.tur === 'slider' || komsu);
      for (var s = 0; s < k.dosya[olcu].length; s++) {
        var yol = k.dosya[olcu][s], link = C.slaytBaglantisi(k, s);
        var alanlar = Object.assign({ alan: a, tur: k.tur === 'video' ? 'video' : 'gorsel', gosterim: slider ? 'slider' : 'sabit', gecis: ayar.gecis, sure: ayar.sure, dosya: await blobAl(yol) }, ortak, { link: link });
        if (k.tur === 'video') { alanlar.video_bicim = k.ses === 'sesli' ? 'sesli' : 'dongu'; alanlar.video_kirp = cookKirp(k, olcu); if (k.poster) alanlar.kapak = await blobAl(k.poster); }
        var yeniId = 0, hata = null;
        try { yeniId = Number((await cook('ekle', alanlar)).id) || 0; } catch (e) { hata = e; }
        if (!yeniId) { // Slider eklemede 0 dönebiliyor; bağlantı koptuysa da kayıt oluşmuş olabilir.
          var bilinen = {}; liste.forEach(function (r) { bilinen[r.id] = 1; });
          try {
            var bul = ((await cook('liste')).reklamlar || []).filter(function (r) { return !bilinen[r.id] && String(r.alan) === a && (r.link || '') === link; });
            yeniId = bul.length ? Math.max.apply(null, bul.map(function (r) { return Number(r.id); })) : 0;
          } catch (e) { hata = hata || e; }
        }
        if (!yeniId) { await kaydet(); throw hata || new Error('Eklenen reklamın numarası alınamadı'); }
        kayit.id.push(yeniId);
        liste.push({ id: yeniId, alan: Number(a), link: link, gosterim: slider ? 'slider' : 'sabit', gecis: alanlar.gecis, sure: alanlar.sure, aktif: 1, dosya: guvenliAdres(C.RAW + yol) });
        if (!k.aktif) await cook('durum', { id: yeniId, aktif: 0 });
      }
      await silHepsi(silinecek);
      kayit.tamam = true; delete kayit.silinecek;
      if (n % 8 === 0) await kaydet(); // sayfa kapanırsa eklenenler unutulmasın
    }
  }

  // ---------- Görsel hazırlama ----------
  function resimAc(blob) {
    return new Promise(function (ok, hata) {
      var i = new Image();
      i.onload = function () { ok(i); };
      i.onerror = function () { hata(new Error('Görsel açılamadı. JPG, PNG ya da WebP seçin.')); };
      i.src = URL.createObjectURL(blob);
    });
  }
  function ciz(tuval, kaynak, en, boy, mod) {
    tuval.width = en; tuval.height = boy;
    var c = tuval.getContext('2d'), kw = kaynak.naturalWidth || kaynak.videoWidth, kh = kaynak.naturalHeight || kaynak.videoHeight;
    c.imageSmoothingQuality = 'high'; c.fillStyle = '#fff'; c.fillRect(0, 0, en, boy);
    var kapla = Math.max(en / kw, boy / kh), sigdir = Math.min(en / kw, boy / kh);
    if (mod === 'sigdir') {
      // Bulanık zemin: küçültülüp büyütülür (her tarayıcıda çalışır).
      var z = document.createElement('canvas'); z.width = Math.max(8, Math.round(en / 48)); z.height = Math.max(8, Math.round(boy / 48));
      var zc = z.getContext('2d'), o = Math.max(z.width / kw, z.height / kh);
      zc.fillStyle = '#fff'; zc.fillRect(0, 0, z.width, z.height);
      zc.drawImage(kaynak, (z.width - kw * o) / 2, (z.height - kh * o) / 2, kw * o, kh * o);
      c.drawImage(z, -en * 0.04, -boy * 0.04, en * 1.08, boy * 1.08);
      c.fillStyle = 'rgba(0,0,0,.16)'; c.fillRect(0, 0, en, boy);
    }
    var s = mod === 'sigdir' ? sigdir : kapla;
    c.drawImage(kaynak, (en - kw * s) / 2, (boy - kh * s) / 2, kw * s, kh * s);
  }
  function jpeg(tuval, kalite) { return new Promise(function (ok, hata) { tuval.toBlob(function (b) { if (b) ok(b); else hata(new Error('Görsel hazırlanamadı')); }, 'image/jpeg', kalite || 0.9); }); }
  function videoAc(blob) {
    return new Promise(function (ok, hata) {
      var v = document.createElement('video'), z = setTimeout(function () { hata(new Error('Video açılamadı')); }, 20000);
      v.muted = true; v.playsInline = true; v.preload = 'auto';
      v.onloadeddata = function () { v.currentTime = Math.min(1, (v.duration || 2) / 2); };
      v.onseeked = function () { clearTimeout(z); ok(v); };
      v.onerror = function () { clearTimeout(z); hata(new Error('Video açılamadı. MP4 (H.264) biçiminde bir video seçin.')); };
      v.src = URL.createObjectURL(blob);
    });
  }
  /** Seçilen dosya → düzenleyicideki kaynak. */
  async function kaynakHazirla(dosya, tur) {
    if (tur === 'video') {
      if (dosya.type !== 'video/mp4') throw new Error('Video MP4 olmalı; diğer biçimler bazı telefonlarda oynamaz.');
      var v = await videoAc(dosya);
      return { yeni: dosya, el: v, en: v.videoWidth, boy: v.videoHeight, boyut: dosya.size, saniye: Math.round(v.duration * 10) / 10 };
    }
    if (!/^image\/(jpeg|png|webp|gif|avif)$/.test(dosya.type)) throw new Error('Görsel JPG, PNG ya da WebP olmalı.');
    var i = await resimAc(dosya), o = Math.min(1, 2400 / Math.max(i.naturalWidth, i.naturalHeight)), t = document.createElement('canvas');
    ciz(t, i, Math.round(i.naturalWidth * o), Math.round(i.naturalHeight * o), 'kirp');
    var b = await jpeg(t, 0.92);
    return { yeni: b, el: await resimAc(b), en: t.width, boy: t.height, boyut: b.size };
  }
  async function kaynakYukle(a, tur) {
    if (a.el) return a;
    var b = await blobAl(a.yol);
    a.el = tur === 'video' ? await videoAc(b) : await resimAc(b);
    return a;
  }

  // ---------- Yayın ----------
  function sade(k) { // merkez.json'a yazılacak hâl
    var x = Object.assign({}, k); x.asil = k.asil.map(function (a) { return { yol: a.yol, en: a.en, boy: a.boy, boyut: a.boyut, saniye: a.saniye, baglanti: a.baglanti }; });
    return kopya(x);
  }
  async function medyaHazirla(k, bilgi) {
    var damga = Date.now().toString(36), n = 0;
    for (var a of k.asil) {
      if (a.yol) continue;
      bilgi('Dosya yükleniyor ' + (++n) + '/' + k.asil.length);
      a.yol = await dosyaYukle(C.MERKEZ_MEDYA + k.id + '_' + damga + '_asil' + k.asil.indexOf(a) + (k.tur === 'video' ? '.mp4' : '.jpg'), a.yeni);
    }
    var olculer = C.gerekenOlculer(k, PROJELER), eskiDosya = k.dosya || {}, eskiImza = k.imza || {};
    k.dosya = {}; k.imza = {};
    if (k.tur === 'video') {
      if (!k.poster || eskiImza.poster !== k.asil[0].yol) {
        var v = (await kaynakYukle(k.asil[0], 'video')).el, t0 = document.createElement('canvas'), o0 = Math.min(1, 1280 / v.videoWidth);
        ciz(t0, v, Math.round(v.videoWidth * o0), Math.round(v.videoHeight * o0), 'kirp');
        k.poster = await dosyaYukle(C.MERKEZ_MEDYA + k.id + '_' + damga + '_kapak.jpg', await jpeg(t0));
      }
      k.imza.poster = k.asil[0].yol;
    } else k.poster = '';
    for (var o of olculer) {
      var secim = C.enUygun(k.asil, o, k.uyar[o]);
      if (k.tur === 'video') { k.dosya[o] = [k.asil[secim.kaynak].yol]; continue; }
      var kaynaklar = k.tur === 'slider' ? k.asil : [k.asil[secim.kaynak]];
      var plan = kaynaklar.map(function (x) { return [x.yol, C.enUygun([x], o, { mod: (k.uyar[o] || {}).mod }).mod]; });
      var imza = JSON.stringify(plan);
      if (eskiImza[o] === imza && eskiDosya[o]) { k.dosya[o] = eskiDosya[o]; k.imza[o] = imza; continue; }
      bilgi(C.OLCULER[o].ad + ' hazırlanıyor (' + C.OLCULER[o].en + '×' + C.OLCULER[o].boy + ')');
      var yollar = [];
      for (var i = 0; i < kaynaklar.length; i++) {
        var t = document.createElement('canvas');
        ciz(t, (await kaynakYukle(kaynaklar[i], k.tur)).el, C.OLCULER[o].en, C.OLCULER[o].boy, plan[i][1]);
        yollar.push(await dosyaYukle(C.MERKEZ_MEDYA + k.id + '_' + damga + '_' + o + '_' + i + '.jpg', await jpeg(t)));
      }
      k.dosya[o] = yollar; k.imza[o] = imza;
    }
  }
  function merkezKaydet(k, sil) {
    return dosyaGuncelle(C.DEPO, C.MERKEZ_DOSYA, 'Reklam Merkezi: ' + (k.ad || k.id), function (m) { return C.merkezeIsle(m, sade(k), sil); }).then(function (m) { S.merkez = m; });
  }
  /** Kampanyayı seçili projelere işler. adim(projeId, 'suruyor'|'tamam'|'hata', açıklama). Dönen: hata sayısı. */
  async function yayinla(k, eski, adim, sil) {
    var etkilenen = PROJELER.filter(function (p) {
      return (k.hedefler[p.id] || []).length || (eski && (eski.hedefler[p.id] || []).length) || (p.id === 'cook' && Object.keys(k.cook || {}).length) || (k.sonuc || {})[p.id];
    });
    k.sonuc = k.sonuc || {};
    if (sil) k.siliniyor = true;
    if (!sil) {
      adim('dosya', 'suruyor', 'Hazırlanıyor');
      try { await medyaHazirla(k, function (m) { adim('dosya', 'suruyor', m); }); adim('dosya', 'tamam', 'Bütün ölçüler hazır'); } catch (e) { adim('dosya', 'hata', e.message); return 1; }
      // Yayın yarıda kesilirse kampanya listede kalsın ve sürdürülebilsin.
      etkilenen.forEach(function (p) { k.sonuc[p.id] = { ok: false, hata: 'Yarım kaldı' }; });
      try { await merkezKaydet(k); } catch (e) { adim('dosya', 'hata', e.message); return 1; }
    }
    var hata = 0;
    for (var p of etkilenen) {
      adim(p.id, 'suruyor', 'Yayınlanıyor');
      try {
        if (p.tip === 'cook') {
          if (sil) k.hedefler.cook = [];
          if (Object.keys(k.cook || {}).length || (k.hedefler.cook || []).length) await cookYayinla(k, p, function () { return merkezKaydet(k); }, function (m) { adim('cook', 'suruyor', m); });
          await cookListe().catch(function () {}); // eklenen ve silinenler "Eski reklamlar"da da güncel görünsün
        } else {
          var pp = p;
          S.listeler[p.id] = await dosyaGuncelle(p.depo, p.dosya, 'Reklam Merkezi: ' + (k.ad || k.id), function (v) { return C.listeyeIsle(v, pp, k, sil); });
        }
        if ((k.hedefler[p.id] || []).length && !sil) { k.sonuc[p.id] = { ok: true }; adim(p.id, 'tamam', p.sure + ' içinde görünür'); }
        else { delete k.sonuc[p.id]; k.hedefler[p.id] = []; adim(p.id, 'tamam', 'Kaldırıldı'); }
      } catch (e) {
        hata++;
        k.sonuc[p.id] = { ok: false, hata: e.message };
        adim(p.id, 'hata', e.message);
      }
    }
    try {
      await merkezKaydet(k, sil && !hata);
      if (!hata) await temizle(k, sil);
    } catch (e) { adim('dosya', 'hata', 'Reklam kaydı güncellenemedi: ' + e.message); hata++; }
    return hata;
  }
  function ilerleme(k, eski, sil, baslik) {
    var m = $('#modal'), durumlar = {}, sira = [];
    m.hidden = false; document.body.style.overflow = 'hidden'; S.mesgul = true;
    var AD = { suruyor: ['planli', 'Sürüyor'], tamam: ['yayinda', 'Tamam'], hata: ['durduruldu', 'Olmadı'] };
    m.innerHTML = '<div class="ry-cekmece rm-cekmece" style="width:min(620px,100%)"><div class="ry-cekmece-bas"><h2>' + esc(baslik) + '</h2></div><div class="ry-form rm-ilerleme" id="i-liste"></div><div class="ry-cekmece-alt"><span class="ry-ipucu" id="i-not">Bitene kadar bu sayfayı kapatmayın.</span><div class="row"><button class="btn ghost" id="i-yeniden" type="button" hidden>Olmayanları yeniden dene</button><button class="btn primary" id="i-kapat" type="button" disabled>Kapat</button></div></div></div>';
    function adim(id, d, aciklama) {
      if (!durumlar[id]) sira.push(id);
      durumlar[id] = [d, aciklama];
      $('#i-liste').innerHTML = sira.map(function (x) {
        var p = proje(x), y = durumlar[x];
        return '<div class="rm-adim" data-adim="' + x + '">' + (p ? nisan(p) : '<span class="rm-nisan" style="--renk:#0F6B52">↑</span>') + '<div><b>' + (p ? esc(p.ad) : 'Dosyalar') + '</b><small>' + esc(y[1]) + '</small></div><span class="ry-rozet-durum d-' + AD[y[0]][0] + '">' + AD[y[0]][1] + '</span></div>';
      }).join('');
    }
    function calis() {
      $('#i-yeniden').hidden = true; $('#i-kapat').disabled = true; $('#i-not').textContent = 'Bitene kadar bu sayfayı kapatmayın.';
      return yayinla(k, eski, adim, sil).catch(function (e) { adim('dosya', 'hata', e.message); return 1; }).then(function (hata) {
        S.mesgul = false;
        $('#i-kapat').disabled = false; $('#i-yeniden').hidden = !hata;
        $('#i-not').textContent = hata ? 'Tamam yazan projelerde işlem bitti.' : sil ? 'Reklam bütün projelerden kaldırıldı.' : 'Hepsi yayında.';
      });
    }
    $('#i-kapat').onclick = function () { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; cizSekme(); };
    $('#i-yeniden').onclick = function () { S.mesgul = true; calis(); };
    calis();
  }

  // ---------- Düzenleyici ----------
  var GUNLER = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
  function saatler(ilk, son, secili) { var h = ''; for (var i = ilk; i <= son; i++) h += '<option value="' + i + '"' + (i === secili ? ' selected' : '') + '>' + (i < 10 ? '0' : '') + i + ':00</option>'; return h; }
  function onerilenYerler(p) { return p.onerilen.filter(function (id) { var a = C.alanBul(p, id); return a && !a.kilit; }); }
  /** asil: düzenlenen reklam; basla: yeni reklamın hazır gelen alanları (reklam veren başvurusundan). */
  function duzenleyici(asil, basla) {
    var k = asil ? kopya(asil) : Object.assign(C.yeniKampanya(), basla || {});
    var m = $('#modal'), acik = {};
    m.hidden = false; document.body.style.overflow = 'hidden';
    function kapat() { zamanlar.forEach(clearInterval); m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; }
    function kaynakUrl(a) { return a.el ? a.el.src : C.RAW + a.yol; }
    var zamanlar = []; // önizlemede dönen sliderlar
    function asilHtml() {
      var video = k.tur === 'video';
      return '<label class="rm-birak" id="birak"><b>' + (video ? 'Video seçin' : k.tur === 'slider' ? 'Görselleri seçin' : 'Görsel seçin') + '</b><span>' +
        (video ? 'MP4. Farklı şekillerde (yatay, dikey) birden çok video seçerseniz her yere en uygunu gider.' : k.tur === 'slider' ? 'En çok 10 görsel, bu sırayla kayar.' : 'Bir görsel yeter; bütün ölçüler ondan hazırlanır. Farklı şekillerde birkaç görsel seçerseniz her yere en uygunu gider.') +
        '</span><input type="file" id="dosyalar" accept="' + (video ? 'video/mp4' : 'image/jpeg,image/png,image/webp') + '" multiple hidden></label>' +
        (k.asil.length ? '<div class="rm-asil">' + k.asil.map(function (a, i) {
          return '<figure>' + (video ? '<video src="' + esc(kaynakUrl(a)) + '" muted playsinline preload="metadata"></video>' : '<img src="' + esc(kaynakUrl(a)) + '" alt="Görsel ' + (i + 1) + '">') + '<figcaption>' + a.en + '×' + a.boy + '<button type="button" data-asil-sil="' + i + '">Kaldır</button></figcaption>' +
            (k.tur === 'slider' ? '<div class="rm-sira"><button type="button" class="ry-ikon" data-tasi="-1" data-i="' + i + '" aria-label="Öne al"' + (i ? '' : ' disabled') + '>←</button><b>' + (i + 1) + '</b><button type="button" class="ry-ikon" data-tasi="1" data-i="' + i + '" aria-label="Sona al"' + (i < k.asil.length - 1 ? '' : ' disabled') + '>→</button></div><input class="rm-slayt-bag" data-slayt-bag="' + i + '" inputmode="url" placeholder="Ayrı bağlantı (isteğe bağlı)" aria-label="' + (i + 1) + '. görselin bağlantısı" value="' + esc(a.baglanti || '') + '">' : '') + '</figure>';
        }).join('') + '</div>' : '');
    }
    function hedefHtml() {
      return PROJELER.map(function (p) {
        var s = k.hedefler[p.id] || [], kendi = k.tanitilan === p.id;
        var not = s.length ? s.length + ' yer seçili' : kendi ? 'Kendi reklamı olduğu için seçilmedi' : p.kisa;
        if (S.izin[p.id] === false) not += ' · bağlantı gerekli';
        return '<div class="rm-hedef' + (s.length ? ' secili' : '') + '" data-proje="' + p.id + '"><div class="rm-hedef-bas"><label class="ry-anahtar"><input type="checkbox" data-proje-sec aria-label="' + esc(p.ad) + '"' + (s.length ? ' checked' : '') + '><span></span></label>' + nisan(p) +
          '<div class="rm-hedef-ad"><b>' + esc(p.ad) + '</b><small>' + esc(not) + '</small></div><button class="btn ghost" type="button" data-ac aria-expanded="' + !!acik[p.id] + '">' + (acik[p.id] ? 'Gizle' : 'Yerleri seç') + '</button></div>' +
          (acik[p.id] ? '<div class="rm-hedef-govde"><div class="ry-hizli"><button type="button" data-hizli="oneri">Önerilen yerler</button><button type="button" data-hizli="hepsi">Tüm yerler</button><button type="button" data-hizli="yok">Hiçbiri</button></div><div class="ry-secim">' +
            p.alanlar.map(function (a) { return '<label class="' + (a.kilit ? 'kilitli' : '') + '" title="' + esc(a.kilit || a.aciklama) + '"><input type="checkbox" data-alan="' + esc(a.id) + '"' + (s.indexOf(a.id) >= 0 ? ' checked' : '') + (a.kilit ? ' disabled' : '') + '>' + esc(a.ad) + '</label>'; }).join('') + '</div>' +
            (p.alanlar.some(function (a) { return a.kilit; }) ? '<span class="ry-ipucu">' + esc(p.alanlar.filter(function (a) { return a.kilit; })[0].kilit) + '</span>' : '') +
            (p.tip === 'sepetmix' && (k.dugme || k.kod) ? '<span class="ry-ipucu">SepetMix\'te düğme yazısı ve indirim kodu gösterilmez.</span>' : '') + '</div>' : '') + '</div>';
      }).join('');
    }
    function videoAyarHtml(o, s) {
      var a = k.asil[s.kaynak], u = C.OLCULER[o], kaynak = a.en / a.boy, kutu = u.en / u.boy, gor = Math.round(100 * Math.min(kaynak / kutu, kutu / kaynak));
      var not = gor >= 98 ? 'Oran tam uyuyor.' : s.mod === 'kirp' ? 'Videonun %' + gor + '\'i görünür, kenarları kesilir.' : s.mod === 'uzat' ? 'Görüntü esner, oranı bozulur.' : 'Videonun tamamı görünür, alanın %' + gor + '\'ini kaplar.';
      return '<div class="rm-olcu-ayar">' + C.VIDEO_MODLARI.map(function (x) { return '<button class="ry-cip" type="button" data-mod="' + x.id + '" aria-pressed="' + (s.mod === x.id) + '">' + x.ad + '</button>'; }).join('') +
        (s.mod === 'kirp' && gor < 98 ? '<select data-odak aria-label="Görünecek kısım">' + C.ODAKLAR.map(function (x) { return '<option value="' + x[0] + '"' + (((k.uyar[o] || {}).odak || 'orta') === x[0] ? ' selected' : '') + '>' + x[1] + ' görünsün</option>'; }).join('') + '</select>' : '') +
        (k.asil.length > 1 ? '<select data-kaynak aria-label="Kullanılacak video">' + k.asil.map(function (y, i) { return '<option value="' + i + '"' + (i === s.kaynak ? ' selected' : '') + '>Video ' + (i + 1) + '</option>'; }).join('') + '</select>' : '') + '</div><span class="ry-ipucu">' + not + '</span>';
    }
    /** Gerçek oynatıcının aynısı: sitenin slider hareketi, uygulamaların süresiyle (reklam.css). */
    function slaytKur(kutu, tuvaller, gecis, saniye) {
      var ser = document.createElement('div'); ser.className = 'nr-slider nr-gecis-' + gecis;
      var nok = document.createElement('div'); nok.className = 'nr-noktalar';
      var sl = tuvaller.map(function (t, i) { var d = document.createElement('div'); d.className = 'nr-slayt' + (i ? '' : ' on'); d.appendChild(t); ser.appendChild(d); var b = document.createElement('button'); b.type = 'button'; b.tabIndex = -1; if (!i) b.className = 'on'; nok.appendChild(b); return d; });
      ser.appendChild(nok); kutu.appendChild(ser);
      var git = window.NeticeReklam.slaytDondur(ser, sl, nok), n = 0;
      if (sl.length > 1) zamanlar.push(setInterval(function () { git(++n); }, saniye * 1000));
    }
    function gecisCiz() {
      var kap = $('#gecisler', m), l = k.asil.slice(0, 3);
      kap.innerHTML = C.GECISLER.map(function (g) { return '<label class="rm-gecis"><input type="radio" name="gecis" value="' + g.id + '"' + (k.gecis === g.id ? ' checked' : '') + '><span class="rm-kutu"></span><b>' + g.ad + '</b></label>'; }).join('');
      Promise.all(l.map(function (a) { return kaynakYukle(a, 'slider'); })).then(function () {
        $$('.rm-gecis', kap).forEach(function (el, i) {
          var tuvaller = (l.length > 1 ? l : ['#0F6B52', '#E9A23B', '#1D4ED8']).map(function (a) {
            var t = document.createElement('canvas');
            if (a.el) ciz(t, a.el, 320, 180, 'kirp'); else { t.width = 320; t.height = 180; var c = t.getContext('2d'); c.fillStyle = a; c.fillRect(0, 0, 320, 180); }
            return t;
          });
          slaytKur($('.rm-kutu', el), tuvaller, C.GECISLER[i].id, 2);
          $('input', el).onchange = function () { k.gecis = C.GECISLER[i].id; onizle(); };
        });
      }).catch(function (e) { bildir(e.message, true); });
      gecisNotu();
    }
    function gecisNotu() {
      var g = C.secenek(C.GECISLER, k.gecis), sep = g.id === 'cevir' || g.id === 'dikey' ? 'SepetMix\'te ' + g.ad.toLowerCase() + ' yok, yerine Kaydırma oynar. ' : '';
      $('#gecis-not', m).textContent = 'Netice uygulamaları ve neticeoptik.com seçtiğiniz geçişle oynar. ' + sep + (k.ortakGecis ? 'SepetMix ve Çook\'ta seçtiğiniz yerlerdeki öbür kayan reklamlar da bu geçişe geçer.' : 'SepetMix\'te ve Çook\'un dolu yerlerinde o yerin bugünkü geçişi korunur.');
    }
    function turKutulari() {
      $('#slider-kutu', m).hidden = k.tur !== 'slider'; $('#video-kutu', m).hidden = k.tur !== 'video';
    }
    function onizleHtml() {
      var l = C.gerekenOlculer(k, PROJELER);
      if (!l.length || !k.asil.length) return '<div class="ry-bos">Görseli ve yerleri seçince her ölçünün önizlemesi burada görünür.</div>';
      return '<div class="rm-olculer">' + l.map(function (o) {
        var u = C.OLCULER[o], s = C.enUygun(k.asil, o, k.uyar[o]);
        var kim = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).some(function (id) { var a = C.alanBul(p, id); return a && (C.alanOlcu(k, p, a) === o || (C.sayfaBandi(p, a) && o === '16x9')); }); });
        return '<div class="rm-olcu' + (u.boy > u.en ? ' dik' : '') + '" data-olcu="' + o + '"><div class="rm-olcu-bas">' + u.ad + '<span>' + u.en + '×' + u.boy + '</span></div><div class="rm-kutu" style="aspect-ratio:' + u.en + '/' + u.boy + '"></div><div class="rm-yerler">' + kim.map(function (p) { return '<span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span>'; }).join('') + '</div>' +
          (k.tur === 'video' ? videoAyarHtml(o, s) : '<div class="rm-olcu-ayar"><button class="ry-cip" type="button" data-mod="sigdir" aria-pressed="' + (s.mod === 'sigdir') + '">Tamamı görünsün</button><button class="ry-cip" type="button" data-mod="kirp" aria-pressed="' + (s.mod === 'kirp') + '">Alanı doldur</button>' +
            (k.tur === 'gorsel' && k.asil.length > 1 ? '<select data-kaynak aria-label="Kullanılacak görsel">' + k.asil.map(function (a, i) { return '<option value="' + i + '"' + (i === s.kaynak ? ' selected' : '') + '>Görsel ' + (i + 1) + '</option>'; }).join('') + '</select>' : '') + '</div>') + '</div>';
      }).join('') + '</div>';
    }
    function onizle() {
      var kap = $('#on', m); if (!kap) return;
      zamanlar.forEach(clearInterval); zamanlar = [];
      kap.innerHTML = onizleHtml();
      if (k.tur === 'slider') gecisCiz();
      $$('.rm-olcu', kap).forEach(function (el) {
        var o = el.dataset.olcu, u = C.OLCULER[o], s = C.enUygun(k.asil, o, k.uyar[o]), kutu = $('.rm-kutu', el), g = Math.min(1, 640 / u.en);
        var cizTuval = function (a, mod) { var t = document.createElement('canvas'); ciz(t, a.el, Math.round(u.en * g), Math.round(u.boy * g), mod); return t; };
        if (k.tur === 'video') kaynakYukle(k.asil[s.kaynak], 'video').then(function (a) {
          if (!kutu.isConnected) return;
          if (s.mod === 'sigdir') kutu.appendChild(cizTuval(a, 'sigdir'));
          kutu.style.background = s.mod === 'renkli' ? k.zemin : '#111';
          var v = document.createElement('video');
          v.muted = true; v.loop = true; v.playsInline = true; v.src = a.el.src;
          v.style.objectFit = { kirp: 'cover', uzat: 'fill' }[s.mod] || 'contain';
          v.style.objectPosition = { ust: 'top', alt: 'bottom', sol: 'left', sag: 'right' }[s.mod === 'kirp' && (k.uyar[o] || {}).odak] || 'center';
          kutu.appendChild(v); v.play().catch(function () {});
        }).catch(function (e) { bildir(e.message, true); });
        else Promise.all((k.tur === 'slider' ? k.asil : [k.asil[s.kaynak]]).map(function (a) { return kaynakYukle(a, k.tur); })).then(function (l) {
          if (!kutu.isConnected) return;
          var tuvaller = l.map(function (a) { return cizTuval(a, C.enUygun([a], o, { mod: (k.uyar[o] || {}).mod }).mod); });
          if (k.tur === 'slider') slaytKur(kutu, tuvaller, k.gecis, k.sure); else kutu.appendChild(tuvaller[0]);
        }).catch(function (e) { bildir(e.message, true); });
        $$('[data-mod]', el).forEach(function (b) { b.onclick = function () { k.uyar[o] = Object.assign({}, k.uyar[o], { mod: b.dataset.mod }); onizle(); }; });
        var sec = $('[data-kaynak]', el); if (sec) sec.onchange = function () { k.uyar[o] = { kaynak: Number(sec.value) }; onizle(); };
        var od = $('[data-odak]', el); if (od) od.onchange = function () { k.uyar[o] = Object.assign({ mod: 'kirp' }, k.uyar[o], { odak: od.value }); onizle(); };
      });
      uyari();
    }
    function uyari() {
      var h = C.hataBul(k, PROJELER);
      $('#uyari', m).innerHTML = h.length ? '<div class="ry-uyari">' + h.map(esc).join('<br>') + '</div>' : '<div class="ry-uyari iyi">Hazır.' + (k.baglanti ? '' : ' Bağlantı yok: reklama dokununca bir yer açılmaz.') + '</div>';
      return h;
    }
    function hedefCiz() {
      $('#hedefler', m).innerHTML = hedefHtml();
      $$('.rm-hedef', m).forEach(function (el) {
        var p = proje(el.dataset.proje);
        var koy = function (l) { k.hedefler[p.id] = l; hedefCiz(); onizle(); };
        $('[data-proje-sec]', el).onchange = function (e) { koy(e.target.checked ? onerilenYerler(p) : []); };
        $('[data-ac]', el).onclick = function () { acik[p.id] = !acik[p.id]; hedefCiz(); };
        $$('[data-hizli]', el).forEach(function (b) { b.onclick = function () { koy(b.dataset.hizli === 'oneri' ? onerilenYerler(p) : b.dataset.hizli === 'yok' ? [] : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; })); }; });
        $$('[data-alan]', el).forEach(function (c) {
          c.onchange = function () {
            var kay = $('.ry-secim', el).scrollTop;
            koy($$('[data-alan]:checked', el).map(function (x) { return x.dataset.alan; }));
            var y = $('[data-proje="' + p.id + '"] .ry-secim', m); if (y) y.scrollTop = kay;
          };
        });
      });
    }
    function asilCiz() {
      $('#asil', m).innerHTML = asilHtml();
      var g = $('#dosyalar', m), b = $('#birak', m);
      async function al(liste) {
        b.querySelector('b').textContent = 'Okunuyor…';
        var hata = '';
        for (var f of Array.prototype.slice.call(liste, 0, 10 - k.asil.length)) {
          try { k.asil.push(await kaynakHazirla(f, k.tur)); } catch (e) { hata = e.message; }
        }
        if (hata) bildir(hata, true);
        if (!k.ad && liste[0]) { k.ad = liste[0].name.replace(/\.[^.]+$/, '').slice(0, 80); $('[data-k=ad]', m).value = k.ad; }
        k.uyar = {}; asilCiz(); onizle();
      }
      g.onchange = function () { al(g.files); };
      b.ondragover = function (e) { e.preventDefault(); b.classList.add('ustunde'); };
      b.ondragleave = function () { b.classList.remove('ustunde'); };
      b.ondrop = function (e) { e.preventDefault(); al(e.dataTransfer.files); };
      $$('[data-asil-sil]', m).forEach(function (x) { x.onclick = function () { k.asil.splice(+x.dataset.asilSil, 1); k.uyar = {}; asilCiz(); onizle(); }; });
      $$('[data-tasi]', m).forEach(function (x) { x.onclick = function () { var i = +x.dataset.i, a = k.asil.splice(i, 1)[0]; k.asil.splice(i + +x.dataset.tasi, 0, a); asilCiz(); onizle(); }; });
      $$('[data-slayt-bag]', m).forEach(function (x) { x.oninput = function () { k.asil[+x.dataset.slaytBag].baglanti = x.value.trim(); uyari(); }; });
    }
    var tr = k.dil === 'tr';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece"><div class="ry-cekmece-bas"><div><h2>' + (asil ? 'Reklamı düzenle' : 'Yeni reklam') + '</h2><span class="ry-ipucu">Bir kez yükleyin, seçtiğiniz bütün projelerde yayınlansın.</span></div><button class="ry-ikon" type="button" data-kapat aria-label="Kapat">✕</button></div>' +
      '<div class="ry-cekmece-govde"><div class="ry-form">' +
      '<section class="ry-bolum"><h3><i>1</i>Reklam</h3><div class="ry-tur" style="grid-template-columns:repeat(3,1fr)">' + [['gorsel', 'Görsel'], ['slider', 'Kayan görseller'], ['video', 'Video']].map(function (t) { return '<label><input type="radio" name="tur" value="' + t[0] + '"' + (k.tur === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      '<div id="asil" style="display:grid;gap:12px"></div>' +
      '<div id="slider-kutu" class="rm-ayar" hidden><b>Geçiş animasyonu</b><div class="rm-gecisler" id="gecisler"></div><label>Her görsel kaç saniye<input type="number" min="2" max="10" data-k="sure" value="' + k.sure + '"></label><label class="rm-onay"><input type="checkbox" data-kutu="ortakGecis"' + (k.ortakGecis ? ' checked' : '') + '><span>SepetMix ve Çook\'ta bu yerlerdeki bütün kayan reklamlara uygula</span></label><span class="ry-ipucu" id="gecis-not"></span></div>' +
      '<div id="video-kutu" class="rm-ayar" hidden><div class="ry-satir"><label>Ses<select data-k="ses">' + [['sessiz', 'Sessiz başlar, izleyen açar'], ['dokununca', 'İlk dokunuşta ses açılır'], ['sesli', 'Sesli başlar']].map(function (x) { return '<option value="' + x[0] + '"' + (k.ses === x[0] ? ' selected' : '') + '>' + x[1] + '</option>'; }).join('') + '</select></label><label>Düz zemin rengi<input type="color" data-k="zemin" value="' + esc(k.zemin) + '"></label></div><label class="rm-onay"><input type="checkbox" data-kutu="tekrar"' + (k.tekrar ? ' checked' : '') + '><span>Bitince başa dönsün</span></label><span class="ry-ipucu">Videonun yerleşimini sağdaki önizlemede her şekil için ayrı seçersiniz. İlk dokunuşta ses yalnız Netice uygulamalarındadır. Sitede tarayıcılar sesli başlamaya izin vermez, ses düğmesi çıkar. Düz zemin SepetMix ve Çook\'ta siyahtır.</span></div></section>' +
      '<section class="ry-bolum"><h3><i>2</i>Ne tanıtılıyor?</h3><div class="ry-secim">' + TANITIM.map(function (t) { return '<label><input type="radio" name="tanitim" value="' + t[0] + '"' + ((asil || basla) && k.tanitilan === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      '<label>Reklamın adı (yalnız siz görürsünüz)<input data-k="ad" maxlength="80" value="' + esc(k.ad) + '"></label><label>Dokununca açılacak adres<input data-k="baglanti" inputmode="url" placeholder="https://" value="' + esc(k.baglanti) + '"></label>' +
      '<div class="ry-satir"><label>Düğme yazısı (isteğe bağlı)<input data-k="dugme" maxlength="24" placeholder="ör. Hemen incele" value="' + esc(k.dugme) + '"></label><label>İndirim kodu (isteğe bağlı)<input data-k="kod" maxlength="24" value="' + esc(k.kod) + '"></label></div></section>' +
      '<section class="ry-bolum"><h3><i>3</i>Nerede yayınlansın?</h3><div class="ry-hizli"><button type="button" data-toplu="oneri">Bütün projeler, önerilen yerler</button><button type="button" data-toplu="hepsi">Bütün projeler, tüm yerler</button><button type="button" data-toplu="yok">Temizle</button></div><div id="hedefler" style="display:grid;gap:10px"></div></section>' +
      '<section class="ry-bolum"><h3><i>4</i>Kime ve ne zaman?</h3><div class="ry-secim"><label><input type="radio" name="dil" value="tr"' + (tr ? ' checked' : '') + '>Türkçe reklam, yalnız Türkiye</label><label><input type="radio" name="dil" value="yabanci"' + (tr ? '' : ' checked') + '>Yabancı dilde reklam</label></div>' +
      '<div id="dil-kutu"' + (tr ? ' hidden' : '') + ' style="display:grid;gap:8px"><div class="ry-secim">' + Object.keys(DILLER).map(function (d) { return '<label><input type="checkbox" name="diller" value="' + d + '"' + (k.diller.indexOf(d) >= 0 ? ' checked' : '') + '>' + DILLER[d] + '</label>'; }).join('') + '</div><span class="ry-ipucu">SepetMix ve Çook Tatlı Hayat kullanıcıları Türkçe; yabancı dilde reklamda bu iki projeyi kapatmanız önerilir.</span></div>' +
      '<div class="ry-satir"><label>Başlangıç (boş: hemen)<input type="date" data-k="baslangic" value="' + esc(k.baslangic) + '"></label><label>Bitiş (boş: süresiz)<input type="date" data-k="bitis" value="' + esc(k.bitis) + '"></label></div>' +
      '<details class="rm-ayrinti"' + (k.gunler.length || k.saat || k.gunlukSinir || k.oncelik !== 'normal' || k.cihaz !== 'hepsi' || k.geriSayim ? ' open' : '') + '><summary>Ayrıntılı ayarlar</summary><div class="rm-ayar"><b>Günler (boş: her gün)</b><div class="ry-secim">' + GUNLER.map(function (g, i) { return '<label><input type="checkbox" name="gunler" value="' + (i + 1) + '"' + (k.gunler.indexOf(i + 1) >= 0 ? ' checked' : '') + '>' + g + '</label>'; }).join('') + '</div>' +
      '<div class="ry-satir"><label>Saat, başlangıç<select data-saat="0">' + saatler(0, 23, k.saat ? k.saat[0] : 0) + '</select></label><label>Saat, bitiş<select data-saat="1">' + saatler(1, 24, k.saat ? k.saat[1] : 24) + '</select></label></div>' +
      '<div class="ry-satir"><label>Bir kişiye günde en çok<select data-sayi="gunlukSinir">' + [0, 1, 2, 3, 5, 10, 20].map(function (n) { return '<option value="' + n + '"' + (k.gunlukSinir === n ? ' selected' : '') + '>' + (n ? n + ' kez' : 'Sınırsız') + '</option>'; }).join('') + '</select></label><label>Öncelik<select data-k="oncelik">' + C.ONCELIKLER.map(function (x) { return '<option value="' + x.id + '"' + (k.oncelik === x.id ? ' selected' : '') + '>' + x.ad + '</option>'; }).join('') + '</select></label><label>Sitede cihaz<select data-k="cihaz">' + [['hepsi', 'Hepsi'], ['mobil', 'Yalnız telefon'], ['masaustu', 'Yalnız bilgisayar']].map(function (x) { return '<option value="' + x[0] + '"' + (k.cihaz === x[0] ? ' selected' : '') + '>' + x[1] + '</option>'; }).join('') + '</select></label></div>' +
      '<label class="rm-onay"><input type="checkbox" data-kutu="geriSayim"' + (k.geriSayim ? ' checked' : '') + '><span>Bitişe geri sayım göster (Netice uygulamaları ve Çook)</span></label><span class="ry-ipucu">Gün, saat, kişi sınırı ve öncelik Netice uygulamalarında ve neticeoptik.com\'da çalışır. SepetMix ve Çook yalnız başlangıç ve bitiş tarihine uyar.</span></div></details></section></div>' +
      '<aside class="ry-onizleme"><h3>Önizleme</h3><div id="uyari"></div><div id="on"></div></aside></div>' +
      '<div class="ry-cekmece-alt"><button class="btn ghost" type="button" data-kapat>Vazgeç</button><button class="btn primary" type="button" id="yayinla">' + (asil ? 'Değişiklikleri yayınla' : 'Yayınla') + '</button></div></div>';
    $$('[data-kapat]', m).forEach(function (b) { b.onclick = function () { if (k.asil.some(function (a) { return a.yeni && !a.yol; }) && !confirm('Yayınlanmadan kapatılsın mı?')) return; kapat(); }; });
    $$('[data-k]', m).forEach(function (el) { el.oninput = function () { k[el.dataset.k] = el.type === 'number' ? Math.min(10, Math.max(2, Number(el.value) || 4)) : el.value.trim(); if (/^(sure|zemin)$/.test(el.dataset.k)) onizle(); else uyari(); }; });
    $$('[data-sayi]', m).forEach(function (el) { el.onchange = function () { k[el.dataset.sayi] = Number(el.value); }; });
    $$('[data-kutu]', m).forEach(function (el) { el.onchange = function () { k[el.dataset.kutu] = el.checked; gecisNotu(); uyari(); }; });
    $$('[data-saat]', m).forEach(function (el) { el.onchange = function () { var x = $$('[data-saat]', m).map(function (y) { return Number(y.value); }); k.saat = x[0] === 0 && x[1] === 24 ? null : x; uyari(); }; });
    $$('[name=gunler]', m).forEach(function (el) { el.onchange = function () { k.gunler = $$('[name=gunler]:checked', m).map(function (x) { return Number(x.value); }); }; });
    $$('[name=tur]', m).forEach(function (r) {
      r.onchange = function () {
        if ((r.value === 'video') !== (k.tur === 'video')) k.asil = [];
        k.tur = r.value; k.uyar = {}; turKutulari(); asilCiz(); onizle();
      };
    });
    $$('[name=tanitim]', m).forEach(function (r) {
      r.onchange = function () {
        var t = TANITIM.filter(function (x) { return x[0] === r.value; })[0];
        k.tanitilan = t[0];
        if (!k.baglanti || TANITIM.some(function (x) { return x[2] && x[2] === k.baglanti; })) { k.baglanti = t[2]; $('[data-k=baglanti]', m).value = t[2]; }
        if (t[0]) k.hedefler[t[0]] = [];
        hedefCiz(); onizle();
      };
    });
    $$('[data-toplu]', m).forEach(function (b) {
      b.onclick = function () {
        PROJELER.forEach(function (p) {
          k.hedefler[p.id] = b.dataset.toplu === 'yok' || k.tanitilan === p.id ? [] : b.dataset.toplu === 'oneri' ? onerilenYerler(p) : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; });
        });
        hedefCiz(); onizle();
      };
    });
    $$('[name=dil]', m).forEach(function (r) { r.onchange = function () { k.dil = r.value; $('#dil-kutu', m).hidden = k.dil === 'tr'; uyari(); }; });
    $$('[name=diller]', m).forEach(function (r) { r.onchange = function () { k.diller = $$('[name=diller]:checked', m).map(function (x) { return x.value; }); uyari(); }; });
    $('#yayinla', m).onclick = function () {
      var h = uyari();
      if (h.length) { bildir(h[0], true); return; }
      zamanlar.forEach(clearInterval);
      ilerleme(k, asil, false, 'Yayınlanıyor');
    };
    turKutulari(); asilCiz(); hedefCiz(); onizle();
  }

  // ---------- Sayfalar ----------
  function menuCiz() {
    $('#menu').innerHTML = SEKMELER.map(function (s) { return '<button type="button" data-sekme="' + s[0] + '"' + (S.sekme === s[0] ? ' aria-current="page"' : '') + '><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">' + s[3] + '</svg><span class="etiket">' + s[1] + '</span>' + (s[0] === 'verenler' && yeniBasvuru() ? '<span class="ry-rozet">' + yeniBasvuru() + '</span>' : '') + '</button>'; }).join('');
    $$('#menu button').forEach(function (b) { b.onclick = function () { S.sekme = b.dataset.sekme; history.replaceState(null, '', '#' + S.sekme); cizSekme(); window.scrollTo(0, 0); }; });
  }
  function cizSekme() {
    var s = SEKMELER.filter(function (x) { return x[0] === S.sekme; })[0] || SEKMELER[0];
    S.sekme = s[0]; menuCiz();
    $('#baslik').textContent = s[1]; $('#altbaslik').textContent = s[2];
    ({ genel: genelCiz, reklamlar: reklamlarCiz, verenler: verenlerCiz, digerleri: digerCiz })[S.sekme]($('#icerik'));
  }
  function projeKayitlari(p) { // {id, ad, resim, video, aktif, yer, merkez}
    if (p.tip === 'cook') {
      var bizim = {};
      (S.merkez.kampanyalar || []).forEach(function (k) { Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.concat(k.cook[a].silinecek || []).forEach(function (id) { bizim[id] = 1; }); }); });
      return S.cook && S.cook.map(function (r) { var a = C.alanBul(p, String(r.alan)); return { id: r.id, ad: a ? a.ad : 'Alan ' + r.alan, resim: r.tur === 'video' ? r.kapak : r.dosya, video: r.tur === 'video', aktif: !!Number(r.aktif), yer: r.link || '', merkez: !!bizim[r.id], kilit: false }; });
    }
    var v = S.listeler[p.id];
    return v && (v[C.listeAdi(p)] || []).map(function (r) {
      var site = p.tip === 'site', resim = site ? r.gorsel || r.poster || (r.slaytlar && r.slaytlar[0] && r.slaytlar[0].gorsel) : r.dosya;
      if (site && resim && !/^https:|^\//.test(resim)) resim = C.RAW + 'reklam/site_' + resim;
      var video = /\.(mp4|mov|m4v|webm)$/i.test(resim || '') || r.tur === 'video';
      return { id: r.id, ad: r.ad || '(adsız)', resim: video && !site ? '' : resim, video: video, aktif: site ? r.durum === 'aktif' : r.aktif !== false && !r.taslak, merkez: !!C.kampanyaKimligi(r.id), kilit: C.seritKilitli(p, r),
        yer: site ? (r.alanlar || []).join(', ') : p.tip === 'sepetmix' ? (C.alanBul(p, r.alan) || {}).ad || r.alan : (r.sayfalar || []).map(function (s) { return s === 'hepsi' ? 'Tüm sayfalar' : (C.alanBul(p, s + '/' + r.bicim) || {}).ad || s; }).join(', ') };
    });
  }
  function genelCiz(kap) {
    kap.innerHTML = '<div class="rm-projeler">' + PROJELER.map(function (p) {
      var l = projeKayitlari(p), izin = S.izin[p.id];
      var bag = izin === undefined ? '<span class="ry-rozet-durum d-bitti">Bakılıyor</span>' : izin ? '<span class="ry-rozet-durum d-yayinda">Bağlı</span>' : '<span class="ry-rozet-durum d-taslak">Bağlantı gerekli</span>';
      var ek = '';
      if (izin === false && p.tip === 'cook') ek = '<form id="cook-giris"><label>Çook reklam yönetimi şifresi<input type="password" autocomplete="current-password" required></label><button class="btn primary" type="submit">Bağlan</button><span class="ry-ipucu">Şifre saklanmaz; 30 günde bir yeniden sorulur.</span></form>';
      else if (izin === false && p.tip === 'sepetmix') ek = '<span class="ry-ipucu">Yayın anahtarınız henüz SepetMix\'e yazamıyor. Bir kez yapılır:</span><ol><li><a href="https://github.com/settings/personal-access-tokens" target="_blank" rel="noopener">GitHub anahtarlarınızı</a> açın, bu anahtara tıklayıp <b>Edit</b> deyin.</li><li><b>Repository access</b> bölümünde <b>sepetmix-ios</b> deposunu da ekleyip kaydedin.</li><li>Buraya dönüp Yeniden dene\'ye basın.</li></ol><button class="btn primary" type="button" id="sepet-dene">Yeniden dene</button><form id="sepet-giris"><label>Ya da SepetMix\'in kendi yayın anahtarı<input type="password" autocomplete="off" placeholder="github_pat_…" required></label><button class="btn ghost" type="submit">Kaydet</button></form>';
      else if (izin === false) ek = '<span class="ry-ipucu">Yayın anahtarının yazma izni yok ya da süresi dolmuş. Yeni anahtarla giriş yapın.</span>';
      return '<article class="rm-proje" data-kart="' + p.id + '"><div class="rm-proje-bas">' + nisan(p) + '<div><b>' + esc(p.ad) + '</b><small>' + esc(p.kisa) + '</small></div></div><div>' + bag + '</div><div class="rm-sayilar"><span><b>' + (l ? l.filter(function (r) { return r.aktif; }).length : '…') + '</b>açık reklam</span><span><b>' + p.alanlar.length + '</b>reklam yeri</span></div>' + ek + '</article>';
    }).join('') + '</div>';
    var f = $('#cook-giris'); if (f) f.onsubmit = function (e) {
      e.preventDefault(); var b = $('button', f); b.disabled = true;
      cook('giris', { sifre: $('input', f).value }).then(function (j) { S.cookJeton = j.jeton; sakla('rm_cook_jeton', j.jeton); S.izin.cook = true; bildir('Çook Tatlı Hayat bağlandı.'); return cookListe(); }).then(cizSekme).catch(function (er) { b.disabled = false; bildir(er.message, true); });
    };
    var d = $('#sepet-dene'); if (d) d.onclick = function () { d.disabled = true; izinBak('emrgngr/sepetmix-ios').then(function (ok) { S.izin.sepetmix = ok; if (!ok) bildir('Henüz izin yok.', true); cizSekme(); }); };
    var g = $('#sepet-giris'); if (g) g.onsubmit = function (e) {
      e.preventDefault(); var onceki = S.sepetAnahtar; S.sepetAnahtar = $('input', g).value.trim();
      izinBak('emrgngr/sepetmix-ios').then(function (ok) { if (ok) { sakla('rm_sepet_anahtar', S.sepetAnahtar); S.izin.sepetmix = true; bildir('SepetMix bağlandı.'); } else { S.sepetAnahtar = onceki; bildir('Bu anahtarın SepetMix\'e yazma izni yok.', true); } cizSekme(); });
    };
  }
  /** Kampanyanın proje proje ve gün gün sayıları (son 30 gün). null: o projenin sayısı buraya gelmiyor. */
  function rapor(k) {
    var gun = {}, projeler = {};
    var sayac = function (idler) {
      var g = 0, t = 0;
      idler.forEach(function (id) {
        var o = S.ozet[id]; if (!o) return;
        g += o.a.g + o.b.g; t += o.a.t + o.b.t;
        Object.keys(o.gunluk || {}).forEach(function (d) { var x = gun[d] = gun[d] || { g: 0, t: 0 }; x.g += o.gunluk[d].g; x.t += o.gunluk[d].t; });
      });
      return { g: g, t: t };
    };
    PROJELER.forEach(function (p) {
      if (p.tip === 'uygulama') projeler[p.id] = sayac(['k', 's', 't', 'h'].map(function (b) { return k.id + p.kod + b; }));
      else if (p.tip === 'site') projeler[p.id] = sayac(['b', 's', 'c'].map(function (b) { return 'w_' + k.id + p.kod + b; }));
      else if (p.tip === 'sepetmix') projeler[p.id] = null;
      else {
        var c = { g: 0, t: 0 };
        Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.forEach(function (id) { var o = S.cookOzet[id]; if (o) { c.g += o.a.gor + o.b.gor; c.t += o.a.tik + o.b.tik; } }); });
        projeler[p.id] = S.izin.cook ? c : null;
      }
    });
    return { projeler: projeler, gun: gun };
  }
  function istat(k) {
    var r = rapor(k).projeler, top = { g: 0, t: 0 };
    Object.keys(r).forEach(function (p) { if (r[p]) { top.g += r[p].g; top.t += r[p].t; } });
    return top;
  }
  function yuzde(t, g) { return g ? '%' + (100 * t / g).toLocaleString('tr-TR', { maximumFractionDigits: 1 }) : '—'; }
  function raporAc(k) {
    var r = rapor(k), top = istat(k), m = $('#modal'), gunler = [];
    for (var i = 29; i >= 0; i--) { var d = new Date(Date.now() - i * 864e5).toISOString().slice(0, 10); gunler.push({ d: d, v: r.gun[d] || { g: 0, t: 0 } }); } // sayaç günleri UTC tutar
    var grafik = function (alan, ad) {
      var en = Math.max.apply(null, gunler.map(function (x) { return x.v[alan]; }));
      return '<figure class="rm-grafik"><figcaption><b>Günlük ' + ad + '</b><span>en yüksek ' + sayi(en) + '</span></figcaption><div class="rm-cubuklar">' + gunler.map(function (x) {
        var yazi = trTarih(x.d) + ': ' + sayi(x.v[alan]) + ' ' + ad;
        return '<span tabindex="0" data-ipucu="' + yazi + '" aria-label="' + yazi + '"><i style="height:' + (en ? 100 * x.v[alan] / en : 0) + '%"></i></span>';
      }).join('') + '</div><div class="rm-eksen"><span>' + trTarih(gunler[0].d) + '</span><span>' + trTarih(gunler[29].d) + '</span></div></figure>';
    };
    var var_ = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length; });
    m.hidden = false; document.body.style.overflow = 'hidden';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece" style="width:min(720px,100%)"><div class="ry-cekmece-bas"><div><h2>' + esc(k.ad) + '</h2><span class="ry-ipucu">Son 30 günün raporu</span></div><button class="ry-ikon" type="button" data-kapat aria-label="Kapat">✕</button></div><div class="ry-form">' +
      '<div class="ry-kpiler"><div class="ry-kpi"><span>Görülme</span><b>' + sayi(top.g) + '</b></div><div class="ry-kpi"><span>Tıklama</span><b>' + sayi(top.t) + '</b></div><div class="ry-kpi"><span>Tıklama oranı</span><b>' + yuzde(top.t, top.g) + '</b></div></div>' +
      '<table class="ry-tablo rm-rapor"><thead><tr><th>Proje</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th></tr></thead><tbody>' + var_.map(function (p) { var x = r.projeler[p.id]; return '<tr><td><span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span></td>' + (x ? '<td class="sayi">' + sayi(x.g) + '</td><td class="sayi">' + sayi(x.t) + '</td><td class="sayi">' + yuzde(x.t, x.g) + '</td>' : '<td colspan="3" class="rm-yok">' + (p.tip === 'sepetmix' ? 'SepetMix\'in kendi panelinde görünür' : 'Çook\'a giriş yapınca görünür') + '</td>') + '</tr>'; }).join('') + '</tbody></table>' +
      grafik('g', 'görülme') + grafik('t', 'tıklama') + '<p class="ry-ipucu">Günlük grafikler Netice uygulamalarını ve neticeoptik.com\'u kapsar; Çook yalnız toplam verir.</p></div></div>';
    $('[data-kapat]', m).onclick = function () { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; };
  }
  // ---------- Toplu seçim ----------
  function tumuKutusu() { return '<input type="checkbox" data-tumu aria-label="Hepsini seç">'; }
  function secKutusu(id, ad) { return '<td class="rm-sec"><label><input type="checkbox" data-sec="' + esc(id) + '" aria-label="' + esc(ad) + ' reklamını seç"></label></td>'; }
  function hizliSec() { return '<div class="rm-hizli"><span>Toplu işlem için seçin:</span><button class="ry-cip" type="button" data-hepsi="tum">Hepsi</button><button class="ry-cip" type="button" data-hepsi="acik">Açık olanlar</button><button class="ry-cip" type="button" data-hepsi="kapali">Durdurulanlar</button></div>'; }
  /** kayitlar: [{id, aktif}]; cubuk(seçili kimlikler) → {html, bagla}. Seçim yalnız ekrandaki liste içindir. */
  function secimKur(kap, kayitlar, cubuk) {
    var secili = {}, yer = $('#toplu', kap);
    function yenile() {
      var idler = kayitlar.map(function (r) { return String(r.id); }).filter(function (id) { return secili[id]; });
      $$('[data-sec]', kap).forEach(function (x) { x.checked = !!secili[x.dataset.sec]; x.closest('tr').classList.toggle('secili', x.checked); });
      var t = $('[data-tumu]', kap); t.checked = idler.length > 0 && idler.length === kayitlar.length; t.indeterminate = idler.length > 0 && !t.checked;
      if (!idler.length) { yer.innerHTML = ''; return; }
      var c = cubuk(idler);
      yer.innerHTML = '<div class="rm-toplu" role="region" aria-label="Toplu işlem"><b>' + idler.length + ' reklam seçildi</b><div class="rm-toplu-is">' + c.html + '<button class="btn ghost" type="button" data-birak>Seçimi kaldır</button></div></div>';
      $('[data-birak]', yer).onclick = function () { secili = {}; yenile(); };
      c.bagla(yer);
    }
    $$('[data-sec]', kap).forEach(function (x) { x.onchange = function () { secili[x.dataset.sec] = x.checked; yenile(); }; });
    $('[data-tumu]', kap).onchange = function (e) { kayitlar.forEach(function (r) { secili[r.id] = e.target.checked; }); yenile(); };
    $$('[data-hepsi]', kap).forEach(function (b) { b.onclick = function () { secili = {}; kayitlar.forEach(function (r) { secili[r.id] = b.dataset.hepsi === 'tum' || !!r.aktif === (b.dataset.hepsi === 'acik'); }); yenile(); if (!Object.keys(secili).some(function (id) { return secili[id]; })) bildir('Bu durumda reklam yok.'); }; });
  }
  function kampanyaCubugu(idler, l) {
    var secilen = l.filter(function (k) { return idler.indexOf(k.id) >= 0; });
    var projeSec = function (is, yazi) { return '<select data-t-proje="' + is + '" aria-label="' + yazi + '"><option value="">' + yazi + '</option>' + PROJELER.map(function (p) { return '<option value="' + p.id + '">' + esc(p.ad) + '</option>'; }).join('') + '</select>'; };
    return {
      html: '<button class="btn primary" type="button" data-t="baslat">Başlat</button><button class="btn ghost" type="button" data-t="durdur">Durdur</button><button class="btn ghost" type="button" data-t="bitis">Bitiş tarihi</button>' + projeSec('ekle', 'Projeye ekle…') + projeSec('cikar', 'Projeden çıkar…') + '<button class="btn ghost rm-sil" type="button" data-t="sil">Sil</button><form class="rm-toplu-tarih" hidden><label>Yeni bitiş tarihi<input type="date"></label><button class="btn primary" type="submit">Uygula</button><span class="ry-ipucu">Boş bırakırsanız süresiz olur.</span></form>',
      bagla: function (yer) {
        var form = $('.rm-toplu-tarih', yer);
        $$('[data-t]', yer).forEach(function (b) {
          b.onclick = function () {
            if (b.dataset.t === 'bitis') { form.hidden = !form.hidden; if (!form.hidden) $('input', form).focus(); return; }
            if (b.dataset.t === 'sil' && !confirm(secilen.length + ' reklam bütün projelerden kalıcı olarak silinsin mi?')) return;
            topluIlerleme(secilen, b.dataset.t, null, { baslat: 'Başlatılıyor', durdur: 'Durduruluyor', sil: 'Siliniyor' }[b.dataset.t]);
          };
        });
        form.onsubmit = function (e) { e.preventDefault(); var t = $('input', form).value; topluIlerleme(secilen, 'bitis', t, t ? 'Bitiş tarihi ' + trTarih(t) + ' yapılıyor' : 'Süresiz yapılıyor'); };
        $$('[data-t-proje]', yer).forEach(function (s) {
          s.onchange = function () {
            var p = proje(s.value), is = s.dataset.tProje; s.value = '';
            if (!p) return;
            if (confirm(secilen.length + ' reklam ' + p.ad + (is === 'ekle' ? ' projesinin önerilen yerlerine eklensin mi?' : ' projesinden kaldırılsın mı? Diğer projelerde kalır.'))) topluIlerleme(secilen, is, p.id, p.ad + (is === 'ekle' ? ': ekleniyor' : ': kaldırılıyor'));
          };
        });
      },
    };
  }
  /** Seçili kampanyaları sırayla işler; biri olmazsa ötekiler sürer, olmayanlar yeniden denenebilir. */
  function topluIlerleme(secilen, is, deger, baslik) {
    var m = $('#modal'), sil = is === 'sil';
    var isler = secilen.map(function (asil) {
      var y = sil ? { k: kopya(asil) } : C.topluUygula(asil, is, deger, PROJELER);
      return { asil: asil, k: y.k, d: y.k ? 'bekliyor' : 'atlandi', not: y.neden || 'Sırada', hatalar: {} };
    });
    var AD = { bekliyor: ['taslak', 'Sırada'], atlandi: ['taslak', 'Atlandı'], suruyor: ['planli', 'Sürüyor'], tamam: ['yayinda', 'Tamam'], hata: ['durduruldu', 'Olmadı'] };
    m.hidden = false; document.body.style.overflow = 'hidden';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece" style="width:min(620px,100%)"><div class="ry-cekmece-bas"><h2>' + esc(baslik) + '</h2></div><div class="ry-form rm-ilerleme" id="i-liste"></div><div class="ry-cekmece-alt"><span class="ry-ipucu" id="i-not" aria-live="polite"></span><div class="row"><button class="btn ghost" id="i-yeniden" type="button" hidden>Olmayanları yeniden dene</button><button class="btn primary" id="i-kapat" type="button" disabled>Kapat</button></div></div></div>';
    function ciz_() {
      $('#i-liste').innerHTML = isler.map(function (x) { return '<div class="rm-adim" data-adim="' + x.asil.id + '"><div><b>' + esc(x.asil.ad) + '</b><small>' + esc(x.not) + '</small></div><span class="ry-rozet-durum d-' + AD[x.d][0] + '">' + AD[x.d][1] + '</span></div>'; }).join('');
    }
    async function calis() {
      S.mesgul = true; $('#i-yeniden').hidden = true; $('#i-kapat').disabled = true;
      var kuyruk = isler.filter(function (x) { return x.d === 'bekliyor' || x.d === 'hata'; });
      for (var i = 0; i < kuyruk.length; i++) {
        var x = kuyruk[i]; x.d = 'suruyor'; x.hatalar = {};
        $('#i-not').textContent = (i + 1) + '/' + kuyruk.length + '. Bitene kadar bu sayfayı kapatmayın.';
        var adim = (function (y) { return function (id, d, aciklama) { var ad = proje(id) ? proje(id).ad : 'Dosyalar'; if (d === 'hata') y.hatalar[id] = ad + ': ' + aciklama; y.not = ad + ': ' + aciklama; ciz_(); }; })(x);
        var hata;
        try { hata = await yayinla(x.k, x.asil, adim, sil); } catch (e) { hata = 1; x.hatalar.genel = e.message; }
        x.d = hata ? 'hata' : 'tamam';
        x.not = hata ? Object.keys(x.hatalar).map(function (h) { return x.hatalar[h]; }).join(' · ') : sil ? 'Bütün projelerden kaldırıldı' : 'Bütün projelere işlendi';
        ciz_();
      }
      S.mesgul = false;
      var say = function (d) { return isler.filter(function (y) { return y.d === d; }).length; };
      $('#i-kapat').disabled = false; $('#i-yeniden').hidden = !say('hata');
      $('#i-not').textContent = say('tamam') + ' reklam tamam' + (say('atlandi') ? ', ' + say('atlandi') + ' atlandı' : '') + (say('hata') ? ', ' + say('hata') + ' olmadı' : '') + '.';
    }
    $('#i-kapat').onclick = function () { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; cizSekme(); };
    $('#i-yeniden').onclick = calis;
    ciz_(); calis();
  }
  function reklamlarCiz(kap) {
    var l = S.merkez.kampanyalar || [];
    if (!l.length) { kap.innerHTML = '<div class="ry-kart"><div class="ry-bos">Henüz buradan yayınlanmış reklam yok. Yeni reklam düğmesiyle ilkini ekleyin.</div></div>'; return; }
    kap.innerHTML = '<div class="ry-kart">' + hizliSec() + '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th class="rm-sec">' + tumuKutusu() + '</th><th></th><th>Reklam</th><th>Durum</th><th>Projeler</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th></th></tr></thead><tbody>' + l.map(function (k) {
      var d = C.durum(k, bugun()), st = istat(k), resim = k.poster || (k.asil[0] && k.asil[0].yol), hata = false;
      var yer = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length || (k.sonuc[p.id] && !k.sonuc[p.id].ok); }).map(function (p) { var s = k.sonuc[p.id], h = s && !s.ok; hata = hata || h; return '<span class="rm-yer' + (h ? ' hata' : '') + '" style="--renk:' + p.renk + '" title="' + esc(h ? s.hata : (k.hedefler[p.id] || []).length + ' yer') + '">' + esc(p.ad) + (h ? ': olmadı' : ' · ' + k.hedefler[p.id].length) + '</span>'; }).join('');
      return '<tr data-id="' + k.id + '">' + secKutusu(k.id, k.ad) + '<td>' + (resim ? '<img class="ry-kucukresim" alt="" src="' + esc(C.RAW + resim) + '">' : '') + '</td><td><div class="ry-ad">' + esc(k.ad) + '<small>' + (k.bitis ? 'Bitiş ' + trTarih(k.bitis) : 'Süresiz') + '</small></div></td><td><span class="ry-rozet-durum d-' + d[0] + '">' + d[1] + '</span></td><td><div class="rm-yerler">' + yer + '</div></td><td class="sayi">' + sayi(st.g) + '</td><td class="sayi">' + sayi(st.t) + '</td><td><div class="ry-islem">' +
        (hata ? '<button class="btn primary" type="button" data-is="dene">Yeniden dene</button>' : '') + '<button class="btn ghost" type="button" data-is="rapor">Rapor</button><button class="btn ghost" type="button" data-is="duzenle">Düzenle</button><button class="btn ghost" type="button" data-is="durum">' + (k.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="sil">Sil</button></div></td></tr>';
    }).join('') + '</tbody></table></div></div><div id="toplu"></div><p class="ry-ipucu">Sayılar son 30 gündür; SepetMix\'in sayıları kendi uygulamasındaki panelde görünür.</p>';
    secimKur(kap, l.map(function (k) { return { id: k.id, aktif: k.aktif }; }), function (idler) { return kampanyaCubugu(idler, l); });
    $$('[data-is]', kap).forEach(function (b) {
      b.onclick = function () {
        var id = b.closest('tr').dataset.id, asil = S.merkez.kampanyalar.filter(function (x) { return x.id === id; })[0], k = kopya(asil);
        if (b.dataset.is === 'rapor') return raporAc(asil);
        if (b.dataset.is === 'duzenle') return duzenleyici(asil);
        if (b.dataset.is === 'dene') return ilerleme(k, asil, !!k.siliniyor, 'Yeniden deneniyor');
        if (b.dataset.is === 'durum') { k.aktif = !k.aktif; return ilerleme(k, asil, false, k.aktif ? 'Başlatılıyor' : 'Durduruluyor'); }
        if (confirm('"' + k.ad + '" bütün projelerden kalıcı olarak silinsin mi?')) ilerleme(k, asil, true, 'Siliniyor');
      };
    });
  }
  // ---------- Reklam verenler ----------
  // Başvurular reklam sayacında durur. İletişim bilgisi kampanyaya yazılmaz: merkez.json herkese açık depodadır.
  // Görüşme durumu ayrıntılı panelle ortaktır (localStorage, yalnız bu bilgisayar).
  var IC = 'netice_reklam_ic';
  var BASVURU_DURUM = [['', 'Yeni'], ['gorusuluyor', 'Görüşülüyor'], ['anlasildi', 'Anlaşıldı'], ['olumsuz', 'Olumsuz']];
  function icOku() { var v; try { v = JSON.parse(localStorage.getItem(IC)); } catch (e) { v = null; } v = v || {}; v.k = v.k || {}; v.b = v.b || {}; return v; }
  function basvuruDurumu(id, durum) { var v = icOku(); if (durum) v.b[id] = durum; else delete v.b[id]; localStorage.setItem(IC, JSON.stringify(v)); }
  function yeniBasvuru() { var b = icOku().b; return (S.basvurular || []).filter(function (x) { return !b[x.id]; }).length; }
  function basvuruAl() {
    return fetch(SAYAC + '/basvurular', { headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) { if (!r.ok) throw new Error(); return r.json(); })
      .then(function (j) { S.basvurular = j.basvurular || []; S.basvuruHata = false; }).catch(function () { S.basvuruHata = true; });
  }
  function basvuruYeri(b) {
    var p = /^([a-z0-9_-]+)\/(site|card|banner)$/.exec(b.alan || '');
    if (!p) return 'Yer belirtmedi';
    if (p[2] === 'site') { var a = C.alanBul(proje('site'), p[1]); return 'neticeoptik.com' + (a ? ' · ' + a.ad : ''); }
    return 'Uygulama içinden başvurdu';
  }
  function verenlerCiz(kap) {
    var l = S.basvurular || [], durum = icOku().b;
    kap.innerHTML = '<div class="ry-kart-bas"><p class="ry-ipucu">Anlaştığınız firmanın görselini alın, Reklam hazırla\'ya basın; istediğiniz projelerde yayınlansın.</p><div class="ry-islem"><a class="btn ghost" href="/reklam-ver" target="_blank" rel="noopener">Başvuru sayfasını gör</a><button class="btn ghost" type="button" id="b-yenile">Yenile</button></div></div>' +
      (S.basvuruHata ? '<div class="ry-uyari">Başvurular okunamadı. Biraz sonra Yenile\'ye basın.</div>' : '') +
      (l.length ? '<div class="ry-basvurular">' + l.map(function (b) {
        var tel = (b.telefon || '').replace(/[^\d+]/g, ''), wa = tel.replace(/^\+|^00/, '').replace(/^0/, '90');
        return '<article class="ry-basvuru" data-id="' + esc(b.id) + '"><div class="ry-basvuru-bas"><div><b>' + esc(b.firma || b.ad) + '</b><small>' + esc(b.firma ? b.ad : '') + '</small></div><small>' + new Date(b.zaman).toLocaleString('tr-TR', { dateStyle: 'medium', timeStyle: 'short' }) + '</small></div>' +
          '<div class="ry-ipucu">' + esc(basvuruYeri(b)) + '</div><p>' + esc(b.mesaj) + '</p><div class="row">' +
          (b.eposta ? '<a class="btn ghost" href="mailto:' + esc(b.eposta) + '?subject=' + encodeURIComponent('Reklam başvurunuz') + '">E-posta</a>' : '') +
          (tel ? '<a class="btn ghost" href="tel:' + esc(tel) + '">Ara</a><a class="btn ghost" href="https://wa.me/' + esc(wa) + '" target="_blank" rel="noopener">WhatsApp</a>' : '') +
          '<select data-bd aria-label="Görüşme durumu">' + BASVURU_DURUM.map(function (d) { return '<option value="' + d[0] + '"' + ((durum[b.id] || '') === d[0] ? ' selected' : '') + '>' + d[1] + '</option>'; }).join('') + '</select>' +
          '<button class="btn primary" type="button" data-bk>Reklam hazırla</button><button class="btn ghost" type="button" data-bsil>Sil</button></div></article>';
      }).join('') + '</div>' : S.basvuruHata ? '' : '<div class="ry-kart"><div class="ry-bos">' + (S.basvurular ? 'Henüz başvuru yok. Firmalar neticeoptik.com/reklam-ver sayfasındaki formu doldurunca burada görünür.' : 'Yükleniyor…') + '</div></div>') +
      '<p class="ry-ipucu">Başvurular 365 gün sonra kendiliğinden silinir. Görüşme durumu yalnız bu bilgisayarda tutulur.</p>';
    $('#b-yenile').onclick = function (e) { e.target.disabled = true; basvuruAl().then(cizSekme); };
    $$('.ry-basvuru', kap).forEach(function (el) {
      var id = el.dataset.id, b = l.filter(function (x) { return x.id === id; })[0];
      $('[data-bd]', el).onchange = function (e) { basvuruDurumu(id, e.target.value); menuCiz(); };
      $('[data-bk]', el).onclick = function () {
        if (!icOku().b[id]) basvuruDurumu(id, 'gorusuluyor');
        var hedef = {};
        PROJELER.forEach(function (p) { hedef[p.id] = onerilenYerler(p); });
        duzenleyici(null, { ad: b.firma ? (b.firma + ' reklamı').slice(0, 80) : '', tanitilan: '', hedefler: hedef });
      };
      $('[data-bsil]', el).onclick = function (e) {
        if (!confirm((b.firma || b.ad) + ' başvurusu kalıcı olarak silinsin mi?')) return;
        e.target.disabled = true;
        fetch(SAYAC + '/basvuru/' + id, { method: 'DELETE', headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) {
          if (!r.ok) throw new Error('Silinemedi (' + r.status + ')');
          S.basvurular = S.basvurular.filter(function (x) { return x.id !== id; }); basvuruDurumu(id, ''); cizSekme();
        }).catch(function (er) { e.target.disabled = false; bildir(er.message, true); });
      };
    });
  }
  function digerCiz(kap) {
    var p = proje(S.suz), l = projeKayitlari(p), eski = l && l.filter(function (r) { return !r.merkez; }), yazar = !!(S.izin[p.id] && eski && eski.length);
    kap.innerHTML = '<div class="ry-kart"><div class="ry-suzgec">' + PROJELER.map(function (x) { var y = projeKayitlari(x); return '<button class="ry-cip" type="button" data-suz="' + x.id + '" aria-pressed="' + (x.id === S.suz) + '">' + esc(x.ad) + '<span class="n">' + (y ? y.filter(function (r) { return !r.merkez; }).length : '…') + '</span></button>'; }).join('') + '</div>' +
      (!l ? '<div class="ry-bos">Liste okunamadı ya da hâlâ yükleniyor.</div>' : '' + (yazar ? hizliSec() : '') + '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr>' + (yazar ? '<th class="rm-sec">' + tumuKutusu() + '</th>' : '') + '<th></th><th>Reklam</th><th>Durum</th><th></th></tr></thead><tbody>' + eski.map(function (r) {
        return '<tr data-id="' + esc(r.id) + '">' + (yazar ? secKutusu(r.id, r.ad) : '') + '<td>' + (guvenliAdres(r.resim) ? '<img class="ry-kucukresim" loading="lazy" alt="" src="' + esc(r.resim) + '">' : '<span class="ry-kucukresim metin">' + (r.video ? 'VİDEO' : '') + '</span>') + '</td><td><div class="ry-ad">' + esc(r.ad) + '<small>' + esc(r.yer) + '</small></div></td><td><span class="ry-rozet-durum d-' + (r.aktif ? 'yayinda">Açık' : 'durduruldu">Kapalı') + '</span></td><td><div class="ry-islem">' + (S.izin[p.id] ? '<button class="btn ghost" type="button" data-is="durum">' + (r.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="sil">Sil</button>' : '') + '</div></td></tr>';
      }).join('') + '</tbody></table></div>') + '</div><div id="toplu"></div>';
    $$('[data-suz]', kap).forEach(function (b) { b.onclick = function () { S.suz = b.dataset.suz; digerCiz(kap); }; });
    async function uygula(idler, is) {
      var secilen = eski.filter(function (r) { return idler.indexOf(String(r.id)) >= 0 && (is === 'sil' || r.aktif !== (is === 'baslat')); }), kilitli = 0;
      if (is === 'baslat') { var n = secilen.length; secilen = secilen.filter(function (r) { return !r.kilit; }); kilitli = n - secilen.length; }
      if (!secilen.length) { bildir(kilitli ? 'Şerit reklamlar bu uygulamada şimdilik başlatılamıyor.' : 'Seçilenler zaten bu durumda.', !!kilitli); return; }
      if (is === 'sil' && !confirm((secilen.length === 1 ? '"' + secilen[0].ad + '" ' : secilen.length + ' reklam ') + p.ad + ' projesinden kalıcı olarak silinsin mi?')) return;
      $$('button, input, select', kap).forEach(function (x) { x.disabled = true; });
      S.mesgul = true;
      var biten = 0;
      try {
        if (p.tip === 'cook') {
          for (var r of secilen) {
            bildir('Çook Tatlı Hayat: ' + (biten + 1) + '/' + secilen.length);
            await cook(is === 'sil' ? 'sil' : 'durum', { id: r.id, aktif: is === 'baslat' ? 1 : 0 });
            var id = r.id; biten++;
            S.cook = S.cook.filter(function (x) { return is !== 'sil' || x.id !== id; }).map(function (x) { return x.id === id ? Object.assign({}, x, { aktif: is === 'baslat' ? 1 : 0 }) : x; });
          }
        } else {
          S.listeler[p.id] = await dosyaGuncelle(p.depo, p.dosya, 'Reklam Merkezi: ' + secilen.length + ' reklam ' + { sil: 'silindi', baslat: 'başlatıldı', durdur: 'durduruldu' }[is], function (v) { return C.topluListe(v, p, secilen.map(function (x) { return String(x.id); }), is); });
          biten = secilen.length;
        }
        bildir((biten > 1 ? biten + ' reklam ' : '') + { sil: 'Silindi.', baslat: 'Başlatıldı.', durdur: 'Durduruldu.' }[is] + (kilitli ? ' ' + kilitli + ' şerit reklam başlatılmadı: bu uygulamada şimdilik kapalı.' : ''));
      } catch (e) { bildir((biten ? biten + ' reklam işlendi, kalanı olmadı: ' : '') + e.message, true); }
      S.mesgul = false; cizSekme();
    }
    if (yazar) secimKur(kap, eski, function (idler) {
      return {
        html: '<button class="btn primary" type="button" data-t="baslat">Başlat</button><button class="btn ghost" type="button" data-t="durdur">Durdur</button><button class="btn ghost rm-sil" type="button" data-t="sil">Sil</button>',
        bagla: function (yer) { $$('[data-t]', yer).forEach(function (b) { b.onclick = function () { uygula(idler, b.dataset.t); }; }); },
      };
    });
    $$('[data-is]', kap).forEach(function (b) {
      b.onclick = function () {
        var id = b.closest('tr').dataset.id, r = eski.filter(function (x) { return String(x.id) === id; })[0];
        uygula([id], b.dataset.is === 'sil' ? 'sil' : r.aktif ? 'durdur' : 'baslat');
      };
    });
  }

  // ---------- Açılış ----------
  /** Anahtar gerçekten yazabiliyor mu? Hiçbir yere bağlanmayan küçük bir parça yazılarak sınanır. */
  function izinBak(depo) {
    return gh(depo, '/git/blobs', { method: 'POST', body: { content: 'izin', encoding: 'utf-8' } }).then(function (r) { return r.ok; }).catch(function () { return false; });
  }
  function yukle() {
    var hata = function () {};
    var isler = [izinBak(C.DEPO).then(function (ok) { ['netice', 'sinav', 'kolluk', 'site'].forEach(function (x) { S.izin[x] = ok; }); }), izinBak('emrgngr/sepetmix-ios').then(function (ok) { S.izin.sepetmix = ok; })];
    PROJELER.forEach(function (p) { if (p.dosya) isler.push(dosyaOku(p.depo, p.dosya).then(function (d) { S.listeler[p.id] = d.veri; }).catch(hata)); });
    isler.push(cookListe().catch(hata).then(function () { S.izin.cook = !!S.cookJeton; if (S.cookJeton) return cook('istatistik', { gun: 30 }).then(function (j) { (j.istatistik || []).forEach(function (x) { S.cookOzet[x.id] = x; }); }).catch(hata); }));
    isler.push(fetch(SAYAC + '/ozet?gun=30', { headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) { return r.ok ? r.json() : {}; }).then(function (j) { S.ozet = j.reklamlar || {}; }).catch(hata));
    isler.push(basvuruAl());
    isler.forEach(function (i) { i.then(function () { if ($('#modal').hidden && !(document.activeElement && document.activeElement.closest('#icerik form'))) cizSekme(); }); });
  }
  async function girisYap(anahtar, hatirla) {
    S.anahtar = anahtar.trim();
    var r = await gh('', '/user');
    if (r.status === 401) throw new Error('Anahtar geçersiz ya da süresi dolmuş.');
    if (!r.ok) throw new Error('GitHub\'a bağlanılamadı (' + r.status + ').');
    S.kullanici = await r.json();
    var m = await dosyaOku(C.DEPO, C.MERKEZ_DOSYA);
    S.merkez = m.veri.kampanyalar ? m.veri : { kampanyalar: [] };
    [localStorage, sessionStorage].forEach(function (d) { d.removeItem('netice_reklam_anahtar'); });
    (hatirla ? localStorage : sessionStorage).setItem('netice_reklam_anahtar', S.anahtar);
    S.sepetAnahtar = oku('rm_sepet_anahtar'); S.cookJeton = oku('rm_cook_jeton');
    $('#giris').hidden = true; $('#uygulama').hidden = false;
    $('#kullanici').innerHTML = '<span>Giriş: <b>' + esc(S.kullanici.login) + '</b></span><a href="reklam.html" style="color:#fff">Sitenin ayrıntılı paneli</a><button type="button" id="cikis">Çıkış yap</button>';
    $('#cikis').onclick = function () { ['netice_reklam_anahtar', 'rm_sepet_anahtar', 'rm_cook_jeton'].forEach(function (x) { localStorage.removeItem(x); sessionStorage.removeItem(x); }); location.reload(); };
    S.sekme = location.hash.slice(1) || 'genel';
    cizSekme(); yukle();
  }
  function girisGoster(hata) { $('#uygulama').hidden = true; $('#giris').hidden = false; $('#giris-hata').textContent = hata || ''; }
  $('#yeni-dugme').onclick = function () { duzenleyici(null); };
  $('#giris-form').onsubmit = function (e) {
    e.preventDefault(); var b = $('#giris-form button'); b.disabled = true;
    girisYap($('#giris-anahtar').value, $('#giris-hatirla').checked).catch(function (er) { girisGoster(er.message); }).then(function () { b.disabled = false; });
  };
  window.addEventListener('beforeunload', function (e) { if (S.mesgul) { e.preventDefault(); e.returnValue = ''; } });
  var kayitli = oku('netice_reklam_anahtar');
  if (kayitli) girisYap(kayitli, !!localStorage.getItem('netice_reklam_anahtar')).catch(function (e) { girisGoster(e.message); }); else girisGoster();
})();
