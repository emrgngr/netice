/// Notun bölümleri: metindeki başlıklar ve belgedeki sayfa karşılıkları.
/// Kullanıcı her belgeyi (PDF, Word, Excel, yazılı not…) bölüm bölüm
/// açabilsin, bölüme dokununca o bölümün olduğu yere gidilsin diye.
library;

import 'note_split.dart';

/// Metindeki bir başlık ve metin içindeki yeri.
class NoteHeading {
  final String title;

  /// Başlığın metindeki başlangıç konumu (karakter).
  final int offset;

  /// Alt başlık mı (ör. "5.3")?
  final bool sub;
  const NoteHeading(this.title, this.offset, {this.sub = false});
}

final _numbered = RegExp(r'^(\d+)(?:\.(\d+))?[.)]?\s');

/// Metnin başlıkları, sırasıyla. Numaralı başlıklar sıra izlemeli (1, 2, 3…;
/// 5.1, 5.2…): böylece içerideki numaralı maddeler ve sorular ("1. Aşağıdaki…")
/// başlık sanılmaz.
List<NoteHeading> noteOutline(String body) {
  final out = <NoteHeading>[];
  var top = 0, sub = 0;
  var offset = 0;
  for (final line in body.split('\n')) {
    final start = offset;
    offset += line.length + 1;
    final s = line.trim();
    // Tablo satırları (" | " ile ayrılmış hücreler) başlık değildir.
    if (s.isEmpty || s.endsWith('?') || s.endsWith(':') || s.contains(' | ') || !looksLikeHeading(s)) continue;
    final m = _numbered.firstMatch('$s ');
    if (m != null) {
      final a = int.parse(m.group(1)!);
      final b = m.group(2) == null ? null : int.parse(m.group(2)!);
      // Yıl, kanun numarası gibi büyük sayılar başlık değildir.
      if (a > 99 || (b != null && b > 99)) continue;
      if (b == null) {
        if (top != 0 && a != top + 1) continue;
        if (top == 0 && a > 20) continue;
        top = a;
        sub = 0;
        out.add(NoteHeading(s, start + line.indexOf(s)));
      } else {
        if (a != top || b != sub + 1) continue;
        sub = b;
        out.add(NoteHeading(s, start + line.indexOf(s), sub: true));
      }
      continue;
    }
    // Numarasız başlık: anahtar kelimeli ya da tamamı büyük harf.
    out.add(NoteHeading(s, start + line.indexOf(s)));
  }
  return out;
}

/// Karşılaştırma için sade metin: küçük harf, yalnız harf ve rakam.
String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');

/// Belgenin sayfa metinlerinde arama için hazırlanmış hâli.
class PageIndex {
  final String _all;
  final List<int> _starts;
  final int pageCount;

  PageIndex._(this._all, this._starts, this.pageCount);

  factory PageIndex(List<String> pages) {
    final b = StringBuffer();
    final starts = <int>[];
    for (final p in pages) {
      starts.add(b.length);
      b.write(_norm(p));
    }
    return PageIndex._(b.toString(), starts, pages.length);
  }

  bool get hasText => _all.length > 20;

  int _pageAt(int pos) {
    var p = 0;
    for (var i = 0; i < _starts.length; i++) {
      if (_starts[i] <= pos) p = i;
    }
    return p;
  }

  /// [text] içindeki ilk eşleşmenin yeri (sade metinde). Önce uzun, sonra
  /// kısa parçalarla dener.
  int _find(String text, {int from = 0, bool last = false}) {
    final n = _norm(text);
    if (n.length < 6) return -1;
    for (final len in [80, 40, 20]) {
      if (n.length < len && len != 20) continue;
      final piece = last ? n.substring((n.length - len).clamp(0, n.length)) : n.substring(0, len.clamp(0, n.length));
      final i = _all.indexOf(piece, from);
      if (i >= 0) return last ? i + piece.length - 1 : i;
    }
    return -1;
  }

  /// [body] metninin belgede kapladığı sayfalar (0'dan, ikisi de dahil).
  /// Bulunamazsa null.
  (int, int)? rangeOf(String body) {
    if (!hasText) return null;
    final a = _find(body);
    if (a < 0) return null;
    final b = _find(body, from: a, last: true);
    final pa = _pageAt(a);
    final pb = b < 0 ? pa : _pageAt(b);
    return (pa, pb < pa ? pa : pb);
  }

  /// [heading] başlığının bulunduğu sayfa; [from] sayfasından itibaren aranır.
  int? pageOf(String heading, {int from = 0}) {
    if (!hasText) return null;
    final start = from < _starts.length ? _starts[from] : 0;
    final i = _find(heading, from: start);
    return i < 0 ? null : _pageAt(i);
  }
}

/// Notun bir bölümü: başlığı ve metni (başlık dahil).
class NoteSection {
  final String title;
  final String body;

  /// Metindeki başlangıç konumu (karakter).
  final int offset;

  /// Bu bölümün [noteOutline] listesindeki ilk başlığının sırası.
  final int heading;
  const NoteSection(this.title, this.body, this.offset, this.heading);
}

/// Notu bölümlerine ayırır (bölüm bölüm okuma ve bölümden sunum için).
/// Üst düzey başlıklardan bölünür; alt başlıklar bölümün içinde kalır.
/// Yalnız başlıktan oluşan çok kısa bölüm ("BİRİNCİ KISIM") sonrakiyle
/// birleşir. Başlıktan önceki giriş yazısı ilk bölüme katılır. İkiden az
/// bölüm çıkarsa boş liste döner.
List<NoteSection> noteSections(String body, [List<NoteHeading>? outline]) {
  final heads = outline ?? noteOutline(body);
  final top = heads.any((h) => !h.sub) ? [for (final (i, h) in heads.indexed) if (!h.sub) (i, h)] : [for (final (i, h) in heads.indexed) (i, h)];
  if (top.length < 2) return const [];
  final out = <NoteSection>[];
  String? pendTitle;
  int? pendOffset, pendHeading;
  for (var k = 0; k < top.length; k++) {
    final (hi, h) = top[k];
    final start = k == 0 ? 0 : h.offset;
    final end = k + 1 < top.length ? top[k + 1].$2.offset : body.length;
    final title = pendTitle == null ? h.title : '$pendTitle · ${h.title}';
    final offset = pendOffset ?? start;
    final heading = pendHeading ?? hi;
    // Başlıktan sonra neredeyse yazı yoksa sonraki bölümle birleşir.
    final rest = body.substring((h.offset + h.title.length).clamp(0, end), end).trim();
    if (rest.length < 120 && k + 1 < top.length) {
      pendTitle = title;
      pendOffset = offset;
      pendHeading = heading;
      continue;
    }
    out.add(NoteSection(title, body.substring(offset, end).trim(), offset, heading));
    pendTitle = null;
    pendOffset = null;
    pendHeading = null;
  }
  return out.length < 2 ? const [] : out;
}
