// Ders notunun kaynakçası: kaynaklar ve atıf biçimleri (APA, MLA, Chicago…).
// Notta metin içi atıf [1], [2] biçimindedir; kaynakça seçilen biçimle yazılır.

import '../l10n/l10n.dart';

/// Kaynak türü.
enum RefKind {
  web,
  book,
  article,
  material,
  other;

  String get label => switch (this) {
        RefKind.web => tr('İnternet sayfası'),
        RefKind.book => tr('Kitap'),
        RefKind.article => tr('Makale / dergi'),
        RefKind.material => tr('Kendi materyalim'),
        RefKind.other => tr('Diğer'),
      };
}

/// Notun bir kaynağı.
class NoteRef {
  /// Yazar(lar), serbest yazım: "Yılmaz, A.; Smith, J." ya da kurum adı.
  final String authors;
  final String title;

  /// Site, yayınevi ya da dergi adı.
  final String publisher;
  final String year;
  final String url;

  /// Erişim tarihi (internet kaynaklarında).
  final DateTime? accessed;
  final RefKind kind;

  const NoteRef({this.authors = '', this.title = '', this.publisher = '', this.year = '', this.url = '', this.accessed, this.kind = RefKind.web});

  bool get isEmpty => title.trim().isEmpty && url.trim().isEmpty;

  NoteRef copyWith({String? authors, String? title, String? publisher, String? year, String? url, DateTime? accessed, RefKind? kind}) => NoteRef(
        authors: authors ?? this.authors,
        title: title ?? this.title,
        publisher: publisher ?? this.publisher,
        year: year ?? this.year,
        url: url ?? this.url,
        accessed: accessed ?? this.accessed,
        kind: kind ?? this.kind,
      );

  Map<String, dynamic> toJson() => {
        if (authors.isNotEmpty) 'authors': authors,
        if (title.isNotEmpty) 'title': title,
        if (publisher.isNotEmpty) 'publisher': publisher,
        if (year.isNotEmpty) 'year': year,
        if (url.isNotEmpty) 'url': url,
        if (accessed != null) 'accessed': accessed!.toIso8601String().substring(0, 10),
        'kind': kind.name,
      };

  factory NoteRef.fromJson(Map<String, dynamic> j) => NoteRef(
        authors: j['authors'] as String? ?? '',
        title: j['title'] as String? ?? '',
        publisher: j['publisher'] as String? ?? '',
        year: j['year'] as String? ?? '',
        url: j['url'] as String? ?? '',
        accessed: DateTime.tryParse(j['accessed'] as String? ?? ''),
        kind: RefKind.values.asNameMap()[j['kind']] ?? RefKind.web,
      );

  /// Adresin alan adı (site adı bilinmiyorsa yayıncı yerine).
  String get host {
    final u = Uri.tryParse(url.trim());
    final h = u?.host ?? '';
    return h.startsWith('www.') ? h.substring(4) : h;
  }
}

/// Atıf / kaynakça biçimleri. Dünyadaki yaygın biçimlerin hepsi.
enum CitationStyle {
  apa,
  mla,
  chicago,
  harvard,
  ieee,
  vancouver,
  isnad,
  iso690,
  din1505,
  gost,
  abnt,
  simple;

  String get label => switch (this) {
        CitationStyle.apa => 'APA 7',
        CitationStyle.mla => 'MLA 9',
        CitationStyle.chicago => 'Chicago',
        CitationStyle.harvard => 'Harvard',
        CitationStyle.ieee => 'IEEE',
        CitationStyle.vancouver => 'Vancouver',
        CitationStyle.isnad => 'İSNAD 2',
        CitationStyle.iso690 => 'ISO 690',
        CitationStyle.din1505 => 'DIN 1505',
        CitationStyle.gost => 'ГОСТ Р 7.0.5',
        CitationStyle.abnt => 'ABNT NBR 6023',
        CitationStyle.simple => tr('Sade liste'),
      };

  String get hint => switch (this) {
        CitationStyle.apa => tr('Sosyal bilimler, eğitim, psikoloji'),
        CitationStyle.mla => tr('Dil, edebiyat, sanat'),
        CitationStyle.chicago => tr('Tarih, sanat, yayıncılık'),
        CitationStyle.harvard => tr('İngiltere ve Avustralya üniversiteleri'),
        CitationStyle.ieee => tr('Mühendislik, bilgisayar'),
        CitationStyle.vancouver => tr('Tıp ve sağlık'),
        CitationStyle.isnad => tr('Türkiye: ilahiyat, sosyal bilimler'),
        CitationStyle.iso690 => tr('Uluslararası standart'),
        CitationStyle.din1505 => tr('Almanya'),
        CitationStyle.gost => tr('Rusya ve BDT ülkeleri'),
        CitationStyle.abnt => tr('Brezilya'),
        CitationStyle.simple => tr('Başlık ve adres'),
      };

  /// Arayüz diline göre önerilen biçim.
  static CitationStyle forLanguage(String code) => switch (code) {
        'tr' || 'az' => CitationStyle.apa,
        'de' => CitationStyle.din1505,
        'ru' => CitationStyle.gost,
        'pt' => CitationStyle.abnt,
        'it' || 'fr' || 'es' => CitationStyle.iso690,
        _ => CitationStyle.apa,
      };
}

String _date(DateTime? d) => d == null ? '' : L10n.date(d);

String _end(String s) {
  final t = s.trim();
  if (t.isEmpty) return '';
  return RegExp(r'[.!?]$').hasMatch(t) ? t : '$t.';
}

/// Kaynakçadaki bir satır (numarası [n], 1'den).
String formatRef(NoteRef r, CitationStyle s, int n) {
  final a = r.authors.trim();
  final t = r.title.trim().isNotEmpty ? r.title.trim() : r.host;
  final p = r.publisher.trim().isNotEmpty ? r.publisher.trim() : (r.kind == RefKind.web ? r.host : '');
  final y = r.year.trim();
  final u = r.url.trim();
  final acc = _date(r.accessed);
  final web = u.isNotEmpty;
  final noYear = tr('t.y.');
  String join(List<String> parts) => parts.where((x) => x.trim().isNotEmpty).join(' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  switch (s) {
    case CitationStyle.apa:
      return a.isNotEmpty
          ? join([_end(a), '(${y.isEmpty ? noYear : y}).', _end(t), if (p.isNotEmpty && p != a) _end(p), u])
          : join([_end(t), '(${y.isEmpty ? noYear : y}).', if (p.isNotEmpty) _end(p), u]);
    case CitationStyle.mla:
      return join([if (a.isNotEmpty) _end(a), '"${_end(t)}"', if (p.isNotEmpty) '$p,', if (y.isNotEmpty) '$y,', if (web) '$u.', if (acc.isNotEmpty) tr('Erişim {0}.', [acc])])
          .replaceAll(RegExp(r',$'), '.');
    case CitationStyle.chicago:
      return join([if (a.isNotEmpty) _end(a), '"${_end(t)}"', if (p.isNotEmpty) _end(p), if (y.isNotEmpty) _end(y), if (acc.isNotEmpty) tr('Erişim {0}.', [acc]), if (web) '$u.']);
    case CitationStyle.harvard:
      return join([
        if (a.isNotEmpty) a,
        '(${y.isEmpty ? noYear : y})',
        _end(t),
        if (p.isNotEmpty) _end(p),
        if (web) tr('Erişim adresi: {0}', [u]),
        if (acc.isNotEmpty) '(${tr('Erişim: {0}', [acc])}).',
      ]);
    case CitationStyle.ieee:
      return join(['[$n]', if (a.isNotEmpty) '$a,', '"$t,"', if (p.isNotEmpty) '$p,', if (y.isNotEmpty) '$y.', if (web) '[Online]. ${tr('Erişim adresi: {0}', [u])}', if (acc.isNotEmpty) '(${tr('Erişim: {0}', [acc])}).']);
    case CitationStyle.vancouver:
      return join(['$n.', if (a.isNotEmpty) _end(a), '$t${web ? ' [Internet]' : ''}.', if (p.isNotEmpty) '$p;', if (y.isNotEmpty) y, if (acc.isNotEmpty) '[${tr('Erişim: {0}', [acc])}].', if (web) tr('Erişim adresi: {0}', [u])]);
    case CitationStyle.isnad:
      return join([if (a.isNotEmpty) '$a,', '"$t",', if (p.isNotEmpty) p, if (y.isNotEmpty) '($y),', if (web) u, if (acc.isNotEmpty) '(${tr('Erişim {0}', [acc])}).']);
    case CitationStyle.iso690:
      return join([if (a.isNotEmpty) _end(a.toUpperCase()), '$t${web ? ' [online]' : ''}.', if (p.isNotEmpty) '$p,', if (y.isNotEmpty) '$y.', if (acc.isNotEmpty) '[${tr('Erişim: {0}', [acc])}].', if (web) tr('Erişim adresi: {0}', [u])]);
    case CitationStyle.din1505:
      return join([if (a.isNotEmpty) '$a:', _end(t), if (p.isNotEmpty) '$p,', if (y.isNotEmpty) y, if (web) '– URL: $u', if (acc.isNotEmpty) '(${tr('Erişim: {0}', [acc])})']);
    case CitationStyle.gost:
      return join(['$n.', if (a.isNotEmpty) _end(a), '$t${web ? ' [Электронный ресурс]' : ''}.', if (p.isNotEmpty) '– $p,', if (y.isNotEmpty) '$y.', if (web) '– URL: $u', if (acc.isNotEmpty) '(${tr('Erişim: {0}', [acc])}).']);
    case CitationStyle.abnt:
      return join([if (a.isNotEmpty) _end(a.toUpperCase()), _end(t), if (p.isNotEmpty) '$p,', if (y.isNotEmpty) '$y.', if (web) 'Disponível em: $u.', if (acc.isNotEmpty) 'Acesso em: $acc.']);
    case CitationStyle.simple:
      return join([t, if (p.isNotEmpty && p != t) '— $p', if (y.isNotEmpty) '($y)', if (web) '— $u']);
  }
}

/// Kaynakça satırları: numaralı biçimlerde (IEEE, Vancouver, ГОСТ) numara satırdadır,
/// diğerlerinde metindeki [n] ile eşleşsin diye başa "[n]" konur.
List<String> bibliography(List<NoteRef> refs, CitationStyle s) {
  final numbered = s == CitationStyle.ieee || s == CitationStyle.vancouver || s == CitationStyle.gost;
  return [
    for (final (i, r) in refs.indexed)
      if (!r.isEmpty) numbered ? formatRef(r, s, i + 1) : '[${i + 1}] ${formatRef(r, s, i + 1)}',
  ];
}

/// Telif satırı: "© 2026 Ad Soyad".
String copyrightLine(String author, [DateTime? now]) => author.trim().isEmpty ? '' : '© ${(now ?? DateTime.now()).year} ${author.trim()}';
