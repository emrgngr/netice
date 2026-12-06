// Soru bankası, konu notları (hap bilgi) ve kitapçık veri modelleri.
//
// Bütün içerik cihazda durur; görseller ayrı dosyalarda, burada yalnız
// kimlikleri tutulur (bkz. BankStore).

import 'dart:math' as math;

import '../core/models.dart';
import '../l10n/l10n.dart';
import 'note_refs.dart';
export 'note_refs.dart';

/// Sorunun zorluk derecesi.
enum Difficulty {
  easy,
  medium,
  hard;

  String get label => switch (this) {
        Difficulty.easy => tr('Kolay'),
        Difficulty.medium => tr('Orta'),
        Difficulty.hard => tr('Zor'),
      };

  /// Gerçek doğru oranından (p) zorluk: p ≥ 0,70 kolay, p < 0,40 zor.
  static Difficulty fromP(double p) => p >= 0.70 ? Difficulty.easy : (p < 0.40 ? Difficulty.hard : Difficulty.medium);

  static Difficulty parse(String? s) {
    final t = (s ?? '').trim().toLowerCase();
    if (t.isEmpty) return Difficulty.medium;
    if (t.startsWith('k') || t.startsWith('e') || t == '1' || t.startsWith('leicht') || t.startsWith('f')) {
      return Difficulty.easy;
    }
    if (t.startsWith('z') || t.startsWith('h') || t.startsWith('d') || t == '3' || t.startsWith('sch') || t.startsWith('ç')) {
      return Difficulty.hard;
    }
    return Difficulty.medium;
  }
}

/// Soru türü.
enum QuestionType {
  /// Çoktan seçmeli (optik formla okunur).
  multiple,

  /// Doğru / yanlış (formda A = Doğru, B = Yanlış).
  trueFalse,

  /// Boşluk doldurma (öğretmen puanlar).
  fill,

  /// Klasik / açık uçlu (öğretmen puanlar).
  open,

  /// Eşleştirme: soldaki her madde sağdaki seçeneklerden biriyle eşleşir;
  /// her madde optik formda ayrı bir satırdır.
  matching,

  /// Doğru / yanlış tablosu: birkaç ifade, her biri formda ayrı satır (A = D, B = Y).
  trueFalseTable,

  /// Kelime havuzlu boşluk doldurma: her cümledeki boşluk havuzdaki bir
  /// sözcükle doldurulur; her cümle formda ayrı satırdır.
  wordBank,

  /// Sıralama: olaylar / adımlar doğru sıraya konur; şıklar (I–III–II…)
  /// kitapçıkta otomatik üretilir.
  ordering;

  String get label => switch (this) {
        QuestionType.multiple => tr('Çoktan seçmeli'),
        QuestionType.trueFalse => tr('Doğru / Yanlış'),
        QuestionType.fill => tr('Boşluk doldurma'),
        QuestionType.open => tr('Klasik (açık uçlu)'),
        QuestionType.matching => tr('Eşleştirme'),
        QuestionType.trueFalseTable => tr('Doğru / Yanlış tablosu'),
        QuestionType.wordBank => tr('Kelime havuzlu boşluk'),
        QuestionType.ordering => tr('Sıralama'),
      };

  /// Türün kısa açıklaması ve kullanıldığı sınavlar.
  String get hint => switch (this) {
        QuestionType.multiple => tr('Tek doğru cevaplı test sorusu. Öncül (I, II, III) de eklenebilir.'),
        QuestionType.trueFalse => tr('Tek ifade; öğrenci Doğru ya da Yanlış işaretler.'),
        QuestionType.fill => tr('Öğrenci boşluğa yazar; öğretmen puanlar.'),
        QuestionType.open => tr('Kısa ya da uzun yazılı cevap; öğretmen puanlar.'),
        QuestionType.matching =>
          tr('Maddeleri seçeneklerle eşleştirme. TIMSS, İngiltere KS2 ve MEB yazılılarında yaygın. Her madde optik formda ayrı satır.'),
        QuestionType.trueFalseTable =>
          tr('Birkaç ifade için Doğru / Yanlış. TIMSS ve PISA\'daki karmaşık çoktan seçmeli ve ABD\'deki eşleştirme tablosu biçimi.'),
        QuestionType.wordBank =>
          tr('Cümlelerdeki boşluklar sözcük havuzundan doldurulur. Dil sınavlarında (Cambridge, KS2) yaygın. Her cümle ayrı satır.'),
        QuestionType.ordering =>
          tr('Olayları ya da adımları sıraya koyma. PIRLS okuma ve LGS sorularında yaygın. Şıklar otomatik üretilir.'),
      };

  /// Optik formda okunabilir mi?
  bool get optical => this != QuestionType.fill && this != QuestionType.open;

  /// Kitapçıkta birden çok optik satıra açılan türler.
  bool get grouped => this == QuestionType.matching || this == QuestionType.trueFalseTable || this == QuestionType.wordBank;

  /// Madde listesi olan türler.
  bool get hasItems => grouped || this == QuestionType.ordering;
}

/// Sorunun ölçtüğü düşünme düzeyi (yenilenmiş Bloom sınıflaması).
/// Belirtke tablosu ve dengeli kitapçık seçiminde kullanılır.
enum CognitiveLevel {
  none,
  remember,
  understand,
  apply,
  analyze,
  evaluate,
  create;

  String get label => switch (this) {
        CognitiveLevel.none => tr('Belirtilmemiş'),
        CognitiveLevel.remember => tr('Hatırlama'),
        CognitiveLevel.understand => tr('Anlama'),
        CognitiveLevel.apply => tr('Uygulama'),
        CognitiveLevel.analyze => tr('Analiz'),
        CognitiveLevel.evaluate => tr('Değerlendirme'),
        CognitiveLevel.create => tr('Yaratma'),
      };

  /// Kısa açıklama (soru düzenleyicide yardım).
  String get hint => switch (this) {
        CognitiveLevel.none => '',
        CognitiveLevel.remember => tr('Bilgiyi tanıma, hatırlama, tanımlama'),
        CognitiveLevel.understand => tr('Açıklama, örnek verme, yorumlama, sınıflama'),
        CognitiveLevel.apply => tr('Bilgiyi yeni bir durumda kullanma, problem çözme'),
        CognitiveLevel.analyze => tr('Parçalara ayırma, ilişki kurma, karşılaştırma'),
        CognitiveLevel.evaluate => tr('Ölçüte göre yargılama, gerekçelendirme'),
        CognitiveLevel.create => tr('Yeni bir ürün, plan ya da çözüm ortaya koyma'),
      };

  /// Üst düzey düşünme (analiz ve üstü).
  bool get higher => index >= CognitiveLevel.analyze.index;

  /// Belirtke tablosunun sütunları (belirtilmemiş hariç).
  static List<CognitiveLevel> get levels => values.where((l) => l != none).toList();

  /// Excel / metin içinden düzey: "hatırlama", "remember", "1"…
  static CognitiveLevel parse(String? s) {
    final t = (s ?? '').trim().toLowerCase();
    if (t.isEmpty) return none;
    final n = int.tryParse(t);
    if (n != null) return n >= 1 && n <= 6 ? values[n] : none;
    for (final l in levels) {
      if (l.name == t || l.label.toLowerCase() == t) return l;
    }
    const pre = {
      'hat': remember, 'bil': remember, 'rem': remember, 'kno': remember,
      'anl': understand, 'kav': understand, 'und': understand, 'com': understand,
      'uyg': apply, 'app': apply,
      'ana': analyze, 'çöz': analyze,
      'değ': evaluate, 'deg': evaluate, 'eva': evaluate,
      'yar': create, 'sen': create, 'cre': create, 'syn': create,
    };
    for (final e in pre.entries) {
      if (t.startsWith(e.key)) return e.value;
    }
    return none;
  }
}

String _letter(int i) => String.fromCharCode(65 + i);

/// Öncül / sıralama maddesinin etiketi: I, II, III (çocukta 1, 2, 3).
String itemLabel(int i, {bool kids = false}) => kids ? '${i + 1}' : romanNumeral(i + 1);

/// 1 → I, 4 → IV… (öncül ve sıralama etiketleri).
String romanNumeral(int n) {
  const v = [10, 9, 5, 4, 1];
  const r = ['X', 'IX', 'V', 'IV', 'I'];
  final b = StringBuffer();
  for (var i = 0; i < v.length; i++) {
    while (n >= v[i]) {
      b.write(r[i]);
      n -= v[i];
    }
  }
  return b.toString();
}

/// Bankadaki bir soru.
class BankQuestion {
  final String id;

  /// Ders (Fizik, Matematik…), düzey (9, 10, "TYT"…), konu ve kazanım.
  final String subject;
  final String grade;
  final String topic;
  final String outcome;
  final Difficulty difficulty;
  final QuestionType type;

  /// Ölçtüğü düşünme düzeyi (belirtke tablosu için).
  final CognitiveLevel cognitive;

  /// Çoktan seçmelide her yanlış şıkkın yakaladığı kavram yanılgısı
  /// (şık sırasıyla; doğru şıkta ve yanılgı yazılmamışsa boş).
  final List<String> misconceptions;

  /// Soru kökü (yazılı soru). Görselli sorularda boş olabilir.
  final String text;

  /// Şık metinleri. Şıklar görselin içindeyse boş, sayısı [choiceCount].
  final List<String> choices;

  /// Şık sayısı (çoktan seçmelide 2–5; doğru/yanlışta 2).
  final int choiceCount;

  /// Doğru şık(lar), 0 = A. Doğru/yanlışta 0 = Doğru, 1 = Yanlış.
  final Set<int> correct;

  /// Klasik ve boşluk doldurma için beklenen cevap / cevap anahtarı.
  final String answerText;

  /// Sorunun görseli (PDF'ten ya da fotoğraftan kesilmiş). null = yok.
  final String? imageId;

  /// Çözüm açıklaması ve görseli.
  final String solution;
  final String? solutionImageId;

  /// Serbest etiketler (ör. "LGS", "çıkmış soru").
  final List<String> tags;

  /// Kaynak notu (ör. "Kendi notlarım, s. 12").
  final String source;

  /// Sorunun üretildiği kütüphane notu (yoksa null).
  final String? noteId;

  /// Notta sorunun dayandığı bölüm başlığı (ör. "2. Newton'un Yasaları").
  final String sourceSection;

  /// Notta sorunun dayandığı cümle(ler), nottan aynen alıntı.
  final String sourceQuote;

  /// Soru notun bir görselinden (sayfa, fotoğraf) üretildiyse görselin
  /// sırası (1'den başlar); 0 = metinden.
  final int sourceImage;

  /// Önerilen puan (kitapçıkta değiştirilebilir).
  final double points;

  /// Klasik sorularda kâğıtta bırakılacak cevap satırı sayısı.
  final int answerLines;

  /// Madde listesi: eşleştirmede sol sütun, tabloda ifadeler, kelime
  /// havuzunda cümleler, sıralamada doğru sıradaki adımlar. Çoktan seçmelide
  /// öncüller (I, II, III).
  final List<String> items;

  /// Her maddenin doğru seçeneği (eşleştirme/havuz: 0 = A; tablo: 0 = D, 1 = Y).
  final List<int> itemKeys;

  /// Kitapçıkta bir grup sorudan türetilmiş madde ise grubun kendisi.
  /// (Kaydedilmez.)
  final BankQuestion? parent;

  /// Bağlı olduğu okuma parçası (metin, grafik, tablo); aynı parçaya bağlı
  /// sorular kitapçıkta parçanın altında birlikte basılır.
  final String? passageId;

  /// Görselli şıklar: [i]. şıkkın görseli (yoksa null). [choices] ile aynı sırada.
  final List<String?> choiceImages;

  /// Birden çok doğru şık işaretlenir (öğrenci doğruların hepsini işaretlemeli).
  final bool multiSelect;

  final bool favorite;

  /// Kullanıcının klasörü (null: klasörsüz).
  final String? folderId;
  final DateTime created;
  final DateTime updated;

  const BankQuestion({
    required this.id,
    this.subject = '',
    this.grade = '',
    this.topic = '',
    this.outcome = '',
    this.difficulty = Difficulty.medium,
    this.type = QuestionType.multiple,
    this.cognitive = CognitiveLevel.none,
    this.misconceptions = const [],
    this.text = '',
    this.choices = const [],
    this.choiceCount = 5,
    this.correct = const {},
    this.answerText = '',
    this.imageId,
    this.solution = '',
    this.solutionImageId,
    this.tags = const [],
    this.source = '',
    this.noteId,
    this.sourceSection = '',
    this.sourceQuote = '',
    this.sourceImage = 0,
    this.points = 1,
    this.answerLines = 4,
    this.items = const [],
    this.itemKeys = const [],
    this.parent,
    this.passageId,
    this.choiceImages = const [],
    this.multiSelect = false,
    this.favorite = false,
    this.folderId,
    required this.created,
    required this.updated,
  });

  /// [i]. şıkkın görseli (yoksa null).
  String? choiceImage(int i) => i >= 0 && i < choiceImages.length ? choiceImages[i] : null;

  bool get hasChoiceImages => choiceImages.any((c) => c != null);

  /// Şık sayısı (yazılı şıklar varsa onların sayısı).
  int get optionCount => type == QuestionType.trueFalse || type == QuestionType.trueFalseTable
      ? 2
      : (choices.isNotEmpty ? choices.length : (hasChoiceImages ? choiceImages.length : choiceCount));

  /// Sıralama sorusunda kitapçıkta üretilecek şık sayısı (adım sayısının
  /// izin verdiği kadar).
  int get orderingChoices {
    var f = 1;
    for (var i = 2; i <= items.length; i++) {
      f *= i;
    }
    return math.min(choiceCount.clamp(2, 5), f);
  }

  /// Optik formda kaç satır tutar?
  int get opticalRows => type.grouped ? items.length : (type.optical ? 1 : 0);

  bool get hasImage => imageId != null;

  /// Kaynak bilgisi var mı (cevap anahtarında gösterilebilir mi)?
  bool get hasSourceInfo =>
      source.trim().isNotEmpty || sourceSection.trim().isNotEmpty || sourceQuote.trim().isNotEmpty || sourceImage > 0;

  /// Cevap anahtarında basılacak kaynak metni ([detail] ne kadar ayrıntı).
  /// Bilgi yoksa boş döner.
  String sourceLabel(KeySource detail) {
    if (detail == KeySource.off) return '';
    final parts = <String>[
      if (source.trim().isNotEmpty) source.trim(),
      if (detail.index >= KeySource.section.index && sourceSection.trim().isNotEmpty && sourceSection.trim() != source.trim())
        sourceSection.trim(),
      if (detail.index >= KeySource.section.index && sourceImage > 0) tr('{0}. görsel', [sourceImage]),
    ];
    var out = parts.join(' › ');
    final quote = sourceQuote.trim();
    if (detail == KeySource.quote && quote.isNotEmpty) {
      out = out.isEmpty ? '“$quote”' : '$out: “$quote”';
    }
    return out;
  }

  bool get hasSolution => solution.trim().isNotEmpty || solutionImageId != null;

  /// Şıklar yazıyla verilmiş mi (karıştırılabilir mi)?
  /// (Şıklar görselin içindeyse karıştırılamaz.)
  bool get shufflableChoices => type == QuestionType.multiple && parent == null && (choices.length >= 2 || choiceImages.length >= 2);

  /// Konu yoksa kazanım, o da yoksa ders: analizde kullanılan başlık.
  String get topicLabel => topic.trim().isNotEmpty ? topic.trim() : (outcome.trim().isNotEmpty ? outcome.trim() : subject.trim());

  /// [choice]. şıkkın kavram yanılgısı (yoksa boş).
  String misconceptionOf(int choice) =>
      choice >= 0 && choice < misconceptions.length && !correct.contains(choice) ? misconceptions[choice].trim() : '';

  /// Kısa cevap gösterimi: "C", "Doğru", "A/C" ya da cevap metni.
  String get answerLabel => switch (type) {
        QuestionType.trueFalse => correct.contains(1) ? tr('Yanlış') : tr('Doğru'),
        QuestionType.multiple => correct.isEmpty ? '–' : (correct.toList()..sort()).map(_letter).join('/'),
        QuestionType.matching || QuestionType.wordBank => [
            for (var i = 0; i < items.length; i++) '${i + 1}-${i < itemKeys.length && itemKeys[i] >= 0 ? _letter(itemKeys[i]) : '?'}'
          ].join(' '),
        QuestionType.trueFalseTable => [
            for (var i = 0; i < items.length; i++)
              '${i + 1}-${i < itemKeys.length && itemKeys[i] == 1 ? tr('Y') : tr('D')}'
          ].join(' '),
        QuestionType.ordering => [for (var i = 1; i <= items.length; i++) '$i'].join('-'),
        _ => answerText.trim().isEmpty ? '–' : answerText.trim(),
      };

  /// Bütün alanları içinde arama için tek satır.
  String get searchText =>
      [subject, grade, topic, outcome, text, ...choices, ...items, answerText, solution, ...tags, source, sourceSection, sourceQuote]
          .join(' ')
          .toLowerCase();

  /// Bu soru kullanılabilir durumda mı (çoktan seçmelide cevap seçilmiş mi)?
  bool get complete => switch (type) {
        QuestionType.multiple || QuestionType.trueFalse => correct.isNotEmpty && (text.trim().isNotEmpty || imageId != null),
        QuestionType.matching || QuestionType.wordBank => items.where((t) => t.trim().isNotEmpty).length >= 2 &&
            choices.where((t) => t.trim().isNotEmpty).length >= 2 &&
            itemKeys.length == items.length &&
            itemKeys.every((k) => k >= 0 && k < choices.length),
        QuestionType.trueFalseTable => items.where((t) => t.trim().isNotEmpty).length >= 2 &&
            itemKeys.length == items.length &&
            itemKeys.every((k) => k == 0 || k == 1),
        QuestionType.ordering => items.where((t) => t.trim().isNotEmpty).length >= 3,
        _ => text.trim().isNotEmpty || imageId != null,
      };

  /// Kitapçıkta optik satırlara açılmış hali: grup türlerinde her madde ayrı
  /// bir soru, sıralamada şıkları üretilmiş tek soru; diğerleri kendisi.
  /// [kids]: sıralama etiketleri I, II, III yerine 1, 2, 3.
  List<BankQuestion> expanded({bool kids = false}) {
    if (type.grouped) {
      final n = items.length;
      return [
        for (var i = 0; i < n; i++)
          BankQuestion(
            id: '$id#${i + 1}',
            subject: subject,
            grade: grade,
            topic: topic,
            outcome: outcome,
            difficulty: difficulty,
            type: type == QuestionType.trueFalseTable ? QuestionType.trueFalse : QuestionType.multiple,
            text: items[i],
            choices: type == QuestionType.trueFalseTable ? const [] : choices,
            choiceCount: type == QuestionType.trueFalseTable ? 2 : choices.length,
            correct: {if (i < itemKeys.length && itemKeys[i] >= 0) itemKeys[i]},
            points: points,
            parent: this,
            passageId: passageId,
            created: created,
            updated: updated,
          ),
      ];
    }
    if (type == QuestionType.ordering) {
      final steps = [for (final t in items) if (t.trim().isNotEmpty) t.trim()];
      final n = steps.length;
      final rnd = math.Random(id.hashCode);
      // Adımlar karışık basılır ve I, II, III… diye adlandırılır.
      var shown = List.generate(n, (i) => i);
      for (var t = 0; t < 10 && shown.asMap().entries.every((e) => e.key == e.value); t++) {
        shown.shuffle(rnd);
      }
      // Doğru dizi: doğru sıradaki adımların basılı etiketleri.
      List<int> labelsOf(List<int> order) => [for (final step in order) shown.indexOf(step)];
      final right = labelsOf(List.generate(n, (i) => i));
      final options = <String>{right.join(',')};
      final want = orderingChoices.clamp(2, 5);
      var guard = 0;
      while (options.length < want && guard++ < 500) {
        // Çeldiriciler: doğru diziden bir-iki yer değiştirmeyle (inandırıcı).
        final c = [...right];
        final swaps = 1 + rnd.nextInt(2);
        for (var k = 0; k < swaps; k++) {
          final a = rnd.nextInt(n), b = rnd.nextInt(n);
          final t = c[a];
          c[a] = c[b];
          c[b] = t;
        }
        options.add(c.join(','));
      }
      final list = options.toList()..shuffle(rnd);
      String fmt(String o) => o.split(',').map((x) => itemLabel(int.parse(x), kids: kids)).join(' – ');
      return [
        BankQuestion(
          id: id,
          subject: subject,
          grade: grade,
          topic: topic,
          outcome: outcome,
          difficulty: difficulty,
          type: QuestionType.multiple,
          text: text,
          imageId: imageId,
          items: [for (final s in shown) steps[s]],
          choices: [for (final o in list) fmt(o)],
          choiceCount: list.length,
          correct: {list.indexOf(right.join(','))},
          solution: solution,
          solutionImageId: solutionImageId,
          points: points,
          parent: this,
          passageId: passageId,
          created: created,
          updated: updated,
        ),
      ];
    }
    return [this];
  }

  BankQuestion copyWith({
    String? subject,
    String? grade,
    String? topic,
    String? outcome,
    Difficulty? difficulty,
    QuestionType? type,
    CognitiveLevel? cognitive,
    List<String>? misconceptions,
    String? text,
    List<String>? choices,
    int? choiceCount,
    Set<int>? correct,
    String? answerText,
    String? imageId,
    bool clearImage = false,
    String? solution,
    String? solutionImageId,
    bool clearSolutionImage = false,
    List<String>? tags,
    String? source,
    String? noteId,
    bool clearNote = false,
    String? sourceSection,
    String? sourceQuote,
    int? sourceImage,
    double? points,
    int? answerLines,
    List<String>? items,
    List<int>? itemKeys,
    String? passageId,
    bool clearPassage = false,
    List<String?>? choiceImages,
    bool? multiSelect,
    bool? favorite,
    DateTime? updated,
    String? folderId,
    bool clearFolder = false,
  }) =>
      BankQuestion(
        id: id,
        subject: subject ?? this.subject,
        grade: grade ?? this.grade,
        topic: topic ?? this.topic,
        outcome: outcome ?? this.outcome,
        difficulty: difficulty ?? this.difficulty,
        type: type ?? this.type,
        cognitive: cognitive ?? this.cognitive,
        misconceptions: misconceptions ?? this.misconceptions,
        text: text ?? this.text,
        choices: choices ?? this.choices,
        choiceCount: choiceCount ?? this.choiceCount,
        correct: correct ?? this.correct,
        answerText: answerText ?? this.answerText,
        imageId: clearImage ? null : (imageId ?? this.imageId),
        solution: solution ?? this.solution,
        solutionImageId: clearSolutionImage ? null : (solutionImageId ?? this.solutionImageId),
        tags: tags ?? this.tags,
        source: source ?? this.source,
        noteId: clearNote ? null : (noteId ?? this.noteId),
        sourceSection: sourceSection ?? this.sourceSection,
        sourceQuote: sourceQuote ?? this.sourceQuote,
        sourceImage: sourceImage ?? this.sourceImage,
        points: points ?? this.points,
        answerLines: answerLines ?? this.answerLines,
        items: items ?? this.items,
        itemKeys: itemKeys ?? this.itemKeys,
        passageId: clearPassage ? null : (passageId ?? this.passageId),
        choiceImages: choiceImages ?? this.choiceImages,
        multiSelect: multiSelect ?? this.multiSelect,
        favorite: favorite ?? this.favorite,
        folderId: clearFolder ? null : (folderId ?? this.folderId),
        created: created,
        updated: updated ?? DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        if (subject.isNotEmpty) 'subject': subject,
        if (grade.isNotEmpty) 'grade': grade,
        if (topic.isNotEmpty) 'topic': topic,
        if (outcome.isNotEmpty) 'outcome': outcome,
        'difficulty': difficulty.name,
        'type': type.name,
        if (cognitive != CognitiveLevel.none) 'cognitive': cognitive.name,
        if (misconceptions.any((m) => m.trim().isNotEmpty)) 'misconceptions': misconceptions,
        if (text.isNotEmpty) 'text': text,
        if (choices.isNotEmpty) 'choices': choices,
        'choiceCount': choiceCount,
        'correct': correct.toList()..sort(),
        if (answerText.isNotEmpty) 'answerText': answerText,
        if (imageId != null) 'imageId': imageId,
        if (solution.isNotEmpty) 'solution': solution,
        if (solutionImageId != null) 'solutionImageId': solutionImageId,
        if (tags.isNotEmpty) 'tags': tags,
        if (source.isNotEmpty) 'source': source,
        if (noteId != null) 'noteId': noteId,
        if (sourceSection.isNotEmpty) 'sourceSection': sourceSection,
        if (sourceQuote.isNotEmpty) 'sourceQuote': sourceQuote,
        if (sourceImage > 0) 'sourceImage': sourceImage,
        'points': points,
        'answerLines': answerLines,
        if (items.isNotEmpty) 'items': items,
        if (itemKeys.isNotEmpty) 'itemKeys': itemKeys,
        if (passageId != null) 'passageId': passageId,
        if (hasChoiceImages) 'choiceImages': choiceImages,
        if (multiSelect) 'multiSelect': true,
        if (favorite) 'favorite': true,
        if (folderId != null) 'folderId': folderId,
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  factory BankQuestion.fromJson(Map<String, dynamic> j) => BankQuestion(
        id: j['id'] as String,
        subject: j['subject'] as String? ?? '',
        grade: j['grade'] as String? ?? '',
        topic: j['topic'] as String? ?? '',
        outcome: j['outcome'] as String? ?? '',
        difficulty: Difficulty.values.asNameMap()[j['difficulty']] ?? Difficulty.medium,
        type: QuestionType.values.asNameMap()[j['type']] ?? QuestionType.multiple,
        cognitive: CognitiveLevel.values.asNameMap()[j['cognitive']] ?? CognitiveLevel.none,
        misconceptions: (j['misconceptions'] as List?)?.cast<String>() ?? const [],
        text: j['text'] as String? ?? '',
        choices: (j['choices'] as List?)?.cast<String>() ?? const [],
        choiceCount: j['choiceCount'] as int? ?? 5,
        correct: (j['correct'] as List?)?.cast<int>().toSet() ?? const {},
        answerText: j['answerText'] as String? ?? '',
        imageId: j['imageId'] as String?,
        solution: j['solution'] as String? ?? '',
        solutionImageId: j['solutionImageId'] as String?,
        tags: (j['tags'] as List?)?.cast<String>() ?? const [],
        source: j['source'] as String? ?? '',
        noteId: j['noteId'] as String?,
        sourceSection: j['sourceSection'] as String? ?? '',
        sourceQuote: j['sourceQuote'] as String? ?? '',
        sourceImage: (j['sourceImage'] as num?)?.toInt() ?? 0,
        points: (j['points'] as num?)?.toDouble() ?? 1,
        answerLines: j['answerLines'] as int? ?? 4,
        items: (j['items'] as List?)?.cast<String>() ?? const [],
        itemKeys: (j['itemKeys'] as List?)?.cast<int>() ?? const [],
        passageId: j['passageId'] as String?,
        choiceImages: (j['choiceImages'] as List?)?.cast<String?>() ?? const [],
        multiSelect: j['multiSelect'] as bool? ?? false,
        favorite: j['favorite'] as bool? ?? false,
        folderId: j['folderId'] as String?,
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
        updated: DateTime.tryParse(j['updated'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Okuma parçası: birden çok sorunun ortak metni, grafiği ya da tablosu
/// ("1–4. soruları aşağıdaki metne göre cevaplayınız").
class BankPassage {
  final String id;
  final String title;
  final String text;
  final String? imageId;
  final String subject;
  final DateTime created;
  final DateTime updated;

  const BankPassage({
    required this.id,
    this.title = '',
    this.text = '',
    this.imageId,
    this.subject = '',
    required this.created,
    required this.updated,
  });

  bool get isEmpty => text.trim().isEmpty && imageId == null;

  /// Listelerde gösterilen ad.
  String get label {
    if (title.trim().isNotEmpty) return title.trim();
    final t = text.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (t.isEmpty) return tr('Görselli parça');
    return t.length > 48 ? '${t.substring(0, 47)}…' : t;
  }

  BankPassage copyWith({String? title, String? text, String? imageId, bool clearImage = false, String? subject}) => BankPassage(
        id: id,
        title: title ?? this.title,
        text: text ?? this.text,
        imageId: clearImage ? null : (imageId ?? this.imageId),
        subject: subject ?? this.subject,
        created: created,
        updated: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        if (title.isNotEmpty) 'title': title,
        if (text.isNotEmpty) 'text': text,
        if (imageId != null) 'imageId': imageId,
        if (subject.isNotEmpty) 'subject': subject,
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  factory BankPassage.fromJson(Map<String, dynamic> j) => BankPassage(
        id: j['id'] as String,
        title: j['title'] as String? ?? '',
        text: j['text'] as String? ?? '',
        imageId: j['imageId'] as String?,
        subject: j['subject'] as String? ?? '',
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
        updated: DateTime.tryParse(j['updated'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Not türü: uzun konu özeti / ders notu ya da kısa hap bilgi.
enum NoteKind {
  summary,
  tip;

  String get label => this == NoteKind.summary ? tr('Konu özeti') : tr('Hap bilgi');
}

/// Konu özeti, ders notu ya da hap bilgi.
class BankNote {
  final String id;
  final NoteKind kind;
  final String subject;
  final String grade;
  final String topic;
  final String outcome;
  final String title;

  /// Not metni. Satır başında "• " ya da "- " madde sayılır.
  final String body;

  /// Not görselleri (PDF sayfası, fotoğraf, kesilmiş bölüm).
  final List<String> imageIds;
  final List<String> tags;
  final String source;
  final bool favorite;

  /// Kullanıcının klasörü (null: klasörsüz).
  final String? folderId;

  /// Notun nereden geldiği (elle, PDF, Word…); eski notlarda boş, [type]
  /// kaynaktan tahmin eder.
  final NoteOrigin? origin;

  /// Nota dönüştürülen özgün dosya (PDF, Word…); "Orijinal" görünüm için.
  final String? docId;

  /// Arşive kaldırıldı: listelerde görünmez, "Arşiv" bölümünde durur.
  final bool archived;

  /// Notu hazırlayan (öğretmen); PDF'te kapakta, alt bilgide ve © satırında.
  final String author;

  /// Kaynakça: metindeki [1], [2]… atıfları bu sıradaki kaynaklardır.
  final List<NoteRef> refs;

  /// Kaynakçanın biçimi (null: dile göre önerilen).
  final CitationStyle? citeStyle;
  final DateTime created;
  final DateTime updated;

  const BankNote({
    required this.id,
    this.kind = NoteKind.summary,
    this.subject = '',
    this.grade = '',
    this.topic = '',
    this.outcome = '',
    this.title = '',
    this.body = '',
    this.imageIds = const [],
    this.tags = const [],
    this.source = '',
    this.favorite = false,
    this.folderId,
    this.origin,
    this.docId,
    this.archived = false,
    this.author = '',
    this.refs = const [],
    this.citeStyle,
    required this.created,
    required this.updated,
  });

  String get topicLabel => topic.trim().isNotEmpty ? topic.trim() : (outcome.trim().isNotEmpty ? outcome.trim() : subject.trim());

  String get displayTitle => title.trim().isNotEmpty ? title.trim() : (topicLabel.isNotEmpty ? topicLabel : tr('Adsız not'));

  /// Belgeden bölünerek alınmış notta (başlık "Belge adı · Bölüm"):
  /// (belge adı, bölüm başlığı). Kartta bölüm adı öne çıksın diye.
  (String, String)? get docSection {
    final s = source.trim();
    if (s.isEmpty) return null;
    final base = s.replaceAll(RegExp(r'\.[^.]+$'), '').replaceAll('_', ' ').trim();
    final t = title.trim();
    if (base.isEmpty || !t.startsWith('$base · ')) return null;
    final rest = t.substring(base.length + 3).trim();
    return rest.isEmpty ? null : (base, rest);
  }

  /// Kısa başlık: bölünmüş notta yalnız bölüm adı.
  String get shortTitle => docSection?.$2 ?? displayTitle;

  String get searchText => [subject, grade, topic, outcome, title, body, ...tags, source, author].join(' ').toLowerCase();

  /// Kullanılacak atıf biçimi.
  CitationStyle get citation => citeStyle ?? CitationStyle.forLanguage(L10n.code);

  BankNote copyWith({
    NoteKind? kind,
    String? subject,
    String? grade,
    String? topic,
    String? outcome,
    String? title,
    String? body,
    List<String>? imageIds,
    List<String>? tags,
    String? source,
    bool? favorite,
    String? folderId,
    bool clearFolder = false,
    NoteOrigin? origin,
    String? docId,
    bool clearDoc = false,
    bool? archived,
    String? author,
    List<NoteRef>? refs,
    CitationStyle? citeStyle,
  }) =>
      BankNote(
        id: id,
        kind: kind ?? this.kind,
        subject: subject ?? this.subject,
        grade: grade ?? this.grade,
        topic: topic ?? this.topic,
        outcome: outcome ?? this.outcome,
        title: title ?? this.title,
        body: body ?? this.body,
        imageIds: imageIds ?? this.imageIds,
        tags: tags ?? this.tags,
        source: source ?? this.source,
        favorite: favorite ?? this.favorite,
        folderId: clearFolder ? null : (folderId ?? this.folderId),
        origin: origin ?? this.origin,
        docId: clearDoc ? null : (docId ?? this.docId),
        archived: archived ?? this.archived,
        author: author ?? this.author,
        refs: refs ?? this.refs,
        citeStyle: citeStyle ?? this.citeStyle,
        created: created,
        updated: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        if (subject.isNotEmpty) 'subject': subject,
        if (grade.isNotEmpty) 'grade': grade,
        if (topic.isNotEmpty) 'topic': topic,
        if (outcome.isNotEmpty) 'outcome': outcome,
        if (title.isNotEmpty) 'title': title,
        if (body.isNotEmpty) 'body': body,
        if (imageIds.isNotEmpty) 'imageIds': imageIds,
        if (tags.isNotEmpty) 'tags': tags,
        if (source.isNotEmpty) 'source': source,
        if (favorite) 'favorite': true,
        if (folderId != null) 'folderId': folderId,
        if (origin != null) 'origin': origin!.name,
        if (docId != null) 'docId': docId,
        if (archived) 'archived': true,
        if (author.isNotEmpty) 'author': author,
        if (refs.isNotEmpty) 'refs': [for (final r in refs) r.toJson()],
        if (citeStyle != null) 'citeStyle': citeStyle!.name,
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  factory BankNote.fromJson(Map<String, dynamic> j) => BankNote(
        id: j['id'] as String,
        kind: NoteKind.values.asNameMap()[j['kind']] ?? NoteKind.summary,
        subject: j['subject'] as String? ?? '',
        grade: j['grade'] as String? ?? '',
        topic: j['topic'] as String? ?? '',
        outcome: j['outcome'] as String? ?? '',
        title: j['title'] as String? ?? '',
        body: j['body'] as String? ?? '',
        imageIds: (j['imageIds'] as List?)?.cast<String>() ?? const [],
        tags: (j['tags'] as List?)?.cast<String>() ?? const [],
        source: j['source'] as String? ?? '',
        favorite: j['favorite'] as bool? ?? false,
        folderId: j['folderId'] as String?,
        origin: NoteOrigin.values.asNameMap()[j['origin']],
        docId: j['docId'] as String?,
        archived: j['archived'] as bool? ?? false,
        author: j['author'] as String? ?? '',
        refs: [for (final r in (j['refs'] as List?) ?? const []) if (r is Map) NoteRef.fromJson(r.cast<String, dynamic>())],
        citeStyle: CitationStyle.values.asNameMap()[j['citeStyle']],
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
        updated: DateTime.tryParse(j['updated'] as String? ?? '') ?? DateTime.now(),
      );

  /// Belge türü: kaydedilmişse o, yoksa kaynak dosyanın uzantısından.
  NoteOrigin get type {
    if (origin != null) return origin!;
    final s = source.toLowerCase().trim();
    if (s.endsWith('.pdf')) return NoteOrigin.pdf;
    if (s.endsWith('.docx') || s.endsWith('.doc')) return NoteOrigin.word;
    if (RegExp(r'\.(xlsx|xls|ods|csv)$').hasMatch(s)) return NoteOrigin.excel;
    if (imageIds.isNotEmpty) return NoteOrigin.photo;
    return NoteOrigin.written;
  }
}

/// Notun belge türü (Kütüphane'de bölümlere ayırmak için).
enum NoteOrigin {
  written,
  pdf,
  word,
  excel,
  photo;

  String get label => switch (this) {
        NoteOrigin.written => tr('Elle yazılan'),
        NoteOrigin.pdf => 'PDF',
        NoteOrigin.word => 'Word',
        NoteOrigin.excel => 'Excel',
        NoteOrigin.photo => tr('Fotoğraf ve görsel'),
      };

  static NoteOrigin ofFile(String name) {
    final s = name.toLowerCase();
    if (s.endsWith('.pdf')) return NoteOrigin.pdf;
    if (s.endsWith('.docx') || s.endsWith('.doc')) return NoteOrigin.word;
    if (RegExp(r'\.(xlsx|xls|ods|csv)$').hasMatch(s)) return NoteOrigin.excel;
    return NoteOrigin.written;
  }
}

/// Kütüphanede kullanıcının açtığı klasör. Not klasörleri ile soru
/// klasörleri ayrıdır.
enum FolderKind { notes, questions }

class BankFolder {
  final String id;
  final String name;
  final FolderKind kind;

  /// Renk sırası (klasör simgesinin rengi).
  final int color;

  /// Üst klasör (alt klasörler için; null: en üstte).
  final String? parentId;
  final DateTime created;

  const BankFolder({required this.id, required this.name, required this.kind, this.color = 0, this.parentId, required this.created});

  BankFolder copyWith({String? name, int? color, String? parentId, bool clearParent = false}) => BankFolder(
        id: id,
        name: name ?? this.name,
        kind: kind,
        color: color ?? this.color,
        parentId: clearParent ? null : (parentId ?? this.parentId),
        created: created,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'kind': kind.name,
        if (color != 0) 'color': color,
        if (parentId != null) 'parentId': parentId,
        'created': created.toIso8601String(),
      };

  factory BankFolder.fromJson(Map<String, dynamic> j) => BankFolder(
        id: j['id'] as String,
        name: j['name'] as String? ?? '',
        kind: FolderKind.values.asNameMap()[j['kind']] ?? FolderKind.notes,
        color: j['color'] as int? ?? 0,
        parentId: j['parentId'] as String?,
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Kitapçıkta soruların sıralanışı.
enum QuestionOrder {
  /// Seçildiği / elle düzenlendiği sırayla.
  manual,

  /// Kolaydan zora.
  easyFirst,

  /// Derse, sonra konuya göre gruplanmış.
  byTopic,

  /// Karışık (rastgele).
  random;

  String get label => switch (this) {
        QuestionOrder.manual => tr('Seçtiğim sırayla'),
        QuestionOrder.easyFirst => tr('Kolaydan zora'),
        QuestionOrder.byTopic => tr('Ders ve konuya göre'),
        QuestionOrder.random => tr('Karışık'),
      };
}

/// Kitapçık sayfa boyutu.
/// Kitapçığın görünümü: klasik (lise, kurum sınavları) ya da çocuk (ilkokul):
/// iri ve okunaklı yazı, renkli numaralar, A–B–C şıkları ve köşede küçük cevap kutusu.
enum BookletStyle {
  classic,
  kids;

  String get label => switch (this) {
        BookletStyle.classic => tr('Klasik şablon'),
        BookletStyle.kids => tr('Çocuk / İlkokul'),
      };
}

/// Kapak sayfasının tasarımı (Kapak sayfası açıkken).
enum CoverDesign {
  simple,
  official,
  modern,
  center,
  academy,
  university,
  kids;

  String get label => switch (this) {
        CoverDesign.simple => tr('Sade'),
        CoverDesign.official => tr('Resmî'),
        CoverDesign.modern => tr('Modern'),
        CoverDesign.center => tr('Sınav merkezi'),
        CoverDesign.academy => tr('Akademi / Kurum'),
        CoverDesign.university => tr('Üniversite'),
        CoverDesign.kids => tr('Çocuk dostu'),
      };

  String get hint => switch (this) {
        CoverDesign.simple => tr('Başlık, bilgiler ve yönerge'),
        CoverDesign.official => tr('Resmî başlık, çift çerçeve, numaralı kurallar'),
        CoverDesign.modern => tr('Renkli üst panel, büyük kitapçık harfi'),
        CoverDesign.center => tr('Merkezî sınav düzeni, salon ve sıra no'),
        CoverDesign.academy => tr('Polis, askerî okul ve kurumlar için amblemli'),
        CoverDesign.university => tr('Ders, öğretim elemanı ve puan tablosu'),
        CoverDesign.kids => tr('İlkokul için renkli ve neşeli'),
      };
}

enum PaperSize {
  a4,
  a5,
  letter;

  String get label => switch (this) {
        PaperSize.a4 => 'A4',
        PaperSize.a5 => 'A5',
        PaperSize.letter => 'Letter',
      };
}

/// Kitapçık oluştururken seçilebilen her ayar.
/// Cevap anahtarında soruların kaynağı ne kadar ayrıntılı gösterilsin?
enum KeySource {
  /// Gösterilmez.
  off,

  /// Yalnız kaynak (not adı).
  note,

  /// Not adı ve notun bölümü (başlık, görsel sırası).
  section,

  /// Not adı, bölüm ve sorunun dayandığı cümle (alıntı).
  quote;

  String get label => switch (this) {
        KeySource.off => tr('Gösterme'),
        KeySource.note => tr('Yalnız not adı'),
        KeySource.section => tr('Not adı ve bölüm'),
        KeySource.quote => tr('Not adı, bölüm ve cümle'),
      };
}

class BookletOptions {
  // — Başlık ve kapak
  final String title;
  final String subtitle;

  /// Kurum bilgilerindeki resmi başlık (T.C., okul adı…) basılsın mı?
  final bool officialHeader;
  final DateTime? date;

  /// Sınav süresi (dakika); 0 = yazılmaz.
  final int durationMinutes;
  final String instructions;

  /// Ayrı bir kapak sayfası (yönergeler ve öğrenci bilgileri).
  final bool coverPage;

  /// Kapak tasarımı.
  final CoverDesign coverDesign;

  /// Kapakta basılacak kurum logosu (soru bankası görsellerinden; boş = yok).
  final String? logoId;

  /// Kapaktaki kurallar, her satır bir kural (boş = yönerge ve hazır kurallar).
  final String coverRules;

  /// Ad, soyad, numara, sınıf kutusu.
  final bool studentBox;

  // — Sayfa düzeni
  final PaperSize paper;
  final int columns;
  final double fontSize;

  /// Kitapçığın yazı tipi (AppFont anahtarı); boşsa Kurum bilgilerindeki yazı tipi.
  final String fontFamily;

  /// Kitapçık başlığının puntosu.
  final double titleSize;

  /// Sütunlar arasında çizgi.
  final bool columnRule;

  /// Sorular arasında ince ayraç.
  final bool questionRule;

  /// Her sorunun yanında puanı yazsın mı?
  final bool showPoints;

  /// Her sorunun altında konusu (küçük, gri) yazsın mı?
  final bool showTopic;

  /// Cevap anahtarında (ve çözümlü kitapçıkta) her sorunun kaynağı.
  final KeySource keySource;

  /// Şıklar yan yana mı (kısa şıklarda) yoksa alt alta mı?
  final bool compactChoices;

  /// Her sayfa sonunda "Diğer sayfaya geçiniz."
  final bool nextPageHint;

  /// Bölüm başlıkları (derse göre).
  final bool sectionHeaders;

  /// Sayfa altına filigran / not (boş = yok).
  final String watermark;

  /// Sayfa numarası biçimi: "Sayfa 1 / 4".
  final bool pageNumbers;

  // — Sıra ve kitapçıklar
  final QuestionOrder order;

  /// Kitapçık türü sayısı (1 = yalnız A, en çok 8 = A–H).
  final int bookletCount;
  final bool shuffleQuestions;
  final bool shuffleChoices;

  /// Karıştırırken soruları kendi bölümünde (dersinde) tut.
  final bool shuffleWithinSections;

  // — Ekler
  final bool answerKeyPage;
  final bool solutionsBooklet;
  final bool opticalForm;

  /// Kitapçığın sonuna seçilen konuların hap bilgileri.
  final bool tipsAppendix;

  /// Kütüphane > Notlar'dan elle seçilip kitapçığın sonuna eklenen ders notları.
  final List<String> noteIds;

  // — Puanlama (sınav olarak oluştururken)
  final double totalScore;

  /// Puanları sorulara eşit böl (yoksa her sorunun kendi puanı).
  final bool equalPoints;

  /// Kaç yanlış bir doğruyu götürür (0 = götürmez).
  final int wrongsPerCorrect;

  final int seed;

  /// Görünüm şablonu.
  final BookletStyle style;

  bool get kids => style == BookletStyle.kids;

  /// Çocuk şablonunun renk teması.
  final KidTheme kidTheme;

  const BookletOptions({
    this.title = '',
    this.subtitle = '',
    this.officialHeader = true,
    this.date,
    this.durationMinutes = 40,
    this.instructions = '',
    this.coverPage = false,
    this.coverDesign = CoverDesign.simple,
    this.logoId,
    this.coverRules = '',
    this.studentBox = true,
    this.paper = PaperSize.a4,
    this.columns = 2,
    this.fontSize = 10.5,
    this.fontFamily = '',
    this.titleSize = 13,
    this.columnRule = true,
    this.questionRule = false,
    this.showPoints = false,
    this.showTopic = false,
    this.keySource = KeySource.quote,
    this.compactChoices = true,
    this.nextPageHint = true,
    this.sectionHeaders = true,
    this.watermark = '',
    this.pageNumbers = true,
    this.order = QuestionOrder.manual,
    this.bookletCount = 1,
    this.shuffleQuestions = true,
    this.shuffleChoices = false,
    this.shuffleWithinSections = true,
    this.answerKeyPage = true,
    this.solutionsBooklet = false,
    this.opticalForm = false,
    this.tipsAppendix = false,
    this.noteIds = const [],
    this.totalScore = 100,
    this.equalPoints = true,
    this.wrongsPerCorrect = 0,
    this.seed = 1,
    this.style = BookletStyle.classic,
    this.kidTheme = KidTheme.rainbow,
  });

  static String defaultInstructions() => tr(
      'Sınav süresi {0} dakikadır. Her sorunun yalnız bir doğru cevabı vardır. Cevaplarınızı optik forma kurşun kalemle, daireyi tamamen doldurarak işaretleyiniz.');

  BookletOptions copyWith({
    String? title,
    String? subtitle,
    bool? officialHeader,
    DateTime? date,
    int? durationMinutes,
    String? instructions,
    bool? coverPage,
    CoverDesign? coverDesign,
    String? logoId,
    bool clearLogo = false,
    String? coverRules,
    bool? studentBox,
    PaperSize? paper,
    int? columns,
    double? fontSize,
    String? fontFamily,
    double? titleSize,
    bool? columnRule,
    bool? questionRule,
    bool? showPoints,
    bool? showTopic,
    KeySource? keySource,
    bool? compactChoices,
    bool? nextPageHint,
    bool? sectionHeaders,
    String? watermark,
    bool? pageNumbers,
    QuestionOrder? order,
    int? bookletCount,
    bool? shuffleQuestions,
    bool? shuffleChoices,
    bool? shuffleWithinSections,
    bool? answerKeyPage,
    bool? solutionsBooklet,
    bool? opticalForm,
    bool? tipsAppendix,
    List<String>? noteIds,
    double? totalScore,
    bool? equalPoints,
    int? wrongsPerCorrect,
    int? seed,
    BookletStyle? style,
    KidTheme? kidTheme,
  }) =>
      BookletOptions(
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
        officialHeader: officialHeader ?? this.officialHeader,
        date: date ?? this.date,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        instructions: instructions ?? this.instructions,
        coverPage: coverPage ?? this.coverPage,
        coverDesign: coverDesign ?? this.coverDesign,
        logoId: clearLogo ? null : (logoId ?? this.logoId),
        coverRules: coverRules ?? this.coverRules,
        studentBox: studentBox ?? this.studentBox,
        paper: paper ?? this.paper,
        columns: columns ?? this.columns,
        fontSize: fontSize ?? this.fontSize,
        fontFamily: fontFamily ?? this.fontFamily,
        titleSize: titleSize ?? this.titleSize,
        columnRule: columnRule ?? this.columnRule,
        questionRule: questionRule ?? this.questionRule,
        showPoints: showPoints ?? this.showPoints,
        showTopic: showTopic ?? this.showTopic,
        keySource: keySource ?? this.keySource,
        compactChoices: compactChoices ?? this.compactChoices,
        nextPageHint: nextPageHint ?? this.nextPageHint,
        sectionHeaders: sectionHeaders ?? this.sectionHeaders,
        watermark: watermark ?? this.watermark,
        pageNumbers: pageNumbers ?? this.pageNumbers,
        order: order ?? this.order,
        bookletCount: bookletCount ?? this.bookletCount,
        shuffleQuestions: shuffleQuestions ?? this.shuffleQuestions,
        shuffleChoices: shuffleChoices ?? this.shuffleChoices,
        shuffleWithinSections: shuffleWithinSections ?? this.shuffleWithinSections,
        answerKeyPage: answerKeyPage ?? this.answerKeyPage,
        solutionsBooklet: solutionsBooklet ?? this.solutionsBooklet,
        opticalForm: opticalForm ?? this.opticalForm,
        tipsAppendix: tipsAppendix ?? this.tipsAppendix,
        noteIds: noteIds ?? this.noteIds,
        totalScore: totalScore ?? this.totalScore,
        equalPoints: equalPoints ?? this.equalPoints,
        wrongsPerCorrect: wrongsPerCorrect ?? this.wrongsPerCorrect,
        seed: seed ?? this.seed,
        style: style ?? this.style,
        kidTheme: kidTheme ?? this.kidTheme,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'officialHeader': officialHeader,
        if (date != null) 'date': date!.toIso8601String(),
        'durationMinutes': durationMinutes,
        'instructions': instructions,
        'coverPage': coverPage,
        if (coverDesign != CoverDesign.simple) 'coverDesign': coverDesign.name,
        if (logoId != null) 'logoId': logoId,
        if (coverRules.isNotEmpty) 'coverRules': coverRules,
        'studentBox': studentBox,
        'paper': paper.name,
        'columns': columns,
        'fontSize': fontSize,
        if (fontFamily.isNotEmpty) 'fontFamily': fontFamily,
        'titleSize': titleSize,
        'columnRule': columnRule,
        'questionRule': questionRule,
        'showPoints': showPoints,
        'showTopic': showTopic,
        'keySource': keySource.name,
        'compactChoices': compactChoices,
        'nextPageHint': nextPageHint,
        'sectionHeaders': sectionHeaders,
        'watermark': watermark,
        'pageNumbers': pageNumbers,
        'order': order.name,
        'bookletCount': bookletCount,
        'shuffleQuestions': shuffleQuestions,
        'shuffleChoices': shuffleChoices,
        'shuffleWithinSections': shuffleWithinSections,
        'answerKeyPage': answerKeyPage,
        'solutionsBooklet': solutionsBooklet,
        'opticalForm': opticalForm,
        'tipsAppendix': tipsAppendix,
        if (noteIds.isNotEmpty) 'noteIds': noteIds,
        'totalScore': totalScore,
        'equalPoints': equalPoints,
        'wrongsPerCorrect': wrongsPerCorrect,
        'seed': seed,
        if (style != BookletStyle.classic) 'style': style.name,
        if (kidTheme != KidTheme.rainbow) 'kidTheme': kidTheme.name,
      };

  factory BookletOptions.fromJson(Map<String, dynamic> j) {
    const d = BookletOptions();
    T v<T>(String k, T def) => j[k] is T ? j[k] as T : def;
    return BookletOptions(
      title: v('title', d.title),
      subtitle: v('subtitle', d.subtitle),
      officialHeader: v('officialHeader', d.officialHeader),
      date: DateTime.tryParse(j['date'] as String? ?? ''),
      durationMinutes: v('durationMinutes', d.durationMinutes),
      instructions: v('instructions', d.instructions),
      coverPage: v('coverPage', d.coverPage),
      coverDesign: CoverDesign.values.asNameMap()[j['coverDesign']] ?? d.coverDesign,
      logoId: j['logoId'] as String?,
      coverRules: v('coverRules', d.coverRules),
      studentBox: v('studentBox', d.studentBox),
      paper: PaperSize.values.asNameMap()[j['paper']] ?? d.paper,
      columns: v('columns', d.columns),
      fontSize: (j['fontSize'] as num?)?.toDouble() ?? d.fontSize,
      fontFamily: v('fontFamily', d.fontFamily),
      titleSize: (j['titleSize'] as num?)?.toDouble() ?? d.titleSize,
      columnRule: v('columnRule', d.columnRule),
      questionRule: v('questionRule', d.questionRule),
      showPoints: v('showPoints', d.showPoints),
      showTopic: v('showTopic', d.showTopic),
      keySource: KeySource.values.asNameMap()[j['keySource']] ?? d.keySource,
      compactChoices: v('compactChoices', d.compactChoices),
      nextPageHint: v('nextPageHint', d.nextPageHint),
      sectionHeaders: v('sectionHeaders', d.sectionHeaders),
      watermark: v('watermark', d.watermark),
      pageNumbers: v('pageNumbers', d.pageNumbers),
      order: QuestionOrder.values.asNameMap()[j['order']] ?? d.order,
      bookletCount: v('bookletCount', d.bookletCount),
      shuffleQuestions: v('shuffleQuestions', d.shuffleQuestions),
      shuffleChoices: v('shuffleChoices', d.shuffleChoices),
      shuffleWithinSections: v('shuffleWithinSections', d.shuffleWithinSections),
      answerKeyPage: v('answerKeyPage', d.answerKeyPage),
      solutionsBooklet: v('solutionsBooklet', d.solutionsBooklet),
      opticalForm: v('opticalForm', d.opticalForm),
      tipsAppendix: v('tipsAppendix', d.tipsAppendix),
      noteIds: [for (final x in (j['noteIds'] as List? ?? const [])) '$x'],
      totalScore: (j['totalScore'] as num?)?.toDouble() ?? d.totalScore,
      equalPoints: v('equalPoints', d.equalPoints),
      wrongsPerCorrect: v('wrongsPerCorrect', d.wrongsPerCorrect),
      seed: v('seed', d.seed),
      style: BookletStyle.values.asNameMap()[j['style']] ?? d.style,
      kidTheme: KidTheme.byName(j['kidTheme']),
    );
  }
}

/// Kütüphanedeki kurum logosu (okul, kurs, akademi…). Kitapçık kapağına ve
/// isteğe göre optik forma basılır.
class BankLogo {
  final String id;
  final String name;

  /// Soru bankası görsellerindeki kimliği (PNG ya da JPG).
  final String imageId;
  final DateTime created;

  const BankLogo({required this.id, required this.name, required this.imageId, required this.created});

  BankLogo copyWith({String? name, String? imageId}) =>
      BankLogo(id: id, name: name ?? this.name, imageId: imageId ?? this.imageId, created: created);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'imageId': imageId, 'created': created.toIso8601String()};

  factory BankLogo.fromJson(Map<String, dynamic> j) => BankLogo(
        id: j['id'] as String? ?? '',
        name: j['name'] as String? ?? '',
        imageId: j['imageId'] as String? ?? '',
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime(2026),
      );
}

/// Kaydedilmiş bir kitapçık (taslak ya da basılmış).
class Booklet {
  final String id;
  final String name;

  /// Soruların ana (A) sıradaki kimlikleri.
  final List<String> questionIds;
  final BookletOptions options;

  /// Bu kitapçıktan oluşturulan sınavlar.
  final List<String> examIds;
  final DateTime created;
  final DateTime updated;

  const Booklet({
    required this.id,
    required this.name,
    this.questionIds = const [],
    this.options = const BookletOptions(),
    this.examIds = const [],
    required this.created,
    required this.updated,
  });

  Booklet copyWith({String? name, List<String>? questionIds, BookletOptions? options, List<String>? examIds}) => Booklet(
        id: id,
        name: name ?? this.name,
        questionIds: questionIds ?? this.questionIds,
        options: options ?? this.options,
        examIds: examIds ?? this.examIds,
        created: created,
        updated: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'questionIds': questionIds,
        'options': options.toJson(),
        if (examIds.isNotEmpty) 'examIds': examIds,
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  factory Booklet.fromJson(Map<String, dynamic> j) => Booklet(
        id: j['id'] as String,
        name: j['name'] as String? ?? '',
        questionIds: (j['questionIds'] as List?)?.cast<String>() ?? const [],
        options: j['options'] is Map ? BookletOptions.fromJson((j['options'] as Map).cast<String, dynamic>()) : const BookletOptions(),
        examIds: (j['examIds'] as List?)?.cast<String>() ?? const [],
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
        updated: DateTime.tryParse(j['updated'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Bankada süzme ölçütleri.
class BankFilter {
  final String query;
  final Set<String> subjects;
  final Set<String> grades;
  final Set<String> topics;
  final Set<Difficulty> difficulties;
  final Set<QuestionType> types;
  final Set<String> tags;
  final bool favoritesOnly;

  /// Hiç sınavda kullanılmamış olanlar.
  final bool unusedOnly;

  const BankFilter({
    this.query = '',
    this.subjects = const {},
    this.grades = const {},
    this.topics = const {},
    this.difficulties = const {},
    this.types = const {},
    this.tags = const {},
    this.favoritesOnly = false,
    this.unusedOnly = false,
  });

  bool get isEmpty =>
      query.trim().isEmpty &&
      subjects.isEmpty &&
      grades.isEmpty &&
      topics.isEmpty &&
      difficulties.isEmpty &&
      types.isEmpty &&
      tags.isEmpty &&
      !favoritesOnly &&
      !unusedOnly;

  int get activeCount =>
      (subjects.isEmpty ? 0 : 1) +
      (grades.isEmpty ? 0 : 1) +
      (topics.isEmpty ? 0 : 1) +
      (difficulties.isEmpty ? 0 : 1) +
      (types.isEmpty ? 0 : 1) +
      (tags.isEmpty ? 0 : 1) +
      (favoritesOnly ? 1 : 0) +
      (unusedOnly ? 1 : 0);

  BankFilter copyWith({
    String? query,
    Set<String>? subjects,
    Set<String>? grades,
    Set<String>? topics,
    Set<Difficulty>? difficulties,
    Set<QuestionType>? types,
    Set<String>? tags,
    bool? favoritesOnly,
    bool? unusedOnly,
  }) =>
      BankFilter(
        query: query ?? this.query,
        subjects: subjects ?? this.subjects,
        grades: grades ?? this.grades,
        topics: topics ?? this.topics,
        difficulties: difficulties ?? this.difficulties,
        types: types ?? this.types,
        tags: tags ?? this.tags,
        favoritesOnly: favoritesOnly ?? this.favoritesOnly,
        unusedOnly: unusedOnly ?? this.unusedOnly,
      );

  bool matches(BankQuestion q, {bool used = false}) {
    if (subjects.isNotEmpty && !subjects.contains(q.subject)) return false;
    if (grades.isNotEmpty && !grades.contains(q.grade)) return false;
    if (topics.isNotEmpty && !topics.contains(q.topic)) return false;
    if (difficulties.isNotEmpty && !difficulties.contains(q.difficulty)) return false;
    if (types.isNotEmpty && !types.contains(q.type)) return false;
    if (tags.isNotEmpty && !q.tags.any(tags.contains)) return false;
    if (favoritesOnly && !q.favorite) return false;
    if (unusedOnly && used) return false;
    final s = query.trim().toLowerCase();
    if (s.isNotEmpty && !s.split(RegExp(r'\s+')).every(q.searchText.contains)) return false;
    return true;
  }

  bool matchesNote(BankNote n) {
    if (subjects.isNotEmpty && !subjects.contains(n.subject)) return false;
    if (grades.isNotEmpty && !grades.contains(n.grade)) return false;
    if (topics.isNotEmpty && !topics.contains(n.topic)) return false;
    if (tags.isNotEmpty && !n.tags.any(tags.contains)) return false;
    if (favoritesOnly && !n.favorite) return false;
    final s = query.trim().toLowerCase();
    if (s.isNotEmpty) {
      // Arama metni not başına bir kez hazırlanır (uzun notlarda her tuşta
      // yeniden birleştirmek yazmayı yavaşlatıyordu).
      final text = _noteText[n] ??= n.searchText;
      if (!s.split(RegExp(r'\s+')).every(text.contains)) return false;
    }
    return true;
  }

  static final _noteText = Expando<String>();
}

/// Otomatik soru seçimi isteği.
class AutoPick {
  final int count;

  /// Kolay / orta / zor yüzdeleri (toplamı 100).
  final int easyPct;
  final int mediumPct;
  final int hardPct;

  /// Konulara eşit dağıt (yoksa bankadaki oranla).
  final bool balanceTopics;

  /// Daha önce sınavda kullanılmışları en sona bırak.
  final bool preferUnused;

  /// Yalnız optik formla okunabilen sorular (çoktan seçmeli, D/Y).
  final bool opticalOnly;

  /// Düşünme düzeylerine dengeli dağıt (belirtke tablosu); düzeyi
  /// belirtilmiş sorular arasında her düzeyden yakın sayıda seçilir.
  final bool balanceLevels;
  final int seed;

  const AutoPick({
    this.balanceLevels = false,
    this.count = 20,
    this.easyPct = 30,
    this.mediumPct = 50,
    this.hardPct = 20,
    this.balanceTopics = true,
    this.preferUnused = true,
    this.opticalOnly = false,
    this.seed = 1,
  });
}

/// Hazır kazanım listesi (müfredat): MEB, Cambridge, Common Core gibi bir
/// programdan içe aktarılan kod ve açıklamalar. Soru ve sınav etiketlerinde
/// öneri olarak çıkar.
class OutcomeList {
  final String id;
  final String name;
  final String subject;
  final String grade;

  /// (kod, açıklama) çiftleri; kod boş olabilir.
  final List<(String, String)> items;
  final DateTime created;

  const OutcomeList({
    required this.id,
    required this.name,
    this.subject = '',
    this.grade = '',
    this.items = const [],
    required this.created,
  });

  /// Etikette kullanılan biçim: "M.5.1.2 Kesirleri karşılaştırır".
  static String labelOf((String, String) e) => [e.$1.trim(), e.$2.trim()].where((s) => s.isNotEmpty).join(' ');

  List<String> get labels => [for (final e in items) labelOf(e)];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (subject.isNotEmpty) 'subject': subject,
        if (grade.isNotEmpty) 'grade': grade,
        'items': [
          for (final e in items) [e.$1, e.$2]
        ],
        'created': created.toIso8601String(),
      };

  factory OutcomeList.fromJson(Map<String, dynamic> j) => OutcomeList(
        id: j['id'] as String,
        name: j['name'] as String? ?? '',
        subject: j['subject'] as String? ?? '',
        grade: j['grade'] as String? ?? '',
        items: [
          for (final e in (j['items'] as List? ?? const []))
            if (e is List && e.length >= 2) ('${e[0]}', '${e[1]}')
        ],
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime.now(),
      );

  /// Satır satır metinden liste: "KOD açıklama", "KOD (sekme) açıklama" ya da
  /// yalnız açıklama. Kod, içinde nokta ya da rakam olan ilk sözcüktür.
  static List<(String, String)> parseLines(String text) {
    final out = <(String, String)>[];
    final code = RegExp(r'^\s*([A-Za-zÇĞİÖŞÜçğıöşü]{0,6}[.\-]?\d+(?:[.\-][0-9A-Za-z]+)+)[\s:.)\-–]+(.+)$');
    for (final raw in text.split(RegExp(r'\r?\n'))) {
      final line = raw.trim();
      if (line.isEmpty) continue;
      final tab = line.split('\t');
      if (tab.length >= 2 && tab[0].trim().length <= 24) {
        out.add((tab[0].trim(), tab.sublist(1).join(' ').trim()));
        continue;
      }
      final m = code.firstMatch(line);
      out.add(m == null ? ('', line) : (m.group(1)!.trim(), m.group(2)!.trim()));
    }
    return out;
  }

  /// Tablo satırlarından liste: "kod" ve "kazanım/açıklama" sütunları aranır;
  /// bulunamazsa ilk iki sütun.
  static List<(String, String)> parseRows(List<List<String>> rows) {
    if (rows.isEmpty) return const [];
    String n(String s) => s.toLowerCase().replaceAll(RegExp(r'[^a-zçğıöşü]'), '');
    final head = rows.first.map(n).toList();
    var ic = head.indexWhere((h) => h.startsWith('kod') || h == 'code' || h.startsWith('kodu') || h == 'no');
    var it = head.indexWhere((h) => h.startsWith('kazan') || h.startsWith('açıkla') || h.startsWith('acikla') || h.startsWith('outcome') || h.startsWith('descr') || h.startsWith('standard') || h.startsWith('objective'));
    var data = rows.skip(1);
    if (ic < 0 && it < 0) {
      data = rows;
      ic = rows.first.length >= 2 ? 0 : -1;
      it = rows.first.length >= 2 ? 1 : 0;
    }
    return [
      for (final r in data)
        if ((it >= 0 && it < r.length && r[it].trim().isNotEmpty) || (ic >= 0 && ic < r.length && r[ic].trim().isNotEmpty))
          (ic >= 0 && ic < r.length ? r[ic].trim() : '', it >= 0 && it < r.length ? r[it].trim() : ''),
    ];
  }
}
