import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/progress.dart';

/// Ekran görüntüleri ve testler için örnek kullanıcı verisi.
Progress demoProgress({bool fresh = false}) {
  final p = Progress(persist: false)..loaded = true;
  if (fresh) return p;
  p.finishOnboarding(selected: ['kpss_lisans', 'yds', 'ales', 'ehliyet'], active: 'kpss_lisans', target: 75, goal: 40, name: 'Deniz');
  final now = DateTime.now();
  p.examDates['kpss_lisans'] = dayKey(now.add(const Duration(days: 142)));
  // Son günlerde düzenli çalışma
  for (var i = 1; i <= 12; i++) {
    final d = p.days.putIfAbsent(dayKey(now.subtract(Duration(days: i))), DayLog.new);
    d.answered = 20 + i * 3;
    d.correct = 14 + i * 2;
    d.focusMinutes = 25 * (i % 3 + 1);
  }
  p.streak = 12;
  p.bestStreak = 12;
  p.lastActiveDay = dayKey(now.subtract(const Duration(days: 1)));
  final topics = Content.topicsOf('kpss_lisans');
  for (final t in topics.take(3)) {
    p.markTopicRead(t.id);
    for (final h in t.haps) {
      p.seeHap(h.id, known: h.id.hashCode.isEven);
    }
  }
  // Bazı sorular: Coğrafya zayıf
  for (final t in topics) {
    for (final (i, q) in t.questions.indexed) {
      final ok = t.id == 'turkiye_konum' ? i == 0 : i != 1;
      p.answer(q, ok);
    }
  }
  p.today.answered = 28;
  p.results.addAll([
    for (final (i, c) in [9, 11, 10, 13, 14].indexed)
      TestResult(
        date: now.subtract(Duration(days: 20 - i * 4)),
        examId: 'kpss_lisans',
        title: 'KPSS GY-GK (Lisans) karma deneme',
        total: 18,
        correct: c,
        wrong: 18 - c - 2,
        seconds: 1100 - i * 40,
        full: true,
        bySubject: {'Tarih': [5, 3, 1], 'Coğrafya': [2, 1, 0]},
      ),
  ]);
  p.duelsPlayed = 3;
  p.duelsWon = 2;
  p.toggleCheck('kpss_lisans', 'kimlik');
  p.toggleCheck('kpss_lisans', 'giris');
  p.toggleCheck('kpss_lisans', 'bina');
  p.newBadges.clear();
  return p;
}
