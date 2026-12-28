// Hazır denemeler ve mevzuat değişikliği ekranlarının önizlemesi.
// flutter test tool/yenilik_onizleme_test.dart [--dart-define=NETICE_APP=kolluk] → build/yenilik/<uygulama>/*.png
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/mevzuat_degisiklik.dart';
import 'package:netice_sinav/core/sinav_denemesi.dart';
import 'package:netice_sinav/ui/mevzuat_degisiklik_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/sinav_denemesi_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;
import 'kesik.dart';

void main() {
  testWidgets('önizleme', timeout: Timeout.none, (t) async {
    final sorun = <String>[];
    debugDisableShadows = false;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('sd').path);
    await t.runAsync(loadFonts);
    t.view.physicalSize = const Size(390, 1500) * 2;
    t.view.devicePixelRatio = 2;
    MevzuatBildirim.destekliTest = true;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('netice_sinav/hatirlatma'), (c) async => c.method == 'izinDurumu' ? true : null);
    DegisiklikService.instance.debugSet(jsonDecode(File('assets/mevzuat_degisiklik/degisiklikler.json').readAsStringSync()));
    final sinav = AppFlavor.kolluk ? 'guv_polis_okullari' : 'kpss_lisans';
    final d = DegisiklikService.instance.bul('2026-08-7593-cocuk-ceza')!;
    for (final gece in [false, true]) {
      for (final (ad, w) in [
        ('1_ana_sayfa', const Shell()),
        ('2_degisiklik', MevzuatDegisiklikEkrani(d: d)),
        ('3_liste', const MevzuatDegisiklikListesi()),
        ('4_deneme_sekmesi', const TestsScreen()),
        ('5_deneme_takimi', DenemeTakimiScreen(takim: DenemeTakimi.of(sinav).last)),
      ]) {
        await t.pumpWidget(const SizedBox());
        final p = demoProgress(fresh: true)
          ..finishOnboarding(selected: [sinav], active: sinav, target: 75, goal: 40, name: 'Deniz')
          ..language = 'tr';
        p.denemeBitti(DenemeTakimi.of(sinav).last.anahtar(1), 71);
        await t.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(p, gece, w)));
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        for (var k = 0; k < 10; k++) {
          await t.pump(const Duration(milliseconds: 100));
        }
        final x = t.takeException();
        if (x != null) sorun.add('HATA $ad: ${'$x'.split('\n').first}');
        kesikTopla(ad, sorun);
        await t.runAsync(() async {
          final img = await t.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot'))).toImage(pixelRatio: 1.5);
          final b = await img.toByteData(format: ui.ImageByteFormat.png);
          File('build/yenilik/${AppFlavor.feedName}/${ad}_${gece ? 'gece' : 'gunduz'}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(b!.buffer.asUint8List());
        });
      }
    }
    debugDisableShadows = true;
    expect(sorun, isEmpty, reason: sorun.join('\n'));
  });
}
