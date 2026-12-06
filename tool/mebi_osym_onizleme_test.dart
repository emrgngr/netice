// MEBİ / ÖSYM denemesi ekranlarının önizlemesi.
//   flutter test tool/mebi_osym_onizleme_test.dart
// Çıktılar build/screenshots/mebi_*.png.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/official_exams.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/official_exam_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('MEBİ / ÖSYM ekranları', timeout: const Timeout(Duration(minutes: 3)), (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('mebi')));
    Widget app(Widget home, bool dark) => StoreScope(
        store: store,
        child: MaterialApp(debugShowCheckedModeBanner: false, theme: dark ? NTheme.dark() : NTheme.light(), home: home));
    final tyt = officialExams().firstWhere((e) => e.id == 'tyt1');
    for (final dark in [false, true]) {
      final n = dark ? '_gece' : '';
      await shot(tester, app(const OfficialExamScreen(), dark), const Size(390, 1900), 'mebi_1_telefon_liste$n');
      await shot(tester, app(NewExamScreen(official: tyt), dark), const Size(390, 1400), 'mebi_2_telefon_tyt$n');
    }
    await shot(tester, app(const OfficialExamScreen(), false), const Size(1280, 1500), 'mebi_3_masaustu_liste');
    await shot(tester, app(const NewExamScreen(), false), const Size(390, 700), 'mebi_4_yeni_sinav_kisayolu');
  });
}
