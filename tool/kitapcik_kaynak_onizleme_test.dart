// Kitapçık oluşturucu: ders notlarından soru, yüzde oranı, tek/çok ders önizlemesi.
//   flutter test tool/kitapcik_kaynak_onizleme_test.dart
// Çıktı: build/screenshots/kaynak_*.png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/booklet_wizard_screen.dart';
import 'package:netice/ui/bank/note_source_sheet.dart';
import 'package:netice/ui/theme.dart';

import 'bank_preview_test.dart' show seedBank;
import 'screenshots_test.dart' show loadFonts, shot;

Widget _themed(Widget home, AppStore store, {bool dark = false}) => StoreScope(
      store: store,
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: NTheme.light(),
          darkTheme: NTheme.dark(),
          themeMode: dark ? ThemeMode.dark : ThemeMode.light,
          home: home),
    );

void _seedMore(BankStore b) {
  final now = DateTime.now();
  var n = 0;
  BankQuestion q(String subject, String topic, Difficulty d) => BankQuestion(
        id: 'x${n++}',
        subject: subject,
        grade: '9. sınıf',
        topic: topic,
        difficulty: d,
        text: '$subject · $topic sorusu ${n + 1}',
        choices: const ['A', 'B', 'C', 'D'],
        choiceCount: 4,
        correct: const {1},
        created: now,
        updated: now,
      );
  b.addQuestions([
    for (final d in Difficulty.values)
      for (var i = 0; i < 4; i++) ...[
        q('Kimya', i.isEven ? 'Atom modelleri' : 'Periyodik sistem', d),
        q('Biyoloji', i.isEven ? 'Hücre' : 'Canlıların sınıflandırılması', d),
      ],
  ]);
  b.addNotes([
    BankNote(id: 'nk1', subject: 'Kimya', grade: '9. sınıf', topic: 'Atom modelleri', title: 'Atom modelleri özeti', body: 'Dalton, Thomson, Rutherford, Bohr.', created: now, updated: now),
    BankNote(id: 'nb1', kind: NoteKind.tip, subject: 'Biyoloji', topic: 'Hücre', title: 'Hücre zarı', body: 'Seçici geçirgendir.', created: now, updated: now),
  ]);
}

void main() {
  testWidgets('kitapçık kaynakları önizlemesi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('kaynakshots');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.seedDemo();
    final b = BankStore.instance;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      await seedBank(b);
      _seedMore(b);
      final hafta1 = b.addFolder('1. Hafta · Hareket ve Kuvvet', FolderKind.notes);
      final kimya = b.addFolder('Kimya özetleri', FolderKind.notes);
      b.moveNotes(['n1', 'n2'], hafta1.id);
      b.moveNotes(['nk1'], kimya.id);
    });

    for (final dark in [false, true]) {
      final sfx = dark ? '_gece' : '';
      await shot(tester, _themed(BookletWizardScreen(booklet: b.bookletById('k1')), store, dark: dark), const Size(390, 900), 'kaynak_1_sihirbaz$sfx');
      await shot(tester, _themed(const Scaffold(body: NoteSourceSheet(appendedNoteIds: ['n3'])), store, dark: dark), const Size(390, 1000),
          'kaynak_2_notlar$sfx', then: () async {
        await tester.tap(find.text('Enerji ve dönüşümleri'));
        await tester.pump();
        await tester.tap(find.text('Hız formülü'));
      });
      await shot(
          tester,
          _themed(const Scaffold(body: AutoPickSheet(used: {}, subjects: {'Fizik', 'Kimya', 'Biyoloji'})), store, dark: dark),
          const Size(390, 1700),
          'kaynak_3_cok_ders$sfx');
      await shot(tester, _themed(const Scaffold(body: AutoPickSheet(used: {}, subjects: {'Fizik'})), store, dark: dark), const Size(390, 1400),
          'kaynak_4_oran_uyari$sfx', then: () async {
        final boxes = find.byType(TextField);
        await tester.enterText(boxes.at(1), '40');
        await tester.enterText(boxes.at(3), '25');
        FocusManager.instance.primaryFocus?.unfocus();
      });
    }
    debugDisableShadows = true;
  });
}
