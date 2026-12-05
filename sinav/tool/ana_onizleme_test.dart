// Ana sayfa önizlemesi: flutter test tool/ana_onizleme_test.dart → build/ekranlar/ana_*.png
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('ana sayfa önizleme', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const telUzun = Size(390, 2600);
    const pc = Size(1366, 820);
    const pcUzun = Size(1366, 1500);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      await shot(tester, app(p, night, const Shell()), tel, 'ana_tel_$m');
      await shot(tester, app(p, night, const Shell()), telUzun, 'ana_tel_tum_$m');
      await shot(tester, app(p, night, const Shell()), pc, 'ana_pc_$m');
      await shot(tester, app(p, night, const Shell()), pcUzun, 'ana_pc_tum_$m');
      await shot(tester, app(p, night, const Shell()), tel, 'ana_tel_menu_$m', then: () async {
        await tester.tap(find.byType(MenuButton));
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      });
      await shot(tester, app(p, night, const Shell()), tel, 'ana_tel_arama_$m', then: () async {
        await tester.tap(find.byType(SearchBox));
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.enterText(find.byType(TextField), 'anayasa');
        await tester.pump(const Duration(milliseconds: 300));
      });
    }
    debugDisableShadows = true;
  });
}
