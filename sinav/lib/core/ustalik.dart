/// Konu ustalığı: her konu dört aşamadan geçer (oku, hap bilgi, test, usta).
/// Aşamalar kilitli değildir; öğrenci istediği sırayla çalışabilir. Ölçü yalnız
/// cihazdaki ilerlemeden hesaplanır, ayrıca saklanmaz.
library;

import 'dart:math' as math;

import 'models.dart';
import 'progress.dart';

enum Asama { oku, hap, test, usta }

class Ustalik {
  /// Aşama → ne kadarı tamam (0–1).
  final Map<Asama, double> oran;

  /// Usta aşaması için gereken soru sayısı ve şu ana dek çözülen.
  final int gerekenSoru, cozulen;
  const Ustalik._(this.oran, this.gerekenSoru, this.cozulen);

  /// Hap aşaması için görülecek kart; test ve usta için çözülecek soru.
  static const hapHedef = 10, testHedef = 10, ustaHedef = 30;

  /// Test %60, usta %85 başarı ister.
  static const testBasari = .60, ustaBasari = .85;

  static Ustalik of(Progress p, Topic t) {
    final okundu = p.readTopics.contains(t.id);
    final hapSay = math.min(hapHedef, t.haps.length);
    var gorulen = 0;
    for (final h in t.haps) {
      if (gorulen >= hapSay) break;
      if (p.seenHaps.contains(h.id)) gorulen++;
    }
    final s = p.topicStats[t.id];
    final cozulen = s == null ? 0 : s[0] + s[1];
    final basari = cozulen == 0 ? 0.0 : s![0] / cozulen;
    double soru(int hedef, double esik) {
      final n = math.min(hedef, t.questions.length);
      if (n == 0) return okundu ? 1 : 0;
      final v = math.min(1.0, cozulen / n);
      // Soru sayısı doldu ama başarı eşiğin altında: tamamlanmış görünmez.
      return basari >= esik ? v : math.min(v, .9) * (basari / esik);
    }

    return Ustalik._({
      Asama.oku: okundu ? 1 : (p.lessonPos.containsKey(t.id) ? .5 : 0),
      Asama.hap: hapSay == 0 ? (okundu ? 1 : 0) : gorulen / hapSay,
      Asama.test: soru(testHedef, testBasari),
      Asama.usta: soru(ustaHedef, ustaBasari),
    }, math.min(ustaHedef, t.questions.length), cozulen);
  }

  bool tamam(Asama a) => oran[a]! >= 1;

  /// Tamamlanan aşama sayısı (0–4).
  int get duzey => Asama.values.where(tamam).length;
  bool get usta => duzey == 4;
  bool get baslandi => oran.values.any((v) => v > 0);

  /// Yolda "bitti" sayılması: okundu, haplar görüldü, test geçildi.
  bool get gecti => tamam(Asama.oku) && tamam(Asama.hap) && tamam(Asama.test);

  /// Sıradaki aşama; hepsi tamamsa null.
  Asama? get siradaki => Asama.values.where((a) => !tamam(a)).firstOrNull;
}

/// Kaldığın yer: başlanmış ama bitmemiş ilk konu, yoksa sıradaki ilk konu.
Topic? siradakiKonu(Progress p, Iterable<Topic> topics) {
  Topic? ilk;
  for (final t in topics) {
    final u = Ustalik.of(p, t);
    if (u.gecti) continue;
    if (u.baslandi) return t;
    ilk ??= t;
  }
  return ilk;
}

/// Kısa oturum için [n] soru: önce hiç çözülmeyenler, sonra yanlış yapılanlar,
/// kolaydan zora.
List<Question> oturumSorulari(Progress p, List<Question> qs, int n, [math.Random? rnd]) {
  final r = rnd ?? math.Random();
  int grup(Question q) => switch (p.lastAnswers[q.id]) { null => 0, false => 1, true => 2 };
  final l = [...qs]..shuffle(r);
  final sira = {for (final (k, q) in l.indexed) q.id: k};
  l.sort((a, b) {
    final g = grup(a).compareTo(grup(b));
    return g != 0 ? g : sira[a.id]!.compareTo(sira[b.id]!);
  });
  final out = l.take(n).toList();
  final once = {for (final (k, q) in out.indexed) q.id: k};
  out.sort((a, b) {
    final d = a.level.compareTo(b.level);
    return d != 0 ? d : once[a.id]!.compareTo(once[b.id]!);
  });
  return out;
}

/// Kısa oturum için [n] hap kartı: önce görülmeyenler, sonra bilinmeyenler.
List<Hap> oturumHaplari(Progress p, List<Hap> haps, int n) => [
      ...haps.where((h) => !p.seenHaps.contains(h.id)),
      ...haps.where((h) => p.seenHaps.contains(h.id) && !p.knownHaps.contains(h.id)),
      ...haps.where((h) => p.knownHaps.contains(h.id)),
    ].take(n).toList();
