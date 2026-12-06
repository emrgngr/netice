// Yapay zekâyla sıfırdan ders notu: öğretmen konuyu yazar; sunucu güvenilir
// kaynakları internette arar ve notu [1], [2] atıflarıyla yazar. Kaynakçaya
// yalnız gerçekten bulunan adresler girer. Not, öğretmenin adıyla kaydedilir.

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../l10n/l10n.dart';
import 'ai_questions.dart';
import 'bank_models.dart';
import 'bank_store.dart';

/// Not türü (sunucudaki adlarla aynı).
enum AiNoteKind {
  lecture,
  summary,
  tip,
  worksheet,
  lessonPlan,
  studyGuide,
  qa,
  caseStudy;

  String get server => switch (this) {
        AiNoteKind.lessonPlan => 'lesson_plan',
        AiNoteKind.studyGuide => 'study_guide',
        AiNoteKind.caseStudy => 'case_study',
        _ => name,
      };

  String get label => switch (this) {
        AiNoteKind.lecture => tr('Konu anlatımı'),
        AiNoteKind.summary => tr('Konu özeti'),
        AiNoteKind.tip => tr('Hap bilgi'),
        AiNoteKind.worksheet => tr('Çalışma kâğıdı'),
        AiNoteKind.lessonPlan => tr('Ders planı'),
        AiNoteKind.studyGuide => tr('Sınava hazırlık rehberi'),
        AiNoteKind.qa => tr('Soru-cevap'),
        AiNoteKind.caseStudy => tr('Örnek olay'),
      };

  NoteKind get noteKind => this == AiNoteKind.tip ? NoteKind.tip : NoteKind.summary;
}

enum AiNoteLength {
  short,
  medium,
  long,
  veryLong;

  String get server => this == AiNoteLength.veryLong ? 'very_long' : name;

  String get label => switch (this) {
        AiNoteLength.short => tr('Kısa (1 sayfa)'),
        AiNoteLength.medium => tr('Orta (2–3 sayfa)'),
        AiNoteLength.long => tr('Uzun (4–5 sayfa)'),
        AiNoteLength.veryLong => tr('Çok uzun (6–8 sayfa)'),
      };

  /// Kotadan düşen hak (soru hakkı cinsinden).
  int get cost => this == AiNoteLength.veryLong ? 8 : 5;
}

/// Notta olabilecek ekler.
const aiNoteExtras = ['examples', 'glossary', 'summary', 'check', 'misconceptions', 'activities', 'timeline', 'formulas', 'real_life', 'differentiation'];

String aiNoteExtraLabel(String e) => switch (e) {
      'examples' => tr('Çözümlü örnekler'),
      'glossary' => tr('Kavramlar sözlüğü'),
      'summary' => tr('Sonda özet'),
      'check' => tr('Kendini sına soruları'),
      'misconceptions' => tr('Sık yapılan yanlışlar'),
      'activities' => tr('Sınıf etkinlikleri'),
      'timeline' => tr('Zaman çizelgesi / adımlar'),
      'formulas' => tr('Formül / kural kutusu'),
      'real_life' => tr('Günlük hayatla bağlantı'),
      'differentiation' => tr('Destek ve zenginleştirme'),
      _ => e,
    };

/// Öğretmenin kendi kaynağı (kütüphanedeki bir not ya da yapıştırılan metin).
class AiNoteMaterial {
  final String title;
  final String text;
  const AiNoteMaterial(this.title, this.text);
}

class AiNoteOptions {
  final String topic;
  final String subject;
  final String grade;
  final String curriculum;
  final String outcomes;
  final AiNoteKind kind;
  final AiNoteLength length;
  final Set<String> extras;
  final bool web;
  final bool kids;
  final String instructions;

  /// Öğretmenin kendi not tarzı (tarif ve örnek).
  final String styleDescription;
  final String styleExample;
  final List<AiNoteMaterial> materials;

  const AiNoteOptions({
    required this.topic,
    this.subject = '',
    this.grade = '',
    this.curriculum = '',
    this.outcomes = '',
    this.kind = AiNoteKind.lecture,
    this.length = AiNoteLength.medium,
    this.extras = const {'examples', 'glossary', 'summary'},
    this.web = true,
    this.kids = false,
    this.instructions = '',
    this.styleDescription = '',
    this.styleExample = '',
    this.materials = const [],
  });
}

Map<String, dynamic> aiNoteRequestBody(AiNoteOptions o) {
  var left = 60000;
  final mats = <Map<String, String>>[];
  for (final m in o.materials.take(4)) {
    if (left <= 200) break;
    final t = m.text.trim();
    final cut = t.length > left ? t.substring(0, left) : t;
    left -= cut.length;
    mats.add({'title': m.title, 'text': cut});
  }
  return {
    'mode': 'note',
    'topic': o.topic.trim(),
    'subject': o.subject.trim(),
    'grade': o.grade.trim(),
    'curriculum': o.curriculum.trim(),
    'outcomes': o.outcomes.trim(),
    'kind': o.kind.server,
    'length': o.length.server,
    'extras': [for (final e in aiNoteExtras) if (o.extras.contains(e)) e],
    'lang': L10n.code,
    'web': o.web,
    if (o.kids) 'audience': 'kids',
    if (o.instructions.trim().isNotEmpty) 'instructions': o.instructions.trim(),
    if (o.styleDescription.trim().isNotEmpty || o.styleExample.trim().isNotEmpty)
      'custom_style': {'description': o.styleDescription.trim(), 'example': o.styleExample.trim()},
    'materials': mats,
  };
}

/// Başlıktaki "1." gibi numarayı atar (biz yeniden numaralarız).
String _heading(String h) {
  var s = h.replaceFirst(RegExp(r'^\s*\d+(\.\d+)*[.)]?\s+'), '').trim().replaceAll(RegExp(r'[.:;,?!]+$'), '').trim();
  // Kütüphanenin başlık kuralı: en fazla ~70 karakter (numarayla).
  if (s.length > 64) {
    final cut = s.substring(0, 64);
    final sp = cut.lastIndexOf(' ');
    s = sp > 30 ? cut.substring(0, sp) : cut;
  }
  return s;
}

/// Bölüm metnindeki "1. adım" satırları "(1) adım" olur: başlık sanılmasın.
String _body(String b) => b.replaceAllMapped(RegExp(r'^(\s*)(\d+)[.)]\s+', multiLine: true), (m) => '${m[1]}(${m[2]}) ');

/// Sunucu yanıtını kütüphaneye eklenecek nota çevirir.
BankNote parseAiNote(Map<String, dynamic> j, AiNoteOptions o, {required String author, DateTime? now}) {
  final t = now ?? DateTime.now();
  final b = StringBuffer();
  final intro = '${j['intro'] ?? ''}'.trim();
  if (intro.isNotEmpty) b.writeln('${_body(intro)}\n');
  var n = 0;
  for (final s in (j['sections'] as List?) ?? const []) {
    if (s is! Map) continue;
    final h = _heading('${s['heading'] ?? ''}');
    final body = _body('${s['body'] ?? ''}'.trim());
    if (h.isEmpty && body.isEmpty) continue;
    if (h.isNotEmpty) b.writeln('${++n}. $h');
    if (body.isNotEmpty) b.writeln('$body\n');
  }
  final terms = [
    for (final k in (j['key_terms'] as List?) ?? const [])
      if (k is Map && '${k['term'] ?? ''}'.trim().isNotEmpty) '• ${'${k['term']}'.trim()}: ${'${k['definition'] ?? ''}'.trim()}',
  ];
  if (terms.isNotEmpty) b.writeln('${++n}. ${tr('Anahtar kavramlar')}\n${terms.join('\n')}\n');
  final sum = [for (final x in (j['summary'] as List?) ?? const []) if ('$x'.trim().isNotEmpty) '• ${'$x'.trim()}'];
  if (sum.isNotEmpty) b.writeln('${++n}. ${tr('Özet')}\n${sum.join('\n')}\n');

  final refs = <NoteRef>[];
  for (final s in (j['sources'] as List?) ?? const []) {
    if (s is! Map) continue;
    final url = '${s['url'] ?? ''}'.trim();
    final age = '${s['page_age'] ?? ''}';
    final year = RegExp(r'(19|20)\d{2}').firstMatch(age)?.group(0) ?? '';
    refs.add(NoteRef(
      title: '${s['title'] ?? ''}'.trim(),
      url: url,
      year: year,
      accessed: url.isEmpty ? null : t,
      kind: s['material'] == true || url.isEmpty ? RefKind.material : RefKind.web,
      authors: s['material'] == true ? author : '',
    ));
  }
  final title = '${j['title'] ?? ''}'.trim();
  return BankNote(
    id: BankStore.newId('n'),
    kind: o.kind.noteKind,
    subject: o.subject.trim(),
    grade: o.grade.trim(),
    topic: o.topic.trim(),
    outcome: o.outcomes.trim().split('\n').first.trim(),
    title: title.isNotEmpty ? title : o.topic.trim(),
    body: b.toString().trim(),
    tags: [tr('yapay zekâ'), o.kind.label],
    origin: NoteOrigin.written,
    author: author.trim(),
    refs: refs,
    citeStyle: CitationStyle.forLanguage(L10n.code),
    created: t,
    updated: t,
  );
}

class AiNoteResult {
  final BankNote note;

  /// İnternette kaynak bulunabildi mi?
  final bool web;
  const AiNoteResult(this.note, this.web);
}

/// Notu yazdırır. Kota: notun uzunluğuna göre 5 ya da 8 soru hakkı.
Future<AiNoteResult> writeAiNote(
  AiNoteOptions o, {
  required String author,
  required AiUsage usage,
  required AiTier tier,
  http.Client? client,
  String? url,
}) async {
  final base = (url ?? aiServiceUrl).trim();
  if (base.isEmpty) throw AiException(tr('Yapay zekâ hizmeti henüz açılmadı. Yakında kullanılabilecek.'));
  if (o.topic.trim().length < 3) throw AiException(tr('Notun konusunu yazın.'));
  if (!usage.loaded || usage.device.isEmpty) await usage.load();
  final cost = o.length.cost;
  if (usage.remaining(tier) < cost) throw AiException(quotaMessage(tier), quota: true);
  final c = client ?? http.Client();
  http.Response r;
  try {
    r = await c
        .post(
          Uri.parse('${base.replaceAll(RegExp(r'/+$'), '')}/uret'),
          headers: {'content-type': 'application/json', 'x-netice-app': aiAppKey, 'x-netice-device': usage.device},
          body: jsonEncode(aiNoteRequestBody(o)),
        )
        .timeout(const Duration(seconds: 420));
  } on SocketException {
    throw AiException(tr('İnternet bağlantısı yok. Yapay zekâ için internete bağlanın.'));
  } on http.ClientException {
    throw AiException(tr('İnternet bağlantısı yok. Yapay zekâ için internete bağlanın.'));
  } catch (_) {
    throw AiException(tr('Sunucu zamanında yanıt vermedi. Daha kısa bir notla yeniden deneyin.'));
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
    if (code == 'quota') usage.syncServer((j['used'] as num?)?.toInt() ?? AiUsage.aiMonthlyLimit);
    throw AiException(
      switch (code) {
        'quota' => tr('Bu ayki yapay zekâ hakkınız doldu. Gelecek ay yenilenir.'),
        'busy' => tr('Hizmet şu an çok yoğun. Biraz sonra yeniden deneyin.'),
        'too_short' => tr('Notun konusunu yazın.'),
        'too_long' => tr('Kaynak metinleriniz çok uzun. Daha az ya da kısa kaynak seçin.'),
        'refused' => tr('Bu konuda not yazılamadı. Konuyu ders konusu olarak yazın.'),
        'incomplete' => tr('Yanıt yarım kaldı. Daha kısa bir notla yeniden deneyin.'),
        'not_configured' => tr('Yapay zekâ hizmeti henüz açılmadı. Yakında kullanılabilecek.'),
        _ => tr('Not yazılamadı. Biraz sonra yeniden deneyin.'),
      },
      quota: code == 'quota',
    );
  }
  final note = parseAiNote(j, o, author: author);
  usage.record((j['cost'] as num?)?.toInt() ?? cost, tier);
  final used = (j['used'] as num?)?.toInt();
  if (used != null) usage.syncServer(used);
  return AiNoteResult(note, j['web'] == true);
}
