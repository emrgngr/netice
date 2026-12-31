// ignore_for_file: invalid_use_of_visible_for_testing_member
// Profil'deki "Bildirimleri aç" kartı ve kendiliğinden bulunan mevzuat değişikliği.
// flutter test tool/bildirim_onizleme_test.dart [--dart-define=NETICE_APP=kolluk]
//   [--dart-define=DUYURU=<mevzuat_degisiklik.json>] → build/bildirim/<uygulama>/*.png
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/mevzuat_degisiklik.dart';
import 'package:netice_sinav/ui/mevzuat_degisiklik_screen.dart';
import 'package:netice_sinav/ui/profile_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;
import 'kesik.dart';

void main() {
  testWidgets('önizleme', timeout: Timeout.none, (t) async {
    const duyuru = String.fromEnvironment('DUYURU', defaultValue: 'assets/mevzuat_degisiklik/degisiklikler.json');
    final sorun = <String>[];
    var izin = false;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('sd').path);
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('netice_sinav/hatirlatma'), (c) async => c.method == 'izinDurumu' ? izin : null);
    await t.runAsync(loadFonts);
    t.view.physicalSize = const Size(390, 1100) * 2;
    t.view.devicePixelRatio = 2;
    MevzuatBildirim.destekliTest = true;
    final s = DegisiklikService.instance..debugSet(jsonDecode(File(duyuru).readAsStringSync()));
    final sinav = AppFlavor.kolluk ? 'guv_polis_okullari' : 'kpss_lisans';
    for (final gece in [false, true]) {
      for (final (ad, acik, w) in [
        ('1_profil_kapali', false, const ProfileScreen()),
        ('2_profil_acik', true, const ProfileScreen()),
        ('3_liste', true, const MevzuatDegisiklikListesi()),
        for (final (i, d) in s.liste.take(2).indexed) ('${4 + i}_degisiklik', true, MevzuatDegisiklikEkrani(d: d)),
      ]) {
        izin = acik;
        await t.pumpWidget(const SizedBox());
        final p = demoProgress(fresh: true)
          ..finishOnboarding(selected: [sinav], active: sinav, target: 75, goal: 40, name: 'Deniz')
          ..language = 'tr';
        await t.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(p, gece, w)));
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        for (var k = 0; k < 8; k++) {
          await t.pump(const Duration(milliseconds: 100));
        }
        final x = t.takeException();
        if (x != null) sorun.add('HATA $ad: ${'$x'.split('\n').first}');
        kesikTopla(ad, sorun);
        await t.runAsync(() async {
          final img = await t.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot'))).toImage(pixelRatio: 2);
          final b = await img.toByteData(format: ui.ImageByteFormat.png);
          File('build/bildirim/${AppFlavor.feedName}/${ad}_${gece ? 'gece' : 'gunduz'}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(b!.buffer.asUint8List());
        });
      }
    }
    expect(sorun, isEmpty, reason: sorun.join('\n'));
  });
}
