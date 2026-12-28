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
    ['digerleri', 'Eski reklamlar', 'Projelerin kendi panellerinden girilmiş reklamlar', '<path d="M4 6h16M4 12h16M4 18h16"/>'],
  ];

  var S = { anahtar: '', sepetAnahtar: '', cookJeton: '', kullanici: null, sekme: 'genel', merkez: { kampanyalar: [] }, listeler: {}, izin: {}, cook: null, ozet: {}, cookOzet: {}, blob: {}, suz: 'netice', mesgul: false };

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
  function cookImza(k, olcu) { return [k.tur].concat(k.dosya[olcu] || []).join('|'); }
  async function cookYayinla(k, p, kaydet, bilgi) {
    if (!S.cookJeton) throw new Error('Önce Projeler sayfasından Çook Tatlı Hayat\'a giriş yapın');
    k.cook = k.cook || {};
    var hedef = k.hedefler.cook || [], liste = await cookListe();
    var ortak = { link: k.baglanti, baslangic: trTarih(k.baslangic), bitis: trTarih(k.bitis), buton: k.dugme, indirim: k.kod, geri_sayim: 0 };
    async function silHepsi(idler) { for (var id of idler) await cook('sil', { id: id }); }
    for (var alan of Object.keys(k.cook)) {
      if (hedef.indexOf(alan) >= 0) continue;
      await silHepsi(k.cook[alan].id); delete k.cook[alan];
    }
    var n = 0;
    for (var a of hedef) {
      bilgi('Yer ' + (++n) + '/' + hedef.length + ': ' + C.alanBul(p, a).ad);
      var olcu = C.alanBul(p, a).olcu, imza = cookImza(k, olcu), eski = k.cook[a];
      if (eski && eski.imza === imza && eski.tamam) {
        for (var id of eski.id) { await cook('duzenle', Object.assign({ id: id }, ortak)); await cook('durum', { id: id, aktif: k.aktif ? 1 : 0 }); }
        continue;
      }
      // Yarım kalmış ya da dosyası değişmiş yer: eskisi, yenileri eklendikten sonra silinir.
      var silinecek = eski ? eski.id.concat(eski.silinecek || []) : [];
      var kayit = k.cook[a] = { id: [], imza: imza, tamam: false, silinecek: silinecek };
      // Slider ayarı alandaki bütün reklamlarla ortaktır: mevcut geçiş ve süre korunur.
      var komsu = liste.filter(function (r) { return String(r.alan) === a && r.gosterim === 'slider' && Number(r.aktif); })[0];
      var slider = k.tur !== 'video' && (k.tur === 'slider' || komsu);
      for (var yol of k.dosya[olcu]) {
        var alanlar = Object.assign({ alan: a, tur: k.tur === 'video' ? 'video' : 'gorsel', gosterim: slider ? 'slider' : 'sabit', gecis: komsu ? komsu.gecis : 1, sure: komsu ? komsu.sure : k.tur === 'slider' ? k.sure : 3, dosya: await blobAl(yol) }, ortak);
        if (k.tur === 'video') { alanlar.video_bicim = 'dongu'; alanlar.video_kirp = 0; if (k.poster) alanlar.kapak = await blobAl(k.poster); }
        var yeniId = 0, hata = null;
        try { yeniId = Number((await cook('ekle', alanlar)).id) || 0; } catch (e) { hata = e; }
        if (!yeniId) { // Slider eklemede 0 dönebiliyor; bağlantı koptuysa da kayıt oluşmuş olabilir.
          var bilinen = {}; liste.forEach(function (r) { bilinen[r.id] = 1; });
          try {
            var bul = ((await cook('liste')).reklamlar || []).filter(function (r) { return !bilinen[r.id] && String(r.alan) === a && (r.link || '') === k.baglanti; });
            yeniId = bul.length ? Math.max.apply(null, bul.map(function (r) { return Number(r.id); })) : 0;
          } catch (e) { hata = hata || e; }
        }
        if (!yeniId) { await kaydet(); throw hata || new Error('Eklenen reklamın numarası alınamadı'); }
        kayit.id.push(yeniId);
        liste.push({ id: yeniId, alan: Number(a), link: k.baglanti, gosterim: slider ? 'slider' : 'sabit', gecis: alanlar.gecis, sure: alanlar.sure, aktif: 1, dosya: guvenliAdres(C.RAW + yol) });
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
    var x = Object.assign({}, k); x.asil = k.asil.map(function (a) { return { yol: a.yol, en: a.en, boy: a.boy, boyut: a.boyut, saniye: a.saniye }; });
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
  function duzenleyici(asil) {
    var k = asil ? kopya(asil) : C.yeniKampanya();
    var m = $('#modal'), acik = {};
    m.hidden = false; document.body.style.overflow = 'hidden';
    function kapat() { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; }
    function kaynakUrl(a) { return a.el ? a.el.src : C.RAW + a.yol; }
    function asilHtml() {
      var video = k.tur === 'video';
      return '<label class="rm-birak" id="birak"><b>' + (video ? 'Video seçin' : k.tur === 'slider' ? 'Görselleri seçin' : 'Görsel seçin') + '</b><span>' +
        (video ? 'MP4. Farklı şekillerde (yatay, dikey) birden çok video seçerseniz her yere en uygunu gider.' : k.tur === 'slider' ? 'En çok 10 görsel, bu sırayla kayar.' : 'Bir görsel yeter; bütün ölçüler ondan hazırlanır. Farklı şekillerde birkaç görsel seçerseniz her yere en uygunu gider.') +
        '</span><input type="file" id="dosyalar" accept="' + (video ? 'video/mp4' : 'image/jpeg,image/png,image/webp') + '" multiple hidden></label>' +
        (k.asil.length ? '<div class="rm-asil">' + k.asil.map(function (a, i) {
          return '<figure>' + (video ? '<video src="' + esc(kaynakUrl(a)) + '" muted playsinline preload="metadata"></video>' : '<img src="' + esc(kaynakUrl(a)) + '" alt="Görsel ' + (i + 1) + '">') + '<figcaption>' + a.en + '×' + a.boy + '<button type="button" data-asil-sil="' + i + '">Kaldır</button></figcaption></figure>';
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
    function onizleHtml() {
      var l = C.gerekenOlculer(k, PROJELER);
      if (!l.length || !k.asil.length) return '<div class="ry-bos">Görseli ve yerleri seçince her ölçünün önizlemesi burada görünür.</div>';
      return '<div class="rm-olculer">' + l.map(function (o) {
        var u = C.OLCULER[o], s = C.enUygun(k.asil, o, k.uyar[o]);
        var kim = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).some(function (id) { var a = C.alanBul(p, id); return a && (a.olcu === o || (p.tip === 'site' && a.bicim === 'bant' && o === '16x9')); }); });
        return '<div class="rm-olcu' + (u.boy > u.en ? ' dik' : '') + '" data-olcu="' + o + '"><div class="rm-olcu-bas">' + u.ad + '<span>' + u.en + '×' + u.boy + '</span></div><canvas></canvas><div class="rm-yerler">' + kim.map(function (p) { return '<span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span>'; }).join('') + '</div>' +
          (k.tur === 'video' ? '' : '<div class="rm-olcu-ayar"><button class="ry-cip" type="button" data-mod="sigdir" aria-pressed="' + (s.mod === 'sigdir') + '">Tamamı görünsün</button><button class="ry-cip" type="button" data-mod="kirp" aria-pressed="' + (s.mod === 'kirp') + '">Alanı doldur</button>' +
            (k.tur === 'gorsel' && k.asil.length > 1 ? '<select data-kaynak aria-label="Kullanılacak görsel">' + k.asil.map(function (a, i) { return '<option value="' + i + '"' + (i === s.kaynak ? ' selected' : '') + '>Görsel ' + (i + 1) + '</option>'; }).join('') + '</select>' : '') + '</div>') + '</div>';
      }).join('') + '</div>';
    }
    function onizle() {
      var kap = $('#on', m); if (!kap) return;
      kap.innerHTML = onizleHtml();
      $$('.rm-olcu', kap).forEach(function (el) {
        var o = el.dataset.olcu, u = C.OLCULER[o], s = C.enUygun(k.asil, o, k.uyar[o]), t = $('canvas', el), g = Math.min(1, 640 / u.en);
        kaynakYukle(k.asil[s.kaynak], k.tur).then(function (a) { ciz(t, a.el, Math.round(u.en * g), Math.round(u.boy * g), k.tur === 'video' ? (s.fark > 0.12 ? 'sigdir' : 'kirp') : s.mod); }).catch(function (e) { bildir(e.message, true); });
        $$('[data-mod]', el).forEach(function (b) { b.onclick = function () { k.uyar[o] = Object.assign({}, k.uyar[o], { mod: b.dataset.mod }); onizle(); }; });
        var sec = $('[data-kaynak]', el); if (sec) sec.onchange = function () { k.uyar[o] = { kaynak: Number(sec.value) }; onizle(); };
      });
      uyari();
    }
    function uyari() {
      var h = C.hataBul(k, PROJELER);
      $('#uyari', m).innerHTML = h.length ? '<div class="ry-uyari">' + h.map(esc).join('<br>') + '</div>' : '<div class="ry-uyari iyi">Hazır.' + (k.baglanti ? '' : ' Bağlantı yok: reklama dokununca bir yer açılmaz.') + '</div>';
      return h;
    }
    function oneriler(p) { return p.onerilen.filter(function (id) { var a = C.alanBul(p, id); return a && !a.kilit; }); }
    function hedefCiz() {
      $('#hedefler', m).innerHTML = hedefHtml();
      $$('.rm-hedef', m).forEach(function (el) {
        var p = proje(el.dataset.proje);
        var koy = function (l) { k.hedefler[p.id] = l; hedefCiz(); onizle(); };
        $('[data-proje-sec]', el).onchange = function (e) { koy(e.target.checked ? oneriler(p) : []); };
        $('[data-ac]', el).onclick = function () { acik[p.id] = !acik[p.id]; hedefCiz(); };
        $$('[data-hizli]', el).forEach(function (b) { b.onclick = function () { koy(b.dataset.hizli === 'oneri' ? oneriler(p) : b.dataset.hizli === 'yok' ? [] : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; })); }; });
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
    }
    var tr = k.dil === 'tr';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece"><div class="ry-cekmece-bas"><div><h2>' + (asil ? 'Reklamı düzenle' : 'Yeni reklam') + '</h2><span class="ry-ipucu">Bir kez yükleyin, seçtiğiniz bütün projelerde yayınlansın.</span></div><button class="ry-ikon" type="button" data-kapat aria-label="Kapat">✕</button></div>' +
      '<div class="ry-cekmece-govde"><div class="ry-form">' +
      '<section class="ry-bolum"><h3><i>1</i>Reklam</h3><div class="ry-tur" style="grid-template-columns:repeat(3,1fr)">' + [['gorsel', 'Görsel'], ['slider', 'Kayan görseller'], ['video', 'Video']].map(function (t) { return '<label><input type="radio" name="tur" value="' + t[0] + '"' + (k.tur === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      '<div id="asil" style="display:grid;gap:12px"></div><label id="sure-kutu"' + (k.tur === 'slider' ? '' : ' hidden') + '>Her görsel kaç saniye<input type="number" min="2" max="10" data-k="sure" value="' + k.sure + '"></label></section>' +
      '<section class="ry-bolum"><h3><i>2</i>Ne tanıtılıyor?</h3><div class="ry-secim">' + TANITIM.map(function (t) { return '<label><input type="radio" name="tanitim" value="' + t[0] + '"' + (asil && k.tanitilan === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      '<label>Reklamın adı (yalnız siz görürsünüz)<input data-k="ad" maxlength="80" value="' + esc(k.ad) + '"></label><label>Dokununca açılacak adres<input data-k="baglanti" inputmode="url" placeholder="https://" value="' + esc(k.baglanti) + '"></label>' +
      '<div class="ry-satir"><label>Düğme yazısı (isteğe bağlı)<input data-k="dugme" maxlength="24" placeholder="ör. Hemen incele" value="' + esc(k.dugme) + '"></label><label>İndirim kodu (isteğe bağlı)<input data-k="kod" maxlength="24" value="' + esc(k.kod) + '"></label></div></section>' +
      '<section class="ry-bolum"><h3><i>3</i>Nerede yayınlansın?</h3><div class="ry-hizli"><button type="button" data-toplu="oneri">Bütün projeler, önerilen yerler</button><button type="button" data-toplu="hepsi">Bütün projeler, tüm yerler</button><button type="button" data-toplu="yok">Temizle</button></div><div id="hedefler" style="display:grid;gap:10px"></div></section>' +
      '<section class="ry-bolum"><h3><i>4</i>Kime ve ne zaman?</h3><div class="ry-secim"><label><input type="radio" name="dil" value="tr"' + (tr ? ' checked' : '') + '>Türkçe reklam, yalnız Türkiye</label><label><input type="radio" name="dil" value="yabanci"' + (tr ? '' : ' checked') + '>Yabancı dilde reklam</label></div>' +
      '<div id="dil-kutu"' + (tr ? ' hidden' : '') + ' style="display:grid;gap:8px"><div class="ry-secim">' + Object.keys(DILLER).map(function (d) { return '<label><input type="checkbox" name="diller" value="' + d + '"' + (k.diller.indexOf(d) >= 0 ? ' checked' : '') + '>' + DILLER[d] + '</label>'; }).join('') + '</div><span class="ry-ipucu">SepetMix ve Çook Tatlı Hayat kullanıcıları Türkçe; yabancı dilde reklamda bu iki projeyi kapatmanız önerilir.</span></div>' +
      '<div class="ry-satir"><label>Başlangıç (boş: hemen)<input type="date" data-k="baslangic" value="' + esc(k.baslangic) + '"></label><label>Bitiş (boş: süresiz)<input type="date" data-k="bitis" value="' + esc(k.bitis) + '"></label></div></section></div>' +
      '<aside class="ry-onizleme"><h3>Önizleme</h3><div id="uyari"></div><div id="on"></div></aside></div>' +
      '<div class="ry-cekmece-alt"><button class="btn ghost" type="button" data-kapat>Vazgeç</button><button class="btn primary" type="button" id="yayinla">' + (asil ? 'Değişiklikleri yayınla' : 'Yayınla') + '</button></div></div>';
    $$('[data-kapat]', m).forEach(function (b) { b.onclick = function () { if (k.asil.some(function (a) { return a.yeni && !a.yol; }) && !confirm('Yayınlanmadan kapatılsın mı?')) return; kapat(); }; });
    $$('[data-k]', m).forEach(function (el) { el.oninput = function () { k[el.dataset.k] = el.type === 'number' ? Math.min(10, Math.max(2, Number(el.value) || 4)) : el.value.trim(); uyari(); }; });
    $$('[name=tur]', m).forEach(function (r) {
      r.onchange = function () {
        if ((r.value === 'video') !== (k.tur === 'video')) k.asil = [];
        k.tur = r.value; k.uyar = {}; $('#sure-kutu', m).hidden = k.tur !== 'slider'; asilCiz(); onizle();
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
          k.hedefler[p.id] = b.dataset.toplu === 'yok' || k.tanitilan === p.id ? [] : b.dataset.toplu === 'oneri' ? oneriler(p) : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; });
        });
        hedefCiz(); onizle();
      };
    });
    $$('[name=dil]', m).forEach(function (r) { r.onchange = function () { k.dil = r.value; $('#dil-kutu', m).hidden = k.dil === 'tr'; uyari(); }; });
    $$('[name=diller]', m).forEach(function (r) { r.onchange = function () { k.diller = $$('[name=diller]:checked', m).map(function (x) { return x.value; }); uyari(); }; });
    $('#yayinla', m).onclick = function () {
      var h = uyari();
      if (h.length) { bildir(h[0], true); return; }
      ilerleme(k, asil, false, 'Yayınlanıyor');
    };
    asilCiz(); hedefCiz(); onizle();
  }

  // ---------- Sayfalar ----------
  function menuCiz() {
    $('#menu').innerHTML = SEKMELER.map(function (s) { return '<button type="button" data-sekme="' + s[0] + '"' + (S.sekme === s[0] ? ' aria-current="page"' : '') + '><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">' + s[3] + '</svg><span class="etiket">' + s[1] + '</span></button>'; }).join('');
    $$('#menu button').forEach(function (b) { b.onclick = function () { S.sekme = b.dataset.sekme; history.replaceState(null, '', '#' + S.sekme); cizSekme(); window.scrollTo(0, 0); }; });
  }
  function cizSekme() {
    var s = SEKMELER.filter(function (x) { return x[0] === S.sekme; })[0] || SEKMELER[0];
    S.sekme = s[0]; menuCiz();
    $('#baslik').textContent = s[1]; $('#altbaslik').textContent = s[2];
    ({ genel: genelCiz, reklamlar: reklamlarCiz, digerleri: digerCiz })[S.sekme]($('#icerik'));
  }
  function projeKayitlari(p) { // {id, ad, resim, video, aktif, yer, merkez}
    if (p.tip === 'cook') {
      var bizim = {};
      (S.merkez.kampanyalar || []).forEach(function (k) { Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.concat(k.cook[a].silinecek || []).forEach(function (id) { bizim[id] = 1; }); }); });
      return S.cook && S.cook.map(function (r) { var a = C.alanBul(p, String(r.alan)); return { id: r.id, ad: a ? a.ad : 'Alan ' + r.alan, resim: r.tur === 'video' ? r.kapak : r.dosya, video: r.tur === 'video', aktif: !!Number(r.aktif), yer: r.link || '', merkez: !!bizim[r.id] }; });
    }
    var v = S.listeler[p.id];
    return v && (v[C.listeAdi(p)] || []).map(function (r) {
      var site = p.tip === 'site', resim = site ? r.gorsel || r.poster || (r.slaytlar && r.slaytlar[0] && r.slaytlar[0].gorsel) : r.dosya;
      if (site && resim && !/^https:|^\//.test(resim)) resim = C.RAW + 'reklam/site_' + resim;
      var video = /\.(mp4|mov|m4v|webm)$/i.test(resim || '') || r.tur === 'video';
      return { id: r.id, ad: r.ad || '(adsız)', resim: video && !site ? '' : resim, video: video, aktif: site ? r.durum === 'aktif' : r.aktif !== false && !r.taslak, merkez: !!C.kampanyaKimligi(r.id),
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
  function istat(k) {
    var g = 0, t = 0;
    ['n', 's', 'k'].forEach(function (kod) { ['k', 's', 't', 'h'].forEach(function (b) { var o = S.ozet[k.id + kod + b]; if (o) { g += o.a.g + o.b.g; t += o.a.t + o.b.t; } }); });
    ['b', 's', 'c'].forEach(function (b) { var o = S.ozet['w_' + k.id + 'w' + b]; if (o) { g += o.a.g + o.b.g; t += o.a.t + o.b.t; } });
    Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.forEach(function (id) { var o = S.cookOzet[id]; if (o) { g += o.a.gor + o.b.gor; t += o.a.tik + o.b.tik; } }); });
    return { g: g, t: t };
  }
  function reklamlarCiz(kap) {
    var l = S.merkez.kampanyalar || [];
    if (!l.length) { kap.innerHTML = '<div class="ry-kart"><div class="ry-bos">Henüz buradan yayınlanmış reklam yok. Yeni reklam düğmesiyle ilkini ekleyin.</div></div>'; return; }
    kap.innerHTML = '<div class="ry-kart"><div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th></th><th>Reklam</th><th>Durum</th><th>Projeler</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th></th></tr></thead><tbody>' + l.map(function (k) {
      var d = C.durum(k, bugun()), st = istat(k), resim = k.poster || (k.asil[0] && k.asil[0].yol), hata = false;
      var yer = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length || (k.sonuc[p.id] && !k.sonuc[p.id].ok); }).map(function (p) { var s = k.sonuc[p.id], h = s && !s.ok; hata = hata || h; return '<span class="rm-yer' + (h ? ' hata' : '') + '" style="--renk:' + p.renk + '" title="' + esc(h ? s.hata : (k.hedefler[p.id] || []).length + ' yer') + '">' + esc(p.ad) + (h ? ': olmadı' : ' · ' + k.hedefler[p.id].length) + '</span>'; }).join('');
      return '<tr data-id="' + k.id + '"><td>' + (resim ? '<img class="ry-kucukresim" alt="" src="' + esc(C.RAW + resim) + '">' : '') + '</td><td><div class="ry-ad">' + esc(k.ad) + '<small>' + (k.bitis ? 'Bitiş ' + trTarih(k.bitis) : 'Süresiz') + '</small></div></td><td><span class="ry-rozet-durum d-' + d[0] + '">' + d[1] + '</span></td><td><div class="rm-yerler">' + yer + '</div></td><td class="sayi">' + sayi(st.g) + '</td><td class="sayi">' + sayi(st.t) + '</td><td><div class="ry-islem">' +
        (hata ? '<button class="btn primary" type="button" data-is="dene">Yeniden dene</button>' : '') + '<button class="btn ghost" type="button" data-is="duzenle">Düzenle</button><button class="btn ghost" type="button" data-is="durum">' + (k.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="sil">Sil</button></div></td></tr>';
    }).join('') + '</tbody></table></div></div><p class="ry-ipucu">Sayılar son 30 gündür; SepetMix\'in sayıları kendi uygulamasındaki panelde görünür.</p>';
    $$('[data-is]', kap).forEach(function (b) {
      b.onclick = function () {
        var id = b.closest('tr').dataset.id, asil = S.merkez.kampanyalar.filter(function (x) { return x.id === id; })[0], k = kopya(asil);
        if (b.dataset.is === 'duzenle') return duzenleyici(asil);
        if (b.dataset.is === 'dene') return ilerleme(k, asil, !!k.siliniyor, 'Yeniden deneniyor');
        if (b.dataset.is === 'durum') { k.aktif = !k.aktif; return ilerleme(k, asil, false, k.aktif ? 'Başlatılıyor' : 'Durduruluyor'); }
        if (confirm('"' + k.ad + '" bütün projelerden kalıcı olarak silinsin mi?')) ilerleme(k, asil, true, 'Siliniyor');
      };
    });
  }
  function digerCiz(kap) {
    var p = proje(S.suz), l = projeKayitlari(p);
    kap.innerHTML = '<div class="ry-kart"><div class="ry-suzgec">' + PROJELER.map(function (x) { var y = projeKayitlari(x); return '<button class="ry-cip" type="button" data-suz="' + x.id + '" aria-pressed="' + (x.id === S.suz) + '">' + esc(x.ad) + '<span class="n">' + (y ? y.filter(function (r) { return !r.merkez; }).length : '…') + '</span></button>'; }).join('') + '</div>' +
      (!l ? '<div class="ry-bos">Liste okunamadı ya da hâlâ yükleniyor.</div>' : '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th></th><th>Reklam</th><th>Durum</th><th></th></tr></thead><tbody>' + l.filter(function (r) { return !r.merkez; }).map(function (r) {
        return '<tr data-id="' + esc(r.id) + '"><td>' + (guvenliAdres(r.resim) ? '<img class="ry-kucukresim" loading="lazy" alt="" src="' + esc(r.resim) + '">' : '<span class="ry-kucukresim metin">' + (r.video ? 'VİDEO' : '') + '</span>') + '</td><td><div class="ry-ad">' + esc(r.ad) + '<small>' + esc(r.yer) + '</small></div></td><td><span class="ry-rozet-durum d-' + (r.aktif ? 'yayinda">Açık' : 'durduruldu">Kapalı') + '</span></td><td><div class="ry-islem">' + (S.izin[p.id] ? '<button class="btn ghost" type="button" data-is="durum">' + (r.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="sil">Sil</button>' : '') + '</div></td></tr>';
      }).join('') + '</tbody></table></div>') + '</div>';
    $$('[data-suz]', kap).forEach(function (b) { b.onclick = function () { S.suz = b.dataset.suz; digerCiz(kap); }; });
    $$('[data-is]', kap).forEach(function (b) {
      b.onclick = function () {
        var id = b.closest('tr').dataset.id, r = l.filter(function (x) { return String(x.id) === id; })[0], sil = b.dataset.is === 'sil';
        if (sil && !confirm('"' + r.ad + '" ' + p.ad + ' projesinden kalıcı olarak silinsin mi?')) return;
        $$('[data-is]', kap).forEach(function (x) { x.disabled = true; });
        var is = p.tip === 'cook' ? cook(sil ? 'sil' : 'durum', { id: id, aktif: r.aktif ? 0 : 1 }).then(function () {
          S.cook = S.cook.filter(function (x) { return !sil || String(x.id) !== id; }).map(function (x) { return String(x.id) === id ? Object.assign({}, x, { aktif: r.aktif ? 0 : 1 }) : x; });
        }) : dosyaGuncelle(p.depo, p.dosya, 'Reklam Merkezi: ' + (sil ? 'silindi' : r.aktif ? 'durduruldu' : 'başlatıldı'), function (v) {
          var ad = C.listeAdi(p);
          v[ad] = (v[ad] || []).filter(function (x) { return !sil || String(x.id) !== id; });
          v[ad].forEach(function (x) { if (String(x.id) !== id) return; if (p.tip === 'site') x.durum = r.aktif ? 'durduruldu' : 'aktif'; else { x.aktif = !r.aktif; if (!r.aktif) delete x.taslak; } });
          v.guncelleme = new Date().toISOString();
          return v;
        }).then(function (v) { S.listeler[p.id] = v; });
        is.then(function () { bildir(sil ? 'Silindi.' : r.aktif ? 'Durduruldu.' : 'Başlatıldı.'); }).catch(function (e) { bildir(e.message, true); }).then(function () { digerCiz(kap); });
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
