// Nottan soru üretme: ders notunun metni ve görselleri Netice'nin küçük
// sunucusuna gönderilir; sunucu yapay zekâyla (Claude) çoktan seçmeli soru
// önerir. Öneriler bankaya kendiliğinden eklenmez, öğretmen seçip ekler.
//
// Uygulamanın yalnız bu özelliği internet kullanır. API anahtarı uygulamada
// değil, sunucudadır (sunucu/soru-uretici).

import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

import '../core/image_shrink.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import 'bank_models.dart';
import 'bank_store.dart';
import 'note_source.dart';
import 'question_style.dart';
import 'svg_figure.dart';

/// Sunucu adresi. Derlemede `--dart-define=SORU_SERVIS_URL=…` ile değiştirilebilir.
const aiServiceUrl = String.fromEnvironment('SORU_SERVIS_URL', defaultValue: 'https://netice-soru.bilgi-7ff.workers.dev');
const _appKey = 'netice-app-1';

/// Sunucuya tanıtılan uygulama anahtarı (ai_note.dart da kullanır).
const aiAppKey = _appKey;

/// Sunucuya bir istekte sorulan en fazla soru. Daha fazlası istenirse
/// uygulama bunu 20'şerlik parçalara böler.
const aiMaxPerRequest = 20;

/// Kullanıcının bir seferde isteyebileceği en fazla soru.
const aiMaxTotal = 100;

enum AiDifficulty {
  mixed,
  easy,
  medium,
  hard;

  String get label => switch (this) {
        AiDifficulty.mixed => tr('Karışık'),
        AiDifficulty.easy => Difficulty.easy.label,
        AiDifficulty.medium => Difficulty.medium.label,
        AiDifficulty.hard => Difficulty.hard.label,
      };
}

/// Üretim planı: [pcts] (kolay, orta, zor yüzdeleri, toplam 100) verilmişse
/// [count] soru bu oranla üç zorluğa paylaştırılır (ör. 20 soru, %30/%50/%20
/// → 6 kolay, 10 orta, 4 zor); verilmemişse tek zorlukla [count] soru.
List<(AiDifficulty, int)> aiDifficultyPlan(int count, AiDifficulty difficulty, {(int, int, int)? pcts}) {
  if (pcts == null) return [(difficulty, count)];
  final parts = BankStore.apportion(count, [pcts.$1, pcts.$2, pcts.$3]);
  return [
    for (final (i, d) in const [AiDifficulty.easy, AiDifficulty.medium, AiDifficulty.hard].indexed)
      if (parts[i] > 0) (d, parts[i]),
  ];
}

/// Belirli bir zorlukla istenen sorular o zorlukla etiketlenir (kitapçıkta
/// yüzdeyle seçim doğru çalışsın); karışıkta yapay zekânın etiketi kalır.
Difficulty? aiDifficultyTag(AiDifficulty d) => switch (d) {
      AiDifficulty.mixed => null,
      AiDifficulty.easy => Difficulty.easy,
      AiDifficulty.medium => Difficulty.medium,
      AiDifficulty.hard => Difficulty.hard,
    };

class AiOptions {
  final int count;
  final int choices;
  final AiDifficulty difficulty;

  /// Üretilecek soru türleri; birden çoksa sayı türlere yaklaşık eşit bölünür.
  final Set<QuestionType> types;

  /// Çocuklara (ilkokul) uygun dil: kısa cümleler, basit kelimeler, çocuğa hitap.
  final bool kids;

  /// Soru tarzı (LGS, TYT, PISA… ya da öğretmenin kendi tarzı), biçimler,
  /// düşünme düzeyleri, konu odağı ve şekil isteği.
  final QuestionStyle style;
  const AiOptions(
      {this.count = 5,
      this.choices = 5,
      this.difficulty = AiDifficulty.mixed,
      this.types = const {QuestionType.multiple},
      this.kids = false,
      this.style = const QuestionStyle()});
}

/// Sunucudaki tür adları.
const aiTypeNames = {
  QuestionType.multiple: 'multiple',
  QuestionType.trueFalse: 'true_false',
  QuestionType.fill: 'fill',
  QuestionType.open: 'open',
  QuestionType.matching: 'matching',
  QuestionType.trueFalseTable: 'tf_table',
  QuestionType.wordBank: 'word_bank',
  QuestionType.ordering: 'ordering',
};

class AiResult {
  final List<BankQuestion> questions;

  /// Notla ilgili açıklama (ör. "not kısa, 3 soru yazılabildi"); yoksa boş.
  final String problem;

  /// Yapay zekânın çizdiği şekiller (soru kimliği → SVG); kaydedilince PNG olur.
  final Map<String, String> figures;
  const AiResult(this.questions, this.problem, [this.figures = const {}]);
}

class AiException implements Exception {
  final String message;
  final bool quota;
  const AiException(this.message, {this.quota = false});
  @override
  String toString() => message;
}

/// Soru üretme hakkının seviyesi.
enum AiTier {
  /// Ücretsiz / deneme: toplam [AiUsage.trialLimit] soru.
  trial,

  /// Netice Pro (yıllık, dönem paketi, bilgisayar sürümü): ayda [AiUsage.proMonthlyLimit].
  pro,

  /// Pro + Yapay Zekâ ya da kurum lisansı: ayda [AiUsage.aiMonthlyLimit].
  ai,
}

/// Kota: seviyeye göre aylık hak ([AiTier]); bitince satın alınan ek soru
/// paketinden ([credits]) düşülür. Sayaç cihazda tutulur; sunucu da cihaz
/// başına aylık bir üst sınır uygular.
class AiUsage extends ChangeNotifier {
  AiUsage._();
  static AiUsage instance = AiUsage._();

  @visibleForTesting
  factory AiUsage.forTest() => AiUsage._();

  static const proMonthlyLimit = 50;
  static const aiMonthlyLimit = 300;
  static const trialLimit = 20;

  /// Ek soru paketiyle alınan, süresi dolmayan soru hakkı.
  int credits = 0;

  String device = '';
  String month = '';
  int monthUsed = 0;
  int trialUsed = 0;

  /// Kullanıcı, notun sunucuya gönderileceğini bir kez onayladı mı?
  bool consent = false;

  File? _file;
  bool loaded = false;

  static String monthOf(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}';

  Future<void> load({Directory? dir}) async {
    if (loaded && dir == null) return;
    try {
      final base = dir ?? await getApplicationSupportDirectory();
      _file = File('${base.path}${Platform.pathSeparator}soru_uretici.json');
      if (await _file!.exists()) {
        final j = jsonDecode(await _file!.readAsString()) as Map<String, dynamic>;
        device = j['device'] as String? ?? '';
        month = j['month'] as String? ?? '';
        monthUsed = (j['monthUsed'] as num?)?.toInt() ?? 0;
        trialUsed = (j['trialUsed'] as num?)?.toInt() ?? 0;
        consent = j['consent'] as bool? ?? false;
        credits = (j['credits'] as num?)?.toInt() ?? 0;
      }
    } catch (_) {}
    if (device.isEmpty) {
      final r = math.Random.secure();
      device = List.generate(24, (_) => '0123456789abcdefghijklmnopqrstuvwxyz'[r.nextInt(36)]).join();
      await _save();
    }
    loaded = true;
    notifyListeners();
  }

  /// Bekleyen son kayıt (testler klasörü silmeden önce bekler).
  Future<void> get saved => _saving;
  Future<void> _saving = Future.value();

  Future<void> _save() => _saving = _saving.then((_) => _write());

  Future<void> _write() async {
    try {
      await _file?.parent.create(recursive: true);
      await _file?.writeAsString(jsonEncode({
        'device': device,
        'month': month,
        'monthUsed': monthUsed,
        'trialUsed': trialUsed,
        'consent': consent,
        'credits': credits,
      }));
    } catch (_) {}
  }

  /// Bu cihazda hangi seviye geçerli?
  static AiTier tierOf(AppStore s) {
    if (s.hasAiPlan || s.hasLicense) return AiTier.ai;
    if (AppStore.proFreeOnThisPlatform || s.hasSubscription || s.hasTermPass) return AiTier.pro;
    return AiTier.trial;
  }

  /// Seviyenin aylık (denemede toplam) hakkı.
  static int limitOf(AiTier t) => switch (t) {
        AiTier.trial => trialLimit,
        AiTier.pro => proMonthlyLimit,
        AiTier.ai => aiMonthlyLimit,
      };

  int usedThisMonth([DateTime? now]) => month == monthOf(now ?? DateTime.now()) ? monthUsed : 0;

  /// Seviyenin kalan hakkı (ek paket hariç).
  int planRemaining(AiTier t, [DateTime? now]) =>
      math.max(0, t == AiTier.trial ? trialLimit - trialUsed : limitOf(t) - usedThisMonth(now));

  /// Kalan toplam hak: seviye + ek paket.
  int remaining(AiTier t, [DateTime? now]) => planRemaining(t, now) + credits;

  void record(int n, AiTier t, [DateTime? now]) {
    if (n <= 0) return;
    final fromPlan = math.min(n, planRemaining(t, now));
    final fromCredits = math.min(n - fromPlan, credits);
    final m = monthOf(now ?? DateTime.now());
    if (month != m) {
      month = m;
      monthUsed = 0;
    }
    monthUsed += n;
    if (t == AiTier.trial) trialUsed += fromPlan;
    credits -= fromCredits;
    _save();
    notifyListeners();
  }

  /// Ek soru paketi alındı.
  void addCredits(int n) {
    if (n <= 0) return;
    credits += n;
    _save();
    notifyListeners();
  }

  /// Sunucunun bildirdiği aylık kullanım (cihazdaki sayaçtan büyükse).
  void syncServer(int used, [DateTime? now]) {
    final m = monthOf(now ?? DateTime.now());
    if (month != m) {
      month = m;
      monthUsed = 0;
    }
    if (used > monthUsed) {
      monthUsed = used;
      _save();
      notifyListeners();
    }
  }

  void giveConsent() {
    consent = true;
    _save();
    notifyListeners();
  }
}

/// Görseli sunucuya uygun boyuta getirir (en uzun kenar 1568 px, JPEG).
/// Görselleri ayrı iş parçacığında küçültüp base64'e çevirir. Ayrı fonksiyon:
/// kapanış yalnız görselleri taşısın (çağıranın durumu gönderilemez).
/// Önce telefonun çözücüsüyle küçültülür (büyük fotoğraflar tam boyut
/// açılınca "Out of Memory" veriyordu); açılamayanlar eski yoldan.
Future<List<String>> shrinkAllForAi(List<Uint8List> raws) async {
  final pre = [for (final b in raws) await decodeScaledImage(b, 1568)];
  return Isolate.run(() => [
        for (var i = 0; i < raws.length; i++)
          base64Encode(pre[i] == null ? shrinkForAi(raws[i]) : Uint8List.fromList(img.encodeJpg(pre[i]!, quality: 82))),
      ]);
}

Uint8List shrinkForAi(Uint8List bytes) {
  final im = img.decodeImage(bytes);
  if (im == null) return bytes;
  const maxSide = 1568;
  final big = math.max(im.width, im.height);
  final out = big > maxSide
      ? img.copyResize(im,
          width: im.width >= im.height ? maxSide : null,
          height: im.height > im.width ? maxSide : null,
          interpolation: img.Interpolation.average)
      : im;
  return Uint8List.fromList(img.encodeJpg(out, quality: 82));
}

/// Sunucuya gidecek istek gövdesi.
Map<String, dynamic> aiRequestBody(BankNote note, AiOptions o, {List<String> images = const [], List<String> avoid = const []}) => {
      'count': o.count,
      'choices': o.choices,
      'difficulty': o.difficulty.name,
      'types': [for (final t in QuestionType.values) if (o.types.contains(t)) aiTypeNames[t]],
      'lang': L10n.code,
      if (o.kids) 'audience': 'kids',
      ...o.style.toRequest(),
      'avoid': avoid,
      'note': {
        'title': note.title,
        'subject': note.subject,
        'grade': note.grade,
        'topic': note.topic,
        'outcome': note.outcome,
        'text': note.body.length > 60000 ? note.body.substring(0, 60000) : note.body,
        'images': [for (final d in images) {'type': 'image/jpeg', 'data': d}],
      },
    };

/// Sunucu yanıtını bankaya eklenebilecek taslak sorulara çevirir.
AiResult parseAiResponse(Map<String, dynamic> j, BankNote note, BankStore store, {DateTime? now}) {
  final t = now ?? DateTime.now();
  final tag = tr('yapay zekâ');
  final list = <BankQuestion>[];
  final figures = <String, String>{};
  for (final raw in (j['questions'] as List?) ?? const []) {
    if (raw is! Map) continue;
    final type = aiTypeNames.entries.where((e) => e.value == raw['type']).firstOrNull?.key ?? QuestionType.multiple;
    final withChoices = type == QuestionType.multiple || type == QuestionType.matching || type == QuestionType.wordBank;
    final choices = withChoices ? [for (final c in (raw['choices'] as List?) ?? const []) '$c'] : <String>[];
    final correct = (raw['correct'] as num?)?.toInt() ?? -1;
    final text = '${raw['text'] ?? ''}'.trim();
    final answer = '${raw['answer'] ?? ''}'.trim();
    final items = type.hasItems ? [for (final c in (raw['items'] as List?) ?? const []) '$c'.trim()] : <String>[];
    final keys = type.grouped ? [for (final k in (raw['item_keys'] as List?) ?? const []) (k as num).toInt()] : <int>[];
    if (text.isEmpty) continue;
    final ok = switch (type) {
      QuestionType.multiple => choices.length >= 2 && correct >= 0 && correct < choices.length,
      QuestionType.trueFalse => correct == 0 || correct == 1,
      QuestionType.matching || QuestionType.wordBank =>
        items.length >= 2 && keys.length == items.length && choices.length >= 2 && choices.length <= 5 && keys.every((k) => k >= 0 && k < choices.length),
      QuestionType.trueFalseTable => items.length >= 2 && keys.length == items.length && keys.every((k) => k == 0 || k == 1),
      QuestionType.ordering => items.length >= 3,
      _ => answer.isNotEmpty,
    };
    if (!ok) continue;
    // Yapay zekânın verdiği alt konu: notta konu varsa kazanım olarak,
    // yoksa konu olarak yazılır (cevap anahtarında konu dağılımı için).
    final sub = '${raw['topic'] ?? ''}'.trim();
    final q = BankQuestion(
      id: BankStore.newId('q'),
      subject: note.subject,
      grade: note.grade,
      topic: note.topic.trim().isNotEmpty ? note.topic : sub,
      outcome: note.outcome.trim().isNotEmpty ? note.outcome : (note.topic.trim().isNotEmpty ? sub : ''),
      difficulty: switch (raw['difficulty']) {
        'easy' => Difficulty.easy,
        'hard' => Difficulty.hard,
        _ => Difficulty.medium,
      },
      type: type,
      text: text,
      choices: choices,
      choiceCount: switch (type) {
        QuestionType.multiple || QuestionType.matching || QuestionType.wordBank => choices.length,
        QuestionType.trueFalse || QuestionType.trueFalseTable => 2,
        QuestionType.ordering => 4,
        _ => 5,
      },
      correct: type == QuestionType.multiple || type == QuestionType.trueFalse ? {correct} : const {},
      answerText: type.optical ? '' : answer,
      items: items,
      itemKeys: keys,
      solution: '${raw['solution'] ?? ''}'.trim(),
      cognitive: CognitiveLevel.values.asNameMap()[raw['cognitive']] ?? CognitiveLevel.none,
      tags: [...note.tags.where((x) => x != tag), tag],
      source: note.displayTitle,
      created: t,
      updated: t,
    );
    // Soru nottaki belli bir metne dayanıyorsa (yazma örneği, mektup,
    // diyalog…) o metin okuma parçası olarak sorunun üstünde gösterilir;
    // yoksa öğrenci "örnekteki kişi…" diye neyin sorulduğunu göremez.
    final passageText = '${raw['passage'] ?? ''}'.trim();
    final withPassage =
        passageText.isEmpty ? q : q.copyWith(passageId: store.passageForText(passageText, subject: note.subject).id, updated: q.updated);
    final svg = '${raw['figure_svg'] ?? ''}'.trim();
    if (svg.startsWith('<svg')) figures[q.id] = svg;
    // Kaynak: notun hangi bölümü, hangi cümlesi (cevap anahtarında gösterilir).
    list.add(withNoteSource(
      withPassage,
      note,
      hintQuote: '${raw['source_quote'] ?? ''}',
      hintSection: '${raw['source_section'] ?? ''}',
      image: (raw['source_image'] as num?)?.toInt() ?? 0,
    ));
  }
  return AiResult(balanceAnswers(list, seed: t.microsecondsSinceEpoch), '${j['problem'] ?? ''}'.trim(), figures);
}

/// Doğru şıkları harflere eşit dağıtır (ör. 20 soru, 5 şık → her harf 4 kez).
/// Şıkların yeri değiştirilir; soru ve cevap anlamı aynı kalır.
List<BankQuestion> balanceAnswers(List<BankQuestion> qs, {int seed = 1}) {
  final rnd = math.Random(seed);
  final byCount = <int, List<int>>{};
  for (var i = 0; i < qs.length; i++) {
    final q = qs[i];
    if (q.type == QuestionType.multiple && q.choices.length >= 2 && q.correct.length == 1) {
      byCount.putIfAbsent(q.choices.length, () => []).add(i);
    }
  }
  final out = [...qs];
  byCount.forEach((n, idx) {
    final targets = [for (var k = 0; k < idx.length; k++) k % n]..shuffle(rnd);
    for (var k = 0; k < idx.length; k++) {
      final q = out[idx[k]];
      final from = q.correct.first, to = targets[k];
      if (from == to) continue;
      final ch = [...q.choices];
      final tmp = ch[from];
      ch[from] = ch[to];
      ch[to] = tmp;
      out[idx[k]] = q.copyWith(choices: ch, correct: {to});
    }
  });
  return out;
}

/// Notun metni ve görsellerinden soru önerileri ister.
Future<AiResult> generateAiQuestions(
  BankNote note,
  AiOptions o, {
  required BankStore store,
  required AiUsage usage,
  required AiTier tier,
  List<String> alsoAvoid = const [],
  List<Uint8List> pageImages = const [],
  http.Client? client,
  String? url,
}) async {
  final base = (url ?? aiServiceUrl).trim();
  if (base.isEmpty) {
    throw AiException(tr('Soru üretme hizmeti henüz açılmadı. Yakında kullanılabilecek.'));
  }
  if (!usage.loaded || usage.device.isEmpty) await usage.load();
  if (usage.remaining(tier) < o.count) {
    throw AiException(quotaMessage(tier), quota: true);
  }

  // Görseller (en fazla 6) küçültülüp gönderilir.
  // Yazısı okunamayan (taranmış) belgelerde orijinalin sayfaları gönderilir.
  final raws = [
    ...[for (final id in note.imageIds) store.imageBytes(id)].whereType<Uint8List>(),
    ...pageImages,
  ].take(6).toList();
  final images = raws.isEmpty ? const <String>[] : await shrinkAllForAi(raws);
  if (note.body.trim().length < 40 && images.isEmpty) {
    throw AiException(tr('Not çok kısa. Soru üretmek için biraz daha metin ya da bir görsel ekleyin.'));
  }

  // Bankada bu konudaki sorular tekrar edilmesin.
  // Aynı seferde önceki parçalarda üretilenler de tekrar edilmesin.
  final avoid = [
    ...alsoAvoid.reversed,
    ...[
      for (final q in store.questions)
        if (q.topicLabel.isNotEmpty && q.topicLabel == note.topicLabel && q.text.trim().isNotEmpty) q.text.trim(),
    ].reversed,
  ].take(30).toList();

  final c = client ?? http.Client();
  http.Response r;
  try {
    r = await c
        .post(
          Uri.parse('${base.replaceAll(RegExp(r'/+$'), '')}/uret'),
          headers: {
            'content-type': 'application/json',
            'x-netice-app': _appKey,
            'x-netice-device': usage.device,
          },
          body: jsonEncode(aiRequestBody(note, o, images: images, avoid: avoid)),
        )
        .timeout(const Duration(seconds: 300));
  } on SocketException {
    throw AiException(tr('İnternet bağlantısı yok. Soru üretmek için internete bağlanın.'));
  } on http.ClientException {
    throw AiException(tr('İnternet bağlantısı yok. Soru üretmek için internete bağlanın.'));
  } catch (_) {
    throw AiException(tr('Sunucu zamanında yanıt vermedi. Daha az soruyla yeniden deneyin.'));
  } finally {
    if (client == null) c.close();
  }

  Map<String, dynamic> j;
  try {
    j = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
  } catch (_) {
    throw AiException(tr('Sunucudan beklenmeyen yanıt geldi. Biraz sonra yeniden deneyin.'));
  }
  if (r.statusCode != 200) {
    final code = j['error'];
    if (code == 'quota') {
      usage.syncServer((j['used'] as num?)?.toInt() ?? AiUsage.aiMonthlyLimit);
    }
    throw AiException(
      switch (code) {
        'quota' => tr('Bu ayki soru üretme hakkınız doldu. Gelecek ay yenilenir.'),
        'busy' => tr('Hizmet şu an çok yoğun. Biraz sonra yeniden deneyin.'),
        'too_short' => tr('Not çok kısa. Soru üretmek için biraz daha metin ya da bir görsel ekleyin.'),
        'refused' => tr('Bu nottan soru üretilemedi. Notun ders içeriği olduğundan emin olun.'),
        'incomplete' => tr('Yanıt yarım kaldı. Daha az soruyla yeniden deneyin.'),
        'not_configured' => tr('Soru üretme hizmeti henüz açılmadı. Yakında kullanılabilecek.'),
        _ => tr('Sorular üretilemedi. Biraz sonra yeniden deneyin.'),
      },
      quota: code == 'quota',
    );
  }
  final parsed = parseAiResponse(j, note, store);
  final result = parsed.figures.isEmpty ? parsed : AiResult(await attachFigures(parsed, store), parsed.problem);
  usage.record(result.questions.length, tier);
  final used = (j['used'] as num?)?.toInt();
  if (used != null) usage.syncServer(used);
  return result;
}

/// Çizilen şekilleri PNG'ye çevirip soru görseli olarak bağlar.
Future<List<BankQuestion>> attachFigures(AiResult r, BankStore store) async {
  final out = <BankQuestion>[];
  for (final q in r.questions) {
    final svg = r.figures[q.id];
    final png = svg == null ? null : await svgToPng(svg);
    out.add(png == null ? q : q.copyWith(imageId: await store.saveImage(png)));
  }
  return out;
}

/// Hak dolduğunda gösterilecek açıklama.
String quotaMessage(AiTier t) => switch (t) {
      AiTier.trial => tr('Deneme hakkınız doldu. Netice Pro ile her ay {0} soru üretebilir, ek soru paketi alabilirsiniz.', [AiUsage.proMonthlyLimit]),
      AiTier.pro => tr('Bu ayki {0} soruluk hakkınız doldu. Ek soru paketi alabilir ya da ayda {1} soru için Pro + Yapay Zekâ\'ya geçebilirsiniz.',
          [AiUsage.proMonthlyLimit, AiUsage.aiMonthlyLimit]),
      AiTier.ai => tr('Bu ayki soru üretme hakkınız doldu. Ek soru paketi alabilir ya da gelecek ayı bekleyebilirsiniz.'),
    };
