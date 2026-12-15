// Web sitesi "Kılavuz ve örnekler" sayfası için Netice Sınav ve Netice Kolluk Akademi PDF örnekleri.
// flutter test tool/site_ornek_pdf_test.dart [--dart-define=LANGS=tr,en,de]
// Çıktı: build/site_ornek/<dil>/sinav_*.pdf, kolluk_*.pdf (kapak görselleri: tool/site/sinav_ornekler.sh).
// Belgeler uygulamadaki "PDF çıktısı al" ile aynı üreticiden (lib/core/pdf_export.dart) çıkar.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/pdf_export.dart';
import 'package:netice_sinav/l10n/l10n.dart';

const _diller = String.fromEnvironment('LANGS', defaultValue: 'tr');
var _dil = 'tr';

Future<void> _yaz(String ad, PdfRequest req, PdfOptions opt) async {
  final b = await buildStudyPdf(req, opt);
  final f = File('build/site_ornek/$_dil/$ad.pdf');
  f.parent.createSync(recursive: true);
  f.writeAsBytesSync(b);
  // ignore: avoid_print
  print('$_dil/$ad: ${(b.length / 1024).round()} KB');
}

(Topic, String) _konu(String id) => (Content.topic(id)!, Content.subjectOfTopic(id)!.name);

Future<void> _hepsi() async {
  // Türkçe sayfada KPSS, diğer dillerde SAT (İngilizce içerik) örneği.
  final sinav = _dil == 'tr' ? 'kpss_lisans' : 'sat';

  { // sinav_konu
    final id = _dil == 'tr' ? 'islamiyet_oncesi' : 'satm_algebra';
    final (t, s) = _konu(id);
    await _yaz('sinav_konu', PdfRequest(title: t.title, subtitle: s, fileName: 'sinav_konu', topics: await pdfTopics([(t, s)])),
        PdfOptions(summary: true, questionLimit: 10));
  }

  { // sinav_deneme
    final e = Content.exam(sinav);
    final topics = [for (final s in Content.subjectsOf(e.id)) for (final t in s.topics.take(3)) (t, s.name)];
    await _yaz('sinav_deneme', PdfRequest(title: e.name, subtitle: e.detail, fileName: 'sinav_deneme', topics: await pdfTopics(topics, withLesson: false)),
        PdfOptions(lesson: false, mustKnow: false, haps: false, questionLimit: 2));
  }

  { // sinav_hap
    final haps = Content.hapsOf(sinav).take(48).toList();
    await _yaz('sinav_hap', PdfRequest(title: Content.exam(sinav).name, fileName: 'sinav_hap', haps: haps), PdfOptions(questions: false));
  }

  { // sinav_sonuc
    final qs = Content.questionsOf(sinav).take(20).toList();
    final r = math.Random(3);
    final cevap = [for (final q in qs) r.nextInt(6) == 0 ? null : (r.nextInt(4) > 0 ? q.answer : (q.answer + 1) % q.options.length)];
    await _yaz('sinav_sonuc', PdfRequest(title: Content.exam(sinav).name, fileName: 'sinav_sonuc', questions: qs, answers: cevap),
        PdfOptions(answerKey: false));
  }

  // Netice Kolluk Akademi (içerik Türkçe mevzuat).
  { // kolluk_konu
    final (t, s) = _konu('km_gozalti');
    await _yaz('kolluk_konu', PdfRequest(title: t.title, subtitle: s, fileName: 'kolluk_konu', topics: await pdfTopics([(t, s)])),
        PdfOptions(summary: true, questionLimit: 10));
  }

  { // kolluk_deneme
    final qs = [
      for (final id in ['km_pvsk', 'km_gozalti', 'km_arama', 'km_adli_kolluk', 'km_6284', 'km_tck', 'km_kabahatler', 'km_uyusturucu', 'km_cocuk_koruma', 'km_bekci'])
        ...Content.topic(id)!.questions.take(2),
    ];
    await _yaz('kolluk_deneme', PdfRequest(title: 'Netice Kolluk Akademi', subtitle: tr('Kolluk sınav provası'), fileName: 'kolluk_deneme', questions: qs),
        PdfOptions());
  }

  { // kolluk_hap
    final haps = [for (final id in ['km_gozalti', 'km_arama', 'km_pvsk']) ...Content.topic(id)!.haps.take(16)];
    await _yaz('kolluk_hap', PdfRequest(title: 'Netice Kolluk Akademi', subtitle: tr('Hap bilgiler'), fileName: 'kolluk_hap', haps: haps),
        PdfOptions(questions: false));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('site örnek PDF', () async {
    for (final d in _diller.split(',')) {
      _dil = d.trim();
      await L10n.use(_dil);
      await _hepsi();
    }
  }, timeout: const Timeout(Duration(minutes: 20)));
}
