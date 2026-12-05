// Konu anlatımı ekranları: build/anlatim/<konu>_*.png
// flutter test tool/anlatim_test.dart --dart-define=KONU=islamiyet_oncesi
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/lesson.dart';
import 'package:netice_sinav/ui/topic_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _konu = String.fromEnvironment('KONU', defaultValue: 'islamiyet_oncesi');

Future<void> _save(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/anlatim/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('anlatim', (tester) async {
    await tester.runAsync(loadFonts);
    final topic = Content.topic(_konu)!;
    final lesson = await tester.runAsync(() => Lesson.load(_konu));
    expect(lesson, isNotNull);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, dev) in const [(Size(390, 844), 'tel'), (Size(1366, 820), 'pc')]) {
        tester.view.physicalSize = size * 2;
        tester.view.devicePixelRatio = 2;
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(demoProgress(), night, TopicScreen(topic: topic))));
        await tester.pump(const Duration(seconds: 1));
        await _save(tester, '${_konu}_${dev}_1_ust_$m');
        if (dev == 'pc') continue;
        // İlk çözümlü örneğe in, çözümü aç.
        final btn = find.text('Çözümü göster').first;
        await tester.ensureVisible(btn);
        await tester.pump(const Duration(milliseconds: 500));
        await tester.tap(btn);
        await tester.pump(const Duration(milliseconds: 500));
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 300));
        await tester.pump(const Duration(milliseconds: 500));
        await _save(tester, '${_konu}_${dev}_2_ornek_$m');
        // Tablo
        final tbl = find.byType(Table).at(1);
        await tester.ensureVisible(tbl);
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 200));
        await tester.pump(const Duration(milliseconds: 500));
        await _save(tester, '${_konu}_${dev}_3_tablo_$m');
      }
    }
  });
}
