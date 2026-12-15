// Netice Kolluk yatay logosu (altın KOLLUK) önizlemesi:
// flutter test tool/kolluk_lockup_onizleme_test.dart → build/netice_kolluk/lockup.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/kolluk_logo.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'ekranlar_test.dart' show loadFonts;

Widget _kart(String ad, Decoration zemin, bool dark) => Container(
      width: 420,
      padding: const EdgeInsets.all(26),
      decoration: zemin,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(ad, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: dark ? Colors.white : const Color(0xFF0F1B3D))),
        const SizedBox(height: 18),
        KollukLockup(height: 96, onDark: dark),
        const SizedBox(height: 18),
        KollukLockup(height: 56, onDark: dark),
        const SizedBox(height: 14),
        KollukLockup(height: 38, onDark: dark),
      ]),
    );

void main() {
  testWidgets('lockup', timeout: Timeout.none, (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('l').path);
    await tester.runAsync(loadFonts);
    tester.view.physicalSize = const Size(1340, 470);
    tester.view.devicePixelRatio = 1;
    final r = BorderRadius.circular(24);
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(SinavColors.day),
      home: Material(
        child: RepaintBoundary(
          key: const ValueKey('shot'),
          child: Container(
            color: const Color(0xFFF2F4F9),
            padding: const EdgeInsets.all(20),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _kart('Uygulama · gece', BoxDecoration(color: const Color(0xFF0C1612), borderRadius: r), true),
              const SizedBox(width: 20),
              _kart('Site · zümrüt bant', BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF0B3B2E), Color(0xFF062C22)]), borderRadius: r), true),
              const SizedBox(width: 20),
              _kart('Uygulama · gündüz', BoxDecoration(color: Colors.white, borderRadius: r), false),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump();
    await tester.runAsync(() async {
      final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
      final img = await b.toImage(pixelRatio: 1.5);
      final data = await img.toByteData(format: ui.ImageByteFormat.png);
      File('build/netice_kolluk/lockup.png')
        ..parent.createSync(recursive: true)
        ..writeAsBytesSync(data!.buffer.asUint8List());
    });
  });
}
