import 'content.dart';
import 'progress.dart';

/// Rozet tanımı. Koşul ilerleme verisinden hesaplanır; kazanılan rozet bir
/// kez kaydedilir ve geri alınmaz.
class BadgeDef {
  final String id;
  final String title;
  final String detail;
  final String emoji;
  final String group;
  final bool Function(Progress p) earned;
  const BadgeDef(this.id, this.title, this.detail, this.emoji, this.group, this.earned);
}

class Badges {
  Badges._();

  static final List<BadgeDef> all = [
    // Seri
    for (final n in const [3, 7, 14, 30, 60, 100, 200, 365])
      BadgeDef('seri_$n', '$n günlük seri', '$n gün üst üste çalıştın.', '🔥', 'Seri', (p) => p.bestStreak >= n),
    // Soru
    for (final n in const [10, 50, 100, 250, 500, 1000, 2500, 5000])
      BadgeDef('soru_$n', '$n soru', 'Toplam $n soru çözdün.', '✏️', 'Soru', (p) => p.totalAnswered >= n),
    // Doğru
    for (final n in const [25, 100, 500, 1000])
      BadgeDef('dogru_$n', '$n doğru', 'Toplam $n doğru cevap.', '✅', 'Soru', (p) => p.totalCorrect >= n),
    // Hap bilgi
    for (final n in const [10, 50, 100, 250])
      BadgeDef('hap_$n', '$n hap bilgi', '$n hap bilgi kartı gördün.', '💊', 'Öğrenme', (p) => p.seenHaps.length >= n),
    // Konu
    for (final n in const [1, 5, 10, 25])
      BadgeDef('konu_$n', n == 1 ? 'İlk konu' : '$n konu', n == 1 ? 'İlk konu özetini bitirdin.' : '$n konu özeti okudun.', '📖', 'Öğrenme', (p) => p.readTopics.length >= n),
    // Deneme
    BadgeDef('ilk_deneme', 'İlk deneme', 'İlk denemeni tamamladın.', '🏁', 'Deneme', (p) => p.results.any((r) => r.full)),
    for (final n in const [5, 10, 25])
      BadgeDef('deneme_$n', '$n deneme', '$n deneme tamamladın.', '🏁', 'Deneme', (p) => p.results.where((r) => r.full).length >= n),
    BadgeDef('hedefte', 'Hedefe ulaştın', 'Bir denemede hedef başarını yakaladın.', '🎯', 'Deneme',
        (p) => p.results.any((r) => r.full && r.percent >= (p.targets[r.examId] ?? 101))),
    BadgeDef('tam_puan', 'Kusursuz test', 'Bir testi hiç yanlışsız ve boşsuz bitirdin.', '💯', 'Deneme',
        (p) => p.results.any((r) => r.total >= 5 && r.correct == r.total)),
    // Odak
    for (final n in const [25, 300, 1000, 3000])
      BadgeDef('odak_$n', n < 60 ? 'İlk odak' : '${n ~/ 60} saat odak', n < 60 ? 'İlk odak oturumunu bitirdin.' : 'Odak modunda toplam ${n ~/ 60} saat.', '🎧', 'Odak',
          (p) => p.totalFocus >= n),
    // Günlük paket
    for (final n in const [1, 7, 30])
      BadgeDef('paket_$n', n == 1 ? 'İlk günlük paket' : '$n günlük paket', '5 dakikalık günlük paketi $n kez bitirdin.', '⏱️', 'Alışkanlık',
          (p) => p.dailyPacks.length >= n),
    // Sosyal
    BadgeDef('duello_ilk', 'İlk düello', 'Bir arkadaşınla ilk düellonu oynadın.', '⚔️', 'Sosyal', (p) => p.duelsPlayed >= 1),
    for (final n in const [1, 5, 10])
      BadgeDef('duello_$n', '$n düello zaferi', '$n düello kazandın.', '🏆', 'Sosyal', (p) => p.duelsWon >= n),
    // Topluluk
    BadgeDef('bildirim', 'Dikkatli göz', 'Hatalı soru bildirdin; teşekkürler.', '🔎', 'Topluluk', (p) => p.reported.isNotEmpty),
    // Hazırlık
    BadgeDef('hedef_koydu', 'Hedefim belli', 'Sınavın için hedef koydun.', '📌', 'Hazırlık', (p) => p.targets.isNotEmpty),
    BadgeDef('sinav_hazir', 'Sınava hazırım', 'Sınav günü kontrol listesini tamamladın.', '🎒', 'Hazırlık',
        (p) => p.checklist.values.any((s) => s.length >= ExamDay.items.length)),
    // Ders ustası
    for (final s in Content.subjects)
      BadgeDef('usta_${s.id}', '${s.name} ustası', '${s.name} konularının hepsini okudun ve soruların en az %80\'ini doğru çözdün.', '🎓', 'Ustalık', (p) {
        if (s.topics.isEmpty) return false;
        var c = 0, w = 0;
        for (final t in s.topics) {
          if (!p.readTopics.contains(t.id)) return false;
          final st = p.topicStats[t.id];
          if (st == null) return false;
          c += st[0];
          w += st[1];
        }
        return c + w >= s.topics.length * 3 && c / (c + w) >= .8;
      }),
  ];

  static BadgeDef? byId(String id) => all.where((b) => b.id == id).firstOrNull;
}

/// Sınav günü kontrol listesi maddeleri.
class ExamDay {
  ExamDay._();

  static const items = <(String, String)>[
    ('kimlik', 'Geçerli kimlik belgesi (nüfus cüzdanı, ehliyet ya da pasaport)'),
    ('giris', 'Sınava giriş belgesi (çıktısı ya da bilgileri)'),
    ('bina', 'Sınav binası ve salonu (bir gün önce yolu kontrol et)'),
    ('kalem', 'Sınav görevlisinin vereceği kalem dışında araç götürmeme kuralını oku'),
    ('saat', 'Kalkış saati ve alarm (sınavdan en az 1 saat önce orada ol)'),
    ('uyku', 'Önceki gece en az 7 saat uyku'),
    ('su', 'Şeffaf şişede su ve hafif yiyecek (kurallara uygun)'),
    ('telefon', 'Telefon ve elektronik eşyaları binaya götürmeme ya da teslim etme'),
    ('kurallar', 'Sınav kurallarını son kez gözden geçir'),
  ];
}
