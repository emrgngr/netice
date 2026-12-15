// Ana sayfa "Son sınavlar": Tümü / Sınıflar / Dersler görünümleri, arama, sıralama ve süzgeç önizlemesi.
//   flutter test tool/son_sinavlar_ders_test.dart [--dart-define=LANG_SHOT=en]
// Çıktılar build/screenshots/son_sinavlar/<dil>/. Taşma vb. hatalar "SORUNLAR" satırında.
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
  testWidgets('son sınavlar görünümleri', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/son_sinavlar/$lang').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('son')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    // İlk iki ders bütün sınıflarda olsun; okunmuş kâğıtlar kopyalansın (biri eksik okunmuş).
    final firsts = store.exams.where((e) => !e.kidForm).take(2).toList();
    final first = firsts.first;
    for (final (n, ex) in firsts.indexed) {
      final src = store.resultsOf(ex);
      for (final c in store.classNames) {
        final e = examForClass(store, ex, c);
        if (e.id == ex.id) continue;
        final roster = store.studentsOf(c);
        final upto = n == 1 ? roster.length ~/ 2 : roster.length;
        for (var i = 0; i < upto && i < src.length; i++) {
          store.sheets.add(Sheet(examId: e.id, studentId: roster[i].id, answers: src[i].sheet.answers));
        }
      }
    }
    // Öğrencisi bulunamayan iki kâğıt: okunan sayısı sınıf mevcudunu aşmamalı.
    final src = store.resultsOf(first);
    store.sheets.add(Sheet(examId: first.id, studentId: null, answers: src.first.sheet.answers));
    store.sheets.add(Sheet(examId: first.id, studentId: null, answers: src.first.sheet.answers));
    final firstClass = store.classNames.first;

    final problems = <String>[];
    Future<void> s(String name, Size size, {Future<void> Function()? then}) async {
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errors.add(d.exceptionAsString().split('\n').first);
      try {
        await shot(tester, NeticeApp(store: store, splash: false), size, 'son_sinavlar/$lang/$name', then: then);
      } catch (e) {
        errors.add('$e'.split('\n').first);
      } finally {
        FlutterError.onError = old;
      }
      problems.addAll(errors.map((e) => '$name: $e'));
    }

    // "Son sınavlar" başlığı ekranın üstüne gelsin.
    Future<void> toSection() async {
      final title = find.descendant(of: find.byType(CustomScrollView).first, matching: find.text(tr('Son sınavlar')));
      for (var i = 0; i < 12 && title.evaluate().isEmpty; i++) {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -400));
        await tester.pumpAndSettle();
      }
      await Scrollable.ensureVisible(title.evaluate().first, alignment: 0.02);
      await tester.pumpAndSettle();
    }

    Future<void> tapText(String text) async {
      await tester.tap(find.text(text).first);
      await tester.pumpAndSettle();
    }

    Future<void> openMenu(String label) async {
      await tester.tap(find.byTooltip(label).first);
      await tester.pumpAndSettle();
    }

    const wide = Size(1440, 1000), phone = Size(390, 844);
    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final (dev, size) in [('pc', wide), ('tel', phone)]) {
        store.setHomeExamPrefs(sort: 'newest', status: 'any', period: 'any', limit: 12);
        store.setHomeExamView('all');
        await s('${dev}_${theme}_1_tumu', size, then: toSection);
        store.setHomeExamView('class');
        await s('${dev}_${theme}_2_siniflar', size, then: toSection);
        await s('${dev}_${theme}_3_sinif_ici', size, then: () async {
          await toSection();
          await tapText(tr('{0} sınıfı', [firstClass]));
          await toSection();
        });
        store.setHomeExamView('subject');
        await s('${dev}_${theme}_4_dersler', size, then: toSection);
        await s('${dev}_${theme}_5_ders_ici', size, then: () async {
          await toSection();
          await tapText(first.name);
          await toSection();
        });
        store.setHomeExamView('all');
        if (dev == 'pc') {
          await s('${dev}_${theme}_6_siralama', size, then: () async {
            await toSection();
            await openMenu(tr('Sırala'));
          });
          await s('${dev}_${theme}_7_durum', size, then: () async {
            await toSection();
            await openMenu(tr('Durum'));
          });
        } else {
          // Telefonda tüm tercihler tek alt pencerede.
          await s('${dev}_${theme}_6_tercihler', size, then: () async {
            await toSection();
            await openMenu(tr('Sırala ve süz'));
          });
        }
        store.setHomeExamPrefs(sort: 'avgHigh', status: 'incomplete');
        await s('${dev}_${theme}_8_suzulmus', size, then: toSection);
        store.setHomeExamPrefs(sort: 'newest', status: 'any');
      }
    }
    store.setHomeExamView('all');
    L10n.use('tr');
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
    // ignore: avoid_print
    print('SORUNLAR ${problems.length}\n${problems.join('\n')}');
  });
}
