// Soru tarzları: yapay zekâ soruları hangi sınavın tarzında yazsın? Hazır
// tarzlar (MEB, LGS, TYT… PISA, SAT, IB, Gaokao…) ve öğretmenin kendi tarzları
// ("Tarzlarım": tarif + örnek sorular). Sorular hiçbir sınavdan kopyalanmaz;
// yalnız biçim ve düşünme düzeyi örnek alınır.

import '../l10n/l10n.dart';
import 'bank_models.dart';

/// Hazır tarzın bölgesi (listede gruplamak için).
enum StyleRegion {
  general,
  turkey,
  international;

  String get label => switch (this) {
        StyleRegion.general => tr('Genel'),
        StyleRegion.turkey => tr('Türkiye'),
        StyleRegion.international => tr('Uluslararası'),
      };
}

/// Hazır sınav tarzı. [key] sunucudaki addır.
class ExamStyle {
  final String key;
  final String name;
  final StyleRegion region;

  /// Bu sınavda olağan şık sayısı (yoksa null: öğretmenin seçimi kalır).
  final int? choices;
  const ExamStyle(this.key, this.name, this.region, {this.choices});

  /// Sınıf içi (varsayılan) gibi çevrilmesi gereken adlar.
  String get label => switch (key) {
        'classroom' => tr('Sınıf içi sınav (varsayılan)'),
        'meb_written' => tr('MEB yazılı / ortak sınav'),
        'pa' => tr('Polis Akademisi sınavları'),
        'msu' => tr('MSÜ (Askerî okullar)'),
        'university' => tr('Üniversite ara sınav / final'),
        'vocational' => tr('Meslekî eğitim sınavları'),
        'arab_thanawiya' => tr('Arap ülkeleri lise bitirme (Tawjihi / Thanawiya)'),
        'az_dim' => tr('Azerbaycan DİM sınavları'),
        _ => name,
      };
}

const examStyles = <ExamStyle>[
  ExamStyle('classroom', '', StyleRegion.general),
  ExamStyle('university', '', StyleRegion.general),
  ExamStyle('vocational', '', StyleRegion.general),
  ExamStyle('meb_written', '', StyleRegion.turkey),
  ExamStyle('lgs', 'LGS', StyleRegion.turkey, choices: 4),
  ExamStyle('tyt', 'YKS · TYT', StyleRegion.turkey, choices: 5),
  ExamStyle('ayt', 'YKS · AYT', StyleRegion.turkey, choices: 5),
  ExamStyle('kpss', 'KPSS', StyleRegion.turkey, choices: 5),
  ExamStyle('ales', 'ALES', StyleRegion.turkey, choices: 5),
  ExamStyle('yds', 'YDS / YÖKDİL', StyleRegion.turkey, choices: 5),
  ExamStyle('msu', '', StyleRegion.turkey, choices: 5),
  ExamStyle('pa', '', StyleRegion.turkey, choices: 5),
  ExamStyle('pisa', 'PISA', StyleRegion.international),
  ExamStyle('timss', 'TIMSS', StyleRegion.international, choices: 4),
  ExamStyle('pirls', 'PIRLS', StyleRegion.international, choices: 4),
  ExamStyle('sat', 'SAT', StyleRegion.international, choices: 4),
  ExamStyle('act', 'ACT', StyleRegion.international, choices: 4),
  ExamStyle('ap', 'AP (Advanced Placement)', StyleRegion.international, choices: 4),
  ExamStyle('ib', 'IB Diploma', StyleRegion.international),
  ExamStyle('igcse', 'Cambridge IGCSE / O Level', StyleRegion.international, choices: 4),
  ExamStyle('alevel', 'A-Level', StyleRegion.international, choices: 4),
  ExamStyle('gcse', 'GCSE', StyleRegion.international, choices: 4),
  ExamStyle('abitur', 'Abitur', StyleRegion.international),
  ExamStyle('bac', 'Baccalauréat', StyleRegion.international),
  ExamStyle('maturita', 'Maturità', StyleRegion.international),
  ExamStyle('selectividad', 'PAU / Selectividad', StyleRegion.international, choices: 4),
  ExamStyle('enem', 'ENEM', StyleRegion.international, choices: 5),
  ExamStyle('gaokao', '高考 Gaokao', StyleRegion.international, choices: 4),
  ExamStyle('suneung', '수능 CSAT (Suneung)', StyleRegion.international, choices: 5),
  ExamStyle('kyotsu', '共通テスト Kyōtsū Tesuto', StyleRegion.international, choices: 4),
  ExamStyle('jee', 'JEE', StyleRegion.international, choices: 4),
  ExamStyle('neet', 'NEET', StyleRegion.international, choices: 4),
  ExamStyle('cbse', 'CBSE Board', StyleRegion.international, choices: 4),
  ExamStyle('utbk', 'UTBK-SNBT', StyleRegion.international, choices: 5),
  ExamStyle('ege', 'ЕГЭ (EGE)', StyleRegion.international, choices: 4),
  ExamStyle('az_dim', '', StyleRegion.international, choices: 5),
  ExamStyle('arab_thanawiya', '', StyleRegion.international, choices: 4),
  ExamStyle('gre', 'GRE', StyleRegion.international, choices: 5),
  ExamStyle('gmat', 'GMAT', StyleRegion.international, choices: 5),
  ExamStyle('ielts', 'IELTS / TOEFL', StyleRegion.international, choices: 4),
];

ExamStyle examStyleOf(String key) => examStyles.firstWhere((s) => s.key == key, orElse: () => examStyles.first);

/// Arayüz diline göre önce gösterilecek tarzlar.
List<String> suggestedStyles(String lang) => switch (lang) {
      'tr' => ['meb_written', 'lgs', 'tyt', 'ayt', 'kpss'],
      'az' => ['az_dim'],
      'de' => ['abitur'],
      'fr' => ['bac'],
      'it' => ['maturita'],
      'es' => ['selectividad'],
      'pt' => ['enem'],
      'zh' => ['gaokao'],
      'ko' => ['suneung'],
      'ja' => ['kyotsu'],
      'hi' => ['cbse', 'jee', 'neet'],
      'id' => ['utbk'],
      'ru' => ['ege'],
      'ar' => ['arab_thanawiya'],
      _ => ['sat', 'gcse', 'igcse', 'ib'],
    };

/// Biçim ekleri (sunucudaki adlar).
const styleFormats = ['premise', 'context', 'data', 'passage', 'negative', 'assertion', 'multi_step', 'misconception', 'real_life'];

String styleFormatLabel(String f) => switch (f) {
      'premise' => tr('Öncüllü (I, II, III)'),
      'context' => tr('Senaryolu / bağlamlı'),
      'data' => tr('Tablo ve grafik yorumlama'),
      'passage' => tr('Paragraf / metne dayalı'),
      'negative' => tr('Olumsuz kök (DEĞİLDİR)'),
      'assertion' => tr('Önerme–sebep'),
      'multi_step' => tr('Çok adımlı problem'),
      'misconception' => tr('Kavram yanılgısı çeldiricileri'),
      'real_life' => tr('Günlük hayat'),
      _ => f,
    };

/// Öğretmenin kendi soru tarzı: tarif ve örnek sorular.
class MyStyle {
  final String id;
  final String name;
  final String description;

  /// Örnek sorular (yapıştırılan metin). Yalnız tarz örneğidir, kopyalanmaz.
  final String examples;
  final int? choices;
  final List<String> formats;
  final bool figures;
  final DateTime created;

  const MyStyle({
    required this.id,
    this.name = '',
    this.description = '',
    this.examples = '',
    this.choices,
    this.formats = const [],
    this.figures = false,
    required this.created,
  });

  String get label => name.trim().isNotEmpty ? name.trim() : tr('Adsız tarz');

  MyStyle copyWith({String? name, String? description, String? examples, int? choices, List<String>? formats, bool? figures}) => MyStyle(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        examples: examples ?? this.examples,
        choices: choices ?? this.choices,
        formats: formats ?? this.formats,
        figures: figures ?? this.figures,
        created: created,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        if (name.isNotEmpty) 'name': name,
        if (description.isNotEmpty) 'description': description,
        if (examples.isNotEmpty) 'examples': examples,
        if (choices != null) 'choices': choices,
        if (formats.isNotEmpty) 'formats': formats,
        if (figures) 'figures': true,
        'created': created.toIso8601String(),
      };

  factory MyStyle.fromJson(Map<String, dynamic> j) => MyStyle(
        id: j['id'] as String,
        name: j['name'] as String? ?? '',
        description: j['description'] as String? ?? '',
        examples: j['examples'] as String? ?? '',
        choices: (j['choices'] as num?)?.toInt(),
        formats: (j['formats'] as List?)?.cast<String>() ?? const [],
        figures: j['figures'] == true,
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Bir üretimde kullanılan tarz ve odak ayarları.
class QuestionStyle {
  /// Hazır tarzın anahtarı ([myStyle] verilmişse yok sayılır).
  final String style;
  final MyStyle? myStyle;
  final Set<String> formats;
  final Set<CognitiveLevel> cognitive;

  /// "Hangi konudan sorulsun?" serbest metni.
  final String focus;

  /// Notun yalnız bu bölümlerinden (başlıklar).
  final List<String> sections;

  /// Şekil, grafik, tablo çizilsin mi?
  final bool figures;

  const QuestionStyle({
    this.style = 'classroom',
    this.myStyle,
    this.formats = const {},
    this.cognitive = const {},
    this.focus = '',
    this.sections = const [],
    this.figures = false,
  });

  bool get isDefault => style == 'classroom' && myStyle == null && formats.isEmpty && cognitive.isEmpty && focus.isEmpty && sections.isEmpty && !figures;

  String get label => myStyle?.label ?? examStyleOf(style).label;

  Map<String, dynamic> toRequest() => {
        'style': style,
        if (formats.isNotEmpty) 'formats': [for (final f in styleFormats) if (formats.contains(f)) f],
        if (cognitive.isNotEmpty) 'cognitive': [for (final c in CognitiveLevel.values) if (cognitive.contains(c)) c.name],
        if (myStyle != null) 'custom_style': {'name': myStyle!.name, 'description': myStyle!.description, 'examples': myStyle!.examples},
        if (focus.trim().isNotEmpty) 'focus': focus.trim(),
        if (sections.isNotEmpty) 'sections': sections,
        if (figures) 'figures': true,
      };
}
