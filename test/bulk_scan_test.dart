import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/omr_reader.dart';

/// Tüm sınıfların formlarını tek oturumda karışık okutma: her kâğıt doğru
/// sınıfa yerleşir, bulunamayanlar ayrı bekler.
void main() {
  final base = Exam.fromKeyString(id: 'a', name: 'Fizik', className: '9-A', key: 'ABCDEABCDE');
  final a = base.copyWith(commonId: 'fizik');
  final b = base.copyWith(id: 'b', className: '9-B', commonId: 'fizik');
  final c = base.copyWith(id: 'c', className: '10-A', commonId: 'fizik');

  AppStore store() => AppStore()
    ..exams.addAll([c, b, a])
    ..students.addAll(const [
      Student(id: 'a1', firstName: 'Ada', lastName: 'Er', number: '101', className: '9-A'),
      Student(id: 'a2', firstName: 'Can', lastName: 'Su', number: '102', className: '9-A'),
      Student(id: 'b1', firstName: 'Ece', lastName: 'Ay', number: '201', className: '9-B'),
      Student(id: 'b2', firstName: 'Mert', lastName: 'Kaya', number: '7', className: '9-B'),
      Student(id: 'c1', firstName: 'Nur', lastName: 'Gül', number: '301', className: '10-A'),
      Student(id: 'c2', firstName: 'Ali', lastName: 'Tan', number: '7', className: '10-A'),
    ]);

  OmrResult read(String? number, {int seed = 0, String? name, String? group}) {
    final full = number != null && !number.contains('?');
    return OmrResult(
      questions: [
        for (var q = 0; q < 10; q++) OmrQuestion(Answer(MarkState.filled, {(q * (seed + 1) + seed) % 5}), const []),
      ],
      studentNumber: full ? number : null,
      numberPattern: number,
      markers: const [],
      name: name,
      group: group,
    );
  }

  test('sınıflar doğal sırayla gelir', () {
    final s = store();
    expect(s.classGroupOf(a).map((e) => e.className), ['9-A', '9-B', '10-A']);
    expect(s.classGroupOf(base), [base]);
  });

  test('karışık kâğıtlar öğrenci numarasından doğru sınıfa yerleşir', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    final x = s.addScan(a, read('201', seed: 1), bulk: bulk);
    final y = s.addScan(a, read('301', seed: 2), bulk: bulk);
    final z = s.addScan(a, read('102', seed: 3), bulk: bulk);
    expect((x.examId, x.studentId), ('b', 'b1'));
    expect((y.examId, y.studentId), ('c', 'c1'));
    expect((z.examId, z.studentId), ('a', 'a2'));
    expect(s.unplacedIn(bulk.exams), isEmpty);
  });

  test('aynı numara iki sınıfta: ad ayırır, ad yoksa sınıfı bulunamadı', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    final named = s.addScan(a, read('7', seed: 1, name: 'ALI TAN'), bulk: bulk);
    expect((named.examId, named.studentId), ('c', 'c2'));
    final unknown = s.addScan(a, read('7', seed: 2), bulk: bulk);
    expect(unknown.studentId, isNull);
    expect(unknown.unplaced, isTrue);
    expect(s.classesWithNumber(bulk.exams, '7'), ['9-B', '10-A']);
    // Öğretmen başka sınıftan öğrenciyi seçince kâğıt o sınıfa taşınır.
    s.assignSheet(unknown, 'b2');
    final moved = s.sheets.last;
    expect((moved.examId, moved.studentId, moved.unplaced), ('b', 'b2', false));
  });

  test('formdaki şube alanı sınıfı belirler', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    final sh = s.addScan(a, read('7', group: '10A'), bulk: bulk);
    expect((sh.examId, sh.studentId), ('c', 'c2'));
  });

  test('listede olmayan numara ayrı listede bekler, sınıfın eleme mantığına karışmaz', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    s.addScan(a, read('101', seed: 1), bulk: bulk);
    final lost = s.addScan(a, read('999', seed: 2), bulk: bulk);
    expect(lost.unplaced, isTrue);
    expect(lost.examId, 'a');
    // 9-A'da tek kâğıdı gelmeyen (a2) var ama bu kâğıt ona verilmemeli.
    expect(s.resolveUnmatched(a), isEmpty);
    expect(Sheet.fromJson(lost.toJson()).unplaced, isTrue);
  });

  test('eksik numara: kâğıdı gelmeyen öğrenciler arasında bütün sınıflarda tek uyan', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    final sh = s.addScan(a, read('3?1', seed: 1), bulk: bulk);
    expect((sh.examId, sh.studentId, sh.autoMatch), ('c', 'c1', 'number'));
  });

  test('sonunda tek kâğıt ve tek eksik öğrenci kalırsa eşleşir', () {
    final s = store();
    final bulk = BulkScan(s.classGroupOf(a));
    for (final (i, n) in ['101', '102', '201', '301'].indexed) {
      s.addScan(a, read(n, seed: i + 1), bulk: bulk);
    }
    s.addScan(a, read('7', seed: 8, name: 'MERT KAYA'), bulk: bulk);
    final blank = s.addScan(a, read(null, seed: 9), bulk: bulk);
    expect(blank.unplaced, isTrue);
    final done = s.resolveUnplaced(bulk.exams);
    expect(done[blank]?.examId, 'c');
    expect(done[blank]?.studentId, 'c2');
  });

  test('toplu olmayan okuma eskisi gibi', () {
    final s = store();
    final sh = s.addScan(a, read('201'));
    expect(sh.examId, 'a');
    expect(sh.studentId, isNull);
    expect(sh.unplaced, isFalse);
  });
}
