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
    // Yalnız videoda: kutusu görsel reklamdan farklı olan yerler.
    '1x1': { en: 1080, boy: 1080, ad: 'Kare' },
    '26x10': { en: 1092, boy: 420, ad: 'Site bandı' },
  };
  var BICIM_OLCU = { kart: '16x9', serit: '5x1', tam_ekran: '9x16', hap_kart: '4x5', bant: '4x1', kose: '16x9' };
  var BICIM_KOD = { kart: 'k', serit: 's', tam_ekran: 't', hap_kart: 'h', bant: 'b', kose: 'c' };

  // Slider geçişleri. Netice uygulamaları, site ve Çook beşini de oynatır; SepetMix ilk üçünü.
  var GECISLER = [
    { id: 'kaydir', ad: 'Kaydırma', cook: 1, sepet: 'kaydirma' },
    { id: 'sol', ad: 'Yumuşak geçiş', cook: 2, sepet: 'solma' },
    { id: 'yakinlas', ad: 'Yakınlaşma', cook: 3, sepet: 'yakinlasma' },
    { id: 'cevir', ad: 'Kart çevirme', cook: 4, sepet: 'kaydirma' },
    { id: 'dikey', ad: 'Dikey kayma', cook: 5, sepet: 'kaydirma' },
  ];
  // Videonun kutuya yerleşimi. netice: uygulamaların ve sitenin videoYerlesim değeri.
  var VIDEO_MODLARI = [
    { id: 'sigdir', ad: 'Tamamı + bulanık zemin', netice: 'bulanik' },
    { id: 'kirp', ad: 'Alanı doldur', netice: 'doldur' },
    { id: 'renkli', ad: 'Tamamı + düz zemin', netice: 'renkli' },
    { id: 'uzat', ad: 'Alana uzat', netice: 'uzat' },
  ];
  var ODAKLAR = [['orta', 'Ortası'], ['ust', 'Üstü'], ['alt', 'Altı'], ['sol', 'Solu'], ['sag', 'Sağı']];
  // Öncelik: uygulamalarda gösterim payı (1–5), sitede sıra (3 = olağan).
  var ONCELIKLER = [
    { id: 'normal', ad: 'Olağan', uygulama: 1, site: 3 },
    { id: 'sik', ad: 'Öne çıkar', uygulama: 3, site: 4 },
    { id: 'cok', ad: 'En önde', uygulama: 5, site: 5 },
  ];
  function secenek(liste, id) { return liste.filter(function (x) { return x.id === id; })[0] || liste[0]; }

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

  // Yerlerin tarifi: Çook uygulamasının kendi "Sayfada göster" listesinden.
  var COOK_YERLERI = {
    19: 'Ekonomi sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    20: 'Tarihten Notlar sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    21: 'Aromaterapi sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    22: 'Fitoterapi sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    23: 'Bilimden Notlar sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    24: 'Gazete Manşetleri sayfasında, sayfa kapağının hemen altında.',
    25: 'Spor sayfasında haber listesinin hemen üstünde ve bu kategorideki her haberin ilk paragrafından sonra.',
    26: 'Vizyondaki Filmler sayfasında, sayfa kapağının hemen altında.',
    27: 'Video Galeri sayfasında, kanal kapağının hemen altında.',
    28: 'Burç Yorumları sayfasında, burç kapağının hemen altında.',
    29: 'Yaşam kategori sayfasında manşet kaydırıcısının altında ve bu kategorideki her haberin ilk paragrafından sonra.',
    30: 'Kültür Sanat kategori sayfasında manşet kaydırıcısının altında ve bu kategorideki her haberin ilk paragrafından sonra.',
    31: 'Sektörel kategori sayfasında manşet kaydırıcısının altında ve bu kategorideki her haberin ilk paragrafından sonra.',
    32: 'Sol menünün (üç çizgi) içinde, menü maddelerinin arasında.',
    33: 'Ana sayfada son dakika şeridinin hemen altında. Güncel Haberler sayfasında da çıkar.',
    34: 'Ana sayfadaki manşet kaydırıcısında, haberlerin arasında üçüncü kart olarak. Kartı tamamen kaplar.',
    35: 'Ana sayfada, haber kategorileri kutusunun hemen altında.',
    36: 'Ana sayfada, büyük manşet kaydırıcısının hemen altında. Uygulamanın en çok görülen alanı.',
    37: 'Ana sayfadaki Ramazan bölümünde (yalnız Ramazan ayında görünür).',
    38: 'Yemek Tarifleri sayfasında, sayfa kapağının hemen altında.',
    39: 'Canlı TV sayfasında, kanal açılmadan önce kapağın altında.',
    40: 'Namaz Vakitleri sayfasında, araçların altında.',
    41: "Oyun Merkezi'nde, günün oyunu kartının altında.",
    42: 'Gezi Rehberi sayfasında, sayfa kapağının hemen altında.',
    43: 'Her sayfada başlığın hemen altında ince şerit. Ana sayfa, Kuran, namaz, çocuk ve oyun ekranlarında çıkmaz.',
    44: 'Hava durumu sayfasında başlığın hemen altında.',
    45: 'Döviz, altın, borsa, kredi ve fiyat karşılaştırma sayfalarında başlığın hemen altında.',
    46: 'Canlı skor, maç ve puan durumu sayfasında başlığın hemen altında.',
    47: 'Nöbetçi eczane sayfasında başlığın hemen altında.',
    48: 'Son depremler sayfasında başlığın hemen altında.',
    49: 'Radyo, podcast ve türküler sayfasında başlığın hemen altında.',
    50: 'Sinema, film, dizi ve fragman sayfasında başlığın hemen altında.',
    51: 'Kitap Kurdu, kütüphane ve sesli kitaplar sayfasında başlığın hemen altında.',
    52: 'Eğitim, KPSS, YDS, üniversite ve bilgi yarışması sayfasında başlığın hemen altında.',
    53: 'Dil dersleri, sözlük ve çeviri sayfasında başlığın hemen altında.',
    54: 'İş ilanları sayfasında başlığın hemen altında.',
    55: 'Sağlık, ilaç hatırlatıcı ve adım sayar sayfasında başlığın hemen altında.',
    56: 'Aile rehberi sayfasında başlığın hemen altında.',
    57: 'Hesap makinesi, çevirici, QR, PDF ve diğer araçlar sayfasında başlığın hemen altında.',
    58: 'Ajanda, takvim, notlar, bütçe ve faturalar sayfasında başlığın hemen altında.',
    59: 'Şehrim, yakınımda, trafik, resmi duyurular ve canlı kameralar sayfasında başlığın hemen altında.',
    60: 'Rüya tabirleri sayfasında başlığın hemen altında.',
    61: 'Bilgi kartları, ansiklopedi, bilim, arşiv ve ülkeler sayfasında başlığın hemen altında.',
    62: 'Günüm, haberlerim, kaydettiklerim, arama ve kategoriler sayfasında başlığın hemen altında.',
    63: 'Dünya mutfağı ve yöresel tarifler sayfasında başlığın hemen altında.',
    64: 'Şans oyunları, anketler ve puanlarım sayfasında başlığın hemen altında.',
  };

  var DEPO = 'emrgngr/netice';
  var DAL = 'reklamlar';
  var MERKEZ_DOSYA = 'reklam/merkez.json';
  // site_ öneki: sitenin kendi panelindeki küçük resimler de bu klasörü bulur (RAW + 'merkez/…').
  var MERKEZ_MEDYA = 'reklam/site_merkez/';
  var RAW = 'https://raw.githubusercontent.com/' + DEPO + '/' + DAL + '/';

  // Sınav ve Kolluk'un Apple'daki eski sürümlerinde alt şerit reklam sayfayı kaplıyor (PR #515).
  // Düzeltmeli sürümler Apple'da da yayına girince boş metin yapın.
  // Kolluk'un ana sayfası ve Mevzuat sekmesi Sınav'dakinden ayrıdır; bu yerler 1.0.7'den sonraki sürümle eklendi.
  var KOLLUK_YERLERI = {
    'ana_sayfa/kart': ['Ana sayfa · kart', 'Ana sayfada Hızlı cevap kutusunun altında büyük kart. 1.0.7\'den sonraki Kolluk sürümünde görünür.'],
    'ana_sayfa/serit': ['Ana sayfa · şerit', 'Ana sayfanın altında, menünün hemen üstünde ince bant. 1.0.7\'den sonraki Kolluk sürümünde görünür.'],
    'calis/serit': ['Mevzuat · şerit', 'Mevzuat sayfasının altında, menünün hemen üstünde ince bant. 1.0.7\'den sonraki Kolluk sürümünde görünür.'],
  };
  var SERIT_KILIDI = 'Şerit reklamlar bu uygulamada şimdilik kapalı: Apple\'daki eski sürümde sayfayı kaplıyor.';

  function uygulamaAlanlari(liste, kilit) {
    return (liste || []).map(function (a) {
      return { id: a.id, sayfa: a.sayfa, bicim: a.bicim, ad: a.ad, aciklama: a.aciklama, olcu: BICIM_OLCU[a.bicim], kilit: a.bicim === 'serit' ? kilit || '' : '' };
    });
  }
  // Başka depolarda geliştirilen programlar. Kod harfi ve liste adresi sabittir, programlar bunlara göre yazılır:
  // tool/site/reklam-baglanti-tarifi.md. Reklam yerli sürüm kullanıcılara ulaşmadan `hazir` true yapılmaz;
  // o zamana dek panelde "hazırlanıyor" görünür ve reklam seçilemez.
  var KURUM_YERLERI = [['ana_sayfa', 'kart', 'Ana sayfa · kart', 'Ana sayfada özetlerin altında büyük kart.'], ['rapor', 'kart', 'Raporlar · kart', 'Rapor listesinin sonunda büyük kart. Yazdırılan belgede çıkmaz.'], ['yardim', 'kart', 'Yardım · kart', 'Yardım sayfasının sonunda büyük kart.'], ['ayarlar', 'serit', 'Ayarlar · şerit', 'Ayarlar sayfasının altında ince bant.']];
  var ARZIHAL_YERLERI = [['ana_sayfa', 'kart', 'Ana sayfa · kart', 'Ana sayfada büyük kart.'], ['sonuc', 'kart', 'PDF çıktı · kart', 'Dilekçe hazır olunca, belgenin altında. PDF\'in içinde çıkmaz.'], ['gecmis', 'kart', 'Geçmiş · kart', 'Eski dilekçeler listesinin sonunda.'], ['takip', 'kart', 'Dilekçe takibi · kart', 'Takip sayfasının sonunda.'], ['rehber', 'kart', 'Rehber · kart', 'Rehber sayfasının sonunda.'], ['profil', 'kart', 'Profil · kart', 'Profil sayfasının sonunda.']];
  var DIS_PROJELER = [
    ['mihman', 'Netice Mihman', 'Ziyaretçi ve kapı kaydı', 'm', '#0F766E', KURUM_YERLERI, false],
    ['kunye', 'Netice Künye', 'Öğrenci bilgi programı', 'y', '#1D4ED8', KURUM_YERLERI, false],
    ['nizam', 'Netice Nizam', 'Nöbet çizelgesi', 'z', '#7C3AED', KURUM_YERLERI, false],
    ['kitabe', 'Netice Kitabe', 'Kütüphane programı', 't', '#B45309', KURUM_YERLERI, false],
    ['ekip', 'Netice Ekip', 'Personel programı', 'e', '#BE123C', KURUM_YERLERI, false],
    ['arzihal', 'Arzıhal', 'Dilekçe uygulaması', 'a', '#0E7C4F', ARZIHAL_YERLERI, false],
  ].map(function (x) {
    return { id: x[0], ad: x[1], kisa: x[2], kod: x[3], tip: 'uygulama', renk: x[4], logo: 'logo/' + x[0] + '.webp', depo: DEPO, dosya: 'reklam/' + x[0] + '_reklamlar.json', hazir: x[6],
      alanlar: uygulamaAlanlari(x[5].map(function (y) { return { id: y[0] + '/' + y[1], sayfa: y[0], bicim: y[1], ad: y[2], aciklama: y[3] }; })), onerilen: x[5].slice(0, 3).map(function (y) { return y[0] + '/' + y[1]; }), sure: 'en geç 1 saat', video: 40 };
  });
  /** uyg: alanlar.js (ReklamAlanlari), site: reklam.js (NeticeReklam.ALANLAR). */
  function projeler(uyg, site) {
    return [
      { id: 'netice', ad: 'Netice Optik', kisa: 'Uygulama ve bilgisayar programı', kod: 'n', tip: 'uygulama', renk: '#047857', logo: 'logo/netice.webp', depo: DEPO, dosya: 'reklam/reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.netice), onerilen: ['ana_sayfa/kart', 'sinav/kart', 'siniflar/kart', 'ana_sayfa/serit'], sure: 'en geç 1 saat', video: 40 },
      { id: 'sinav', ad: 'Netice Sınav', kisa: 'Uygulama ve bilgisayar programı', kod: 's', tip: 'uygulama', renk: '#1D4ED8', logo: 'logo/sinav.webp', depo: DEPO, dosya: 'reklam/sinav_reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.sinav, SERIT_KILIDI), onerilen: ['ana_sayfa/kart', 'konu/kart', 'sonuc/kart', 'hap/hap_kart'], sure: 'en geç 1 saat', video: 40 },
      { id: 'kolluk', ad: 'Netice Kolluk', kisa: 'Uygulama ve bilgisayar programı', kod: 'k', tip: 'uygulama', renk: '#1E3A5F', logo: 'logo/kolluk.webp', depo: DEPO, dosya: 'reklam/kolluk_reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.sinav, SERIT_KILIDI).map(function (a) { var y = KOLLUK_YERLERI[a.id]; return y ? Object.assign(a, { ad: y[0], aciklama: y[1] }) : a; }), onerilen: ['konu/kart', 'sonuc/kart', 'profil/kart', 'hap/hap_kart'], sure: 'en geç 1 saat', video: 40 },
      { id: 'berrak', ad: 'Netice Berrak', kisa: 'Temizlik uygulaması ve programı', kod: 'b', tip: 'uygulama', renk: '#0E7490', logo: 'logo/berrak.webp', depo: DEPO, dosya: 'reklam/berrak_reklamlar.json',
        alanlar: uygulamaAlanlari(uyg.berrak), onerilen: ['ana_sayfa/kart', 'onbellek/kart', 'rapor/kart', 'kutu/serit'], sure: 'en geç 1 saat', video: 40 },
      { id: 'site', ad: 'neticeoptik.com', kisa: 'Web sitesi', kod: 'w', tip: 'site', renk: '#B45309', logo: '/img/logo.png', genis: true, depo: DEPO, dosya: 'reklam/site_reklamlar.json',
        alanlar: (site || []).filter(function (a) { return !a.yok; }).map(function (a) { return { id: a.id, bicim: a.bicim, ad: a.sayfaAd + ' · ' + a.konumAd, aciklama: a.aciklama, olcu: BICIM_OLCU[a.bicim], kilit: '' }; }),
        onerilen: ['index_ust', 'index_alt', 'ozellikler_ust', 'indir_ust'], sure: 'en geç 5 dakika', video: 20 },
      { id: 'sepetmix', ad: 'SepetMix', kisa: 'Alışveriş uygulaması', kod: 'p', tip: 'sepetmix', renk: '#C2410C', logo: '/img/diger/sepetmix_yazi.png', genis: true, depo: 'emrgngr/sepetmix-ios', dosya: 'reklam/reklamlar.json',
        alanlar: SEPET_ALANLARI.map(function (a) { return { id: a[0], ad: a[1], aciklama: a[2], olcu: a[3], kilit: '' }; }),
        onerilen: ['vitrin', 'ana_ici', 'liste_arasi', 'urun_ici'], sure: 'en geç 30 dakika', video: 25, saniye: 60 },
      { id: 'cook', ad: 'Çook Tatlı Hayat', kisa: 'Uygulama ve web sürümü', kod: 'c', tip: 'cook', renk: '#BE185D', logo: 'logo/cook.webp',
        alanlar: COOK_ALANLARI.map(function (a) { return { id: a[0], ad: a[1], aciklama: COOK_YERLERI[a[0]], olcu: a[0] === '43' ? '4x1' : a[0] === '34' ? '5x4' : '3x1', kilit: '' }; }),
        onerilen: ['34', '36', '43', '32'], sure: 'en geç 15 dakika', video: 30, saniye: 60 },
    ].concat(DIS_PROJELER.filter(function (p) { return p.hazir; }));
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
    return { id: yeniKimlik(), ad: '', tanitilan: '', tur: 'gorsel', baglanti: '', dugme: '', kod: '', baslangic: '', bitis: '', dil: 'tr', diller: [], sure: 4, gecis: 'kaydir', ortakGecis: false, ses: 'sessiz', tekrar: true, zemin: '#000000', gunler: [], saat: null, gunlukSinir: 0, oncelik: 'normal', cihaz: 'hepsi', geriSayim: false, aktif: true, hedefler: {}, asil: [], uyar: {}, dosya: {}, poster: '', imza: {}, cook: {}, sonuc: {} };
  }
  /** Listedeki kayıt Reklam Merkezi'nden mi geldi? Öyleyse kampanya kimliği. */
  function kampanyaKimligi(id) {
    var m = /^(om[a-z0-9]{10})[nskbwpmyztea][a-z]$/.exec(String(id || ''));
    return m ? m[1] : null;
  }

  /** Bu kampanyanın bu yerdeki kutusu. Videoda bazı projelerin kutusu görseldekinden farklıdır. */
  function alanOlcu(k, p, a) {
    if (k.tur !== 'video') return a.olcu;
    if (p.tip === 'site' && a.bicim === 'bant') return '26x10';
    if (p.tip === 'cook') return '16x9';
    if (p.tip === 'sepetmix' && a.olcu !== '5x1') {
      if (a.id !== 'acilis') return '16x9';
      // Açılış penceresi videonun kendi şekline göre açılır.
      var v = k.asil[0], r = v ? v.en / v.boy : 9 / 16, en = Infinity, o = '9x16';
      ['16x9', '1x1', '4x5', '9x16'].forEach(function (x) { var f = fark(r, OLCULER[x].en / OLCULER[x].boy); if (f < en) { en = f; o = x; } });
      return o;
    }
    return a.olcu;
  }
  function oranYazi(o) { return o === '26x10' ? '2,6:1' : o.replace('x', ':'); }
  /** Yerin ölçüleri: [[nerede, ölçü]]. Site bandı telefonda başka şekildedir; bazı yerlerde video kutusu farklıdır. */
  function yerOlculeri(p, a) {
    var l = sayfaBandi(p, a) ? [['Bilgisayar', a.olcu], ['Telefon', '16x9']] : [['', a.olcu]];
    var v = alanOlcu({ tur: 'video', asil: [] }, p, a);
    if (v !== a.olcu) l.push(['Video', v]);
    return l;
  }
  function slaytBaglantisi(k, i) { return (k.tur === 'slider' && k.asil[i] && k.asil[i].baglanti) || k.baglanti; }
  function sayfaBandi(p, a) { return p.tip === 'site' && a.bicim === 'bant'; }

  // ---------- İki içerikli kampanya ----------
  // k.diger: ikinci içerik (ör. görselin yanında video). diger.yerler = {proje: [yer]} içindeki yerlerde o, kalanlarda ana içerik görünür.
  var BICIM_KOD2 = { kart: 'm', serit: 'n', tam_ekran: 'o', hap_kart: 'q', bant: 'd', kose: 'e' };
  /** Kampanyayı içeriklerine ayırır: her biri kendi görseli ve yerleriyle tek içerikli kampanya gibidir. */
  function parcalar(k) {
    if (!k.diger) return [k];
    var bir = {}, iki = {};
    Object.keys(k.hedefler).forEach(function (p) {
      var y = (k.diger.yerler || {})[p] || [];
      iki[p] = k.hedefler[p].filter(function (id) { return y.indexOf(id) >= 0; });
      bir[p] = k.hedefler[p].filter(function (id) { return y.indexOf(id) < 0; });
    });
    return [Object.assign({}, k, { diger: null, hedefler: bir }), Object.assign({}, k, k.diger, { diger: null, hedefler: iki, ikinci: true })];
  }
  function yerSayisi(k) { return Object.keys(k.hedefler).reduce(function (n, p) { return n + k.hedefler[p].length; }, 0); }

  /** Seçilen yerlerin gerektirdiği ölçüler. */
  function gerekenOlculer(k, ps) {
    var o = {};
    ps.forEach(function (p) {
      (k.hedefler[p.id] || []).forEach(function (id) {
        var a = alanBul(p, id);
        if (!a) return;
        o[alanOlcu(k, p, a)] = 1;
        if (sayfaBandi(p, a)) o['16x9'] = 1; // telefondaki hâli
      });
    });
    return Object.keys(OLCULER).filter(function (x) { return o[x]; });
  }
  function fark(o1, o2) { return Math.abs(Math.log(o1 / o2)); }
  /** Ölçüye en uygun kaynak ve yerleşim: az fark varsa kırp, çoksa bulanık zeminle tamamını sığdır. */
  function enUygun(asil, olcu, uyar) {
    var hedef = OLCULER[olcu].en / OLCULER[olcu].boy, i = 0, en = Infinity;
    var uzak = function (a) { return a.sablon ? 0 : fark(a.en / a.boy, hedef); }; // şablon her ölçüye ayrı çizilir
    asil.forEach(function (a, n) { var f = uzak(a); if (f < en - 1e-9) { en = f; i = n; } });
    if (uyar && uyar.kaynak != null && asil[uyar.kaynak]) i = uyar.kaynak;
    var f = asil[i] ? uzak(asil[i]) : 0;
    return { kaynak: i, mod: (asil[i] && asil[i].sablon) ? 'kirp' : (uyar && uyar.mod) || (f > 0.12 ? 'sigdir' : 'kirp'), fark: f };
  }

  function hataBul(k, ps) {
    if (k.diger) {
      var iki = parcalar(k), hepsi = [], bos = !yerSayisi(k);
      iki.forEach(function (x, i) {
        if (!bos && !yerSayisi(x)) hepsi.push((i + 1) + '. içerik için yer seçin: 3. bölümde yerlerin yanındaki 1 ve 2 düğmelerini kullanın.');
        else hataBul(x, ps).forEach(function (y) { if (hepsi.indexOf(y) < 0) hepsi.push(y); });
      });
      return hepsi;
    }
    var h = [];
    if (!k.ad) h.push('Reklama bir ad verin.');
    if (!k.asil.length) h.push(k.tur === 'video' ? 'Video seçin.' : 'En az bir görsel seçin.');
    if (k.tur === 'slider' && k.asil.length === 1) h.push('Kayan görseller için en az 2 görsel seçin.');
    if (k.baglanti && !/^https:\/\/[^\s.]+\.[^\s]+$/.test(k.baglanti)) h.push('Bağlantı https:// ile başlamalı.');
    if (k.tur === 'slider') k.asil.forEach(function (a, i) { if (a.baglanti && !/^https:\/\/[^\s.]+\.[^\s]+$/.test(a.baglanti)) h.push((i + 1) + '. görselin bağlantısı https:// ile başlamalı.'); });
    if (k.saat && k.saat[0] === k.saat[1]) h.push('Gösterim saatinin başı ile sonu aynı olamaz.');
    if (k.geriSayim && !k.bitis) h.push('Geri sayım için bitiş tarihi girin.');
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

  // ---------- Toplu ekleme ----------
  var TOPLU_SINIR = 20;
  var BOYUT_PAYI = 0.3; // bu kadar şekil farkında görüntünün en az dörtte üçü yerine sığar
  /** Dosyanın seçili yerlerdeki ölçüleri: [{olcu, say, uygun, secili}]. Uygun olan işaretlenir, hiçbiri uymuyorsa en yakını;
   *  oge.yerler {ölçü: evet/hayır} kullanıcının değiştirdikleridir. k.boyutla kapalıysa hepsi seçilidir. */
  function ogeOlculeri(k, oge, ps) {
    var y = Object.assign({}, k, { tur: oge.tur, asil: oge.asil }), say = {}, r = oge.asil[0].en / oge.asil[0].boy;
    ps.forEach(function (p) { (k.hedefler[p.id] || []).forEach(function (id) { var a = alanBul(p, id), o = a && alanOlcu(y, p, a); if (o) say[o] = (say[o] || 0) + 1; }); });
    var l = Object.keys(OLCULER).filter(function (o) { return say[o]; }).map(function (o) { var f = fark(r, OLCULER[o].en / OLCULER[o].boy); return { olcu: o, say: say[o], fark: f, uygun: f <= BOYUT_PAYI }; });
    var en = l.some(function (x) { return x.uygun; }) ? -1 : Math.min.apply(null, l.map(function (x) { return x.fark; }));
    l.forEach(function (x) { var elle = (oge.yerler || {})[x.olcu]; x.secili = !k.boyutla || (elle == null ? x.uygun || x.fark === en : elle); });
    return l;
  }
  /** Seçili yerlerden bu dosyanın gideceği yerler. */
  function ogeHedefleri(k, oge, ps) {
    var y = Object.assign({}, k, { tur: oge.tur, asil: oge.asil }), var_ = {}, h = {};
    ogeOlculeri(k, oge, ps).forEach(function (x) { var_[x.olcu] = x.secili; });
    ps.forEach(function (p) { h[p.id] = (k.hedefler[p.id] || []).filter(function (id) { var a = alanBul(p, id); return a && var_[alanOlcu(y, p, a)]; }); });
    return h;
  }
  /** Önerilen yerler + önerilende bulunmayan her ölçüden birer yer: karışık boydaki dosyaların her birine yer kalsın. */
  function herOlcudenYer(p) {
    var l = p.onerilen.filter(function (id) { var a = alanBul(p, id); return a && !a.kilit; }), var_ = {};
    l.forEach(function (id) { var_[alanBul(p, id).olcu] = 1; });
    p.alanlar.forEach(function (a) { if (!a.kilit && !var_[a.olcu]) { var_[a.olcu] = 1; l.push(a.id); } });
    return l;
  }
  /** Ortak ayarlar (k) + dosyalar → her dosya için bağımsız kampanya. ogeler: [{ad, baglanti, tur, asil, uyar, yerler}] */
  function topluKur(k, ogeler, ps) {
    var idler = {}, ortak = Object.assign({}, k); delete ortak.boyutla; delete ortak.asil; // asil tarayıcı nesneleri taşır, kopyalanmaz
    return ogeler.map(function (o) {
      var y = Object.assign(yeniKampanya(), JSON.parse(JSON.stringify(ortak))), id = yeniKimlik();
      while (idler[id]) id = yeniKimlik();
      idler[id] = 1;
      return Object.assign(y, { id: id, ad: o.ad, tur: o.tur, asil: o.asil.slice(), uyar: JSON.parse(JSON.stringify(o.uyar || {})), baglanti: o.baglanti || k.baglanti, dosya: {}, imza: {}, poster: '', cook: {}, sonuc: {} }, k.boyutla ? { hedefler: ogeHedefleri(k, o, ps) } : {});
    });
  }
  /** Bütün dosyalarda aynı olan hata bir kez, dosyaya özel olan reklamın adıyla yazılır. */
  function topluHata(k, ogeler, ps) {
    if (!ogeler.length) return ['En az bir görsel ya da video seçin.'].concat(hataBul(Object.assign({}, k, { ad: 'x', asil: [{ en: 1, boy: 1 }], tur: 'gorsel' }), ps));
    var l = topluKur(k, ogeler, ps).map(function (x) { return hataBul(x, ps); }), ortak = l[0].filter(function (h) { return l.every(function (y) { return y.indexOf(h) >= 0; }); }), out = ortak.slice();
    l.forEach(function (y, i) { y.forEach(function (h) { if (ortak.indexOf(h) < 0) out.push((i + 1) + '. reklam' + (ogeler[i].ad ? ' (' + ogeler[i].ad + ')' : '') + ': ' + h); }); });
    return out;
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
  function adres(yol) { return /^(blob|data|https):/.test(yol) ? yol : RAW + yol; } // blob: ve tam adres: önizleme
  function siteYolu(yol) { return yol ? yol.replace(/^reklam\/site_/, '') : ''; }
  function videoModu(k, olcu) { return enUygun(k.asil, olcu, k.uyar[olcu]).mod; }
  function videoOdagi(k, olcu) { var o = (k.uyar[olcu] || {}).odak; return videoModu(k, olcu) === 'kirp' && o && o !== 'orta' ? o : null; }

  /** Kampanyanın bu projedeki kayıtları: {id: alanlar} (yalnız GitHub listesi olan projeler). */
  function kayitlar(k, p, eskiler) {
    if (k.diger) return parcalar(k).reduce(function (l, x) { return l.concat(kayitlar(x, p, eskiler)); }, []);
    var KOD = k.ikinci ? BICIM_KOD2 : BICIM_KOD;
    var out = [], hedef = k.hedefler[p.id] || [];
    var bul = function (id) { return JSON.parse(JSON.stringify((eskiler || []).filter(function (e) { return e.id === id; })[0] || {})); };
    var diller = k.dil === 'tr' ? ['tr'] : k.diller, ulkeler = k.dil === 'tr' ? ['TR'] : [];
    if (p.tip === 'uygulama') {
      var g = grupla(p, hedef);
      Object.keys(g).forEach(function (b) {
        var id = k.id + p.kod + KOD[b], o = BICIM_OLCU[b], d = k.dosya[o].map(adres), r = bul(id), video = k.tur === 'video';
        r.id = id; r.ad = k.ad; r.tur = k.tur; r.dosya = d[0]; r.baglanti = k.baglanti; r.bicim = b;
        r.sayfalar = g[b].map(function (a) { return a.sayfa; });
        r.aktif = k.aktif;
        r.sure = k.tur === 'slider' ? k.sure : r.sure || 8;
        yaz(r, 'gorseller', k.tur === 'slider' ? d : null);
        yaz(r, 'gecis', k.tur === 'slider' ? k.gecis : null);
        yaz(r, 'baglantilar', k.tur === 'slider' && k.asil.some(function (a) { return a.baglanti; }) ? d.map(function (x, i) { return (k.asil[i] || {}).baglanti || ''; }) : null);
        yaz(r, 'videoYerlesim', video ? secenek(VIDEO_MODLARI, videoModu(k, o)).netice : null);
        yaz(r, 'videoOdak', video ? videoOdagi(k, o) : null);
        yaz(r, 'videoZemin', video && videoModu(k, o) === 'renkli' ? k.zemin : null);
        yaz(r, 'sesli', video && k.ses === 'sesli' ? true : null);
        yaz(r, 'dokununcaSes', video && k.ses === 'dokununca' ? true : null);
        yaz(r, 'tekrar', video && !k.tekrar ? false : null);
        yaz(r, 'geriSayim', k.geriSayim && k.bitis ? true : null);
        yaz(r, 'gunler', k.gunler); yaz(r, 'saat', k.saat);
        yaz(r, 'gunlukSinir', k.gunlukSinir || null);
        yaz(r, 'oncelik', secenek(ONCELIKLER, k.oncelik).uygulama);
        yaz(r, 'baslangic', k.baslangic); yaz(r, 'bitis', k.bitis);
        yaz(r, 'dugme', k.dugme); yaz(r, 'kod', k.kod);
        yaz(r, 'diller', diller); yaz(r, 'ulkeler', ulkeler);
        out.push(r);
      });
    } else if (p.tip === 'site') {
      var s = grupla(p, hedef);
      Object.keys(s).forEach(function (b) {
        var id = k.id + p.kod + KOD[b], o = alanOlcu(k, p, s[b][0]), d = k.dosya[o].map(siteYolu), r = bul(id);
        var mobil = b === 'bant' ? k.dosya['16x9'].map(siteYolu) : [];
        var taban = { agirlik: 5, utm: true, tema: 'zumrut', reklamveren: '' };
        Object.keys(taban).forEach(function (x) { if (r[x] === undefined) r[x] = taban[x]; });
        r.id = id; r.ad = k.ad; r.alt = r.alt || k.ad; r.durum = k.aktif ? 'aktif' : 'durduruldu'; r.tur = k.tur;
        r.alanlar = s[b].map(function (a) { return a.id; });
        r.baglanti = k.baglanti; r.dugme = k.dugme; r.kod = k.kod; r.baslangic = k.baslangic; r.bitis = k.bitis;
        r.diller = diller; yaz(r, 'ulkeler', ulkeler);
        r.gorsel = k.tur === 'gorsel' ? d[0] : ''; r.mobilGorsel = k.tur === 'gorsel' ? mobil[0] || '' : '';
        r.slaytlar = k.tur === 'slider' ? d.map(function (x, i) { var y = { gorsel: x }; if (mobil[i]) y.mobil = mobil[i]; if (k.asil[i] && k.asil[i].baglanti) y.baglanti = k.asil[i].baglanti; return y; }) : [];
        r.sure = k.sure; r.gecis = k.gecis;
        r.oncelik = secenek(ONCELIKLER, k.oncelik).site; r.siklik = k.gunlukSinir || 0; r.cihaz = k.cihaz; r.gunler = k.gunler; r.saat = k.saat;
        var vid = k.tur === 'video', mob = vid && mobil[0] ? '16x9' : o;
        yaz(r, 'videoMobil', vid && mobil[0] && mobil[0] !== d[0] ? mobil[0] : null);
        yaz(r, 'videoYerlesim', vid ? secenek(VIDEO_MODLARI, videoModu(k, o)).netice : null);
        yaz(r, 'videoYerlesimMobil', vid && mob !== o ? secenek(VIDEO_MODLARI, videoModu(k, mob)).netice : null);
        yaz(r, 'videoOdak', vid ? videoOdagi(k, o) : null);
        yaz(r, 'videoOdakMobil', vid && mob !== o ? videoOdagi(k, mob) : null);
        yaz(r, 'videoZemin', vid ? k.zemin : null);
        yaz(r, 'sesDugmesi', vid && k.ses !== 'sessiz' ? true : null);
        yaz(r, 'tekrar', vid && !k.tekrar ? false : null);
        r.video = k.tur === 'video' ? d[0] : ''; r.poster = k.tur === 'video' ? siteYolu(k.poster) : '';
        out.push(r);
      });
    } else if (p.tip === 'sepetmix') {
      hedef.forEach(function (alan) {
        var a = alanBul(p, alan);
        if (!a) return;
        var id = k.id + p.kod + SEPET_KOD[alan], o = alanOlcu(k, p, a), d = k.dosya[o].map(adres), r = bul(id), vid = k.tur === 'video';
        r.id = id; r.ad = k.ad; r.dosya = d[0]; r.baglanti = slaytBaglantisi(k, 0); r.alan = alan;
        r.sayfalar = r.sayfalar || ['hepsi']; r.aktif = k.aktif; r.siklik = r.siklik || 'gunde_bir';
        yaz(r, 'ekler', k.tur === 'slider' ? d.slice(1, 10).map(function (x, i) { return { dosya: x, baglanti: slaytBaglantisi(k, i + 1) }; }) : null);
        yaz(r, 'oran', vid && a.olcu !== '5x1' ? o.replace('x', ':') : null);
        yaz(r, 'yerlesim', vid && /^(sigdir|renkli)$/.test(videoModu(k, o)) ? 'sigdir' : null);
        yaz(r, 'sesli', vid && k.ses === 'sesli' ? true : null);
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
    // SepetMix'te geçiş ve süre yerin ayarıdır; ancak istenirse değiştirilir (o yerdeki bütün reklamları etkiler).
    if (p.tip === 'sepetmix' && !sil && k.ortakGecis) parcalar(k).filter(function (x) { return x.tur === 'slider'; }).forEach(function (k) { (k.hedefler[p.id] || []).forEach(function (alan) {
      if (alan === 'acilis') return;
      v.alanlar = v.alanlar || {};
      v.alanlar[alan] = Object.assign({}, v.alanlar[alan], { gosterim: 'slider', efekt: secenek(GECISLER, k.gecis).sepet, sure: k.sure });
    }); });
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

  /** Aynı reklamın yayındaki ikizi: ortak bir yerde, aynı dilde ve aynı tarihlerde; dosyası ya da adı ve bağlantısı aynı.
   *  Dönen: null ya da {k: ikiz, yerler: {proje: [yer]}, olmayan: [yayını tamamlanmamış projeler]}. */
  function ikizBul(k, liste, bugun) {
    var dosyalar = function (x) { return x.asil.concat(x.diger ? x.diger.asil : []).filter(function (a) { return a.boyut; }).map(function (a) { return a.en + 'x' + a.boy + ':' + a.boyut; }); };
    var ad = function (x) { return (x.ad || '').trim().toLocaleLowerCase('tr') + '|' + (x.baglanti || '').replace(/\/+$/, ''); };
    var dil = function (x) { return x.dil === 'tr' ? 'tr' : (x.diller || []).slice().sort().join(); };
    var d = dosyalar(k), out = null;
    liste.forEach(function (x) {
      if (out || x.id === k.id || x.siliniyor || !/^(yayinda|planli)$/.test(durum(x, bugun)[0]) || dil(x) !== dil(k)) return;
      if ((x.bitis && k.baslangic && x.bitis < k.baslangic) || (k.bitis && x.baslangic && k.bitis < x.baslangic)) return;
      if (!(k.ad && ad(x) === ad(k)) && !dosyalar(x).some(function (y) { return d.indexOf(y) >= 0; })) return;
      var yerler = {};
      Object.keys(k.hedefler).forEach(function (p) { var o = k.hedefler[p].filter(function (a) { return (x.hedefler[p] || []).indexOf(a) >= 0; }); if (o.length) yerler[p] = o; });
      if (Object.keys(yerler).length) out = { k: x, yerler: yerler, olmayan: Object.keys(x.sonuc || {}).filter(function (p) { return !x.sonuc[p].ok; }) };
    });
    return out;
  }

  // ---------- Toplu işlem ----------
  /** Kampanyaya toplu işlemi uygular. Dönen: {k} (değişmiş kopya) ya da {neden} (atlandı). is: baslat, durdur, bitis, ekle, cikar. */
  function topluUygula(asil, is, deger, projeler) {
    if (asil.siliniyor) return { neden: 'Silinmesi yarım kalmış' };
    var k = JSON.parse(JSON.stringify(asil));
    if (is === 'baslat' || is === 'durdur') {
      if (k.aktif === (is === 'baslat')) return { neden: k.aktif ? 'Zaten açık' : 'Zaten durdurulmuş' };
      k.aktif = !k.aktif;
      return { k: k };
    }
    if (is === 'bitis') {
      if ((k.bitis || '') === (deger || '')) return { neden: 'Bitiş tarihi zaten aynı' };
      if (deger && k.baslangic && deger < k.baslangic) return { neden: 'Başlangıcı bu tarihten sonra' };
      if (!deger && k.geriSayim) return { neden: 'Geri sayımı var, bitiş tarihi gerekir' };
      k.bitis = deger || '';
      return { k: k };
    }
    var p = projeler.filter(function (x) { return x.id === deger; })[0], var_ = (k.hedefler[deger] || []).length;
    if (is === 'cikar') {
      if (!var_) return { neden: 'Bu projede zaten yok' };
      k.hedefler[deger] = [];
      return { k: k };
    }
    if (var_) return { neden: 'Bu projede zaten var' };
    if (k.tanitilan === deger) return { neden: 'Projenin kendi reklamı' };
    k.hedefler[deger] = p.onerilen.filter(function (id) { var a = alanBul(p, id); return a && !a.kilit; });
    var h = hataBul(k, projeler);
    return h.length ? { neden: h[0] } : { k: k };
  }
  /** Eski kayıt, şerit kilidi olan bir uygulamada mı? Kilitliyken başlatılmaz. */
  function seritKilitli(p, r) { return r.bicim === 'serit' && p.alanlar.some(function (a) { return a.bicim === 'serit' && a.kilit; }); }
  /** Projenin kendi listesindeki kayıtlara işlem uygular (is: baslat, durdur, sil). Kilitli şeritler başlatılmaz. */
  function topluListe(v, p, idler, is) {
    var ad = listeAdi(p), sec = {};
    idler.forEach(function (id) { sec[id] = 1; });
    v[ad] = (v[ad] || []).filter(function (r) { return is !== 'sil' || !sec[r.id]; });
    v[ad].forEach(function (r) {
      if (!sec[r.id] || (is === 'baslat' && seritKilitli(p, r))) return;
      if (p.tip === 'site') r.durum = is === 'baslat' ? 'aktif' : 'durduruldu';
      else { r.aktif = is === 'baslat'; if (r.aktif) delete r.taslak; }
    });
    v.guncelleme = new Date().toISOString();
    return v;
  }

  // ---------- İstatistik dönemleri ----------
  // Sayaç günleri UTC tutar (YYYY-AA-GG); hafta pazartesi başlar.
  var AYLAR = 'Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık'.split('|');
  var DONEMLER = [
    { id: 'gun', ad: 'Günlük', bu: 'Bugün', once: 'dün', adet: 30 }, { id: 'hafta', ad: 'Haftalık', bu: 'Bu hafta', once: 'geçen hafta', adet: 12 },
    { id: 'ay', ad: 'Aylık', bu: 'Bu ay', once: 'geçen ay', adet: 12 }, { id: 'yil', ad: 'Yıllık', bu: 'Bu yıl', once: 'geçen yıl', adet: 3 },
  ];
  function donemBul(tip) { return DONEMLER.filter(function (x) { return x.id === tip; })[0]; }
  function gunKaydir(gun, n) { return new Date(Date.parse(gun) + n * 864e5).toISOString().slice(0, 10); }
  /** Günün ait olduğu dönem: gün → kendisi, hafta → pazartesisi, ay → YYYY-AA, yıl → YYYY. */
  function donemAnahtar(tip, gun) {
    if (tip === 'gun') return gun;
    if (tip === 'hafta') return gunKaydir(gun, -((new Date(gun).getUTCDay() + 6) % 7));
    return gun.slice(0, tip === 'ay' ? 7 : 4);
  }
  /** Dönemi n dönem kaydırır (eksi: geçmiş). */
  function donemKaydir(tip, a, n) {
    if (tip === 'gun' || tip === 'hafta') return gunKaydir(a, n * (tip === 'gun' ? 1 : 7));
    if (tip === 'ay') return new Date(Date.UTC(+a.slice(0, 4), +a.slice(5) - 1 + n, 1)).toISOString().slice(0, 7);
    return String(+a + n);
  }
  function gunYaz(g, yilsiz) { return +g.slice(8) + ' ' + AYLAR[+g.slice(5, 7) - 1] + (yilsiz ? '' : ' ' + g.slice(0, 4)); }
  function donemAdi(tip, a) {
    if (tip === 'gun') return gunYaz(a);
    if (tip === 'hafta') { var s = gunKaydir(a, 6); return gunYaz(a, a.slice(0, 4) === s.slice(0, 4)) + ' – ' + gunYaz(s); }
    return tip === 'ay' ? AYLAR[+a.slice(5) - 1] + ' ' + a.slice(0, 4) : a;
  }
  /** Eskiden yeniye dönemler; sonuncusu içinde bulunulan dönemdir. gunluk: {gün: {g, t}} */
  function donemDizi(gunluk, tip, bugun, adet) {
    var son = donemAnahtar(tip, bugun), l = [], yer = {};
    for (var i = (adet || donemBul(tip).adet) - 1; i >= 0; i--) { var a = donemKaydir(tip, son, -i); yer[a] = { anahtar: a, ad: donemAdi(tip, a), g: 0, t: 0 }; l.push(yer[a]); }
    Object.keys(gunluk).forEach(function (d) { var x = yer[donemAnahtar(tip, d)]; if (x) { x.g += gunluk[d].g; x.t += gunluk[d].t; } });
    return l;
  }

  kok.ReklamCekirdek = {
    DONEMLER: DONEMLER, donemBul: donemBul, donemAnahtar: donemAnahtar, donemAdi: donemAdi, donemDizi: donemDizi,
    parcalar: parcalar, yerSayisi: yerSayisi,
    TOPLU_SINIR: TOPLU_SINIR, topluKur: topluKur, ogeOlculeri: ogeOlculeri, ogeHedefleri: ogeHedefleri, herOlcudenYer: herOlcudenYer, topluHata: topluHata, topluUygula: topluUygula, topluListe: topluListe, seritKilitli: seritKilitli,
    OLCULER: OLCULER, GECISLER: GECISLER, VIDEO_MODLARI: VIDEO_MODLARI, ODAKLAR: ODAKLAR, ONCELIKLER: ONCELIKLER, secenek: secenek, alanOlcu: alanOlcu, oranYazi: oranYazi, ikizBul: ikizBul, yerOlculeri: yerOlculeri, sayfaBandi: sayfaBandi, slaytBaglantisi: slaytBaglantisi, videoModu: videoModu, DEPO: DEPO, DAL: DAL, RAW: RAW, MERKEZ_DOSYA: MERKEZ_DOSYA, MERKEZ_MEDYA: MERKEZ_MEDYA, KID: KID,
    DIS_PROJELER: DIS_PROJELER, projeler: projeler, alanBul: alanBul, yeniKampanya: yeniKampanya, kampanyaKimligi: kampanyaKimligi, gerekenOlculer: gerekenOlculer,
    enUygun: enUygun, hataBul: hataBul, kayitlar: kayitlar, listeAdi: listeAdi, listeyeIsle: listeyeIsle, merkezeIsle: merkezeIsle, durum: durum,
  };
})(globalThis);
