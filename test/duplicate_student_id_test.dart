import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/import_export.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';

/// Windows'ta saat çözünürlüğü düşük olduğundan aynı Excel'in sayfaları
/// eski sürümde aynı öğrenci kimliklerini alabiliyordu.
void main() {
  test('içe aktarılan öğrencilerin kimlikleri her zaman farklıdır', () {
    final a = StudentImport.parseRows([
      ['No', 'Ad', 'Soyad'],
      ['1', 'Ali', 'Kaya'],
    ], defaultClass: 'A');
    final b = StudentImport.parseRows([
      ['No', 'Ad', 'Soyad'],
      ['2', 'Can', 'Öz'],
    ], defaultClass: 'B');
    expect(a.single.id, isNot(b.single.id));
  });

  test('kayıttaki aynı kimlikli öğrenciler açılışta ayrılır, kâğıtlar doğru öğrenciye bağlanır', () async {
    Exam exam(String id, String c) => Exam(id: id, name: 'S', className: c, date: DateTime(2026, 12, 1), choiceCount: 5,
        questions: [Question(no: 1, correct: {0})]);
    final old = AppStore()
      ..students.addAll([
        Student(id: 'x_0', firstName: 'Ali', lastName: 'Kaya', number: '23330001', className: 'A'),
        Student(id: 'x_0', firstName: 'Can', lastName: 'Öz', number: '23330087', className: 'C'),
      ])
      ..exams.addAll([exam('ea', 'A'), exam('ec', 'C')])
      ..sheets.addAll([
        Sheet(examId: 'ea', studentId: 'x_0', answers: [Answer.choice(0)]),
        Sheet(examId: 'ec', studentId: 'x_0', answers: [Answer.choice(0)]),
      ]);
    final dir = Directory.systemTemp.createTempSync('dupid');
    File('${dir.path}/netice_data.json').writeAsStringSync(jsonEncode(old.toJsonMap()));
    final st = AppStore();
    await st.load(dir: dir);
    final ids = st.students.map((s) => s.id).toSet();
    expect(ids.length, 2);
    final byId = st.studentById;
    expect(byId[st.sheetsOf('ea').single.studentId]!.className, 'A');
    expect(byId[st.sheetsOf('ec').single.studentId]!.className, 'C');
  });
}

