import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/key_import.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/official_exams.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/official_exam_screen.dart';

String letters(List<int?> k) => k.map((c) => c == null ? '·' : String.fromCharCode(65 + c)).join();

void main() {
  test('hazır resmî düzenler tek A4 forma sığar ve bölümleri geçerlidir', () {
    final all = officialExams();
    expect(all.map((e) => e.id).toSet().length, all.length);
    for (final e in all) {
      expect(e.questions, lessThanOrEqualTo(100), reason: e.title);
      expect(ExamSection.validate(e.sections, e.questions), isNull, reason: e.title);
      expect(e.sources, isNotEmpty, reason: e.title);
      FormLayout(questionCount: e.questions, choiceCount: e.choices, booklets: 2, digits: 10);
    }
    final lgs = all.firstWhere((e) => e.id == 'lgs');
    expect((lgs.questions, lgs.choices, lgs.wrongsPerCorrect), (90, 4, 3));
    final tyt = [for (final e in all) if (e.exam == 'TYT') e.questions];
    expect(tyt.fold(0, (a, b) => a + b), 120);
    final kpss = [for (final e in all) if (e.exam == 'KPSS') e.questions];
    expect(kpss.fold(0, (a, b) => a + b), 120);
    for (final id in ['ayt_say', 'ayt_ea', 'ayt_soz', 'ydt']) {
      expect(all.firstWhere((e) => e.id == id).questions, 80, reason: id);
    }
  });

  test('her testi 1\'den numaralayan cevap anahtarı doğru derse yerleşir', () {
    const text = '''
2026 TYT CEVAP ANAHTARI
A KİTAPÇIĞI
TÜRKÇE TESTİ
1-A 2-B 3-C 4-D 5-E
SOSYAL BİLİMLER TESTİ
1-E 2-D 3-C
B KİTAPÇIĞI
TÜRKÇE TESTİ
1-B 2-C 3-D 4-E 5-A
SOSYAL BİLİMLER TESTİ
1-A 2-A 3-A
''';
    final r = parseKeyText(text, questions: 100, choices: 5, sectionSizes: [5, 3]);
    expect(letters(r.keys[0]!.sublist(0, 8)), 'ABCDEEDC');
    expect(letters(r.keys[1]!.sublist(0, 8)), 'BCDEAAAA');
    // Bölüm bilgisi verilmezse eski davranış: sonraki test öncekinin üstüne yazar.
    final plain = parseKeyText(text, questions: 100, choices: 5);
    expect(letters(plain.keys[0]!.sublist(0, 8)), 'EDCDE···');
  });

  test('tablo hâlinde (kitapçık sütunlu) anahtarda da numara geri dönünce sıradaki derse geçer', () {
    const text = '''
Soru | A Kitapçığı | B Kitapçığı
1 | A | B
2 | B | C
1 | C | D
2 | D | E
''';
    final r = parseKeyText(text, questions: 100, choices: 5, sectionSizes: [2, 2]);
    expect(letters(r.keys[0]!.sublist(0, 4)), 'ABCD');
    expect(letters(r.keys[1]!.sublist(0, 4)), 'BCDE');
  });

  test('düz numaralı (1–60) anahtar bölümlü düzende de olduğu gibi kalır', () {
    final text = [for (var i = 1; i <= 60; i++) '$i-${'ABCDE'[i % 5]}'].join(' ');
    final r = parseKeyText(text, questions: 100, choices: 5, sectionSizes: [40, 20]);
    expect(r.keys[0]!.where((c) => c != null).length, 60);
    expect(r.keys[0]![59], 0); // 60 % 5 = 0 → A
  });

  testWidgets('LGS denemesi: 90 soru, 4 şık, 3 yanlış 1 doğru ve 6 ders bölümüyle kaydedilir', (tester) async {
    tester.view.physicalSize = const Size(1200, 6000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = AppStore();
    store.students.add(Student(id: 's1', firstName: 'Ali', lastName: 'Veli', number: '1', className: '8-A'));
    final lgs = officialExams().firstWhere((e) => e.id == 'lgs');
    await tester.pumpWidget(StoreScope(store: store, child: MaterialApp(home: NewExamScreen(official: lgs))));
    await tester.pumpAndSettle();
    expect(find.byType(OfficialExamBanner), findsOneWidget);
    expect(find.text('Soru sayısı: 90'), findsOneWidget);
    for (var i = 0; i < 90; i++) {
      await tester.tap(find.widgetWithText(OutlinedButton, 'ABCD'[i % 4]));
    }
    await tester.pump();
    await tester.tap(find.text('Sınavı kaydet'));
    await tester.pump();
    expect(store.exams, hasLength(1));
    final e = store.exams.single;
    expect(e.questionCount, 90);
    expect(e.choiceCount, 4);
    expect(e.rule.wrongsPerCorrect, 3);
    expect(e.sections.map((s) => s.count), [20, 10, 10, 10, 20, 20]);
    expect(e.name, startsWith('LGS – '));
  });

  testWidgets('MEBİ / ÖSYM denemesi ekranı tüm hazır düzenleri listeler', (tester) async {
    tester.view.physicalSize = const Size(1000, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(StoreScope(store: AppStore(), child: const MaterialApp(home: OfficialExamScreen())));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNWidgets(officialExams().length));
    expect(find.textContaining('kopyalamaz'), findsOneWidget);
  });
}
