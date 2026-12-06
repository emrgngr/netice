// MEBİ ve ÖSYM denemeleri: resmî kitapçıkların (MEB'in MEBİ'de yayımladığı LGS
// ve YKS denemeleri, ÖSYM'nin temel soru kitapçıkları) optik formla
// uygulanması için hazır sınav düzenleri.
//
// Sorular uygulamaya kopyalanmaz: telif hakları MEB ve ÖSYM'dedir. Öğretmen
// kitapçığı resmî siteden indirip basar; Netice yalnız formu, okumayı ve
// raporu üstlenir. Soru sayıları resmî kitapçıklardaki gibidir (Aralık 2026).
// Ders ve oturum adları sınavın resmî Türkçe adlarıdır, çevrilmez.
import 'key_import.dart';
import 'models.dart';
import '../l10n/l10n.dart';

/// Resmî kaynak bağlantısı.
class OfficialSource {
  final String label;
  final String url;
  const OfficialSource(this.label, this.url);
}

/// MEB'in ücretsiz bireysel öğrenme platformu.
const mebiUrl = 'https://mebi.eba.gov.tr/';

const mebiSource = OfficialSource('MEBİ', mebiUrl);
const _lgsBooklets = OfficialSource(
  'MEB ÖDSGM',
  'https://odsgm.meb.gov.tr/www/lgs-kapsamindaki-merkezi-sinavin-soru-kitapciklari-ve-cevap-anahtarlari-yayimlandi/icerik/1678',
);
const _yksBooklets = OfficialSource('ÖSYM', 'https://www.osym.gov.tr/SinavGrubu/Menu/323');
const _kpssBooklets = OfficialSource('ÖSYM', 'https://www.osym.gov.tr/SinavGrubu/Menu/344');

/// Kitapçığı yayımlayan kurum.
enum OfficialOrg { meb, osym }

/// Hazır resmî deneme düzeni. 100 soruya kadar klasik form; TYT, KPSS (120)
/// ve tüm AYT (160) tek forma geniş yerleşimle (küçük dairelerle) basılır.
/// TYT ve KPSS için büyük daireli iki form seçeneği de vardır.
class OfficialExam {
  final String id;
  final OfficialOrg org;

  /// Sınavın adı (ör. "TYT"), çevrilmez.
  final String exam;

  /// Formun bölümü (ör. "Sayısal"); tüm sınavsa boş.
  final String part;
  final int choices;
  final int wrongsPerCorrect;

  /// Ders ders soru sayıları, formdaki sırasıyla.
  final List<(String, int)> parts;
  final List<OfficialSource> sources;

  /// Resmî cevap anahtarındaki testlerin soru sayıları, belgedeki sırasıyla.
  /// Her test kendi içinde 1'den numaralanır (TYT: Türkçe 40, Sosyal
  /// Bilimler 20, Temel Matematik 40, Fen Bilimleri 20).
  final List<int> keyTests;

  /// Bu formun kullandığı testler ([keyTests] sırası); boşsa hepsi.
  final List<int> take;

  const OfficialExam({
    required this.id,
    required this.org,
    required this.exam,
    this.part = '',
    required this.choices,
    required this.wrongsPerCorrect,
    required this.parts,
    required this.sources,
    required this.keyTests,
    this.take = const [],
  });

  int get questions => parts.fold(0, (a, p) => a + p.$2);

  /// Kullanılan testlerin sırası.
  List<int> get takenTests => take.isEmpty ? [for (var i = 0; i < keyTests.length; i++) i] : take;

  /// Listede ve sınav adında görünen başlık.
  String get title => part.isEmpty ? exam : '$exam · $part';

  /// Sınavın bölümleri (ders ders).
  List<ExamSection> get sections => ExamSection.fromCounts([for (final p in parts) (p.$1, p.$2, 0.0)]);

  /// Önerilen sınav adı: "TYT · Sayısal – 06.12.2026".
  String suggestedName(DateTime d) => '$title – ${L10n.date(d)}';

  /// Resmî cevap anahtarı belgesinden okunan cevapları (belgedeki tüm testler,
  /// [keyTests] sırasıyla art arda) bu formun sorularına yerleştirir: yalnız
  /// [take] testleri, formdaki sırayla alınır.
  KeyImport fit(KeyImport doc) {
    final offsets = <int>[0];
    for (final n in keyTests) {
      offsets.add(offsets.last + n);
    }
    // Formdaki soru → belgedeki soru (ikisi de 0'dan).
    final map = <int>[
      for (final t in takenTests)
        for (var i = 0; i < keyTests[t]; i++) offsets[t] + i,
    ];
    final keys = <int, List<int?>>{
      for (final e in doc.keys.entries) e.key: [for (final d in map) d < e.value.length ? e.value[d] : null],
    };
    final topics = <int, String>{
      for (var q = 0; q < map.length; q++)
        if (doc.topics[map[q] + 1] != null) q + 1: doc.topics[map[q] + 1]!,
    };
    keys.removeWhere((_, v) => v.every((c) => c == null));
    return KeyImport(keys, topics);
  }
}

/// Tüm hazır resmî denemeler, gösterim sırasıyla.
List<OfficialExam> officialExams() {
  const tytTests = [40, 20, 40, 20];
  const aytTests = [40, 40, 40, 40]; // TDE-Sosyal Bilimler-1, Sosyal Bilimler-2, Matematik, Fen Bilimleri
  const kpssTests = [60, 60]; // Genel Yetenek, Genel Kültür
  const tde = [('Türk Dili ve Edebiyatı', 24), ('Tarih-1', 10), ('Coğrafya-1', 6)];
  const sb2 = [('Tarih-2', 11), ('Coğrafya-2', 11), ('Felsefe Grubu', 12), ('Din Kültürü ve Ahlak Bilgisi', 6)];
  const fen = [('Fizik', 14), ('Kimya', 13), ('Biyoloji', 13)];
  const gy = [('Türkçe', 30), ('Matematik', 30)];
  const gk = [('Tarih', 27), ('Coğrafya', 18), ('Vatandaşlık', 9), ('Güncel Bilgiler', 6)];
  const yks = [mebiSource, _yksBooklets];
  return const [
    OfficialExam(
      id: 'lgs',
      org: OfficialOrg.meb,
      exam: 'LGS',
      choices: 4,
      wrongsPerCorrect: 3,
      parts: [
        ('Türkçe', 20),
        ('T.C. İnkılap Tarihi ve Atatürkçülük', 10),
        ('Din Kültürü ve Ahlak Bilgisi', 10),
        ('Yabancı Dil', 10),
        ('Matematik', 20),
        ('Fen Bilimleri', 20),
      ],
      keyTests: [20, 10, 10, 10, 20, 20],
      sources: [mebiSource, _lgsBooklets],
    ),
    OfficialExam(
      id: 'tyt',
      org: OfficialOrg.osym,
      exam: 'TYT',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [('Türkçe', 40), ('Sosyal Bilimler', 20), ('Temel Matematik', 40), ('Fen Bilimleri', 20)],
      keyTests: tytTests,
      sources: yks,
    ),
    OfficialExam(
      id: 'ayt',
      org: OfficialOrg.osym,
      exam: 'AYT',
      part: 'Tüm testler',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [...tde, ...sb2, ('Matematik', 40), ...fen],
      keyTests: aytTests,
      sources: yks,
    ),
    OfficialExam(
      id: 'ayt_say',
      org: OfficialOrg.osym,
      exam: 'AYT',
      part: 'Sayısal',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [('Matematik', 40), ...fen],
      keyTests: aytTests,
      take: [2, 3],
      sources: yks,
    ),
    OfficialExam(
      id: 'ayt_ea',
      org: OfficialOrg.osym,
      exam: 'AYT',
      part: 'Eşit Ağırlık',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [...tde, ('Matematik', 40)],
      keyTests: aytTests,
      take: [0, 2],
      sources: yks,
    ),
    OfficialExam(
      id: 'ayt_soz',
      org: OfficialOrg.osym,
      exam: 'AYT',
      part: 'Sözel',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [...tde, ...sb2],
      keyTests: aytTests,
      take: [0, 1],
      sources: yks,
    ),
    OfficialExam(
      id: 'ydt',
      org: OfficialOrg.osym,
      exam: 'YDT',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [('Yabancı Dil', 80)],
      keyTests: [80],
      sources: yks,
    ),
    OfficialExam(
      id: 'kpss',
      org: OfficialOrg.osym,
      exam: 'KPSS',
      part: 'Genel Yetenek + Genel Kültür',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [...gy, ...gk],
      keyTests: kpssTests,
      sources: [_kpssBooklets],
    ),
    // Büyük daireli iki form isteyenler için bölünmüş hâller.
    OfficialExam(
      id: 'tyt1',
      org: OfficialOrg.osym,
      exam: 'TYT',
      part: '1. form: Türkçe + Sosyal Bilimler',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [('Türkçe', 40), ('Sosyal Bilimler', 20)],
      keyTests: tytTests,
      take: [0, 1],
      sources: yks,
    ),
    OfficialExam(
      id: 'tyt2',
      org: OfficialOrg.osym,
      exam: 'TYT',
      part: '2. form: Temel Matematik + Fen Bilimleri',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: [('Temel Matematik', 40), ('Fen Bilimleri', 20)],
      keyTests: tytTests,
      take: [2, 3],
      sources: yks,
    ),
    OfficialExam(
      id: 'kpss_gy',
      org: OfficialOrg.osym,
      exam: 'KPSS',
      part: 'Genel Yetenek',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: gy,
      keyTests: kpssTests,
      take: [0],
      sources: [_kpssBooklets],
    ),
    OfficialExam(
      id: 'kpss_gk',
      org: OfficialOrg.osym,
      exam: 'KPSS',
      part: 'Genel Kültür',
      choices: 5,
      wrongsPerCorrect: 4,
      parts: gk,
      keyTests: kpssTests,
      take: [1],
      sources: [_kpssBooklets],
    ),
  ];
}

/// İki forma bölünmüş (büyük daireli) seçenek mi?
bool isSplitForm(OfficialExam e) => e.id == 'tyt1' || e.id == 'tyt2' || e.id == 'kpss_gy' || e.id == 'kpss_gk';

/// MEBİ ve ÖSYM kısayolları Türkiye'deki kurumlar içindir: uygulama Türkçe
/// kullanılıyorsa ya da kurum Türk biçimini seçtiyse görünür.
bool officialSourcesFor(SchoolInfo school) => L10n.code == 'tr' || school.turkishStyle;
