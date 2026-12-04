import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

/// 2026-12-04 toplu taramadan çıkan durumlar: silik işaret ayrı kategori,
/// açık kurşun kalemle net tek işaret, köşesi katlanmış kâğıt, numarayı tek
/// hane yanlış kodlayan öğrenci.
void main() {
  final reader = OmrReader(FormLayout(questionCount: 4, choiceCount: 5));

  test('silik işaret boş sayılmaz, kontrole düşer', () {
    final a = reader.faintOrClassify([0.12, 0.13, 0.27, 0.12, 0.11]);
    expect(a.state, MarkState.uncertain);
    expect(a.marked, {2});
    expect(a.needsReview, isTrue);
    // Gerçekten boş satır boş kalır.
    expect(reader.faintOrClassify([0.12, 0.14, 0.13, 0.12, 0.15]).state, MarkState.blank);
  });

  test('açık kurşun kalemle tek net işaret doğrudan okunur', () {
    final a = reader.faintOrClassify([0.15, 0.17, 0.46, 0.16, 0.15]);
    expect(a.state, MarkState.filled);
    expect(a.marked, {2});
    // Yanında silinmiş iz varsa yine kontrol.
    expect(reader.faintOrClassify([0.15, 0.31, 0.46, 0.16, 0.15]).state, MarkState.uncertain);
  });

  test('köşe karesi katlanmış/kesik kâğıt: dördüncü köşe üçünden bulunur', () {
    const spec = ReadSpec(questions: 20, choices: 5, booklets: 2, digits: 10);
    final layout = FormLayout(questionCount: 20, choiceCount: 5, booklets: 2, digits: 10);
    final rnd = math.Random(5);
    final key = {for (var q = 0; q < 20; q++) q: [rnd.nextInt(5)]};
    final form = FormRaster(layout).render(answers: key, studentNumber: '0023330288');
    // Sağ alt köşe katlanmış: kare yok, yerinde koyu tarayıcı zemini üçgeni.
    final k = form.width / FormLayout.pageWidth;
    final br = FormLayout.markerCenters[2];
    img.fillRect(form, x1: ((br.x - 8) * k).round(), y1: ((br.y - 8) * k).round(), x2: form.width - 1, y2: form.height - 1, color: img.ColorRgb8(255, 255, 255));
    img.fillPolygon(form,
        vertices: [img.Point(form.width - 1, form.height - 160), img.Point(form.width - 1, form.height - 1), img.Point(form.width - 70, form.height - 1)],
        color: img.ColorRgb8(20, 20, 20));
    final r = readSheet(GrayImage.fromImage(form), spec, fromFile: true);
    expect(r.studentNumber, '0023330288');
    for (var q = 0; q < 20; q++) {
      expect(r.questions[q].answer.marked, key[q]!.toSet(), reason: 'soru ${q + 1}');
    }
  });

  test('numarayı tek hane yanlış kodlayan öğrenci sınıf listesinden bulunur', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('yakin_numara'));
    s.exams.clear();
    s.students.clear();
    s.sheets.clear();
    s.students.addAll([
      Student(id: 'r', firstName: 'Resul', lastName: 'Ö', number: '23330190', className: 'E'),
      Student(id: 'x', firstName: 'Ali', lastName: 'K', number: '23330352', className: 'E'),
    ]);
    final exam = Exam.fromKeyString(id: 'e', name: 'Anayasa', className: 'E', key: 'ABCDE');
    s.exams.add(exam);
    // Son haneye 0 yerine 9, 7. hane silik.
    expect(s.inferStudent(exam, '002333?199', null), (s.students.first, 'near'));
    // Az rakam okunduysa tahmin edilmez.
    expect(s.inferStudent(exam, '?????3?199', null).$1, isNull);
  });
}
