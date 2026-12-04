// Ana sayfa "Son sınavlar": Tümü / Derslere göre görünümü önizlemesi.
//   flutter test tool/son_sinavlar_ders_test.dart
// Çıktılar build/screenshots/son_sinavlar/. Taşma vb. hatalar "SORUNLAR" satırında.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/common_exam.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('son sınavlar derslere göre', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/son_sinavlar').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('son')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    // İlk ders bütün sınıflarda olsun; okunmuş kâğıtlar kopyalansın.
    final first = store.exams.where((e) => !e.kidForm).first;
    final src = store.resultsOf(first);
    for (final c in store.classNames) {
      final e = examForClass(store, first, c);
      if (e.id == first.id) continue;
      final roster = store.studentsOf(c);
      for (var i = 0; i < roster.length && i < src.length; i++) {
        store.sheets.add(Sheet(examId: e.id, studentId: roster[i].id, answers: src[i].sheet.answers));
      }
    }
    // Öğrencisi bulunamayan iki kâğıt: okunan sayısı sınıf mevcudunu aşmamalı.
    store.sheets.add(Sheet(examId: first.id, studentId: null, answers: src.first.sheet.answers));
    store.sheets.add(Sheet(examId: first.id, studentId: null, answers: src.first.sheet.answers));

    final problems = <String>[];
    Future<void> s(String name, Size size, {Future<void> Function()? then}) async {
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errors.add(d.exceptionAsString().split('\n').first);
      try {
        await shot(tester, NeticeApp(store: store, splash: false), size, 'son_sinavlar/$name', then: then);
      } catch (e) {
        errors.add('$e'.split('\n').first);
      } finally {
        FlutterError.onError = old;
      }
      problems.addAll(errors.map((e) => '$name: $e'));
    }

    Future<void> down() async => tester.drag(find.byType(CustomScrollView).first, const Offset(0, -560));
    const wide = Size(1440, 900), phone = Size(390, 844);
    for (final theme in ['light', 'dark']) {
      store.setThemeMode(theme);
      store.setHomeExamView('all');
      await s('pc_${theme}_1_tumu', wide, then: down);
      store.setHomeExamView('subject');
      await s('pc_${theme}_2_dersler', wide, then: down);
      await s('pc_${theme}_3_ders_ici', wide, then: () async {
        await down();
        await tester.pumpAndSettle();
        await tester.tap(find.text(first.name).first);
      });
      await s('tel_${theme}_2_dersler', phone, then: () async {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -900));
      });
      await s('tel_${theme}_3_ders_ici', phone, then: () async {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -900));
        await tester.pumpAndSettle();
        await tester.tap(find.text(first.name).first);
      });
    }
    store.setHomeExamView('all');
    L10n.use('tr');
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
    // ignore: avoid_print
    print('SORUNLAR ${problems.length}\n${problems.join('\n')}');
  });
}
