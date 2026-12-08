import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/rank_order.dart';
import 'package:netice/core/report.dart';
import 'package:netice/core/scoring.dart';

Student _s(String id, String no, String first, String last) =>
    Student(id: id, firstName: first, lastName: last, number: no, className: '9-A');

void main() {
  test('numara sayı olarak, boş numara sona', () {
    expect(RankOrder.compareNumbers('12', '101'), lessThan(0));
    expect(RankOrder.compareNumbers('', '5'), greaterThan(0));
  });

  test('Türk alfabesi: C < Ç < D, I < İ, Ş < T, Ü < V', () {
    final names = ['Ümit', 'Çağla', 'Cem', 'İlker', 'Işıl', 'Şule', 'Tolga', 'Defne'];
    names.sort(RankOrder.compareText);
    expect(names, ['Cem', 'Çağla', 'Defne', 'Işıl', 'İlker', 'Şule', 'Tolga', 'Ümit']);
  });

  test('eşit puanda önce numara, numara aynıysa ad', () {
    final st = [
      _s('a', '30', 'Zeynep', 'Kaya'),
      _s('b', '7', 'Mert', 'Ak'),
      _s('c', '7', 'Ali', 'Demir'),
      _s('d', '15', 'Can', 'Öz'),
    ];
    RankOrder.source = () => {for (final s in st) s.id: s};
    final exam = Exam(
      id: 'e',
      name: 'Matematik',
      className: '9-A',
      date: DateTime(2026, 12, 8),
      choiceCount: 5,
      questions: [for (var i = 0; i < 4; i++) Question(no: i + 1, correct: {0})],
    );
    Sheet sheet(String id, int right) => Sheet(
        examId: 'e', studentId: id, answers: [for (var i = 0; i < 4; i++) Answer(MarkState.filled, {i < right ? 0 : 1})]);
    final rep = ExamReport.build(exam, [
      Scorer.score(exam, sheet('a', 3)),
      Scorer.score(exam, sheet('b', 3)),
      Scorer.score(exam, sheet('c', 3)),
      Scorer.score(exam, sheet('d', 4)),
    ]);
    expect([for (final s in rep.standings) s.result.sheet.studentId], ['d', 'c', 'b', 'a']);
    expect([for (final s in rep.standings) s.rank], [1, 2, 2, 2]);
    RankOrder.source = null;
  });
}
