import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/batch_forms.dart';
import 'package:netice/core/class_results_xlsx.dart';
import 'package:netice/core/marked_batch.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/scoring.dart';
import 'package:netice/core/store.dart';

Exam _exam(String id, String name, String cls, {String? common}) => Exam(
      id: id,
      name: name,
      className: cls,
      commonId: common,
      date: DateTime(2026, 11, 30),
      choiceCount: 5,
      questions: [for (var i = 0; i < 10; i++) Question(no: i + 1, correct: {i % 5})],
    );

Sheet _sheet(String exam, String student, int right) => Sheet(
      examId: exam,
      studentId: student,
      answers: [for (var i = 0; i < 10; i++) i < right ? Answer(MarkState.filled, {i % 5}) : Answer(MarkState.filled, {(i + 1) % 5})],
    );

/// 9-A ve 9-B: Matematik ortak, Fizik yalnız 9-A'da. b3 Matematiğe girmedi.
AppStore _store() {
  final s = AppStore();
  s.students.addAll([
    Student(id: 'a1', firstName: 'Zeynep', lastName: 'Kaya', number: '12', className: '9-A'),
    Student(id: 'a2', firstName: 'Ali', lastName: 'Yıldız', number: '3', className: '9-A'),
    Student(id: 'b1', firstName: 'Ece', lastName: 'Demir', number: '101', className: '9-B'),
    Student(id: 'b2', firstName: 'Can', lastName: 'Öz', number: '102', className: '9-B'),
    Student(id: 'b3', firstName: 'Su', lastName: 'Ak', number: '103', className: '9-B'),
  ]);
  s.exams.addAll([_exam('mat_a', 'Matematik', '9-A', common: 'mat'), _exam('mat_b', 'Matematik', '9-B', common: 'mat'), _exam('fiz_a', 'Fizik', '9-A')]);
  s.sheets.addAll([
    _sheet('mat_a', 'a1', 9),
    _sheet('mat_a', 'a2', 4),
    _sheet('mat_b', 'b1', 7),
    _sheet('mat_b', 'b2', 10),
    _sheet('fiz_a', 'a1', 3),
    _sheet('fiz_a', 'a2', 8),
  ]);
  return s;
}

void main() {
  test('okunan formlar: sınıf, ders ve öğrenci sırası; ayırıcılar ve iki kâğıt düzeni', () {
    final s = _store();
    final groups = markedExamGroups(s);
    expect(groups.length, 2);
    final classes = markedClasses(s, groups);
    expect(classes, ['9-A', '9-B']);
    bool img(Result r) => true;

    final byClass = planMarkedSheets(s, groups, classes, const MarkedOptions(), hasImage: img);
    expect(byClass.items.length, 6);
    expect(byClass.items.first.className, '9-A');
    expect(byClass.items.last.className, '9-B');
    // Sınıf içinde numara sırası: 3 (Ali), 12 (Zeynep).
    expect(byClass.items.first.student!.id, 'a2');

    final byStudent = planMarkedSheets(s, groups, classes, const MarkedOptions(order: MarkedOrder.student), hasImage: img);
    expect([for (final i in byStudent.items.take(4)) i.student!.id], ['a2', 'a2', 'a1', 'a1']);

    final pages = layoutMarkedPages(byClass.items, const MarkedOptions(divider: MarkedDivider.perClass, layout: MarkedLayout.two));
    expect(pages.whereType<MarkedDividerPage>().length, 2);
    // 9-A: 4 kâğıt → 2 sayfa, 9-B: 2 kâğıt → 1 sayfa.
    expect(pages.whereType<MarkedSheetPage>().length, 3);

    final noImg = planMarkedSheets(s, groups, classes, const MarkedOptions(), hasImage: (r) => r.sheet.studentId != 'b1');
    expect(noImg.noImage, 1);

    final parts = splitMarkedItems(byClass.items, MarkedOutput.zipExam);
    expect(parts.map((p) => p.$1).toSet(), {'Matematik', 'Fizik'});
  });

  test('sınıf sonuç belgesi: her sınıf ayrı sayfa, özet, sıralama, formüller', () {
    final s = _store();
    final mat = groupsOf(s);
    final inputs = [for (final e in mat) ClassXlsxInput(e, s.resultsOf(e), s.studentsOf(e.className))];
    final sheets = buildClassResultSheets(inputs, students: s.studentById, o: const ClassXlsxOptions(items: true));
    expect([for (final x in sheets) x.name], ['Genel özet', '9-A', '9-B', 'Tüm öğrenciler', 'Soru analizi']);
    // 9-B: 2 okunan + 1 girmeyen.
    final b = sheets[2];
    final texts = [for (final r in b.rows) for (final c in r) if (c?.v is String) c!.v as String];
    expect(texts, contains('Girmedi'));
    expect(texts, contains('Su'));
    final formulas = [for (final r in b.rows) for (final c in r) if (c?.f != null) c!.f!];
    expect(formulas.any((f) => f.startsWith('IFERROR(AVERAGE(')), isTrue);

    final bytes = writeStyledXlsx(sheets, title: 'Matematik');
    final zip = ZipDecoder().decodeBytes(bytes);
    final names = [for (final f in zip.files) f.name];
    expect(names, containsAll(['xl/workbook.xml', 'xl/styles.xml', 'xl/worksheets/sheet5.xml']));
    final wb = utf8.decode(zip.findFile('xl/workbook.xml')!.content as List<int>);
    expect(wb, contains('_xlnm.Print_Titles'));
    final sh = utf8.decode(zip.findFile('xl/worksheets/sheet2.xml')!.content as List<int>);
    expect(sh, contains('<mergeCell'));
    expect(sh, contains('<f>'));
  });

  test('toplu Excel: ders × sınıf, sınıf çizelgesi, öğrenci karnesi, dosyalara bölme', () {
    final s = _store();
    BulkSubject sub(String key, String name) => BulkSubject(key, name, [
          for (final e in s.exams)
            if ((e.commonId ?? e.name.toLowerCase()) == key) ClassXlsxInput(e, s.resultsOf(e), s.studentsOf(e.className)),
        ]);
    final d = BulkData([sub('fizik', 'Fizik'), sub('mat', 'Matematik')], {'9-A': s.studentsOf('9-A'), '9-B': s.studentsOf('9-B')},
        students: s.studentById, now: DateTime(2026, 12, 8));
    // a1: Matematik 90, Fizik 30 → ortalama 60; b2 Matematikte 100.
    expect(d.meanPct('a1'), closeTo(60, 1e-9));
    expect(d.cell('b2', 'mat')!.genRank, 1);
    expect(d.cell('a1', 'mat')!.genRank, 2);
    expect(d.cell('b3', 'mat'), isNull);

    final single = planBulkXlsx(d, const BulkXlsxOptions(studentSheets: true, subjectSheets: true));
    expect(single.length, 1);
    final sheets = single.first.build();
    final names = sheets.map((x) => x.name).toList();
    expect(names.take(4), ['Genel istatistik', 'Genel sıralama', '9-A', '9-B']);
    expect(names.where((n) => n.startsWith('12 ')).length, 1); // Zeynep Kaya'nın karnesi
    expect(names.any((n) => n.startsWith('Matematik · ')), isTrue);
    // 9-B'de Fizik yok: sınıf çizelgesinde yalnız Matematik sütunu; b3 "Girmedi".
    final b = sheets[3];
    final head = b.rows.firstWhere((r) => r.isNotEmpty && r.first?.v == 'S.No');
    expect(head.map((c) => c?.v), contains('Matematik'));
    expect(head.map((c) => c?.v), isNot(contains('Fizik')));
    expect(b.rows.any((r) => r.length > 4 && r[2]?.v == 'Su' && r[4]?.v == 'Girmedi'), isTrue);

    expect(planBulkXlsx(d, const BulkXlsxOptions(split: BulkSplit.perClass)).map((f) => f.path), ['9-A.xlsx', '9-B.xlsx']);
    final per = planBulkXlsx(d, const BulkXlsxOptions(split: BulkSplit.perStudent));
    expect(per.length, 4); // b3 hiçbir sınava girmedi
    expect(per.first.path, startsWith('9-A/'));
    expect(planBulkXlsx(d, const BulkXlsxOptions(split: BulkSplit.perSubject)).length, 2);
    for (final f in [...single, ...per]) {
      final x = ZipDecoder().decodeBytes(writeStyledXlsx(f.build()));
      expect(x.files.any((a) => a.name == 'xl/workbook.xml'), isTrue);
    }
  });
}

List<Exam> groupsOf(AppStore s) => batchExamGroups(s.exams).firstWhere((g) => g.key == 'mat').exams.toList()
  ..sort((a, b) => a.className.compareTo(b.className));
