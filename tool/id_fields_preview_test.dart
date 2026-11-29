// Formda kodlanacak bilgiler seçimi önizlemesi: flutter test tool/id_fields_preview_test.dart
// Görüntüler build/screenshots/kimlik_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/exam_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('kimlik alanları önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('kimlik')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    final exam = store.exams.firstWhere((e) => !e.kidForm && e.questionCount <= 60);
    store.setIdFields(exam, const IdFields(name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters));

    Future<void> openSheet() async {
      tester.state<NavigatorState>(find.byType(Navigator).first)
          .push(MaterialPageRoute(builder: (_) => ExamScreen(examId: exam.id)));
      await tester.pumpAndSettle();
      if (find.text(tr('Form yazdır')).evaluate().isEmpty) {
        await tester.tap(find.byIcon(Icons.more_vert).first);
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(tr('Form yazdır')).first);
      await tester.pumpAndSettle();
    }

    Future<void> openDialog() async {
      await openSheet();
      await tester.tap(find.text(tr('Formda kodlanacak bilgiler')).first);
      await tester.pumpAndSettle();
    }

    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final n = dark ? '_gece' : '';
      await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'kimlik_1_telefon_yazdir$n', then: openSheet);
      await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'kimlik_2_telefon_secim$n', then: openDialog);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 900), 'kimlik_3_masaustu_secim$n', then: openDialog);
      debugDefaultTargetPlatformOverride = null;
    }
    store.themeMode = 'light';
    // Yabancı öğrenci kimliği: pasaport seçimi ve ülke listesi.
    store.setIdFields(exam, const IdFields(group: true, idDigits: 9, idKind: IdFields.passport));
    await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'kimlik_4_telefon_pasaport', then: () async {
      await openDialog();
      await tester.drag(find.byType(SingleChildScrollView).last, const Offset(0, -300));
      await tester.pumpAndSettle();
    });
    await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'kimlik_5_telefon_ulkeler', then: () async {
      await openDialog();
      final kind = find.byWidgetPredicate((w) => w is DropdownButtonFormField<String>);
      await tester.ensureVisible(kind);
      await tester.pumpAndSettle();
      await tester.tap(kind);
      await tester.pumpAndSettle();
    });
    store.setIdFields(exam, const IdFields(group: true).withPreset(IdPreset.byCode('sy')!));
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 900), 'kimlik_6_masaustu_ulke', then: openDialog);
    debugDefaultTargetPlatformOverride = null;
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
