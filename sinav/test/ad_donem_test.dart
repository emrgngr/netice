import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_periods.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/ads/ad_stats_screen.dart';

void main() {
  test('Reklam istatistiği dönemleri takvime göre gruplanır', () {
    const d = {
      '2026-11-30': AdCounts(5, 1),
      '2026-12-28': AdCounts(10, 2),
      '2026-12-31': AdCounts(20, 3),
      '2027-01-01': AdCounts(40, 4),
    };
    List<(String, int, int)> son(AdPeriod p, int n) => [
      for (final (k, c) in p.series(d, now: DateTime.utc(2027, 1, 2), count: n)) (k, c.views, c.clicks),
    ];
    expect(son(AdPeriod.day, 2), [('2027-01-01', 40, 4), ('2027-01-02', 0, 0)]);
    expect(son(AdPeriod.week, 2), [('2026-12-21', 0, 0), ('2026-12-28', 70, 9)]);
    expect(son(AdPeriod.month, 3), [('2026-11-01', 5, 1), ('2026-12-01', 30, 5), ('2027-01-01', 40, 4)]);
    expect(son(AdPeriod.year, 2), [('2026-01-01', 35, 6), ('2027-01-01', 40, 4)]);
    expect(AdPeriod.week.name('2026-12-28'), '28 Aralık 2026 – 3 Ocak 2027');
    expect(AdPeriod.month.name('2026-12-01'), 'Aralık 2026');
    expect(AdPeriod.year.sum(d, '2026-01-01').views, 35);
  });

  testWidgets('Dört dönem kartı görünür; kart ve çubuk dönemi değiştirir', (tester) async {
    String gun(int i) => DateTime.now().toUtc().subtract(Duration(days: i)).toIso8601String().substring(0, 10);
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: AdStatsScreen(
          initial: {
            'x': AdStats(daily: {gun(0): const AdCounts(7, 1), gun(1): const AdCounts(1234, 5)}),
          },
        ),
      ),
    );
    for (final p in AdPeriod.values) {
      expect(find.text(p.label), findsOneWidget);
      expect(find.text(p.current), findsOneWidget);
    }
    expect(find.text('dün 1.234 görülme, 5 tıklama'), findsOneWidget);
    expect(find.textContaining(': 7 görülme, 1 tıklama, %'), findsOneWidget);
    // Sondan bir önceki çubuk: dün.
    final bars = tester.getRect(
      find.byWidgetPredicate((w) => w is CustomPaint && '${w.painter}'.contains('_BarsPainter')),
    );
    await tester.tapAt(Offset(bars.right - bars.width * 1.5 / 30, bars.center.dy));
    await tester.pump();
    expect(find.textContaining(': 1.234 görülme, 5 tıklama, %'), findsOneWidget);
    await tester.tap(find.text('Aylık'));
    await tester.pump();
    expect(find.text('Aylık görülme (tüm reklamlar)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
