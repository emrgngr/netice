import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/lan_sync.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/phone_link.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final exam = Exam.fromKeyString(id: 'e1', name: 'Deneme', className: '9-A', key: 'ABCDEABCDEABCDEABCDE');
  AppStore pcStore() => AppStore()
    ..exams.add(exam)
    ..students.addAll(const [
      Student(id: 's1', firstName: 'Ada', lastName: 'Er', number: '101', className: '9-A'),
      Student(id: 's2', firstName: 'Can', lastName: 'Su', number: '102', className: '9-A'),
    ]);

  test('okuma bilgisi ve okunan kâğıt aynen taşınır', () {
    final store = pcStore();
    final spec = specFor(store, exam);
    final back = readSpecFromJson(readSpecToJson(spec));
    expect([back.questions, back.choices, back.booklets, back.digits, back.kids], [spec.questions, spec.choices, spec.booklets, spec.digits, spec.kids]);
    expect(back.ids, spec.ids);

    final gray = GrayImage.fromImage(FormRaster(FormLayout(questionCount: 20, choiceCount: 5, digits: exam.numberDigits))
        .render(answers: {for (var q = 0; q < 20; q++) q: [q % 5]}, studentNumber: '101'.padLeft(exam.numberDigits, '0')));
    final r = readSheet(gray, spec);
    final r2 = omrResultFromJson(omrResultToJson(r));
    expect(r2.studentNumber, r.studentNumber);
    expect(r2.answers.map((a) => a.marked), r.answers.map((a) => a.marked));
    expect(r2.code?.examCode, r.code?.examCode);
    expect(r2.markers.length, r.markers.length);
  });

  test('telefon bilgisayarı bulur, kodla bağlanır, kâğıt bilgisayara kaydedilir', () async {
    final store = pcStore();
    final images = <int>[];
    final host = PhoneLinkHost(
      name: 'Ayşe Hoca',
      exam: () => PhoneLinkExam(exam.name, exam.className, specFor(store, exam)),
      onSheet: (r, jpeg, phone) {
        final sheet = store.addScan(exam, r);
        if (jpeg != null) images.add(jpeg.length);
        final st = store.studentById[sheet.studentId];
        return PhoneLinkReply(store.lastScanStatus == ScanStatus.duplicate ? 'duplicate' : (st == null ? 'unknown' : 'added'),
            student: st?.fullName, number: st?.number, read: store.sheetsOf(exam.id).length, total: 2);
      },
      pin: '2468',
    );
    await host.start(port: 0);
    addTearDown(host.stop);

    final pc = await PhoneLinkClient.hello('127.0.0.1', port: host.port);
    expect(pc?.teacher, 'Ayşe Hoca');
    expect(pc?.exam, 'Deneme');

    // Yanlış kod reddedilir.
    await expectLater(PhoneLinkClient(pc!, '0000').fetchExam(), throwsA(isA<LanException>().having((e) => e.message, 'message', 'pin')));

    final client = PhoneLinkClient(pc, '2468', from: 'Telefon');
    final x = await client.fetchExam();
    expect(x.className, '9-A');
    expect(x.spec.questions, 20);

    // Telefonda, bilgisayardan gelen bilgiyle okunan kâğıt.
    final gray = GrayImage.fromImage(FormRaster(FormLayout(questionCount: 20, choiceCount: 5, digits: x.spec.digits))
        .render(answers: {for (var q = 0; q < 20; q++) q: [q % 5]}, studentNumber: '102'.padLeft(x.spec.digits, '0')));
    final r = readSheet(gray, x.spec);
    final reply = await client.sendSheet(r, sheetJpeg(gray, r, x.spec));
    expect(reply.status, 'added');
    expect(reply.student, 'Can Su');
    expect(reply.read, 1);
    expect(store.sheetsOf('e1').single.studentId, 's2');
    expect(images.single, greaterThan(1000));

    // Aynı kâğıt ikinci kez gelirse eklenmez.
    final again = await client.sendSheet(r, null);
    expect(again.status, 'duplicate');
    expect(store.sheetsOf('e1').length, 1);
  });
}
