import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/scoring.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';

/// Kitapçık türü boş ya da çift işaretli kâğıt sessizce A sayılmaz: cevaplara
/// en çok uyan kitapçık seçilir ve kâğıt kontrole düşer.
void main() {
  final e = Exam.fromKeyString(id: 'kt', name: 'Tarih', className: '10-B', key: 'ABCDEABCDEABCDEABCDE').copyWith(bookletOrders: [
    [for (var i = 0; i < 20; i++) (i * 7 + 3) % 20],
    [for (var i = 0; i < 20; i++) (i * 11 + 1) % 20],
  ]);
  final layout = FormLayout(questionCount: 20, choiceCount: 5, booklets: 3, digits: e.numberDigits);
  AppStore store() => AppStore()
    ..exams.add(e)
    ..students.add(const Student(id: 's1', firstName: 'Ada', lastName: 'Er', number: '1201', className: '10-B'));

  OmrResult read({int? booklet, int answerBooklet = 1}) {
    final key = e.questionsOf(answerBooklet);
    final im = FormRaster(layout).render(
      answers: {for (var i = 0; i < 17; i++) i: [key[i].correct.first]},
      studentNumber: '001201',
      booklet: booklet,
    );
    return readerFor(e).read(GrayImage.fromImage(im));
  }

  test('işaretli kitapçık: uyarı yok', () {
    final r = read(booklet: 1);
    expect(r.booklet, 1);
    expect(r.bookletIssue, isNull);
    final sheet = store().addScan(e, r);
    expect(sheet.bookletIssue, isNull);
    expect(sheet.needsReview, isFalse);
  });

  test('boş kitapçık alanı: B tahmin edilir, kâğıt kontrole düşer', () {
    final r = read();
    expect(r.booklet, isNull);
    expect(r.bookletIssue, 'blank');
    final st = store();
    final sheet = st.addScan(e, r);
    expect(sheet.booklet, 1, reason: 'cevaplar B anahtarına uyuyor');
    expect(sheet.bookletIssue, 'blank');
    expect(sheet.needsReview, isTrue);
    expect(Scorer.score(e, sheet).correct, 17);
    expect(AppStore.bookletFit(e, r.answers)[1], 17);

    // Öğretmen A seçerse cevaplar A sırasına göre yeniden dizilir.
    final a = st.setSheetBooklet(sheet, 0);
    expect(a.booklet, 0);
    expect(a.bookletIssue, isNull);
    expect(Scorer.score(e, a).correct, AppStore.bookletFit(e, r.answers)[0]);
    // Sonra B'ye dönülürse ilk hâl geri gelir.
    final b = st.setSheetBooklet(a, 1);
    expect(Scorer.score(e, b).correct, 17);
    expect(b.needsReview, isFalse);
    expect(st.sheets.single.booklet, 1);
  });

  test('çift işaret ve kayıt', () {
    final r0 = read();
    final r = OmrResult(questions: r0.questions, studentNumber: r0.studentNumber, markers: r0.markers, bookletIssue: 'multiple');
    final sheet = store().addScan(e, r);
    expect(sheet.bookletIssue, 'multiple');
    final back = Sheet.fromJson(sheet.toJson());
    expect(back.bookletIssue, 'multiple');
    expect(back.needsReview, isTrue);
  });

  test('toPrintedOrder, toMasterOrder\'ın tersidir', () {
    final printed = [for (var i = 0; i < 20; i++) Answer(MarkState.filled, {i % 5})];
    for (var b = 0; b < 3; b++) {
      final m = e.toMasterOrder(b, printed);
      final p = e.toPrintedOrder(b, m);
      expect([for (final a in p) a.marked.first], [for (final a in printed) a.marked.first]);
    }
  });
}
