// Çoklu seçip silme önizlemesi: flutter test tool/coklu_silme_test.dart
// Görüntüler build/screenshots/coklu_silme/<ad>[_gece].png olarak yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/bank/outcome_lists_screen.dart';
import 'package:netice/ui/desktop_shell.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/students_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('çoklu seçip silme', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    L10n.use(const String.fromEnvironment('LANG_SHOT', defaultValue: 'tr'));
    Directory('build/screenshots/coklu_silme').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('coklu')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    final exams = store.exams.take(3).toList();
    final cls = store.classNames.first;
    final students = store.studentsOf(cls);
    const phone = Size(390, 844), desk = Size(1440, 900);

    Future<void> push(Widget page) async {
      tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => page));
      await tester.pumpAndSettle();
    }

    Future<void> reveal(Finder f) async {
      final list = find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down);
      for (var i = 0; i < 30 && f.evaluate().isEmpty; i++) {
        await tester.drag(list.last, const Offset(0, -250), warnIfMissed: false);
        await tester.pumpAndSettle();
      }
      await tester.ensureVisible(f.first);
      await tester.pumpAndSettle();
    }

    Future<void> pickExams() async {
      await reveal(find.text(exams[0].name));
      await tester.longPress(find.text(exams[0].name).first);
      await tester.pumpAndSettle();
      await reveal(find.text(exams[1].name));
      await tester.tap(find.text(exams[1].name).first);
      await tester.pumpAndSettle();
    }

    Future<void> pressDelete() async {
      await tester.tap(find.byIcon(Icons.delete_outline_rounded).last);
      await tester.pumpAndSettle();
    }

    Future<void> pickStudents() async {
      await push(Scaffold(body: StudentsScreen(initialClass: cls)));
      await reveal(find.text(students[0].fullName));
      await tester.longPress(find.text(students[0].fullName).first);
      await tester.pumpAndSettle();
      await reveal(find.text(students[2].fullName));
      await tester.tap(find.text(students[2].fullName).first);
      await tester.pumpAndSettle();
    }

    Future<void> pickResults() async {
      await push(ExamScreen(examId: exams[0].id));
      await reveal(find.text('Seç ve sil'));
      await tester.tap(find.text('Seç ve sil').first);
      await tester.pumpAndSettle();
      final rs = [...store.resultsOf(exams[0])]..sort((a, b) => b.score.compareTo(a.score));
      for (final r in rs.skip(1).take(3)) {
        final f = find.text(store.studentById[r.sheet.studentId]!.fullName);
        await reveal(f);
        await tester.tap(f.first);
        await tester.pumpAndSettle();
      }
    }

    for (final dark in [false, true]) {
      store.setThemeMode(dark ? 'dark' : 'light');
      final n = dark ? '_gece' : '';
      final app = NeticeApp(store: store, splash: false);
      await shot(tester, app, phone, 'coklu_silme/1_telefon_sinavlar_secili$n', then: pickExams);
      await shot(tester, app, phone, 'coklu_silme/2_telefon_silme_onayi$n', then: () async {
        await pickExams();
        await pressDelete();
      });
      await shot(tester, app, phone, 'coklu_silme/3_telefon_ogrenciler_secili$n', then: pickStudents);
      await shot(tester, app, phone, 'coklu_silme/4_telefon_ogrenci_silme_onayi$n', then: () async {
        await pickStudents();
        await pressDelete();
      });
      await shot(tester, app, phone, 'coklu_silme/5_telefon_okunan_kagitlar$n', then: pickResults);
      await shot(tester, app, phone, 'coklu_silme/6_telefon_kazanim_listeleri$n', then: () => push(const OutcomeListsScreen()));

      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, app, desk, 'coklu_silme/7_masaustu_pano_secili$n', then: pickExams);
      await shot(tester, app, desk, 'coklu_silme/8_masaustu_sinavlar_ctrl$n', then: () async {
        await push(const Scaffold(body: DesktopExamsWorkspace()));
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        for (final name in {for (final e in exams) e.name}) {
          await tester.tap(find.text(name).first);
          await tester.pumpAndSettle();
        }
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
      });
      await shot(tester, app, desk, 'coklu_silme/9_masaustu_delete_tusu$n', then: () async {
        await push(const Scaffold(body: DesktopExamsWorkspace()));
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.tap(find.text(exams[0].name).first);
        await tester.tap(find.text(exams[1].name).first);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.delete);
        await tester.pumpAndSettle();
      });
      await shot(tester, app, desk, 'coklu_silme/10_masaustu_ogrenciler_shift$n', then: () async {
        await push(Scaffold(body: StudentsScreen(initialClass: cls)));
        await tester.tap(find.text('Seç').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text(students[1].fullName).first);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
        await tester.tap(find.text(students[5].fullName).first);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
        await tester.pumpAndSettle();
      });
      debugDefaultTargetPlatformOverride = null;
    }
    store.setThemeMode('light');
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), desk, 'coklu_silme/11_masaustu_geri_al', then: () async {
        await push(Scaffold(body: StudentsScreen(initialClass: cls)));
        await tester.tap(find.text('Seç').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text(students.last.fullName).first);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.delete);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FilledButton, 'Sil').last);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
      });
    debugDefaultTargetPlatformOverride = null;
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
