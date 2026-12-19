// Hap kart çalışması önizlemesi: pano, kart (kapalı/açık/kaydırma), Keşfet, özet;
// telefon + bilgisayar, gündüz + gece.
// flutter test tool/hap_calisma_onizleme_test.dart [--dart-define=NETICE_APP=kolluk] → build/hap_calisma/<uygulama>/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/hap_calisma.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/hap_calisma_screen.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

final _dir = AppFlavor.kolluk ? 'kolluk' : 'sinav';

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? then}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 40) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  if (then != null) await then();
  await tester.pump(const Duration(seconds: 1));
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/hap_calisma/$_dir/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

/// Birkaç gün çalışılmış gibi: kutularda kartlar, seri, bugün vadesi gelenler.
Progress _demo() {
  final p = demoProgress();
  final h = HapDeste.havuz(p);
  final a = p.hapCalisma;
  final b = bugunNo;
  for (var i = 0; i < h.length && i < 260; i++) {
    final k = 1 + i % enBuyukKutu;
    a.kutu[h[i].id] = k;
    a.vade[h[i].id] = b - 1 + (i % 9);
  }
  for (var g = 0; g < 6; g++) {
    a.gunluk[b - g] = 18 + g * 3;
  }
  return p;
}

void main() {
  testWidgets('hap calisma', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('hap').path);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('flutter_tts'), (c) async => 1);
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        var p = _demo();
        await _shot(tester, app(p, night, const HapCalismaScreen()), size, '${d}_1_pano_$g');
        await _shot(tester, app(p, night, const HapCalismaScreen()), size, '${d}_1b_pano_alt_$g', then: () async {
          await tester.drag(find.byType(Scrollable).first, Offset(0, size.height < 900 ? -1500 : -900));
          await tester.pump(const Duration(milliseconds: 600));
        });
        final deste = HapDeste.bugun(p);
        await _shot(tester, app(p, night, KartOturumuScreen(baslik: 'Bugünün kartları', deste: deste)), size, '${d}_2_kart_$g');
        await _shot(tester, app(p, night, KartOturumuScreen(baslik: 'Bugünün kartları', deste: deste)), size, '${d}_3_cevap_$g', then: () async {
          await tester.tap(find.byKey(const ValueKey('kart-cevir')));
          await tester.pump(const Duration(milliseconds: 500));
        });
        await _shot(tester, app(p, night, KartOturumuScreen(baslik: 'Bugünün kartları', deste: deste)), size, '${d}_4_kaydir_$g', then: () async {
          final gesture = await tester.startGesture(tester.getCenter(find.byKey(const ValueKey('kart-alan'))));
          await gesture.moveBy(const Offset(90, -10));
          await tester.pump();
          await gesture.moveBy(const Offset(40, 0));
          await tester.pump();
        });
        p = _demo();
        await _shot(tester, app(p, night, KartOturumuScreen(baslik: 'Keşfet', deste: HapDeste.kesfet(p, 30), sonsuz: true)), size, '${d}_5_kesfet_$g');
        p = _demo();
        await _shot(tester, app(p, night, KartOturumuScreen(baslik: 'Hızlı tur', deste: HapDeste.kesfet(p, 3))), size, '${d}_6_ozet_$g', then: () async {
          for (var i = 0; i < 3; i++) {
            if (find.byKey(const ValueKey('kart-cevir')).evaluate().isNotEmpty) {
              await tester.tap(find.byKey(const ValueKey('kart-cevir')));
              await tester.pump(const Duration(milliseconds: 300));
            }
            await tester.tap(find.byKey(ValueKey(i == 1 ? 'kart-tekrar' : 'kart-biliyorum')));
            await tester.pump(const Duration(milliseconds: 300));
          }
          // Tekrar edilen kart 4 kart sonra yeniden gelir: onu da bitir.
          while (find.byKey(const ValueKey('kart-biliyorum')).evaluate().isNotEmpty || find.byKey(const ValueKey('kart-cevir')).evaluate().isNotEmpty) {
            if (find.byKey(const ValueKey('kart-cevir')).evaluate().isNotEmpty) {
              await tester.tap(find.byKey(const ValueKey('kart-cevir')));
              await tester.pump(const Duration(milliseconds: 300));
            }
            await tester.tap(find.byKey(const ValueKey('kart-biliyorum')));
            await tester.pump(const Duration(milliseconds: 300));
          }
        });
        if (d == 'tel') {
          p = _demo();
          await _shot(tester, app(p, night, const Shell()), size, '${d}_7_ana_sayfa_$g', then: () async {
            final k = find.byKey(const ValueKey('hap-calisma-karti'));
            await tester.scrollUntilVisible(k, 300, scrollable: find.byType(Scrollable).first);
            await tester.pump(const Duration(milliseconds: 400));
          });
        }
      }
    }
    debugDisableShadows = true;
  });
}
