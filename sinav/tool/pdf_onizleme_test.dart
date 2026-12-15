// PDF çıktısı örnekleri: build/pdf/*.pdf
// flutter test tool/pdf_onizleme_test.dart [--dart-define=KONU=islamiyet_oncesi] [--dart-define=DIL=en]
// Sayfa görüntüleri: pdftoppm -r 60 -png build/pdf/konu.pdf build/pdf/konu
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/pdf_export.dart';
import 'package:netice_sinav/l10n/l10n.dart';

const _konu = String.fromEnvironment('KONU', defaultValue: 'islamiyet_oncesi');
const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

Future<void> _write(String name, PdfRequest req, PdfOptions opt) async {
  final t = DateTime.now();
  final b = await buildStudyPdf(req, opt);
  final f = File('build/pdf/$name.pdf');
  f.parent.createSync(recursive: true);
  f.writeAsBytesSync(b);
  // ignore: avoid_print
  print('$name: ${(b.length / 1024).round()} KB, ${DateTime.now().difference(t).inMilliseconds} ms');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    if (_dil != 'tr') await L10n.use(_dil);
  });

  test('konu', () async {
    final t = Content.topic(_konu)!;
    final s = Content.subjectOfTopic(_konu)!.name;
    await _write('konu', PdfRequest(title: t.title, subtitle: s, fileName: 'konu', topics: await pdfTopics([(t, s)])), PdfOptions());
  });

  test('sinav', () async {
    final e = Content.exam('kpss_lisans');
    final subs = Content.subjectsOf(e.id).take(2);
    final topics = [for (final s in subs) for (final t in s.topics) (t, s.name)];
    await _write('sinav', PdfRequest(title: e.name, subtitle: e.detail, fileName: 'sinav', topics: await pdfTopics(topics, withLesson: false)),
        PdfOptions(lesson: false, summary: true, questionLimit: 5));
  });

  // Büyük belge: sınavın tamamı, anlatımlarla (süre ve boyut denetimi).
  test('sinav_tamami', () async {
    final e = Content.exam('kpss_lisans');
    final topics = [for (final s in Content.subjectsOf(e.id)) for (final t in s.topics) (t, s.name)];
    await _write('sinav_tamami', PdfRequest(title: e.name, fileName: 'sinav_tamami', topics: await pdfTopics(topics)), PdfOptions(questionLimit: 10));
  }, skip: !const bool.fromEnvironment('BUYUK'));

  test('hap', () async {
    final haps = Content.hapsOf('kpss_lisans').take(60).toList();
    await _write('hap', PdfRequest(title: 'KPSS hap bilgileri', fileName: 'hap', haps: haps), PdfOptions(questions: false));
  });

  test('sonuc', () async {
    final qs = Content.questionsOf('kpss_lisans').take(30).toList();
    final r = math.Random(3);
    final answers = [for (final q in qs) r.nextInt(6) == 0 ? null : (r.nextBool() ? q.answer : r.nextInt(5))];
    await _write('sonuc', PdfRequest(title: 'Deneme sonucu', fileName: 'sonuc', questions: qs, answers: answers), PdfOptions(answerKey: false));
  });

  test('diller', () async {
    // Kiril, Arap, Çin, Japon, Kore yazılı sorular (dil dersleri).
    final qs = [
      for (final id in ['rusca', 'arapca', 'cince', 'japonca', 'korece', 'yunanca'])
        ...Content.exams.expand((e) => Content.subjectsOf(e.id)).where((s) => s.id == id).take(1).expand((s) => s.topics.first.questions.take(4)),
    ];
    await _write('diller', PdfRequest(title: 'Dil soruları', fileName: 'diller', questions: qs), PdfOptions());
  });
}
