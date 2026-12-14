import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/key_import.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/omr_reader.dart';

/// Altı dersin (2.322 sayfa) toplu okuma denetiminde (2026-12-14) bulunan
/// durumlar: başka bilgisayarda basılmış formun kodu, A işaretli formda B
/// kitapçığı cevapları, sola yaslı numara, aynı numaralı iki kâğıt, B
/// belgesinin konu tablosu.
void main() {
  Answer a(String l) => Answer.choice(l.codeUnitAt(0) - 65);
  const aKey = 'ABCDEABCDEABCDEABCDE', bKey = 'EDCBAEDCBAEDCBAEDCBA';
  List<Set<int>> setsOf(String k) => [
    for (final c in k.split('')) {c.codeUnitAt(0) - 65},
  ];
  Exam exam(String id, String name, String cls, {String key = aKey, String b = bKey, String? common}) =>
      Exam.fromKeyString(id: id, name: name, className: cls, key: key).copyWith(
        commonId: common ?? name,
        bookletOrders: [
          [for (var i = 0; i < 20; i++) i],
        ],
        bookletKeys: [setsOf(b)],
      );
  OmrResult read(String answers, {String? number = '0023330010', String? pattern, int? booklet = 0, FormCode? code}) => OmrResult(
    questions: [for (final c in answers.split('')) OmrQuestion(a(c), const [])],
    studentNumber: number,
    numberPattern: pattern ?? number,
    markers: const [],
    booklet: booklet,
    code: code,
  );
  Student st(String id, String no, String cls) => Student(id: id, firstName: 'Ö', lastName: id.toUpperCase(), number: no, className: cls);

  test('A/B sınavı kitapçık bitleriyle rastlantısal kod eşleşmesine yönlendirilmez', () {
    final e = exam('hukuk-h', 'Hukuk', 'H');
    final store = AppStore()..exams.add(e);
    final own = FormCode.examCodeOf(e.id);
    // Üst iki biti farklı kod: yalnız C ve sonrası kitapçıklarda geçerli.
    final foreign = FormCode(examCode: own ^ 0x4000);
    expect(store.examByCode(foreign), isNull);
    expect(store.examByCode(FormCode(examCode: own))?.id, e.id);
    // 4 kitapçıklı sınavda aynı kod C kitapçığını gösterir.
    final four = e.copyWith(id: 'dort', bookletOrders: [for (var b = 0; b < 3; b++) [for (var i = 0; i < 20; i++) i]]);
    final s4 = AppStore()..exams.add(four);
    expect(s4.examByCode(FormCode(examCode: FormCode.examCodeOf('dort') ^ 0x4000))?.id, 'dort');
  });

  test('kod başka derse gösteriyor ama cevaplar okutulan derse uyuyorsa kâğıt yerinde kalır', () {
    final hukuk = exam('hukuk', 'Hukuk', 'H');
    final insan = exam('insan', 'İnsan Hakları', 'H', key: 'CCCCCDDDDDEEEEEAAAAA', b: 'BBBBBCCCCCDDDDDEEEEE');
    final store = AppStore()
      ..exams.addAll([hukuk, insan])
      ..students.add(st('h1', '23330010', 'H'));
    final s = store.addScan(hukuk, read(aKey, code: FormCode(examCode: FormCode.examCodeOf('insan'))));
    expect(s.examId, 'hukuk');
    expect(s.studentId, 'h1');
  });

  test('A işaretli kâğıdın cevapları B anahtarına açıkça uyuyorsa B ile puanlanır ve kontrole düşer', () {
    final e = exam('silah', 'Silah', 'İ');
    final store = AppStore()
      ..exams.add(e)
      ..students.add(st('s1', '23330010', 'İ'));
    final s = store.addScan(e, read(bKey, booklet: 0));
    expect(s.booklet, 1);
    expect(s.bookletIssue, 'fit:0');
    expect(s.needsReview, isTrue);
    // Cevaplar A'ya uyuyorsa (normal kâğıt) dokunulmaz.
    final store2 = AppStore()
      ..exams.add(e)
      ..students.add(st('s1', '23330010', 'İ'));
    final ok = store2.addScan(e, read('ABCDEABCDEABCDEAAAAA', booklet: 0));
    expect(ok.booklet, 0);
    expect(ok.bookletIssue, isNull);
  });

  test('sola yaslanmış numara (baştaki sıfırlar yok) kâğıdı gelmeyen öğrenciye eşleşir', () {
    final e = exam('cmk', 'CMK', 'A');
    final store = AppStore()
      ..exams.add(e)
      ..students.addAll([st('a30', '23330030', 'A'), st('a31', '23330031', 'A')]);
    final (found, how) = store.inferStudent(e, '2333003131', null);
    expect(found?.id, 'a31');
    expect(how, 'left');
  });

  test('toplu okumada okunamayan hanesi olan numara, tam uyan öğrenciye yerleşir', () {
    final f = exam('f', 'CMK', 'F', common: 'cmk');
    final g = exam('g', 'CMK', 'G', common: 'cmk');
    final store = AppStore()
      ..exams.addAll([f, g])
      ..students.addAll([
        st('f32', '23330232', 'F'),
        // G'de tek hane yakın ve kâğıdı henüz gelmemiş öğrenci.
        st('g33', '23330233', 'G'),
      ]);
    final s = store.addScan(f, read(aKey, number: null, pattern: '002333?232'), bulk: BulkScan([f, g]));
    final placed = store.sheets.firstWhere((x) => x.studentId != null || x.unplaced);
    expect(placed.studentId ?? s.studentId, 'f32');
  });

  test('aynı numaralı iki kâğıtta numarası yer değiştirmiş öğrenci önerilir', () {
    final e = exam('hukuk-a', 'Hukuk', 'A');
    final store = AppStore()
      ..exams.add(e)
      ..students.addAll([st('a23', '23330023', 'A'), st('a32', '23330032', 'A')]);
    store.addScan(e, read(aKey, number: '0023330023'));
    final second = store.addScan(e, read('ABCDEABCDEAAAAAAAAAA', number: '0023330023'));
    expect(store.lastScanStatus, ScanStatus.conflict);
    expect(store.nearMissing(second).map((s) => s.id), ['a32']);
  });

  test('aynı numaralı iki kâğıttan anahtara açıkça uyan öğrenciye yazılır, diğeri kontrole düşer', () {
    final e = exam('my-f', 'Mesleki', 'F');
    final store = AppStore()
      ..exams.add(e)
      ..students.add(st('m', '23330218', 'F'));
    // Önce başka dersin cevaplarıyla doldurulmuş kâğıt geldi.
    store.addScan(e, read('CCCCCDDDDDEEEEEBBBBB', number: '0023330218'));
    final real = store.addScan(e, read(aKey, number: '0023330218'));
    expect(real.studentId, 'm');
    final stray = store.sheetsOf(e.id).where((x) => x.studentId == null).single;
    expect(stray.needsReview, isTrue);
  });

  test('anahtar belgesinin konu tablosu temiz okunur, tek soruluk satır da', () {
    const text = 'Sorular | Hafta | Konu | Adet\n'
        '1–5. sorular | 1. hafta | Ceza hukukunun temel kavramları | 5\n'
        '6. soru | 2. hafta | Kaynaklar ve yorum | 1\n'
        'Cevap dizisi: 1-A 2-A 3-B 4-A 5-D 6-C';
    final r = parseKeyText(text, questions: 6, choices: 5);
    expect(r.topics[1], '1. hafta Ceza hukukunun temel kavramları');
    expect(r.topics[6], '2. hafta Kaynaklar ve yorum');
    expect(topicsFit(r), isTrue);
    // Yalnız B kitapçığının belgesi: konular B'nin numaralarıyla, A'ya yazılmaz.
    final b = parseKeyText('B KİTAPÇIĞI\n$text', questions: 6, choices: 5);
    expect(b.keys.keys, [1]);
    expect(topicsFit(b), isFalse);
  });
}
