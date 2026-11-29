// Tasarım seçenekleri: aynı gerçek ekranlar her tasarım yönünde (telefon + masaüstü, gündüz + gece).
//   flutter test tool/tasarim_secenekleri_test.dart --dart-define=DESIGNS=klasik,ferah --dart-define=THEMES=light,dark
// Çıktılar build/screenshots/tasarim/<tasarim>_<tema>_<ekran>.png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/section_icons.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('tasarım seçenekleri', timeout: const Timeout(Duration(minutes: 30)), (tester) async {
    const designs = String.fromEnvironment('DESIGNS', defaultValue: 'klasik');
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    const only = String.fromEnvironment('ONLY');
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    Directory('build/screenshots/tasarim').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('tasarim')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    Future<void> tapText(String s) async {
      await tester.tap(find.text(s).first);
      await tester.pumpAndSettle();
    }

    final screens = <String, (Size, Future<void> Function()?)>{
      'telefon_ana': (const Size(390, 844), null),
      'telefon_siniflar': (const Size(390, 844), () => tapText('Sınıflar')),
      'telefon_ayarlar': (const Size(390, 844), () => tapText('Ayarlar')),
      'masaustu_ana': (const Size(1440, 900), null),
      'masaustu_sinavlar': (const Size(1440, 900), () => tapText(Section.exams.label)),
      'masaustu_ayarlar': (const Size(1440, 900), () => tapText(Section.settings.label)),
    };
    for (final d in designs.split(',')) {
      NDesign.use(d);
      for (final theme in themes.split(',')) {
        store.setThemeMode(theme);
        for (final e in screens.entries) {
          if (only.isNotEmpty && !only.split(',').contains(e.key)) continue;
          await shot(tester, NeticeApp(store: store, splash: false), e.value.$1, 'tasarim/${d}_${theme}_${e.key}',
              then: e.value.$2);
        }
      }
    }
  });
}
