import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/quick_answer.dart';
import 'package:netice_sinav/core/search.dart';
import 'package:netice_sinav/core/search_worker.dart';

/// Arka plan arama dizini, eski tam taramayla aynı sonuçları vermeli
/// (puanı eşit kayıtların sırası dışında) ve her arama 1 saniyenin çok altında olmalı.
void main() {
  test('arama dizini: eski taramayla aynı sonuç, hızlı', () async {
    final w = SearchWorker.instance..start();
    await w.whenReady;
    final idx = <SearchEntry>[
      for (final s in Content.subjects)
        for (final t in s.topics) ...[
          SearchEntry(SearchKind.topic, t.title, subtitle: s.name, keywords: t.mustKnow.join(' '), ref: t, boost: 1),
          for (final h in t.haps) SearchEntry(SearchKind.hap, h.front, subtitle: '${s.name} · ${t.title}', keywords: h.back, ref: (t, h)),
          for (final q in t.questions)
            SearchEntry(SearchKind.question, q.text, subtitle: '${s.name} · ${t.title}', keywords: q.options.join(' '), ref: q, boost: -1),
        ],
    ];
    for (final q in [
      'anayasa',
      'fotosentez',
      'türev',
      've',
      'osmanlı devleti',
      'kpss',
      'ifade alma',
      'hücre bölünmesi',
      'past tense',
      'tanzimat fermanı',
      'ceza muhakemesi',
      'üçgen alan',
    ]) {
      final sw = Stopwatch()..start();
      final r = await w.search(q);
      sw.stop();
      expect(sw.elapsedMilliseconds, lessThan(1000), reason: q);
      final words = searchWords(q);
      // Puanlar eski hesapla birebir aynı; eşit puanlıların sırası değişebilir.
      final yeni = [for (final (e, s) in r.hits) '${e.kind.name}:${s.toStringAsFixed(3)}'];
      final eski = [for (final e in runSearch(idx, q, perKind: 8, limit: 48)) '${e.kind.name}:${e.score(words)!.toStringAsFixed(3)}'];
      expect(yeni, eski, reason: q);
      for (final (e, s) in r.hits) {
        expect(e.score(words)!.toStringAsFixed(3), s.toStringAsFixed(3), reason: '$q ${e.title}');
      }
      expect(r.quick?.main.heading, quickAnswer(q)?.main.heading, reason: q);
    }
    expect((await w.search('qwxz zzyq')).hits, isEmpty);
    expect((await w.search('ab')).quick, isNull);
  }, timeout: const Timeout(Duration(minutes: 5)));
}
