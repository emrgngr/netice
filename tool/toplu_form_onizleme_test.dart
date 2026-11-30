// Toplu optik form ekranı önizlemesi: flutter test tool/toplu_form_onizleme_test.dart
// Görüntüler build/screenshots/toplu_form_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/batch_forms.dart';
import 'package:netice/reports/pdf_documents.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/batch_forms_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('toplu optik form önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('toplu')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    // Örnek: 6 ders, her biri bütün sınıflarda (ortak sınav).
    final base = store.exams.first;
    for (final (i, name) in ['Matematik', 'Türkçe', 'Fen Bilimleri', 'Sosyal Bilgiler', 'İngilizce', 'Din Kültürü'].indexed) {
      for (final c in store.classNames) {
        store.exams.add(base.copyWith(
            id: 'ders_${i}_$c', name: '$name · 1. Yazılı', className: c, commonId: 'ders_$i', date: DateTime(2026, 11, 20 + i)));
      }
    }
    debugPrint('sınav: ${store.exams.map((e) => '${e.name}/${e.className}').join(', ')}');

    // Örnek PDF: 6 ders × bütün sınıflar, sınıfa göre, her ders + sınıf başında ayırıcı.
    final groups = batchExamGroups(store.exams).where((g) => g.key.startsWith('ders_')).toList().reversed.toList();
    final plan = planBatchForms(store, groups, store.classNames, const BatchFormOptions(spares: 1));
    final pdf = await tester.runAsync(() => buildBatchFormsPdf(plan.pages, school: store.reportSchool));
    File('build/screenshots/toplu_form_ornek.pdf').writeAsBytesSync(pdf!);
    debugPrint('örnek PDF: ${plan.pages.length} sayfa, ${plan.forms} form');

    Future<void> open() async {
      BatchFormsScreen.open(tester.element(find.byType(Scaffold).first));
      await tester.pumpAndSettle();
    }

    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final n = dark ? '_gece' : '';
      await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'toplu_form_telefon$n', then: open);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 900), 'toplu_form_masaustu$n', then: open);
      debugDefaultTargetPlatformOverride = null;
    }
    store.themeMode = 'light';
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
