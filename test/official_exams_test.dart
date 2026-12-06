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
      expect(e.questions, lessThanOrEqualTo(FormLayout.maxQuestions), reason: e.title);
      expect(ExamSection.validate(e.sections, e.questions), isNull, reason: e.title);
      expect(e.sources, isNotEmpty, reason: e.title);
      // Kullanılan testlerin toplamı formdaki soru sayısına eşit.
      expect(e.takenTests.fold(0, (a, t) => a + e.keyTests[t]), e.questions, reason: e.title);
      FormLayout(questionCount: e.questions, choiceCount: e.choices, booklets: 2, digits: 10);
    }
    OfficialExam byId(String id) => all.firstWhere((e) => e.id == id);
    expect((byId('lgs').questions, byId('lgs').choices, byId('lgs').wrongsPerCorrect), (90, 4, 3));
    expect(byId('tyt').questions, 120);
    expect(byId('kpss').questions, 120);
    expect(byId('ayt').questions, 160);
    expect(byId('tyt1').questions + byId('tyt2').questions, 120);
    expect(byId('kpss_gy').questions + byId('kpss_gk').questions, 120);
    for (final id in ['ayt_say', 'ayt_ea', 'ayt_soz', 'ydt']) {
      expect(byId(id).questions, 80, reason: id);
    }
  });

  test('AYT anahtarından yalnız alanın testleri, formdaki sırayla alınır', () {
    // Belge: 4 test × 40, her biri 1'den numaralı. Test t'nin soru i cevabı (t + i) % 5.
    final text = [
      for (var t = 0; t < 4; t++) ...['TEST ${t + 1}', for (var i = 1; i <= 40; i++) '$i-${'ABCDE'[(t + i) % 5]}'],
    ].join('\n');
    final doc = parseKeyText(text, questions: FormLayout.maxQuestions, choices: 5, sectionSizes: [40, 40, 40, 40]);
    expect(doc.keys[0]!.where((c) => c != null).length, 160);
    OfficialExam byId(String id) => officialExams().firstWhere((e) => e.id == id);
    final ea = byId('ayt_ea').fit(doc); // TDE-SB1 (test 0) + Matematik (test 2)
    expect(ea.keys[0]!.length, 80);
    expect(ea.keys[0]![0], (0 + 1) % 5);
    expect(ea.keys[0]![40], (2 + 1) % 5);
    final say = byId('ayt_say').fit(doc); // Matematik + Fen
    expect(say.keys[0]![0], (2 + 1) % 5);
    expect(say.keys[0]![79], (3 + 40) % 5);
    final all = byId('ayt').fit(doc);
    expect(all.keys[0]!.length, 160);
    expect(all.keys[0]![120], (3 + 1) % 5);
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
