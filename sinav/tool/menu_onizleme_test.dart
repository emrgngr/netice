// Hamburger menü önizlemesi: flutter test tool/menu_onizleme_test.dart → build/ekranlar/menu_*.png
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('menü önizleme', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    Future<void> open() async {
      final b = find.byType(MenuButton);
      if (b.evaluate().isNotEmpty) {
        await tester.tap(b.first);
      } else {
        await tester.tap(find.text('Tüm menü').first);
      }
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      await shot(tester, app(p, night, const Shell()), const Size(390, 844), 'menu_tel_$m', then: open);
      await shot(tester, app(p, night, const Shell()), const Size(390, 5200), 'menu_tel_tum_$m', then: open);
      await shot(tester, app(p, night, const Shell()), const Size(1366, 820), 'menu_pc_$m', then: open);
      await shot(tester, app(p, night, const Shell()), const Size(390, 844), 'menu_tel_ara_$m', then: () async {
        await open();
        await tester.enterText(find.descendant(of: find.byType(AppMenuDrawer), matching: find.byType(EditableText)), 'mevzuat');
        await tester.pump(const Duration(milliseconds: 300));
      });
    }
    debugDisableShadows = true;
  });
}
