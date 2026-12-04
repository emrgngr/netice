import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/calendar.dart';
import 'package:netice_sinav/core/scores.dart';

void main() {
  test('YDS: her soru 1,25 puan, düzey', () {
    final c = Scores.forExam('yds');
    final t = c.types.first;
    expect(c.score(t, {'dil': 80}), 100);
    expect(c.score(t, {'dil': 64}), 80);
    expect(c.level!(c.score(t, {'dil': 64})), 'B');
  });

  test('KPSS: 0 net 40, tam net 100; yanlış 4 doğruyu götürür', () {
    final c = Scores.forExam('kpss_lisans');
    final t = c.types.first;
    expect(c.score(t, {}), 40);
    expect(c.score(t, {for (final s in c.sections) s.id: s.questions.toDouble()}), 100);
    expect(c.net(10, 4), 9);
  });

  test('LGS ve YKS diploma katkısı', () {
    final lgs = Scores.forExam('lgs');
    expect(lgs.score(lgs.types.first, {for (final s in lgs.sections) s.id: s.questions.toDouble()}), 500);
    final tyt = Scores.forExam('yks_tyt');
    expect(tyt.score(tyt.types.first, {}, diplomaNote: 100), closeTo(160, .001));
  });

  test('Cevap kontrolü: boş, yanlış, iptal', () {
    final c = Scores.forExam('ehliyet');
    final r = AnswerCheck.run(c, 'ABCD-' * 10, 'ABCE ' * 10);
    expect(r.correct.first, 30 + 0);
    expect(r.wrong.first, 10);
    expect(r.empty.first, 10);
  });

  test('Takvim dosyası', () {
    final s = Calendar.ics([CalEvent(uid: 'x', title: 'KPSS; sınav', start: DateTime(2027, 7, 18), allDay: true, alarms: const [1440])]);
    expect(s, contains('DTSTART;VALUE=DATE:20270718'));
    expect(s, contains(r'SUMMARY:KPSS\; sınav'));
    expect(s, contains('TRIGGER:-PT1440M'));
  });
}
