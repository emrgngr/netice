/// Gözlem ve eşkal hafızası antrenmanı: kısa süre gösterilen bir şüpheli ve
/// araç bilgisinden sonra ayrıntı soruları. Kişiler rastgele üretilir, kurgudur.
library;

import 'dart:math' as math;

import 'kolluk_fonetik.dart' show rastgelePlaka;

class EskalRenk {
  final String ad;
  final int argb;
  const EskalRenk(this.ad, this.argb);
}

const eskalUstRenkler = [
  EskalRenk('kırmızı', 0xFFC62828),
  EskalRenk('mavi', 0xFF1E63C6),
  EskalRenk('yeşil', 0xFF2E7D32),
  EskalRenk('siyah', 0xFF1C1C1C),
  EskalRenk('beyaz', 0xFFF2F2F2),
  EskalRenk('sarı', 0xFFF2C230),
  EskalRenk('gri', 0xFF8A8F98),
  EskalRenk('turuncu', 0xFFEF7D22),
  EskalRenk('bordo', 0xFF6D1B2A),
];
const eskalAltRenkler = [
  EskalRenk('siyah', 0xFF1C1C1C),
  EskalRenk('kot mavisi', 0xFF3F5F8F),
  EskalRenk('gri', 0xFF7A7F88),
  EskalRenk('bej', 0xFFCDB894),
  EskalRenk('haki', 0xFF6B6B3A),
];
const eskalSacRenkler = [
  EskalRenk('siyah', 0xFF161210),
  EskalRenk('kahverengi', 0xFF5A3A22),
  EskalRenk('sarı', 0xFFD8B65A),
  EskalRenk('kır', 0xFFB9B9B9),
  EskalRenk('kızıl', 0xFFA8461F),
];
const eskalUstTurler = ['mont', 'tişört', 'gömlek', 'kapüşonlu sweatshirt', 'ceket'];
const eskalYaslar = ['20–25 yaş', '30–35 yaş', '40–45 yaş', '50–55 yaş'];
const eskalBoylar = ['kısa (yaklaşık 1,60)', 'orta (yaklaşık 1,72)', 'uzun (yaklaşık 1,85)'];
const eskalAksesuarlar = ['şapka', 'gözlük', 'sırt çantası', 'yok'];
const eskalIzler = [
  'sağ yanağında yara izi',
  'sol elinin üstünde dövme',
  'sağ bacağını sürüyerek yürüyor',
  'sakallı',
  'boynunda kalın zincir',
  'kulağında küpe',
];
const eskalYonler = [
  'kuzeye, parka doğru',
  'güneye, otogara doğru',
  'doğuya, çarşıya doğru',
  'batıya, sahile doğru',
];
const eskalAraclar = ['beyaz hatchback', 'siyah sedan', 'gri kamyonet', 'kırmızı motosiklet', 'mavi minibüs'];

class EskalKisi {
  final String yas, boy, ustTur, aksesuar, iz, yon, arac, plaka;
  final EskalRenk ust, alt, sac;
  final bool kel;
  const EskalKisi({
    required this.yas,
    required this.boy,
    required this.ust,
    required this.ustTur,
    required this.alt,
    required this.sac,
    required this.kel,
    required this.aksesuar,
    required this.iz,
    required this.yon,
    required this.arac,
    required this.plaka,
  });

  factory EskalKisi.rastgele(math.Random r) {
    T s<T>(List<T> l) => l[r.nextInt(l.length)];
    final kel = r.nextInt(6) == 0;
    return EskalKisi(
      yas: s(eskalYaslar),
      boy: s(eskalBoylar),
      ust: s(eskalUstRenkler),
      ustTur: s(eskalUstTurler),
      alt: s(eskalAltRenkler),
      sac: s(eskalSacRenkler),
      kel: kel,
      aksesuar: s(eskalAksesuarlar),
      iz: s(eskalIzler),
      yon: s(eskalYonler),
      arac: s(eskalAraclar),
      plaka: rastgelePlaka(r),
    );
  }
}

class EskalSoru {
  final String soru;
  final List<String> secenekler;
  final int dogru;
  const EskalSoru(this.soru, this.secenekler, this.dogru);
}

/// Seviye: süre (saniye) ve soru sayısı.
class EskalSeviye {
  final String ad;
  final int saniye;
  final int soru;
  const EskalSeviye(this.ad, this.saniye, this.soru);
}

const eskalSeviyeler = [
  EskalSeviye('Kolay', 15, 4),
  EskalSeviye('Orta', 10, 6),
  EskalSeviye('Zor', 6, 9),
];

/// Plakada tek karakteri değiştirerek yanıltıcı seçenek üretir.
String _plakaBenzeri(String p, math.Random r) {
  const harfler = 'ABCDEFGHJKLMNOPRSTUVYZ';
  final ch = p.split('');
  final yerler = [for (var i = 0; i < ch.length; i++) if (ch[i] != ' ') i];
  final i = yerler[r.nextInt(yerler.length)];
  final d = int.tryParse(ch[i]);
  ch[i] = d != null ? ((d + 1 + r.nextInt(8)) % 10).toString() : harfler[r.nextInt(harfler.length)];
  return ch.join();
}

List<String> _secenek(String dogru, List<String> havuz, math.Random r, {int adet = 4}) {
  final diger = havuz.where((x) => x != dogru).toList()..shuffle(r);
  return ([dogru, ...diger.take(adet - 1)])..shuffle(r);
}

List<EskalSoru> eskalSorulari(EskalKisi k, int adet, math.Random r) {
  EskalSoru q(String soru, String dogru, List<String> havuz) {
    final s = _secenek(dogru, havuz, r);
    return EskalSoru(soru, s, s.indexOf(dogru));
  }

  final plakalar = <String>{k.plaka};
  while (plakalar.length < 4) {
    plakalar.add(_plakaBenzeri(k.plaka, r));
  }
  final pl = plakalar.toList()..shuffle(r);
  final tum = <EskalSoru>[
    q('Üst giysisinin rengi neydi?', k.ust.ad, [for (final x in eskalUstRenkler) x.ad]),
    q('Üstünde ne giyiyordu?', k.ustTur, eskalUstTurler),
    q('Alt giysisinin rengi neydi?', k.alt.ad, [for (final x in eskalAltRenkler) x.ad]),
    q('Saçı nasıldı?', k.kel ? 'saçsız (kel)' : k.sac.ad, ['saçsız (kel)', for (final x in eskalSacRenkler) x.ad]),
    q('Üzerinde hangi aksesuar vardı?', k.aksesuar, eskalAksesuarlar),
    q('Tahmini yaşı neydi?', k.yas, eskalYaslar),
    q('Ayırt edici özelliği neydi?', k.iz, eskalIzler),
    q('Hangi yöne kaçtı?', k.yon, eskalYonler),
    q('Hangi araca bindi?', k.arac, eskalAraclar),
    EskalSoru('Aracın plakası neydi?', pl, pl.indexOf(k.plaka)),
    q('Boyu nasıldı?', k.boy, eskalBoylar),
  ];
  // Plaka ve kaçış yönü her zaman sorulur (sahada en kritik iki bilgi).
  final zorunlu = [tum[9], tum[7]];
  final kalan = [...tum]
    ..remove(tum[9])
    ..remove(tum[7])
    ..shuffle(r);
  final sec = [...kalan.take(math.max(0, adet - 2)), ...zorunlu];
  return sec.take(adet).toList();
}
