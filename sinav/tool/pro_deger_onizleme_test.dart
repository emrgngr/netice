// ignore_for_file: invalid_use_of_visible_for_testing_member
// Netice Sınav Pro değer ekranları önizlemesi: Pro ekranı (satış açık, Pro
// değil / Pro açık + kazandıkların), hoş geldin ekranı, Netice Kolluk Akademi.
// flutter test tool/pro_deger_onizleme_test.dart → build/pro_deger/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/pdf_kota.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/ui/pdf_export_sheet.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/pro_deger_ui.dart';
import 'package:netice_sinav/ui/pro_screen.dart';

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
    final f = File('build/pro_deger/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('pro değer', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('pro').path);
    await tester.runAsync(loadFonts);
    final pro = SinavPro.instance;
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam('guv_polis_okullari');
      pro.debugSet(sales: true);
      PdfKota.instance.debugSet(kullanilan: 1);
      final ac = Builder(builder: (ctx) => Scaffold(body: Center(child: FilledButton(key: const ValueKey('ac'), onPressed: () => PdfExport.haps(ctx, 'KPSS hap bilgileri', Content.hapsOf('kpss_lisans').take(20).toList()), child: const Text('PDF')))));
      await _shot(tester, app(p, night, ac), const Size(390, 844), 'tel_pdf_kalan_$g', sonra: () async {
        await tester.tap(find.byKey(const ValueKey('ac')));
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));
      });
      await _shot(tester, app(p, night, const ProScreen()), const Size(390, 4200), 'tel_pro_ekrani_$g');
      await _shot(tester, app(p, night, const ProScreen()), const Size(1366, 2900), 'pc_pro_ekrani_$g');
      await _shot(tester, app(p, night, const NeticeKollukScreen()), const Size(390, 1900), 'tel_kolluk_akademi_$g');
      pro.debugSet(plan: ProPlan.yearly, sales: true, since: DateTime.now().subtract(const Duration(days: 40)));
      await _shot(tester, app(p, night, const ProHosGeldinScreen()), const Size(390, 1700), 'tel_hos_geldin_$g');
      await _shot(tester, app(p, night, const ProHosGeldinScreen()), const Size(1366, 1200), 'pc_hos_geldin_$g');
      await _shot(tester, app(p, night, const ProScreen()), const Size(390, 1500), 'tel_pro_kazandiklarin_$g');
      pro.debugSet();
    }
    await tester.pumpWidget(const SizedBox());
    debugDisableShadows = true;
  });
}
