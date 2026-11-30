// Veliye gönder önizlemesi: flutter test tool/veli_gonder_onizleme_test.dart
//   [--dart-define=LANG_SHOT=en]
// Görüntüler build/screenshots/veli/ altına yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/parent_send_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('veliye gönder', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/veli').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('veli')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final exam = store.exams.firstWhere((e) => !e.kidForm && !e.isMultiSubject && store.resultsOf(e).length > 5);
    final ids = [for (final r in store.resultsOf(exam)) r.sheet.studentId].whereType<String>().toList();
    // Örnek veli bilgileri: kimine iki telefon + e-posta, kimine yalnız biri.
    for (final (i, id) in ids.indexed) {
      final k = store.students.indexWhere((s) => s.id == id);
      if (k < 0) continue;
      final s = store.students[k];
      store.students[k] = s.copyWith(
        parentPhone: i % 4 == 3 ? '' : '0532 ${(100 + i * 7) % 900 + 100} ${10 + i} ${20 + i}',
        parentPhone2: i % 3 == 0 ? '0533 ${(200 + i * 5) % 900 + 100} ${30 + i} ${40 + i}' : '',
        parentEmail: i % 2 == 0 ? 'veli${i + 1}@ornek.com' : '',
      );
    }
    store.markParentSent(exam.id, ids[0]);
    store.markParentSent(exam.id, ids[1]);
    final sheetStudent = store.studentById[ids[0]]!;

    Future<void> push(Widget page) async {
      tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => page));
      await tester.pumpAndSettle();
    }

    for (final theme in ['light', 'dark']) {
      store.setThemeMode(theme);
      for (final mobile in [true, false]) {
        parentSendDebugMobile = mobile;
        final dev = mobile ? 'telefon' : 'masaustu';
        final size = mobile ? const Size(390, 1500) : const Size(1440, 1000);
        if (!mobile) debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        await shot(tester, NeticeApp(store: store, splash: false), size, 'veli/${lang}_${theme}_${dev}_1_toplu',
            then: () => push(ParentSendScreen(examId: exam.id)));
        await shot(tester, NeticeApp(store: store, splash: false), mobile ? const Size(390, 1700) : const Size(1440, 1300),
            'veli/${lang}_${theme}_${dev}_2_tek_ogrenci', then: () async {
          await push(ParentSendScreen(examId: exam.id));
          final ctx = tester.element(find.byType(ParentSendScreen));
          showParentSendSheet(ctx, exam, sheetStudent);
          await tester.pumpAndSettle();
        });
        await shot(tester, NeticeApp(store: store, splash: false), size, 'veli/${lang}_${theme}_${dev}_3_yol_secimi', then: () async {
          await push(ParentSendScreen(examId: exam.id));
          await tester.tap(find.byIcon(Icons.expand_more_rounded).first);
          await tester.pumpAndSettle();
        });
        await shot(tester, NeticeApp(store: store, splash: false), mobile ? const Size(390, 1100) : const Size(1440, 1000),
            'veli/${lang}_${theme}_${dev}_4_sablon', then: () async {
          await push(ParentSendScreen(examId: exam.id));
          await tester.tap(find.byIcon(Icons.edit_note_rounded).first);
          await tester.pumpAndSettle();
        });
        debugDefaultTargetPlatformOverride = null;
      }
    }
    parentSendDebugMobile = null;
    store.setThemeMode('light');
    debugDisableShadows = true;
  });
}
