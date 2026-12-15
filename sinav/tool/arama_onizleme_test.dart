// Arama otomatik tamamlama ekranları: build/arama/*.png
// flutter test tool/arama_onizleme_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/search_suggest.dart';
import 'package:netice_sinav/ui/app_menu.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _save(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/arama/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('arama onerileri', (tester) async {
    await tester.runAsync(loadFonts);
    final t = DateTime.now();
    await tester.runAsync(SearchSuggest.instance.load);
    // ignore: avoid_print
    print('öneriler yüklendi: ${DateTime.now().difference(t).inMilliseconds} ms');
    for (final q in ['Gözaltı süresi', 'Anayasa Mahkemesi', 'Paragraf']) {
      SearchSuggest.instance.record(q);
    }
    for (final q in ['gözal', 'ifade a', 'anaya', 'tanz', 'olağanüs']) {
      final sw = Stopwatch()..start();
      final s = SearchSuggest.instance.suggest(q);
      // ignore: avoid_print
      print('$q (${sw.elapsedMilliseconds} ms) → ${s.map((x) => x.text).join(' | ')}  ⇥ ${SearchSuggest.completionOf(q, s)}');
    }
    for (final night in [false, true]) {
      for (final (size, dev) in const [(Size(390, 844), 'tel'), (Size(1366, 820), 'pc')]) {
        for (final q in ['', 'gözal', 'ifade a']) {
          if (dev == 'pc' && q == 'ifade a') continue;
          tester.view.physicalSize = size * 2;
          tester.view.devicePixelRatio = 2;
          await tester.pumpWidget(const SizedBox());
          await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(demoProgress(), night, SearchScreen(query: q))));
          await tester.pump(const Duration(milliseconds: 300));
          await tester.pump(const Duration(seconds: 1));
          await _save(tester, '${dev}_${night ? 'gece' : 'gunduz'}_${q.isEmpty ? 'bos' : q.replaceAll(' ', '_')}');
        }
      }
    }
    addTearDown(tester.view.reset);
  });
}
