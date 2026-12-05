import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/note_outline.dart';

void main() {
  test('başlıklar sıralı numarayla bulunur, sorular başlık sayılmaz', () {
    const body = 'Bölüm | Yeri | Örnek\n1. Giriş\nMetin.\n2. Hedefler\n1. Öğrenci tanımlar\n2.1 Alt konu\n2.2 Diğer\n5377 sayılı Kanun\n3. Özet\n1. Aşağıdakilerden hangisi doğrudur?\n4. Kaynakça';
    final h = noteOutline(body).map((e) => e.title).toList();
    expect(h, ['1. Giriş', '2. Hedefler', '2.1 Alt konu', '2.2 Diğer', '3. Özet', '4. Kaynakça']);
  });

  test('bölümün sayfası bulunur', () {
    final idx = PageIndex(['Kapak 1. Giriş bu ders', 'ikinci sayfa 2. Hedefler öğrenci', 'üçüncü 3. Özet sonuç burada']);
    expect(idx.pageOf('2. Hedefler'), 1);
    expect(idx.rangeOf('2. Hedefler öğrenci üçüncü 3. Özet'), (1, 2));
  });
}
