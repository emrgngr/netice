part of 'pdf_documents.dart';

// Okunan (işaretli) formların toplu çıktısı: sayfa dizimi marked_batch.dart'ta,
// kâğıt görüntüleri ekrandan (sonuçlar çizilmiş JPEG) gelir.

/// Kâğıtları tek PDF'e dizer. [image] bir kâğıdın görüntüsünü verir (yoksa
/// o kâğıt atlanır). [onProgress] her kâğıttan sonra çağrılır.
Future<Uint8List> buildMarkedSheetsPdf(
  List<MarkedPage> pages, {
  required MarkedOptions options,
  required Future<Uint8List?> Function(MarkedItem item) image,
  SchoolInfo school = const SchoolInfo(),
  String title = '',
  void Function(int done, int total)? onProgress,
}) async {
  final fonts = await _Fonts.load(school.fontFamily);
  final doc = pw.Document(theme: fonts.theme, title: title, author: tr('Netice'));
  final total = pages.whereType<MarkedSheetPage>().fold<int>(0, (a, p) => a + p.items.length);
  var done = 0;
  int count() => doc.document.pdfPageList.pages.length;
  for (final p in pages) {
    switch (p) {
      case MarkedDividerPage():
        if (options.duplex && count().isOdd) addBlankPage(doc);
        await addDividerPage(doc, title: p.title, subtitle: p.subtitle, badge: p.badge, school: school);
        if (options.duplex) addBlankPage(doc);
      case MarkedSheetPage():
        final imgs = <(MarkedItem, Uint8List)>[];
        for (final it in p.items) {
          final b = await image(it);
          if (b != null) imgs.add((it, b));
          done++;
          onProgress?.call(done, total);
          await Future<void>.delayed(Duration.zero);
        }
        if (imgs.isEmpty) continue;
        _addMarkedPage(doc, imgs, options, school, fonts.theme);
    }
  }
  if (count() == 0) addBlankPage(doc);
  return doc.save();
}

pw.Widget _markedLegend() => pw.Wrap(alignment: pw.WrapAlignment.center, runSpacing: 3, children: [
      _legendRing(_emerald, tr('Doğru')),
      _legendRing(_coral, tr('Yanlış işaret')),
      _legendRing(_emerald, tr('Olması gereken'), dashed: true),
      _legendRing(_amber, tr('Boş bırakılan'), dashed: true),
    ]);

/// Kâğıdın üstündeki öğrenci satırı: ad, numara · sınıf · ders, sağda puan.
pw.Widget _markedInfo(MarkedItem it, {bool small = false}) {
  final r = it.result;
  final s = it.student;
  return pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
    pw.Expanded(
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text(it.studentName,
            maxLines: 1, style: pw.TextStyle(fontSize: small ? 10.5 : 14, fontWeight: pw.FontWeight.bold, color: _ink)),
        pw.Text('${tr('No')} ${s?.number ?? '–'} · ${it.className} · ${it.exam.name}',
            maxLines: 1, style: pw.TextStyle(fontSize: small ? 7 : 8.5, color: _muted)),
      ]),
    ),
    pw.SizedBox(width: 6),
    pw.Container(
      padding: pw.EdgeInsets.symmetric(horizontal: small ? 6 : 8, vertical: small ? 3 : 4),
      decoration: pw.BoxDecoration(color: _ink, borderRadius: pw.BorderRadius.circular(6)),
      child: pw.Text(
          '${tr('Puan')} ${_f1(r.score)} · ${tr('D')} ${r.correct} · ${tr('Y')} ${r.wrong} · ${tr('B')} ${r.blank}',
          style: pw.TextStyle(fontSize: small ? 7.5 : 9.5, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
    ),
  ]);
}

pw.Widget _markedImage(Uint8List b) => pw.Container(
      alignment: pw.Alignment.center,
      child: pw.Container(
        decoration: pw.BoxDecoration(border: pw.Border.all(color: _line, width: 0.8)),
        child: pw.Image(pw.MemoryImage(b), fit: pw.BoxFit.contain),
      ),
    );

void _addMarkedPage(pw.Document doc, List<(MarkedItem, Uint8List)> imgs, MarkedOptions o, SchoolInfo school, pw.ThemeData theme) {
  final two = o.layout == MarkedLayout.two;
  final institution = school.name.trim();
  pw.Widget foot(pw.Context ctx) => pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
        pw.Text(institution.isEmpty ? tr('Netice') : institution, style: const pw.TextStyle(color: _muted, fontSize: 7)),
        pw.Text(tr('Sayfa {0} / {1}', [ctx.pageNumber, ctx.pagesCount]), style: const pw.TextStyle(color: _muted, fontSize: 7)),
      ]);
  pw.Widget one(MarkedItem it, Uint8List b) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
        if (o.header) ...[_markedInfo(it, small: two), pw.SizedBox(height: two ? 5 : 8)],
        pw.Expanded(child: _markedImage(b)),
      ]);
  doc.addPage(pw.Page(
    theme: theme,
    textDirection: _dir,
    pageFormat: two ? PdfPageFormat.a4.landscape : PdfPageFormat.a4,
    margin: two ? const pw.EdgeInsets.fromLTRB(20, 18, 20, 14) : const pw.EdgeInsets.fromLTRB(28, 24, 28, 18),
    build: (ctx) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      pw.Expanded(
        child: two
            ? pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
                pw.Expanded(child: one(imgs[0].$1, imgs[0].$2)),
                pw.SizedBox(width: 16),
                pw.Expanded(child: imgs.length > 1 ? one(imgs[1].$1, imgs[1].$2) : pw.SizedBox()),
              ])
            : one(imgs[0].$1, imgs[0].$2),
      ),
      if (o.legend) ...[pw.SizedBox(height: 6), _markedLegend()],
      pw.SizedBox(height: 4),
      foot(ctx),
    ]),
  ));
}
