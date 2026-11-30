// Önizleme aracı; ekran sınıflarının test için açılmış alanlarını kullanır.
// ignore_for_file: invalid_use_of_visible_for_testing_member
// "Telefondan al" önizlemesi: flutter test tool/telefondan_al_preview_test.dart
// Görüntüler build/screenshots/telefondan_al_*.png olarak yazılır.
// Önizleme aracı test dışında (tool/) olduğu için test üyelerine erişim uyarısı kapatılır.
// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/lan_sync.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/core/phone_link.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/phone_link_screen.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('telefondan al önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('telefon')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    final exam = store.exams.first;
    store.sheets.removeWhere((s) => s.examId == exam.id);
    final students = store.studentsOf(exam.className);

    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final n = dark ? '_gece' : '';

      // 1. Bilgisayar ana sayfası: "Kâğıt okut" kartı.
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 900), 'telefondan_al_1_masaustu_ana$n');

      // 2. Bilgisayarda okutma ekranı: "Telefondan al" açık, telefondan 3 kâğıt gelmiş.
      store.sheets.removeWhere((s) => s.examId == exam.id);
      final phoneSheets = [
        for (final (i, st) in students.take(3).indexed)
          store.addScan(
              exam,
              readSheet(
                  GrayImage.fromImage(FormRaster(layoutFor(exam)).render(
                      answers: {for (var q = 0; q < exam.questionCount; q++) q: [(exam.questions[q].correct.first + (q % (4 + i) == 0 ? 1 : 0)) % exam.choiceCount]},
                      studentNumber: (int.tryParse(st.number) ?? 0).toString().padLeft(exam.numberDigits, '0'))),
                  specFor(store, exam))),
      ].reversed.toList();
      await shot(
        tester,
        StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: ScanScreen(examId: exam.id),
          ),
        ),
        const Size(1280, 860),
        'telefondan_al_1b_masaustu_dugme$n',
      );
      ScanScreen.debugPhone = ('Telefon', 3);
      await shot(
        tester,
        StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: ScanScreen(examId: exam.id, preview: [
              for (final sh in phoneSheets) (tr('Telefon'), sh, null, null),
            ]),
          ),
        ),
        const Size(1280, 860),
        'telefondan_al_2_masaustu_okut$n',
        then: () async {
          await tester.tap(find.text('Telefondan al'));
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 400)));
          await tester.pump();
          await tester.pump(const Duration(seconds: 5));
        },
      );
      ScanScreen.debugPhone = null;
      // Açık kapıyı kapat.
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));

      // 3. Telefonda "Okut": sınav listesinin altında "Bilgisayara okut".
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'telefondan_al_3_telefon_okut$n',
          then: () async => tester.tap(find.text('Okut').first));

      // 4. Telefonda "Bilgisayara okut": bulunan bilgisayar.
      PhoneLinkScreen.debugPeers = [const LanPeer('192.168.1.20', phoneLinkPort, 'Ayşe Yılmaz', 'Matematik 1. yazılı')];
      await shot(
        tester,
        StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: const PhoneLinkScreen(),
          ),
        ),
        const Size(390, 844),
        'telefondan_al_4_telefon_baglan$n',
      );
      PhoneLinkScreen.debugPeers = null;
      debugDefaultTargetPlatformOverride = null;
    }
    store.themeMode = 'light';
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
