/// Kolluk sınavlarına başvuru şartları ve resmî ilan eşleştirmesi.
///
/// Şartlar yalnız resmî metinden alınır ve her madde dayanağını taşır (kanun
/// kimliği + madde/fıkra). Yaş sınırı, KPSS taban puanı, boy-kilo gibi her
/// ilanda değişebilen bilgiler ilana bırakılır; ekranda ilgili kurumun en son
/// alım ilanı ([KollukDuyurular]) şartların hemen üstünde gösterilir.
/// Resmî metinde şartları açıkça sayılmayan sınavlarda madde yazılmaz, yalnız
/// resmî başvuru sayfası ve son ilanlar gösterilir (tahmin yazılmaz).
library;

import 'kolluk_duyuru.dart';

class SartMadde {
  final String metin;

  /// Dayanak: kanun kimliği (mevzuat_kaynak.dart) ve madde.
  final String kanun, madde;
  const SartMadde(this.metin, this.kanun, this.madde);
}

class SartGrubu {
  final String baslik;
  final List<SartMadde> maddeler;
  const SartGrubu(this.baslik, this.maddeler);
}

class SinavSartlari {
  final String sinav; // Content.exams kimliği
  final List<String> kurumlar; // duyuru kaynaklarındaki kurum kimlikleri

  /// İlan başlığında aranacak ifadeler (Türkçe küçük harf, düzenli ifade).
  final String anahtar;
  final String basvuruAd, basvuruUrl;
  final List<SartGrubu> gruplar;

  /// Kısa not (ör. "yaş ve puan sınırı her ilanda ayrıca belirlenir").
  final String not;
  const SinavSartlari({
    required this.sinav,
    required this.kurumlar,
    required this.anahtar,
    required this.basvuruAd,
    required this.basvuruUrl,
    this.gruplar = const [],
    this.not = '',
  });

  bool ilgili(Duyuru d) => (kurumlar.isEmpty || kurumlar.contains(d.kurum)) && RegExp(anahtar).hasMatch(trKucuk(d.baslik));
}

/// Sınavın resmî ilan/duyuru listesi (yeniden eskiye).
List<Duyuru> sinavDuyurulari(String sinav, Iterable<Duyuru> liste) {
  final s = sinavSartlari(sinav);
  if (s == null) return const [];
  return [for (final d in liste) if (s.ilgili(d)) d];
}

/// Duyurunun ilgili olduğu kolluk sınavları.
List<String> duyurununSinavlari(Duyuru d) => [for (final s in kollukSartlari) if (s.ilgili(d)) s.sinav];

SinavSartlari? sinavSartlari(String sinav) => kollukSartlari.where((s) => s.sinav == sinav).firstOrNull;

const _ahlak = 'Belirli suçlardan (devletin güvenliği, zimmet, rüşvet, hırsızlık, dolandırıcılık, cinsel dokunulmazlık, kaçakçılık vb.) mahkûm olmamak; bu suçlardan soruşturma/kovuşturma sürmüyor olmak';

const kollukSartlari = <SinavSartlari>[
  SinavSartlari(
    sinav: 'guv_polis_akademisi',
    kurumlar: ['pa', 'egm', 'osym'],
    anahtar: r'polis amirleri|paem|komiser yardımcı|iç güvenlik fakültesi|polis akademisi.*(alım|başvuru|giriş|kılavuz|aday)|öğrenci alım',
    basvuruAd: 'Polis Akademisi duyuruları',
    basvuruUrl: 'https://www.pa.edu.tr/duyurular',
    not: 'KPSS puan türü ve taban puanı, kontenjan, boy-kilo ve fiziki yeterlilik ölçütleri her yıl ilanda ve kılavuzda açıklanır.',
    gruplar: [
      SartGrubu('Polis Amirleri Eğitimi Merkezi (sivil kaynaklı, lisans mezunu)', [
        SartMadde('Türk vatandaşı olmak', 'pa_amirler', 'm. 8/1-b-1'),
        SartMadde('Genel Müdürlükçe belirlenen en az dört yıllık fakültelerden mezun olmak', 'pa_amirler', 'm. 8/1-b-2'),
        SartMadde('Bakanlıkça belirlenen KPSS puan türünden taban puan veya üzerinde almak', 'pa_amirler', 'm. 8/1-b-3'),
        SartMadde('Sınavın yapıldığı yılın 1 Ocak tarihi itibarıyla 28 yaşından gün almamış olmak (kadın ve erkek; 18 yaşından sonraki yaş düzeltmesi dikkate alınmaz)', 'pa_amirler', 'm. 8/1-b-4'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya hukuki engeli olmamak', 'pa_amirler', 'm. 8/1-b-5'),
        SartMadde('Emniyet Teşkilatı Sağlık Şartları Yönetmeliğindeki şartları taşımak', 'pa_amirler', 'm. 8/1-b-6'),
        SartMadde('Genel ahlaka karşı suçlar, kumar, uyuşturucu veya uyarıcı madde nedeniyle soruşturma, yaptırım veya hüküm olmamak', 'pa_amirler', 'm. 8/1-b-7, 8'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış olmak (HAGB kararı verilmiş olsa bile)', 'pa_amirler', 'm. 8/1-b-9'),
        SartMadde(_ahlak, 'pa_amirler', 'm. 8/1-b-10'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş ve görmüyor olmak', 'pa_amirler', 'm. 8/1-b-11'),
        SartMadde('Kamu haklarından yasaklı olmamak; sağlık dışı bir nedenle polis eğitim kurumlarından çıkarılmamış olmak', 'pa_amirler', 'm. 8/1-b-12, 13'),
        SartMadde('Terör örgütleriyle ilişkisi olmamak; başvuru tarihinde siyasi parti üyesi olmamak', 'pa_amirler', 'm. 8/1-b-14, 15'),
        SartMadde('Güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'pa_amirler', 'm. 8/1-b-16'),
      ]),
      SartGrubu('Polis Amirleri Eğitimi Merkezi (emniyet mensubu adaylar)', [
        SartMadde('En az dört yıllık lisans programından mezun olmak', 'pa_amirler', 'm. 8/1-a-1'),
        SartMadde('Başvuru tarihinden itibaren meslekte fiilen iki yılı doldurmuş olmak', 'pa_amirler', 'm. 8/1-a-2'),
        SartMadde('Son iki performans değerlendirme puanı iyi veya çok iyi olmak', 'pa_amirler', 'm. 8/1-a-3'),
        SartMadde('Süresi devam eden durdurma cezası olmamak; meslekten çıkarmayı gerektiren bir suçtan soruşturma veya kovuşturma olmamak', 'pa_amirler', 'm. 8/1-a-4, 5'),
      ]),
      SartGrubu('İç Güvenlik Fakültesi (lise mezunu)', [
        SartMadde('Türk vatandaşı olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-a'),
        SartMadde('Lise veya dengi okul mezunu olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-b'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya hukuki engeli olmamak', 'pa_guvenlik_fakultesi', 'm. 8/1-c'),
        SartMadde('Sınavın yapıldığı yılın 1 Ocak tarihi itibarıyla 22 yaşından gün almamış olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-ç'),
        SartMadde('Güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-d'),
        SartMadde('Emniyet Teşkilatı Sağlık Şartları Yönetmeliğindeki şartları taşımak', 'pa_guvenlik_fakultesi', 'm. 8/1-e'),
        SartMadde('Sağlık dışı bir nedenle polis eğitim kurumlarından çıkarılmamış olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-f'),
        SartMadde('Yazılı sınavdan Bakan onayıyla belirlenen taban puan veya üzerinde almak', 'pa_guvenlik_fakultesi', 'm. 8/1-g'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş ve görmüyor olmak', 'pa_guvenlik_fakultesi', 'm. 8/1-ğ'),
        SartMadde('Genel ahlaka karşı suçlar, kumar, uyuşturucu nedeniyle soruşturma, yaptırım veya hüküm olmamak', 'pa_guvenlik_fakultesi', 'm. 8/1-h, ı'),
      ]),
    ],
  ),
  SinavSartlari(
    sinav: 'guv_polis_okullari',
    kurumlar: ['pa', 'egm', 'osym'],
    anahtar: r'polis meslek|polis memur|meslek eğitim merkez|öğrenci alım|polis akademisi.*(alım|aday)',
    basvuruAd: 'Polis Akademisi duyuruları',
    basvuruUrl: 'https://www.pa.edu.tr/duyurular',
    not: 'Polis memurluğu için yaş, öğrenim, KPSS puanı ve boy-kilo şartları her dönem alım ilanında ve kılavuzda ayrıca açıklanır; başvurmadan önce son ilanı okuyun. Sağlık şartları Emniyet Teşkilatı Sağlık Şartları Yönetmeliğine göre değerlendirilir.',
  ),
  SinavSartlari(
    sinav: 'guv_komiser_terfi',
    kurumlar: ['egm', 'pa', 'icisleri'],
    anahtar: r'komiser|rütbe terfi|terfi sınav|görevde yükselme|unvan değişikliği',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    not: 'Rütbe terfi ve görevde yükselme sınavlarının tarihleri ve kadroları kurum duyurusuyla açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_ozel_harekat',
    kurumlar: ['egm', 'pa'],
    anahtar: r'özel harek[aâ]t',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    not: 'Özel harekât alımlarında fiziki yeterlilik ölçütleri ilanda açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_bekci',
    kurumlar: ['egm', 'icisleri'],
    anahtar: r'bekçi',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    not: 'Kadro sayısı, il dağılımı, boy-kilo ve fiziki yeterlilik ölçütleri alım ilanında açıklanır.',
    gruplar: [
      SartGrubu('Çarşı ve mahalle bekçisi adayları', [
        SartMadde('Türk vatandaşı olmak', 'bekci', 'm. 3/1-a'),
        SartMadde('Son başvuru tarihi itibarıyla en az lise veya dengi okul mezunu olmak', 'bekci', 'm. 3/1-b'),
        SartMadde('Erkek adaylar için son başvuru tarihi itibarıyla askerliğini bitirmiş olmak', 'bekci', 'm. 3/1-c'),
        SartMadde('Sınav yılının 1 Ocak tarihi itibarıyla 18 yaşını tamamlamış ve 31 yaşından gün almamış olmak', 'bekci', 'm. 3/1-ç'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış olmak; sayılan suçlardan mahkûm olmamak (TCK 53 süreleri geçmiş olsa bile)', 'bekci', 'm. 3/1-d'),
        SartMadde('Kamu haklarından yasaklı olmamak', 'bekci', 'm. 3/1-e'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya engeli olmamak', 'bekci', 'm. 3/1-f'),
        SartMadde('İlgili mevzuattaki sağlık şartlarını taşımak', 'bekci', 'm. 3/1-g'),
      ]),
    ],
  ),
  SinavSartlari(
    sinav: 'guv_jsga',
    kurumlar: ['jsga', 'jandarma', 'sg', 'osym'],
    anahtar: r'subay|jsga.*(alım|aday|temin)|güvenlik bilimleri fakültesi.*(alım|aday)|öğrenci (alım|temin)',
    basvuruAd: 'Jandarma ve Sahil Güvenlik personel temin',
    basvuruUrl: 'https://personeltemin.jandarma.gov.tr/',
    not: 'Subay ve öğrenci adaylarında yaş, öğrenim, puan ve sağlık şartları her temin ilanında ayrıca açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_jandarma_astsubay',
    kurumlar: ['jandarma', 'jsga', 'sg', 'osym'],
    anahtar: r'astsubay|uzman erbaş|uzman jandarma|sözleşmeli er',
    basvuruAd: 'Jandarma ve Sahil Güvenlik personel temin',
    basvuruUrl: 'https://personeltemin.jandarma.gov.tr/',
    not: 'Astsubay, uzman jandarma ve uzman erbaş temininde yaş, öğrenim ve sağlık şartları ilanda açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_msu',
    kurumlar: ['msb', 'osym'],
    anahtar: r'msü|harp okul|askerî öğrenci|askeri öğrenci|milli savunma üniversitesi|millî savunma üniversitesi',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    not: 'Yaş sınırı, MSÜ sınavı taban puanı ve kontenjan her yıl ÖSYM kılavuzunda ve MSB ilanında açıklanır.',
    gruplar: [
      SartGrubu('Harp okullarına giriş', [
        SartMadde('Türk vatandaşı olmak', 'msu_harp_yon', 'm. 30/1-a'),
        SartMadde('Lise ve dengi okullardan diploma almaya hak kazanmış olmak', 'msu_harp_yon', 'm. 30/1-b'),
        SartMadde('Askerî okullardan çıkmamış veya çıkarılmamış, diğer okullardan disiplinsizlik nedeniyle çıkarılmamış olmak', 'msu_harp_yon', 'm. 30/1-c'),
        SartMadde('Daha önce subay, astsubay, uzman jandarma, uzman erbaş veya bunların adayı olarak istihdam edilmemiş olmak', 'msu_harp_yon', 'm. 30/1-ç'),
        SartMadde('Devlet memurluğundan veya kamu görevinden çıkarılmamış olmak', 'msu_harp_yon', 'm. 30/1-e'),
        SartMadde('Taksirli suçlar dışında bir suçtan hükümlü olmamak, hakkında HAGB kararı verilmemiş olmak', 'msu_harp_yon', 'm. 30/1-f, g'),
        SartMadde('Evli, hamile, çocuklu olmamak ve daha önce evlenmemiş olmak', 'msu_harp_yon', 'm. 30/1-i'),
        SartMadde('Yetkili hastaneden "Askerî Öğrenci Olur" raporu almak (Hava Harp Okulu için "Uçucu Yetiştirmeye Elverişlidir" de)', 'msu_harp_yon', 'm. 30/1-l'),
        SartMadde('Yazılı sınav, değerlendirme testi, fiziki yeterlilik testi ve mülakatta başarılı olmak; ilan edilen kontenjan içinde olmak', 'msu_harp_yon', 'm. 30/1-m, n'),
        SartMadde('Silah taşımaya engeli olmamak; alkol veya uyuşturucu nedeniyle tedavi görmemiş olmak', 'msu_harp_yon', 'm. 30/1-ö, p'),
        SartMadde('Terör örgütleriyle ilişkisi olmamak; güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'msu_harp_yon', 'm. 30/1-r, s'),
      ]),
    ],
  ),
  SinavSartlari(
    sinav: 'guv_amyo',
    kurumlar: ['msb', 'osym'],
    anahtar: r'astsubay meslek|msü|astsubay.*(aday|temin)',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    not: 'Astsubay meslek yüksekokullarına giriş MSÜ sınavı ve MSB ilanıyla yapılır; şartlar ilanda açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_uzman_cavus',
    kurumlar: ['msb', 'jandarma', 'sg', 'kkk'],
    anahtar: r'uzman erbaş|sözleşmeli er|uzman çavuş',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    not: 'Dönem, kontenjan, yaş ve öğrenim şartları her temin ilanında açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_tsk_terfi',
    kurumlar: ['msb', 'kkk'],
    anahtar: r'yedek astsubay|muvazzaf.*geçiş|terfi|kurs|sınıf değişikliği',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
  ),
  SinavSartlari(
    sinav: 'guv_korucu',
    kurumlar: ['jandarma', 'icisleri'],
    anahtar: r'korucu',
    basvuruAd: 'Jandarma duyuruları',
    basvuruUrl: 'https://www.jandarma.gov.tr/duyurular',
  ),
  SinavSartlari(
    sinav: 'guv_gumruk',
    kurumlar: ['osym', 'icisleri'],
    anahtar: r'gümrük|muhafaza',
    basvuruAd: 'ÖSYM duyuruları',
    basvuruUrl: 'https://www.osym.gov.tr/',
    not: 'Gümrük muhafaza memuru alımları Ticaret Bakanlığı ilanıyla yapılır; KPSS puanıyla başvurulur.',
  ),
  SinavSartlari(
    sinav: 'guv_infaz',
    kurumlar: ['cte', 'osym'],
    anahtar: r'infaz|koruma memur',
    basvuruAd: 'Ceza ve Tevkifevleri Genel Müdürlüğü duyuruları',
    basvuruUrl: 'https://cte.adalet.gov.tr/Home/TumHaberler/1',
    not: 'İnfaz ve koruma memuru alımlarında sağlık şartları ayrı yönetmelikle belirlenir; yaş, boy-kilo ve KPSS şartları ilanda açıklanır.',
  ),
  SinavSartlari(
    sinav: 'guv_ozel_guvenlik',
    kurumlar: ['egm', 'icisleri'],
    anahtar: r'özel güvenlik',
    basvuruAd: 'EGM Özel Güvenlik Denetleme Başkanlığı',
    basvuruUrl: 'https://www.egm.gov.tr/ozelguvenlik',
    gruplar: [
      SartGrubu('Özel güvenlik görevlisi olmak için', [
        SartMadde('Türkiye Cumhuriyeti vatandaşı olmak', 'ozel_guvenlik', 'm. 10/a'),
        SartMadde('Silahsız görev için en az sekiz yıllık ilköğretim veya ortaokul, silahlı görev için en az lise mezunu olmak', 'ozel_guvenlik', 'm. 10/b'),
        SartMadde('18 yaşını doldurmuş olmak', 'ozel_guvenlik', 'm. 10/c'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış, sayılan suçlardan mahkûm olmamak ve kovuşturma sürmüyor olmak', 'ozel_guvenlik', 'm. 10/d'),
        SartMadde('Görevin yapılmasına engel olabilecek vücut ve akıl hastalığı ile engelli bulunmamak', 'ozel_guvenlik', 'm. 10/f'),
        SartMadde('Özel güvenlik temel eğitimini başarıyla tamamlamış olmak', 'ozel_guvenlik', 'm. 10/g'),
        SartMadde('Güvenlik soruşturması olumlu olmak', 'ozel_guvenlik', 'm. 10/h'),
      ]),
    ],
  ),
  SinavSartlari(
    sinav: 'guv_itfaiye',
    kurumlar: ['osym', 'icisleri'],
    anahtar: r'itfaiye',
    basvuruAd: 'ÖSYM duyuruları',
    basvuruUrl: 'https://www.osym.gov.tr/',
    not: 'İtfaiye eri alımlarını belediyeler kendi ilanlarıyla yapar.',
  ),
  SinavSartlari(
    sinav: 'guv_misyon',
    kurumlar: ['egm', 'jandarma'],
    anahtar: r'misyon|birleşmiş milletler|nato|barış gücü|yurt dışı görev',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
  ),
];
