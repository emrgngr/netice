// Kolluk rehberi önizlemesi: ana sayfa ve alt sayfalar, telefon + bilgisayar, gündüz + gece.
// flutter test tool/kolluk_onizleme_test.dart → build/kolluk/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/kolluk/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('kolluk', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('kol').path);
    await tester.runAsync(loadFonts);
    final ekranlar = <String, Widget>{
      'ana': const KollukRehberiScreen(),
      'rol': KollukRolScreen(rol: kollukRol('polis')),
      'saha': SahaKartiScreen(kart: sahaKartlari[1]),
      'ders': KollukDersScreen(subject: Content.subjects.firstWhere((s) => s.id == 'kmev_yonetmelik')),
      'sure': const KollukSureScreen(),
      'guvenlik': const SecurityScreen(),
    };
    for (final night in [false, true]) {
      for (final (size, d) in [(const Size(390, 3400), 'tel'), (const Size(1366, 2400), 'pc')]) {
        for (final e in ekranlar.entries) {
          final p = demoProgress()..setActiveExam('guv_polis_okullari');
          await _shot(tester, app(p, night, e.value), size, '${d}_${e.key}_${night ? 'gece' : 'gunduz'}');
        }
      }
    }
    debugDisableShadows = true;
  });
}
