import 'content.dart';
import 'models.dart';
import 'sinav_mevzuat.dart';

/// Ders yolundaki bir ders: sınavdaki payı ve o sınavın müfredatındaki konuları.
class YolDersi {
  final Subject ders;

  /// Sınavdaki bölümün adı ve sorusu ya da yüzdesi; ilan edilmemişse null.
  final String? bolum;
  final num? sayi;
  final Birim birim;

  /// Sınavın dağılımında adı geçmeyen, sınavın kapsamını tamamlayan ders.
  final bool ek;
  const YolDersi(this.ders, {this.bolum, this.sayi, this.birim = Birim.soru, this.ek = false});
}

/// Öğretmenlik alan eğitimi konuları: yalnız öğretmenlik (ÖABT) sınavlarında çıkar.
const _yalnizOabt = {'fel_ogretim'};

/// Seçilen sınavın ders yolu: dersler sınavdaki sırasıyla gelir, bir dersten
/// yalnız o sınavda sorulan konular alınır. Dağılımda olmayan dersler sona kalır.
List<YolDersi> sinavYolu(String examId) {
  final hepsi = [
    for (final s in Content.subjectsOf(examId))
      if (!examId.contains('oabt') && s.topics.any((t) => _yalnizOabt.contains(t.id)))
        Subject(id: s.id, name: s.name, color: s.color, topics: [for (final t in s.topics) if (!_yalnizOabt.contains(t.id)) t])
      else
        s,
  ];
  final tablolar = sinavMevzuati(examId)?.tablolar ?? const <DagilimTablosu>[];
  final gorulen = <String>{};
  final yol = <YolDersi>[];

  bool kapsar(DagilimSatiri r, Subject s) => r.dersler.contains(s.id) || s.topics.any((t) => r.konular.contains(t.id));

  for (final tablo in tablolar) {
    for (final satir in tablo.satirlar) {
      // Aynı bölümdeki dersler satırda yazıldığı sırayla gelir.
      final sirali = [for (final d in satir.dersler) ...hepsi.where((s) => s.id == d), ...hepsi];
      for (final s in sirali) {
        if (!kapsar(satir, s) || !gorulen.add(s.id)) continue;
        final satirlar = [for (final r in tablo.satirlar) if (kapsar(r, s)) r];
        final tum = [for (final t in tablolar) ...t.satirlar].any((r) => r.dersler.contains(s.id));
        final konular = {for (final t in tablolar) for (final r in t.satirlar) ...r.konular};
        final sayili = (tablo.birim == Birim.soru || tablo.birim == Birim.yuzde) && satirlar.every((r) => r.sayi != null);
        yol.add(YolDersi(
          tum ? s : Subject(id: s.id, name: s.name, color: s.color, topics: [for (final t in s.topics) if (konular.contains(t.id)) t]),
          bolum: satirlar.length == 1 ? satir.bolum : null,
          sayi: sayili ? satirlar.fold<num>(0, (a, r) => a + r.sayi!) : null,
          birim: tablo.birim,
        ));
      }
    }
  }
  final kalan = [for (final s in hepsi) if (!gorulen.contains(s.id)) s];
  return [...yol, for (final s in kalan) YolDersi(s, ek: yol.isNotEmpty)];
}
