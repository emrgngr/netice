/// Uygulama içi arama (Netice'deki aramanın aynısı): özellikler, sınavlar,
/// konular, hap bilgiler, sorular ve notlar tek kutudan aranır. Tamamen
/// cihazda çalışır; internet gerekmez.
library;

import 'dart:typed_data';

/// Sonucun türü (gruplama ve simge için).
enum SearchKind { feature, exam, topic, hap, question, note, madde }

/// Aranabilir tek kayıt. [open] sonuç seçilince çalışır (arayüz katmanı verir).
class SearchEntry {
  final SearchKind kind;
  final String title;
  final String subtitle;

  /// Başlıkta görünmeyen ama aranan ek sözcükler (ör. "podcast dinle ses").
  final String keywords;
  final Object? ref;
  final double boost;

  late final String _t = foldSearch(title);
  late final String _s = foldSearch(subtitle);
  late final String _k = foldSearch(keywords);

  SearchEntry(this.kind, this.title, {this.subtitle = '', this.keywords = '', this.ref, this.boost = 0});

  /// Sorgu sözcüklerinin hepsi bulunursa puan, yoksa null.
  /// Başlığın başında > sözcük başında > başlık içinde > alt yazı/anahtar sözcük.
  double? score(List<String> words) => scoreFolded(_t, _s, _k, words, boost);
}

/// [SearchEntry.score]'un katlanmış metinler üzerinde çalışan hâli; arka plan
/// arama işçisi de aynı puanlamayı kullanır. Bölme (split) yapılmaz: "bir
/// sözcüğü w ile başlıyor" = metin w ile başlıyor ya da " w" içeriyor.
double? scoreFolded(String t, String s, String k, List<String> words, double boost) {
  if (words.isEmpty) return null;
  var total = 0.0;
  for (final w in words) {
    double best = 0;
    if (t.startsWith(w)) {
      best = 10;
    } else if (t.contains(' $w') || t.contains('-$w') || t.contains('/$w')) {
      best = 7;
    } else if (w.length >= 4 && t.contains(w)) {
      // Sözcük ortası yalnız uzun sorgularda ("den" → "Neden" gelmesin).
      best = 5;
    } else if (k.startsWith(w) || k.contains(' $w')) {
      best = 4;
    } else if (s.startsWith(w) || s.contains(' $w')) {
      best = 3;
    } else if (w.length >= 4 && (s.contains(w) || k.contains(w))) {
      best = 1.5;
    }
    if (best == 0) return null;
    total += best;
  }
  // Tam eşleşme ve kısa başlıklar biraz önde.
  if (words.length == 1 ? t == words.first : t == words.join(' ')) total += 6;
  return total + boost - t.length / 200;
}

/// Aramada büyük/küçük harf ve aksan farkını kaldırır: "Öğrenci" = "ogrenci",
/// "İ/I/ı" = "i", "é" = "e". Latin dışı yazılar (Arapça, Çince…) olduğu gibi kalır.
String foldSearch(String s) {
  // Hızlı yol: kod birimi kod birimi, düzenli ifade ve geçici dize olmadan.
  // 200.000+ kayıtlık soru bankası dizinlenirken çok kez çağrılır.
  final n = s.length;
  var buf = Uint16List(n + 8);
  var o = 0;
  var space = false; // bekleyen boşluk (art arda boşluklar teke iner)
  for (var i = 0; i < n; i++) {
    final c = s.codeUnitAt(i);
    if (isFoldSpace(c)) {
      if (o > 0) space = true;
      continue;
    }
    final f = foldUnit(c);
    final add = f >= 0 ? 1 : foldUnitString(c).length;
    if (o + add + 1 >= buf.length) buf = Uint16List(buf.length * 2 + add)..setRange(0, o, buf);
    if (space) {
      buf[o++] = 32;
      space = false;
    }
    if (f >= 0) {
      buf[o++] = f;
    } else {
      final m = foldUnitString(c);
      for (var j = 0; j < m.length; j++) {
        buf[o++] = m.codeUnitAt(j);
      }
    }
  }
  return String.fromCharCodes(buf, 0, o);
}

/// Aramada boşluk sayılan karakterler.
bool isFoldSpace(int c) =>
    c == 32 ||
    (c >= 9 && c <= 13) ||
    (c >= 0x80 &&
        (c == 0xA0 ||
            c == 0x85 ||
            c == 0x1680 ||
            (c >= 0x2000 && c <= 0x200A) ||
            c == 0x2028 ||
            c == 0x2029 ||
            c == 0x202F ||
            c == 0x205F ||
            c == 0x3000 ||
            c == 0xFEFF));

final _unitTable = Uint16List(65536); // 0: henüz bakılmadı, 0xFFFF: çok birimli

/// Tek kod biriminin katlanmış hâli; sonuç birden çok birimse -1
/// ([foldUnitString] ile alınır, ör. "ß" → "ss").
int foldUnit(int c) {
  if (c < 128) return c >= 65 && c <= 90 ? c + 32 : c;
  var v = _unitTable[c];
  if (v == 0) {
    final m = foldUnitString(c);
    v = m.length == 1 && m.codeUnitAt(0) != 0 && m.codeUnitAt(0) != 0xFFFF ? m.codeUnitAt(0) : 0xFFFF;
    _unitTable[c] = v;
  }
  return v == 0xFFFF ? -1 : v;
}

String foldUnitString(int c) {
  if (c >= 0xD800 && c <= 0xDFFF) return String.fromCharCode(c); // vekil çift (emoji vb.)
  final ch = String.fromCharCode(c);
  return _fold[ch] ?? ch.toLowerCase();
}

const _fold = {
  'İ': 'i',
  'I': 'i',
  'ı': 'i',
  'Ç': 'c',
  'ç': 'c',
  'Ğ': 'g',
  'ğ': 'g',
  'Ö': 'o',
  'ö': 'o',
  'Ş': 's',
  'ş': 's',
  'Ü': 'u',
  'ü': 'u',
  'Â': 'a',
  'â': 'a',
  'Î': 'i',
  'î': 'i',
  'Û': 'u',
  'û': 'u',
  'Ə': 'e',
  'ə': 'e',
  'á': 'a',
  'à': 'a',
  'ä': 'a',
  'ã': 'a',
  'å': 'a',
  'Á': 'a',
  'À': 'a',
  'Ä': 'a',
  'Ã': 'a',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'É': 'e',
  'È': 'e',
  'Ê': 'e',
  'í': 'i',
  'ì': 'i',
  'ï': 'i',
  'Í': 'i',
  'ó': 'o',
  'ò': 'o',
  'ô': 'o',
  'õ': 'o',
  'Ó': 'o',
  'Ô': 'o',
  'ú': 'u',
  'ù': 'u',
  'Ú': 'u',
  'ñ': 'n',
  'Ñ': 'n',
  'ß': 'ss',
  'ё': 'е',
  'Ё': 'е',
};

/// Sorguyu sözcüklere ayırır (boşluk ve noktalama).
List<String> searchWords(String query) => foldSearch(query).split(RegExp(r'[\s,.;:!?()"]+')).where((w) => w.isNotEmpty).toList();

/// En iyi sonuçlar, puana göre; her türden en çok [perKind] sonuç.
List<SearchEntry> runSearch(Iterable<SearchEntry> entries, String query, {int perKind = 8, int limit = 40}) {
  final words = searchWords(query);
  if (words.isEmpty) return const [];
  final scored = <(SearchEntry, double)>[];
  for (final e in entries) {
    final s = e.score(words);
    if (s != null) scored.add((e, s));
  }
  scored.sort((a, b) => b.$2.compareTo(a.$2));
  final count = <SearchKind, int>{};
  final out = <SearchEntry>[];
  for (final (e, _) in scored) {
    final n = count[e.kind] ?? 0;
    if (n >= perKind) continue;
    count[e.kind] = n + 1;
    out.add(e);
    if (out.length >= limit) break;
  }
  return out;
}
