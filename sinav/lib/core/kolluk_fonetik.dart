/// Telsiz konuşmasında harf harf heceleme: Türkiye'de yaygın kullanılan
/// şehir/ilçe adlı fonetik alfabe ve uluslararası (ICAO/NATO) alfabe.
/// Q, W, X Türk alfabesinde yoktur; harf adıyla okunur. Birimlerin kendi
/// telsiz talimatı farklıysa o esastır.
library;

import 'dart:math' as math;

class FonetikHarf {
  final String harf;
  final String tr;

  /// Uluslararası karşılık (Türkçeye özgü harflerde boş).
  final String nato;
  const FonetikHarf(this.harf, this.tr, this.nato);
}

const fonetikAlfabe = <FonetikHarf>[
  FonetikHarf('A', 'Adana', 'Alfa'),
  FonetikHarf('B', 'Bolu', 'Bravo'),
  FonetikHarf('C', 'Ceyhan', 'Charlie'),
  FonetikHarf('Ç', 'Çanakkale', ''),
  FonetikHarf('D', 'Denizli', 'Delta'),
  FonetikHarf('E', 'Edirne', 'Echo'),
  FonetikHarf('F', 'Fatsa', 'Foxtrot'),
  FonetikHarf('G', 'Giresun', 'Golf'),
  FonetikHarf('Ğ', 'Yumuşak G', ''),
  FonetikHarf('H', 'Hatay', 'Hotel'),
  FonetikHarf('I', 'Isparta', ''),
  FonetikHarf('İ', 'İzmir', 'India'),
  FonetikHarf('J', 'Jandarma', 'Juliett'),
  FonetikHarf('K', 'Kars', 'Kilo'),
  FonetikHarf('L', 'Lüleburgaz', 'Lima'),
  FonetikHarf('M', 'Muş', 'Mike'),
  FonetikHarf('N', 'Niğde', 'November'),
  FonetikHarf('O', 'Ordu', 'Oscar'),
  FonetikHarf('Ö', 'Ödemiş', ''),
  FonetikHarf('P', 'Polatlı', 'Papa'),
  FonetikHarf('Q', 'Ku', 'Quebec'),
  FonetikHarf('R', 'Rize', 'Romeo'),
  FonetikHarf('S', 'Sinop', 'Sierra'),
  FonetikHarf('Ş', 'Şırnak', ''),
  FonetikHarf('T', 'Tokat', 'Tango'),
  FonetikHarf('U', 'Uşak', 'Uniform'),
  FonetikHarf('Ü', 'Ünye', ''),
  FonetikHarf('V', 'Van', 'Victor'),
  FonetikHarf('W', 'Çift V', 'Whiskey'),
  FonetikHarf('X', 'İks', 'X-ray'),
  FonetikHarf('Y', 'Yozgat', 'Yankee'),
  FonetikHarf('Z', 'Zonguldak', 'Zulu'),
];

const _rakamlar = ['Sıfır', 'Bir', 'İki', 'Üç', 'Dört', 'Beş', 'Altı', 'Yedi', 'Sekiz', 'Dokuz'];
const _rakamNato = ['Zero', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Niner'];

FonetikHarf? fonetikBul(String h) {
  final b = _buyuk(h);
  for (final f in fonetikAlfabe) {
    if (f.harf == b) return f;
  }
  return null;
}

String _buyuk(String h) => switch (h) {
      'i' => 'İ',
      'ı' => 'I',
      'ç' => 'Ç',
      'ğ' => 'Ğ',
      'ö' => 'Ö',
      'ş' => 'Ş',
      'ü' => 'Ü',
      _ => h.toUpperCase(),
    };

/// "34 ABC 12" → ["Üç", "Dört", "Adana", "Bolu", "Ceyhan", "Bir", "İki"].
/// [nato] true ise uluslararası alfabe (Türkçeye özgü harfler Türkçe kalır).
List<String> hecele(String metin, {bool nato = false}) {
  final out = <String>[];
  for (final ch in metin.split('')) {
    if (ch.trim().isEmpty || ch == '-') continue;
    final d = int.tryParse(ch);
    if (d != null) {
      out.add(nato ? _rakamNato[d] : _rakamlar[d]);
      continue;
    }
    final f = fonetikBul(ch);
    if (f == null) continue;
    out.add(nato && f.nato.isNotEmpty ? f.nato : f.tr);
  }
  return out;
}

/// Türk plakası biçiminde (il kodu 01–81, 1–3 harf, 2–4 rakam) rastgele plaka.
/// Plakalarda Ç, Ğ, I, İ, Ö, Ş, Ü ile Q, W, X kullanılmaz.
String rastgelePlaka(math.Random r) {
  const harfler = 'ABCDEFGHJKLMNOPRSTUVYZ';
  final il = (r.nextInt(81) + 1).toString().padLeft(2, '0');
  final hs = r.nextInt(3) + 1;
  final h = List.generate(hs, (_) => harfler[r.nextInt(harfler.length)]).join();
  final rs = hs == 1 ? 4 : (hs == 2 ? 3 + r.nextInt(2) : 2 + r.nextInt(2));
  final n = List.generate(rs, (i) => (i == 0 ? r.nextInt(9) + 1 : r.nextInt(10)).toString()).join();
  return '$il $h $n';
}
