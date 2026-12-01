import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';

/// Öğrenci kısa numarasını (ör. 1234) 10 haneli kutunun soluna ya da sağına
/// yazıp kalan sütunları boş bırakır; numara yine okunmalı ve öğrenci bulunmalı.
void main() {
  Exam exam(String cls) => Exam(
        id: 'e',
        name: 'Fizik',
        className: cls,
        date: DateTime(2026, 12, 1),
        choiceCount: 5,
        questions: [for (var i = 0; i < 20; i++) Question(no: i + 1, correct: {i % 5})],
        numberDigits: 10,
      );

  OmrResult readWith(String number) {
    final layout = FormLayout(questionCount: 20, choiceCount: 5, digits: 10);
    final im = FormRaster(layout).render(
      answers: {for (var i = 0; i < 20; i++) i: [i % 5]},
      studentNumber: number,
    );
    return readerFor(exam('9-A')).read(GrayImage.fromImage(im));
  }

  test('soldan yazılmış kısa numara okunur ve eşleşir', () {
    final r = readWith('1234      ');
    expect(r.studentNumber, '1234');
    final e = exam('9-A');
    final store = AppStore()
      ..students.add(Student(id: 's1', firstName: 'Ali', lastName: 'Kaya', number: '1234', className: '9-A'))
      ..exams.add(e);
    expect(store.addScan(e, r).studentId, 's1');
  });

  test('sağa yaslı kısa numara okunur', () {
    expect(readWith('      1234').studentNumber, '1234');
    expect(readWith('   57     ').studentNumber, '57');
  });

  test('aradaki boş sütun okunamayan rakam sayılır', () {
    final r = readWith('12 4      ');
    expect(r.studentNumber, isNull);
    expect(r.numberPattern, '12?4');
  });

  test('sınıf adı farklı yazılmışsa öğrenciler yine bulunur', () {
    final e = exam('9-A');
    final store = AppStore()
      ..students.add(Student(id: 's1', firstName: 'Ali', lastName: 'Kaya', number: '1234', className: '9/A '))
      ..exams.add(e);
    expect(store.studentsOf('9-A').map((s) => s.id), ['s1']);
    expect(store.addScan(e, readWith('1234      ')).studentId, 's1');
  });

  test('öğrenciye özel basılmış formda uzun numara (23330001) makine kodundan bulunur', () {
    final e = exam('A');
    final layout = FormLayout(questionCount: 20, choiceCount: 5, digits: 10);
    final im = FormRaster(layout).render(
      answers: {for (var i = 0; i < 20; i++) i: [i % 5]},
      code: FormCode(examCode: FormCode.examCodeOf(e.id), studentNumber: 23330001),
    );
    final r = readerFor(e).read(GrayImage.fromImage(im));
    expect(r.code?.studentNumber, isNotNull);
    final store = AppStore()
      ..students.addAll([
        Student(id: 's1', firstName: 'Ali', lastName: 'Kaya', number: '23330001', className: 'A'),
        Student(id: 's2', firstName: 'Ayşe', lastName: 'Ak', number: '23330002', className: 'A'),
      ])
      ..exams.add(e);
    expect(store.addScan(e, r).studentId, 's1');
    // Küçük numaralar eskisi gibi aynen yazılır.
    expect(FormCode.keyOf('1042'), 1042);
  });

  test('İ şubesi formdaki I harfiyle eşleşir', () {
    expect(AppStore.groupKey('9-İ'), AppStore.groupKey('9I'));
    expect(AppStore.groupKey('İ'), 'I');
  });

  test('listede başında sıfırla yazılmış numara (0023330353) da eşleşir', () {
    final e = exam('İ');
    final store = AppStore()
      ..students.addAll([
        Student(id: 's1', firstName: 'Ali', lastName: 'Kaya', number: '0023330353', className: 'İ'),
        Student(id: 's2', firstName: 'Can', lastName: 'Öz', number: '000023330354', className: 'İ'),
      ])
      ..exams.add(e);
    expect(store.addScan(e, readWith('0023330353')).studentId, 's1');
    expect(AppStore.numberDistance('00233303?4', '000023330354'), 0);
  });
}
