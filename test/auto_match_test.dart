import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/omr_reader.dart';

void main() {
  final exam = Exam.fromKeyString(id: 'e', name: 'Deneme', className: '9-A', key: 'ABCDEABCDE');
  AppStore store() => AppStore()
    ..exams.add(exam)
    ..students.addAll(const [
      Student(id: 's1', firstName: 'Ada', lastName: 'Er', number: '1101', className: '9-A'),
      Student(id: 's2', firstName: 'Can', lastName: 'Su', number: '1102', className: '9-A'),
      Student(id: 's3', firstName: 'Ece', lastName: 'Ay', number: '1203', className: '9-A'),
      Student(id: 's4', firstName: 'Mert', lastName: 'Kaya', number: '1204', className: '9-A'),
    ]);

  // Her kâğıt farklı cevaplı olsun (aynı kâğıt sanılmasın).
  OmrResult read(String? pattern, {int seed = 0, String? name}) {
    final full = pattern != null && !pattern.contains('?');
    return OmrResult(
      questions: [
        for (var q = 0; q < 10; q++) OmrQuestion(Answer(MarkState.filled, {(q * (seed + 1) + seed) % 5}), const []),
      ],
      studentNumber: full ? pattern : null,
      numberPattern: pattern,
      markers: const [],
      name: name,
    );
  }

  test('eksik rakamlı numara: okunan rakamlara uyan tek öğrenci bulunur', () {
    final s = store();
    // 1?03 → yalnız 1203 uyar.
    final sh = s.addScan(exam, read('1?03'));
    expect(sh.studentId, 's3');
    expect(sh.autoMatch, 'number');
    expect(sh.readNumber, '1?03');
    expect(Sheet.fromJson(sh.toJson()).autoMatch, 'number');
  });

  test('birden çok öğrenci uyarsa kâğıdı gelenler elenince bulunur', () {
    final s = store();
    // 11?? → 1101 ve 1102 uyar; önce bulunamaz.
    final first = s.addScan(exam, read('11??', seed: 1));
    expect(first.studentId, isNull);
    // 1101 okununca kalan tek aday 1102.
    s.addScan(exam, read('1101', seed: 2));
    final done = s.resolveUnmatched(exam);
    expect(done[first]?.studentId, 's2');
    expect(done[first]?.autoMatch, 'number');
  });

  test('numara hiç kodlanmamış: diğerleri okununca kalan tek öğrenci bulunur', () {
    final s = store();
    final blank = s.addScan(exam, read(null, seed: 1));
    expect(blank.studentId, isNull);
    s.addScan(exam, read('1101', seed: 2));
    s.addScan(exam, read('1102', seed: 3));
    expect(s.resolveUnmatched(exam), isEmpty, reason: 'iki öğrenci kaldı, bir kâğıt: devamsız olabilir');
    s.addScan(exam, read('1203', seed: 4));
    final done = s.resolveUnmatched(exam);
    expect(done[blank]?.studentId, 's4');
    expect(done[blank]?.autoMatch, 'list');
    expect(s.sheetsOf('e').where((x) => x.studentId == null), isEmpty);
  });

  test('öğrenci elle seçilince otomatik bulma işareti kalkar', () {
    final s = store();
    final sh = s.addScan(exam, read('1?03'));
    s.assignSheet(sh, 's4');
    expect(s.sheetsOf('e').single.autoMatch, isNull);
  });

  test('eksik numara + okunan ad: ada en yakın tek öğrenci', () {
    final s = store();
    final sh = s.addScan(exam, read('12??', name: 'MERT KA?A'));
    expect(sh.studentId, 's4');
    expect(sh.autoMatch, 'name');
  });

  test('başkasının numarası kodlanmış (çakışma) kâğıt elemeyle verilmez', () {
    final s = store();
    s.addScan(exam, read('1101', seed: 1));
    s.addScan(exam, read('1102', seed: 2));
    s.addScan(exam, read('1203', seed: 3));
    final c = s.addScan(exam, read('1101', seed: 4));
    expect(s.lastScanStatus, ScanStatus.conflict);
    expect(s.resolveUnmatched(exam), isEmpty);
    expect(s.sheetsOf('e').firstWhere((x) => identical(x.answers, c.answers)).studentId, isNull);
  });
}
