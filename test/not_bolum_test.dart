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

  test('not bölümlere ayrılır: kısa başlık sonrakiyle birleşir, giriş ilk bölüme katılır', () {
    final long = 'Bu maddenin uygulanmasında usul ve esaslar yönetmelikle belirlenir ve ilgili kurumlarca yürütülür. ' * 2;
    final body = 'Resmî Gazete Sayı: 1\nBİRİNCİ KISIM\nGENEL HÜKÜMLER\nMADDE 1 – $long\nİKİNCİ KISIM\nMADDE 5 – $long\nÜÇÜNCÜ KISIM\nMADDE 9 – $long';
    final s = noteSections(body);
    expect(s.map((e) => e.title), ['BİRİNCİ KISIM · GENEL HÜKÜMLER', 'İKİNCİ KISIM', 'ÜÇÜNCÜ KISIM']);
    expect(s.first.body, startsWith('Resmî Gazete'));
    expect(s[1].body, startsWith('İKİNCİ KISIM'));
    expect(s.map((e) => e.body).join('\n'), contains('MADDE 9'));
    expect(noteSections('Tek paragraf, başlık yok.'), isEmpty);
  });
}
