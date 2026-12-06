// Geniş (100'den çok sorulu) optik formun uçtan uca denetimi: gerçek PDF form
// basılır, pdftoppm ile 150 dpi taranır, daireler doldurulur ve okunur.
//   flutter test tool/genis_form_test.dart
// Çıktılar build/screenshots/genis_form_*.png ve .pdf.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/models.dart';
import 'package:netice/core/official_exams.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';
import 'package:netice/reports/pdf_documents.dart';

import 'screenshots_test.dart' show loadFonts;

void main() {
  for (final id in ['tyt', 'kpss', 'ayt']) {
    testWidgets('$id formu basılır, taranır ve okunur', timeout: const Timeout(Duration(minutes: 3)), (tester) async {
      await tester.runAsync(loadFonts);
      final o = officialExams().firstWhere((e) => e.id == id);
      final rnd = math.Random(id.hashCode);
      final key = List.generate(o.questions, (_) => rnd.nextInt(o.choices));
      final exam = Exam.fromKeyString(
        id: 'genis_$id',
        name: o.title,
        className: '12-A',
        key: key.map((k) => String.fromCharCode(65 + k)).join(),
        rule: ScoringRule(wrongsPerCorrect: o.wrongsPerCorrect),
        date: DateTime(2026, 12, 7),
      ).copyWith(sections: o.sections, numberDigits: 10);
      final student = Student(id: 's1', firstName: 'Elif', lastName: 'Yılmaz', number: '1042', className: '12-A');
      final dir = Directory('build/screenshots')..createSync(recursive: true);
      final pdf = await tester.runAsync(() => buildFormsPdf(exam, [student], blankCopies: 0));
      final pdfFile = File('${dir.path}/genis_form_$id.pdf')..writeAsBytesSync(pdf!);
      final base = '${dir.path}/genis_form_$id';
      final res = await tester.runAsync(() => Process.run('pdftoppm', ['-r', '150', '-png', '-singlefile', pdfFile.path, base]));
      expect(res!.exitCode, 0, reason: '${res.stderr}');
      final page = img.decodePng(File('$base.png').readAsBytesSync())!;
      // Öğrenci cevapları: yaklaşık %70 doğru, kalanı yanlış ya da boş.
      final layout = layoutFor(exam);
      expect(layout.dense, isTrue);
      final pxPerMm = page.width / FormLayout.pageWidth;
      final answers = <int, int>{};
      for (var q = 0; q < o.questions; q++) {
        final r = rnd.nextDouble();
        if (r < 0.1) continue;
        answers[q] = r < 0.75 ? key[q] : (key[q] + 1 + rnd.nextInt(o.choices - 1)) % o.choices;
      }
      for (final e in answers.entries) {
        final b = layout.answerBubble(e.key, e.value);
        img.fillCircle(page,
            x: (b.x * pxPerMm).round(), y: (b.y * pxPerMm).round(), radius: (layout.bubbleR * 0.85 * pxPerMm).round(),
            color: img.ColorRgb8(40, 40, 40));
      }
      File('${base}_dolu.png').writeAsBytesSync(img.encodePng(page));
      final r = readSheet(
          GrayImage.fromImage(page), ReadSpec(questions: o.questions, choices: o.choices, digits: 10),
          fromFile: true);
      var ok = 0;
      final bad = <int>[];
      for (var q = 0; q < o.questions; q++) {
        final a = r.questions[q].answer;
        final want = answers[q];
        final good = want == null ? a.marked.isEmpty : (a.marked.length == 1 && a.marked.first == want);
        if (good) {
          ok++;
        } else {
          bad.add(q + 1);
        }
      }
      expect(ok, o.questions, reason: 'hatalı: $bad');
      expect(r.code?.studentNumber, 1042);
    });
  }
}
