/// Arama kutusunda otomatik tamamlama: kullanıcı yazmaya başlayınca en sık
/// geçen kelime ve ifadeleri, konu adlarını ve kendi aramalarını önerir;
/// en iyi önerinin devamı kutuda soluk yazıyla görünür (Tab ya da → ile tamamlanır).
///
/// Öneri listesi içerikten üretilir (tool/arama/oneriler.py → assets/arama/oneriler.tsv);
/// kullanıcının aramaları cihazda saklanır (internet gerekmez, hiçbir yere gönderilmez).
library;

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

import 'search.dart';

/// Önerinin türü (simge ve sıralama için).
enum SuggestKind { recent, topic, subject, hap, phrase, feature, exam, term }

class Suggestion {
  final String text;
  final SuggestKind kind;

  /// Sıklık puanı (içerikte ne kadar çok geçtiği).
  final double base;
  final String folded;
  late final List<String> words = folded.split(' ');

  Suggestion(this.text, this.kind, this.base, [String? folded]) : folded = folded ?? foldSearch(text);
}

class SearchSuggest extends ChangeNotifier {
  SearchSuggest._();
  static final instance = SearchSuggest._();

  final List<Suggestion> _items = [];
  final Map<String, Suggestion> _extra = {}; // çalışırken eklenenler (özellikler, sınavlar, terimler)

  /// Kullanıcının aramaları: katlanmış metin → (yazılış, sayı).
  final Map<String, (String, int)> _history = {};
  final List<String> _recent = [];
  bool _loaded = false;
  Future<void>? _loading;

  bool get loaded => _loaded;

  /// Son aramalar (en yeni önce).
  List<String> get recent => List.unmodifiable(_recent);

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    try {
      final tsv = await rootBundle.loadString('assets/arama/oneriler.tsv');
      final rows = await compute(_parse, tsv);
      for (final (t, s, k, f) in rows) {
        _items.add(Suggestion(t, k, s, f));
      }
    } catch (e) {
      debugPrint('Arama önerileri yüklenemedi: $e');
    }
    try {
      final f = await _file();
      if (await f.exists()) {
        final j = jsonDecode(await f.readAsString()) as Map;
        for (final e in (j['h'] as Map? ?? {}).entries) {
          final v = e.value as List;
          _history[e.key as String] = (v[0] as String, (v[1] as num).toInt());
        }
        _recent.addAll([for (final x in (j['r'] as List? ?? [])) x as String]);
      }
    } catch (e) {
      debugPrint('Arama geçmişi okunamadı: $e');
    }
    _loaded = true;
    notifyListeners();
  }

  /// Ayrı iş parçacığında: satırları okur ve aramaya hazır (katlanmış) biçimi üretir.
  static List<(String, double, SuggestKind, String)> _parse(String tsv) {
    final out = <(String, double, SuggestKind, String)>[];
    for (final line in const LineSplitter().convert(tsv)) {
      final p = line.split('\t');
      if (p.length < 3 || p[0].isEmpty) continue;
      final kind = switch (p[2]) {
        'k' => SuggestKind.topic,
        'd' => SuggestKind.subject,
        'h' => SuggestKind.hap,
        _ => SuggestKind.phrase,
      };
      out.add((p[0], (int.tryParse(p[1]) ?? 0) / 10, kind, foldSearch(p[0])));
    }
    return out;
  }

  /// Uygulamanın kendi adları (özellikler, sınavlar, sözlük terimleri): içerik
  /// listesinde olmayanlar eklenir. Dil değişince yeniden çağrılabilir.
  void addExtra(Iterable<(String, SuggestKind, double)> items) {
    for (final (t, k, w) in items) {
      final s = Suggestion(t, k, w);
      if (s.folded.isEmpty) continue;
      _extra[s.folded] = s;
    }
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_arama.json');
  }

  Future<void> _save() async {
    try {
      final f = await _file();
      await f.writeAsString(jsonEncode({
        'h': {for (final e in _history.entries) e.key: [e.value.$1, e.value.$2]},
        'r': _recent,
      }));
    } catch (e) {
      debugPrint('Arama geçmişi kaydedilemedi: $e');
    }
  }

  /// Kullanıcı bir aramayı tamamladı (sonuç seçti ya da öneriye dokundu):
  /// sonraki aramalarda bu ifade önde çıkar.
  void record(String text) {
    final t = text.trim();
    final k = foldSearch(t);
    if (k.length < 2) return;
    final old = _history[k];
    _history[k] = (t, (old?.$2 ?? 0) + 1);
    // Çok uzun geçmiş: en az kullanılanlar düşer.
    if (_history.length > 400) {
      final low = _history.entries.toList()..sort((a, b) => a.value.$2.compareTo(b.value.$2));
      for (final e in low.take(_history.length - 400)) {
        _history.remove(e.key);
      }
    }
    _recent.removeWhere((r) => foldSearch(r) == k);
    _recent.insert(0, t);
    if (_recent.length > 12) _recent.removeRange(12, _recent.length);
    notifyListeners();
    _save();
  }

  void removeRecent(String text) {
    _recent.remove(text);
    notifyListeners();
    _save();
  }

  void clearHistory() {
    _recent.clear();
    _history.clear();
    notifyListeners();
    _save();
  }

  /// Yazılan metne göre öneriler (en iyisi önce).
  List<Suggestion> suggest(String query, {int limit = 8}) {
    final q = foldSearch(query);
    if (q.isEmpty) return const [];
    final qWords = q.split(' ');
    final last = qWords.last;
    final head = qWords.sublist(0, qWords.length - 1);
    final endsWithSpace = query.endsWith(' ');

    final scored = <(Suggestion, double)>[];
    void consider(Suggestion s, {double extra = 0}) {
      if (s.folded == q) return; // yazılanın aynısı öneri değil
      double match;
      if (s.folded.startsWith(endsWithSpace ? '$q ' : q)) {
        match = 100;
      } else {
        // Sözcük sözcük: önceki sözcükler tam, sonuncusu bir sözcüğün başı.
        final w = s.words;
        if (!head.every(w.contains)) return;
        if (endsWithSpace) {
          if (!w.contains(last)) return;
        } else if (!w.any((x) => x.startsWith(last))) {
          return;
        }
        match = 45;
      }
      final h = _history[s.folded]?.$2 ?? 0;
      final kindBonus = switch (s.kind) {
        SuggestKind.recent => 30.0,
        SuggestKind.feature => 14.0,
        SuggestKind.topic => 12.0,
        SuggestKind.exam => 12.0,
        SuggestKind.term => 10.0,
        SuggestKind.subject => 6.0,
        SuggestKind.hap => 2.0,
        SuggestKind.phrase => 0.0,
      };
      // Kısa öneriler biraz önde; çok uzun ifade geride.
      final len = -math.max(0, s.text.length - 40) / 4;
      scored.add((s, match + s.base + kindBonus + h * 25 + len + extra));
    }

    for (final e in _history.entries) {
      consider(Suggestion(e.value.$1, SuggestKind.recent, 0));
    }
    for (final s in _extra.values) {
      consider(s);
    }
    for (final s in _items) {
      consider(s);
    }
    scored.sort((a, b) => b.$2.compareTo(a.$2));
    final out = <Suggestion>[];
    final seen = <String>{};
    for (final (s, _) in scored) {
      if (!seen.add(s.folded)) continue;
      out.add(s);
      if (out.length >= limit) break;
    }
    return out;
  }

  /// Yazılanın devamı: en iyi önerinin yazılanla başlayan kısmı (ör. "gözal" → "tı süresi").
  /// Kutuda soluk gösterilir; yoksa null.
  static String? completionOf(String query, List<Suggestion> list) {
    if (query.trim().isEmpty) return null;
    final q = foldSearch(query);
    for (final s in list.take(3)) {
      if (!s.folded.startsWith(q) || s.text.length <= query.length) continue;
      // Katlanmış metinle asıl metin aynı uzunlukta değilse (ß → ss) tamamlanmaz.
      if (foldSearch(s.text.substring(0, query.length)) != foldSearch(query)) continue;
      return s.text.substring(query.length);
    }
    return null;
  }
}
