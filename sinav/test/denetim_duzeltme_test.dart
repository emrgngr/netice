import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/ui/tests_screen.dart';

import 'demo.dart';

void main() {
  test('son kalan sınav kaldırılamaz, başka sınav eklenince kaldırılır', () {
    final p = demoProgress(fresh: true)..finishOnboarding(selected: ['yds'], active: 'yds');
    expect(p.toggleExam('yds'), isFalse);
    expect(p.exams, ['yds']);
    expect(p.toggleExam('kpss_lisans'), isTrue);
    expect(p.toggleExam('yds'), isTrue);
    expect(p.exams, ['kpss_lisans']);
    expect(p.activeExam, 'kpss_lisans');
  });

  test('karma deneme gerçek sınav kadar soru alır ve konuları dengeler', () {
    final exam = Content.exam('kpss_lisans');
    final qs = mixedMock(exam.id, exam.questionCount);
    expect(qs.length, exam.questionCount);
    expect(qs.map((q) => q.id).toSet().length, qs.length);
    final topics = qs.map((q) => Content.topicOfQuestion(q.id)?.id).toSet();
    expect(topics.length, greaterThan(20));
  });
}
