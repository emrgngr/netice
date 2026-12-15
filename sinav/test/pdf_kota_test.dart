import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/pdf_kota.dart';
import 'package:netice_sinav/core/pro.dart';

void main() {
  test('ücretsizde dönem sınırı, Pro sınırsız, yeni dönemde sıfırlanır', () async {
    final k = PdfKota.instance;
    final gun = DateTime(2026, 12, 15, 10);
    SinavPro.instance.debugSet();
    k.debugSet(now: gun);
    for (var i = 0; i < PdfKota.sinir; i++) {
      expect(k.izinVar, isTrue);
      await k.kullan();
    }
    expect(k.izinVar, isFalse);
    expect(k.kalan, 0);

    SinavPro.instance.debugSet(plan: ProPlan.yearly);
    expect(k.izinVar, isTrue);
    SinavPro.instance.debugSet();

    k.debugSet(kullanilan: PdfKota.sinir, now: gun);
    k.debugSet(now: PdfKota.donem == PdfDonem.gun ? gun.add(const Duration(days: 1)) : DateTime(2027, 1, 2));
    expect(k.kalan, PdfKota.sinir);
  });
}
