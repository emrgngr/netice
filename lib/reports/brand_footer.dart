// Uygulamanın ürettiği belgelerin altındaki tanıtım şeridi: Netice logosu,
// kısa slogan, resmî mağaza rozetleri (App Store, Google Play, Microsoft
// Store, Mac App Store) ve indirme sayfasına giden karekod.
//
// Rozetler assets/badges/ altındadır (resmî kaynaktan, değiştirilmeden;
// .github/workflows/magaza-rozetleri.yml ile indirilir). Marka kuralları:
// rozet basılı belgede en az 10 mm yüksekliğinde, çevresinde rozet boyunun
// 1/4'ü kadar boşluk, App Store önce, rozetin rengi/saydamlığı değişmez.
// Google Play PNG'sinin yalnız saydam kenarı kırpılır (rozet aynı kalır).
// Ayarlar: lib/core/doc_badges.dart (Ayarlar > Belgelerdeki mağaza rozetleri).
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../core/doc_badges.dart';
import '../core/legal.dart';
import '../l10n/l10n.dart';

/// Bir mağazanın rozeti: PNG (Google Play) ya da SVG ve en/boy oranı.
class BadgeArt {
  final pw.MemoryImage? png;
  final String? svg;
  final double aspect; // genişlik / yükseklik
  const BadgeArt({this.png, this.svg, required this.aspect});

  pw.Widget build(double h) => png != null
      ? pw.Image(png!, height: h, width: h * aspect, fit: pw.BoxFit.fill)
      : pw.SvgImage(svg: svg!, height: h, width: h * aspect, fit: pw.BoxFit.fill);
}

class BrandAssets {
  final pw.MemoryImage? logo;
  final Map<String, BadgeArt> badges;

  /// Word belgeleri için rozetlerin PNG hâli (Google Play kenarı kırpılmış).
  final Map<String, Uint8List> png;
  const BrandAssets({this.logo, this.badges = const {}, this.png = const {}});

  double aspect(String id) => badges[id]?.aspect ?? 3.0;

  pw.MemoryImage? get googlePlay => badges['google_play']?.png;
  String? get appStoreSvg => badges['app_store']?.svg;

  static BrandAssets? _cached;
  static String? _cachedLang;

  /// Yüklenmiş rozetler (yüklenmediyse boş; şerit yalnız metinle çizilir).
  static BrandAssets get current => _cached ?? const BrandAssets();

  /// Logo ve uygulama dilindeki rozetleri bir kez yükler.
  static Future<BrandAssets> load() async {
    final lang = L10n.code;
    if (_cached != null && _cachedLang == lang) return _cached!;
    Future<Uint8List?> bytes(String path) async {
      try {
        return (await rootBundle.load(path)).buffer.asUint8List();
      } catch (_) {
        return null;
      }
    }

    Future<String?> text(String path) async {
      try {
        return await rootBundle.loadString(path);
      } catch (_) {
        return null;
      }
    }

    final badges = <String, BadgeArt>{};
    final pngs = <String, Uint8List>{};
    // Google Play: resmî PNG'nin saydam kenarı kırpılır; görünen rozet
    // diğerleriyle aynı yükseklikte çizilsin (Google: diğer rozetlerden küçük olmaz).
    final play = await bytes('assets/badges/google_play_$lang.png') ?? await bytes('assets/badges/google_play_en.png');
    if (play != null) {
      final art = _trimmedPng(play);
      if (art != null) {
        badges['google_play'] = art;
        pngs['google_play'] = art.png!.bytes;
      }
    }
    for (final id in const ['app_store', 'mac_app_store', 'microsoft']) {
      final svg = await text('assets/badges/${id}_$lang.svg') ?? await text('assets/badges/${id}_en.svg');
      if (svg == null) continue;
      final vb = RegExp(r'viewBox="\s*[-\d.]+[\s,]+[-\d.]+[\s,]+([\d.]+)[\s,]+([\d.]+)').firstMatch(svg);
      final w = double.tryParse(vb?.group(1) ?? '');
      final h = double.tryParse(vb?.group(2) ?? '');
      badges[id] = BadgeArt(svg: svg, aspect: (w != null && h != null && h > 0) ? w / h : 3.0);
      final png = await bytes('assets/badges/${id}_$lang.png') ?? await bytes('assets/badges/${id}_en.png');
      if (png != null) pngs[id] = png;
    }
    final logo = await bytes('assets/brand/netice_logo_160.png');
    _cached = BrandAssets(logo: logo == null ? null : pw.MemoryImage(logo), badges: badges, png: pngs);
    _cachedLang = lang;
    return _cached!;
  }

  static BadgeArt? _trimmedPng(Uint8List data) {
    try {
      final im = img.decodePng(data);
      if (im == null) return null;
      var x0 = im.width, y0 = im.height, x1 = -1, y1 = -1;
      for (final p in im) {
        if (p.a > 8) {
          if (p.x < x0) x0 = p.x;
          if (p.x > x1) x1 = p.x;
          if (p.y < y0) y0 = p.y;
          if (p.y > y1) y1 = p.y;
        }
      }
      if (x1 < 0) return null;
      final c = img.copyCrop(im, x: x0, y: y0, width: x1 - x0 + 1, height: y1 - y0 + 1);
      return BadgeArt(png: pw.MemoryImage(img.encodePng(c)), aspect: c.width / c.height);
    } catch (_) {
      return null;
    }
  }
}

const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _emerald = PdfColor.fromInt(0xFF10B981);
const _deepEmerald = PdfColor.fromInt(0xFF047857);
const _muted = PdfColor.fromInt(0xFF6B7280);
const _line = PdfColor.fromInt(0xFFE5E7EB);
const _boxBg = PdfColor.fromInt(0xFFF6F8FA);

/// Şeridin yerleşimi: hangi rozetler hangi satırda, karekod var mı, yükseklik.
class _Plan {
  final double h; // rozet yüksekliği (pt)
  final double gap; // rozetler arası ve çevresi boşluk (h/4)
  final List<List<(StoreLink, BadgeArt)>> rows;
  final bool qr;
  final double qrSize;
  final bool slogan;
  final List<String> soon;
  final double pad; // kutu/bant iç boşluğu
  final bool compact; // tek satır: karekod · yazı · rozetler
  const _Plan(this.h, this.gap, this.rows, this.qr, this.qrSize, this.slogan, this.soon, this.pad, {this.compact = false});

  static const sloganH = 9.0;
  static const compactTextH = 24.0; // üç satırlık yazı

  double get badgesH => rows.isEmpty ? 0 : rows.length * h + (rows.length - 1) * gap;
  double get contentH {
    if (compact) {
      var m = badgesH;
      if (qr && qrSize > m) m = qrSize;
      if (slogan && compactTextH > m) m = compactTextH;
      return m;
    }
    final right = (slogan ? sloganH + gap : 0) + badgesH;
    return right > qrSize || !qr ? right : qrSize;
  }

  /// Toplam yükseklik: üstte rozet boşluğu (h/4) + içerik + kutu iç boşluğu.
  // +1 pt: yuvarlama payı (sütun taşarsa pdf paketi rozetleri çizmez).
  double get top => compact ? 2 * PdfPageFormat.mm : gap;
  double get height => top + contentH + pad * 2 + 1;
}

_Plan _plan(DocBadgePrefs p, BrandAssets a, double width) {
  const mm = PdfPageFormat.mm;
  final h = p.heightMm * mm;
  final gap = h / 4;
  final compact = p.compact;
  final pad = p.style == 'line' ? 0.0 : (compact ? 2 * mm : gap);
  final stores = [
    for (final s in p.visibleStores)
      if (a.badges[s.id] != null) (s, a.badges[s.id]!),
  ];
  final soon = [for (final (s, _) in stores) if (!s.live) s.name];
  // Karekod: büyük boyda en az 13 mm; küçük boyda 9 mm (telefon yine okur).
  final qrSize = compact ? (h * 1.5 < 9 * mm ? 9 * mm : h * 1.5) : ((h * 1.3) < 13 * mm ? 13 * mm : h * 1.3);
  final qr = p.qr;
  // Küçük bir pay: kayan nokta yuvarlaması satırı taşırmasın. Küçük boyda
  // yazıya en az 45 mm yer bırakılır.
  final avail = width - pad * 2 - (qr ? qrSize + gap : 0) - (compact && p.slogan ? 45 * mm + 3 * mm : 0) - 2;
  // Satırlara böl (sığmayan rozet alt satıra geçer; rozet hiç küçültülmez).
  final rows = <List<(StoreLink, BadgeArt)>>[];
  var row = <(StoreLink, BadgeArt)>[];
  var used = 0.0;
  for (final e in stores) {
    final w = h * e.$2.aspect;
    final need = row.isEmpty ? w : used + gap + w;
    if (row.isNotEmpty && need > avail) {
      rows.add(row);
      row = [e];
      used = w;
    } else {
      row.add(e);
      used = need;
    }
  }
  if (row.isNotEmpty) rows.add(row);
  if (avail <= 0) rows.clear();
  return _Plan(h, gap, rows, qr, qrSize, p.slogan, soon, pad, compact: compact);
}

/// Belge türüne göre etkin mi (ayar + Pro durumu [DocBadgePrefs.current]'ta).
bool brandStripOn({bool form = false, DocBadgePrefs? prefs}) {
  final p = prefs ?? DocBadgePrefs.current;
  return p.enabled && (form ? p.forms : p.documents);
}

/// Şeridin yüksekliği (sabit yükseklikli alt bilgiler için). [width]: şeridin
/// genişliği (pt); verilmezse A4 sayfada 36 pt kenar boşluğu varsayılır.
double brandStripHeightFor({double? width, DocBadgePrefs? prefs}) {
  final p = prefs ?? DocBadgePrefs.current;
  if (!brandStripOn(prefs: p)) return 0;
  return _plan(p, BrandAssets.current, width ?? PdfPageFormat.a4.width - 72).height;
}

/// Geriye dönük: varsayılan genişlikteki şerit yüksekliği.
double get brandStripHeight => brandStripHeightFor();

/// Logo + "Netice ile hazırlandı" + slogan + mağaza rozetleri + karekod.
/// [ctx] verilirse "yalnız ilk/son sayfa" ayarı uygulanır.
/// [page]/[pages] sayfa bilgisi ctx'ten farklıysa (kitapçık bölümleri) verilir; 0 ise her zaman çizilir.
pw.Widget brandStrip({BrandAssets? assets, bool divider = true, pw.Context? ctx, int? page, int? pages, DocBadgePrefs? prefs}) {
  final p = prefs ?? DocBadgePrefs.current;
  if (!brandStripOn(prefs: p)) return pw.SizedBox();
  final pg = page ?? ctx?.pageNumber ?? 0, n = pages ?? ctx?.pagesCount ?? 0;
  if (pg > 0 && n > 0 && !p.onPage(pg, n)) return pw.SizedBox();
  final a = assets ?? BrandAssets.current;
  return pw.LayoutBuilder(builder: (context, c) {
    final width = (c?.hasBoundedWidth ?? false) ? c!.maxWidth : PdfPageFormat.a4.width - 72;
    return _strip(p, a, _plan(p, a, width), divider: divider);
  });
}

pw.Widget _strip(DocBadgePrefs p, BrandAssets a, _Plan plan, {bool divider = true}) {
  final band = p.style == 'band';
  // Yeşil bantta yazılar beyaz (kural); rozetler kendi siyah çerçeveleriyle kalır.
  final textInk = band ? PdfColors.white : _ink;
  final textMuted = band ? PdfColors.white : _muted;
  final accent = band ? PdfColors.white : _deepEmerald;
  final crossAlign = switch (p.align) {
    'start' => pw.CrossAxisAlignment.start,
    'center' => pw.CrossAxisAlignment.center,
    _ => pw.CrossAxisAlignment.end,
  };
  final mainAlign = switch (p.align) {
    'start' => pw.MainAxisAlignment.start,
    'center' => pw.MainAxisAlignment.center,
    _ => pw.MainAxisAlignment.end,
  };

  pw.Widget badge(StoreLink s, BadgeArt art) => pw.UrlLink(destination: s.url, child: art.build(plan.h));

  final sloganLine = pw.SizedBox(
    height: _Plan.sloganH,
    child: pw.Row(mainAxisAlignment: mainAlign, crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
      if (a.logo != null) ...[
        pw.ClipRRect(horizontalRadius: 2, verticalRadius: 2, child: pw.Image(a.logo!, width: 8.5, height: 8.5)),
        pw.SizedBox(width: 4),
      ],
      pw.Flexible(
        child: pw.UrlLink(
          destination: downloadPageUrl,
          child: pw.RichText(
            maxLines: 1,
            overflow: pw.TextOverflow.clip,
            text: pw.TextSpan(style: pw.TextStyle(fontSize: 6.6, color: textMuted), children: [
              pw.TextSpan(text: tr('Netice ile hazırlandı'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: textInk)),
              const pw.TextSpan(text: '  ·  '),
              pw.TextSpan(text: tr('Optik kâğıtları telefonla okutun, sonuç ve karne saniyeler içinde.')),
              const pw.TextSpan(text: '  '),
              pw.TextSpan(text: tr('Ücretsiz indirin'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: accent)),
              if (plan.soon.isNotEmpty) ...[
                const pw.TextSpan(text: '  ·  '),
                pw.TextSpan(text: tr('Yakında: {0}', [plan.soon.join(', ')]), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: textInk)),
              ],
            ]),
          ),
        ),
      ),
    ]),
  );

  final badgeRows = [
    for (var i = 0; i < plan.rows.length; i++) ...[
      if (i > 0) pw.SizedBox(height: plan.gap),
      pw.Row(mainAxisAlignment: mainAlign, mainAxisSize: pw.MainAxisSize.max, children: [
        for (var j = 0; j < plan.rows[i].length; j++) ...[
          if (j > 0) pw.SizedBox(width: plan.gap),
          badge(plan.rows[i][j].$1, plan.rows[i][j].$2),
        ],
      ]),
    ],
  ];

  final right = pw.Column(mainAxisSize: pw.MainAxisSize.min, crossAxisAlignment: crossAlign, children: [
    if (plan.slogan) ...[sloganLine, pw.SizedBox(height: plan.gap)],
    ...badgeRows,
  ]);

  // Karekod beyaz zeminde (bantta da) okunur kalsın.
  final qr = pw.UrlLink(
    destination: downloadPageUrl,
    child: pw.Container(
      width: plan.qrSize,
      height: plan.qrSize,
      padding: const pw.EdgeInsets.all(1.6),
      decoration: pw.BoxDecoration(color: PdfColors.white, borderRadius: pw.BorderRadius.circular(2)),
      child: pw.BarcodeWidget(barcode: pw.Barcode.qrCode(), data: downloadPageUrl, drawText: false, color: _ink),
    ),
  );

  // Küçük boy: karekod · logo ve iki satır yazı · rozetler, tek satırda.
  final compactText = pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
    if (a.logo != null) ...[
      pw.ClipRRect(horizontalRadius: 2, verticalRadius: 2, child: pw.Image(a.logo!, width: 11, height: 11)),
      pw.SizedBox(width: 4),
    ],
    pw.Expanded(
      child: pw.UrlLink(
        destination: downloadPageUrl,
        child: pw.RichText(
          maxLines: 3,
          overflow: pw.TextOverflow.clip,
          text: pw.TextSpan(style: pw.TextStyle(fontSize: 6.2, color: textMuted, lineSpacing: 0.5), children: [
            pw.TextSpan(text: tr('Netice ile hazırlandı'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: textInk)),
            const pw.TextSpan(text: '  ·  '),
            pw.TextSpan(text: tr('Ücretsiz indirin'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: accent)),
            // "Yakında" bilgisi tanıtım yazısından önce: dar alanda yazı kırpılırsa o kaybolsun.
            if (plan.soon.isNotEmpty) ...[
              const pw.TextSpan(text: '\n'),
              pw.TextSpan(text: tr('Yakında: {0}', [plan.soon.join(', ')]), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: textInk)),
            ],
            const pw.TextSpan(text: '\n'),
            pw.TextSpan(text: tr('Optik kâğıtları telefonla okutun, sonuç ve karne saniyeler içinde.')),
          ]),
        ),
      ),
    ),
  ]);
  final compactBadges = pw.Column(mainAxisSize: pw.MainAxisSize.min, crossAxisAlignment: pw.CrossAxisAlignment.end, children: badgeRows);

  final content = pw.SizedBox(
    height: plan.contentH + 1,
    child: plan.compact
        ? pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
            if (plan.qr) ...[qr, pw.SizedBox(width: 2.5 * PdfPageFormat.mm)],
            if (plan.slogan) pw.Expanded(child: compactText) else pw.Spacer(),
            pw.SizedBox(width: 3 * PdfPageFormat.mm),
            compactBadges,
          ])
        : pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
            if (plan.qr) ...[qr, pw.SizedBox(width: plan.gap)],
            pw.Expanded(child: right),
          ]),
  );

  final decoration = switch (p.style) {
    'box' => pw.BoxDecoration(color: _boxBg, border: pw.Border.all(color: _line, width: 0.6), borderRadius: pw.BorderRadius.circular(6)),
    'band' => pw.BoxDecoration(color: _emerald, borderRadius: pw.BorderRadius.circular(6)),
    _ => null,
  };
  return pw.Container(
    height: plan.height,
    padding: pw.EdgeInsets.only(top: plan.top),
    decoration: divider && p.style == 'line' ? const pw.BoxDecoration(border: pw.Border(top: pw.BorderSide(color: _line, width: 0.5))) : null,
    child: pw.Container(padding: pw.EdgeInsets.all(plan.pad), decoration: decoration, child: content),
  );
}

/// Optik formun alt boşluğuna (köşe işaretleri arasında) sığan rozet şeridi.
/// [width]/[height] pt cinsinden alan; yalnız yayındaki mağazalar; sığmazsa
/// önce karekod, sonra sondaki rozet düşer. Rozet 10 mm'den küçültülmez.
pw.Widget formBadgeStrip({required double width, required double height, DocBadgePrefs? prefs}) {
  _Plan pl0(DocBadgePrefs q) => _plan(q, BrandAssets.current, width);
  // Formda "Yakında" yazısına yer yok: yalnız yayındaki mağazalar.
  var p = (prefs ?? DocBadgePrefs.current).copyWith(slogan: false, style: 'line', align: 'center', upcoming: 'hide');
  if (p.heightMm > 10) p = p.copyWith(size: 'normal');
  final a = BrandAssets.current;
  // Karekod formda rozet boyunda (10 mm) çizilir.
  bool fits(DocBadgePrefs q) {
    final pl = _plan(q, a, width - (q.qr ? height - pl0(q).qrSize : 0));
    return pl.rows.length <= 1 && pl.badgesH <= height;
  }

  // Sığmazsa önce karekod, sonra sondan başlayarak rozetler düşer.
  if (!fits(p)) p = p.copyWith(qr: false);
  for (final s in storeLinks.reversed) {
    if (fits(p)) break;
    p = p.copyWith(stores: {...p.stores}..remove(s.id));
  }
  final plan = _plan(p, a, width - (p.qr ? height - pl0(p).qrSize : 0));
  if (plan.rows.length > 1 || (plan.rows.isEmpty && !plan.qr)) return pw.SizedBox();
  final qrSize = plan.qrSize < height ? plan.qrSize : height;
  return pw.SizedBox(
    width: width,
    height: height,
    child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
      if (plan.qr) ...[
        pw.UrlLink(
          destination: downloadPageUrl,
          child: pw.SizedBox(
              width: qrSize, height: qrSize, child: pw.BarcodeWidget(barcode: pw.Barcode.qrCode(), data: downloadPageUrl, drawText: false, color: _ink)),
        ),
        pw.SizedBox(width: plan.gap),
      ],
      for (var j = 0; j < plan.rows.first.length; j++) ...[
        if (j > 0) pw.SizedBox(width: plan.gap),
        pw.UrlLink(destination: plan.rows.first[j].$1.url, child: plan.rows.first[j].$2.build(plan.h)),
      ],
    ]),
  );
}
