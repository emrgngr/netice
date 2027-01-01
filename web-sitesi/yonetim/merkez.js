/* Reklam Merkezi — tek yerden bütün projelere reklam.
 *
 * GitHub'daki listeler (Netice, Sınav, Kolluk, Berrak, site, SepetMix) yayın anahtarıyla doğrudan güncellenir;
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
    ['berrak', 'Netice Berrak', 'https://www.neticeoptik.com/berrak'],
    ['kitabe', 'Netice Kitabe', 'https://www.neticeoptik.com/kitabe'],
    ['kunye', 'Netice Künye', 'https://www.neticeoptik.com/kunye'],
    ['ekip', 'Netice Ekip', 'https://www.neticeoptik.com/ekip'],
    ['mihman', 'Netice Mihman', 'https://www.neticeoptik.com/mihman'],
    ['nizam', 'Netice Nizam', 'https://www.neticeoptik.com/nizam'],
    ['sepetmix', 'SepetMix', 'https://www.sepetmix.com/'],
    ['cook', 'Çook Tatlı Hayat', 'https://play.google.com/store/apps/details?id=co.median.android.yeexkkp'],
    ['', 'Başka bir marka', ''],
  ];
  var SEKMELER = [
    ['genel', 'Genel bakış', 'Bütün projelerin durumu tek sayfada', '<path d="M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z"/>'],
    ['reklamlar', 'Reklamlarım', 'Buradan yayınlanan reklamlar: önizleyin, düzenleyin, durdurun', '<path d="M3 11l15-6v14L3 13z"/><path d="M7 13v5a2 2 0 0 0 4 0v-4"/>'],
    ['yerler', 'Reklam yerleri', 'Her projenin bütün reklam yerleri: dolu mu, boş mu, nerede görünüyor', '<rect x="3" y="4" width="18" height="16" rx="2"/><path d="M3 9h18M8 14h8"/>'],
    ['takvim', 'Takvim', 'Hangi reklam ne zaman yayında', '<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/>'],
    ['raporlar', 'Raporlar', 'Projeleri ve reklamları karşılaştırın', '<path d="M4 20V10M10 20V4M16 20v-7M21 20H3"/>'],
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
  function nisan(p) { return '<img class="rm-nisan' + (p.genis ? ' genis' : '') + '" src="' + p.logo + '" alt="">'; }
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
  function adlar(l) { return l.map(function (p) { return p.ad; }).join(', '); }
  function guvenliAdres(u) { return /^https:\/\//.test(u || '') ? u : ''; }

  // ---------- GitHub ----------
  function anahtarFor(depo) { return depo === C.DEPO ? S.anahtar : S.sepetAnahtar || S.anahtar; }
  function gh(depo, yol, ayar) {
    ayar = ayar || {};
    var h = { Authorization: 'Bearer ' + anahtarFor(depo), Accept: 'application/vnd.github+json', 'X-GitHub-Api-Version': '2022-11-28' };
    if (ayar.body) h['Content-Type'] = 'application/json';
    var iste = function (n) {
      return fetch('https://api.github.com' + (depo ? '/repos/' + depo : '') + yol, { method: ayar.method || 'GET', headers: h, body: ayar.body ? JSON.stringify(ayar.body) : undefined, cache: 'no-store' }).then(function (r) {
        // Çok sayıda reklam art arda yüklenince GitHub kısa süre bekletir; söylediği kadar beklenip yeniden denenir.
        var sn = r.status === 429 || r.status === 403 ? Number(r.headers.get('retry-after')) : 0;
        return sn && n < 3 ? bekle(Math.min(sn, 120) * 1000).then(function () { return iste(n + 1); }) : r;
      });
    };
    return iste(0);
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
    if (!S.cookJeton) throw new Error('Bağlı değil. Genel bakış sayfasında şifresini yazıp bağlanın, sonra Yeniden dene\'ye basın');
    k.cook = k.cook || {};
    var hedef = k.hedefler.cook || [], liste = await cookListe(), parca = C.parcalar(k);
    var ortak = { link: k.baglanti, baslangic: trTarih(k.baslangic), bitis: trTarih(k.bitis), buton: k.dugme, indirim: k.kod, geri_sayim: k.geriSayim && k.bitis ? 1 : 0 };
    async function silHepsi(idler) { for (var id of idler) await cook('sil', { id: id }); }
    for (var alan of Object.keys(k.cook)) {
      if (hedef.indexOf(alan) >= 0) continue;
      await silHepsi(k.cook[alan].id); delete k.cook[alan];
    }
    var n = 0;
    for (var a of hedef) {
      bilgi('Yer ' + (++n) + '/' + hedef.length + ': ' + C.alanBul(p, a).ad);
      var x = parca.filter(function (y) { return (y.hedefler.cook || []).indexOf(a) >= 0; })[0]; // iki içerikli reklamda bu yerin içeriği
      var olcu = C.alanOlcu(x, p, C.alanBul(p, a)), imza = cookImza(x, olcu), eski = k.cook[a];
      if (eski && eski.imza === imza && eski.tamam) {
        for (var e = 0; e < eski.id.length; e++) { await cook('duzenle', Object.assign({ id: eski.id[e] }, ortak, { link: C.slaytBaglantisi(x, e) })); await cook('durum', { id: eski.id[e], aktif: k.aktif ? 1 : 0 }); }
        continue;
      }
      // Yarım kalmış ya da dosyası değişmiş yer: eskisi, yenileri eklendikten sonra silinir.
      var silinecek = eski ? eski.id.concat(eski.silinecek || []) : [];
      var kayit = k.cook[a] = { id: [], imza: imza, tamam: false, silinecek: silinecek };
      // Slider ayarı alandaki bütün reklamlarla ortaktır: istenmedikçe oradaki geçiş ve süre korunur.
      var komsu = liste.filter(function (r) { return String(r.alan) === a && r.gosterim === 'slider' && Number(r.aktif) && silinecek.indexOf(r.id) < 0; })[0];
      var ayar = komsu && !(x.tur === 'slider' && x.ortakGecis) ? { gecis: komsu.gecis, sure: komsu.sure } : x.tur === 'slider' ? { gecis: C.secenek(C.GECISLER, x.gecis).cook, sure: x.sure } : { gecis: 1, sure: 3 };
      var slider = x.tur !== 'video' && (x.tur === 'slider' || komsu);
      for (var s = 0; s < x.dosya[olcu].length; s++) {
        var yol = x.dosya[olcu][s], link = C.slaytBaglantisi(x, s);
        var alanlar = Object.assign({ alan: a, tur: x.tur === 'video' ? 'video' : 'gorsel', gosterim: slider ? 'slider' : 'sabit', gecis: ayar.gecis, sure: ayar.sure, dosya: await blobAl(yol) }, ortak, { link: link });
        if (x.tur === 'video') { alanlar.video_bicim = x.ses === 'sesli' ? 'sesli' : 'dongu'; alanlar.video_kirp = cookKirp(x, olcu); if (x.poster) alanlar.kapak = await blobAl(x.poster); }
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
  /** Kaynağı istenen ölçüde çizer: şablon o ölçü için yeniden dizilir, görsel kırpılır ya da sığdırılır. */
  function cizKaynak(tuval, a, en, boy, mod) {
    if (a.sablon) window.ReklamSablon.ciz(tuval, a.sablon, (a.foto || []).map(function (f) { return f && f.el; }), en, boy); else ciz(tuval, a.el, en, boy, mod);
    return tuval;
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
  /** Şablona konan fotoğraf: şablon düzenlenirken yeniden kullanılır. */
  async function fotoHazirla(dosya) { var f = await kaynakHazirla(dosya, 'gorsel'); return { yeni: f.yeni, el: f.el }; }
  async function fotoAc(f) { f.el = await resimAc(f.yeni || await blobAl(f.yol)); return f; }
  async function kaynakYukle(a, tur) {
    if (a.el) return a;
    if (a.sablon) {
      await window.ReklamSablon.yaziTipi();
      for (var f of a.foto || []) if (f && !f.el) await fotoAc(f);
      a.el = document.createElement('canvas'); cizKaynak(a.el, a, 1280, 720);
      a.kucuk = URL.createObjectURL(await jpeg(a.el));
      return a;
    }
    var b = await blobAl(a.yol);
    a.el = tur === 'video' ? await videoAc(b) : await resimAc(b);
    return a;
  }

  // ---------- Yayın ----------
  function sade(k) { // merkez.json'a yazılacak hâl
    var asil = function (l) { return l.map(function (a) { return { yol: a.yol, en: a.en, boy: a.boy, boyut: a.boyut, saniye: a.saniye, baglanti: a.baglanti, sablon: a.sablon, foto: a.foto && a.foto.map(function (f) { return f && { yol: f.yol }; }) }; }); };
    var x = Object.assign({}, k, { asil: asil(k.asil) });
    if (k.diger) x.diger = Object.assign({}, k.diger, { asil: asil(k.diger.asil) });
    return kopya(x);
  }
  async function medyaHazirla(k, bilgi) {
    var damga = Date.now().toString(36);
    await icerikHazirla(k, C.parcalar(k)[0], k.id + '_' + damga, bilgi);
    if (k.diger) await icerikHazirla(k.diger, C.parcalar(k)[1], k.id + '_' + damga + 'b', bilgi);
  }
  /** h: k ya da k.diger (sonuç buraya yazılır), x: aynı içerik, kendi yerleriyle (C.parcalar). */
  async function icerikHazirla(h, x, on, bilgi) {
    var n = 0, yukle = function (ad, blob) { return dosyaYukle(C.MERKEZ_MEDYA + on + '_' + ad, blob); };
    for (var a of h.asil) {
      if (a.yol) continue;
      var sira = h.asil.indexOf(a);
      bilgi('Dosya yükleniyor ' + (++n) + '/' + h.asil.length);
      if (a.sablon) {
        for (var j = 0; j < (a.foto || []).length; j++) if (a.foto[j] && !a.foto[j].yol) a.foto[j].yol = await yukle('foto' + sira + '_' + j + '.jpg', a.foto[j].yeni);
        a.yol = await yukle('asil' + sira + '.jpg', await jpeg((await kaynakYukle(a)).el));
      } else a.yol = await yukle('asil' + sira + (h.tur === 'video' ? '.mp4' : '.jpg'), a.yeni);
    }
    var olculer = C.gerekenOlculer(x, PROJELER), eskiDosya = h.dosya || {}, eskiImza = h.imza || {};
    h.dosya = {}; h.imza = {};
    if (h.tur === 'video') {
      if (!h.poster || eskiImza.poster !== h.asil[0].yol) h.poster = await yukle('kapak.jpg', await kapakCiz(h.asil[0]));
      h.imza.poster = h.asil[0].yol;
    } else h.poster = '';
    for (var o of olculer) {
      var secim = C.enUygun(h.asil, o, h.uyar[o]);
      if (h.tur === 'video') { h.dosya[o] = [h.asil[secim.kaynak].yol]; continue; }
      var imza = JSON.stringify(olcuPlani(h, o).map(function (y) { return [y[0].yol, y[1]]; }));
      if (eskiImza[o] === imza && eskiDosya[o]) { h.dosya[o] = eskiDosya[o]; h.imza[o] = imza; continue; }
      bilgi(C.OLCULER[o].ad + ' hazırlanıyor (' + C.OLCULER[o].en + '×' + C.OLCULER[o].boy + ')');
      var bloblar = await olcuCiz(h, o), yollar = [];
      for (var i = 0; i < bloblar.length; i++) yollar.push(await yukle(o + '_' + i + '.jpg', bloblar[i]));
      h.dosya[o] = yollar; h.imza[o] = imza;
    }
  }
  async function kapakCiz(a) {
    var v = (await kaynakYukle(a, 'video')).el, t = document.createElement('canvas'), o = Math.min(1, 1280 / v.videoWidth);
    ciz(t, v, Math.round(v.videoWidth * o), Math.round(v.videoHeight * o), 'kirp');
    return jpeg(t);
  }
  /** Bu ölçüde kullanılacak kaynaklar ve yerleşimleri. */
  function olcuPlani(h, o) {
    var l = h.tur === 'slider' ? h.asil : [h.asil[C.enUygun(h.asil, o, h.uyar[o]).kaynak]];
    return l.map(function (a) { return [a, C.enUygun([a], o, { mod: (h.uyar[o] || {}).mod }).mod]; });
  }
  async function olcuCiz(h, o) {
    var l = [];
    for (var y of olcuPlani(h, o)) l.push(await jpeg(cizKaynak(document.createElement('canvas'), await kaynakYukle(y[0], h.tur), C.OLCULER[o].en, C.OLCULER[o].boy, y[1])));
    return l;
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
        return '<div class="rm-adim" data-adim="' + x + '">' + (p ? nisan(p) : '<span class="rm-nisan harf">↑</span>') + '<div><b>' + (p ? esc(p.ad) : 'Dosyalar') + '</b><small>' + esc(y[1]) + '</small></div><span class="ry-rozet-durum d-' + AD[y[0]][0] + '">' + AD[y[0]][1] + '</span></div>';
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

  /** Gerçek oynatıcının aynısı: sitenin slider hareketi, uygulamaların süresiyle (reklam.css). */
  function slaytKur(kutu, ogeler, gecis, saniye, zamanlar) {
    var ser = document.createElement('div'); ser.className = 'nr-slider nr-gecis-' + gecis;
    var nok = document.createElement('div'); nok.className = 'nr-noktalar';
    var sl = ogeler.map(function (t, i) { var d = document.createElement('div'); d.className = 'nr-slayt' + (i ? '' : ' on'); d.appendChild(t); ser.appendChild(d); var b = document.createElement('button'); b.type = 'button'; b.tabIndex = -1; if (!i) b.className = 'on'; nok.appendChild(b); return d; });
    ser.appendChild(nok); kutu.appendChild(ser);
    var git = window.NeticeReklam.slaytDondur(ser, sl, nok), n = 0;
    if (sl.length > 1) zamanlar.push(setInterval(function () { git(++n); }, saniye * 1000));
  }

  // ---------- Düzenleyici ----------
  var GUNLER = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
  function saatler(ilk, son, secili) { var h = ''; for (var i = ilk; i <= son; i++) h += '<option value="' + i + '"' + (i === secili ? ' selected' : '') + '>' + (i < 10 ? '0' : '') + i + ':00</option>'; return h; }
  function onerilenYerler(p) { return p.onerilen.filter(function (id) { var a = C.alanBul(p, id); return a && !a.kilit; }); }
  /** asil: düzenlenen reklam; basla: yeni reklamın hazır gelen alanları (reklam veren başvurusundan).
   *  toplu: seçilen her dosya ayrı reklam olur; bağlantı, tarih ve yerler ortaktır. O zaman k ortak ayarları ve seçili dosyayı tutar. */
  function duzenleyici(asil, basla, toplu) {
    var k = asil ? kopya(asil) : Object.assign(C.yeniKampanya(), basla || {});
    var m = $('#modal'), acik = {}, ak = 0; // ak: 0 ana içerik, 1 ikinci içerik
    var ogeler = [], os = 0; // toplu eklemede dosyalar {ad, baglanti, tur, asil, uyar} ve önizlenen dosyanın sırası
    if (toplu) k.boyutla = true; // her dosya, seçili yerlerden boyutuna uyanlara gider
    if (basla) PROJELER.forEach(function (p) { if ((k.hedefler[p.id] || []).length && Object.keys(k.hedefler).length === 1) acik[p.id] = true; });
    function ic() { return ak && k.diger ? k.diger : k; } // düzenlenen içerik
    function parca() { return toplu && ogeler[os] ? Object.assign({}, k, { hedefler: C.ogeHedefleri(k, ogeler[os], PROJELER) }) : C.parcalar(k)[k.diger ? ak : 0]; } // aynı içerik, yalnız kendi yerleriyle
    function icAd(n) { var t = [k.tur, k.diger && k.diger.tur], ad = { gorsel: 'Görsel', slider: 'Slider', video: 'Video' }; return (t[0] === t[1] ? (n + 1) + '. ' : '') + ad[t[n]]; }
    /** Yüklenmemiş dosyalarla da önizleme: ölçüler tarayıcıda çizilir. */
    async function canliDosya(x, o) {
      if (x.tur === 'video') { var v = x.asil[o === 'poster' ? 0 : C.enUygun(x.asil, o, x.uyar[o]).kaynak]; if (o === 'poster') return URL.createObjectURL(await kapakCiz(v)); return [v.yeni ? (await kaynakYukle(v, 'video')).el.src : C.RAW + v.yol]; }
      return (await olcuCiz(x, o)).map(function (b) { return URL.createObjectURL(b); });
    }
    m.hidden = false; document.body.style.overflow = 'hidden';
    function kapat() { zamanlar.forEach(clearInterval); m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; }
    function kaynakUrl(a) { return a.sablon ? a.kucuk || C.RAW + a.yol : a.el ? a.el.src : C.RAW + a.yol; }
    var zamanlar = []; // önizlemede dönen sliderlar
    function asilHtml() {
      var video = ic().tur === 'video';
      return '<label class="rm-birak" id="birak"><b>' + (video ? 'Video seçin' : ic().tur === 'slider' ? 'Görselleri seçin' : 'Görsel seçin') + '</b><span>' +
        (video ? 'MP4. Farklı şekillerde (yatay, dikey) birden çok video seçerseniz her yere en uygunu gider.' : ic().tur === 'slider' ? 'En çok 10 görsel, bu sırayla kayar.' : 'Bir görsel yeter; bütün ölçüler ondan hazırlanır. Farklı şekillerde birkaç görsel seçerseniz her yere en uygunu gider.') +
        '</span><input type="file" id="dosyalar" accept="' + (video ? 'video/mp4' : 'image/jpeg,image/png,image/webp') + '" multiple hidden></label>' +
        (asil || k.diger ? '' : '<button class="rm-bag rm-topluya" type="button" id="topluya">Her dosya ayrı reklam olsun: toplu ekle</button>') +
        (video ? '' : '<button class="btn ghost rm-sablondan" type="button" id="sablondan">Görseliniz yoksa: hazır şablondan tasarlayın</button>') +
        (ic().asil.length ? '<div class="rm-asil">' + ic().asil.map(function (a, i) {
          return '<figure>' + (video ? '<video src="' + esc(kaynakUrl(a)) + '" muted playsinline preload="metadata"></video>' : '<img src="' + esc(kaynakUrl(a)) + '" alt="Görsel ' + (i + 1) + '">') + '<figcaption>' + (a.sablon ? '<button type="button" class="rm-duz" data-sablon="' + i + '">Tasarımı düzenle</button>' : a.en + '×' + a.boy) + '<button type="button" data-asil-sil="' + i + '">Kaldır</button></figcaption>' +
            (ic().tur === 'slider' ? '<div class="rm-sira"><button type="button" class="ry-ikon" data-tasi="-1" data-i="' + i + '" aria-label="Öne al"' + (i ? '' : ' disabled') + '>←</button><b>' + (i + 1) + '</b><button type="button" class="ry-ikon" data-tasi="1" data-i="' + i + '" aria-label="Sona al"' + (i < ic().asil.length - 1 ? '' : ' disabled') + '>→</button></div><input class="rm-slayt-bag" data-slayt-bag="' + i + '" inputmode="url" placeholder="Ayrı bağlantı (isteğe bağlı)" aria-label="' + (i + 1) + '. görselin bağlantısı" value="' + esc(a.baglanti || '') + '">' : '') + '</figure>';
        }).join('') + '</div>' : '');
    }
    // ---------- Toplu ekleme ----------
    function ogeSec(i) {
      os = Math.max(0, Math.min(i, ogeler.length - 1));
      var o = ogeler[os];
      k.tur = o ? o.tur : 'gorsel'; k.asil = o ? o.asil : []; k.uyar = o ? o.uyar : {}; k.ad = o ? o.ad : '';
    }
    function oneri(p) { return toplu && k.boyutla ? C.herOlcudenYer(p) : onerilenYerler(p); }
    function sekil(a) { var r = a.en / a.boy; return a.en + '×' + a.boy + ' · ' + (r > 2.2 ? 'ince uzun' : r > 1.1 ? 'yatay' : r > 0.9 ? 'kare' : 'dikey'); }
    /** Dosyanın gideceği ölçüler: işaretliler otomatik gelir, dokununca değişir. */
    function ogeYerHtml(o, i) {
      var l = C.ogeOlculeri(k, o, PROJELER), bas = '<small>' + sekil(o.asil[0]) + '</small>';
      if (!k.boyutla) return bas;
      if (!l.length) return bas + '<small>Yerleri 3. bölümde seçince bu dosyaya uyanlar burada işaretlenir.</small>';
      var h = C.ogeHedefleri(k, o, PROJELER), disi = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length && !h[p.id].length; }).map(function (p) { return esc(p.ad); });
      var not = l.some(function (x) { return x.uygun; }) ? '' : 'Boyutuna tam uyan yer seçili değil, en yakını işaretlendi.';
      var gider = l.filter(function (x) { return x.secili; }).map(function (x) { return C.OLCULER[x.olcu].ad + ' (' + x.say + ' yer)'; }).join(', ');
      return bas + '<span class="rm-oge-gider"><span>' + (gider ? 'Gideceği: <b>' + gider + '</b>' : '<b>Yer seçilmedi</b>') + '</span><button type="button" class="rm-bag" data-oge-ac="' + i + '" aria-expanded="' + !!o.acik + '">' + (o.acik ? 'Tamam' : 'Değiştir') + '</button></span>' + (!o.acik ? '' : '<div class="rm-oge-olcu" role="group" aria-label="' + (i + 1) + '. reklamın gideceği yerler">' + l.map(function (x) { return '<button type="button" class="ry-cip" data-oge-olcu="' + x.olcu + '" data-i="' + i + '" aria-pressed="' + x.secili + '">' + C.OLCULER[x.olcu].ad + '<span class="n">' + x.say + '</span></button>'; }).join('') + '</div>') + (not ? '<small>' + not + '</small>' : '') + (disi.length ? '<small>Boyutuna uyan yeri olmadığı için gitmeyeceği: ' + disi.join(', ') + '</small>' : '');
    }
    /** 3. bölümdeki yerler değişince dosyaların uygun yerleri de değişir; yazı kutularına dokunulmaz. */
    function ogeYerleriCiz() {
      if (!toplu) return;
      $$('[data-oge-yer]', m).forEach(function (el) { el.innerHTML = ogeYerHtml(ogeler[+el.dataset.ogeYer], +el.dataset.ogeYer); });
      $$('[data-oge-ac]', m).forEach(function (b) { b.onclick = function () { var i = b.dataset.ogeAc; ogeler[+i].acik = !ogeler[+i].acik; ogeYerleriCiz(); $('[data-oge-ac="' + i + '"]', m).focus({ preventScroll: true }); }; });
      $$('[data-oge-olcu]', m).forEach(function (b) {
        b.onclick = function () {
          var i = +b.dataset.i, o = ogeler[i], q = '[data-oge-olcu="' + b.dataset.ogeOlcu + '"][data-i="' + i + '"]';
          o.yerler = o.yerler || {}; o.yerler[b.dataset.ogeOlcu] = b.getAttribute('aria-pressed') !== 'true';
          if (i === os) { ogeYerleriCiz(); onizle(); } else { os = i; topluYenile(); }
          var y = $(q, m); if (y) y.focus({ preventScroll: true });
        };
      });
    }
    function topluCiz() {
      var kap = $('#asil', m), yer = kap.querySelector('.rm-ogeler'), kay = yer ? yer.scrollTop : 0;
      kap.innerHTML = '<label class="rm-birak" id="birak"><b>' + (ogeler.length ? 'Dosya ekleyin' : 'Görselleri ve videoları seçin') + '</b><span>Birlikte en çok ' + C.TOPLU_SINIR + ' dosya seçebilirsiniz (görsel: JPG, PNG, WebP; video: MP4). Her dosya ayrı bir reklam olur.</span><input type="file" id="dosyalar" accept="image/jpeg,image/png,image/webp,video/mp4" multiple hidden></label>' +
        (ogeler.length ? '<div class="rm-ogeler">' + ogeler.map(function (o, i) {
          var a = o.asil[0], u = esc(kaynakUrl(a)), n = (i + 1) + '. reklamın ';
          return '<div class="rm-oge' + (i === os ? ' secili' : '') + '"><button class="rm-oge-resim" type="button" data-oge="' + i + '" aria-pressed="' + (i === os) + '" aria-label="' + n + 'önizlemesini göster">' + (o.tur === 'video' ? '<video src="' + u + '" muted playsinline preload="metadata"></video><i>Video</i>' : '<img src="' + u + '" alt="">') + '</button><div class="rm-oge-alan"><input data-oge-ad="' + i + '" maxlength="80" aria-label="' + n + 'adı" placeholder="Reklamın adı" value="' + esc(o.ad) + '"><input data-oge-bag="' + i + '" inputmode="url" aria-label="' + n + 'bağlantısı" placeholder="Ayrı bağlantı" value="' + esc(o.baglanti) + '"></div><button class="ry-ikon" type="button" data-oge-sil="' + i + '" aria-label="' + n + 'dosyasını kaldır">✕</button><div class="rm-oge-yer" data-oge-yer="' + i + '"></div></div>';
        }).join('') + '</div><span class="ry-ipucu">Resme dokununca o reklamın önizlemesi görünür. Ayrı bağlantıyı boş bırakırsanız ortak bağlantı kullanılır.</span>' : '');
      ogeYerleriCiz();
      yer = kap.querySelector('.rm-ogeler'); if (yer) yer.scrollTop = kay;
      var b = $('#birak', m);
      async function al(liste) {
        var hepsi = Array.prototype.slice.call(liste), bos = C.TOPLU_SINIR - ogeler.length, ilk = ogeler.length, hatalar = [];
        for (var i = 0; i < Math.min(hepsi.length, bos) && ogeler.length < C.TOPLU_SINIR; i++) {
          var f = hepsi[i], tur = /^video\//.test(f.type) ? 'video' : 'gorsel';
          b.querySelector('b').textContent = 'Okunuyor ' + (i + 1) + '/' + Math.min(hepsi.length, bos) + '…';
          try { ogeler.push({ ad: f.name.replace(/\.[^.]+$/, '').slice(0, 80), baglanti: '', tur: tur, asil: [await kaynakHazirla(f, tur)], uyar: {} }); } catch (e) { hatalar.push(f.name + ': ' + e.message); }
        }
        if (!m.contains(b)) return; // okunurken pencere kapatıldı
        if (hepsi.length > bos) hatalar.push('Bir seferde en çok ' + C.TOPLU_SINIR + ' reklam eklenebilir; ' + (hepsi.length - bos) + ' dosya alınmadı.');
        if (hatalar.length) bildir(hatalar.join(' '), true);
        if (ogeler.length > ilk && !ilk) os = 0;
        topluYenile();
      }
      $('#dosyalar', m).onchange = function (e) { al(e.target.files); };
      b.ondragover = function (e) { e.preventDefault(); b.classList.add('ustunde'); };
      b.ondragleave = function () { b.classList.remove('ustunde'); };
      b.ondrop = function (e) { e.preventDefault(); b.classList.remove('ustunde'); al(e.dataTransfer.files); };
      $$('[data-oge]', kap).forEach(function (x) { x.onclick = function () { os = +x.dataset.oge; topluYenile(); }; });
      $$('[data-oge-sil]', kap).forEach(function (x) { x.onclick = function () { var i = +x.dataset.ogeSil; ogeler.splice(i, 1); if (i < os) os--; topluYenile(); }; });
      $$('[data-oge-ad]', kap).forEach(function (x) { x.oninput = function () { var i = +x.dataset.ogeAd; ogeler[i].ad = x.value.trim(); if (i === os) k.ad = ogeler[i].ad; onBaslik(); uyari(); }; });
      $$('[data-oge-bag]', kap).forEach(function (x) { x.oninput = function () { ogeler[+x.dataset.ogeBag].baglanti = x.value.trim(); uyari(); }; });
    }
    function topluYenile() { ogeSec(os); turKutulari(); topluCiz(); onizle(); }
    function onBaslik() {
      if (!toplu) return;
      $('#on-baslik', m).textContent = 'Önizleme' + (ogeler.length ? ': ' + (os + 1) + '/' + ogeler.length + (k.ad ? ' · ' + k.ad : '') : '');
      $('#yayinla', m).textContent = ogeler.length > 1 ? ogeler.length + ' reklamı yayınla' : 'Yayınla';
      var h = $('#hepsine', m), ayni = ogeler.filter(function (o) { return o.tur === k.tur; }).length;
      h.hidden = ayni < 2 || !Object.keys(k.uyar).length;
      h.textContent = 'Bu yerleşimi bütün ' + (k.tur === 'video' ? 'videolara' : 'görsellere') + ' uygula';
    }
    function yerIcerigi(p, id) { return k.diger && (k.diger.yerler[p.id] || []).indexOf(id) >= 0 ? 1 : 0; }
    function yerIcerigiYaz(p, id, n) { var l = (k.diger.yerler[p.id] || []).filter(function (x) { return x !== id; }); if (n) l.push(id); k.diger.yerler[p.id] = l; }
    /** Bir reklamda iki içerik: her yerde hangisinin görüneceği 3. bölümde seçilir. */
    function icerikCiz() {
      if (toplu) return;
      var y = $('#icerikler', m);
      y.innerHTML = k.diger ? '<div class="rm-icerikler" role="group" aria-label="İçerik">' + [0, 1].map(function (n) { return '<button type="button" data-ic="' + n + '" aria-pressed="' + (ak === n) + '"><small>' + (n + 1) + '. içerik</small>' + icAd(n) + '</button>'; }).join('') + '</div><span class="ry-ipucu">Her reklam yerinde hangisinin görüneceğini 3. bölümde seçersiniz. <button type="button" class="rm-bag" data-ic-sil>İkinci içeriği kaldır</button></span>'
        : '<button type="button" class="btn ghost" data-ic-ekle>+ İkinci içerik ekle: kimi yerde görsel, kimi yerde video</button>';
      $$('[data-ic]', y).forEach(function (b) { b.onclick = function () { ak = +b.dataset.ic; icerikYenile(); }; });
      var e = $('[data-ic-ekle]', y), sil = $('[data-ic-sil]', y);
      if (e) e.onclick = function () { k.diger = { tur: k.tur === 'video' ? 'gorsel' : 'video', asil: [], uyar: {}, dosya: {}, imza: {}, poster: '', sure: 4, gecis: 'kaydir', ses: 'sessiz', zemin: '#000000', tekrar: true, yerler: {} }; ak = 1; icerikYenile(); hedefCiz(); };
      if (sil) sil.onclick = function () { if (k.diger.asil.length && !confirm('İkinci içerik (' + icAd(1) + ') kaldırılsın mı? Onun yerlerinde birinci içerik görünür.')) return; k.diger = null; ak = 0; icerikYenile(); hedefCiz(); };
    }
    function icerikYenile() {
      $$('[name=tur]', m).forEach(function (r) { r.checked = r.value === ic().tur; });
      ['sure', 'ses', 'zemin'].forEach(function (x) { $('[data-k=' + x + ']', m).value = ic()[x]; });
      $('[data-kutu=tekrar]', m).checked = ic().tekrar;
      icerikCiz(); turKutulari(); asilCiz(); onizle();
    }
    function sablonAc(i) {
      var eski = i == null ? null : ic().asil[i];
      SablonForm.ac(eski, function (y) {
        var a = { sablon: y.sablon, foto: y.foto, en: 1280, boy: 720, baglanti: eski ? eski.baglanti : undefined }, h = ic();
        if (eski) h.asil[i] = a; else if (h.tur === 'slider') h.asil.push(a); else h.asil = [a];
        h.uyar = {};
        if (!k.ad) { k.ad = y.sablon.v.baslik || y.sablon.v.oran || ''; $('[data-k=ad]', m).value = k.ad; }
        if (y.sablon.v.kod && !k.kod) { k.kod = y.sablon.v.kod; $('[data-k=kod]', m).value = k.kod; }
        sablonSayaci();
        kaynakYukle(a, h.tur).then(function () { asilCiz(); onizle(); }).catch(function (e) { bildir(e.message, true); });
      });
    }
    /** Süreli kampanya şablonu + bitiş tarihi: geri sayım kendiliğinden açılır. */
    function sablonSayaci() {
      var kutu = $('[data-kutu=geriSayim]', m);
      if (k.bitis && !k.geriSayim && C.parcalar(k).some(function (x) { return x.asil.some(function (a) { return a.sablon && window.ReklamSablon.bul(a.sablon.tip).geriSayim; }); })) { k.geriSayim = true; kutu.checked = true; kutu.closest('details').open = true; }
    }
    function hedefHtml() {
      return PROJELER.map(function (p) {
        var s = k.hedefler[p.id] || [], kendi = k.tanitilan === p.id;
        var not = s.length ? s.length + ' yer seçili' : kendi ? 'Kendi reklamı olduğu için seçilmedi' : p.kisa;
        var bag = S.izin[p.id] === false || S.izin[p.id] === null ? baglantiHtml(p) : '';
        if (S.izin[p.id] === false) not += ' · bağlantı gerekli';
        return '<div class="rm-hedef' + (s.length ? ' secili' : '') + '" data-proje="' + p.id + '"><div class="rm-hedef-bas"><label class="ry-anahtar"><input type="checkbox" data-proje-sec aria-label="' + esc(p.ad) + '"' + (s.length ? ' checked' : '') + '><span></span></label>' + nisan(p) +
          '<div class="rm-hedef-ad"><b>' + esc(p.ad) + '</b><small>' + esc(not) + '</small></div><button class="btn ghost" type="button" data-ac aria-expanded="' + !!acik[p.id] + '">' + (acik[p.id] ? 'Gizle' : 'Yerleri seç') + '</button></div>' + (s.length && bag ? '<div class="rm-hedef-govde">' + bag + '</div>' : '') +
          (acik[p.id] ? '<div class="rm-hedef-govde"><div class="ry-hizli"><button type="button" data-hizli="oneri">Önerilen yerler</button><button type="button" data-hizli="hepsi">Tüm yerler</button><button type="button" data-hizli="yok">Hiçbiri</button><button type="button" data-yer-goster>Yerleri ekranda gör</button>' + (k.diger && s.length ? [0, 1].map(function (n) { return '<button type="button" data-hepsi-ic="' + n + '">Hepsinde ' + icAd(n).toLocaleLowerCase('tr') + '</button>'; }).join('') : '') + '</div><div class="ry-secim">' +
            p.alanlar.map(function (a) { var sec = s.indexOf(a.id) >= 0; return '<span class="rm-yersec"><label class="' + (a.kilit ? 'kilitli' : '') + '" title="' + esc(a.kilit || a.aciklama) + '"><input type="checkbox" data-alan="' + esc(a.id) + '"' + (s.indexOf(a.id) >= 0 ? ' checked' : '') + (a.kilit ? ' disabled' : '') + '>' + esc(a.ad) + ' <small class="yr-oran">' + C.oranYazi(a.olcu) + '</small></label>' + (sec && k.diger ? '<span class="rm-icsec" role="group" aria-label="' + esc(a.ad) + ' için içerik">' + [0, 1].map(function (n) { return '<button type="button" data-ic-yer="' + esc(a.id) + '" data-n="' + n + '" aria-pressed="' + (yerIcerigi(p, a.id) === n) + '">' + icAd(n) + '</button>'; }).join('') + '</span>' : '') + '</span>'; }).join('') + '</div>' +
            (p.alanlar.some(function (a) { return a.kilit; }) ? '<span class="ry-ipucu">' + esc(p.alanlar.filter(function (a) { return a.kilit; })[0].kilit) + '</span>' : '') +
            (p.tip === 'sepetmix' && (k.dugme || k.kod) ? '<span class="ry-ipucu">SepetMix\'te düğme yazısı ve indirim kodu gösterilmez.</span>' : '') + '</div>' : '') + '</div>';
      }).join('');
    }
    function videoAyarHtml(o, s) {
      var a = ic().asil[s.kaynak], u = C.OLCULER[o], kaynak = a.en / a.boy, kutu = u.en / u.boy, gor = Math.round(100 * Math.min(kaynak / kutu, kutu / kaynak));
      var not = gor >= 98 ? 'Oran tam uyuyor.' : s.mod === 'kirp' ? 'Videonun %' + gor + '\'i görünür, kenarları kesilir.' : s.mod === 'uzat' ? 'Görüntü esner, oranı bozulur.' : 'Videonun tamamı görünür, alanın %' + gor + '\'ini kaplar.';
      return '<div class="rm-olcu-ayar">' + C.VIDEO_MODLARI.map(function (x) { return '<button class="ry-cip" type="button" data-mod="' + x.id + '" aria-pressed="' + (s.mod === x.id) + '">' + x.ad + '</button>'; }).join('') +
        (s.mod === 'kirp' && gor < 98 ? '<select data-odak aria-label="Görünecek kısım">' + C.ODAKLAR.map(function (x) { return '<option value="' + x[0] + '"' + (((ic().uyar[o] || {}).odak || 'orta') === x[0] ? ' selected' : '') + '>' + x[1] + ' görünsün</option>'; }).join('') + '</select>' : '') +
        (ic().asil.length > 1 ? '<select data-kaynak aria-label="Kullanılacak video">' + ic().asil.map(function (y, i) { return '<option value="' + i + '"' + (i === s.kaynak ? ' selected' : '') + '>Video ' + (i + 1) + '</option>'; }).join('') + '</select>' : '') + '</div><span class="ry-ipucu">' + not + '</span>';
    }
    function gecisCiz() {
      var kap = $('#gecisler', m), l = ic().asil.slice(0, 3);
      kap.innerHTML = C.GECISLER.map(function (g) { return '<label class="rm-gecis"><input type="radio" name="gecis" value="' + g.id + '"' + (ic().gecis === g.id ? ' checked' : '') + '><span class="rm-kutu"></span><b>' + g.ad + '</b></label>'; }).join('');
      Promise.all(l.map(function (a) { return kaynakYukle(a, 'slider'); })).then(function () {
        $$('.rm-gecis', kap).forEach(function (el, i) {
          var tuvaller = (l.length > 1 ? l : ['#0F6B52', '#E9A23B', '#1D4ED8']).map(function (a) {
            var t = document.createElement('canvas');
            if (a.el) cizKaynak(t, a, 320, 180, 'kirp'); else { t.width = 320; t.height = 180; var c = t.getContext('2d'); c.fillStyle = a; c.fillRect(0, 0, 320, 180); }
            return t;
          });
          slaytKur($('.rm-kutu', el), tuvaller, C.GECISLER[i].id, 2, zamanlar);
          $('input', el).onchange = function () { ic().gecis = C.GECISLER[i].id; onizle(); };
        });
      }).catch(function (e) { bildir(e.message, true); });
      gecisNotu();
    }
    function gecisNotu() {
      var g = C.secenek(C.GECISLER, ic().gecis), sep = g.id === 'cevir' || g.id === 'dikey' ? 'SepetMix\'te ' + g.ad.toLowerCase() + ' yok, yerine Kaydırma oynar. ' : '';
      $('#gecis-not', m).textContent = 'Netice uygulamaları ve neticeoptik.com seçtiğiniz geçişle oynar. ' + sep + (k.ortakGecis ? 'SepetMix ve Çook\'ta seçtiğiniz yerlerdeki öbür kayan reklamlar da bu geçişe geçer.' : 'SepetMix\'te ve Çook\'un dolu yerlerinde o yerin bugünkü geçişi korunur.');
    }
    function turKutulari() {
      $('#slider-kutu', m).hidden = ic().tur !== 'slider'; $('#video-kutu', m).hidden = toplu ? !ogeler.some(function (o) { return o.tur === 'video'; }) : ic().tur !== 'video';
    }
    function onizleHtml() {
      var l = C.gerekenOlculer(parca(), PROJELER);
      if (!l.length || !ic().asil.length) return '<div class="ry-bos">Görseli ve yerleri seçince her ölçünün önizlemesi burada görünür.</div>';
      return '<div class="rm-olculer">' + l.map(function (o) {
        var u = C.OLCULER[o], s = C.enUygun(ic().asil, o, ic().uyar[o]);
        var kim = PROJELER.filter(function (p) { return (parca().hedefler[p.id] || []).some(function (id) { var a = C.alanBul(p, id); return a && (C.alanOlcu(parca(), p, a) === o || (C.sayfaBandi(p, a) && o === '16x9')); }); });
        return '<div class="rm-olcu' + (u.boy > u.en ? ' dik' : '') + '" data-olcu="' + o + '"><div class="rm-olcu-bas">' + u.ad + '<span>' + u.en + '×' + u.boy + '</span></div><div class="rm-kutu" style="aspect-ratio:' + u.en + '/' + u.boy + '"></div><div class="rm-yerler">' + kim.map(function (p) { return '<span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span>'; }).join('') + '</div>' +
          (ic().tur === 'video' ? videoAyarHtml(o, s) : '<div class="rm-olcu-ayar">' + (ic().asil.every(function (a) { return a.sablon; }) ? '<span class="ry-ipucu">Şablon bu ölçü için ayrı dizildi.</span>' : '<button class="ry-cip" type="button" data-mod="sigdir" aria-pressed="' + (s.mod === 'sigdir') + '">Tamamı görünsün</button><button class="ry-cip" type="button" data-mod="kirp" aria-pressed="' + (s.mod === 'kirp') + '">Alanı doldur</button>') +
            (ic().tur === 'gorsel' && ic().asil.length > 1 ? '<select data-kaynak aria-label="Kullanılacak görsel">' + ic().asil.map(function (a, i) { return '<option value="' + i + '"' + (i === s.kaynak ? ' selected' : '') + '>Görsel ' + (i + 1) + '</option>'; }).join('') + '</select>' : '') + '</div>') + '</div>';
      }).join('') + '</div>';
    }
    function onizle() {
      var kap = $('#on', m); if (!kap) return;
      zamanlar.forEach(clearInterval); zamanlar = [];
      kap.innerHTML = onizleHtml(); onBaslik();
      if (ic().tur === 'slider') gecisCiz();
      $$('.rm-olcu', kap).forEach(function (el) {
        var o = el.dataset.olcu, u = C.OLCULER[o], s = C.enUygun(ic().asil, o, ic().uyar[o]), kutu = $('.rm-kutu', el), g = Math.min(1, 640 / u.en);
        var cizTuval = function (a, mod) { var t = document.createElement('canvas'); return cizKaynak(t, a, Math.round(u.en * g), Math.round(u.boy * g), mod); };
        if (ic().tur === 'video') kaynakYukle(ic().asil[s.kaynak], 'video').then(function (a) {
          if (!kutu.isConnected) return;
          if (s.mod === 'sigdir') kutu.appendChild(cizTuval(a, 'sigdir'));
          kutu.style.background = s.mod === 'renkli' ? ic().zemin : '#111';
          var v = document.createElement('video');
          v.muted = true; v.loop = true; v.playsInline = true; v.src = a.el.src;
          v.style.objectFit = { kirp: 'cover', uzat: 'fill' }[s.mod] || 'contain';
          v.style.objectPosition = { ust: 'top', alt: 'bottom', sol: 'left', sag: 'right' }[s.mod === 'kirp' && (ic().uyar[o] || {}).odak] || 'center';
          kutu.appendChild(v); v.play().catch(function () {});
        }).catch(function (e) { bildir(e.message, true); });
        else Promise.all((ic().tur === 'slider' ? ic().asil : [ic().asil[s.kaynak]]).map(function (a) { return kaynakYukle(a, ic().tur); })).then(function (l) {
          if (!kutu.isConnected) return;
          var tuvaller = l.map(function (a) { return cizTuval(a, C.enUygun([a], o, { mod: (ic().uyar[o] || {}).mod }).mod); });
          if (ic().tur === 'slider') slaytKur(kutu, tuvaller, ic().gecis, ic().sure, zamanlar); else kutu.appendChild(tuvaller[0]);
        }).catch(function (e) { bildir(e.message, true); });
        $$('[data-mod]', el).forEach(function (b) { b.onclick = function () { ic().uyar[o] = Object.assign({}, ic().uyar[o], { mod: b.dataset.mod }); onizle(); }; });
        var sec = $('[data-kaynak]', el); if (sec) sec.onchange = function () { ic().uyar[o] = { kaynak: Number(sec.value) }; onizle(); };
        var od = $('[data-odak]', el); if (od) od.onchange = function () { ic().uyar[o] = Object.assign({ mod: 'kirp' }, ic().uyar[o], { odak: od.value }); onizle(); };
      });
      uyari();
    }
    /** Yayında aynısı olan reklamlar (toplu eklemede aynı dosyanın iki kez seçilmesi de): [{ad, i: ikiz}] */
    function ikizler() {
      var onceki = (S.merkez.kampanyalar || []).slice();
      return (toplu ? C.topluKur(k, ogeler, PROJELER) : [k]).map(function (x) { var i = C.ikizBul(x, onceki, bugun()); if (toplu) onceki.push(x); return i && { ad: x.ad, i: i }; }).filter(Boolean);
    }
    function ikizYazi(l) {
      var i = l[0].i, yer = adlar(PROJELER.filter(function (p) { return i.yerler[p.id]; }));
      return l.length > 1 ? l.length + ' reklam zaten var: ' + l.slice(0, 5).map(function (x) { return '"' + x.ad + '"'; }).join(', ') + (l.length > 5 ? '…' : '') + '.' : 'Bu reklam zaten var: "' + i.k.ad + '" (' + yer + ').';
    }
    function uyari() {
      var h = toplu ? C.topluHata(k, ogeler, PROJELER) : C.hataBul(k, PROJELER);
      $('#uyari', m).innerHTML = h.length ? '<div class="ry-uyari">' + h.map(esc).join('<br>') + '</div>' : '<div class="ry-uyari iyi">Hazır.' + (k.baglanti || (toplu && ogeler.every(function (o) { return o.baglanti; })) ? '' : ' Bağlantı yok: reklama dokununca bir yer açılmaz.') + '</div>';
      var bs = bagsizlar(k);
      if (bs.length) $('#uyari', m).innerHTML += '<div class="ry-uyari">' + esc(adlar(bs)) + ' bağlı değil; bağlamadan reklam oraya gitmez. <button type="button" class="rm-bag" id="bagla-git">Şimdi bağla</button></div>';
      var ik = ikizler(), olan = !toplu && ik[0] && ik[0].i;
      if (ik.length) $('#uyari', m).innerHTML += '<div class="ry-uyari" id="ikiz">' + esc(ikizYazi(ik)) + ' Yeniden yayınlarsanız aynı yerlerde iki kat sık çıkar.' + (olan ? (olan.olmayan.length ? ' ' + esc(adlar(PROJELER.filter(function (p) { return olan.olmayan.indexOf(p.id) >= 0; }))) + ' eksik kalmıştı.' : '') + ' <button type="button" class="rm-bag" id="ikiz-ac">' + (olan.olmayan.length ? 'Yalnız eksikleri tamamla' : 'Var olanı aç') + '</button>' : '') + '</div>';
      var ia = $('#ikiz-ac', m); if (ia) ia.onclick = function () { if (!asil && !confirm('Bu pencere kapanır, burada girdikleriniz silinir. Devam edilsin mi?')) return; kapat(); if (olan.olmayan.length) yenidenDene(olan.k); else duzenleyici(olan.k); };
      var bg = $('#bagla-git', m); if (bg) bg.onclick = function () { var y = $('#hedefler [data-bagla="' + bs[0].id + '"]', m); y.scrollIntoView({ behavior: 'smooth', block: 'center' }); var g = $('input', y); if (g) g.focus({ preventScroll: true }); };
      return h;
    }
    function hedefCiz() {
      $('#hedefler', m).innerHTML = hedefHtml(); ogeYerleriCiz();
      baglantiBagla($('#hedefler', m), function () { hedefCiz(); uyari(); });
      $$('.rm-hedef', m).forEach(function (el) {
        var p = proje(el.dataset.proje);
        var koy = function (l) { k.hedefler[p.id] = l; hedefCiz(); onizle(); };
        $('[data-proje-sec]', el).onchange = function (e) { koy(e.target.checked ? oneri(p) : []); };
        $('[data-ac]', el).onclick = function () { acik[p.id] = !acik[p.id]; hedefCiz(); };
        var yg = $('[data-yer-goster]', el); if (yg) yg.onclick = function () { M.onizle.yer(p, (k.hedefler[p.id] || [])[0] || p.alanlar[0].id); };
        $$('[data-hizli]', el).forEach(function (b) { b.onclick = function () { koy(b.dataset.hizli === 'oneri' ? oneri(p) : b.dataset.hizli === 'yok' ? [] : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; })); }; });
        $$('[data-ic-yer]', el).forEach(function (b) { b.onclick = function () { var kay = $('.ry-secim', el).scrollTop; yerIcerigiYaz(p, b.dataset.icYer, +b.dataset.n); hedefCiz(); onizle(); var y = $('[data-proje="' + p.id + '"] .ry-secim', m); if (y) y.scrollTop = kay; }; });
        $$('[data-hepsi-ic]', el).forEach(function (b) { b.onclick = function () { (k.hedefler[p.id] || []).forEach(function (id) { yerIcerigiYaz(p, id, +b.dataset.hepsiIc); }); hedefCiz(); onizle(); }; });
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
      if (toplu) return topluCiz();
      $('#asil', m).innerHTML = asilHtml();
      var g = $('#dosyalar', m), b = $('#birak', m);
      async function al(liste) {
        b.querySelector('b').textContent = 'Okunuyor…';
        var hata = '';
        for (var f of Array.prototype.slice.call(liste, 0, 10 - ic().asil.length)) {
          try { ic().asil.push(await kaynakHazirla(f, ic().tur)); } catch (e) { hata = e.message; }
        }
        if (hata) bildir(hata, true);
        if (!k.ad && liste[0]) { k.ad = liste[0].name.replace(/\.[^.]+$/, '').slice(0, 80); $('[data-k=ad]', m).value = k.ad; }
        ic().uyar = {}; asilCiz(); onizle();
      }
      g.onchange = function () { al(g.files); };
      b.ondragover = function (e) { e.preventDefault(); b.classList.add('ustunde'); };
      b.ondragleave = function () { b.classList.remove('ustunde'); };
      b.ondrop = function (e) { e.preventDefault(); al(e.dataTransfer.files); };
      var tb = $('#topluya', m); if (tb) tb.onclick = function () { if (k.asil.length && !confirm('Seçtiğiniz dosyalar bırakılıp toplu ekleme açılsın mı?')) return; kapat(); duzenleyici(null, basla, true); };
      var sd = $('#sablondan', m); if (sd) sd.onclick = function () { sablonAc(); };
      $$('[data-sablon]', m).forEach(function (x) { x.onclick = function () { sablonAc(+x.dataset.sablon); }; });
      $$('[data-asil-sil]', m).forEach(function (x) { x.onclick = function () { ic().asil.splice(+x.dataset.asilSil, 1); ic().uyar = {}; asilCiz(); onizle(); }; });
      $$('[data-tasi]', m).forEach(function (x) { x.onclick = function () { var i = +x.dataset.i, a = ic().asil.splice(i, 1)[0]; ic().asil.splice(i + +x.dataset.tasi, 0, a); asilCiz(); onizle(); }; });
      $$('[data-slayt-bag]', m).forEach(function (x) { x.oninput = function () { ic().asil[+x.dataset.slaytBag].baglanti = x.value.trim(); uyari(); }; });
    }
    var tr = k.dil === 'tr';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece"><div class="ry-cekmece-bas"><div><h2>' + (asil ? 'Reklamı düzenle' : toplu ? 'Toplu reklam ekle' : 'Yeni reklam') + '</h2><span class="ry-ipucu">' + (toplu ? 'Her dosya ayrı reklam olur; bağlantıyı, tarihleri ve yerleri hepsi için bir kez girersiniz.' : 'Bir kez yükleyin, seçtiğiniz bütün projelerde yayınlansın.') + '</span></div><button class="ry-ikon" type="button" data-kapat aria-label="Kapat">✕</button></div>' +
      '<div class="ry-cekmece-govde"><div class="ry-form">' +
      '<section class="ry-bolum"><h3><i>1</i>' + (toplu ? 'Reklamlar' : 'Reklam') + '</h3><div id="icerikler" class="rm-icerik-kap"' + (toplu ? ' hidden' : '') + '></div><div class="ry-tur"' + (toplu ? ' hidden' : '') + ' style="grid-template-columns:repeat(3,1fr)">' + [['gorsel', 'Görsel'], ['slider', 'Kayan görseller'], ['video', 'Video']].map(function (t) { return '<label><input type="radio" name="tur" value="' + t[0] + '"' + (ic().tur === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      '<div id="asil" style="display:grid;gap:12px"></div>' +
      '<div id="slider-kutu" class="rm-ayar" hidden><b>Geçiş animasyonu</b><div class="rm-gecisler" id="gecisler"></div><label>Her görsel kaç saniye<input type="number" min="2" max="10" data-k="sure" value="' + ic().sure + '"></label><label class="rm-onay"><input type="checkbox" data-kutu="ortakGecis"' + (k.ortakGecis ? ' checked' : '') + '><span>SepetMix ve Çook\'ta bu yerlerdeki bütün kayan reklamlara uygula</span></label><span class="ry-ipucu" id="gecis-not"></span></div>' +
      '<div id="video-kutu" class="rm-ayar" hidden><div class="ry-satir"><label>Ses<select data-k="ses">' + [['sessiz', 'Sessiz başlar, izleyen açar'], ['dokununca', 'İlk dokunuşta ses açılır'], ['sesli', 'Sesli başlar']].map(function (x) { return '<option value="' + x[0] + '"' + (ic().ses === x[0] ? ' selected' : '') + '>' + x[1] + '</option>'; }).join('') + '</select></label><label>Düz zemin rengi<input type="color" data-k="zemin" value="' + esc(ic().zemin) + '"></label></div><label class="rm-onay"><input type="checkbox" data-kutu="tekrar"' + (ic().tekrar ? ' checked' : '') + '><span>Bitince başa dönsün</span></label><span class="ry-ipucu">Videonun yerleşimini sağdaki önizlemede her şekil için ayrı seçersiniz. İlk dokunuşta ses yalnız Netice uygulamalarındadır. Sitede tarayıcılar sesli başlamaya izin vermez, ses düğmesi çıkar. Düz zemin SepetMix ve Çook\'ta siyahtır.</span></div></section>' +
      '<section class="ry-bolum"><h3><i>2</i>Ne tanıtılıyor?</h3><div class="ry-secim">' + TANITIM.map(function (t) { return '<label><input type="radio" name="tanitim" value="' + t[0] + '"' + ((asil || (basla && basla.tanitilan !== undefined)) && k.tanitilan === t[0] ? ' checked' : '') + '>' + t[1] + '</label>'; }).join('') + '</div>' +
      (toplu ? '' : '<label>Reklamın adı (yalnız siz görürsünüz)<input data-k="ad" maxlength="80" value="' + esc(k.ad) + '"></label>') + '<label>Dokununca açılacak adres<input data-k="baglanti" inputmode="url" placeholder="https://" value="' + esc(k.baglanti) + '"></label>' +
      '<div class="ry-satir"><label>Düğme yazısı (isteğe bağlı)<input data-k="dugme" maxlength="24" placeholder="ör. Hemen incele" value="' + esc(k.dugme) + '"></label><label>İndirim kodu (isteğe bağlı)<input data-k="kod" maxlength="24" value="' + esc(k.kod) + '"></label></div></section>' +
      '<section class="ry-bolum"><h3><i>3</i>Nerede yayınlansın?</h3>' + (toplu ? '<label class="rm-onay"><input type="checkbox" id="boyutla" checked><span>Her dosya boyutuna uygun yerlere gitsin</span></label><span class="ry-ipucu" id="boyutla-not"></span>' : '') + '<div class="ry-hizli"><button type="button" data-toplu="oneri">Bütün projeler, önerilen yerler</button><button type="button" data-toplu="hepsi">Bütün projeler, tüm yerler</button><button type="button" data-toplu="yok">Temizle</button></div><div id="hedefler" style="display:grid;gap:10px"></div></section>' +
      '<section class="ry-bolum"><h3><i>4</i>Kime ve ne zaman?</h3><div class="ry-secim"><label><input type="radio" name="dil" value="tr"' + (tr ? ' checked' : '') + '>Türkçe reklam, yalnız Türkiye</label><label><input type="radio" name="dil" value="yabanci"' + (tr ? '' : ' checked') + '>Yabancı dilde reklam</label></div>' +
      '<div id="dil-kutu"' + (tr ? ' hidden' : '') + ' style="display:grid;gap:8px"><div class="ry-secim">' + Object.keys(DILLER).map(function (d) { return '<label><input type="checkbox" name="diller" value="' + d + '"' + (k.diller.indexOf(d) >= 0 ? ' checked' : '') + '>' + DILLER[d] + '</label>'; }).join('') + '</div><span class="ry-ipucu">SepetMix ve Çook Tatlı Hayat kullanıcıları Türkçe; yabancı dilde reklamda bu iki projeyi kapatmanız önerilir.</span></div>' +
      '<div class="ry-satir"><label>Başlangıç (boş: hemen)<input type="date" data-k="baslangic" value="' + esc(k.baslangic) + '"></label><label>Bitiş (boş: süresiz)<input type="date" data-k="bitis" value="' + esc(k.bitis) + '"></label></div>' +
      '<details class="rm-ayrinti"' + (k.gunler.length || k.saat || k.gunlukSinir || k.oncelik !== 'normal' || k.cihaz !== 'hepsi' || k.geriSayim ? ' open' : '') + '><summary>Ayrıntılı ayarlar</summary><div class="rm-ayar"><b>Günler (boş: her gün)</b><div class="ry-secim">' + GUNLER.map(function (g, i) { return '<label><input type="checkbox" name="gunler" value="' + (i + 1) + '"' + (k.gunler.indexOf(i + 1) >= 0 ? ' checked' : '') + '>' + g + '</label>'; }).join('') + '</div>' +
      '<div class="ry-satir"><label>Saat, başlangıç<select data-saat="0">' + saatler(0, 23, k.saat ? k.saat[0] : 0) + '</select></label><label>Saat, bitiş<select data-saat="1">' + saatler(1, 24, k.saat ? k.saat[1] : 24) + '</select></label></div>' +
      '<div class="ry-satir"><label>Bir kişiye günde en çok<select data-sayi="gunlukSinir">' + [0, 1, 2, 3, 5, 10, 20].map(function (n) { return '<option value="' + n + '"' + (k.gunlukSinir === n ? ' selected' : '') + '>' + (n ? n + ' kez' : 'Sınırsız') + '</option>'; }).join('') + '</select></label><label>Öncelik<select data-k="oncelik">' + C.ONCELIKLER.map(function (x) { return '<option value="' + x.id + '"' + (k.oncelik === x.id ? ' selected' : '') + '>' + x.ad + '</option>'; }).join('') + '</select></label><label>Sitede cihaz<select data-k="cihaz">' + [['hepsi', 'Hepsi'], ['mobil', 'Yalnız telefon'], ['masaustu', 'Yalnız bilgisayar']].map(function (x) { return '<option value="' + x[0] + '"' + (k.cihaz === x[0] ? ' selected' : '') + '>' + x[1] + '</option>'; }).join('') + '</select></label></div>' +
      '<label class="rm-onay"><input type="checkbox" data-kutu="geriSayim"' + (k.geriSayim ? ' checked' : '') + '><span>Bitişe geri sayım göster (Netice uygulamaları ve Çook)</span></label><span class="ry-ipucu">Gün, saat, kişi sınırı ve öncelik Netice uygulamalarında ve neticeoptik.com\'da çalışır. SepetMix ve Çook yalnız başlangıç ve bitiş tarihine uyar.</span></div></details></section></div>' +
      '<aside class="ry-onizleme"><h3 id="on-baslik">Önizleme</h3><button class="btn primary" type="button" id="yerinde">Uygulamalarda ve sitede gör</button><div id="uyari"></div>' + (toplu ? '<button class="btn ghost" type="button" id="hepsine" hidden></button>' : '') + '<div id="on"></div></aside></div>' +
      '<div class="ry-cekmece-alt"><button class="btn ghost" type="button" data-kapat>Vazgeç</button><button class="btn primary" type="button" id="yayinla">' + (asil ? 'Değişiklikleri yayınla' : 'Yayınla') + '</button></div></div>';
    $$('[data-kapat]', m).forEach(function (b) { b.onclick = function () { if ((toplu ? ogeler.length : k.asil.concat(k.diger ? k.diger.asil : []).some(function (a) { return (a.yeni || a.sablon) && !a.yol; })) && !confirm('Yayınlanmadan kapatılsın mı?')) return; kapat(); }; });
    $$('[data-k]', m).forEach(function (el) { el.oninput = function () { (/^(sure|ses|zemin)$/.test(el.dataset.k) ? ic() : k)[el.dataset.k] = el.type === 'number' ? Math.min(10, Math.max(2, Number(el.value) || 4)) : el.value.trim(); if (el.dataset.k === 'bitis') sablonSayaci(); if (/^(sure|zemin)$/.test(el.dataset.k)) onizle(); else uyari(); }; });
    $$('[data-sayi]', m).forEach(function (el) { el.onchange = function () { k[el.dataset.sayi] = Number(el.value); }; });
    $$('[data-kutu]', m).forEach(function (el) { el.onchange = function () { (el.dataset.kutu === 'tekrar' ? ic() : k)[el.dataset.kutu] = el.checked; gecisNotu(); uyari(); }; });
    $$('[data-saat]', m).forEach(function (el) { el.onchange = function () { var x = $$('[data-saat]', m).map(function (y) { return Number(y.value); }); k.saat = x[0] === 0 && x[1] === 24 ? null : x; uyari(); }; });
    $$('[name=gunler]', m).forEach(function (el) { el.onchange = function () { k.gunler = $$('[name=gunler]:checked', m).map(function (x) { return Number(x.value); }); }; });
    $$('[name=tur]', m).forEach(function (r) {
      r.onchange = function () {
        if ((r.value === 'video') !== (ic().tur === 'video')) ic().asil = [];
        ic().tur = r.value; ic().uyar = {}; turKutulari(); icerikCiz(); if (k.diger) hedefCiz(); asilCiz(); onizle();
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
          k.hedefler[p.id] = b.dataset.toplu === 'yok' || k.tanitilan === p.id ? [] : b.dataset.toplu === 'oneri' ? oneri(p) : p.alanlar.filter(function (a) { return !a.kilit; }).map(function (a) { return a.id; });
        });
        hedefCiz(); onizle();
      };
    });
    $$('[name=dil]', m).forEach(function (r) { r.onchange = function () { k.dil = r.value; $('#dil-kutu', m).hidden = k.dil === 'tr'; uyari(); }; });
    $$('[name=diller]', m).forEach(function (r) { r.onchange = function () { k.diller = $$('[name=diller]:checked', m).map(function (x) { return x.value; }); uyari(); }; });
    function boyutNotu() { $('#boyutla-not', m).textContent = k.boyutla ? 'Burada bütün dosyalar için yerleri seçin. Her dosya bunlardan yalnız boyutuna uyanlara gider; dikey video tam ekrana, ince uzun görsel şeride. Dosyanın altındaki Değiştir ile elle seçebilirsiniz.' : 'Bütün dosyalar seçtiğiniz bütün yerlere gider; site görüntüyü her yere sığdırır.'; }
    if (toplu) { boyutNotu(); $('#boyutla', m).onchange = function (e) { k.boyutla = e.target.checked; boyutNotu(); ogeYerleriCiz(); onizle(); }; }
    if (toplu) $('#hepsine', m).onclick = function () {
      ogeler.forEach(function (o) { if (o.tur === k.tur && o !== ogeler[os]) o.uyar = kopya(k.uyar); });
      bildir('Yerleşim hepsine uygulandı.');
    };
    $('#yerinde', m).onclick = function () {
      var bu = toplu && ogeler[os] ? C.topluKur(k, [ogeler[os]], PROJELER)[0] : k, h = C.hataBul(bu, PROJELER).filter(function (x) { return /görsel|Video|yer seçin|Şablon/i.test(x); })[0];
      if (h) { bildir(h, true); return; }
      Onizle.kampanya(bu, canliDosya);
    };
    $('#yayinla', m).onclick = function () {
      var h = uyari();
      if (h.length) { bildir(h[0], true); return; }
      var bs = bagsizlar(k);
      if (bs.length && !confirm(adlar(bs) + ' bağlı değil, reklam oraya gitmeyecek. Öbür projelerde şimdi yayınlansın mı?\n\nBağladıktan sonra Reklamlarım sayfasında Yeniden dene derseniz kalanlara da gider.')) { $('#bagla-git', m).click(); return; }
      var ik = asil ? [] : ikizler();
      if (ik.length && !confirm(ikizYazi(ik) + '\n\nYeniden yayınlarsanız aynı yerlerde iki kat sık çıkar. Yine de yayınlansın mı?')) { $('#ikiz', m).scrollIntoView({ behavior: 'smooth', block: 'center' }); return; }
      zamanlar.forEach(clearInterval);
      if (toplu) isIlerleme(C.topluKur(k, ogeler, PROJELER).map(function (x) { return { asil: null, k: x, d: 'bekliyor', not: 'Sırada', hatalar: {} }; }), false, ogeler.length > 1 ? ogeler.length + ' reklam yayınlanıyor' : 'Yayınlanıyor');
      else ilerleme(k, asil, false, 'Yayınlanıyor');
    };
    icerikCiz(); turKutulari(); asilCiz(); hedefCiz(); onizle();
    // Kayıtlı şablonların küçük resmi tasarımın son hâlinden çizilir.
    Promise.all(k.asil.concat(k.diger ? k.diger.asil : []).filter(function (a) { return a.sablon && !a.el; }).map(function (a) { return kaynakYukle(a); })).then(function (l) { if (l.length && $('#asil', m)) asilCiz(); }).catch(function () {});
  }
  /** Reklamın bağımsız kopyası: dosyaları yeniden yüklenir, asıl silinince kopya bozulmaz. */
  async function cogalt(asil) {
    var k = kopya(asil), yeni = C.yeniKampanya();
    var tazele = async function (h) {
      for (var a of h.asil) {
        if (a.sablon) { for (var f of a.foto || []) if (f && f.yol) { f.yeni = await blobAl(f.yol); delete f.yol; } } else a.yeni = await blobAl(a.yol);
        await kaynakYukle(a, h.tur); delete a.yol;
      }
      h.dosya = {}; h.imza = {}; h.poster = '';
    };
    bildir('Kopya hazırlanıyor…');
    await tazele(k); if (k.diger) await tazele(k.diger);
    Object.assign(k, { id: yeni.id, ad: (k.ad + ' (kopya)').slice(0, 80), cook: {}, sonuc: {}, aktif: true }); delete k.siliniyor;
    duzenleyici(null, k);
  }


  // ---------- Sayfalar ----------
  function menuCiz() {
    $('#menu').innerHTML = SEKMELER.map(function (s) { return '<button type="button" data-sekme="' + s[0] + '"' + (S.sekme === s[0] ? ' aria-current="page"' : '') + '><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">' + s[3] + '</svg><span class="etiket">' + s[1] + '</span>' + (s[0] === 'verenler' && yeniBasvuru() ? '<span class="ry-rozet">' + yeniBasvuru() + '</span>' : '') + '</button>'; }).join('');
    $$('#menu button').forEach(function (b) { b.onclick = function () { sekmeAc(b.dataset.sekme); }; });
  }
  function sekmeAc(ad) { S.sekme = ad; history.replaceState(null, '', '#' + ad); cizSekme(); window.scrollTo(0, 0); }
  function cizSekme() {
    var s = SEKMELER.filter(function (x) { return x[0] === S.sekme; })[0] || SEKMELER[0];
    S.sekme = s[0]; menuCiz();
    $('#baslik').textContent = s[1]; $('#altbaslik').textContent = s[2];
    ({ genel: genelCiz, reklamlar: reklamlarCiz, yerler: Panel.yerler, takvim: Panel.takvim, raporlar: Panel.raporlar, verenler: verenlerCiz, digerleri: digerCiz })[S.sekme]($('#icerik'));
  }
  function projeKayitlari(p) { // {id, ad, resim, video, aktif, yer, merkez, alanlar, ham}
    var tarih = function (t) { var x = /^(\d\d)\.(\d\d)\.(\d{4})/.exec(t || ''); return x ? x[3] + '-' + x[2] + '-' + x[1] : /^\d{4}-\d\d-\d\d/.test(t || '') && t.slice(0, 4) !== '0000' ? t.slice(0, 10) : ''; };
    if (p.tip === 'cook') {
      var bizim = {};
      (S.merkez.kampanyalar || []).forEach(function (k) { Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.concat(k.cook[a].silinecek || []).forEach(function (id) { bizim[id] = 1; }); }); });
      return S.cook && S.cook.map(function (r) { var a = C.alanBul(p, String(r.alan)); return { id: r.id, ad: a ? a.ad : 'Alan ' + r.alan, resim: r.tur === 'video' ? r.kapak : r.dosya, video: r.tur === 'video', aktif: !!Number(r.aktif), yer: r.link || '', merkez: !!bizim[r.id], kilit: false, alanlar: a ? [a.id] : [], ham: r, baslangic: tarih(r.baslangic), bitis: tarih(r.bitis) }; });
    }
    var v = S.listeler[p.id];
    return v && (v[C.listeAdi(p)] || []).map(function (r) {
      var site = p.tip === 'site', resim = site ? r.gorsel || r.poster || (r.slaytlar && r.slaytlar[0] && r.slaytlar[0].gorsel) : r.dosya;
      if (site && resim && !/^https:|^\//.test(resim)) resim = C.RAW + 'reklam/site_' + resim;
      var video = /\.(mp4|mov|m4v|webm)$/i.test(resim || '') || r.tur === 'video';
      var alanlar = site ? r.alanlar || [] : p.tip === 'sepetmix' ? [r.alan] : (r.sayfalar || []).indexOf('hepsi') >= 0 ? p.alanlar.filter(function (a) { return a.bicim === r.bicim; }).map(function (a) { return a.id; }) : (r.sayfalar || []).map(function (s) { return s + '/' + r.bicim; });
      return { alanlar: alanlar.filter(function (a) { return C.alanBul(p, a); }), ham: r, baslangic: tarih(r.baslangic), bitis: tarih(r.bitis), id: r.id, ad: r.ad || '(adsız)', resim: video && !site ? '' : resim, video: video, aktif: site ? r.durum === 'aktif' : r.aktif !== false && !r.taslak, merkez: !!C.kampanyaKimligi(r.id), kilit: C.seritKilitli(p, r),
        yer: site ? (r.alanlar || []).join(', ') : p.tip === 'sepetmix' ? (C.alanBul(p, r.alan) || {}).ad || r.alan : (r.sayfalar || []).map(function (s) { return s === 'hepsi' ? 'Tüm sayfalar' : (C.alanBul(p, s + '/' + r.bicim) || {}).ad || s; }).join(', ') };
    });
  }
  // ---------- Proje bağlantıları ----------
  /** Seçilen yer varken reklam gidemeyecek projeler. */
  function bagsizlar(k) { return PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length && S.izin[p.id] === false; }); }
  /** Bağlı olmayan projenin bağlanma kutusu: Genel bakışta ve reklam eklerken aynı kutu çıkar. */
  function baglantiHtml(p) {
    if (S.izin[p.id] === null) return '<div class="rm-bagla" data-bagla="' + p.id + '"><span class="ry-ipucu">Bağlantıya bakılamadı. İnternetinizi denetleyip yeniden deneyin.</span><button class="btn ghost" type="button" data-bag-dene>Yeniden dene</button></div>';
    if (S.izin[p.id] !== false) return '';
    var ic;
    if (p.tip === 'cook') ic = '<form data-bag-form><label>Çook Tatlı Hayat reklam yönetimi şifresi<input type="password" autocomplete="current-password" required></label><button class="btn primary" type="submit">Bağlan</button><span class="ry-ipucu">Telefondaki Çook reklam yönetimine girerken yazdığınız şifre. Saklanmaz; 30 günde bir yeniden sorulur.</span></form>';
    else if (p.tip === 'sepetmix') ic = '<span class="ry-ipucu">Yayın anahtarınız henüz SepetMix\'e yazamıyor. Bir kez yapılır:</span><ol><li><a href="https://github.com/settings/personal-access-tokens" target="_blank" rel="noopener">GitHub anahtarlarınızı</a> açın, bu anahtara tıklayıp <b>Edit</b> deyin.</li><li><b>Repository access</b> bölümünde <b>sepetmix-ios</b> deposunu da ekleyip kaydedin.</li><li>Buraya dönüp Yeniden dene\'ye basın.</li></ol><button class="btn primary" type="button" data-bag-dene>Yeniden dene</button><form data-bag-form><label>Ya da SepetMix\'in kendi yayın anahtarı<input type="password" autocomplete="off" placeholder="github_pat_…" required></label><button class="btn ghost" type="submit">Kaydet</button></form>';
    else ic = '<span class="ry-ipucu">Yayın anahtarının yazma izni yok ya da süresi dolmuş. Çıkış yapıp yeni anahtarla girin.</span><button class="btn ghost" type="button" data-bag-dene>Yeniden dene</button>';
    return '<div class="rm-bagla" data-bagla="' + p.id + '">' + ic + '</div>';
  }
  function baglantiBagla(kap, bitince) {
    $$('[data-bagla]', kap).forEach(function (el) {
      var p = proje(el.dataset.bagla), f = $('[data-bag-form]', el), d = $('[data-bag-dene]', el);
      if (d) d.onclick = function () {
        d.disabled = true;
        izinOku(p).then(function () { bildir(S.izin[p.id] ? p.ad + ' bağlandı.' : S.izin[p.id] === null ? 'Bağlanılamadı. İnternetinizi denetleyin.' : 'Henüz izin yok.', !S.izin[p.id]); bitince(); });
      };
      if (f) f.onsubmit = function (e) {
        e.preventDefault();
        var b = $('button', f), deger = $('input', f).value, onceki = S.sepetAnahtar; b.disabled = true;
        if (p.tip === 'cook') {
          cook('giris', { sifre: deger }).then(function (j) { S.cookJeton = j.jeton; sakla('rm_cook_jeton', j.jeton); S.izin.cook = true; bildir('Çook Tatlı Hayat bağlandı.'); return cookListe().catch(function () {}); }).then(bitince).catch(function (er) { b.disabled = false; bildir(er.message, true); });
          return;
        }
        S.sepetAnahtar = deger.trim();
        izinBak(p.depo).then(function (ok) {
          if (ok) { sakla('rm_sepet_anahtar', S.sepetAnahtar); S.izin.sepetmix = true; bildir('SepetMix bağlandı.'); bitince(); return; }
          S.sepetAnahtar = onceki; b.disabled = false; bildir(ok === null ? 'Bağlanılamadı. İnternetinizi denetleyin.' : 'Bu anahtarın SepetMix\'e yazma izni yok.', true);
        });
      };
    });
  }
  function genelCiz(kap) {
    var ust = document.createElement('div'), kartlar = document.createElement('div'), eksik = PROJELER.some(function (p) { return S.izin[p.id] === false || S.izin[p.id] === null; });
    var hazirlanan = C.DIS_PROJELER.filter(function (p) { return !p.hazir; });
    kap.innerHTML = ''; kartlar.className = 'rm-kartlar' + (eksik ? ' once' : '');
    // Bağlanacak proje varsa kartlar en üstte durur.
    if (eksik) { kap.appendChild(kartlar); kap.appendChild(ust); } else { kap.appendChild(ust); kap.appendChild(kartlar); }
    Panel.genel(ust);
    kartlar.innerHTML = '<h2 class="rm-h2">Projeler ve bağlantılar</h2><div class="rm-projeler">' + PROJELER.map(function (p) {
      var l = projeKayitlari(p), izin = S.izin[p.id];
      var bag = izin === undefined ? '<span class="ry-rozet-durum d-bitti">Bakılıyor</span>' : izin ? '<span class="ry-rozet-durum d-yayinda">Bağlı</span>' : '<span class="ry-rozet-durum d-taslak">' + (izin === null ? 'Bakılamadı' : 'Bağlantı gerekli') + '</span>';
      return '<article class="rm-proje" data-kart="' + p.id + '"><div class="rm-proje-bas">' + nisan(p) + '<div><b>' + esc(p.ad) + '</b><small>' + esc(p.kisa) + '</small></div></div><div>' + bag + '</div><div class="rm-sayilar"><span><b>' + (l ? l.filter(function (r) { return r.aktif; }).length : '…') + '</b>açık reklam</span><span><b>' + p.alanlar.length + '</b>reklam yeri</span></div>' + baglantiHtml(p) + '</article>';
    }).join('') + '</div>' + (hazirlanan.length ? '<h2 class="rm-h2 rm-hazirlik">Hazırlanan projeler</h2><p class="ry-ipucu">Programlarına reklam yeri ekleniyor. Reklam yerli sürümleri çıkınca burada bağlanır; şimdilik bunlara reklam gitmez.</p><div class="rm-projeler">' + hazirlanan.map(function (p) {
      return '<article class="rm-proje" data-hazirlanan="' + p.id + '"><div class="rm-proje-bas">' + nisan(p) + '<div><b>' + esc(p.ad) + '</b><small>' + esc(p.kisa) + '</small></div></div><div><span class="ry-rozet-durum d-bitti">Hazırlanıyor</span></div></article>';
    }).join('') + '</div>' : '');
    baglantiBagla(kartlar, cizSekme);
  }
  // Sayaç günleri UTC tutar.
  function sayacGunu(once) { return new Date(Date.now() - (once || 0) * 864e5).toISOString().slice(0, 10); }
  function son30() { var bas = sayacGunu(29); return function (d) { return d >= bas; }; }
  /** Kampanyanın proje proje ve gün gün sayıları. tut(gün): sayılacak günler; verilmezse son 30 gün. null: o projenin sayısı buraya gelmiyor. */
  function rapor(k, tut) {
    var gun = {}, projeler = {}, say = tut || son30();
    var sayac = function (idler) {
      var g = 0, t = 0;
      idler.forEach(function (id) {
        var o = S.ozet[id]; if (!o) return;
        Object.keys(o.gunluk || {}).forEach(function (d) { var y = o.gunluk[d], x = gun[d] = gun[d] || { g: 0, t: 0 }; x.g += y.g; x.t += y.t; if (say(d)) { g += y.g; t += y.t; } });
      });
      return { g: g, t: t };
    };
    PROJELER.forEach(function (p) {
      if (p.tip === 'uygulama') projeler[p.id] = sayac(['k', 's', 't', 'h', 'm', 'n', 'o', 'q'].map(function (b) { return k.id + p.kod + b; }));
      else if (p.tip === 'site') projeler[p.id] = sayac(['b', 's', 'c', 'd', 'n', 'e'].map(function (b) { return 'w_' + k.id + p.kod + b; }));
      else projeler[p.id] = p.tip === 'cook' && S.izin.cook && !tut ? cookSayi(k) : null; // Çook yalnız 30 günlük toplam verir
    });
    return { projeler: projeler, gun: gun };
  }
  function cookSayi(k) {
    var c = { g: 0, t: 0 };
    Object.keys(k.cook || {}).forEach(function (a) { k.cook[a].id.forEach(function (id) { var o = S.cookOzet[id]; if (o) { c.g += o.a.gor + o.b.gor; c.t += o.a.tik + o.b.tik; } }); });
    return c;
  }
  function istat(k) {
    var r = rapor(k).projeler, top = { g: 0, t: 0 };
    Object.keys(r).forEach(function (p) { if (r[p]) { top.g += r[p].g; top.t += r[p].t; } });
    return top;
  }
  function yuzde(t, g) { return g ? '%' + (100 * t / g).toLocaleString('tr-TR', { maximumFractionDigits: 1 }) : '—'; }
  /** Seçili dönem, bütün sayfalarda ortaktır. anahtar boşsa içinde bulunulan dönem. */
  var sec = { tip: 'gun', anahtar: '' };
  function donem() {
    var a = sec.anahtar || C.donemAnahtar(sec.tip, sayacGunu());
    return { tip: sec.tip, anahtar: a, aralik: C.donemAdi(sec.tip, a), tut: function (g) { return C.donemAnahtar(sec.tip, g) === a; } };
  }
  function fark(x, y) {
    if (!y) return '';
    var f = Math.round(100 * (x - y) / y);
    return f ? (f > 0 ? '▲ %' : '▼ %') + sayi(Math.abs(f)) : 'aynı';
  }
  /** Günlük, haftalık, aylık ve yıllık toplam kartları; dokununca o dönem açılır. */
  function donemKartlari(gun) {
    return '<div class="rm-donemler" role="group" aria-label="Dönem">' + C.DONEMLER.map(function (d) {
      var l = C.donemDizi(gun, d.id, sayacGunu(), 2), x = l[1], y = l[0];
      return '<button type="button" class="rm-donem" data-donem="' + d.id + '" aria-pressed="' + (d.id === sec.tip) + '"><span class="ust"><b>' + d.ad + '</b><small>' + d.bu + '</small></span><strong>' + sayi(x.g) + '</strong><span>görülme</span><span><b>' + sayi(x.t) + '</b> tıklama · ' + yuzde(x.t, x.g) + '</span><small>' + d.once + ' ' + sayi(y.g) + ' görülme, ' + sayi(y.t) + ' tıklama</small></button>';
    }).join('') + '</div>';
  }
  /** Geçmiş bir çubuk seçiliyse o dönemin sayıları, bir öncekiyle karşılaştırmalı. (İçinde bulunulan dönem zaten kartta yazar.) */
  function donemToplami(gun) {
    if (!sec.anahtar) return '';
    var d = donem(), l = C.donemDizi(gun, d.tip, sayacGunu(), 40), i = l.map(function (x) { return x.anahtar; }).indexOf(d.anahtar), x = l[i], y = l[i - 1];
    var alt = function (a) { var f = fark(x[a], y[a]); return '<small>önceki: ' + sayi(y[a]) + (f ? ' · ' + f : '') + '</small>'; };
    return '<div class="rm-donembas"><h2 class="rm-h2">' + d.aralik + '</h2><button class="btn ghost" type="button" data-cubuk="' + l[l.length - 1].anahtar + '">' + C.donemBul(d.tip).bu + ' için göster</button></div>' +
      '<div class="ry-kpiler"><div class="ry-kpi"><span>Görülme</span><b>' + sayi(x.g) + '</b>' + alt('g') + '</div><div class="ry-kpi"><span>Tıklama</span><b>' + sayi(x.t) + '</b>' + alt('t') + '</div><div class="ry-kpi"><span>Tıklama oranı</span><b>' + yuzde(x.t, x.g) + '</b><small>tıklama / görülme</small></div></div>';
  }
  /** Dönem dönem çubuklar; çubuğa dokununca o dönemin sayıları açılır. gun: {tarih: {g, t}} */
  function grafik(gun, alan, ad) {
    var d = donem(), l = C.donemDizi(gun, d.tip, sayacGunu()), en = Math.max.apply(null, l.map(function (x) { return x[alan]; }));
    return '<figure class="rm-grafik"><figcaption><b>' + C.donemBul(d.tip).ad + ' ' + ad + '</b><span>en yüksek ' + sayi(en) + '</span></figcaption><div class="rm-cubuklar">' + l.map(function (x, i) {
      var yazi = x.ad + ': ' + sayi(x[alan]) + ' ' + ad, yer = i < l.length / 4 ? ' sol' : i >= l.length * 3 / 4 ? ' sag' : '';
      return '<button type="button" class="rm-cubuk' + yer + '" data-cubuk="' + x.anahtar + '" aria-pressed="' + (x.anahtar === d.anahtar) + '" data-ipucu="' + yazi + '" aria-label="' + yazi + '"><i style="height:' + (en ? 100 * x[alan] / en : 0) + '%"></i></button>';
    }).join('') + '</div><div class="rm-eksen"><span>' + l[0].ad + '</span><span>' + l[l.length - 1].ad + '</span></div></figure>';
  }
  /** Dönem kartlarını ve çubukları dinler; ciz sayfayı yeniden çizer. Odak yerinde kalır. */
  function donemBagla(kap, ciz) {
    $$('[data-donem], [data-cubuk]', kap).forEach(function (b) {
      b.onclick = function () {
        var s = b.dataset.donem ? '[data-donem="' + b.dataset.donem + '"]' : '[data-cubuk="' + b.dataset.cubuk + '"]', sira = $$(s, kap).indexOf(b);
        if (b.dataset.donem) sec = { tip: b.dataset.donem, anahtar: '' };
        else sec = { tip: sec.tip, anahtar: b.dataset.cubuk === C.donemAnahtar(sec.tip, sayacGunu()) ? '' : b.dataset.cubuk };
        ciz(); var y = $$(s, kap)[sira] || $('[data-donem="' + sec.tip + '"]', kap); if (y) y.focus({ preventScroll: true });
      };
    });
  }
  /** Çook ve SepetMix dönem dönem sayı vermez; Çook'un 30 günlük toplamı ayrıca yazılır. */
  function sayisizNot(p, cook) {
    if (p.tip === 'sepetmix') return 'Sayıları SepetMix\'in kendi panelinde görünür';
    return cook ? 'Son 30 gün: ' + sayi(cook.g) + ' görülme, ' + sayi(cook.t) + ' tıklama. Çook yalnız bu toplamı verir' : 'Çook\'a giriş yapınca görünür';
  }
  function raporAc(k) {
    var m = $('#modal'), var_ = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length; }), cook = S.izin.cook ? cookSayi(k) : null;
    m.hidden = false; document.body.style.overflow = 'hidden';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece" style="width:min(820px,100%)"><div class="ry-cekmece-bas"><div><h2>' + esc(k.ad) + '</h2><span class="ry-ipucu">Reklamın raporu</span></div><button class="ry-ikon" type="button" data-kapat aria-label="Kapat">✕</button></div><div class="ry-form" id="rapor-ic"></div></div>';
    $('[data-kapat]', m).onclick = function () { m.hidden = true; m.innerHTML = ''; document.body.style.overflow = ''; cizSekme(); };
    var kap = $('#rapor-ic', m);
    (function ciz() {
      var r = rapor(k, donem().tut);
      kap.innerHTML = donemKartlari(r.gun) + donemToplami(r.gun) + grafik(r.gun, 'g', 'görülme') + grafik(r.gun, 't', 'tıklama') +
        '<table class="ry-tablo rm-rapor"><thead><tr><th>Proje</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th class="sayi">Oran</th></tr></thead><tbody>' + var_.map(function (p) { var x = r.projeler[p.id]; return '<tr><td><span class="rm-yer" style="--renk:' + p.renk + '">' + esc(p.ad) + '</span></td>' + (x ? '<td class="sayi">' + sayi(x.g) + '</td><td class="sayi">' + sayi(x.t) + '</td><td class="sayi">' + yuzde(x.t, x.g) + '</td>' : '<td colspan="3" class="rm-yok">' + sayisizNot(p, cook) + '</td>') + '</tr>'; }).join('') + '</tbody></table>' +
        '<p class="ry-ipucu">' + DONEM_NOTU + '</p>';
      donemBagla(kap, ciz);
    })();
  }
  var DONEM_NOTU = 'Kartlar ve grafikler Netice uygulamalarını ve neticeoptik.com\'u kapsar. Hafta pazartesi başlar. Çubuğa dokununca o dönemin sayıları açılır.';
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
    var sil = is === 'sil';
    isIlerleme(secilen.map(function (asil) {
      var y = sil ? { k: kopya(asil) } : C.topluUygula(asil, is, deger, PROJELER);
      return { asil: asil, k: y.k, d: y.k ? 'bekliyor' : 'atlandi', not: y.neden || 'Sırada', hatalar: {} };
    }), sil, baslik);
  }
  /** isler: [{asil (yeni reklamda null), k, d, not, hatalar}] */
  function isIlerleme(isler, sil, baslik) {
    var m = $('#modal');
    var AD = { bekliyor: ['taslak', 'Sırada'], atlandi: ['taslak', 'Atlandı'], suruyor: ['planli', 'Sürüyor'], tamam: ['yayinda', 'Tamam'], hata: ['durduruldu', 'Olmadı'] };
    m.hidden = false; document.body.style.overflow = 'hidden';
    m.innerHTML = '<div class="ry-cekmece rm-cekmece" style="width:min(620px,100%)"><div class="ry-cekmece-bas"><h2>' + esc(baslik) + '</h2></div><div class="ry-form rm-ilerleme" id="i-liste"></div><div class="ry-cekmece-alt"><span class="ry-ipucu" id="i-not" aria-live="polite"></span><div class="row"><button class="btn ghost" id="i-yeniden" type="button" hidden>Olmayanları yeniden dene</button><button class="btn primary" id="i-kapat" type="button" disabled>Kapat</button></div></div></div>';
    function ciz_() {
      $('#i-liste').innerHTML = isler.map(function (x) { return '<div class="rm-adim" data-adim="' + (x.k || x.asil).id + '"><div><b>' + esc((x.k || x.asil).ad) + '</b><small>' + esc(x.not) + '</small></div><span class="ry-rozet-durum d-' + AD[x.d][0] + '">' + AD[x.d][1] + '</span></div>'; }).join('');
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
  var suz = { ara: '', durum: '', proje: '', sira: 'yeni' };
  function reklamlarCiz(kap) {
    var hepsi = S.merkez.kampanyalar || [];
    if (!hepsi.length) { kap.innerHTML = '<div class="ry-kart"><div class="ry-bos">Henüz buradan yayınlanmış reklam yok. Yeni reklam düğmesiyle ilkini ekleyin.</div></div>'; return; }
    var sec = function (id, ad, l, v) { return '<select id="' + id + '" aria-label="' + ad + '">' + l.map(function (x) { return '<option value="' + x[0] + '"' + (v === x[0] ? ' selected' : '') + '>' + esc(x[1]) + '</option>'; }).join('') + '</select>'; };
    kap.innerHTML = '<div class="ry-kart"><div class="rm-arac"><input type="search" id="f-ara" placeholder="Reklam ara" aria-label="Reklam ara" value="' + esc(suz.ara) + '">' +
      sec('f-durum', 'Durum', [['', 'Bütün durumlar'], ['yayinda', 'Yayında'], ['planli', 'Planlı'], ['durduruldu', 'Durduruldu'], ['bitti', 'Bitti'], ['hata', 'Yayınlanamayan']], suz.durum) +
      sec('f-proje', 'Proje', [['', 'Bütün projeler']].concat(PROJELER.map(function (p) { return [p.id, p.ad]; })), suz.proje) +
      sec('f-sira', 'Sıralama', [['yeni', 'En yeni önce'], ['g', 'Çok görülen önce'], ['t', 'Çok tıklanan önce'], ['bitis', 'Yakında biten önce'], ['ad', 'Ada göre']], suz.sira) + '</div><div id="f-liste"></div></div><div id="toplu"></div><p class="ry-ipucu">Görsele ya da ada dokununca reklam, çıktığı yerde görünür. Sayılar son 30 gündür; SepetMix\'in sayıları kendi uygulamasındaki panelde görünür.</p>';
    $('#f-ara', kap).oninput = function (e) { suz.ara = e.target.value; reklamListesi(kap); };
    ['durum', 'proje', 'sira'].forEach(function (x) { $('#f-' + x, kap).onchange = function (e) { suz[x] = e.target.value; reklamListesi(kap); }; });
    reklamListesi(kap);
  }
  function hataliMi(k) { return PROJELER.some(function (p) { var s = (k.sonuc || {})[p.id]; return s && !s.ok; }); }
  function reklamListesi(kap) {
    var ara = suz.ara.toLocaleLowerCase('tr'), kutu = $('#f-liste', kap), st_ = {};
    var l = S.merkez.kampanyalar.filter(function (k) {
      st_[k.id] = istat(k);
      return (!ara || (k.ad + ' ' + k.baglanti).toLocaleLowerCase('tr').indexOf(ara) >= 0) && (!suz.proje || (k.hedefler[suz.proje] || []).length) && (!suz.durum || (suz.durum === 'hata' ? hataliMi(k) : C.durum(k, bugun())[0] === suz.durum));
    });
    l.sort({ yeni: function (a, b) { return a.id < b.id ? 1 : -1; }, g: function (a, b) { return st_[b.id].g - st_[a.id].g; }, t: function (a, b) { return st_[b.id].t - st_[a.id].t; }, ad: function (a, b) { return a.ad.localeCompare(b.ad, 'tr'); }, bitis: function (a, b) { return (a.bitis || '9') < (b.bitis || '9') ? -1 : 1; } }[suz.sira]);
    $('#toplu', kap).innerHTML = '';
    if (!l.length) { kutu.innerHTML = '<div class="ry-bos">Bu süzgece uyan reklam yok.</div>'; return; }
    kutu.innerHTML = hizliSec() + '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr><th class="rm-sec">' + tumuKutusu() + '</th><th></th><th>Reklam</th><th>Durum</th><th>Projeler</th><th class="sayi">Görülme</th><th class="sayi">Tıklama</th><th></th></tr></thead><tbody>' + l.map(function (k) {
      var d = C.durum(k, bugun()), st = st_[k.id], resim = k.poster || (k.asil[0] && k.asil[0].yol), hata = hataliMi(k);
      var yer = PROJELER.filter(function (p) { return (k.hedefler[p.id] || []).length || (k.sonuc[p.id] && !k.sonuc[p.id].ok); }).map(function (p) { var s = k.sonuc[p.id], h = s && !s.ok; return '<span class="rm-yer' + (h ? ' hata' : '') + '" style="--renk:' + p.renk + '" title="' + esc(h ? s.hata : (k.hedefler[p.id] || []).length + ' yer') + '">' + esc(p.ad) + (h ? ': olmadı' : ' · ' + k.hedefler[p.id].length) + '</span>'; }).join('');
      return '<tr data-id="' + k.id + '">' + secKutusu(k.id, k.ad) + '<td>' + (resim ? '<button class="rm-resim" type="button" data-is="onizle" aria-label="' + esc(k.ad) + ' önizlemesi"><img class="ry-kucukresim" alt="" src="' + esc(C.RAW + resim) + '"></button>' : '') + '</td><td><div class="ry-ad"><button class="rm-bag" type="button" data-is="onizle">' + esc(k.ad) + '</button><small>' + (k.diger ? 'Görsel ve video · ' : { gorsel: 'Görsel', slider: 'Slider', video: 'Video' }[k.tur] + ' · ') + (k.bitis ? 'bitiş ' + trTarih(k.bitis) : 'süresiz') + '</small></div></td><td><span class="ry-rozet-durum d-' + d[0] + '">' + d[1] + '</span></td><td><div class="rm-yerler">' + yer + '</div></td><td class="sayi">' + sayi(st.g) + '</td><td class="sayi">' + sayi(st.t) + '</td><td><div class="ry-islem">' +
        (hata ? '<button class="btn primary" type="button" data-is="dene">Yeniden dene</button>' : '') + '<button class="btn ghost" type="button" data-is="duzenle">Düzenle</button><button class="btn ghost" type="button" data-is="durum">' + (k.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="cogalt">Çoğalt</button><button class="btn ghost" type="button" data-is="rapor">Rapor</button><button class="btn ghost" type="button" data-is="sil">Sil</button></div></td></tr>';
    }).join('') + '</tbody></table></div>';
    secimKur(kap, l.map(function (k) { return { id: k.id, aktif: k.aktif }; }), function (idler) { return kampanyaCubugu(idler, l); });
    $$('[data-is]', kutu).forEach(function (b) {
      b.onclick = function () {
        var id = b.closest('tr').dataset.id, asil = S.merkez.kampanyalar.filter(function (x) { return x.id === id; })[0], k = kopya(asil);
        if (b.dataset.is === 'onizle') return Onizle.kampanya(asil);
        if (b.dataset.is === 'rapor') return raporAc(asil);
        if (b.dataset.is === 'duzenle') return duzenleyici(asil);
        if (b.dataset.is === 'cogalt') { b.disabled = true; return cogalt(asil).catch(function (e) { bildir(e.message, true); }).then(function () { b.disabled = false; }); }
        if (b.dataset.is === 'dene') return yenidenDene(asil);
        if (b.dataset.is === 'durum') { k.aktif = !k.aktif; return ilerleme(k, asil, false, k.aktif ? 'Başlatılıyor' : 'Durduruluyor'); }
        if (confirm('"' + k.ad + '" bütün projelerden kalıcı olarak silinsin mi?')) ilerleme(k, asil, true, 'Siliniyor');
      };
    });
  }
  function yenidenDene(asil) { var k = kopya(asil); ilerleme(k, asil, !!k.siliniyor, 'Yeniden deneniyor'); }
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
    kap.innerHTML = '<div class="ry-kart"><div class="ry-suzgec">' + PROJELER.map(function (x) { var y = projeKayitlari(x); return '<button class="ry-cip rm-logolu" type="button" data-suz="' + x.id + '" aria-pressed="' + (x.id === S.suz) + '">' + nisan(x) + esc(x.ad) + '<span class="n">' + (y ? y.filter(function (r) { return !r.merkez; }).length : '…') + '</span></button>'; }).join('') + '</div>' +
      (!l ? '<div class="ry-bos">Liste okunamadı ya da hâlâ yükleniyor.</div>' : '' + (yazar ? hizliSec() : '') + '<div class="ry-tablo-kap"><table class="ry-tablo"><thead><tr>' + (yazar ? '<th class="rm-sec">' + tumuKutusu() + '</th>' : '') + '<th></th><th>Reklam</th><th>Durum</th><th></th></tr></thead><tbody>' + eski.map(function (r) {
        return '<tr data-id="' + esc(r.id) + '">' + (yazar ? secKutusu(r.id, r.ad) : '') + '<td>' + '<button class="rm-resim" type="button" data-on="' + esc(r.id) + '" aria-label="' + esc(r.ad) + ' önizlemesi">' + (guvenliAdres(r.resim) ? '<img class="ry-kucukresim" loading="lazy" alt="" src="' + esc(r.resim) + '">' : '<span class="ry-kucukresim metin">' + (r.video ? 'VİDEO' : '') + '</span>') + '</button>' + '</td><td><div class="ry-ad"><button class="rm-bag" type="button" data-on="' + esc(r.id) + '">' + esc(r.ad) + '</button><small>' + esc(r.yer) + '</small></div></td><td><span class="ry-rozet-durum d-' + (r.aktif ? 'yayinda">Açık' : 'durduruldu">Kapalı') + '</span></td><td><div class="ry-islem">' + (S.izin[p.id] ? '<button class="btn ghost" type="button" data-is="durum">' + (r.aktif ? 'Durdur' : 'Başlat') + '</button><button class="btn ghost" type="button" data-is="sil">Sil</button>' : '') + '</div></td></tr>';
      }).join('') + '</tbody></table></div>') + '</div><div id="toplu"></div>';
    $$('[data-on]', kap).forEach(function (b) { b.onclick = function () { Onizle.eski(p, eski.filter(function (r) { return String(r.id) === b.dataset.on; })[0]); }; });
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

  // ---------- Öbür dosyalar ----------
  /** Projedeki bir kaydı önizler; Reklam Merkezi'nden gelmişse kampanyanın kendisini. */
  function kayitOnizle(p, r, alan) {
    var k = r.merkez && (S.merkez.kampanyalar || []).filter(function (x) { return p.tip === 'cook' ? Object.keys(x.cook || {}).some(function (a) { return x.cook[a].id.indexOf(r.id) >= 0; }) : x.id === C.kampanyaKimligi(r.id); })[0];
    if (k) Onizle.kampanya(k, null, { p: p.id, alan: alan }); else Onizle.eski(p, r, alan);
  }
  var M = { C: C, S: S, PROJELER: PROJELER, $: $, $$: $$, esc: esc, sayi: sayi, bugun: bugun, trTarih: trTarih, proje: proje, nisan: nisan, bildir: bildir, slaytKur: slaytKur, fotoHazirla: fotoHazirla, fotoAc: fotoAc, projeKayitlari: projeKayitlari, rapor: rapor, raporAc: raporAc, grafik: grafik, yuzde: yuzde, donem: donem, son30: son30, donemKartlari: donemKartlari, donemToplami: donemToplami, donemBagla: donemBagla, sayisizNot: sayisizNot, DONEM_NOTU: DONEM_NOTU, yeniBasvuru: yeniBasvuru, yenidenDene: yenidenDene, duzenleyici: duzenleyici, kayitOnizle: kayitOnizle, sekmeAc: sekmeAc, ciz: cizSekme };
  var Onizle = M.onizle = window.MerkezOnizle(M), SablonForm = window.MerkezSablonForm(M), Panel = window.MerkezPanel(M);

  // ---------- Açılış ----------
  /** Anahtar gerçekten yazabiliyor mu? Hiçbir yere bağlanmayan küçük bir parça yazılarak sınanır. null: bakılamadı (internet, sunucu). */
  function izinBak(depo, son) {
    var olmadi = function () { return son ? null : bekle(1500).then(function () { return izinBak(depo, true); }); };
    return gh(depo, '/git/blobs', { method: 'POST', body: { content: 'izin', encoding: 'utf-8' } }).then(function (r) { return r.ok ? true : r.status >= 500 || r.status === 429 ? olmadi() : false; }, olmadi);
  }
  function izinOku(p) {
    return izinBak(p.depo).then(function (ok) { PROJELER.forEach(function (x) { if (x.depo === p.depo && x.tip !== 'cook') S.izin[x.id] = ok; }); });
  }
  function yukle() {
    var hata = function () {};
    var isler = [izinOku(proje('netice')), izinOku(proje('sepetmix'))];
    PROJELER.forEach(function (p) { if (p.dosya) isler.push(dosyaOku(p.depo, p.dosya).then(function (d) { S.listeler[p.id] = d.veri; }).catch(hata)); });
    isler.push(cookListe().catch(hata).then(function () { S.izin.cook = !!S.cookJeton; if (S.cookJeton) return cook('istatistik', { gun: 30 }).then(function (j) { (j.istatistik || []).forEach(function (x) { S.cookOzet[x.id] = x; }); }).catch(hata); }));
    isler.push(fetch(SAYAC + '/ozet?gun=1100', { headers: { Authorization: 'Bearer ' + S.anahtar } }).then(function (r) { return r.ok ? r.json() : {}; }).then(function (j) { S.ozet = j.reklamlar || {}; }).catch(hata));
    isler.push(basvuruAl());
    isler.forEach(function (i) { i.then(function () { if ($('#modal').hidden && !Onizle.acik() && !(document.activeElement && document.activeElement.closest('#icerik form, #icerik input, #icerik select'))) cizSekme(); }); });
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
  $('#toplu-dugme').onclick = function () { duzenleyici(null, null, true); };
  $('#giris-form').onsubmit = function (e) {
    e.preventDefault(); var b = $('#giris-form button'); b.disabled = true;
    girisYap($('#giris-anahtar').value, $('#giris-hatirla').checked).catch(function (er) { girisGoster(er.message); }).then(function () { b.disabled = false; });
  };
  window.addEventListener('beforeunload', function (e) { if (S.mesgul) { e.preventDefault(); e.returnValue = ''; } });
  var kayitli = oku('netice_reklam_anahtar');
  if (kayitli) girisYap(kayitli, !!localStorage.getItem('netice_reklam_anahtar')).catch(function (e) { girisGoster(e.message); }); else girisGoster();
})();
