import 'content.dart';
import 'progress.dart';
import '../l10n/l10n.dart';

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

  static List<BadgeDef> get all => [
    // Seri
    for (final n in const [3, 7, 14, 30, 60, 100, 200, 365])
      BadgeDef('seri_$n', tr('{0} günlük seri', [n]), tr('{0} gün üst üste çalıştın.', [n]), '🔥', tr('Seri'), (p) => p.bestStreak >= n),
    // Soru
    for (final n in const [10, 50, 100, 250, 500, 1000, 2500, 5000])
      BadgeDef('soru_$n', tr('{0} soru', [n]), tr('Toplam {0} soru çözdün.', [n]), '✏️', tr('Soru'), (p) => p.totalAnswered >= n),
    // Doğru
    for (final n in const [25, 100, 500, 1000])
      BadgeDef('dogru_$n', tr('{0} doğru', [n]), tr('Toplam {0} doğru cevap.', [n]), '✅', tr('Soru'), (p) => p.totalCorrect >= n),
    // Hap bilgi
    for (final n in const [10, 50, 100, 250])
      BadgeDef('hap_$n', tr('{0} hap bilgi', [n]), tr('{0} hap bilgi kartı gördün.', [n]), '💊', tr('Öğrenme'), (p) => p.seenHaps.length >= n),
    // Konu
    for (final n in const [1, 5, 10, 25])
      BadgeDef('konu_$n', n == 1 ? tr('İlk konu') : tr('{0} konu', [n]), n == 1 ? tr('İlk konu özetini bitirdin.') : tr('{0} konu özeti okudun.', [n]), '📖', tr('Öğrenme'), (p) => p.readTopics.length >= n),
    // Deneme
    BadgeDef('ilk_deneme', tr('İlk deneme'), tr('İlk denemeni tamamladın.'), '🏁', tr('Deneme'), (p) => p.results.any((r) => r.full)),
    for (final n in const [5, 10, 25])
      BadgeDef('deneme_$n', tr('{0} deneme', [n]), tr('{0} deneme tamamladın.', [n]), '🏁', tr('Deneme'), (p) => p.results.where((r) => r.full).length >= n),
    BadgeDef('hedefte', tr('Hedefe ulaştın'), tr('Bir denemede hedef başarını yakaladın.'), '🎯', tr('Deneme'),
        (p) => p.results.any((r) => r.full && r.percent >= (p.targets[r.examId] ?? 101))),
    BadgeDef('tam_puan', tr('Kusursuz test'), tr('Bir testi hiç yanlışsız ve boşsuz bitirdin.'), '💯', tr('Deneme'),
        (p) => p.results.any((r) => r.total >= 5 && r.correct == r.total)),
    // Odak
    for (final n in const [25, 300, 1000, 3000])
      BadgeDef('odak_$n', n < 60 ? tr('İlk odak') : tr('{0} saat odak', [n ~/ 60]), n < 60 ? tr('İlk odak oturumunu bitirdin.') : tr('Odak modunda toplam {0} saat.', [n ~/ 60]), '🎧', tr('Odak'),
          (p) => p.totalFocus >= n),
    // Günlük paket
    for (final n in const [1, 7, 30])
      BadgeDef('paket_$n', n == 1 ? tr('İlk günlük paket') : tr('{0} günlük paket', [n]), tr('5 dakikalık günlük paketi {0} kez bitirdin.', [n]), '⏱️', tr('Alışkanlık'),
          (p) => p.dailyPacks.length >= n),
    // Sosyal
    BadgeDef('duello_ilk', tr('İlk düello'), tr('Bir arkadaşınla ilk düellonu oynadın.'), '⚔️', tr('Sosyal'), (p) => p.duelsPlayed >= 1),
    for (final n in const [1, 5, 10])
      BadgeDef('duello_$n', tr('{0} düello zaferi', [n]), tr('{0} düello kazandın.', [n]), '🏆', tr('Sosyal'), (p) => p.duelsWon >= n),
    // Bilgi yarışması
    for (final n in const [1, 7, 30, 100])
      BadgeDef('yaris_gun_$n', n == 1 ? tr('İlk yarış') : tr('{0} günün yarışı', [n]), tr('Günün bilgi yarışına {0} kez katıldın.', [n]), '⚡', tr('Yarışma'), (p) => p.gunlukYarisSayisi >= n),
    for (final n in const [1, 4, 12])
      BadgeDef('yaris_hs_$n', n == 1 ? tr('Hafta sonu yarışçısı') : tr('{0} hafta sonu yarışı', [n]), tr('Hafta sonu özel yarışını {0} kez tamamladın.', [n]), '🎪', tr('Yarışma'),
          (p) => p.haftaSonuYarisSayisi >= n),
    BadgeDef('yaris_kusursuz', tr('Hatasız yarış'), tr('Günün yarışında bütün soruları bildin.'), '🌟', tr('Yarışma'), (p) => p.kusursuzYaris),
    for (final n in const [1, 10, 50])
      BadgeDef('yaris_oda_$n', n == 1 ? tr('Meydandayım') : tr('{0} yarışmacı buluşması', [n]), tr('Başka kullanıcılarla {0} yarış bitirdin.', [n]), '🤝', tr('Yarışma'), (p) => p.yarisKatilim >= n),
    for (final n in const [1, 5, 25])
      BadgeDef('yaris_bir_$n', n == 1 ? tr('İlk birincilik') : tr('{0} birincilik', [n]), tr('Kullanıcılarla yarışta {0} kez birinci oldun.', [n]), '🥇', tr('Yarışma'),
          (p) => p.yarisBirincilik.length >= n),
    // Topluluk
    BadgeDef('bildirim', tr('Dikkatli göz'), tr('Hatalı soru bildirdin; teşekkürler.'), '🔎', tr('Topluluk'), (p) => p.reported.isNotEmpty),
    // Hazırlık
    BadgeDef('hedef_koydu', tr('Hedefim belli'), tr('Sınavın için hedef koydun.'), '📌', tr('Hazırlık'), (p) => p.targets.isNotEmpty),
    BadgeDef('sinav_hazir', tr('Sınava hazırım'), tr('Sınav günü kontrol listesini tamamladın.'), '🎒', tr('Hazırlık'),
        (p) => p.checklist.values.any((s) => s.length >= ExamDay.items.length)),
    // Ders ustası
    for (final s in Content.subjects)
      BadgeDef('usta_${s.id}', tr('{0} ustası', [s.name]), tr('{0} konularının hepsini okudun ve soruların en az %80\'ini doğru çözdün.', [s.name]), '🎓', tr('Ustalık'), (p) {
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

  static List<(String, String)> get items => [
    ('kimlik', tr('Geçerli kimlik belgesi (nüfus cüzdanı, ehliyet ya da pasaport)')),
    ('giris', tr('Sınava giriş belgesi (çıktısı ya da bilgileri)')),
    ('bina', tr('Sınav binası ve salonu (bir gün önce yolu kontrol et)')),
    ('kalem', tr('Sınav görevlisinin vereceği kalem dışında araç götürmeme kuralını oku')),
    ('saat', tr('Kalkış saati ve alarm (sınavdan en az 1 saat önce orada ol)')),
    ('uyku', tr('Önceki gece en az 7 saat uyku')),
    ('su', tr('Şeffaf şişede su ve hafif yiyecek (kurallara uygun)')),
    ('telefon', tr('Telefon ve elektronik eşyaları binaya götürmeme ya da teslim etme')),
    ('kurallar', tr('Sınav kurallarını son kez gözden geçir')),
  ];
}
