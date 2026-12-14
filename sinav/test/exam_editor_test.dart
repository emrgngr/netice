import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/ui/exam_editor.dart';

import 'demo.dart';

void main() {
  test('sınav ekle, kaldır, geri al, sırala', () {
    final p = demoProgress();
    expect(p.exams, ['kpss_lisans', 'yds', 'ales', 'ehliyet']);
    p.addExam('ielts');
    expect(p.exams.last, 'ielts');
    expect(p.removeExam('kpss_lisans'), isTrue);
    expect(p.activeExam, 'yds');
    p.addExam('kpss_lisans', at: 0);
    expect(p.exams.first, 'kpss_lisans');
    p.moveExam(0, 2); // onReorderItem: listeden çıkarıldıktan sonraki sıra
    expect(p.exams, ['yds', 'ales', 'kpss_lisans', 'ehliyet', 'ielts']);
    p.moveExam(4, 0);
    expect(p.exams.first, 'ielts');
    for (final id in [...p.exams].skip(1)) {
      expect(p.removeExam(id), isTrue);
    }
    expect(p.removeExam('ielts'), isFalse, reason: 'son sınav kalmalı');
  });

  test('arama aksan ve büyük harf fark etmez', () {
    expect(searchExams('ielts').map((e) => e.id), contains('ielts_academic'));
    expect(searchExams('EHLİYET').map((e) => e.id), contains('ehliyet'));
    expect(searchExams('kpss').first.id, startsWith('kpss'));
    expect(suggestedExams(['kpss_lisans']).any((e) => e.id == 'kpss_lisans'), isFalse);
  });
}
