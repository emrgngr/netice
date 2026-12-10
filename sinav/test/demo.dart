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

/// Örnek yapay zekâ çözüm yolu (sunucunun temizlenmiş cevabı biçiminde).
const aiSolveOrnek = {
  'question_type': 'olumsuz köklü bilgi sorusu',
  'asked': 'Kuruluş dönemindeki büyüme etkenlerinden hangisinin yanlış olduğu soruluyor.',
  'given': ['Kuruluş dönemi', 'olumsuz kök: yoktur'],
  'key_words': ['yoktur'],
  'strategy': 'Olumsuz kökte her şıkkı D/Y diye işaretle; dört doğru şıkkı ele.',
  'hints': ['Kuruluş dönemindeki Osmanlının coğrafi konumunu düşün.', 'Donanma ne zaman güçlendi?', 'Kara etkenleri doğru; denizle ilgili şık şüpheli.'],
  'steps': [
    {'title': 'Kökü oku', 'detail': '"yoktur" olumsuz kök: etken OLMAYANI arıyoruz.'},
    {'title': 'Şıkları işaretle', 'detail': 'Bizans sınırı, Ahiler, istimalet politikası doğru etkenlerdir.'},
    {'title': 'Cevap', 'detail': 'Denizlerde üstünlük çok sonra sağlandı: E.'},
  ],
  'check': 'Kuruluş döneminde güçlü donanma yoktu; E kesin yanlış.',
  'options': [
    {'letter': 'A', 'verdict': 'wrong', 'why': 'Bizans sınırı gaza ile büyümeyi sağladı.'},
    {'letter': 'B', 'verdict': 'wrong', 'why': 'Bizans’a yönelmek doğru bir etken.'},
    {'letter': 'C', 'verdict': 'wrong', 'why': 'Ahi ve dervişler destek verdi.'},
    {'letter': 'D', 'verdict': 'wrong', 'why': 'İstimalet halkın desteğini kazandırdı.'},
    {'letter': 'E', 'verdict': 'correct', 'why': 'Denizde üstünlük kuruluşta yoktu.'},
  ],
  'misconception': 'Sonraki dönemlerin bilgisini kuruluş dönemine taşımak.',
  'trap': 'Olumsuz kökü kaçırıp ilk doğru etkeni işaretlemek.',
  'remember': 'Kuruluş = kara + sınır + Ahilik; deniz = Yükselme.',
  'exam_tip': 'Olumsuz kökte şıkların yanına D/Y yaz, 30 saniyede biter.',
  'similar': {
    'question': 'Osmanlı kuruluş döneminde aşağıdakilerden hangisi görülmez?',
    'options': ['Gaza anlayışı', 'Ahilik', 'İstimalet', 'Güçlü donanma', 'Türkmen göçleri'],
    'answer': 3,
    'explanation': 'Güçlü donanma sonraki dönemde kuruldu.',
  },
  'note': '',
  'used': 5,
  'limit': 60,
};

