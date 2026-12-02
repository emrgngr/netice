import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';

void main() {
  test('okunamayan kâğıt saklanır, elle girilince öğrenciye kâğıt olur', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('okunamayan'));
    s.exams.clear();
    s.students.clear();
    s.sheets.clear();
    s.students.addAll([
      Student(id: 'a', firstName: 'Nihat', lastName: 'Çellek', number: '23330030', className: 'A'),
      Student(id: 'b', firstName: 'Ece', lastName: 'Demir', number: '23330031', className: 'A'),
    ]);
    // B kitapçığı soruları ters sırada.
    final exam = Exam.fromKeyString(id: 'e', name: 'Silah ve Atış', className: 'A', key: 'ABCDE').copyWith(bookletOrders: [
      [4, 3, 2, 1, 0]
    ]);
    s.exams.add(exam);
    s.sheets.add(Sheet(examId: 'e', studentId: 'b', answers: [for (var i = 0; i < 5; i++) Answer(MarkState.filled, {i})]));
    expect(s.missingStudents(exam).map((x) => x.id), ['a']);

    final u = await s.addUnreadScan('e', 'tarama.pdf · s.2', 'Kâğıdın dört köşesindeki siyah kareler bulunamadı.',
        region: 'köşe kareleri', jpeg: Uint8List.fromList([1, 2, 3]));
    expect(s.unreadOf(exam), hasLength(1));
    expect(s.unreadImageFile(u), isNotNull);

    // JSON'a yazılır ve geri okunur.
    final j = jsonDecode(jsonEncode(s.toJsonMap())) as Map<String, dynamic>;
    expect((j['unreadScans'] as List).single['source'], 'tarama.pdf · s.2');

    // B kitapçığında kâğıttaki sırayla: 1. soru E (4), 2. soru boş...
    final printed = [
      Answer(MarkState.filled, {4}),
      const Answer.blank(),
      Answer(MarkState.filled, {2}),
      Answer(MarkState.filled, {1}),
      Answer(MarkState.filled, {0}),
    ];
    final sheet = s.addManualSheet(exam, 'a', printed, booklet: 1, from: u);
    expect(sheet.booklet, 1);
    expect(sheet.imageId, u.imageId);
    expect(sheet.autoMatch, 'manual');
    // A sırasına çevrildi: A'nın 5. sorusu kâğıttaki 1. soru.
    expect(sheet.answers[4].marked, {4});
    expect(sheet.answers[3].marked, isEmpty);
    expect(sheet.answers[0].marked, {0});
    expect(sheet.needsReview, isFalse);
    expect(s.unreadScans, isEmpty);
    expect(s.missingStudents(exam), isEmpty);
    expect(s.sheetImageFile(sheet), isNotNull);

    // Sınav silinince okunamayan kâğıtları da gider.
    await s.addUnreadScan('e', 'x', 'y');
    s.deleteExam('e');
    expect(s.unreadScans, isEmpty);
  });
}
