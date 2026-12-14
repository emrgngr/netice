// Netice Kolluk ve menü kategorileri önizlemesi: telefon + bilgisayar, gündüz + gece.
// flutter test tool/netice_kolluk_onizleme_test.dart → build/netice_kolluk/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/hap_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? sonra}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  if (sonra != null) await sonra();
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/netice_kolluk/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('netice kolluk', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('kol').path);
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam('guv_polis_okullari');
      await _shot(tester, app(p, night, Builder(builder: (ctx) => Align(alignment: Alignment.centerLeft, child: AppMenuDrawer(origin: ctx)))),
          const Size(390, 844), 'tel_menu_$g');
      for (final s in KollukSekme.values) {
        await _shot(tester, app(p, night, NeticeKollukScreen(sekme: s)), const Size(390, 1700), 'tel_${s.index + 1}_${s.name}_$g');
      }
      await _shot(tester, app(p, night, const NeticeKollukScreen()), const Size(1366, 1400), 'pc_basla_$g');
      await _shot(tester, app(p, night, const KollukMaddeKartlariScreen()), const Size(390, 1400), 'tel_madde_kartlari_$g');
      final uzun = [for (final t in kollukMevzuatKonulari) ...t.haps.where((h) => h.madde && h.back.length > 500)].take(1).toList();
      await _shot(tester, app(p, night, HapScreen(title: 'Madde kartları', haps: uzun)), const Size(390, 844), 'tel_madde_on_$g');
      await _shot(tester, app(p, night, HapScreen(title: 'Madde kartları', haps: uzun)), const Size(390, 844), 'tel_madde_arka_$g', sonra: () async {
        await tester.tap(find.text('Çevirmek için dokun'), warnIfMissed: true);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pump(const Duration(seconds: 1));
      });
    }
    debugDisableShadows = true;
  });
}
