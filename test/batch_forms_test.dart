import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/batch_forms.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';
import 'package:netice/reports/pdf_documents.dart';

Exam _exam(String id, String name, String cls,
        {String? common, int n = 20, List<List<int>> booklets = const [], IdFields ids = IdFields.none}) =>
    Exam(
      id: id,
      name: name,
      className: cls,
      commonId: common,
      date: DateTime(2026, 11, 30),
      choiceCount: 5,
      numberDigits: 10,
      idFields: ids,
      bookletOrders: booklets,
      questions: [for (var i = 0; i < n; i++) Question(no: i + 1, correct: {i % 5})],
    );

/// 2 sınıf, 3 ders: Matematik ve Türkçe iki sınıfta (ortak), Fizik yalnız 9-A'da.
AppStore _store() {
  final s = AppStore();
  s.students.addAll([
    Student(id: 'a1', firstName: 'Zeynep', lastName: 'Kaya', number: '12', className: '9-A'),
    Student(id: 'a2', firstName: 'Ali', lastName: 'Yıldız', number: '3', className: '9-A'),
    Student(id: 'a3', firstName: 'Mert', lastName: 'Acar', number: '7', className: '9-A'),
    Student(id: 'b1', firstName: 'Ece', lastName: 'Demir', number: '101', className: '9-B'),
    Student(id: 'b2', firstName: 'Can', lastName: 'Öz', number: '102', className: '9-B'),
  ]);
  s.exams.addAll([
    _exam('mat_a', 'Matematik', '9-A', common: 'mat', booklets: [
      [for (var i = 19; i >= 0; i--) i]
    ]),
    _exam('mat_b', 'Matematik', '9-B', common: 'mat', booklets: [
      [for (var i = 19; i >= 0; i--) i]
    ]),
    _exam('tr_a', 'Türkçe', '9-A', common: 'tr', n: 30, ids: const IdFields(name: true, group: true)),
    _exam('tr_b', 'Türkçe', '9-B', common: 'tr', n: 30, ids: const IdFields(name: true, group: true)),
    _exam('fiz_a', 'Fizik', '9-A', n: 12),
  ]);
  return s;
}

List<String> _seq(BatchPlan p) => [
      for (final x in p.pages)
        switch (x) {
          BatchFormPage(:final exam, :final student) => '${exam.id}:${student?.id ?? '-'}',
          BatchDividerPage(:final title) => '[$title]',
          BatchBlankPage() => '_',
        }
    ];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('dersler ortak sınav gruplarına ayrılır', () {
    final g = batchExamGroups(_store().exams);
    expect(g.map((e) => e.name).toSet(), {'Matematik', 'Türkçe', 'Fizik'});
    expect(g.firstWhere((e) => e.name == 'Matematik').classes, ['9-A', '9-B']);
  });

  test('sınıfa göre sıralama, ayırıcı ve numara sırası', () {
    final s = _store();
    final g = batchExamGroups(s.exams)..sort((a, b) => a.name.compareTo(b.name)); // Fizik, Matematik, Türkçe
    final p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(divider: BatchDivider.none));
    expect(p.forms, 3 * 3 + 2 * 2);
    expect(p.skipped, 1); // Fizik 9-B'de yok
    expect(p.exams, 3);
    expect(p.classes, 2);
    expect(_seq(p), [
      'fiz_a:a2', 'fiz_a:a3', 'fiz_a:a1', //
      'mat_a:a2', 'mat_a:a3', 'mat_a:a1',
      'tr_a:a2', 'tr_a:a3', 'tr_a:a1',
      'mat_b:b1', 'mat_b:b2',
      'tr_b:b1', 'tr_b:b2',
    ]);
    // Kitapçıklar sırayla A, B, A…
    final mats = p.pages.whereType<BatchFormPage>().where((x) => x.exam.id == 'mat_a').map((x) => x.booklet).toList();
    expect(mats, [0, 1, 0]);
    expect(p.pages.whereType<BatchFormPage>().where((x) => x.exam.id == 'fiz_a').map((x) => x.booklet), everyElement(isNull));
  });

  test('derse göre, öğrenciye göre, ayırıcılar, yedek ve çift yüz', () {
    final s = _store();
    final g = batchExamGroups(s.exams)..sort((a, b) => a.name.compareTo(b.name));
    var p = planBatchForms(s, g.skip(1).toList(), ['9-A', '9-B'],
        const BatchFormOptions(order: BatchOrder.examClass, divider: BatchDivider.perGroup, sort: BatchStudentSort.lastName, spares: 1));
    expect(_seq(p), [
      '[9-A]', 'mat_a:a3', 'mat_a:a1', 'mat_a:a2', 'mat_a:-', //
      '[9-B]', 'mat_b:b1', 'mat_b:b2', 'mat_b:-',
      '[9-A]', 'tr_a:a3', 'tr_a:a1', 'tr_a:a2', 'tr_a:-',
      '[9-B]', 'tr_b:b1', 'tr_b:b2', 'tr_b:-',
    ]);
    expect(p.spares, 4);
    final d = p.pages.first as BatchDividerPage;
    expect(d.subtitle, 'Matematik');
    expect(d.students.map((x) => x.id), ['a3', 'a1', 'a2']);

    p = planBatchForms(s, g, ['9-A'],
        const BatchFormOptions(order: BatchOrder.student, divider: BatchDivider.perStudent, duplexBlank: true));
    expect(_seq(p).take(7), ['[Ali Yıldız]', 'fiz_a:a2', '_', 'mat_a:a2', '_', 'tr_a:a2', '_']);
    expect(p.forms, 9);

    p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(order: BatchOrder.classExam, divider: BatchDivider.perClass));
    expect(_seq(p).where((x) => x.startsWith('[')), ['[9-A]', '[9-B]']);
    p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(order: BatchOrder.classExam, divider: BatchDivider.perExam));
    expect(_seq(p).where((x) => x.startsWith('[')), ['[Fizik]', '[Matematik]', '[Türkçe]', '[Matematik]', '[Türkçe]']);
  });

  test('yalnız okutulmamışlar ve dersi olmayan sınıfa açma', () {
    final s = _store();
    s.sheets.add(Sheet(examId: 'mat_a', studentId: 'a1', answers: const []));
    final g = batchExamGroups(s.exams).where((x) => x.name != 'Türkçe').toList();
    var p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(onlyMissing: true, divider: BatchDivider.none));
    expect(_seq(p).where((x) => x.startsWith('mat_a')), ['mat_a:a2', 'mat_a:a3']);

    // Önizleme özeti sınav açmaz; yazdırırken açılır.
    p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(openMissingClasses: true, divider: BatchDivider.none));
    expect(p.opened, 1);
    expect(s.exams.length, 5);
    p = planBatchForms(s, g, ['9-A', '9-B'], const BatchFormOptions(openMissingClasses: true, divider: BatchDivider.none),
        create: true);
    expect(s.exams.length, 6);
    final fizB = s.exams.firstWhere((e) => e.name == 'Fizik' && e.className == '9-B');
    expect(fizB.commonId, isNotNull);
    expect(_seq(p).where((x) => x.startsWith(fizB.id)).length, 2);
  });

  test('toplu PDF: her form kendi sınavı ve öğrencisiyle okunur', () async {
    final exe = ['/usr/local/bin/pdftoppm', '/usr/bin/pdftoppm'].where((f) => File(f).existsSync()).firstOrNull;
    if (exe == null) {
      markTestSkipped('pdftoppm yok');
      return;
    }
    final s = _store();
    final g = batchExamGroups(s.exams)..sort((a, b) => a.name.compareTo(b.name));
    final plan = planBatchForms(s, g, ['9-A', '9-B'],
        const BatchFormOptions(order: BatchOrder.classExam, divider: BatchDivider.perGroup, spares: 1));
    final bytes = await buildBatchFormsPdf(plan.pages, school: const SchoolInfo(name: 'Deneme Lisesi'));
    final dir = Directory.systemTemp.createTempSync('toplu');
    final out = Platform.environment['BATCH_PDF'];
    if (out != null) File(out).writeAsBytesSync(bytes);
    File('${dir.path}/f.pdf').writeAsBytesSync(bytes);
    final res = await Process.run(exe, ['-r', '150', '-gray', '-png', '${dir.path}/f.pdf', '${dir.path}/p']);
    expect(res.exitCode, 0, reason: '${res.stderr}');
    final pngs = dir.listSync().whereType<File>().where((f) => f.path.endsWith('.png')).toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    expect(pngs.length, plan.pages.length);
    var read = 0;
    for (final (i, page) in plan.pages.indexed) {
      final im = img.decodePng(pngs[i].readAsBytesSync())!.convert(numChannels: 3);
      if (page is! BatchFormPage) {
        // Ayırıcı sayfa form gibi okunmamalı.
        FormCode? code;
        try {
          code = readSheet(GrayImage.fromImage(im), const ReadSpec(questions: 20, choices: 5, digits: 10)).code;
        } catch (_) {}
        expect(code, isNull, reason: 'sayfa ${i + 1}');
        continue;
      }
      final e = page.exam;
      final layout = layoutFor(e);
      final px = im.width / FormLayout.pageWidth;
      void fill(Pt p) => img.fillCircle(im,
          x: (p.x * px).round(), y: (p.y * px).round(), radius: (layout.bubbleR * px * 0.85).round(), color: img.ColorRgb8(30, 30, 30));
      for (var q = 0; q < e.questionCount; q++) {
        if (q != 4) fill(layout.answerBubble(q, (q * 3) % 5));
      }
      final r = readSheet(GrayImage.fromImage(im), specFor(s, e));
      final code = r.code;
      expect(code, isNotNull, reason: 'sayfa ${i + 1} makine kodu');
      expect(code!.resolve(FormCode.examCodeOf(e.id)), isNotNull, reason: 'sayfa ${i + 1} sınav kodu');
      if (page.student != null) {
        expect(code.studentNumber, int.parse(page.student!.number), reason: 'sayfa ${i + 1}');
      }
      if (page.booklet != null) expect(r.booklet, page.booklet, reason: 'sayfa ${i + 1} kitapçık');
      for (var q = 0; q < e.questionCount; q++) {
        final a = r.questions[q].answer;
        if (q == 4) {
          expect(a.state, MarkState.blank, reason: 'sayfa ${i + 1} soru ${q + 1}');
        } else {
          expect(a.marked, {(q * 3) % 5}, reason: 'sayfa ${i + 1} soru ${q + 1}');
        }
      }
      read++;
    }
    expect(read, plan.forms + plan.spares);
    dir.deleteSync(recursive: true);
  });
}
