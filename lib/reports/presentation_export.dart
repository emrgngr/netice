// Sunum çıktıları: slaytlar ekrandaki görünümüyle (aynı çizim) resme
// çevrilir; PDF (tek slayt, 2/3/4/6 slayt bir sayfada, not sayfaları) ve
// PowerPoint (.pptx: her slayt bir sayfa, sunan notları düzenlenebilir)
// olarak kaydedilir.

import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:archive/archive.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../bank/presentation.dart';
import '../l10n/l10n.dart';
import '../ui/present/slide_view.dart';
import 'pdf_documents.dart' show pdfTheme;

/// Bir widget'ı ekrana koymadan resme çevirir.
Future<Uint8List> renderOffscreen(Widget child, Size size, {double pixelRatio = 1, TextDirection dir = TextDirection.ltr}) async {
  final boundary = RenderRepaintBoundary();
  final view = ui.PlatformDispatcher.instance.implicitView ?? ui.PlatformDispatcher.instance.views.first;
  final renderView = RenderView(
    view: view,
    child: RenderPositionedBox(alignment: Alignment.center, child: boundary),
    configuration: ViewConfiguration(logicalConstraints: BoxConstraints.tight(size), physicalConstraints: BoxConstraints.tight(size * pixelRatio), devicePixelRatio: pixelRatio),
  );
  final pipeline = PipelineOwner()..rootNode = renderView;
  renderView.prepareInitialFrame();
  final build = BuildOwner(focusManager: FocusManager());
  final root = RenderObjectToWidgetAdapter<RenderBox>(
    container: boundary,
    child: MediaQuery(
      data: MediaQueryData(size: size, devicePixelRatio: pixelRatio),
      child: Directionality(textDirection: dir, child: child),
    ),
  ).attachToRenderTree(build);
  void frame() {
    build.buildScope(root);
    build.finalizeTree();
    pipeline.flushLayout();
    pipeline.flushCompositingBits();
    pipeline.flushPaint();
  }

  frame();
  // Görseller (logo, slayt resmi) ayrı çözülür; birkaç kare beklenir.
  for (var i = 0; i < 3; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 40));
    root.markNeedsBuild();
    frame();
  }
  final img = await boundary.toImage(pixelRatio: pixelRatio);
  final data = await img.toByteData(format: ui.ImageByteFormat.png);
  img.dispose();
  return data!.buffer.asUint8List();
}

/// Sunumun görünen slaytlarını PNG olarak verir.
Future<List<Uint8List>> renderDeck(Deck d, {required Uint8List? Function(String? id) image, double scale = 1.2, bool reveal = false, void Function(int done, int total)? progress}) async {
  final vis = d.visible;
  final theme = SlideView.themeOf(d);
  final size = slideCanvas(d.ratio);
  final out = <Uint8List>[];
  for (final (i, s) in vis.indexed) {
    // Yüksek çözünürlük: 1600 × 1,2 = 1920 piksel genişlik.
    final logical = Size(size.width / 2, size.height / 2);
    out.add(
      await renderOffscreen(
        SizedBox.fromSize(
          size: logical,
          child: SlideView(deck: d, slide: s, number: i + 1, total: vis.length, theme: theme, image: image, reveal: reveal && s.kind == SlideKind.question),
        ),
        logical,
        pixelRatio: 2 * scale,
        dir: L10n.rtl ? TextDirection.rtl : TextDirection.ltr,
      ),
    );
    progress?.call(i + 1, vis.length);
  }
  return out;
}

/// PDF düzeni.
enum DeckPdfLayout {
  /// Her sayfada bir slayt (sunum gibi, yatay).
  slides(1),

  /// A4'te 2 slayt.
  two(2),

  /// A4'te 3 slayt ve yanında not satırları (dinleyici notu).
  threeLines(3),

  /// A4'te 4 slayt.
  four(4),

  /// A4'te 6 slayt.
  six(6),

  /// Her sayfada bir slayt ve sunan notları (A4 dikey).
  notes(1);

  final int perPage;
  const DeckPdfLayout(this.perPage);

  String get label => switch (this) {
    DeckPdfLayout.slides => tr('Her sayfada bir slayt'),
    DeckPdfLayout.two => tr('Sayfada 2 slayt'),
    DeckPdfLayout.threeLines => tr('Sayfada 3 slayt ve not satırları'),
    DeckPdfLayout.four => tr('Sayfada 4 slayt'),
    DeckPdfLayout.six => tr('Sayfada 6 slayt'),
    DeckPdfLayout.notes => tr('Slayt ve sunan notları'),
  };
}

Future<Uint8List> deckPdf(Deck d, List<Uint8List> images, {DeckPdfLayout layout = DeckPdfLayout.slides}) async {
  final doc = pw.Document(title: d.name, author: d.author, creator: 'Netice');
  final vis = d.visible;
  // Uygulamanın PDF yazı tipi: Türkçe ve 15 dilin harfleri doğru basılır.
  final theme = await pdfTheme();
  final dir = L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;
  final ratio = d.ratio.value;
  if (layout == DeckPdfLayout.slides) {
    final w = 960.0, h = 960.0 / ratio;
    for (final png in images) {
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(w, h),
          margin: pw.EdgeInsets.zero,
          build: (_) => pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.fill),
        ),
      );
    }
    return doc.save();
  }
  final grey = PdfColor.fromInt(0xFF9CA3AF);
  pw.Widget slide(int i) => pw.Container(
    decoration: pw.BoxDecoration(border: pw.Border.all(color: grey, width: 0.5)),
    child: pw.AspectRatio(
      aspectRatio: ratio,
      child: pw.Image(pw.MemoryImage(images[i]), fit: pw.BoxFit.fill),
    ),
  );
  pw.Widget footer(pw.Context c) => pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Text(d.name, style: pw.TextStyle(fontSize: 8, color: grey)),
      pw.Text('${c.pageNumber} / ${c.pagesCount}', style: pw.TextStyle(fontSize: 8, color: grey)),
    ],
  );
  if (layout == DeckPdfLayout.notes) {
    for (var i = 0; i < images.length; i++) {
      final notes = vis[i].notes;
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          theme: theme,
          textDirection: dir,
          margin: const pw.EdgeInsets.all(40),
          build: (c) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              slide(i),
              pw.SizedBox(height: 18),
              pw.Text(tr('Sunan notları'), style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 6),
              pw.Text(notes.isEmpty ? '—' : notes, style: const pw.TextStyle(fontSize: 11, lineSpacing: 3)),
              pw.Spacer(),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(d.name, style: pw.TextStyle(fontSize: 8, color: grey)),
                  pw.Text('${i + 1} / ${images.length}', style: pw.TextStyle(fontSize: 8, color: grey)),
                ],
              ),
            ],
          ),
        ),
      );
    }
    return doc.save();
  }
  final per = layout.perPage;
  for (var p = 0; p < images.length; p += per) {
    final idx = [for (var i = p; i < p + per && i < images.length; i++) i];
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        theme: theme,
        textDirection: dir,
        margin: const pw.EdgeInsets.fromLTRB(36, 36, 36, 28),
        build: (c) {
          final body = switch (layout) {
            DeckPdfLayout.two => pw.Column(
              children: [
                for (final i in idx)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 22),
                    child: pw.SizedBox(width: 400, child: slide(i)),
                  ),
              ],
            ),
            DeckPdfLayout.threeLines => pw.Column(
              children: [
                for (final i in idx)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 20),
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.SizedBox(width: 250, child: slide(i)),
                        pw.SizedBox(width: 16),
                        pw.Expanded(
                          child: pw.Column(
                            children: [
                              for (var k = 0; k < 7; k++)
                                pw.Container(
                                  height: 20,
                                  decoration: pw.BoxDecoration(
                                    border: pw.Border(bottom: pw.BorderSide(color: grey, width: 0.4)),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            _ => pw.GridView(crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: ratio, children: [for (final i in idx) slide(i)]),
          };
          return pw.Column(
            children: [
              pw.Expanded(child: body),
              footer(c),
            ],
          );
        },
      ),
    );
  }
  return doc.save();
}

// ———————————————————————————— PowerPoint (.pptx)

String _x(String s) => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;').replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), '');

/// PowerPoint dosyası: her slayt tam sayfa görsel; slaydın yazısı görselin
/// "alternatif metni"ne, sunan notları PowerPoint'in not bölümüne yazılır.
Uint8List deckPptx(Deck d, List<Uint8List> images) {
  final vis = d.visible;
  const emuW = 12192000;
  final emuH = (emuW / d.ratio.value).round();
  final n = images.length;
  final a = Archive();
  void add(String path, String text) {
    final b = utf8.encode(text);
    a.add(ArchiveFile(path, b.length, b));
  }

  const ns =
      'xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" '
      'xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"';
  const head = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n';
  const rel = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships';

  add(
    '[Content_Types].xml',
    '$head<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Default Extension="png" ContentType="image/png"/>'
        '<Override PartName="/ppt/presentation.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.presentation.main+xml"/>'
        '<Override PartName="/ppt/slideMasters/slideMaster1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideMaster+xml"/>'
        '<Override PartName="/ppt/slideLayouts/slideLayout1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml"/>'
        '<Override PartName="/ppt/notesMasters/notesMaster1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.notesMaster+xml"/>'
        '<Override PartName="/ppt/theme/theme1.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>'
        '<Override PartName="/ppt/theme/theme2.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>'
        '${[for (var i = 1; i <= n; i++) '<Override PartName="/ppt/slides/slide$i.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>'].join()}'
        '${[for (var i = 1; i <= n; i++) '<Override PartName="/ppt/notesSlides/notesSlide$i.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.notesSlide+xml"/>'].join()}'
        '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
        '<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
        '</Types>',
  );
  add(
    '_rels/.rels',
    '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="$rel/officeDocument" Target="ppt/presentation.xml"/>'
        '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
        '<Relationship Id="rId3" Type="$rel/extended-properties" Target="docProps/app.xml"/>'
        '</Relationships>',
  );
  final now = DateTime.now().toUtc().toIso8601String().split('.').first;
  add(
    'docProps/core.xml',
    '$head<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
        'xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
        '<dc:title>${_x(d.name)}</dc:title><dc:creator>${_x(d.author.isEmpty ? 'Netice' : d.author)}</dc:creator>'
        '<dcterms:created xsi:type="dcterms:W3CDTF">${now}Z</dcterms:created><dcterms:modified xsi:type="dcterms:W3CDTF">${now}Z</dcterms:modified>'
        '</cp:coreProperties>',
  );
  add(
    'docProps/app.xml',
    '$head<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties">'
        '<Application>Netice</Application><Slides>$n</Slides></Properties>',
  );

  add(
    'ppt/presentation.xml',
    '$head<p:presentation $ns saveSubsetFonts="1">'
        '<p:sldMasterIdLst><p:sldMasterId id="2147483648" r:id="rId1"/></p:sldMasterIdLst>'
        '<p:notesMasterIdLst><p:notesMasterId r:id="rId2"/></p:notesMasterIdLst>'
        '<p:sldIdLst>${[for (var i = 1; i <= n; i++) '<p:sldId id="${255 + i}" r:id="rId${i + 10}"/>'].join()}</p:sldIdLst>'
        '<p:sldSz cx="$emuW" cy="$emuH"/><p:notesSz cx="6858000" cy="9144000"/>'
        '</p:presentation>',
  );
  add(
    'ppt/_rels/presentation.xml.rels',
    '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="$rel/slideMaster" Target="slideMasters/slideMaster1.xml"/>'
        '<Relationship Id="rId2" Type="$rel/notesMaster" Target="notesMasters/notesMaster1.xml"/>'
        '<Relationship Id="rId3" Type="$rel/theme" Target="theme/theme1.xml"/>'
        '${[for (var i = 1; i <= n; i++) '<Relationship Id="rId${i + 10}" Type="$rel/slide" Target="slides/slide$i.xml"/>'].join()}'
        '</Relationships>',
  );

  const emptyTree =
      '<p:cSld><p:spTree><p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>'
      '<p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr></p:spTree></p:cSld>';
  const clrMap =
      '<p:clrMap bg1="lt1" tx1="dk1" bg2="lt2" tx2="dk2" accent1="accent1" accent2="accent2" accent3="accent3" '
      'accent4="accent4" accent5="accent5" accent6="accent6" hlink="hlink" folHlink="folHlink"/>';
  add(
    'ppt/slideMasters/slideMaster1.xml',
    '$head<p:sldMaster $ns>$emptyTree$clrMap'
        '<p:sldLayoutIdLst><p:sldLayoutId id="2147483649" r:id="rId1"/></p:sldLayoutIdLst></p:sldMaster>',
  );
  add(
    'ppt/slideMasters/_rels/slideMaster1.xml.rels',
    '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="$rel/slideLayout" Target="../slideLayouts/slideLayout1.xml"/>'
        '<Relationship Id="rId2" Type="$rel/theme" Target="../theme/theme1.xml"/></Relationships>',
  );
  add(
    'ppt/slideLayouts/slideLayout1.xml',
    '$head<p:sldLayout $ns type="blank" preserve="1"><p:cSld name="Blank"><p:spTree><p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>'
        '<p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr></p:spTree></p:cSld>'
        '<p:clrMapOvr><a:masterClrMapping/></p:clrMapOvr></p:sldLayout>',
  );
  add(
    'ppt/slideLayouts/_rels/slideLayout1.xml.rels',
    '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="$rel/slideMaster" Target="../slideMasters/slideMaster1.xml"/></Relationships>',
  );
  add('ppt/notesMasters/notesMaster1.xml', '$head<p:notesMaster $ns>$emptyTree$clrMap</p:notesMaster>');
  add(
    'ppt/notesMasters/_rels/notesMaster1.xml.rels',
    '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="$rel/theme" Target="../theme/theme2.xml"/></Relationships>',
  );
  add('ppt/theme/theme1.xml', _themeXml('Netice'));
  add('ppt/theme/theme2.xml', _themeXml('Netice Notes'));

  for (var i = 1; i <= n; i++) {
    final s = vis[i - 1];
    final b = images[i - 1];
    a.add(ArchiveFile('ppt/media/image$i.png', b.length, b));
    final alt = _x(s.plain.replaceAll('\n', ' · '));
    add(
      'ppt/slides/slide$i.xml',
      '$head<p:sld $ns><p:cSld><p:spTree>'
          '<p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>'
          '<p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>'
          '<p:pic><p:nvPicPr><p:cNvPr id="2" name="${_x(s.kind.label)} $i" descr="$alt"/><p:cNvPicPr><a:picLocks noChangeAspect="1"/></p:cNvPicPr><p:nvPr/></p:nvPicPr>'
          '<p:blipFill><a:blip r:embed="rId2"/><a:stretch><a:fillRect/></a:stretch></p:blipFill>'
          '<p:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="$emuW" cy="$emuH"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></p:spPr></p:pic>'
          '</p:spTree></p:cSld><p:clrMapOvr><a:masterClrMapping/></p:clrMapOvr></p:sld>',
    );
    add(
      'ppt/slides/_rels/slide$i.xml.rels',
      '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
          '<Relationship Id="rId1" Type="$rel/slideLayout" Target="../slideLayouts/slideLayout1.xml"/>'
          '<Relationship Id="rId2" Type="$rel/image" Target="../media/image$i.png"/>'
          '<Relationship Id="rId3" Type="$rel/notesSlide" Target="../notesSlides/notesSlide$i.xml"/></Relationships>',
    );
    final noteText = [
      if (s.notes.isNotEmpty) s.notes,
      if (s.kind == SlideKind.question && s.answer >= 0 && s.answer < s.choices.length)
        '${tr('Doğru cevap')}: ${String.fromCharCode(65 + s.answer)}) ${s.choices[s.answer]}${s.explanation.isEmpty ? '' : ' — ${s.explanation}'}',
    ].join('\n');
    final paras = noteText.isEmpty
        ? '<a:p><a:endParaRPr lang="${L10n.code}"/></a:p>'
        : [for (final line in noteText.split('\n')) '<a:p><a:r><a:rPr lang="${L10n.code}" dirty="0"/><a:t>${_x(stripEmphasis(line))}</a:t></a:r></a:p>'].join();
    add(
      'ppt/notesSlides/notesSlide$i.xml',
      '$head<p:notes $ns><p:cSld><p:spTree>'
          '<p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>'
          '<p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>'
          '<p:sp><p:nvSpPr><p:cNvPr id="2" name="Notes"/><p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr><p:ph type="body" idx="1"/></p:nvPr></p:nvSpPr>'
          '<p:spPr><a:xfrm><a:off x="685800" y="4400550"/><a:ext cx="5486400" cy="3600450"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></p:spPr>'
          '<p:txBody><a:bodyPr/><a:lstStyle/>$paras</p:txBody></p:sp>'
          '</p:spTree></p:cSld><p:clrMapOvr><a:masterClrMapping/></p:clrMapOvr></p:notes>',
    );
    add(
      'ppt/notesSlides/_rels/notesSlide$i.xml.rels',
      '$head<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
          '<Relationship Id="rId1" Type="$rel/notesMaster" Target="../notesMasters/notesMaster1.xml"/>'
          '<Relationship Id="rId2" Type="$rel/slide" Target="../slides/slide$i.xml"/></Relationships>',
    );
  }
  return Uint8List.fromList(ZipEncoder().encode(a));
}

String _themeXml(String name) =>
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n'
    '<a:theme xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" name="$name"><a:themeElements>'
    '<a:clrScheme name="$name"><a:dk1><a:srgbClr val="0F1B3D"/></a:dk1><a:lt1><a:srgbClr val="FFFFFF"/></a:lt1>'
    '<a:dk2><a:srgbClr val="1F2937"/></a:dk2><a:lt2><a:srgbClr val="F3F4F6"/></a:lt2>'
    '<a:accent1><a:srgbClr val="059669"/></a:accent1><a:accent2><a:srgbClr val="0EA5E9"/></a:accent2>'
    '<a:accent3><a:srgbClr val="F59E0B"/></a:accent3><a:accent4><a:srgbClr val="8B5CF6"/></a:accent4>'
    '<a:accent5><a:srgbClr val="E11D48"/></a:accent5><a:accent6><a:srgbClr val="64748B"/></a:accent6>'
    '<a:hlink><a:srgbClr val="2563EB"/></a:hlink><a:folHlink><a:srgbClr val="7C3AED"/></a:folHlink></a:clrScheme>'
    '<a:fontScheme name="$name"><a:majorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:majorFont>'
    '<a:minorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:minorFont></a:fontScheme>'
    '<a:fmtScheme name="$name"><a:fillStyleLst><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:fillStyleLst>'
    '<a:lnStyleLst><a:ln w="6350"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln><a:ln w="12700"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln><a:ln w="19050"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln></a:lnStyleLst>'
    '<a:effectStyleLst><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle></a:effectStyleLst>'
    '<a:bgFillStyleLst><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:bgFillStyleLst></a:fmtScheme>'
    '</a:themeElements></a:theme>';
