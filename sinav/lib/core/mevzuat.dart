import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'content.dart';
import 'models.dart';

/// Mevzuat güncellemeleri: anayasa, kanun ya da yönetmelik değişince
/// kullanıcıya ana sayfada bilgi kartı çıkar; değişiklik yüzünden artık yanlış
/// olan sorular testlerden, denemelerden ve pratikten kaldırılır.
///
/// Liste `reklamlar` dalındaki surum/mevzuat.json dosyasından okunur
/// ("Mevzuat değişikliğini duyur" iş akışı yazar). Son okunan liste cihazda
/// saklanır: internet olmasa da kaldırılan sorular gizli kalır.
class MevzuatUpdate {
  final String id;
  final String date; // yyyy-mm-dd
  final String title;
  final String text;
  final List<String> topics; // konu (ya da ders) kimlikleri
  final List<String> invalidQuestions;
  final String source;

  const MevzuatUpdate({
    required this.id,
    required this.date,
    required this.title,
    required this.text,
    this.topics = const [],
    this.invalidQuestions = const [],
    this.source = '',
  });

  /// Etkilenen konuların adları (uygulamada olmayan kimlikler atlanır).
  List<String> get topicTitles => [
        for (final id in topics)
          if (Content.topic(id) case final t?) t.title else if (_subject(id) case final s?) s.name,
      ];

  static Subject? _subject(String id) => Content.subjects.where((s) => s.id == id).firstOrNull;

  /// Bu güncelleme kullanıcının sınavlarını ilgilendiriyor mu? Konusu
  /// verilmemişse ya da konuları uygulamada hiç yoksa herkese gösterilir;
  /// konuları başka sınavlara aitse gösterilmez.
  bool relevantFor(Iterable<String> examIds) {
    final known = topics.where((id) => Content.topic(id) != null || _subject(id) != null).toList();
    if (known.isEmpty) return true;
    final mine = <String>{
      for (final e in examIds)
        for (final s in Content.subjectsOf(e)) ...[s.id, for (final t in s.topics) t.id],
    };
    return known.any(mine.contains);
  }
}

/// mevzuat.json: {"guncellemeler": [{"id", "tarih", "baslik", "metin", "konular", "gecersizSorular", "kaynak"}]}.
/// Bozuk girişler atlanır; en yeni önce sıralanır.
List<MevzuatUpdate> parseMevzuat(Object? json) {
  final list = json is Map ? json['guncellemeler'] : null;
  if (list is! List) return const [];
  List<String> strs(Object? v) => [
        if (v is List)
          for (final x in v)
            if (x is String && x.trim().isNotEmpty) x.trim(),
      ];
  final out = <MevzuatUpdate>[];
  final ids = <String>{};
  for (final e in list) {
    if (e is! Map) continue;
    final id = e['id'], title = e['baslik'];
    if (id is! String || id.isEmpty || title is! String || title.isEmpty || !ids.add(id)) continue;
    out.add(MevzuatUpdate(
      id: id,
      date: '${e['tarih'] ?? ''}',
      title: title,
      text: '${e['metin'] ?? ''}',
      topics: strs(e['konular']),
      invalidQuestions: strs(e['gecersizSorular']),
      source: '${e['kaynak'] ?? ''}',
    ));
  }
  out.sort((a, b) => b.date.compareTo(a.date));
  return out;
}

class MevzuatService extends ChangeNotifier {
  MevzuatService._();
  static final instance = MevzuatService._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/mevzuat.json';

  List<MevzuatUpdate> updates = const [];

  /// Kaldırılan soruların kimlikleri (tüm güncellemelerden).
  Set<String> invalid = const {};

  void _apply(Object? json) {
    updates = parseMevzuat(json);
    invalid = {for (final u in updates) ...u.invalidQuestions};
    notifyListeners();
  }

  /// Testler ve önizleme için.
  void debugSet(Object? json) => _apply(json);

  bool isValid(Question q) => !invalid.contains(q.id);

  /// Konudan kaldırılan soru sayısı.
  int removedIn(Topic t) => invalid.isEmpty ? 0 : t.questions.where((q) => invalid.contains(q.id)).length;

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_mevzuat.json');
  }

  bool _started = false;

  /// Açılışta çağrılır (beklenmez): önce cihazdaki son liste, sonra internetten yenisi.
  Future<void> load() async {
    if (_started) return;
    _started = true;
    try {
      final f = await _file();
      if (await f.exists()) _apply(jsonDecode(await f.readAsString()));
    } catch (_) {}
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final r = await http
          .get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}'))
          .timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final body = utf8.decode(r.bodyBytes);
      final j = jsonDecode(body);
      if (j is! Map) return;
      _apply(j);
      final f = await _file();
      await f.writeAsString(body, flush: true);
    } catch (_) {
      // İnternet yok: cihazdaki son liste geçerli kalır.
    }
  }
}

/// Mevzuat değişikliğiyle kaldırılan sorular çıkarılmış liste. Soru çekilen her
/// yerde (konu testi, deneme, günlük paket, düello, defter...) kullanılır.
List<Question> validQuestions(Iterable<Question> qs) {
  final bad = MevzuatService.instance.invalid;
  return bad.isEmpty ? qs.toList() : [for (final q in qs) if (!bad.contains(q.id)) q];
}
