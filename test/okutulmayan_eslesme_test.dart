import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/omr_reader.dart';

/// Okutulmayan öğrenci / öğrencisi bulunamayan kâğıt (2026-12-11): başka
/// sınıfın kâğıdı bu sınıfın sınavına okutulmuşsa nedeni söylenir ve doğru
/// sınıfa taşınır; bir rakamı yanlış okunan numara karşılıklı tek eşleşmeyle
/// bulunur; baştaki sıfırlar yok sayılır.
void main() {
  Exam exam(String id, String cls, {String? common}) =>
      Exam.fromKeyString(id: id, name: 'Anayasal Düzen', className: cls, key: 'ABCDEABCDE').copyWith(commonId: common);

  OmrResult read(String number, {int seed = 0}) => OmrResult(
    questions: [
      for (var q = 0; q < 10; q++) OmrQuestion(Answer(MarkState.filled, {(q * (seed + 1) + seed) % 5}), const []),
    ],
    studentNumber: number,
    numberPattern: number,
    markers: const [],
  );

  const resul = Student(id: 'r', firstName: 'Resul', lastName: 'Öztaş', number: '23330190', className: 'E');
  const zulkuf = Student(id: 'z', firstName: 'Zülküf Can', lastName: 'Demir', number: '23330173', className: 'E');
  const kaan = Student(id: 'k', firstName: 'Kaan', lastName: 'Sarıca', number: '23330299', className: 'H');

  test('başında 00 olan numara (0023330190) listedeki 23330190 ile eşleşir', () {
    final e = exam('e', 'E');
    final s = AppStore()
      ..exams.add(e)
      ..students.addAll(const [resul, zulkuf]);
    expect(s.addScan(e, read('0023330190')).studentId, 'r');
  });

  test('H sınıfının kâğıdı E sınavına okutulursa: ortak sınavda H şubesine kaydedilir', () {
    final e = exam('e', 'E', common: 'c1'), h = exam('h', 'H', common: 'c1');
    final s = AppStore()
      ..exams.addAll([e, h])
      ..students.addAll(const [resul, zulkuf, kaan]);
    final sh = s.addScan(e, read('0023330299'));
    expect(sh.examId, 'h');
    expect(sh.studentId, 'k');
  });

  test('H şubesinin sınavı yoksa kâğıt bekler ama nedeni söylenir; taşınınca H sınavı açılır', () {
    final e = exam('e', 'E');
    final s = AppStore()
      ..exams.add(e)
      ..students.addAll(const [resul, zulkuf, kaan]);
    final sh = s.addScan(e, read('0023330299'));
    expect(sh.studentId, isNull);
    expect(s.ownerElsewhere(sh)?.id, 'k');
    // E öğrencisinin numarası okunan kâğıt "başka sınıfın" sayılmaz.
    expect(s.ownerElsewhere(s.addScan(e, read('0023330555', seed: 2))), isNull);
  });

  test('eski kayıt: E sınavında bekleyen H kâğıdı yeniden eşleştirmede H şubesine taşınır', () {
    final e = exam('e', 'E', common: 'c1'), h = exam('h', 'H', common: 'c1');
    final s = AppStore()
      ..exams.addAll([e, h])
      ..students.addAll(const [resul, zulkuf, kaan]);
    // Eski sürümde böyle kaydedilmişti.
    s.sheets.add(Sheet(examId: 'e', studentId: null, answers: read('x').answers, readNumber: '0023330299'));
    // Sınavda okunmuş başka bir kâğıt (okuma başlamış sayılsın).
    s.addScan(h, read('23330299', seed: 3));
    // Kaan'ın H'de zaten kâğıdı var: taşınmaz (üzerine yazılmaz).
    expect(s.rematchAll(), 0);
    expect(s.sheets.where((x) => x.examId == 'e' && x.studentId == null).length, 1);
  });

  test('eski kayıt taşınır (sahibinin kâğıdı yoksa)', () {
    final e = exam('e', 'E', common: 'c1'), h = exam('h', 'H', common: 'c1');
    final s = AppStore()
      ..exams.addAll([e, h])
      ..students.addAll(const [resul, zulkuf, kaan]);
    s.sheets.add(Sheet(examId: 'e', studentId: null, answers: read('x').answers, readNumber: '0023330299'));
    expect(s.rematchAll(), 1);
    final moved = s.sheets.single;
    expect(moved.examId, 'h');
    expect(moved.studentId, 'k');
  });

  test('bir rakamı yanlış okunan numara: karşılıklı tek yakın eşleşme', () {
    final e = exam('e', 'E');
    final s = AppStore()
      ..exams.add(e)
      ..students.addAll(const [resul, zulkuf, Student(id: 'y', firstName: 'Yusuf', lastName: 'Ak', number: '23330194', className: 'E')]);
    // 23330197 hem 190'a hem 194'e tek hane uzak: tek başına karar verilemez.
    final a = s.addScan(e, read('0023330197', seed: 1));
    expect(a.studentId, isNull);
    // 23330133 yalnız 173'e tek hane uzak → Zülküf.
    final b = s.addScan(e, read('0023330133', seed: 2));
    expect(b.studentId, 'z');
    expect(b.autoMatch, 'near');
  });

  test('mutualNear: kâğıt tek öğrenciye, öğrenci tek kâğıda yakınsa eşleşir', () {
    final e = exam('e', 'E');
    final s1 = Sheet(examId: 'e', studentId: null, answers: const [], readNumber: '0023330290');
    final s2 = Sheet(examId: 'e', studentId: null, answers: const [], readNumber: '0023330555');
    final hit = AppStore.mutualNear([s1, s2], [(e, resul), (e, zulkuf)]);
    expect(identical(hit?.$1, s1), isTrue);
    expect(hit?.$3.id, 'r');
    // İki kâğıt da Resul'e yakınsa karar verilmez.
    final s3 = Sheet(examId: 'e', studentId: null, answers: const [], readNumber: '0023330197');
    expect(AppStore.mutualNear([s1, s3], [(e, resul), (e, zulkuf)]), isNull);
  });

  test('aynı numara iki sınıfta kayıtlı: iki sahip de bulunur, tekrar listesi', () {
    final a = exam('a', 'A', common: 'c'), h = exam('h', 'H', common: 'c'), d = exam('d', 'D', common: 'c');
    final s = AppStore()
      ..exams.addAll([a, h, d])
      ..students.addAll(const [
        Student(id: 'm1', firstName: 'Metin', lastName: 'BAYKAL', number: '23330132', className: 'H'),
        Student(id: 'm2', firstName: 'METİN', lastName: 'BAYKAL', number: '23330132', className: 'D'),
        resul,
      ]);
    final sh = Sheet(examId: 'a', studentId: null, answers: const [], readNumber: '0023330132', unplaced: true);
    s.sheets.add(sh);
    expect(s.ownersElsewhere(sh).map((x) => x.className), ['D', 'H']);
    expect(s.ownerElsewhere(sh), isNull);
    expect(s.duplicateNumbers().keys, [23330132]);
    // Tek sahip olsaydı yeniden eşleştirme taşırdı; iki sahipte dokunulmaz.
    expect(s.rematchAll(), 0);
  });
}
