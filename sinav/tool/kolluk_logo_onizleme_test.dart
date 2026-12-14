// Netice Kolluk logo seçenekleri: flutter test tool/kolluk_logo_onizleme_test.dart → build/netice_kolluk/logo_*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/kolluk_logo.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'ekranlar_test.dart' show loadFonts;

const _adlar = {
  KollukLogoStil.kalkanIzgara: 'A · Kalkan ızgara',
  KollukLogoStil.rozet: 'B · Altın rozet',
  KollukLogoStil.kalkanYildiz: 'C · Kalkan yıldız',
  KollukLogoStil.terazi: 'D · Adalet terazisi',
};

Widget _kart(KollukLogoStil s, bool dark) {
  final bg = dark ? const Color(0xFF0E1630) : Colors.white;
  final ink = dark ? Colors.white : const Color(0xFF0F1B3D);
  return Container(
    width: 520,
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(28), border: Border.all(color: dark ? const Color(0xFF26345F) : const Color(0xFFE3E7F0))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(_adlar[s]!, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: ink)),
      const SizedBox(height: 18),
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        KollukLogo(size: 170, stil: s),
        const SizedBox(width: 22),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          KollukLogo(size: 64, stil: s),
          const SizedBox(height: 12),
          KollukLogo(size: 32, stil: s),
        ]),
      ]),
      const SizedBox(height: 22),
      KollukLockup(height: 56, stil: s, onDark: dark),
    ]),
  );
}

Future<void> _save(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/netice_kolluk/$name.png')..parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('logo', timeout: Timeout.none, (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('l').path);
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1160, 1010);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(SinavColors.day),
      home: Material(child: RepaintBoundary(
        key: const ValueKey('shot'),
        child: Container(
          color: const Color(0xFFF2F4F9),
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Netice Kolluk · logo seçenekleri', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFF0F1B3D))),
            const SizedBox(height: 16),
            Wrap(spacing: 20, runSpacing: 20, children: [
              _kart(KollukLogoStil.kalkanIzgara, false),
              _kart(KollukLogoStil.rozet, true),
              _kart(KollukLogoStil.kalkanYildiz, false),
              _kart(KollukLogoStil.terazi, true),
            ]),
          ]),
        ),
      )),
    ));
    await tester.pump();
    await _save(tester, 'logo_secenekleri');
  });
}
