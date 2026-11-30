import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

/// Soru sayıları farklı derslerin isimli formları tek PDF'te karışık
/// okutulduğunda her kâğıt kendi dersinin yerleşimiyle okunur ve o derse,
/// o sınıfa kaydedilir.
void main() {
  String key(int n) => List.generate(n, (i) => 'ABCDE'[(i * 3 + 1) % 5]).join();
  // 6 ders, soru sayıları farklı; her ders 2 şubeye ortak sınav.
  const subjects = {'mat': 40, 'tur': 25, 'fiz': 14, 'kim': 13, 'biy': 12, 'tar': 20};
  final exams = <Exam>[
    for (final e in subjects.entries)
      for (final c in ['9-A', '9-B'])
        Exam.fromKeyString(id: '${e.key}_$c', name: e.key, className: c, key: key(e.value)).copyWith(commonId: e.key),
  ];
  AppStore store() => AppStore()
    ..exams.addAll(exams)
    ..students.addAll(const [
      Student(id: 'a1', firstName: 'Ada', lastName: 'Er', number: '101', className: '9-A'),
      Student(id: 'b1', firstName: 'Ece', lastName: 'Ay', number: '201', className: '9-B'),
    ]);

  GrayImage sheet(Exam e, int number, Map<int, List<int>> answers) {
    final layout = FormLayout(questionCount: e.questionCount, choiceCount: e.choiceCount);
    final im = FormRaster(layout).render(
      answers: answers,
      studentNumber: number.toString().padLeft(6, '0'),
      code: FormCode(examCode: FormCode.examCodeOf(e.id), studentNumber: number),
    );
    return GrayImage.fromImage(im);
  }

  test('farklı yapıdaki dersin kâğıdı kendi yerleşimiyle okunur ve oraya kaydedilir', () {
    final s = store();
    final start = s.examById('mat_9-A')!; // okutmaya Matematik'ten başlandı
    final spec = mixedSpecFor(s, start);
    for (final e in exams.where((e) => e.id != start.id)) {
      final number = e.className == '9-A' ? 101 : 201;
      final answers = {for (var q = 0; q < e.questionCount; q++) q: [(q * 2 + e.questionCount) % 5]};
      final (r, used, other) = readSheetMixed(sheet(e, number, answers), spec);
      final same = e.questionCount == start.questionCount;
      expect(other, same ? null : e.id, reason: e.id);
      expect(used.questions, e.questionCount);
      expect([for (final q in r.questions) q.answer.marked.single], [for (var q = 0; q < e.questionCount; q++) answers[q]!.single],
          reason: e.id);
      final target = other == null ? start : s.examById(other)!;
      final sh = s.addScan(target, r, bulk: BulkScan(s.classGroupOf(target)));
      expect((sh.examId, sh.studentId), (e.id, number == 101 ? 'a1' : 'b1'));
    }
    expect(s.sheets.length, exams.length - 1);
  });

  test('aynı yapıdaki sınavın kâğıdı yeniden okunmaz', () {
    final s = store();
    final start = s.examById('mat_9-A')!;
    final e = s.examById('mat_9-B')!;
    final (r, used, other) = readSheetMixed(sheet(e, 201, {0: [1]}), mixedSpecFor(s, start));
    expect(other, isNull);
    expect(used.questions, 40);
    final sh = s.addScan(start, r, bulk: BulkScan(s.classGroupOf(start)));
    expect((sh.examId, sh.studentId), ('mat_9-B', 'b1'));
  });
}
