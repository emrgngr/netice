import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

/// Formda kodlanan kimlik bilgileri: ad soyad, sınıf/şube, kimlik no.
void main() {
  const all = IdFields(name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters);

  GrayImage gray(img.Image im) => GrayImage.fromImage(im);
  GrayImage jpeg(img.Image im, {int quarterTurns = 0}) {
    final g = GrayImage.decode(Uint8List.fromList(img.encodeJpg(im, quality: 80)))!;
    return g.rotate(quarterTurns);
  }

  test('klasik formun yerleşimi değişmez', () {
    final l = FormLayout(questionCount: 100, choiceCount: 5, digits: 10);
    expect(l.extended, isFalse);
    expect(l.answerBubble(0, 0).x, closeTo(34, 1e-9));
    expect(l.answerBubble(0, 0).y, closeTo(110, 1e-9));
    expect(l.answerBubble(26, 0).y, closeTo(110 + 6.2, 1e-9));
    expect(l.studentBubble(0, 0).x, closeTo(126, 1e-9));
    expect(l.perColumn, 25);
  });

  test('alanlar sayfaya sığar, kutular üst üste binmez', () {
    for (final lang in ['tr', 'en', 'de', 'es', 'az', 'ru', 'ar']) {
      for (final booklets in [1, 2, 8]) {
        final ids = all.copyWith(letters: IdFields.lettersFor(lang), idDigits: 12);
        final cap = FormLayout.capacityFor(ids, booklets: booklets);
        expect(cap, greaterThanOrEqualTo(50), reason: lang);
        final l = FormLayout(questionCount: cap, choiceCount: 5, digits: 10, ids: ids, booklets: booklets);
        final g = l.idGeometry!;
        final boxes = [g.name!, g.number, g.group!, g.nationalId!, if (g.booklet != null) g.booklet!];
        for (final b in boxes) {
          expect(b.x0, greaterThanOrEqualTo(24));
          expect(b.x1, lessThanOrEqualTo(186.01), reason: '$lang $booklets');
        }
        for (var i = 0; i < boxes.length; i++) {
          for (var j = i + 1; j < boxes.length; j++) {
            final a = boxes[i], b = boxes[j];
            final overlap = a.x0 < b.x1 && b.x0 < a.x1 && a.y0 < b.y1 && b.y0 < a.y1;
            expect(overlap, isFalse, reason: '$lang $booklets: $i–$j');
          }
        }
        // Son soru alt bilginin üstünde, cevaplar ızgaraların altında.
        final last = l.answerBubble(cap - 1, 4);
        expect(last.y, lessThanOrEqualTo(259));
        expect(last.x + FormLayout.bubbleRadius, lessThan(190));
        expect(l.answerTop - 8.2, greaterThan(g.bottom + 5));
      }
    }
    // Ad soyad seçilmeyince 100 soru sığar.
    expect(FormLayout.capacityFor(const IdFields(group: true, idDigits: 11)), 100);
  });

  test('sıkı yerleşimde ad soyadla 100 soru sığar ve okunur', () {
    for (final lang in ['tr', 'en', 'de', 'es', 'az', 'ru', 'ar']) {
      for (final booklets in [1, 4]) {
        final ids = all.copyWith(letters: IdFields.lettersFor(lang), idDigits: 12, compact: true);
        expect(FormLayout.capacityFor(ids, booklets: booklets), 100, reason: lang);
        final l = FormLayout(questionCount: 100, choiceCount: 5, digits: 10, ids: ids, booklets: booklets);
        expect(l.compact, isTrue);
        final last = l.answerBubble(99, 4);
        expect(last.y, lessThanOrEqualTo(259), reason: lang);
        expect(last.x + l.bubbleR, lessThan(190), reason: lang);
        expect(l.answerTop - 8.2, greaterThan(l.idGeometry!.bottom + 5));
        // Daireler birbirine değmez; sütunlar üst üste binmez.
        expect(l.rowStep, greaterThan(2 * l.bubbleR + 0.8), reason: lang);
        expect(l.answerBubble(20, 0).x - 8.6, greaterThan(l.answerBubble(0, 4).x + 2.9), reason: lang);
      }
    }
    final ids = all.copyWith(compact: true);
    final l = FormLayout(questionCount: 100, choiceCount: 5, digits: 10, ids: ids);
    final im = FormRaster(l).render(
      answers: {for (var q = 0; q < 100; q++) q: [(q * 3) % 5]},
      studentNumber: '0000000077',
      firstName: 'ALİ',
      lastName: 'VELİOĞLU',
    );
    for (final (name, g) in [('düz', gray(im)), ('jpeg, ters', jpeg(im, quarterTurns: 2))]) {
      final r = readSheet(g, const ReadSpec(questions: 100, choices: 5, digits: 10, ids: IdFields(
          name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters, compact: true)));
      expect(r.idForm, isTrue, reason: name);
      expect(r.studentNumber, '0000000077', reason: name);
      expect(r.name, 'ALİ VELİOĞLU', reason: name);
      for (var q = 0; q < 100; q++) {
        expect(r.questions[q].answer.marked, {(q * 3) % 5}, reason: '$name soru ${q + 1}');
      }
    }
    expect(Exam.fromJson(Exam.fromKeyString(id: 'x', name: 'x', className: 'x', key: 'AB').copyWith(idFields: ids).toJson()).idFields, ids);
  });

  test('ad soyad, sınıf/şube, kimlik no ve numara okunur', () {
    final l = FormLayout(questionCount: 40, choiceCount: 5, digits: 10, ids: all);
    final im = FormRaster(l).render(
      answers: {for (var q = 0; q < 40; q++) q: [q % 5]},
      studentNumber: '0000001042',
      firstName: 'AYŞE NUR',
      lastName: 'ÖZTÜRK',
      group: '09B',
      nationalId: '12345678901',
    );
    for (final (name, g) in [('düz', gray(im)), ('jpeg, ters', jpeg(im, quarterTurns: 2)), ('jpeg, yan', jpeg(im, quarterTurns: 1))]) {
      final r = OmrReader(l).read(g);
      expect(r.studentNumber, '0000001042', reason: name);
      expect(r.name, 'AYŞE NUR ÖZTÜRK', reason: name);
      expect(r.group, '9B', reason: name);
      expect(r.nationalId, '12345678901', reason: name);
      expect(r.idForm, isTrue);
      for (var q = 0; q < 40; q++) {
        expect(r.questions[q].answer.marked, {q % 5}, reason: '$name soru ${q + 1}');
      }
    }
  });

  test('okuyucu kimlik bilgili ve klasik formu kendisi ayırt eder', () {
    const spec = ReadSpec(questions: 30, choices: 4, digits: 10, ids: all);
    final ext = FormLayout(questionCount: 30, choiceCount: 4, digits: 10, ids: all);
    final classic = FormLayout(questionCount: 30, choiceCount: 4, digits: 10);
    final a = readSheet(gray(FormRaster(ext).render(answers: {0: [1], 1: [2]}, studentNumber: '0000000007', lastName: 'ER')), spec);
    expect(a.idForm, isTrue);
    expect(a.studentNumber, '0000000007');
    expect(a.name, 'ER');
    expect(a.questions[1].answer.marked, {2});
    final b = readSheet(gray(FormRaster(classic).render(answers: {0: [1], 1: [2]}, studentNumber: '0000000008')), spec);
    expect(b.idForm, isFalse);
    expect(b.studentNumber, '0000000008');
    expect(b.questions[1].answer.marked, {2});
  });

  test('seçilen alanlar sınava kaydedilir; sığmıyorsa klasik form basılır', () {
    final e = Exam.fromKeyString(id: 'e', name: 'D', className: '9-A', key: 'ABCD' * 20)
        .copyWith(numberDigits: 10, idFields: all);
    final back = Exam.fromJson(e.toJson());
    expect(back.idFields, all);
    expect(formIdsOf(back), IdFields.none, reason: '80 soru ad ızgarasıyla sığmaz');
    expect(formIdsOf(back.copyWith(idFields: all.copyWith(name: false))).any, isTrue);
    expect(Exam.fromJson(Exam.fromKeyString(id: 'x', name: 'x', className: 'x', key: 'AB').toJson()).idFields.any, isFalse);
  });

  group('eşleştirme', () {
    final exam = Exam.fromKeyString(id: 'e', name: 'Deneme', className: '9-A', key: 'ABCDE');
    OmrResult read({String? number, String? nid, String? group, int seed = 0}) => OmrResult(
          questions: [for (var q = 0; q < 5; q++) OmrQuestion(Answer(MarkState.filled, {(q + seed) % 5}), const [])],
          studentNumber: number,
          numberPattern: number,
          markers: const [],
          nationalId: nid,
          group: group,
          idForm: true,
        );
    AppStore store() => AppStore()
      ..exams.add(exam)
      ..students.addAll(const [
        Student(id: 's1', firstName: 'Ada', lastName: 'Er', number: '1', className: '9-A', nationalId: '11111111110'),
        Student(id: 's2', firstName: 'Can', lastName: 'Su', number: '2', className: '9-A', nationalId: '22222222220'),
      ]);

    test('numara boşsa kimlik numarasından bulunur', () {
      final s = store();
      expect(s.addScan(exam, read(nid: '22222222220')).studentId, 's2');
      final partial = s.addScan(exam, read(nid: '1111111?110', seed: 1));
      expect(partial.studentId, 's1');
      expect(partial.autoMatch, 'id');
    });

    test('isimsiz formda kodlanan şube ortak sınavın o şubesine yönlendirir', () {
      final a = exam.copyWith(commonId: 'c');
      final b = exam.copyWith(id: 'e2', className: '9-B', commonId: 'c');
      final s = AppStore()
        ..exams.addAll([a, b])
        ..students.addAll(const [
          Student(id: 'a1', firstName: 'Ada', lastName: 'Er', number: '5', className: '9-A'),
          Student(id: 'b1', firstName: 'Can', lastName: 'Su', number: '5', className: '9-B'),
        ]);
      final sh = s.addScan(a, read(number: '5', group: '9B'));
      expect(sh.examId, 'e2');
      expect(sh.studentId, 'b1');
      expect(s.addScan(a, read(number: '5', group: '9A', seed: 1)).studentId, 'a1');
    });

    test('sınıf adları karşılaştırılır', () {
      expect(AppStore.groupKey('9-A'), '9A');
      expect(AppStore.groupKey('09/a'), '9A');
      expect(AppStore.groupKey('9. Sınıf / A Şubesi'), '9A');
      expect(AppStore.groupKey('11'), '11');
    });

    test('kimlik numarası ortak sınav dosyasına yazılmaz', () {
      const st = Student(id: 's', firstName: 'A', lastName: 'B', number: '1', className: 'X', nationalId: '123');
      expect(Student.fromJson(st.toJson()).nationalId, '123');
    });
  });
  group('yabancı öğrenci kimliği', () {
    const passport = IdFields(group: true, idDigits: 9, idKind: IdFields.passport);

    test('tür ve özel ad kaydedilir', () {
      for (final ids in [
        const IdFields(idDigits: 11, idKind: IdFields.mixed),
        passport,
        const IdFields(idDigits: 8, idKind: IdFields.custom, idLabel: 'Öğrenci belge no'),
      ]) {
        expect(IdFields.fromJson(ids.toJson()), ids);
      }
      expect(IdFields.fromJson({'idDigits': 11, 'idKind': 'xx'}).idKind, IdFields.national);
      expect(const IdFields(idDigits: 11, idKind: IdFields.mixed).idChars.length, 10);
      expect(passport.idChars.length, 36);
      expect(IdFields.normalizeId(' u-123 456 '), 'U123456');
    });

    test('pasaport kutusu sayfaya sığar; ad soyadla sıkı yerleşime geçer', () {
      expect(FormLayout.capacityFor(passport), greaterThanOrEqualTo(60));
      final withName = passport.copyWith(name: true, letters: IdFields.turkishLetters, idDigits: 12);
      for (final booklets in [1, 4]) {
        final cap = FormLayout.capacityFor(withName.copyWith(compact: true), booklets: booklets);
        expect(cap, greaterThanOrEqualTo(40), reason: '$booklets');
        final l = FormLayout(questionCount: cap, choiceCount: 5, digits: 10, ids: withName.copyWith(compact: true), booklets: booklets);
        expect(l.compact, isTrue);
        expect(l.answerBubble(cap - 1, 4).y, lessThanOrEqualTo(259));
        expect(l.idGeometry!.nationalId!.x1, lessThanOrEqualTo(186.01));
      }
    });

    test('harf ve rakamlı pasaport numarası okunur', () {
      final l = FormLayout(questionCount: 30, choiceCount: 5, digits: 10, ids: passport);
      for (final nid in ['U12345678', 'AB1234']) {
        final im = FormRaster(l).render(
          answers: {for (var q = 0; q < 30; q++) q: [q % 5]},
          studentNumber: '0000000321',
          group: '10C',
          nationalId: nid,
        );
        for (final (name, g) in [('düz', gray(im)), ('jpeg, ters', jpeg(im, quarterTurns: 2))]) {
          final r = readSheet(g, const ReadSpec(questions: 30, choices: 5, digits: 10, ids: passport));
          expect(r.idForm, isTrue, reason: name);
          expect(r.nationalId, nid, reason: '$name $nid');
          expect(r.studentNumber, '0000000321', reason: name);
          expect(r.group, '10C', reason: name);
          for (var q = 0; q < 30; q++) {
            expect(r.questions[q].answer.marked, {q % 5}, reason: '$name soru ${q + 1}');
          }
        }
      }
    });

    test('her ülke biçimi kaydedilir, sayfaya sığar ve okunur', () {
      for (final (p, named) in [for (final p in IdPreset.all) ...[(p, false), (p, true)]]) {
        final base = const IdFields(group: true).withPreset(p);
        final ids = named ? base.copyWith(name: true, letters: IdFields.lettersFor('az'), compact: true) : base;
        expect(IdFields.fromJson(ids.toJson()), ids, reason: p.code);
        expect(ids.idAlnum, p.alnum, reason: p.code);
        expect(p.length, inInclusiveRange(IdFields.minIdDigits, IdFields.maxIdDigits), reason: p.code);
        final cap = FormLayout.capacityFor(ids, booklets: 4);
        expect(cap, greaterThanOrEqualTo(40), reason: p.code);
        final l = FormLayout(questionCount: cap, choiceCount: 5, digits: 10, ids: ids, booklets: 4);
        final g = l.idGeometry!;
        final boxes = [g.number, g.group!, g.nationalId!, g.booklet!, if (named) g.name!];
        for (final b in boxes) {
          expect(b.x1, lessThanOrEqualTo(186.01), reason: p.code);
        }
        for (var i = 0; i < boxes.length; i++) {
          for (var j = i + 1; j < boxes.length; j++) {
            final a = boxes[i], b = boxes[j];
            expect(a.x0 < b.x1 && b.x0 < a.x1 && a.y0 < b.y1 && b.y0 < a.y1, isFalse, reason: '${p.code} $i–$j');
          }
        }
        expect(l.answerBubble(cap - 1, 4).y, lessThanOrEqualTo(259), reason: p.code);
        expect(l.answerTop - 8.2, greaterThan(g.bottom + 5), reason: '${p.code} $named');
      }
      for (final (code, nid) in [('mx', 'GODE561231HDFRRN09'), ('cn', '11010519491231002X'), ('kr', '9001011234567')]) {
        final ids = IdFields.none.withPreset(IdPreset.byCode(code)!);
        final l = FormLayout(questionCount: 20, choiceCount: 5, digits: 10, ids: ids);
        final im = FormRaster(l).render(answers: {0: [2]}, studentNumber: '0000000009', nationalId: nid);
        final r = readSheet(jpeg(im, quarterTurns: 2), ReadSpec(questions: 20, choices: 5, digits: 10, ids: ids));
        expect(r.nationalId, nid, reason: code);
        expect(r.questions[0].answer.marked, {2}, reason: code);
      }
    });

    test('yabancı kimlik no ile öğrenci bulunur', () {
      final exam = Exam.fromKeyString(id: 'e', name: 'Deneme', className: '9-A', key: 'ABCDE');
      final s = AppStore()
        ..exams.add(exam)
        ..students.addAll(const [
          Student(id: 'f1', firstName: 'Omar', lastName: 'Ali', number: '7', className: '9-A', nationalId: 'u 1234-5678'),
          Student(id: 'f2', firstName: 'Lena', lastName: 'Kim', number: '8', className: '9-A', nationalId: '99123456780'),
        ]);
      OmrResult res(String nid) => OmrResult(
            questions: [for (var q = 0; q < 5; q++) OmrQuestion(Answer(MarkState.filled, {q % 5}), const [])],
            studentNumber: null,
            markers: const [],
            nationalId: nid,
            idForm: true,
          );
      expect(s.addScan(exam, res('U12345678')).studentId, 'f1');
      expect(s.addScan(exam, res('99123456780')).studentId, 'f2');
    });
  });
}
