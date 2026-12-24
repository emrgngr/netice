import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/ders_simge.dart';

void main() {
  test('Sonuç ekranında her dersin kendi simgesi ve rengi var', () {
    final simgeler = {for (final ad in ['Tarih', 'Coğrafya', 'Matematik', 'Türkçe', 'Vatandaşlık']) dersAdiSimge(ad)};
    expect(simgeler.length, 5);
    expect(dersAdiRenk('Coğrafya'), isNotNull);
    // Tanınmayan ders de boş kalmaz.
    expect(dersAdiSimge('Bilinmeyen ders'), Icons.menu_book_rounded);
    expect(dersAdiRenk('Bilinmeyen ders'), isNull);
  });
}
