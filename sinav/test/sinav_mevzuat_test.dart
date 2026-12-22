import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/sinav_mevzuat.dart';

/// Sınav bilgi kartı verisi: her sınavın kaydı var, bağlantılar gerçek konuya
/// gidiyor, tabloların toplamı tutuyor ve kaynağı belli.
void main() {
  test('her sınavın bilgi kartı var', () {
    expect([for (final e in Content.exams) if (sinavMevzuati(e.id) == null) e.id], isEmpty);
  });

  test('satırlardaki konu ve ders kimlikleri uygulamada var', () {
    final konular = {for (final s in Content.subjects) for (final t in s.topics) t.id};
    final eksik = <String>{};
    for (final e in Content.exams) {
      for (final t in sinavMevzuati(e.id)!.tablolar) {
        for (final s in t.satirlar) {
          eksik.addAll([for (final k in s.konular) if (!konular.contains(k)) '${e.id}: konu $k']);
          eksik.addAll([for (final d in s.dersler) if (Content.ders(d) == null) '${e.id}: ders $d']);
        }
      }
    }
    expect(eksik, isEmpty);
  });

  test('tablo toplamları tutarlı, resmî tablonun kaynağı yazılı', () {
    final hata = <String>[];
    for (final e in Content.exams) {
      for (final t in sinavMevzuati(e.id)!.tablolar) {
        final yer = '${e.id} / ${t.baslik}';
        if (t.satirlar.isEmpty) hata.add('$yer: boş');
        if (t.tur != DagilimTuru.yaklasik && t.dayanak.isEmpty) hata.add('$yer: kaynak yok');
        final toplam = t.satirlar.fold<num>(0, (a, s) => a + (s.sayi ?? 0));
        final tam = t.satirlar.every((s) => s.sayi != null);
        if (t.birim == Birim.yuzde && tam && (toplam - 100).abs() > .01) hata.add('$yer: %$toplam');
        if (t.birim == Birim.soru && t.soru != null && (tam ? toplam != t.soru : toplam > t.soru!)) hata.add('$yer: $toplam / ${t.soru}');
      }
    }
    expect(hata, isEmpty);
  });
}
