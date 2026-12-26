/// Netice Çözüm Yöntemi: öğrencinin çözemediği ya da yanlış yaptığı soruyu
/// adım adım öğreten sistem.
///
/// Yedi adım: 1 Anla (soru türü, ne soruluyor, kilit sözcükler) → 2 İpucu
/// (kademeli, cevabı söylemeden) → 3 Tekrar dene → 4 Adım adım çözüm →
/// 5 Şıkları incele → 6 Konuyu hatırla → 7 Pekiştir (benzer soru) ve
/// "Neden yanlış yaptım?" hata türü.
///
/// İnternetsiz çalışan kısım ([SolvePlan]) uygulamadaki içerikten kurulur:
/// soru türü, yöntem, ipuçları, ilgili bilgi ve benzer sorular. Yapay zekâ
/// öğretmen anlatımı ([SolveAi]) isteğe bağlıdır; gelen anlatımlar cihazdaki
/// Çözüm defterinde ([SolutionBook]) saklanır, yeniden açınca hak harcamaz.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../l10n/l10n.dart';
import 'ai.dart';
import 'content.dart';
import 'models.dart';
import 'pro.dart';
import 'progress.dart';

// -----------------------------------------------------------------------------
// Soru türü
// -----------------------------------------------------------------------------

/// Sorunun türü: her türün kendi çözüm yöntemi ve tuzağı vardır.
enum QKind {
  negative,
  premise,
  calc,
  paragraph,
  gap,
  order,
  language,
  translation,
  compare,
  knowledge;

  String get label => switch (this) {
        negative => tr('Olumsuz köklü soru'),
        premise => tr('Öncüllü soru (I, II, III)'),
        calc => tr('İşlem / problem sorusu'),
        paragraph => tr('Paragraf / okuma sorusu'),
        gap => tr('Boşluk doldurma'),
        order => tr('Sıralama / kronoloji sorusu'),
        language => tr('Dil bilgisi / kelime sorusu'),
        translation => tr('Çeviri sorusu'),
        compare => tr('Karşılaştırma / en uygun seçenek'),
        knowledge => tr('Bilgi sorusu'),
      };

  /// Bu tür için yöntem (sırayla yapılacaklar).
  List<String> get method => switch (this) {
        negative => [
            tr('Soru kökündeki olumsuz sözcüğün altını çiz; aradığın şey "yanlış" ya da "olmayan" seçenek.'),
            tr('Her şıkkın yanına D (doğru) ya da Y (yanlış) yaz.'),
            tr('Dört şık doğruysa kalan tek şık cevaptır.'),
          ],
        premise => [
            tr('Öncülleri (I, II, III) şıklardan önce tek tek değerlendir.'),
            tr('Kesin yanlış bulduğun öncülü içeren bütün şıkları ele.'),
            tr('Kalan şıklarda yalnız emin olmadığın öncülü düşün.'),
          ],
        calc => [
            tr('Verilenleri ve isteneni birimleriyle yaz.'),
            tr('Uygun kuralı ya da formülü seç; gerekiyorsa bilinmeyene harf ver.'),
            tr('İşlemi adım adım yap, ara sonuçları yaz.'),
            tr('Sonucu şıklarla karşılaştır; yaklaşık hesapla ve yerine koyarak kontrol et.'),
          ],
        paragraph => [
            tr('Önce soru kökünü oku: ana fikir mi, yardımcı fikir mi, çıkarım mı soruluyor?'),
            tr('Paragrafı okurken anahtar cümleyi (genelde ilk ya da son cümle) işaretle.'),
            tr('Paragrafta açıkça dayanağı olmayan şıkkı ele; yorum katma.'),
          ],
        gap => [
            tr('Boşluktan önce ve sonra gelen sözcüklere bak; anlam ve yapı ipucu verir.'),
            tr('Her şıkkı boşluğa yerleştirip cümleyi baştan oku.'),
            tr('Anlamı ve dil bilgisini birlikte bozmayan tek şıkkı seç.'),
          ],
        order => [
            tr('Olayları ya da adımları önce kendi bildiğin sırayla kısa not et.'),
            tr('İlk ve son öğeyi kesinleştir; bunlara uymayan şıkları ele.'),
            tr('Kalan şıklarda ortadaki öğelerin sırasını karşılaştır.'),
          ],
        language => [
            tr('Cümlenin zamanını, öznesini ve bağlacını belirle.'),
            tr('Boşluk ya da altı çizili yapının görevini (fiil, edat, bağlaç, kelime anlamı) bul.'),
            tr('Şıklardaki yapıları kurala göre ele; anlamı da kontrol et.'),
          ],
        translation => [
            tr('Cümlenin ana yüklemini ve zamanını bul.'),
            tr('Özne, nesne, yer ve zaman öğelerini tek tek eşleştir.'),
            tr('Anlamı değiştiren tek bir farkı (zaman, olumsuzluk, kişi) olan şıkları ele.'),
          ],
        compare => [
            tr('Soru "en" uygun olanı istiyor: birden çok şık kısmen doğru olabilir.'),
            tr('Her şıkkı soru köküne tam uyup uymadığına göre puanla.'),
            tr('Kökü eksiksiz karşılayan, en kapsamlı şıkkı seç.'),
          ],
        knowledge => [
            tr('Soru kökündeki kilit kavramı bul (tarih, kişi, madde, terim).'),
            tr('Konuyla ilgili bildiğin kuralı ya da bilgiyi hatırla.'),
            tr('Kesin yanlış şıkları ele; kalanları kökle karşılaştır.'),
          ],
      };

  /// Bu türün tipik tuzağı.
  String get trap => switch (this) {
        negative => tr('Olumsuz kökü gözden kaçırıp ilk doğru bilgiyi işaretlemek.'),
        premise => tr('Öncülleri değil şıkları okuyarak karar vermek.'),
        calc => tr('Ara sonucu cevap sanmak ya da birimi çevirmeyi unutmak.'),
        paragraph => tr('Paragrafta olmayan ama doğru görünen genel bir yargıyı seçmek.'),
        gap => tr('Yalnız anlama bakıp dil bilgisi uyumunu (ek, zaman) atlamak.'),
        order => tr('Bir öğeyi doğru yere koyunca geri kalanını kontrol etmemek.'),
        language => tr('Tanıdık kelimeyi seçip cümlenin zamanını ya da yapısını gözden kaçırmak.'),
        translation => tr('Tek bir sözcük farkını (zaman, olumsuzluk, özne) görmemek.'),
        compare => tr('Kısmen doğru olan ilk şıkta durmak.'),
        knowledge => tr('Birbirine benzeyen kavram, tarih ya da adları karıştırmak.'),
      };
}

const _calcSubjects = {'matematik', 'ileri_matematik', 'fizik', 'kimya', 'ae_lise_matematik', 'ae_ilk_matematik'};
const _langSubjects = {
  'grammar', 'vocabulary', 'reading', 'almanca', 'fransizca', 'arapca', 'rusca', 'arnavutca', 'bosnakca', 'bulgarca', //
  'cince', 'danimarkaca', 'ermenice', 'farsca', 'gurcuce', 'hollandaca', 'japonca', 'korece', 'lehce', 'macarca', //
  'portekizce', 'rumence', 'sirpca', 'ukraynaca', 'yunanca', 'ingilizce_alan',
};

/// Olumsuz kök sözcükleri (Türkçe ve yabancı dil soruları).
final _negative = RegExp(
  r"(değildir|değil midir|yoktur|olamaz|olmaz|yanlıştır|yanlış olan|çıkarılamaz|ulaşılamaz|söylenemez|denemez|bulunmaz|kullanılmamıştır|"
  r"yer almaz|yer almamaktadır|gösterilemez|gerekmez|\bdışında\b|\bhariç\b|\bNOT\b|\bEXCEPT\b|\bLEAST\b|\bnicht\b|\bsauf\b|\bne\b.{0,20}\bpas\b)",
  caseSensitive: false,
);
final _superlative = RegExp(r"(\ben\s+(?:uygun|doğru|önemli|kapsamlı|çok|az|iyi|büyük|küçük|fazla)|\bilk\b|\bson\b|kesinlikle|\bmost\b|\bbest\b)", caseSensitive: false);
final _calcWords = RegExp(r"(kaçtır|kaç\s|toplam|oran|yüzde|%|ortalama|hesap|değeri|sonucu|kaç\b|x\s*=|\d+\s*[+\-×x*/÷=^]\s*\d+)", caseSensitive: false);
final _premise = RegExp(r"(^|\s)I\.\s.*\sII\.\s", dotAll: true);
final _gap = RegExp(r"(_{2,}|\.{4,}|…{1,}|-{3,}|\(\s*\))");
final _order = RegExp(r"(sıra|kronolojik|önceden sonraya|eskiden yeniye|order)", caseSensitive: false);

/// Sorunun türünü içeriğe ve ders bilgisine bakarak bulur.
QKind detectKind(Question q, {String? subjectId}) {
  final t = q.text;
  if (_premise.hasMatch(t)) return QKind.premise;
  if (_negative.hasMatch(t)) return QKind.negative;
  final lang = subjectId != null && _langSubjects.contains(subjectId);
  if (lang && RegExp(r'(karşılığı|çevirisi|translation|anlamca en yakın)', caseSensitive: false).hasMatch(t)) return QKind.translation;
  if (_gap.hasMatch(t)) return lang ? QKind.language : QKind.gap;
  if (lang) return t.length > 420 ? QKind.paragraph : QKind.language;
  if ((subjectId != null && _calcSubjects.contains(subjectId)) || (_calcWords.hasMatch(t) && RegExp(r'\d').hasMatch(t))) return QKind.calc;
  if (_order.hasMatch(t)) return QKind.order;
  if (t.length > 420) return QKind.paragraph;
  if (_superlative.hasMatch(t)) return QKind.compare;
  return QKind.knowledge;
}

/// Soru metninde vurgulanacak kilit sözcükler (olumsuz kök, "en", "ilk"...).
List<String> keyWordsOf(String text) {
  final out = <String>[];
  for (final r in [_negative, _superlative]) {
    for (final m in r.allMatches(text)) {
      final w = m.group(0)!.trim();
      if (w.isNotEmpty && !out.contains(w)) out.add(w);
    }
  }
  return out.take(5).toList();
}

// -----------------------------------------------------------------------------
// Hata türü ("Neden yanlış yaptım?")
// -----------------------------------------------------------------------------

/// Öğrencinin kendi seçtiği hata türü: yanlışın nedenine göre çalışma önerisi değişir.
enum MistakeKind {
  unknown,
  misread,
  careless,
  twoOptions,
  time,
  guessed;

  String get id => name;

  String get label => switch (this) {
        unknown => tr('Konuyu bilmiyordum'),
        misread => tr('Soruyu yanlış okudum'),
        careless => tr('İşlem / dikkat hatası'),
        twoOptions => tr('İki şık arasında kaldım'),
        time => tr('Süre yetmedi'),
        guessed => tr('Tahmin ettim'),
      };

  String get advice => switch (this) {
        unknown => tr('Bu bir bilgi eksiği. Konu anlatımını ve hap kartlarını oku, sonra bu konudan 10 soru çöz.'),
        misread => tr('Soru kökünü iki kez oku ve olumsuz sözcüklerin altını çiz. Önce "Ne soruluyor?" sorusunu yanıtla.'),
        careless => tr('Ara sonuçları yaz, işlemi sonunda yerine koyarak kontrol et. Acele etme; bu tür hata en kolay düzelendir.'),
        twoOptions => tr('Son iki şıktaki farkı bul ve köke göre karşılaştır. "Şıkları incele" bölümü bu fark üzerinde çalışır.'),
        time => tr('Zamanlı mini testler çöz ve bir soruya 2 dakikadan fazla takılırsan geç, sonra dön.'),
        guessed => tr('Tahminle doğru bulsan da konu eksik kalır. Bu soruyu defterde tut ve benzerlerini çöz.'),
      };

  static MistakeKind? byId(String? id) => MistakeKind.values.where((m) => m.id == id).firstOrNull;
}

// -----------------------------------------------------------------------------
// İnternetsiz çözüm planı
// -----------------------------------------------------------------------------

/// Bir ipucu basamağı. [eliminate] doluysa o şıklar elenir (soluk gösterilir).
class SolveHint {
  final String title;
  final String text;
  final Set<int> eliminate;
  const SolveHint(this.title, this.text, {this.eliminate = const {}});
}

/// Uygulamadaki içerikten kurulan çözüm planı (internet gerekmez).
class SolvePlan {
  final Question q;
  final Topic? topic;
  final Subject? subject;
  final QKind kind;
  final List<String> keyWords;
  final List<SolveHint> hints;
  final List<String> steps;
  final List<String> related;
  final List<Question> similar;

  const SolvePlan._({
    required this.q,
    required this.topic,
    required this.subject,
    required this.kind,
    required this.keyWords,
    required this.hints,
    required this.steps,
    required this.related,
    required this.similar,
  });

  static String letter(int i) => String.fromCharCode(65 + i);

  factory SolvePlan.of(Question q, {int? chosen, Set<String> solvedIds = const {}}) {
    final topic = Content.topicOfQuestion(q.id);
    final subject = topic == null ? null : Content.subjectOfTopic(topic.id);
    final kind = detectKind(q, subjectId: subject?.id);
    final keys = keyWordsOf(q.text);
    final related = relatedFacts(q, topic);
    final rnd = math.Random(q.id.hashCode);

    // Elenecek şıklar: öğrencinin seçtiği yanlış şık önce gider (neden yanlış olduğunu görsün).
    final wrong = [for (var i = 0; i < q.options.length; i++) if (i != q.answer) i]..shuffle(rnd);
    if (chosen != null && chosen != q.answer && wrong.remove(chosen)) wrong.insert(0, chosen);
    final firstTwo = wrong.take(math.min(2, math.max(0, wrong.length - 1))).toSet();
    final allButOne = wrong.take(math.max(0, wrong.length - 1)).toSet();

    final hints = <SolveHint>[
      SolveHint(
        tr('1. ipucu · Ne soruluyor?'),
        [
          tr('Soru türü: {0}.', [kind.label]),
          if (kind == QKind.negative) tr('Dikkat: soru kökü olumsuz. Doğru olanı değil, yanlış ya da olmayanı arıyorsun.'),
          if (keys.isNotEmpty && kind != QKind.negative) tr('Kilit sözcük: "{0}". Cevap bu sözcüğe göre değişir.', [keys.first]),
          if (kind != QKind.negative) kind.method.first else kind.method[1],
        ].join(' '),
      ),
      SolveHint(
        tr('2. ipucu · Hatırla'),
        related.isNotEmpty
            ? SolvePlan.maskAnswer(related.first, q.options[q.answer])
            : (topic != null ? tr('Bu soru "{0}" konusundan. Konunun ana kuralını hatırla: {1}', [topic.title, kind.method.last]) : kind.method.last),
      ),
      if (firstTwo.isNotEmpty)
        SolveHint(
          tr('3. ipucu · İki şıkkı ele'),
          tr('{0} şıkları kesinlikle yanlış. Kalanlar arasında düşün.', [(firstTwo.toList()..sort()).map(letter).join(', ')]),
          eliminate: firstTwo,
        ),
      if (allButOne.length > firstTwo.length)
        SolveHint(
          tr('Son ipucu · İki şık kaldı'),
          tr('Cevap kalan iki şıktan biri. Soru köküne bir kez daha bak.'),
          eliminate: allButOne,
        ),
    ];

    return SolvePlan._(
      q: q,
      topic: topic,
      subject: subject,
      kind: kind,
      keyWords: keys,
      hints: hints,
      steps: stepsOf(q),
      related: related,
      similar: similarOf(q, topic, solvedIds: solvedIds),
    );
  }

  /// Resmî açıklamadan adımlar: cümlelere bölünür, sonuna cevap eklenir.
  static List<String> stepsOf(Question q) {
    final parts = splitSteps(q.explanation);
    return [...parts, tr('Cevap: {0}) {1}', [letter(q.answer), q.options[q.answer]])];
  }

  /// Konudan, soruya en yakın bilgiler (Sınavda çıkar, hap kartları, özet).
  static List<String> relatedFacts(Question q, Topic? topic, {int max = 3}) {
    if (topic == null) return const [];
    // Cevaba ve açıklamaya ait sözcükler soru kökünden daha değerli; konunun her yerinde geçen
    // sözcükler (ör. konu adı) az değerli (IDF).
    final key = {..._tokens(q.options[q.answer]), ..._tokens(q.explanation)};
    final stem = _tokens(q.text);
    final pool = <String>[
      ...topic.mustKnow,
      for (final h in topic.haps) '${h.front} ${h.back}',
      for (final s in topic.summary) ...splitSteps(s.body),
    ];
    final toks = [for (final p in pool) _tokens(p)];
    final df = <String, int>{};
    for (final t in toks) {
      for (final w in t) {
        df[w] = (df[w] ?? 0) + 1;
      }
    }
    final title = _tokens(topic.title);
    double idf(String w) => title.contains(w) ? 0.1 : math.log(1 + pool.length / (df[w] ?? 1));
    final scored = <(double, String)>[];
    for (var i = 0; i < pool.length; i++) {
      final t = toks[i];
      if (t.isEmpty) continue;
      var sc = 0.0;
      var keyHit = 0.0;
      for (final w in t) {
        if (key.contains(w)) {
          sc += 2 * idf(w);
          keyHit += idf(w);
        }
        if (stem.contains(w)) sc += idf(w);
      }
      // Cevapla ya da açıklamayla gerçekten bağı olmayan bilgi ipucu olmaz.
      if (keyHit < 1.5 || sc < 2.5) continue;
      scored.add((sc / math.sqrt(t.length), pool[i]));
    }
    scored.sort((a, b) => b.$1.compareTo(a.$1));
    final out = <String>[];
    for (final s in scored) {
      if (out.length >= max) break;
      if (!out.contains(s.$2)) out.add(s.$2);
    }
    return out;
  }

  /// Aynı konudan benzer sorular: aynı zorluk ve henüz doğru çözülmemiş olanlar önce.
  static List<Question> similarOf(Question q, Topic? topic, {Set<String> solvedIds = const {}, int max = 3}) {
    if (topic == null) return const [];
    final target = _tokens(q.text);
    final kind = detectKind(q);
    final scores = <String, double>{};
    for (final x in topic.questions) {
      if (x.id == q.id) continue;
      final t = _tokens(x.text);
      final overlap = t.isEmpty ? 0 : t.where(target.contains).length / math.sqrt(t.length);
      scores[x.id] = overlap + (x.level == q.level ? 1.5 : 0) + (solvedIds.contains(x.id) ? -2 : 0) + (detectKind(x) == kind ? 0.8 : 0);
    }
    final others = topic.questions.where((x) => scores.containsKey(x.id)).toList()..sort((a, b) => scores[b.id]!.compareTo(scores[a.id]!));
    return others.take(max).toList();
  }

  static final _word = RegExp(r"[\p{L}\p{N}]{4,}", unicode: true);
  static final _anyWord = RegExp(r"[\p{L}\p{N}]{3,}", unicode: true);
  static const _stop = {
    'aşağı', 'hangi', 'olara', 'için', 'ile', 'bir', 'bu', 've', 'veya', 'olan', 'ise', 'gibi', 'daha', 'kadar', 'göre', 'yılın', //
    'dönem', 'devle', 'sonra', 'önce', 'arası', 'etkil', 'büyük', 'yoktu', 'vardı', 'çok', 'sağla', 'kulla', 'olmuş', 'edilm', //
    'the', 'and', 'which', 'follo', 'with', 'from', 'that', 'this', 'are', 'was', 'were',
  };

  /// Sözcük kökü: Türkçe eklerden etkilenmesin diye ilk 5 harf.
  static String _stem(String w) => w.length > 5 ? w.substring(0, 5) : w;

  static Set<String> _tokens(String s) => {
        for (final m in _word.allMatches(s.toLowerCase()))
          if (_stem(m.group(0)!) case final w when !_stop.contains(w)) w,
      };

  /// İpucu cevabı ele vermesin: doğru şıkkın sözcükleri boşlukla gizlenir ("Hatırla: boşluğu doldur").
  static String maskAnswer(String fact, String answer) {
    final a = {for (final m in _anyWord.allMatches(answer.toLowerCase())) _stem(m.group(0)!)}..removeAll(_stop);
    if (a.isEmpty) return fact;
    return fact.replaceAllMapped(_anyWord, (m) => a.contains(_stem(m.group(0)!.toLowerCase())) ? '_____' : m.group(0)!);
  }
}

/// Açıklama metnini adımlara böler (cümle sonu, satır, "1)" numaraları).
List<String> splitSteps(String text) {
  final t = text.trim();
  if (t.isEmpty) return const [];
  final lines = t.split(RegExp(r'\n+|(?<=[.!?…])\s+(?=[A-ZÇĞİÖŞÜ0-9"“(])|\s(?=\d+\)\s)'));
  return [
    for (final l in lines)
      if (l.trim().replaceFirst(RegExp(r'^\d+\)\s*'), '').trim() case final s when s.isNotEmpty) s,
  ];
}

// -----------------------------------------------------------------------------
// Yapay zekâ öğretmen anlatımı
// -----------------------------------------------------------------------------

/// Anlatım biçimi.
enum SolveMode {
  full,
  simple,
  deep;

  String get label => switch (this) {
        full => tr('Öğretmen anlatımı'),
        simple => tr('Daha basit anlat'),
        deep => tr('Derin çözüm'),
      };

  String get detail => switch (this) {
        full => tr('Adım adım çözüm, şık şık inceleme, tuzak ve benzer soru.'),
        simple => tr('Günlük dille, kısa adımlarla ve bir örnekle yeniden.'),
        deep => tr('Kuralın nedeni, ikinci çözüm yolu ve sınavda hızlı kestirme.'),
      };

  /// Derin çözüm Pro'ya özeldir (daha güçlü model).
  bool get proOnly => this == deep;
}

/// Sunucudan gelen çözüm yolu (temizlenmiş JSON olduğu gibi saklanır).
class AiSolution {
  final Map<String, dynamic> data;
  const AiSolution(this.data);

  String s(String k) => '${data[k] ?? ''}'.trim();
  List<String> list(String k) => [for (final x in (data[k] as List?) ?? const []) '$x'.trim()].where((x) => x.isNotEmpty).toList();

  List<(String, String)> get steps => [
        for (final x in (data['steps'] as List?) ?? const [])
          if (x is Map) ('${x['title'] ?? ''}'.trim(), '${x['detail'] ?? ''}'.trim()),
      ];

  /// Şık incelemesi: (harf, doğru mu, neden).
  List<(String, bool, String)> get options => [
        for (final x in (data['options'] as List?) ?? const [])
          if (x is Map) ('${x['letter'] ?? ''}', x['verdict'] == 'correct', '${x['why'] ?? ''}'.trim()),
      ];

  /// Benzer soru: (soru, şıklar, cevap, açıklama) ya da null.
  (String, List<String>, int, String)? get similar {
    final m = data['similar'];
    if (m is! Map) return null;
    final opts = [for (final o in (m['options'] as List?) ?? const []) '$o'];
    final a = (m['answer'] as num?)?.toInt() ?? -1;
    if ('${m['question'] ?? ''}'.trim().isEmpty || opts.length < 2 || a < 0 || a >= opts.length) return null;
    return ('${m['question']}', opts, a, '${m['explanation'] ?? ''}');
  }

  bool get isEmpty => steps.isEmpty && s('strategy').isEmpty;
}

class SolveAi {
  /// Çözüm yolu: uygulamadaki sorular paylaşılır (sunucu bir kez yazar, sonraki öğrenciler hak harcamaz).
  static Future<(AiSolution, AiAnswer)> solve(Progress p, Question q, int? chosen, SolveMode mode, {bool shared = true}) async {
    final t = Content.topicOfQuestion(q.id);
    final s = t == null ? null : Content.subjectOfTopic(t.id);
    final a = await SinavAi.send(p, {
      'kind': 'solve',
      'mode': mode.name,
      'shared': shared,
      'topic': t?.title ?? '',
      'subject': s?.name ?? '',
      'question': {'text': q.text, 'options': q.options, 'answer': q.answer, 'chosen': chosen, 'explanation': q.explanation},
    });
    return (AiSolution(a.data), a);
  }
}

// -----------------------------------------------------------------------------
// Çözüm defteri (cihazda)
// -----------------------------------------------------------------------------

/// Bir kayıt: hangi soru, hangi biçim, ne zaman.
class SolutionEntry {
  final String qid;
  final String mode;
  final DateTime date;
  final Map<String, dynamic> data;
  const SolutionEntry({required this.qid, required this.mode, required this.date, required this.data});

  Map<String, dynamic> toJson() => {'q': qid, 'm': mode, 'd': date.toIso8601String(), 'v': data};
  static SolutionEntry? fromJson(Object? j) {
    if (j is! Map || j['v'] is! Map) return null;
    return SolutionEntry(
      qid: '${j['q']}',
      mode: '${j['m'] ?? 'full'}',
      date: DateTime.tryParse('${j['d']}') ?? DateTime.now(),
      data: (j['v'] as Map).cast<String, dynamic>(),
    );
  }
}

/// Yapay zekâ anlatımları cihazda saklanır: tekrar açınca internet ve hak gerekmez.
/// Ücretsiz sürümde son [freeLimit] anlatım, Pro'da [proLimit] anlatım tutulur.
class SolutionBook extends ChangeNotifier {
  SolutionBook._();
  static final instance = SolutionBook._();

  static const freeLimit = 30;
  static const proLimit = 2000;

  /// Testlerde dosyaya yazılmaz.
  bool persist = !kIsWeb;
  final List<SolutionEntry> _items = [];
  bool _loaded = false;

  List<SolutionEntry> get items => List.unmodifiable(_items.reversed);
  int get limit => SinavPro.instance.isPro ? proLimit : freeLimit;

  SolutionEntry? get(String qid, String mode) {
    for (final e in _items.reversed) {
      if (e.qid == qid && e.mode == mode) return e;
    }
    return null;
  }

  Set<String> get questionIds => {for (final e in _items) e.qid};

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_cozumler.json');
  }

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    if (!persist) return;
    try {
      final f = await _file();
      if (!await f.exists()) return;
      final j = jsonDecode(await f.readAsString());
      _items
        ..clear()
        ..addAll([for (final x in (j is List ? j : const [])) ?SolutionEntry.fromJson(x)]);
      notifyListeners();
    } catch (e) {
      debugPrint('Çözüm defteri okunamadı: $e');
    }
  }

  Future<void> _save() async {
    if (!persist) return;
    try {
      final f = await _file();
      final tmp = File('${f.path}.tmp');
      await tmp.writeAsString(jsonEncode([for (final e in _items) e.toJson()]), flush: true);
      await tmp.rename(f.path);
    } catch (e) {
      debugPrint('Çözüm defteri kaydedilemedi: $e');
    }
  }

  void put(String qid, SolveMode mode, Map<String, dynamic> data) {
    // Pro ya da deneme bitince birikmiş anlatımlar topluca silinmez; yalnız yenisi en eskinin yerini alır.
    final cap = _items.length > limit ? _items.length : limit;
    _items.removeWhere((e) => e.qid == qid && e.mode == mode.name);
    _items.add(SolutionEntry(qid: qid, mode: mode.name, date: DateTime.now(), data: data));
    while (_items.length > cap) {
      _items.removeAt(0);
    }
    notifyListeners();
    _save();
  }

  void remove(String qid) {
    _items.removeWhere((e) => e.qid == qid);
    notifyListeners();
    _save();
  }

  /// Testler ve önizleme araçları için: defteri boşaltır, dosyaya yazmaz.
  void debugClear() {
    _items.clear();
    _loaded = true;
    persist = false;
  }
}
