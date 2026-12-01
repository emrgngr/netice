import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/pdf_pages.dart';
import 'package:netice/core/report.dart';
import 'package:netice/core/result_codes.dart';
import 'package:netice/core/results_inbox.dart';
import 'package:netice/core/results_link.dart';
import 'package:netice/core/results_publish.dart';
import 'package:netice/core/store.dart';
import 'package:netice/reports/result_slips_pdf.dart';
import 'package:netice/reports/results_cards_pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Sonuçlarım: örnek sınıfa karekodlu kartlar, karekod doğru sonucu taşır', () async {
    final store = AppStore()..seedDemo();
    final exam = store.exams.first;
    final results = store.resultsOf(exam).where((r) => store.studentById[r.sheet.studentId] != null).toList();
    final report = ExamReport.build(exam, results);
    const school = SchoolInfo(name: 'Atatürk Anadolu Lisesi', province: 'Ankara', district: 'Çankaya');
    final r0 = results.first;
    final s0 = store.studentById[r0.sheet.studentId]!;
    final payload = buildResultPayload(
        exam: exam,
        result: r0,
        student: s0,
        report: report,
        school: school,
        options: const ResultShareOptions(rank: true, message: 'Tebrikler'),
        language: 'tr');
    expect(payload['n'], resultDisplayName(s0, ResultNameStyle.firstInitial));
    expect(payload['n'], isNot(contains(s0.lastName)));
    expect(payload['dyb'], [r0.correct, r0.wrong, r0.blank]);
    expect((payload['q'] as String).length, exam.questions.length);
    expect(payload['r'], isA<int>());
    expect(payload['msg'], 'Tebrikler');
    final none = buildResultPayload(
        exam: exam,
        result: r0,
        student: s0,
        report: report,
        school: school,
        options: const ResultShareOptions(
            name: ResultNameStyle.none, score: false, answers: false, outcomes: false, institution: false),
        language: 'tr');
    expect(none.containsKey('n'), isFalse);
    expect(none.containsKey('p'), isFalse);
    expect(none.containsKey('q'), isFalse);
    expect(none.containsKey('i'), isFalse);

    // Anahtarlar.
    const st = Student(id: 'a', firstName: 'Ali', lastName: 'Kaya', number: ' 10-42 ', className: '9-A', parentPhone: '0532 111 45 67', nationalId: '123');
    expect(resultSecretFor(st, ResultKeyType.phone), '4567');
    expect(resultSecretFor(st, ResultKeyType.number), '1042');
    expect(resultSecretFor(st, ResultKeyType.nationalId), isNull);
    expect(resultSecretFor(st, ResultKeyType.shared, shared: 'ab c'), 'ABC');

    final take = results.take(10).toList();
    final pins = [for (final _ in take) ResultLink.randomPin()];
    final links = await encodeResultLinks([
      for (var i = 0; i < take.length; i++)
        (
          buildResultPayload(
              exam: exam,
              result: take[i],
              student: store.studentById[take[i].sheet.studentId]!,
              report: report,
              school: school,
              options: const ResultShareOptions(),
              language: 'tr'),
          ResultKeyType.pin,
          pins[i],
          DateTime(2027, 6, 30)
        ),
    ]);
    final back = await ResultLink.decode(links[3], pins[3]);
    expect(back!['p'], closeTo(take[3].score, 0.01));
    expect(await ResultLink.decode(links[3], pins[4] == pins[3] ? '000000' : pins[4]), isNull);

    final items = [
      for (var i = 0; i < take.length; i++) PublishedResult(store.studentById[take[i].sheet.studentId]!, links[i], pins[i]),
    ];
    final out = Directory('build/test_output')..createSync(recursive: true);
    for (final l in ResultCardLayout.values) {
      final pdf = await buildResultCardsPdf(
          exam: exam, items: items, keyType: ResultKeyType.pin, school: school, expires: DateTime(2027, 6, 30), layout: l);
      expect(String.fromCharCodes(pdf.take(5)), '%PDF-');
      File('${out.path}/sonuclarim_${l.name}.pdf').writeAsBytesSync(pdf);
      // Her öğrencinin kartı basılmalı (son satır sayfadan taşıp kaybolmasın).
      final per = switch (l) { ResultCardLayout.eight => 8, ResultCardLayout.four => 4, ResultCardLayout.single => 1 };
      expect(pdfPageCount(pdf), (items.length / per).ceil());
      final cards = _cardsIn(pdf);
      if (cards >= 0) expect(cards, items.length, reason: l.name);
    }
    final list = await buildResultCardsPdf(
        exam: exam, items: items, keyType: ResultKeyType.pin, school: school, pinOnCard: false);
    File('${out.path}/sonuclarim_sifre_listesi.pdf').writeAsBytesSync(list);

    // Cihazdaki Sonuçlarım listesi.
    ResultsInbox.dirOverride = await Directory.systemTemp.createTemp('sonuclarim');
    final inbox = ResultsInbox.instance;
    await inbox.add(SavedResult(link: links[0], secret: pins[0], data: back, added: DateTime(2026, 11, 30)));
    await inbox.add(SavedResult(link: links[0], secret: pins[0], data: back, added: DateTime(2026, 11, 30)));
    expect(inbox.items.length, 1);
    await inbox.remove(inbox.items.first);
    expect(inbox.items, isEmpty);
  });

  test('Telefonsuz dağıtım: sınava özel kalıcı kodlar, son 4 karakter tekil; fiş, liste, kart PDF', () async {
    ResultCodes.dirOverride = await Directory.systemTemp.createTemp('kodlar');
    final ids = [for (var i = 0; i < 300; i++) 's$i'];
    final a = await ResultCodes.instance.codesFor('e1', ids);
    expect(a.values.every((c) => RegExp('^[${ResultCodes.alphabet}]{8}\$').hasMatch(c)), isTrue);
    expect(a.values.map(ResultCodes.tail).toSet().length, ids.length);
    expect(await ResultCodes.instance.codesFor('e1', ids.take(5)), {for (final id in ids.take(5)) id: a[id]});
    expect(ResultCodes.normalize(' ${ResultCodes.pretty(a['s0']!).toLowerCase()} '), a['s0']);
    await ResultCodes.instance.reset('e1');
    expect((await ResultCodes.instance.codesFor('e1', ['s0']))['s0'], isNot(a['s0']));

    final store = AppStore()..seedDemo();
    final exam = store.exams.first;
    final results = store.resultsOf(exam).where((r) => store.studentById[r.sheet.studentId] != null).toList();
    final report = ExamReport.build(exam, results);
    final codes = await ResultCodes.instance.codesFor(exam.id, [for (final r in results) r.sheet.studentId!]);
    final items = [
      for (final r in results)
        SlipItem(
            store.studentById[r.sheet.studentId]!,
            codes[r.sheet.studentId]!,
            buildResultPayload(
                exam: exam,
                result: r,
                student: store.studentById[r.sheet.studentId]!,
                report: report,
                school: const SchoolInfo(),
                options: const ResultShareOptions(),
                language: 'tr')),
    ];
    const school = SchoolInfo(name: 'Jandarma Okulu');
    for (final pdf in [
      await buildSealedSlipsPdf(exam: exam, items: items, school: school),
      await buildCodedListPdf(exam: exam, items: items, school: school, landscape: true),
      await buildCodeCardsPdf(exam: exam, items: items, school: school),
    ]) {
      expect(String.fromCharCodes(pdf.take(5)), '%PDF-');
    }

    // Kod kartlarında her öğrencinin kartı basılır (8. satır kaybolmaz).
    final many = [for (var i = 0; i < 30; i++) items[i % items.length]];
    final cards = await buildCodeCardsPdf(exam: exam, items: many, school: school);
    final n = _count(cards, 'Sonuç kodu');
    if (n >= 0) expect(n, 30);
  });

  test('okul numarası anahtarı: listede başında sıfır olsa da öğrenci sıfırsız yazarak açar', () async {
    const st = Student(id: 'a', firstName: 'Ali', lastName: 'Kaya', number: '0023330001', className: 'A');
    final secret = resultSecretFor(st, ResultKeyType.number)!;
    expect(secret, '23330001');
    final link = await ResultLink.encode({'p': 90}, keyType: ResultKeyType.number, secret: secret, iterations: 1000);
    expect((await ResultLink.decode(link, '23330001'))!['p'], 90);
    expect((await ResultLink.decode(link, '0023330001'))!['p'], 90);
    expect((await ResultLink.decodeInBackground(link, ' 2333-0001 '))!['p'], 90);
    expect(await ResultLink.decode(link, '23330002'), isNull);
    // Eski kartlar (sıfırlı şifrelenmiş) yazıldığı gibi açılmaya devam eder.
    final old = await ResultLink.encode({'p': 1}, keyType: ResultKeyType.number, secret: '0023330001', iterations: 1000);
    expect((await ResultLink.decode(old, '0023330001'))!['p'], 1);
  });

  test('ilerleme geri çağrısı gönderilemeyen nesne taşısa da karekodlar hazırlanır', () async {
    // Ekran durumunu taşıyan geri çağrı gibi: Completer başka isolate'a gönderilemez.
    final c = Completer<void>();
    var seen = 0;
    final links = await encodeResultLinks([
      for (var i = 0; i < 3; i++) (<String, Object?>{'p': i}, ResultKeyType.pin, '123456', null),
    ], onProgress: (d, t) {
      seen = d;
      if (d == t && !c.isCompleted) c.complete();
    });
    await c.future;
    expect(links.length, 3);
    expect(seen, 3);
    expect((await ResultLink.decode(links[1], '123456'))!['p'], 1);
  });
}

/// PDF'teki kart sayısı: her kartta bir karekod (görüntü değil, vektör) ve
/// bir "Son gün" yazısı vardır; pdftotext yoksa sayfa sayısıyla yetinilir.
int _cardsIn(Uint8List pdf) => _count(pdf, 'Son gün');

int _count(Uint8List pdf, String text) {
  final dir = Directory.systemTemp.createTempSync('kart');
  final f = File('${dir.path}/k.pdf')..writeAsBytesSync(pdf);
  try {
    final r = Process.runSync('pdftotext', [f.path, '-']);
    if (r.exitCode != 0) return -1;
    return RegExp(text).allMatches('${r.stdout}').length;
  } catch (_) {
    return -1;
  }
}
