/// Netice Sınav içerik modelleri. İçerik uygulamayla gelir (internetsiz
/// çalışır); yeni içerik paketleri sonraki sürümlerde eklenir.
library;

/// Bir sınav (KPSS GY-GK, YDS, ALES...).
class Exam {
  final String id;
  final String name;
  final String group; // Kamu, Dil, Lisansüstü, Üniversite, Lise, Sürücü, Sağlık, Güvenlik
  final String detail;
  final int questionCount;
  final int minutes;

  /// Sınavın genellikle yapıldığı ay (1–12). Gerçek tarihi kullanıcı girer;
  /// girmezse bu aya göre tahmini geri sayım gösterilir.
  final int usualMonth;
  final List<String> subjectIds;

  /// Sınavın ülkesi: 'tr' Türkiye (ÖSYM/MEB), 'intl' uluslararası (IELTS, TOEFL,
  /// Goethe...), diğerleri ülke kodu ('us', 'de', 'cn'...). Sınav listesinde
  /// "Ulusal sınavlar" seçilen arayüz dilinin ülkelerine göre kurulur.
  final String region;

  /// Bu sınavın öne çıkacağı arayüz dilleri (ör. Goethe → 'de', TOEIC → 'en', 'ja', 'ko').
  final List<String> langs;

  const Exam({
    required this.id,
    required this.name,
    required this.group,
    required this.detail,
    required this.questionCount,
    required this.minutes,
    required this.usualMonth,
    this.subjectIds = const [],
    this.region = 'tr',
    this.langs = const [],
  });

  bool get hasContent => subjectIds.isNotEmpty;

  bool get international => region == 'intl';

  /// Hazırlık girişi (güvenlik/askerî ve Türkiye dışındaki sınavlar): soru sayısı ve
  /// süre resmî değil, uygulamanın deneme boyutu (resmî biçim kılavuzdan kontrol edilir).
  bool get prep => group == 'Güvenlik' || region != 'tr';
}

/// Ders (Tarih, Coğrafya, Grammar...).
class Subject {
  final String id;
  final String name;
  final int color; // vurgu rengi (ARGB)
  final List<Topic> topics;
  const Subject({required this.id, required this.name, required this.color, required this.topics});
}

/// Konu: kısa özet + "Sınavda çıkar" kutuları + hap bilgiler + sorular.
class Topic {
  final String id;
  final String title;
  final int minutes; // okuma süresi
  final List<SummaryPart> summary;
  final List<String> mustKnow; // "Sınavda çıkar"
  final List<Hap> haps;
  final List<Question> questions;

  /// Konunun dayanağı (ör. "5237 sayılı Türk Ceza Kanunu", "TDK Yazım Kılavuzu").
  /// Kendi dayanağı olmayan sorularda bu gösterilir.
  final String? source;
  const Topic({
    required this.id,
    required this.title,
    required this.minutes,
    required this.summary,
    required this.mustKnow,
    required this.haps,
    required this.questions,
    this.source,
  });
}

class SummaryPart {
  final String heading;
  final String body;
  const SummaryPart(this.heading, this.body);
}

/// Hap bilgi kartı: ön yüz soru/ipucu, arka yüz cevap.
class Hap {
  final String id;
  final String front;
  final String back;
  final bool hot; // sınavda sık çıkar
  const Hap(this.id, this.front, this.back, {this.hot = false});

  /// Resmî metinden alınmış madde kartı (tool/mevzuat/madde_hap.py, kimlik hm_*).
  bool get madde => id.startsWith('hm_');
}

class Question {
  final String id;
  final String text;
  final List<String> options;
  final int answer;
  final String explanation;
  final int level; // 1 kolay, 2 orta, 3 zor

  /// Sorunun kendi dayanağı (ör. "Anayasa m. 104", "Hesaplanarak doğrulandı").
  /// Yoksa konunun dayanağı gösterilir (bkz. Content.sourceOf).
  final String? source;
  const Question(this.id, this.text, this.options, this.answer, this.explanation, {this.level = 2, this.source});
}
