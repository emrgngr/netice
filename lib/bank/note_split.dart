/// Uzun ders notu metnini (ör. 30 sayfalık PDF) okunur bölümlere ayırır.
/// Tek parça devasa bir not hem düzenleyicide yazmayı yavaşlatıyor hem de
/// kütüphanede aradığını bulmayı zorlaştırıyordu.
library;

/// Bu uzunluğa kadar metin tek not olarak kalır.
const noteSplitLimit = 6000;

class NotePart {
  /// Bölümün başlığı (metindeki başlık satırı; bulunamazsa boş).
  final String title;
  final String body;
  const NotePart(this.title, this.body);
}

/// Başlık gibi görünen satır: kısa, nokta / virgülle bitmeyen, en az bir harf.
bool looksLikeHeading(String line) {
  final s = line.trim();
  if (s.length < 3 || s.length > 70) return false;
  if (RegExp(r'[.,;]$').hasMatch(s)) return false;
  if (!RegExp(r'\p{L}', unicode: true).hasMatch(s)) return false;
  // "1. Ünite", "BÖLÜM 2", "Konu: Kuvvet", tamamı büyük harf…
  if (RegExp(r'^(\d+[.)]|[IVX]+[.)]|\d+\.\d+)\s').hasMatch(s)) return true;
  if (RegExp(r'^(ünite|bölüm|konu|kısım|hafta|unit|chapter|section|lesson|week)\b', caseSensitive: false).hasMatch(s)) return true;
  final letters = s.replaceAll(RegExp(r'[^\p{L}]', unicode: true), '');
  return letters.length >= 3 && letters == letters.toUpperCase() && letters != letters.toLowerCase();
}

/// Metni yaklaşık [target] karakterlik bölümlere ayırır; mümkünse başlık
/// satırlarından ya da paragraf aralarından böler. Kısa metin tek parça döner.
List<NotePart> splitNoteText(String text, {int target = 3000, int max = noteSplitLimit}) {
  final clean = text.replaceAll('\r\n', '\n').trim();
  if (clean.length <= max) return [NotePart('', clean)];
  final paras = clean.split(RegExp(r'\n\s*\n'));
  // Paragraf boşluğu az olan PDF metinlerinde satır satır çalışılır.
  final units = paras.length >= 4 ? paras : clean.split('\n');
  final joiner = paras.length >= 4 ? '\n\n' : '\n';
  final parts = <NotePart>[];
  var buf = StringBuffer();
  var title = '';

  void flush() {
    final b = buf.toString().trim();
    if (b.isNotEmpty) parts.add(NotePart(title, b));
    buf = StringBuffer();
    title = '';
  }

  for (final raw in units) {
    final u = raw.trim();
    if (u.isEmpty) continue;
    final first = u.split('\n').first;
    final heading = looksLikeHeading(first);
    final len = buf.length;
    if (len > 0 && ((heading && len >= target ~/ 3) || len + u.length > max || (len >= target && u.length > 200))) {
      flush();
    }
    if (buf.isEmpty && title.isEmpty && heading && !first.trim().endsWith('?')) title = first.trim();
    // Tek başına çok uzun paragraf: cümle sonlarından parçala.
    if (u.length > max) {
      var rest = u;
      while (rest.length > max) {
        var cut = rest.lastIndexOf(RegExp(r'[.!?]\s'), target);
        if (cut < target ~/ 2) cut = rest.lastIndexOf(' ', target);
        if (cut <= 0) cut = target;
        buf.write(rest.substring(0, cut + 1).trim());
        flush();
        rest = rest.substring(cut + 1).trim();
      }
      buf.write(rest);
      continue;
    }
    if (buf.isNotEmpty) buf.write(joiner);
    buf.write(u);
  }
  flush();
  return parts;
}

/// Bölümün ilk satırlarındaki başlık (belge başlığı, tarih gibi satırlardan
/// sonra gelen "1. Hafta: …" gibi). Bulunamazsa boş.
String partHeading(String body) {
  for (final l in body.split('\n').take(8)) {
    final s = l.trim();
    if (s.isNotEmpty && !s.endsWith('?') && looksLikeHeading(s) && RegExp(r'^(\d+[.)]|\d+\.\d+|[IVX]+[.)])\s|^(ünite|bölüm|konu|kısım|hafta|unit|chapter|section|lesson|week)\b', caseSensitive: false).hasMatch(s)) {
      return s;
    }
  }
  return '';
}
