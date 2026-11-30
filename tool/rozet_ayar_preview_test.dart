// Ayarlar > Belgelerdeki mağaza rozetleri ekranının görüntüleri:
//   flutter test tool/rozet_ayar_preview_test.dart → build/screenshots/rozet_ayar_*.png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/doc_badges_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('rozet ayarları', (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('rozet')));
    store.onboardingDone = true;
    for (final dark in [false, true]) {
      Widget app() => StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: const DocBadgesScreen(),
          ));
      final n = dark ? '_gece' : '';
      await shot(tester, app(), const Size(390, 1900), 'rozet_ayar$n');
    }
  });
}
