import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/scoring.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/ui/exam_settings_screen.dart' show formatKey, keyLength, parseKey;

/// B kitapçığı işaretli kâğıdın A anahtarıyla puanlanması (2026-12-14):
/// B'nin ayrı anahtarı yoksa ya da A ile aynıysa öğretmen uyarılır, anahtar
/// sınav ayarlarından girilebilir ve ortak sınavın tüm şubelerine yazılır.
void main() {
  Answer a(String l) => Answer.choice(l.codeUnitAt(0) - 65);
  const aKey = 'ABCDEABCDEABCDEABCDE', bKey = 'EDCBAEDCBAEDCBAEDCBA';
  Exam base({String id = 'e1', String cls = 'G', String? common}) =>
      Exam.fromKeyString(id: id, name: 'Anayasal Düzen', className: cls, key: aKey).copyWith(commonId: common);
  List<Set<int>> setsOf(String k) => [
    for (final c in k.split('')) {c.codeUnitAt(0) - 65},
  ];
  Exam withB(Exam e, String? key) => e.copyWith(
    bookletOrders: [
      [for (var i = 0; i < 20; i++) i],
    ],
    bookletKeys: key == null ? const [] : [setsOf(key)],
  );

  test('B anahtarı yoksa ya da A ile aynıysa "A ile aynı" sayılır', () {
    expect(withB(base(), null).bookletsLikeA, [1]);
    expect(withB(base(), aKey).bookletsLikeA, [1]);
    expect(withB(base(), bKey).bookletsLikeA, isEmpty);
    // Soru sırası karışık kitapçık A gibi puanlanmaz.
    final shuffled = base().copyWith(
      bookletOrders: [
        [for (var i = 0; i < 20; i++) (i * 7) % 20],
      ],
    );
    expect(shuffled.bookletsLikeA, isEmpty);
    expect(base().bookletsLikeA, isEmpty);
  });

  test('8 kitapçıkta aynı anahtarlı her çift bulunur (ör. B = G)', () {
    // A–H: her kitapçığın anahtarı farklı, yalnız G yanlışlıkla B'nin aynısı.
    const keys = [
      'BCDEABCDEABCDEABCDEA', // B
      'CDEABCDEABCDEABCDEAB', // C
      'DEABCDEABCDEABCDEABC', // D
      'EABCDEABCDEABCDEABCD', // E
      'AAAAABBBBBCCCCCDDDDD', // F
      'BCDEABCDEABCDEABCDEA', // G = B
      'EEEEEDDDDDCCCCCBBBBB', // H
    ];
    final e = base().copyWith(
      bookletOrders: [for (var b = 1; b < 8; b++) [for (var i = 0; i < 20; i++) i]],
      bookletKeys: [for (final k in keys) setsOf(k)],
    );
    expect(e.bookletCount, 8);
    expect(e.sameKeyBooklets, [
      [1, 6]
    ]);
    // Anahtarsız (A ile aynı) kitapçıklar A ile birlikte bir grup olur.
    final none = base().copyWith(bookletOrders: [for (var b = 1; b < 8; b++) [for (var i = 0; i < 20; i++) i]]);
    expect(none.sameKeyBooklets, [
      [0, 1, 2, 3, 4, 5, 6, 7]
    ]);
    expect(withB(base(), bKey).sameKeyBooklets, isEmpty);
  });

  test('kendi anahtarı olan B kâğıdı B anahtarıyla puanlanır', () {
    final e = withB(base(), bKey);
    final sheet = Sheet(examId: e.id, booklet: 1, answers: [for (final c in bKey.split('')) a(c)]);
    expect(Scorer.score(e, sheet).correct, 20);
  });

  OmrResult result({int? booklet, FormCode? code}) => OmrResult(
    questions: [for (final c in bKey.split('')) OmrQuestion(a(c), const [])],
    studentNumber: '1',
    markers: const [],
    booklet: booklet,
    code: code,
  );

  test('sınavda olmayan kitapçık işaretliyse kâğıt sessizce A sayılmaz', () {
    final e = base();
    final store = AppStore()
      ..exams.add(e)
      ..students.add(const Student(id: 's1', firstName: 'İsmail', lastName: 'Elmas', number: '1', className: 'G'));
    final sheet = store.addScan(e, result(code: FormCode(examCode: FormCode.examCodeOf(e.id), booklet: 1)));
    expect(sheet.bookletIssue, 'unknown:1');
    expect(sheet.needsReview, isTrue);
  });

  test('aynı kâğıt önce A sayıldıysa, B okunan yeni okuma eskisinin yerine geçer', () {
    final e = withB(base(), bKey);
    final store = AppStore()
      ..exams.add(e)
      ..students.add(const Student(id: 's1', firstName: 'İsmail', lastName: 'Elmas', number: '1', className: 'G'));
    // Eski sürümde A sayılıp kaydedilmiş kâğıt (bugün A işaretli okunsa da
    // cevaplar B'ye açıkça uyduğu için B sayılır, bkz. okuma_denetim_test).
    store.sheets.add(Sheet(examId: e.id, studentId: 's1', booklet: 0, answers: [for (final c in bKey.split('')) a(c)]));
    expect(store.addScan(e, result(booklet: 0)).bookletIssue, 'fit:0');
    store.sheets
      ..clear()
      ..add(Sheet(examId: e.id, studentId: 's1', booklet: 0, answers: [for (final c in bKey.split('')) a(c)]));
    final again = store.addScan(e, result(booklet: 1));
    expect(again.booklet, 1);
    expect(store.sheetsOf(e.id).length, 1);
    expect(Scorer.score(e, store.sheetsOf(e.id).single).correct, 20);
    // Aynı kitapçıkla yeniden okutmak öncekini korur.
    store.addScan(e, result(booklet: 1));
    expect(store.lastScanStatus, ScanStatus.duplicate);
  });

  test('ortak sınavın bir şubesinde girilen B anahtarı diğer şubelere de yazılır', () {
    final g = withB(base(id: 'g', cls: 'G', common: 'ortak'), null);
    final h = withB(base(id: 'h', cls: 'H', common: 'ortak'), null);
    final other = withB(base(id: 'x', cls: 'G'), null);
    final store = AppStore()..exams.addAll([g, h, other]);
    final fixed = withB(g, bKey);
    store.upsertExam(fixed);
    expect(store.syncCommonKey(fixed), 1);
    expect(store.examById('h')!.hasOwnKey(1), isTrue);
    expect(store.examById('h')!.bookletsLikeA, isEmpty);
    expect(store.examById('x')!.hasOwnKey(1), isFalse, reason: 'ortak olmayan sınava dokunulmaz');
    expect(store.syncCommonKey(fixed), 0, reason: 'değişiklik yoksa sayılmaz');
  });

  test('anahtar kutusu: yazım biçimleri', () {
    expect(parseKey('abcde edcba', 10, 5), setsOf('ABCDEEDCBA'));
    expect(parseKey('1-A 2-B 3-(AC) 4.D', 4, 5), [
      {0},
      {1},
      {0, 2},
      {3},
    ]);
    expect(parseKey('ABCDF', 5, 5), isNull, reason: 'F 5 şıkta yok');
    expect(parseKey('ABCD', 5, 5), isNull);
    expect(keyLength('ABCD'), 4);
    final k = setsOf(bKey);
    expect(parseKey(formatKey(k), 20, 5), k);
    expect(
      formatKey([
        {0, 1},
        {2},
      ]),
      '(AB)C',
    );
  });
}
