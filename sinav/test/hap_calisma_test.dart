import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/hap_calisma.dart';

import 'demo.dart';

void main() {
  test('Leitner kutuları ve vade', () {
    final a = HapCalisma();
    a.isle('x', Sonuc.biliyorum);
    expect(a.kutu['x'], 2);
    expect(a.vade['x'], bugunNo + 3);
    a.isle('x', Sonuc.kolay);
    expect(a.kutu['x'], 4);
    a.isle('x', Sonuc.tekrar);
    expect(a.kutu['x'], 1);
    expect(a.vade['x'], bugunNo + 1);
    a.isle('y', Sonuc.biliyorum, tekrarlandi: true);
    expect(a.kutu['y'], 1);
    expect(a.bugunYeni, 2);
    expect(a.seri, 1);
    final b = HapCalisma()..fromJson(a.toJson());
    expect(b.kutu, a.kutu);
    expect(b.vade, a.vade);
    expect(b.bugunYeni, 2);
  });

  test('Günlük deste: her gün farklı yeni kartlar, hak kadar', () {
    final p = demoProgress();
    final h = HapDeste.havuz(p);
    expect(h, isNotEmpty);
    final bugun = HapDeste.bugun(p);
    expect(bugun.length, p.hapCalisma.yeniGunluk);
    final d1 = HapDeste.yeniler(p, h, gun: bugunNo).take(20).map((k) => k.id).toSet();
    final d2 = HapDeste.yeniler(p, h, gun: bugunNo + 1).take(20).map((k) => k.id).toSet();
    expect(d1.intersection(d2).length, lessThan(10));
    // Çalışılan kartlar bugünün hakkından düşer.
    for (final k in bugun.take(5)) {
      p.kartCalis(k, Sonuc.biliyorum);
    }
    expect(HapDeste.bugun(p).length, p.hapCalisma.yeniGunluk - 5);
    // Ekstra: hak bitse de yeni kart verir, öncekilerle çakışmaz.
    final ek = HapDeste.bugun(p, ekstra: 10);
    expect(ek.length, p.hapCalisma.yeniGunluk - 5 + 10);
    expect(ek.any((k) => bugun.take(5).contains(k)), isFalse);
  });

  test('Kart türleri: soru ve bilgi kartları', () {
    final p = demoProgress();
    p.hapCalisma.turler = {'soru'};
    final h = HapDeste.havuz(p);
    expect(h.every((k) => k.tur == KartTur.soru && k.arka.isNotEmpty), isTrue);
    p.hapCalisma.turler = {'bilgi'};
    expect(HapDeste.havuz(p).every((k) => k.tekYuz), isTrue);
  });
}
