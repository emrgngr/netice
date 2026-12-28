/* Reklam Merkezi — tarayıcıdan bağımsız kurallar (Node ile sınanır: tool/site/test/merkez.test.mjs).
 *
 * Bir "kampanya" bir kez girilir; buradaki kurallar onu her projenin kendi reklam listesindeki
 * kayda çevirir. Projelerin listeleri, uygulamaların bugün okuduğu dosyalardır; hiçbirinde yeni
 * sürüm gerekmez. Listedeki başka kayıtlara ve tanınmayan alanlara dokunulmaz.
 */
(function (kok) {
  'use strict';

  // Reklam ölçüleri. Her görsel seçilen yerlerin gerektirdiği ölçülerde kendiliğinden hazırlanır.
  var OLCULER = {
    '16x9': { en: 1280, boy: 720, ad: 'Yatay kart' },
    '5x1': { en: 1200, boy: 240, ad: 'İnce şerit' },
    '4x1': { en: 1200, boy: 300, ad: 'Geniş bant' },
    '3x1': { en: 1200, boy: 400, ad: 'Bant' },
    '12x5': { en: 1200, boy: 500, ad: 'Vitrin' },
    '2x1': { en: 1200, boy: 600, ad: 'Büyük vitrin' },
    '5x4': { en: 1080, boy: 860, ad: 'Manşet' },
    '4x5': { en: 1080, boy: 1350, ad: 'Dikey kart' },
    '9x16': { en: 1080, boy: 1920, ad: 'Tam ekran' },
  };
  var BICIM_OLCU = { kart: '16x9', serit: '5x1', tam_ekran: '9x16', hap_kart: '4x5', bant: '4x1', kose: '16x9' };
  var BICIM_KOD = { kart: 'k', serit: 's', tam_ekran: 't', hap_kart: 'h', bant: 'b', kose: 'c' };

  var SEPET_ALANLARI = [
    ['acilis', 'Açılış penceresi', 'Uygulama açılınca çıkan pencere', '4x5'],
    ['ust', 'Üst şerit', 'Sayfaların üstünde ince şerit', '5x1'],
    ['alt', 'Alt şerit', 'Sayfaların altında ince şerit', '5x1'],
    ['vitrin', 'Kategoriler vitrini', 'Kategoriler sayfasında büyük vitrin', '2x1'],
    ['hesap', 'Hesabım vitrini', 'Hesabım sayfasında', '12x5'],
    ['ana_ici', 'Ana sayfa içi', 'Ana sayfada ürünlerin arasında', '3x1'],
    ['liste_arasi', 'Ürün listesi arası', 'Kategori listelerinde ürünlerin arasında', '3x1'],
    ['urun_ici', 'Ürün sayfası içi', 'Ürün ayrıntısı sayfasında', '12x5'],
  ];
  var SEPET_KOD = { acilis: 'a', ust: 'u', alt: 'l', vitrin: 'v', hesap: 'h', ana_ici: 'i', liste_arasi: 'r', urun_ici: 'p' };
  var COOK_ALANLARI = 'Ekonomi|Tarihten Notlar|Aromaterapi|Fitoterapi|Bilimden Notlar|Gazete Manşetleri|Spor|Vizyondaki Filmler|Video Galeri|Burçlar|Yaşam|Kültür Sanat|Sektörel|Menü|Son Dakika|5 Slider|Sür Manşet|Manşet|Ramazan|Yemek Tarifleri|Canlı TV|Namaz Vakitleri|Oyun Merkezi|Gezi Rehberi|Tüm Sayfalar|Hava Durumu|Döviz ve Borsa|Canlı Skor|Nöbetçi Eczane|Depremler|Radyo ve Podcast|Sinema ve Dizi|Kitap ve Sesli Kitap|Eğitim ve Sınav|Yabancı Dil|İş İlanları|Sağlık|Aile|Araçlar|Ajanda ve Notlar|Şehrim|Rüya Tabirleri|Bilgi ve Keşif|Günüm ve Kayıtlarım|Dünya Mutfağı|Şans ve Anket'
    .split('|').map(function (ad, i) { return [String(19 + i), ad]; });

  var DEPO = 'emrgngr/netice';
  var DAL = 'reklamlar';
  var MERKEZ_DOSYA = 'reklam/merkez.json';
  // site_ öneki: sitenin kendi panelindeki küçük resimler de bu klasörü bulur (RAW + 'merkez/…').
  var MERKEZ_MEDYA = 'reklam/site_merkez/';
  var RAW = 'https://raw.githubusercontent.com/' + DEPO + '/' + DAL + '/';

  // Sınav ve Kolluk'un Apple'daki eski sürümlerinde alt şerit reklam sayfayı kaplıyor (PR #515).
  // Düzeltmeli sürümler Apple'da da yayına girince boş metin yapın.
  var SERIT_KILIDI = 'Şerit reklamlar bu uygulamada şimdilik kapalı: Apple\'daki eski sürümde sayfayı kaplıyor.';

  function uygulamaAlanlari(liste, kilit) {
    return (liste || []).map(function (a) {
      return { id: a.id, sayfa: a.sayfa, bicim: a.bicim, ad: a.ad, aciklama: a.aciklama, olcu: BICIM_OLCU[a.bicim], kilit: a.bicim === 'serit' ? kilit || '' : '' };
    });
  }
  /** uyg: alanlar.js (ReklamAlanlari), site: reklam.js (NeticeReklam.ALANLAR). */
  function projeler(uyg, site) {
    return [
      { id: 'netice', ad: 'Netice Optik', kisa: 'Uygulama ve bilgisayar programı', kod: 'n', tip: 'uygulama', renk: '#047857', logo: '/img/logo_kare.png', depo: DEPO, dosya: 'reklam/reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.netice), onerilen: ['ana_sayfa/kart', 'sinav/kart', 'siniflar/kart', 'ana_sayfa/serit'], sure: 'en geç 1 saat', video: 40 },
      { id: 'sinav', ad: 'Netice Sınav', kisa: 'Uygulama ve bilgisayar programı', kod: 's', tip: 'uygulama', renk: '#1D4ED8', depo: DEPO, dosya: 'reklam/sinav_reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.sinav, SERIT_KILIDI), onerilen: ['ana_sayfa/kart', 'konu/kart', 'sonuc/kart', 'hap/hap_kart'], sure: 'en geç 1 saat', video: 40 },
      { id: 'kolluk', ad: 'Netice Kolluk', kisa: 'Uygulama ve bilgisayar programı', kod: 'k', tip: 'uygulama', renk: '#1E3A5F', depo: DEPO, dosya: 'reklam/kolluk_reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.sinav, SERIT_KILIDI), onerilen: ['ana_sayfa/kart', 'konu/kart', 'sonuc/kart', 'hap/hap_kart'], sure: 'en geç 1 saat', video: 40 },
      { id: 'site', ad: 'neticeoptik.com', kisa: 'Web sitesi', kod: 'w', tip: 'site', renk: '#B45309', depo: DEPO, dosya: 'reklam/site_reklamlar.json',
        alanlar: (site || []).map(function (a) { return { id: a.id, bicim: a.bicim, ad: a.sayfaAd + ' · ' + a.konumAd, aciklama: a.aciklama, olcu: BICIM_OLCU[a.bicim], kilit: '' }; }),
        onerilen: ['index_ust', 'index_alt', 'ozellikler_ust', 'indir_ust'], sure: 'en geç 5 dakika', video: 20 },
      { id: 'sepetmix', ad: 'SepetMix', kisa: 'Alışveriş uygulaması', kod: 'p', tip: 'sepetmix', renk: '#C2410C', depo: 'emrgngr/sepetmix-ios', dosya: 'reklam/reklamlar.json',
        alanlar: SEPET_ALANLARI.map(function (a) { return { id: a[0], ad: a[1], aciklama: a[2], olcu: a[3], kilit: '' }; }),
        onerilen: ['vitrin', 'ana_ici', 'liste_arasi', 'urun_ici'], sure: 'en geç 30 dakika', video: 25, saniye: 60 },
      { id: 'cook', ad: 'Çook Tatlı Hayat', kisa: 'Uygulama ve web sürümü', kod: 'c', tip: 'cook', renk: '#BE185D',
        alanlar: COOK_ALANLARI.map(function (a) { return { id: a[0], ad: a[1], aciklama: 'Alan ' + a[0], olcu: a[0] === '43' ? '4x1' : a[0] === '34' ? '5x4' : '3x1', kilit: '' }; }),
        onerilen: ['34', '36', '43', '32'], sure: 'en geç 15 dakika', video: 30, saniye: 60 },
    ];
  }
  function alanBul(p, id) { return p.alanlar.filter(function (a) { return a.id === id; })[0]; }

  // ---------- Kampanya ----------
  var KID = /^om[a-z0-9]{10}$/;
  function yeniKimlik() {
    var r = '';
    while (r.length < 2) r += Math.floor(Math.random() * 36).toString(36);
    return 'om' + Date.now().toString(36).padStart(8, '0').slice(-8) + r;
  }
  function yeniKampanya() {
    return { id: yeniKimlik(), ad: '', tanitilan: '', tur: 'gorsel', baglanti: '', dugme: '', kod: '', baslangic: '', bitis: '', dil: 'tr', diller: [], sure: 4, aktif: true, hedefler: {}, asil: [], uyar: {}, dosya: {}, poster: '', imza: {}, cook: {}, sonuc: {} };
  }
  /** Listedeki kayıt Reklam Merkezi'nden mi geldi? Öyleyse kampanya kimliği. */
  function kampanyaKimligi(id) {
    var m = /^(om[a-z0-9]{10})[nskwp][a-z]$/.exec(String(id || ''));
    return m ? m[1] : null;
  }

  /** Seçilen yerlerin gerektirdiği ölçüler. */
  function gerekenOlculer(k, ps) {
    var o = {};
    ps.forEach(function (p) {
      (k.hedefler[p.id] || []).forEach(function (id) {
        var a = alanBul(p, id);
        if (!a) return;
        o[a.olcu] = 1;
        if (p.tip === 'site' && a.bicim === 'bant') o['16x9'] = 1; // telefon görseli
      });
    });
    return Object.keys(OLCULER).filter(function (x) { return o[x]; });
  }
  function fark(o1, o2) { return Math.abs(Math.log(o1 / o2)); }
  /** Ölçüye en uygun kaynak ve yerleşim: az fark varsa kırp, çoksa bulanık zeminle tamamını sığdır. */
  function enUygun(asil, olcu, uyar) {
    var hedef = OLCULER[olcu].en / OLCULER[olcu].boy, i = 0, en = Infinity;
    asil.forEach(function (a, n) { var f = fark(a.en / a.boy, hedef); if (f < en - 1e-9) { en = f; i = n; } });
    if (uyar && uyar.kaynak != null && asil[uyar.kaynak]) i = uyar.kaynak;
    var f = asil[i] ? fark(asil[i].en / asil[i].boy, hedef) : 0;
    return { kaynak: i, mod: (uyar && uyar.mod) || (f > 0.12 ? 'sigdir' : 'kirp'), fark: f };
  }

  function hataBul(k, ps) {
    var h = [];
    if (!k.ad) h.push('Reklama bir ad verin.');
    if (!k.asil.length) h.push(k.tur === 'video' ? 'Video seçin.' : 'En az bir görsel seçin.');
    if (k.tur === 'slider' && k.asil.length === 1) h.push('Kayan görseller için en az 2 görsel seçin.');
    if (k.baglanti && !/^https:\/\/[^\s.]+\.[^\s]+$/.test(k.baglanti)) h.push('Bağlantı https:// ile başlamalı.');
    if (k.bitis && k.baslangic && k.bitis < k.baslangic) h.push('Bitiş tarihi başlangıçtan önce olamaz.');
    if (k.dil !== 'tr' && !k.diller.length) h.push('Reklamın gösterileceği dilleri seçin.');
    var secili = ps.filter(function (p) { return (k.hedefler[p.id] || []).length; });
    if (!secili.length) h.push('En az bir projede yer seçin.');
    if (k.tur === 'video') k.asil.forEach(function (a) {
      secili.forEach(function (p) {
        if (a.boyut > p.video * 1048576) h.push(p.ad + ' için video en çok ' + p.video + ' MB olabilir (seçilen ' + Math.ceil(a.boyut / 1048576) + ' MB).');
        if (p.saniye && a.saniye > p.saniye + 0.5) h.push(p.ad + ' için video en çok ' + p.saniye + ' saniye olabilir.');
      });
    });
    return h;
  }

  function yaz(kayit, alan, deger) {
    if (deger == null || deger === '' || (Array.isArray(deger) && !deger.length)) delete kayit[alan];
    else kayit[alan] = deger;
  }
  function grupla(p, idler) {
    var g = {};
    idler.forEach(function (id) { var a = alanBul(p, id); if (a) (g[a.bicim] = g[a.bicim] || []).push(a); });
    return g;
  }
  function adres(yol) { return RAW + yol; }
  function siteYolu(yol) { return yol ? yol.replace(/^reklam\/site_/, '') : ''; }
  function videoSigmaz(k, olcu) { var e = enUygun(k.asil, olcu); return e.fark > 0.12; }

  /** Kampanyanın bu projedeki kayıtları: {id: alanlar} (yalnız GitHub listesi olan projeler). */
  function kayitlar(k, p, eskiler) {
    var out = [], hedef = k.hedefler[p.id] || [];
    var bul = function (id) { return JSON.parse(JSON.stringify((eskiler || []).filter(function (e) { return e.id === id; })[0] || {})); };
    var diller = k.dil === 'tr' ? ['tr'] : k.diller, ulkeler = k.dil === 'tr' ? ['TR'] : [];
    if (p.tip === 'uygulama') {
      var g = grupla(p, hedef);
      Object.keys(g).forEach(function (b) {
        var id = k.id + p.kod + BICIM_KOD[b], d = k.dosya[BICIM_OLCU[b]].map(adres), r = bul(id);
        r.id = id; r.ad = k.ad; r.tur = k.tur; r.dosya = d[0]; r.baglanti = k.baglanti; r.bicim = b;
        r.sayfalar = g[b].map(function (a) { return a.sayfa; });
        r.aktif = k.aktif;
        r.sure = k.tur === 'slider' ? k.sure : r.sure || 8;
        yaz(r, 'gorseller', k.tur === 'slider' ? d : null);
        yaz(r, 'gecis', k.tur === 'slider' ? r.gecis || 'kaydir' : null);
        yaz(r, 'videoYerlesim', k.tur === 'video' && videoSigmaz(k, BICIM_OLCU[b]) ? 'bulanik' : null);
        yaz(r, 'baslangic', k.baslangic); yaz(r, 'bitis', k.bitis);
        yaz(r, 'dugme', k.dugme); yaz(r, 'kod', k.kod);
        yaz(r, 'diller', diller); yaz(r, 'ulkeler', ulkeler);
        out.push(r);
      });
    } else if (p.tip === 'site') {
      var s = grupla(p, hedef);
      Object.keys(s).forEach(function (b) {
        var id = k.id + p.kod + BICIM_KOD[b], o = BICIM_OLCU[b], d = k.dosya[o].map(siteYolu), r = bul(id);
        var mobil = b === 'bant' ? k.dosya['16x9'].map(siteYolu) : [];
        var taban = { agirlik: 5, oncelik: 3, siklik: 0, cihaz: 'hepsi', utm: true, gunler: [], saat: null, tema: 'zumrut', reklamveren: '' };
        Object.keys(taban).forEach(function (x) { if (r[x] === undefined) r[x] = taban[x]; });
        r.id = id; r.ad = k.ad; r.alt = r.alt || k.ad; r.durum = k.aktif ? 'aktif' : 'durduruldu'; r.tur = k.tur;
        r.alanlar = s[b].map(function (a) { return a.id; });
        r.baglanti = k.baglanti; r.dugme = k.dugme; r.kod = k.kod; r.baslangic = k.baslangic; r.bitis = k.bitis;
        r.diller = diller; yaz(r, 'ulkeler', ulkeler);
        r.gorsel = k.tur === 'gorsel' ? d[0] : ''; r.mobilGorsel = k.tur === 'gorsel' ? mobil[0] || '' : '';
        r.slaytlar = k.tur === 'slider' ? d.map(function (x, i) { var y = { gorsel: x }; if (mobil[i]) y.mobil = mobil[i]; return y; }) : [];
        r.sure = k.sure; r.gecis = r.gecis || 'kaydir';
        r.video = k.tur === 'video' ? d[0] : ''; r.poster = k.tur === 'video' ? siteYolu(k.poster) : '';
        out.push(r);
      });
    } else if (p.tip === 'sepetmix') {
      hedef.forEach(function (alan) {
        var a = alanBul(p, alan);
        if (!a) return;
        var id = k.id + p.kod + SEPET_KOD[alan], d = k.dosya[a.olcu].map(adres), r = bul(id);
        r.id = id; r.ad = k.ad; r.dosya = d[0]; r.baglanti = k.baglanti; r.alan = alan;
        r.sayfalar = r.sayfalar || ['hepsi']; r.aktif = k.aktif; r.siklik = r.siklik || 'gunde_bir';
        yaz(r, 'ekler', k.tur === 'slider' ? d.slice(1, 10).map(function (x) { return { dosya: x, baglanti: k.baglanti }; }) : null);
        yaz(r, 'yerlesim', k.tur === 'video' && videoSigmaz(k, a.olcu) ? 'sigdir' : null);
        yaz(r, 'baslangic', k.baslangic); yaz(r, 'bitis', k.bitis);
        out.push(r);
      });
    }
    return out;
  }
  function listeAdi(p) { return p.tip === 'site' ? 'kampanyalar' : 'reklamlar'; }
  /** Yayındaki listeye kampanyayı işler; diğer kayıtlar, ayarlar ve tanınmayan alanlar aynen kalır. */
  function listeyeIsle(liste, p, k, sil) {
    var v = JSON.parse(JSON.stringify(liste || {})), ad = listeAdi(p);
    var eski = Array.isArray(v[ad]) ? v[ad] : [];
    var yeni = sil ? [] : kayitlar(k, p, eski);
    var idx = {}; yeni.forEach(function (r) { idx[r.id] = r; });
    var out = [];
    eski.forEach(function (e) {
      if (idx[e.id]) { out.push(idx[e.id]); delete idx[e.id]; }
      else if (kampanyaKimligi(e.id) !== k.id) out.push(e);
    });
    yeni.forEach(function (r) { if (idx[r.id]) out.push(r); });
    v[ad] = out;
    if (v.surum == null) v.surum = p.tip === 'site' ? 1 : 2;
    v.guncelleme = new Date().toISOString();
    return v;
  }
  /** merkez.json: yalnız bu kampanyayı değiştirir. */
  function merkezeIsle(m, k, sil) {
    var v = JSON.parse(JSON.stringify(m || {}));
    var l = Array.isArray(v.kampanyalar) ? v.kampanyalar : [];
    var i = l.map(function (x) { return x.id; }).indexOf(k.id);
    if (sil) { if (i >= 0) l.splice(i, 1); } else if (i >= 0) l[i] = k; else l.unshift(k);
    v.surum = 1; v.kampanyalar = l; v.guncelleme = new Date().toISOString();
    return v;
  }
  function durum(k, bugun) {
    if (!k.aktif) return ['durduruldu', 'Durduruldu'];
    if (k.bitis && bugun > k.bitis) return ['bitti', 'Bitti'];
    if (k.baslangic && bugun < k.baslangic) return ['planli', 'Planlı'];
    return ['yayinda', 'Yayında'];
  }

  kok.ReklamCekirdek = {
    OLCULER: OLCULER, DEPO: DEPO, DAL: DAL, RAW: RAW, MERKEZ_DOSYA: MERKEZ_DOSYA, MERKEZ_MEDYA: MERKEZ_MEDYA, KID: KID,
    projeler: projeler, alanBul: alanBul, yeniKampanya: yeniKampanya, kampanyaKimligi: kampanyaKimligi, gerekenOlculer: gerekenOlculer,
    enUygun: enUygun, hataBul: hataBul, kayitlar: kayitlar, listeAdi: listeAdi, listeyeIsle: listeyeIsle, merkezeIsle: merkezeIsle, durum: durum,
  };
})(globalThis);
