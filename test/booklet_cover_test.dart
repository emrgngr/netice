import 'package:flutter_test/flutter_test.dart';
import 'dart:typed_data';

import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/reports/booklet_cover.dart';

void main() {
  test('kapak ayarları kaydedilip geri okunur', () {
    const o = BookletOptions(coverPage: true, coverDesign: CoverDesign.academy, logoId: 'g1', coverRules: 'Bir\nİki');
    final back = BookletOptions.fromJson(o.toJson());
    expect(back.coverDesign, CoverDesign.academy);
    expect(back.logoId, 'g1');
    expect(back.coverRules, 'Bir\nİki');
    expect(back.copyWith(clearLogo: true).logoId, isNull);
    // Eski kayıtlar sade kapakla açılır.
    expect(BookletOptions.fromJson(const BookletOptions().toJson()).coverDesign, CoverDesign.simple);
  });

  test('kapak kuralları: elle yazılanlar, yoksa yönerge ve hazır kurallar', () {
    const own = BookletOptions(coverRules: 'Kural 1\n\n  Kural 2 ');
    expect(coverRulesFor(own, questionCount: 10, multi: true), ['Kural 1', 'Kural 2']);
    const def = BookletOptions(instructions: 'Süre 40 dakikadır. Bol şans!');
    final r = coverRulesFor(def, questionCount: 10, multi: true);
    expect(r.take(2), ['Süre 40 dakikadır.', 'Bol şans!']);
    expect(r.length, 5);
    expect(coverRulesFor(def, questionCount: 10, multi: false).length, 4);
    expect(coverRulesFor(const BookletOptions(coverDesign: CoverDesign.kids), questionCount: 10, multi: false).length, 4);
  });

  test('kütüphane logoları: ilk logo varsayılan, silince sıradaki, paketle taşınır', () async {
    final b = BankStore.forTest();
    final png = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 1, 2, 3, 4]);
    final a = await b.addLogo(png, 'Okul');
    final c = await b.addLogo(png, 'Kurs');
    expect(b.defaultLogo?.id, a.id);
    b.setDefaultLogo(c.id);
    expect(b.defaultLogo?.id, c.id);
    expect(b.defaultLogoBytes, png);
    b.removeLogo(c.id);
    expect(b.defaultLogo?.id, a.id);

    final pack = b.exportPack();
    final other = BankStore.forTest();
    await other.importPack(pack);
    expect(other.logos.single.name, 'Okul');
    expect(other.defaultLogoBytes, png);
  });
}
