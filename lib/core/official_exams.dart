// MEBİ ve ÖSYM denemeleri: resmî kitapçıkların (MEB'in MEBİ'de yayımladığı LGS
// ve YKS denemeleri, ÖSYM'nin temel soru kitapçıkları) optik formla
// uygulanması için hazır sınav düzenleri.
//
// Sorular uygulamaya kopyalanmaz: telif hakları MEB ve ÖSYM'dedir. Öğretmen
// kitapçığı resmî siteden indirip basar; Netice yalnız formu, okumayı ve
// raporu üstlenir. Soru sayıları resmî kitapçıklardaki gibidir (Aralık 2026).
// Ders ve oturum adları sınavın resmî Türkçe adlarıdır, çevrilmez.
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

/// Hazır resmî deneme düzeni. Bir A4 optik form en fazla 100 soru alır;
/// TYT ve KPSS gibi daha uzun sınavlar iki forma bölünür.
class OfficialExam {
  final String id;
  final OfficialOrg org;

  /// Sınavın adı (ör. "TYT"), çevrilmez.
  final String exam;

  /// Formun bölümü (ör. "1. form: Türkçe + Sosyal Bilimler"); tek formsa boş.
  final String part;
  final int choices;
  final int wrongsPerCorrect;
  final List<(String, int)> parts;
  final List<OfficialSource> sources;

  const OfficialExam({
    required this.id,
    required this.org,
    required this.exam,
    this.part = '',
    required this.choices,
    required this.wrongsPerCorrect,
    required this.parts,
    required this.sources,
  });

  int get questions => parts.fold(0, (a, p) => a + p.$2);

  /// Listede ve sınav adında görünen başlık.
  String get title => part.isEmpty ? exam : '$exam · $part';

  /// Sınavın bölümleri (ders ders).
  List<ExamSection> get sections => ExamSection.fromCounts([for (final p in parts) (p.$1, p.$2, 0.0)]);

  /// Önerilen sınav adı: "TYT · Sayısal – 06.12.2026".
  String suggestedName(DateTime d) => '$title – ${L10n.date(d)}';
}

/// Tüm hazır resmî denemeler, gösterim sırasıyla.
List<OfficialExam> officialExams() => [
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
        sources: const [mebiSource, _lgsBooklets],
      ),
      OfficialExam(
        id: 'tyt1',
        org: OfficialOrg.osym,
        exam: 'TYT',
        part: '1. form: Türkçe + Sosyal Bilimler',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Türkçe', 40), ('Sosyal Bilimler', 20)],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'tyt2',
        org: OfficialOrg.osym,
        exam: 'TYT',
        part: '2. form: Temel Matematik + Fen Bilimleri',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Temel Matematik', 40), ('Fen Bilimleri', 20)],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'ayt_say',
        org: OfficialOrg.osym,
        exam: 'AYT',
        part: 'Sayısal',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Matematik', 40), ('Fizik', 14), ('Kimya', 13), ('Biyoloji', 13)],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'ayt_ea',
        org: OfficialOrg.osym,
        exam: 'AYT',
        part: 'Eşit Ağırlık',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Matematik', 40), ('Türk Dili ve Edebiyatı', 24), ('Tarih-1', 10), ('Coğrafya-1', 6)],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'ayt_soz',
        org: OfficialOrg.osym,
        exam: 'AYT',
        part: 'Sözel',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [
          ('Türk Dili ve Edebiyatı', 24),
          ('Tarih-1', 10),
          ('Coğrafya-1', 6),
          ('Tarih-2', 11),
          ('Coğrafya-2', 11),
          ('Felsefe Grubu', 12),
          ('Din Kültürü ve Ahlak Bilgisi', 6),
        ],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'ydt',
        org: OfficialOrg.osym,
        exam: 'YDT',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Yabancı Dil', 80)],
        sources: const [mebiSource, _yksBooklets],
      ),
      OfficialExam(
        id: 'kpss_gy',
        org: OfficialOrg.osym,
        exam: 'KPSS',
        part: 'Genel Yetenek',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Türkçe', 30), ('Matematik', 30)],
        sources: const [_kpssBooklets],
      ),
      OfficialExam(
        id: 'kpss_gk',
        org: OfficialOrg.osym,
        exam: 'KPSS',
        part: 'Genel Kültür',
        choices: 5,
        wrongsPerCorrect: 4,
        parts: [('Tarih', 27), ('Coğrafya', 18), ('Vatandaşlık', 9), ('Güncel Bilgiler', 6)],
        sources: const [_kpssBooklets],
      ),
    ];

/// MEBİ ve ÖSYM kısayolları Türkiye'deki kurumlar içindir: uygulama Türkçe
/// kullanılıyorsa ya da kurum Türk biçimini seçtiyse görünür.
bool officialSourcesFor(SchoolInfo school) => L10n.code == 'tr' || school.turkishStyle;
