// Kolluk kütüphanesi önizlemesi: telefon + bilgisayar, gündüz + gece.
// flutter test tool/kolluk_kutuphane_onizleme_test.dart → build/kolluk_kutuphane/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? sonra}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  if (sonra != null) await sonra();
  await tester.pump(const Duration(seconds: 1));
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').take(3).join(' | ')}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/kolluk_kutuphane/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('kolluk kütüphanesi', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (c) async => Directory.systemTemp.createTempSync('kol').path,
    );
    await tester.runAsync(loadFonts);
    final k = KollukKutuphane.instance..testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    final cmk = k.bul('km_cmk')!;
    final m91 = k.maddelerOf(cmk).indexWhere((x) => x.no == '91');
    final pvsk = k.bul('km_pvsk')!;
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam('guv_polis_okullari');
      await _shot(tester, app(p, night, const NeticeKollukScreen(sekme: KollukSekme.kutuphane)), const Size(390, 1500), 'tel_1_liste_$g');
      await _shot(tester, app(p, night, const KollukKutuphaneScreen(sorgu: 'gözaltı süresi')), const Size(390, 1500), 'tel_2_arama_$g');
      await _shot(tester, app(p, night, const KollukKutuphaneScreen(sorgu: '"gecikmesinde sakınca bulunan"')), const Size(390, 1100), 'tel_3_tam_ifade_$g');
      await _shot(tester, app(p, night, KollukMevzuatScreen(mevzuat: cmk, madde: m91, sorgu: 'gözaltı')), const Size(390, 1300), 'tel_4_okuyucu_$g');
      await _shot(tester, app(p, night, KollukMevzuatScreen(mevzuat: pvsk)), const Size(390, 1300), 'tel_5_kunye_$g');
      await _shot(
        tester,
        app(p, night, KollukMevzuatScreen(mevzuat: cmk)),
        const Size(390, 900),
        'tel_6_icindekiler_$g',
        sonra: () async {
          await tester.tap(find.byKey(const ValueKey('okuyucu-icindekiler')));
          await tester.pump(const Duration(milliseconds: 600));
        },
      );
      await _shot(tester, app(p, night, const KollukKutuphaneScreen(sorgu: 'zor kullanma')), const Size(1366, 1000), 'pc_arama_$g');
      await _shot(tester, app(p, night, KollukMevzuatScreen(mevzuat: cmk, madde: m91, sorgu: 'gözaltı')), const Size(1366, 1000), 'pc_okuyucu_$g');
    }
    debugDisableShadows = true;
  });
}
