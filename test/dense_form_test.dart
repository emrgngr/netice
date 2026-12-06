import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';

import 'omr_test.dart' show photo;

/// 100'den çok sorulu (TYT, KPSS 120; en fazla 160) geniş yerleşimli form.
void main() {
  test('100 soruya kadar yerleşim eskisiyle birebir aynı kalır', () {
    final l = FormLayout(questionCount: 100, choiceCount: 5, digits: 10);
    expect(l.dense, isFalse);
    expect(l.bubbleR, FormLayout.bubbleRadius);
    expect(l.perColumn, 25);
    expect(l.answerBubble(99, 4).x, closeTo(24 + 3 * l.columnPitch + 10 + 4 * 6.4, 1e-9));
  });

  test('geniş yerleşim sayfaya sığar, daireler birbirine değmez', () {
    for (final q in [101, 120, 125, 126, 150, 160]) {
      for (final ch in [4, 5]) {
        final l = FormLayout(questionCount: q, choiceCount: ch, digits: 10, booklets: 2);
        expect(l.dense, isTrue);
        expect(l.columnCount, lessThanOrEqualTo(5), reason: '$q');
        final last = l.answerBubble(q - 1, ch - 1);
        expect(last.x + l.bubbleR, lessThan(190), reason: '$q/$ch sağ kenar');
        expect(last.y + l.bubbleR, lessThan(277), reason: '$q/$ch alt kenar');
        expect(l.rowStep, greaterThanOrEqualTo(4.6), reason: '$q satır aralığı');
        expect(l.rowStep - 2 * l.bubbleR, greaterThan(0.9), reason: '$q satır boşluğu');
        expect(l.answerChoicePitch - 2 * l.bubbleR, greaterThan(1.4));
        // Sütun kutuları (numara payı 8,6 mm, sağ pay 2,9 mm) üst üste binmez.
        final nextCol = l.answerBubble(l.perColumn, 0);
        expect(nextCol.x - 8.6, greaterThan(l.answerBubble(0, ch - 1).x + 2.9), reason: '$q sütun');
      }
    }
    expect(() => FormLayout(questionCount: 161, choiceCount: 5), throwsArgumentError);
  });

  for (final q in [120, 160]) {
    group('$q soruluk form', () {
      final layout = FormLayout(questionCount: q, choiceCount: 5, digits: 10, booklets: 2);
      final raster = FormRaster(layout);
      final reader = OmrReader(layout);
      Map<int, List<int>> pattern() => {for (var i = 0; i < q; i++) if (i % 9 != 8) i: [(i * 3 + i ~/ 5) % 5]};

      void check(OmrResult r, String why) {
        var ok = 0;
        final wrong = <int>[];
        for (var i = 0; i < q; i++) {
          final a = r.questions[i].answer;
          final exp = i % 9 == 8 ? <int>{} : {(i * 3 + i ~/ 5) % 5};
          if (a.marked.length == exp.length && a.marked.containsAll(exp)) {
            ok++;
          } else {
            wrong.add(i + 1);
          }
        }
        expect(ok, q, reason: '$why: hatalı sorular $wrong');
      }

      test('temiz taramada tüm cevaplar, numara ve kitapçık okunur', () {
        final code = FormCode(examCode: 4242, studentNumber: 1234567, booklet: 1);
        final form = raster.render(answers: pattern(), studentNumber: '0001234567', booklet: 1, code: code);
        final r = reader.read(GrayImage.fromImage(form));
        expect(r.studentNumber, '0001234567');
        expect(r.booklet, 1);
        check(r, 'temiz');
        expect(r.reviewCount, 0);
      });

      test('düşük çözünürlüklü (100 dpi) taramada da okunur', () {
        final low = FormRaster(layout, pxPerMm: 100 / 25.4);
        final r = reader.read(GrayImage.fromImage(low.render(answers: pattern(), studentNumber: '0000000042')));
        expect(r.studentNumber, '0000000042');
        check(r, '100 dpi');
      });

      test('çift ve silik işaret kontrole düşer', () {
        final form = raster.render(answers: {0: [1, 3], q - 1: [2]}, studentNumber: '0000000001');
        final faint = FormRaster(layout).render(answers: {q - 2: [4]}, fillShade: 175);
        final b = layout.answerBubble(q - 2, 4);
        final px = raster.pxPerMm;
        for (var y = ((b.y - 2) * px).round(); y < ((b.y + 2) * px).round(); y++) {
          for (var x = ((b.x - 2) * px).round(); x < ((b.x + 2) * px).round(); x++) {
            form.setPixel(x, y, faint.getPixel(x, y));
          }
        }
        final r = reader.read(GrayImage.fromImage(form));
        expect(r.questions[0].answer.state, MarkState.multiple);
        expect(r.questions[q - 1].answer.marked, {2});
        expect(r.questions[q - 2].answer.state, MarkState.uncertain);
      });

      test('çarpık, gölgeli ve gürültülü fotoğrafta da okunur', () {
        for (final seed in [1, 2, 3]) {
          final form = raster.render(answers: pattern(), studentNumber: '0000000917');
          final r = reader.read(GrayImage.fromImage(photo(form, seed: seed, skew: seed.toDouble())));
          expect(r.studentNumber, '0000000917', reason: 'seed $seed');
          check(r, 'seed $seed');
        }
      });
    });
  }
}
