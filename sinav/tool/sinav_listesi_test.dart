// Sınav listesi önizlemesi (Ulusal / Uluslararası / Diğer ülkeler, dile göre sıra):
// flutter test tool/sinav_listesi_test.dart [--dart-define=DILLER=tr,de,en] → build/ekranlar/liste_*.png
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/exam_picker.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('sınav listesi önizleme', (tester) async {
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const langs = String.fromEnvironment('DILLER', defaultValue: 'tr,de,en,ja');
    for (final lang in langs.split(',')) {
      await tester.runAsync(() => L10n.use(lang));
      final p = demoProgress();
      for (final (focus, name) in [(null, 'ust'), ('uluslararasi', 'uluslararasi'), ('diger', 'diger')]) {
        await shot(tester, app(p, false, Builder(builder: (c) => Scaffold(body: Center(child: TextButton(onPressed: () => ExamPicker.open(c, focus: focus), child: const Text('aç')))))),
            tel, 'liste_${lang}_$name', then: () async {
          await tester.tap(find.text('aç'));
          for (var i = 0; i < 12; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
        });
      }
      await shot(tester, app(p, false, const Shell()), const Size(390, 1400), 'liste_${lang}_menu', then: () async {
        await tester.tap(find.byType(MenuButton));
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      });
    }
    await tester.runAsync(() => L10n.use('tr'));
  });
}
