/// PDF çıktısı: sınav, konu, test, hap bilgi ve sonuçları yazdırılabilir,
/// paylaşılabilir PDF belgesine çevirir. Tamamen cihazda çalışır.
///
/// Belge ayrı bir iş parçacığında (isolate) üretilir: yüzlerce sayfalık
/// "sınavın tamamı" çıktısında da arayüz donmaz.
library;

import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
// ignore: implementation_imports
import 'package:pdf/src/pdf/font/arabic.dart' as arabic_text;
import 'package:pdf/widgets.dart' as pw;

import '../l10n/l10n.dart';
import 'dayanak.dart';
import 'flavor.dart';
import 'lesson.dart';
import 'models.dart';
import 'pdf_kota.dart' show SinavMagaza;
import '../ui/brand_mark.dart';

/// Belgeye hangi bölümlerin gireceği.
class PdfOptions {
  bool lesson; // ayrıntılı konu anlatımı
  bool summary; // kısa özet
  bool mustKnow; // "Sınavda çıkar"
  bool haps;
  bool questions;

  /// Konu başına (ya da testte toplam) soru sayısı; 0 = tümü.
  int questionLimit;
  bool answerKey; // sonda cevap anahtarı
  bool explanations; // sonda çözümler ve dayanak
  bool hapsHideBack; // hap kartlarında cevap gizli (kendini sına)

  PdfOptions({
    this.lesson = true,
    this.summary = false,
    this.mustKnow = true,
    this.haps = true,
    this.questions = true,
    this.questionLimit = 20,
    this.answerKey = true,
    this.explanations = true,
    this.hapsHideBack = false,
  });
}

/// Bir konunun PDF'e girecek hâli (anlatım önceden yüklenir).
class PdfTopic {
  final Topic topic;
  final String subject;
  final Lesson? lesson;
  const PdfTopic(this.topic, this.subject, this.lesson);
}

/// Neyin PDF'i: konu(lar), hap listesi ya da soru listesi (test, deneme, sonuç).
class PdfRequest {
  final String title;
  final String subtitle;

  /// Dosya adı (uzantısız).
  final String fileName;
  final List<PdfTopic> topics;
  final List<Hap> haps;
  final List<Question> questions;

  /// Çözülmüş testte kullanıcının cevapları (sonuç çıktısı).
  final List<int?>? answers;

  /// Serbest belge gövdesi (tutanak, kontrol listesi, vaka rehberi, resmî
  /// metin…): başlık, paragraf, madde listesi, tablo ve kutular.
  final List<LessonBlock> blocks;

  const PdfRequest({
    required this.title,
    this.subtitle = '',
    required this.fileName,
    this.topics = const [],
    this.haps = const [],
    this.questions = const [],
    this.answers,
    this.blocks = const [],
  });

  bool get isTopics => topics.isNotEmpty;
}

/// Arayüz dilindeki sabit metinler (isolate'te tr() çalışmaz, önceden çevrilir).
/// Yeni anahtar eklenirse tool/l10n/ek.json'a da eklenir (çeviri toplayıcısı için).
class _Words {
  final Map<String, String> m;
  _Words(this.m);
  String operator [](String k) => _x(m[k] ?? k);

  static _Words now() => _Words({
        for (final k in const [
          'Konu anlatımı', 'Kısa özet', 'SINAVDA ÇIKAR', 'Hap bilgiler', 'Sorular', 'Cevap anahtarı', 'Çözümler',
          'Doğru cevap', 'Senin cevabın', 'Boş', 'Dayanak', 'Örnek', 'Çözüm', 'Dikkat', 'Bilgi', 'Aklında olsun',
        ])
          k: tr(k),
        'made': tr('Netice Sınav ile hazırlandı'),
        'Konular': tr('Konular'),
        'indir': AppFlavor.kolluk ? tr("Netice Kolluk'u indir") : tr('Netice Sınav\'ı indir'),
        'yakinda': tr('Mağazalarda çok yakında'),
        'cihaz': tr('Telefon, tablet, Windows ve Mac'),
      });
}

/// Yazı tipleri: Latin için Plus Jakarta Sans; Kiril, Yunan, matematik
/// sembolleri, Arapça, Çince, Japonca, Korece ve Hintçe için yedekler.
class _FontBytes {
  final Map<String, ByteData> m;
  _FontBytes(this.m);

  static _FontBytes? _cache;
  static Future<_FontBytes> load() async {
    if (_cache != null) return _cache!;
    const files = {
      'reg': 'assets/fonts/PlusJakartaSans_400Regular.ttf',
      'bold': 'assets/fonts/PlusJakartaSans_700Bold.ttf',
      'noto': 'assets/pdf_fonts/NotoSans-Regular.ttf',
      'notoB': 'assets/pdf_fonts/NotoSans-Bold.ttf',
      'dejavu': 'assets/fonts/DejaVuSans.ttf',
      'ar': 'assets/pdf_fonts/NotoSansArabic-Regular.ttf',
      'arB': 'assets/pdf_fonts/NotoSansArabic-Bold.ttf',
      'sc': 'assets/pdf_fonts/NotoSansSC-Regular.ttf',
      'jp': 'assets/pdf_fonts/NotoSansJP-Regular.ttf',
      'kr': 'assets/pdf_fonts/NotoSansKR-Regular.ttf',
      'deva': 'assets/pdf_fonts/NotoSansDevanagari-Regular.ttf',
    };
    final m = <String, ByteData>{};
    for (final e in files.entries) {
      m[e.key] = await rootBundle.load(e.value);
    }
    return _cache = _FontBytes(m);
  }

  pw.ThemeData theme(String lang) {
    pw.Font f(String k) => pw.Font.ttf(m[k]!);
    final noto = f('noto'), dejavu = f('dejavu'), ar = f('ar');
    final cjk = switch (lang) {
      'ja' => [f('jp'), f('sc'), f('kr')],
      'ko' => [f('kr'), f('sc'), f('jp')],
      _ => [f('sc'), f('jp'), f('kr')],
    };
    return pw.ThemeData.withFont(
      base: f('reg'),
      bold: f('bold'),
      italic: f('reg'),
      boldItalic: f('bold'),
      fontFallback: [noto, dejavu, ar, ...cjk, f('deva')],
    );
  }
}

/// Konuların anlatımlarını yükleyip PDF'e hazırlar.
Future<List<PdfTopic>> pdfTopics(Iterable<(Topic, String)> topics, {bool withLesson = true}) async => [
      for (final (t, s) in topics) PdfTopic(t, s, withLesson ? await Lesson.load(t.id) : null),
    ];

/// Alt bilgideki resmî mağaza rozetleri ve uygulama simgesi (arayüz dilinde).
class _Rozetler {
  final Map<String, Uint8List> png;
  final Uint8List? logo;
  const _Rozetler(this.png, this.logo);

  static final _cache = <String, _Rozetler>{};
  static Future<_Rozetler> load(String lang) async {
    if (_cache[lang] != null) return _cache[lang]!;
    Future<Uint8List?> b(String path) async {
      try {
        return (await rootBundle.load(path)).buffer.asUint8List();
      } catch (_) {
        return null;
      }
    }

    final png = <String, Uint8List>{};
    for (final m in SinavMagaza.hepsi) {
      final x = await b('assets/badges/${m.id}_$lang.png') ?? await b('assets/badges/${m.id}_en.png');
      if (x != null) png[m.id] = x;
    }
    return _cache[lang] = _Rozetler(png, await b(AppFlavor.kolluk ? 'assets/brand/kolluk_simge_pdf.png' : 'assets/brand/sinav_simge_pdf.png'));
  }
}

/// PDF'i üretir (bayt dizisi).
Future<Uint8List> buildStudyPdf(PdfRequest req, PdfOptions opt) async {
  final fonts = await _FontBytes.load();
  final rozet = await _Rozetler.load(L10n.code);
  final words = _Words.now();
  final lang = L10n.code;
  final sources = <String, String>{
    for (final q in _allQuestions(req, opt))
      q.id: ?sourceOf(q),
  };
  final date = DateTime.now();
  Future<Uint8List> run() => _build(req, opt, fonts, words, lang, sources, date, rozet);
  if (kIsWeb) return run();
  return Isolate.run(run, debugName: 'pdf');
}

List<Question> _allQuestions(PdfRequest req, PdfOptions opt) {
  if (!req.isTopics) return req.questions;
  if (!opt.questions) return const [];
  return [for (final t in req.topics) ..._limit(t.topic.questions, opt.questionLimit)];
}

List<T> _limit<T>(List<T> l, int n) => n <= 0 || l.length <= n ? l : l.sublist(0, n);

// Renkler (basılı belge her zaman açık zemin: Zümrüt Saray gündüz paleti).
const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _sub = PdfColor.fromInt(0xFF55606F);
const _line = PdfColor.fromInt(0xFFE9E3D4);
const _em = PdfColor.fromInt(0xFF047857);
const _emDark = PdfColor.fromInt(0xFF062C22);
const _emSoft = PdfColor.fromInt(0xFFE3F3EC);
const _gold = PdfColor.fromInt(0xFF9A6B17);
const _goldSoft = PdfColor.fromInt(0xFFF7EED8);
const _bad = PdfColor.fromInt(0xFFDC2626);
const _warnSoft = PdfColor.fromInt(0xFFFDF3E2);
const _blueSoft = PdfColor.fromInt(0xFFEAF1FB);
const _white = PdfColors.white;

// Uygulamaya göre marka: Netice Kolluk belgeleri lacivert-altın kapaklı.
const _kolluk = AppFlavor.kolluk;
const _brandWord = _kolluk ? 'Kolluk' : 'Sınav';
const _brandUpper = _kolluk ? 'KOLLUK' : 'SINAV';
const _coverA = _kolluk ? PdfColor.fromInt(0xFF1B2B52) : PdfColor.fromInt(0xFF0F6B52);
const _coverB = _kolluk ? PdfColor.fromInt(0xFF0A1430) : _emDark;
const _accent = _kolluk ? PdfColor.fromInt(0xFF1B2B52) : _em;

Future<Uint8List> _build(PdfRequest req, PdfOptions opt, _FontBytes fonts, _Words w, String lang,
    Map<String, String> sources, DateTime date, _Rozetler rozet) async {
  final doc = pw.Document(title: req.title, author: AppFlavor.name, creator: AppFlavor.name, subject: req.subtitle);
  final theme = fonts.theme(lang);
  // Görseller belgeye bir kez gömülür, her sayfada yeniden kullanılır.
  final rozetler = <(SinavMagaza, pw.MemoryImage)>[
    for (final m in SinavMagaza.hepsi)
      if (rozet.png[m.id] != null) (m, pw.MemoryImage(rozet.png[m.id]!)),
  ];
  final logo = rozet.logo == null ? null : pw.MemoryImage(rozet.logo!);
  final dateText = '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';

  // Sonda cevap anahtarı/çözümler için numaralanmış sorular.
  final numbered = <Question>[];
  final body = <pw.Widget>[];

  body.add(_cover(req, w, dateText));

  // Birden çok konuda kapak altında içindekiler listesi.
  if (req.topics.length > 1 && req.topics.length <= 400) {
    body.add(_h2('${w['Konular']} (${req.topics.length})'));
    body.add(_bullets([for (final t in req.topics) t.subject.isEmpty ? t.topic.title : '${t.topic.title} · *${t.subject}*'], numbered: true));
    body.add(pw.NewPage());
  }

  if (req.blocks.isNotEmpty) body.addAll(_lessonBlocks(req.blocks, w));

  if (req.isTopics) {
    for (var ti = 0; ti < req.topics.length; ti++) {
      final pt = req.topics[ti];
      final t = pt.topic;
      if (ti > 0) body.add(pw.NewPage());
      // Tek konuda başlık zaten kapakta; yalnız dayanak satırı kalır.
      if (req.topics.length > 1) {
        body.add(_topicHeader(t.title, pt.subject, t.source));
      } else if (t.source?.trim().isNotEmpty ?? false) {
        body.add(pw.Text(_x(t.source!), style: const pw.TextStyle(color: _sub, fontSize: 9.5)));
      }
      final lesson = pt.lesson;
      if (opt.lesson && lesson != null) {
        body.add(_h2(w['Konu anlatımı']));
        body.addAll(_lessonBlocks(lesson.blocks, w));
      }
      if (opt.summary || (opt.lesson && lesson == null)) {
        if (t.summary.isNotEmpty) body.add(_h2(w['Kısa özet']));
        for (final p in t.summary) {
          body.add(_h3(p.heading));
          body.add(_para(p.body));
        }
      }
      if (opt.mustKnow && t.mustKnow.isNotEmpty) body.add(_mustKnow(t.mustKnow, w));
      if (opt.haps && t.haps.isNotEmpty) {
        body.add(_h2('${w['Hap bilgiler']} (${t.haps.length})'));
        body.add(_hapTable(t.haps, w, opt.hapsHideBack));
      }
      if (opt.questions) {
        final qs = _limit(t.questions, opt.questionLimit);
        if (qs.isNotEmpty) {
          body.add(_h2('${w['Sorular']} (${qs.length})'));
          for (final q in qs) {
            numbered.add(q);
            body.add(_question(numbered.length, q, null, w));
          }
        }
      }
    }
  } else {
    if (req.haps.isNotEmpty) {
      body.add(_h2('${w['Hap bilgiler']} (${req.haps.length})'));
      body.add(_hapTable(req.haps, w, opt.hapsHideBack));
    }
    if (req.questions.isNotEmpty) {
      body.add(_h2('${w['Sorular']} (${req.questions.length})'));
      for (var i = 0; i < req.questions.length; i++) {
        numbered.add(req.questions[i]);
        body.add(_question(i + 1, req.questions[i], req.answers?[i], w, showAnswer: req.answers != null));
      }
    }
  }

  if (numbered.isNotEmpty && (opt.answerKey || opt.explanations)) {
    body.add(pw.NewPage());
    if (opt.answerKey) {
      body.add(_h2(w['Cevap anahtarı']));
      body.add(_answerKey(numbered, req.answers));
    }
    if (opt.explanations) {
      body.add(_h2(w['Çözümler']));
      for (var i = 0; i < numbered.length; i++) {
        body.add(_solution(i + 1, numbered[i], sources[numbered[i].id], w));
      }
    }
  }

  doc.addPage(pw.MultiPage(
    maxPages: 5000,
    pageTheme: pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(42, 40, 42, 36),
      theme: theme,
      // İçerik (sorular, anlatımlar) Türkçe ya da Latin yazılı: belge soldan sağa;
      // Arapça arayüzde de yalnız başlık sözcükleri Arapça olur.
      textDirection: pw.TextDirection.ltr,
    ),
    header: (ctx) => ctx.pageNumber == 1
        ? pw.SizedBox()
        : pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 12),
            padding: const pw.EdgeInsets.only(bottom: 5),
            decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: _gold, width: .8))),
            child: pw.Row(children: [
              pw.Text('Netice$kBrandMark $_brandWord', style: pw.TextStyle(color: _accent, fontWeight: pw.FontWeight.bold, fontSize: 9)),
              pw.SizedBox(width: 8),
              pw.Expanded(
                child: pw.Text(_x(req.title), maxLines: 1, overflow: pw.TextOverflow.clip, textAlign: pw.TextAlign.right,
                    style: const pw.TextStyle(color: _sub, fontSize: 9)),
              ),
            ]),
          ),
    footer: (ctx) => _indirmeAltBilgi(ctx, w, rozetler, logo),
    build: (_) => body,
  ));
  return doc.save();
}

// ---------------------------------------------------------------------------
// Parçalar
// ---------------------------------------------------------------------------

/// Her sayfanın altı: Netice Sınav simgesi, "Netice Sınav'ı indir", resmî
/// mağaza rozetleri (6 mm, oranları değişmez), indirme karekodu, sayfa no.
pw.Widget _indirmeAltBilgi(pw.Context ctx, _Words w, List<(SinavMagaza, pw.MemoryImage)> rozetler, pw.MemoryImage? logo) {
  const h = 17.0; // ≈ 6 mm
  final site = SinavMagaza.indirmeSayfasi.replaceFirst('https://', '').replaceFirst('www.', '').split('#').first;
  return pw.Container(
    margin: const pw.EdgeInsets.only(top: 10),
    padding: const pw.EdgeInsets.only(top: 6),
    decoration: const pw.BoxDecoration(border: pw.Border(top: pw.BorderSide(color: _line, width: .8))),
    child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
      if (logo != null) ...[
        pw.UrlLink(
          destination: SinavMagaza.indirmeSayfasi,
          child: pw.ClipRRect(horizontalRadius: 5, verticalRadius: 5, child: pw.Image(logo, width: 20, height: 20)),
        ),
        pw.SizedBox(width: 6),
      ],
      pw.Expanded(
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, mainAxisSize: pw.MainAxisSize.min, children: [
          pw.Text(w['indir'], maxLines: 1, style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 8)),
          pw.Text(SinavMagaza.hepsiCanli ? '${w['cihaz']} · $site' : '${w['yakinda']} · $site',
              maxLines: 1, overflow: pw.TextOverflow.clip, style: const pw.TextStyle(color: _sub, fontSize: 6.5)),
        ]),
      ),
      for (final (m, img) in rozetler) ...[
        pw.UrlLink(
          destination: m.url,
          child: pw.Image(img, height: h, width: h * img.width! / img.height!, fit: pw.BoxFit.fill),
        ),
        pw.SizedBox(width: 4),
      ],
      // Karekod ilk ve son sayfada (her sayfada çizilirse belge büyür).
      if (ctx.pageNumber == 1 || ctx.pageNumber == ctx.pagesCount) ...[
        pw.SizedBox(width: 2),
        pw.UrlLink(
          destination: SinavMagaza.indirmeSayfasi,
          child: pw.BarcodeWidget(barcode: pw.Barcode.qrCode(), data: SinavMagaza.indirmeSayfasi, width: 25, height: 25, drawText: false),
        ),
      ],
      pw.SizedBox(width: 8),
      pw.Text('${ctx.pageNumber}/${ctx.pagesCount}', style: const pw.TextStyle(color: _sub, fontSize: 8)),
    ]),
  );
}

pw.Widget _cover(PdfRequest req, _Words w, String date) => pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 18),
      padding: const pw.EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: pw.BoxDecoration(
        gradient: const pw.LinearGradient(colors: [_coverA, _coverB]),
        borderRadius: pw.BorderRadius.circular(14),
      ),
      // Yeşil zemin üzerinde yazı daima beyaz (kullanıcı kuralı).
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Row(children: [
          pw.Text('NETİCE$kBrandMark $_brandUpper', style: pw.TextStyle(color: const PdfColor.fromInt(0xFFE9C46A), fontWeight: pw.FontWeight.bold, fontSize: 10, letterSpacing: 1.5)),
          pw.Spacer(),
          pw.Text(date, style: const pw.TextStyle(color: _white, fontSize: 9.5)),
        ]),
        pw.SizedBox(height: 8),
        pw.Text(_x(req.title), style: pw.TextStyle(color: _white, fontWeight: pw.FontWeight.bold, fontSize: 21, lineSpacing: 2)),
        if (req.subtitle.isNotEmpty) ...[
          pw.SizedBox(height: 5),
          pw.Text(_x(req.subtitle), style: const pw.TextStyle(color: _white, fontSize: 11, lineSpacing: 2)),
        ],
      ]),
    );

pw.Widget _topicHeader(String title, String subject, String? source) => pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      padding: const pw.EdgeInsets.only(bottom: 8),
      decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: _gold, width: 1.4))),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        if (subject.isNotEmpty) pw.Text(_x(subject.toUpperCase()), style: pw.TextStyle(color: _gold, fontWeight: pw.FontWeight.bold, fontSize: 9, letterSpacing: 1)),
        pw.SizedBox(height: 3),
        pw.Text(_x(title), style: pw.TextStyle(color: _ink, fontWeight: pw.FontWeight.bold, fontSize: 18)),
        if (source != null && source.trim().isNotEmpty) ...[
          pw.SizedBox(height: 3),
          pw.Text(_x(source), style: const pw.TextStyle(color: _sub, fontSize: 9.5)),
        ],
      ]),
    );

pw.Widget _h2(String t) => pw.Padding(
      padding: const pw.EdgeInsets.only(top: 12, bottom: 6),
      child: pw.Text(_x(t), style: pw.TextStyle(color: _accent, fontWeight: pw.FontWeight.bold, fontSize: 14)),
    );

pw.Widget _h3(String t) => pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8, bottom: 3),
      child: pw.Text(_x(t), style: pw.TextStyle(color: _ink, fontWeight: pw.FontWeight.bold, fontSize: 11.5)),
    );

final _arabicRun = RegExp(
    r'[؀-ۿݐ-ݿﭐ-﷿ﹰ-﻿]+(?:[\s،؛؟]+[؀-ۿݐ-ݿﭐ-﷿ﹰ-﻿]+)*');

/// Belge soldan sağa: içindeki Arapça bölümler harfleri birleşmiş ve sağdan sola
/// görünür sırada yazılır (Arapça arayüz başlıkları, Arapça dersindeki sözcükler).
String _x(String s) => _arabicRun.hasMatch(s) ? s.replaceAllMapped(_arabicRun, (m) => arabic_text.convert(m.group(0)!)) : s;

const _bodyStyle = pw.TextStyle(color: _ink, fontSize: 10.5, lineSpacing: 2.5);

/// Satır içi **kalın** ve *eğik* biçimi.
List<pw.InlineSpan> _spans(String s, {pw.TextStyle style = _bodyStyle}) {
  final out = <pw.InlineSpan>[];
  final re = RegExp(r'\*\*(.+?)\*\*|\*(.+?)\*');
  var i = 0;
  for (final m in re.allMatches(s)) {
    if (m.start > i) out.add(pw.TextSpan(text: _x(s.substring(i, m.start)), style: style));
    if (m.group(1) != null) {
      out.add(pw.TextSpan(text: _x(m.group(1)!), style: style.copyWith(fontWeight: pw.FontWeight.bold)));
    } else {
      out.add(pw.TextSpan(text: _x(m.group(2)!), style: style.copyWith(color: _sub)));
    }
    i = m.end;
  }
  if (i < s.length) out.add(pw.TextSpan(text: _x(s.substring(i)), style: style));
  return out;
}

pw.Widget _rich(String s, {pw.TextStyle style = _bodyStyle, bool span = false}) =>
    pw.RichText(text: pw.TextSpan(children: _spans(s, style: style)), overflow: span ? pw.TextOverflow.span : pw.TextOverflow.visible);

// Paragraf sayfa sonunda bölünebilir (bir sayfadan uzun metinler için).
pw.Widget _para(String s) => pw.Padding(padding: const pw.EdgeInsets.only(bottom: 6), child: _rich(s, span: true));

pw.Widget _bullets(List<String> items, {bool numbered = false}) => pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        for (var i = 0; i < items.length; i++)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 2.5),
            child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.SizedBox(
                width: 16,
                child: pw.Text(numbered ? '${i + 1}.' : '•', style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
              ),
              pw.Expanded(child: _rich(items[i])),
            ]),
          ),
      ]),
    );

pw.Widget _table(List<String> header, List<List<String>> rows) {
  final n = [header.length, for (final r in rows) r.length].reduce((a, b) => a > b ? a : b);
  List<String> pad(List<String> r) => [...r, for (var i = r.length; i < n; i++) ''];
  // Kısa ilk sütun (sıra no, ☐) dar; üç sütunlu tabloda orta sütun (metin) geniş.
  final narrow = n > 1 && [header.first, for (final r in rows) if (r.isNotEmpty) r.first].every((x) => x.length <= 3);
  final widths = <int, pw.TableColumnWidth>{
    if (narrow) 0: const pw.FixedColumnWidth(24),
    if (narrow && n == 3) ...{1: const pw.FlexColumnWidth(2.4), 2: const pw.FlexColumnWidth(1)},
  };
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Table(
      border: pw.TableBorder.all(color: _line, width: .7),
      columnWidths: widths,
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: _accent),
          repeat: true,
          children: [
            for (final h in pad(header))
              pw.Padding(padding: const pw.EdgeInsets.all(5), child: _rich(h, style: pw.TextStyle(color: _white, fontWeight: pw.FontWeight.bold, fontSize: 9.5))),
          ],
        ),
        for (var i = 0; i < rows.length; i++)
          pw.TableRow(
            decoration: pw.BoxDecoration(color: i.isOdd ? const PdfColor.fromInt(0xFFFAF8F2) : _white),
            children: [
              for (final cell in pad(rows[i]))
                pw.Padding(padding: const pw.EdgeInsets.all(5), child: _rich(cell, style: _bodyStyle.copyWith(fontSize: 9.5))),
            ],
          ),
      ],
    ),
  );
}

List<pw.Widget> _lessonBlocks(List<LessonBlock> blocks, _Words w) {
  final out = <pw.Widget>[];
  for (final b in blocks) {
    switch (b) {
      case LHeading(:final text, :final level):
        out.add(level <= 2 ? _h3Big(text) : _h3(text));
      case LPara(:final text):
        out.add(_para(text));
      case LList(:final items, :final numbered):
        out.add(_bullets(items, numbered: numbered));
      case LTable(:final header, :final rows):
        out.add(_table(header, rows));
      case LOptions(:final items):
        out.add(_options([for (final (l, t) in items) '$l) $t']));
      case LBox():
        out.addAll(_box(b, w));
    }
  }
  return out;
}

pw.Widget _h3Big(String t) => pw.Padding(
      padding: const pw.EdgeInsets.only(top: 10, bottom: 4),
      child: pw.Text(_x(t), style: pw.TextStyle(color: _ink, fontWeight: pw.FontWeight.bold, fontSize: 13)),
    );

pw.Widget _options(List<String> items) => pw.Padding(
      padding: const pw.EdgeInsets.only(left: 8, bottom: 6),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        for (final t in items) pw.Padding(padding: const pw.EdgeInsets.only(bottom: 2), child: _rich(t)),
      ]),
    );

/// Kutular (örnek, dikkat, bilgi…): başlık şeridi + kenar çizgili gövde.
/// Gövde blok blok eklenir; uzun kutu sayfadan taşmaz, sonraki sayfaya geçer.
List<pw.Widget> _box(LBox b, _Words w) {
  final (color, soft, label) = switch (b.kind) {
    BoxKind.ornek => (_em, _emSoft, w['Örnek']),
    BoxKind.dikkat => (const PdfColor.fromInt(0xFFD97706), _warnSoft, w['Dikkat']),
    BoxKind.bilgi => (const PdfColor.fromInt(0xFF2563EB), _blueSoft, w['Bilgi']),
    BoxKind.akilda => (_gold, _goldSoft, w['Aklında olsun']),
    BoxKind.dayanak => (_sub, const PdfColor.fromInt(0xFFF1F1EE), w['Dayanak']),
  };
  pw.Widget wrap(pw.Widget c, {bool last = false}) => pw.Container(
        width: double.infinity,
        padding: pw.EdgeInsets.fromLTRB(10, 2, 10, last ? 8 : 2),
        decoration: pw.BoxDecoration(color: soft, border: pw.Border(left: pw.BorderSide(color: color, width: 3))),
        child: c,
      );
  final title = b.title.isEmpty ? label : '$label · ${b.title}';
  final inner = _lessonBlocks(b.body, w);
  final sol = _lessonBlocks(b.solution, w);
  final all = <pw.Widget>[
    pw.Container(
      width: double.infinity,
      margin: const pw.EdgeInsets.only(top: 6),
      padding: const pw.EdgeInsets.fromLTRB(10, 6, 10, 4),
      decoration: pw.BoxDecoration(color: soft, border: pw.Border(left: pw.BorderSide(color: color, width: 3))),
      child: pw.Text(_x(title), style: pw.TextStyle(color: color, fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
    ),
    for (final x in inner) wrap(x),
    if (sol.isNotEmpty) wrap(pw.Text(w['Çözüm'], style: pw.TextStyle(color: color, fontWeight: pw.FontWeight.bold, fontSize: 10))),
    for (final x in sol) wrap(x),
  ];
  // Son parçanın altına biraz boşluk.
  all.add(wrap(pw.SizedBox(height: 0), last: true));
  all.add(pw.SizedBox(height: 6));
  return all;
}

pw.Widget _mustKnow(List<String> items, _Words w) => pw.Container(
      width: double.infinity,
      margin: const pw.EdgeInsets.only(top: 10, bottom: 4),
      padding: const pw.EdgeInsets.fromLTRB(12, 8, 12, 6),
      decoration: const pw.BoxDecoration(color: _goldSoft, border: pw.Border(left: pw.BorderSide(color: _gold, width: 3))),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text('★ ${w['SINAVDA ÇIKAR']}', style: pw.TextStyle(color: _gold, fontWeight: pw.FontWeight.bold, fontSize: 10.5, letterSpacing: .8)),
        pw.SizedBox(height: 5),
        _bullets(items),
      ]),
    );

pw.Widget _hapTable(List<Hap> haps, _Words w, bool hideBack) => pw.Table(
      border: pw.TableBorder.all(color: _line, width: .7),
      columnWidths: const {0: pw.FixedColumnWidth(22), 1: pw.FlexColumnWidth(1), 2: pw.FlexColumnWidth(1.25)},
      children: [
        for (var i = 0; i < haps.length; i++)
          pw.TableRow(
            decoration: pw.BoxDecoration(color: haps[i].hot ? _goldSoft : (i.isOdd ? const PdfColor.fromInt(0xFFFAF8F2) : _white)),
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(5),
                child: pw.Text(haps[i].hot ? '★' : '${i + 1}', style: pw.TextStyle(color: haps[i].hot ? _gold : _sub, fontSize: 9, fontWeight: pw.FontWeight.bold)),
              ),
              pw.Padding(padding: const pw.EdgeInsets.all(5), child: _rich(haps[i].front, style: _bodyStyle.copyWith(fontSize: 9.8, fontWeight: pw.FontWeight.bold))),
              pw.Padding(
                padding: const pw.EdgeInsets.all(5),
                child: hideBack ? pw.SizedBox(height: 18) : _rich(haps[i].back, style: _bodyStyle.copyWith(fontSize: 9.8)),
              ),
            ],
          ),
      ],
    );

const _letters = 'ABCDEFGH';

pw.Widget _question(int n, Question q, int? mine, _Words w, {bool showAnswer = false}) {
  final opts = <pw.Widget>[];
  for (var k = 0; k < q.options.length; k++) {
    final right = showAnswer && k == q.answer;
    final wrongPick = showAnswer && mine == k && k != q.answer;
    opts.add(pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2.5),
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Container(
          width: 15,
          height: 15,
          alignment: pw.Alignment.center,
          margin: const pw.EdgeInsets.only(right: 6, top: .5),
          decoration: pw.BoxDecoration(
            shape: pw.BoxShape.circle,
            color: right ? _em : (wrongPick ? _bad : null),
            border: pw.Border.all(color: right ? _em : (wrongPick ? _bad : _sub), width: .8),
          ),
          child: pw.Text(_letters[k], style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: right || wrongPick ? _white : _ink)),
        ),
        pw.Expanded(child: _rich(q.options[k])),
      ]),
    ));
  }
  final status = !showAnswer
      ? null
      : mine == null
          ? '${w['Senin cevabın']}: ${w['Boş']} · ${w['Doğru cevap']}: ${_letters[q.answer]}'
          : '${w['Senin cevabın']}: ${_letters[mine]} ${mine == q.answer ? '✓' : '✗'} · ${w['Doğru cevap']}: ${_letters[q.answer]}';
  final parts = <pw.Widget>[
    pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.SizedBox(width: 24, child: pw.Text('$n.', style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 10.5))),
      pw.Expanded(child: _rich(q.text)),
    ]),
    pw.SizedBox(height: 4),
    pw.Padding(padding: const pw.EdgeInsets.only(left: 24), child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: opts)),
    if (status != null)
      pw.Padding(
        padding: const pw.EdgeInsets.only(left: 24, top: 2),
        child: pw.Text(status, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: mine == q.answer ? _em : _bad)),
      ),
  ];
  // Kısa soru bölünmesin (sığmazsa bütünüyle sonraki sayfaya geçer); çok uzun
  // okuma metinli soruda metin ayrı paragraf olur ve sayfa sonunda bölünür.
  if (q.text.length + q.options.fold<int>(0, (a, o) => a + o.length) > 1500) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text('$n.', style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
        _rich(q.text, span: true),
        ...parts.skip(1),
      ]),
    );
  }
  return pw.Inseparable(
    child: pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      padding: const pw.EdgeInsets.only(bottom: 8),
      decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: _line, width: .6))),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: parts),
    ),
  );
}

pw.Widget _answerKey(List<Question> qs, List<int?>? mine) {
  const cols = 5;
  final rows = <pw.TableRow>[];
  for (var i = 0; i < qs.length; i += cols) {
    rows.add(pw.TableRow(children: [
      for (var k = i; k < i + cols; k++)
        k >= qs.length
            ? pw.SizedBox()
            : pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                child: pw.Row(children: [
                  pw.Text('${k + 1}.', style: const pw.TextStyle(color: _sub, fontSize: 9.5)),
                  pw.SizedBox(width: 4),
                  pw.Text(_letters[qs[k].answer], style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
                  if (mine != null && k < mine.length && mine[k] != null && mine[k] != qs[k].answer) ...[
                    pw.SizedBox(width: 4),
                    pw.Text('(${_letters[mine[k]!]})', style: const pw.TextStyle(color: _bad, fontSize: 9)),
                  ],
                ]),
              ),
    ]));
  }
  return pw.Table(border: pw.TableBorder.all(color: _line, width: .6), children: rows);
}

pw.Widget _solution(int n, Question q, String? source, _Words w) {
  final e = q.explanation.trim();
  final hasSource = source != null && source.isNotEmpty && !e.contains(source);
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 7),
    child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.RichText(
        text: pw.TextSpan(children: [
          pw.TextSpan(text: '$n. ', style: pw.TextStyle(color: _em, fontWeight: pw.FontWeight.bold, fontSize: 10)),
          pw.TextSpan(text: '${w['Doğru cevap']}: ${_letters[q.answer]}', style: pw.TextStyle(color: _ink, fontWeight: pw.FontWeight.bold, fontSize: 10)),
          if (e.isNotEmpty) pw.TextSpan(text: ' — ', style: _bodyStyle.copyWith(fontSize: 10)),
          if (e.isNotEmpty) ..._spans(e, style: _bodyStyle.copyWith(fontSize: 10)),
        ]),
      ),
      if (hasSource)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 1.5),
          child: pw.Text('${w['Dayanak']}: ${_x(source)}', style: const pw.TextStyle(color: _sub, fontSize: 9)),
        ),
    ]),
  );
}

/// Dosya adı için güvenli metin ("KPSS · Tarih" → "KPSS_Tarih").
String pdfFileName(String s) {
  final t = s.replaceAll(RegExp(r'[\\/:*?"<>|·•,;]+'), ' ').trim().replaceAll(RegExp(r'\s+'), '_');
  final cut = t.length > 70 ? t.substring(0, 70) : t;
  const pre = _kolluk ? 'Netice_Kolluk' : 'Netice_Sinav';
  return cut.isEmpty ? pre : '${pre}_$cut';
}
