part of 'pdf_documents.dart';

// Toplu öğrenci belgeleri için tek öğrencilik sayfalar. Hepsi verilen ortak
// belgeye ([doc]) sayfa ekler; sıralama ve birleştirme student_bundle.dart'ta.

/// Belgenin kendi yazı tipi teması (toplu belge oluşturulurken kullanılır).
Future<pw.ThemeData> studentPagesTheme(SchoolInfo school) async => (await _Fonts.load(school.fontFamily)).theme;

/// Lacivert kahraman bandı: üstte küçük yeşil etiket, beyaz ad ve alt satır,
/// sağda büyük değer kutuları.
pw.Widget _studentBand(String label, String name, String sub, List<(String, String)> stats) => pw.Container(
      padding: const pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(color: _ink, borderRadius: pw.BorderRadius.circular(10)),
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
        pw.Expanded(
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(label,
                style: pw.TextStyle(color: _emerald, fontSize: 8, fontWeight: pw.FontWeight.bold, letterSpacing: 1.5)),
            pw.SizedBox(height: 4),
            pw.Text(name, style: pw.TextStyle(color: PdfColors.white, fontSize: 17, fontWeight: pw.FontWeight.bold)),
            pw.Text(sub, style: const pw.TextStyle(color: PdfColors.grey300, fontSize: 8.5)),
          ]),
        ),
        for (final (k, v) in stats)
          pw.Container(
            width: 62,
            margin: const pw.EdgeInsets.only(left: 6),
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            decoration: pw.BoxDecoration(
                color: const PdfColor.fromInt(0xFF1B2A55), borderRadius: pw.BorderRadius.circular(8)),
            child: pw.Column(children: [
              pw.Text(v, style: pw.TextStyle(color: PdfColors.white, fontSize: 13, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 1),
              pw.Text(k,
                  textAlign: pw.TextAlign.center,
                  maxLines: 2,
                  style: const pw.TextStyle(color: PdfColors.grey300, fontSize: 6.5)),
            ]),
          ),
      ]),
    );

/// "Öğrenci geçmişi ve gelişimi": öğrenci ekranının basılı hâli. Tüm
/// sınavlar, gelişim çizgisi (öğrenci, sınıf ortalaması, hedef), gelişim
/// notu ve tüm sınavlardaki kazanım başarısı.
Future<void> addStudentHistoryPages(
  pw.Document doc, {
  required Exam exam,
  required Student student,
  required List<HistoryEntry> history,
  List<String> note = const [],
  SchoolInfo school = const SchoolInfo(),
}) async {
  final fonts = await _Fonts.load(school.fontFamily);
  final k = _Kit(exam, school,
      docTitle: tr('Öğrenci Geçmişi ve Gelişimi'),
      letterheadEveryPage: true,
      headerInfo: '${student.fullName} · ${student.className}');
  final h = history;
  final avg = h.isEmpty ? 0.0 : h.map((e) => e.pct).reduce((a, b) => a + b) / h.length;
  final trend = h.length < 2 ? null : h.last.pct - h[h.length - 2].pct;
  final best = h.isEmpty ? null : h.map((e) => e.pct).reduce(math.max);
  final summary = outcomeSummary(h).entries.toList()..sort((a, b) => b.value.$1.compareTo(a.value.$1));

  pw.Widget chart() {
    const w = 523.0, hh = 130.0;
    final pts = [for (final e in h) e.pct];
    final cls = [for (final e in h) e.exam.rule.maxScore == 0 ? 0.0 : e.classMean / e.exam.rule.maxScore * 100];
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.CustomPaint(
        size: const PdfPoint(w, hh),
        painter: (g, size) {
          const left = 22.0, bottom = 4.0, top = 6.0, right = 10.0;
          final cw = size.x - left - right, ch = size.y - bottom - top;
          double x(int i) => left + (pts.length == 1 ? cw / 2 : cw * i / (pts.length - 1));
          double y(double v) => bottom + ch * v.clamp(0, 100) / 100;
          // Izgara
          g.setLineWidth(0.4);
          g.setStrokeColor(_line);
          for (final v in [0, 25, 50, 75, 100]) {
            g.moveTo(left, y(v.toDouble()));
            g.lineTo(size.x - right, y(v.toDouble()));
          }
          g.strokePath();
          // Hedef çizgisi
          if (student.goal != null) {
            g.setStrokeColor(_amber);
            g.setLineWidth(1);
            g.setLineDashPattern([4, 3]);
            g.moveTo(left, y(student.goal!));
            g.lineTo(size.x - right, y(student.goal!));
            g.strokePath();
            g.setLineDashPattern();
          }
          void line(List<double> v, PdfColor c, double lw, bool dots) {
            if (v.isEmpty) return;
            g.setStrokeColor(c);
            g.setLineWidth(lw);
            for (var i = 0; i < v.length; i++) {
              i == 0 ? g.moveTo(x(i), y(v[i])) : g.lineTo(x(i), y(v[i]));
            }
            if (v.length > 1) g.strokePath();
            if (dots) {
              g.setFillColor(c);
              for (var i = 0; i < v.length; i++) {
                g.drawEllipse(x(i), y(v[i]), 2.6, 2.6);
              }
              g.fillPath();
            }
          }

          line(cls, _gray, 1, false);
          line(pts, _emerald, 2, true);
        },
      ),
      pw.SizedBox(height: 3),
      pw.Padding(
        padding: const pw.EdgeInsets.only(left: 12, right: 0),
        child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
          for (final e in h.length <= 8 ? h : [for (var i = 0; i < h.length; i += (h.length / 8).ceil()) h[i]])
            pw.Text(_short(e.exam.name, 12), style: const pw.TextStyle(fontSize: 6, color: _muted)),
        ]),
      ),
      pw.SizedBox(height: 4),
      pw.Row(children: [
        _legendDot(_emerald, tr('Öğrenci')),
        _legendDot(_gray, tr('Sınıf ortalaması')),
        if (student.goal != null) _legendDot(_amber, tr('Hedef')),
      ]),
    ]);
  }

  doc.addPage(pw.MultiPage(
    theme: fonts.theme,
    textDirection: _dir,
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(36, 30, 36, 30),
    header: (ctx) => k.header(ctx),
    footer: (ctx) => k.footer(ctx),
    build: (ctx) => [
      _studentBand(
        SchoolInfo.upper(tr('Öğrenci geçmişi ve gelişimi')),
        student.fullName,
        '${tr('No')} ${student.number} · ${student.className}',
        [
          (tr('Sınav'), '${h.length}'),
          (tr('Ortalama'), L10n.percent(avg.round())),
          if (best != null) (tr('En iyi'), L10n.percent(best.round())),
          if (trend != null) (tr('Son değişim'), '${trend >= 0 ? '+' : ''}${trend.round()}'),
          if (student.goal != null) (tr('Hedef'), L10n.percent(student.goal!.round())),
        ],
      ),
      if (h.isEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 20),
          child: pw.Text(tr('Bu öğrencinin henüz okunmuş bir kâğıdı yok.')),
        )
      else ...[
        k.title(tr('Gelişim'), tr('Her sınavdaki başarı yüzdesi')),
        chart(),
        if (note.isNotEmpty) ...[
          k.title(tr('Gelişim notu')),
          for (final line in note)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 3),
              child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Container(
                    width: 5,
                    height: 5,
                    margin: const pw.EdgeInsets.only(top: 3, right: 6),
                    decoration: const pw.BoxDecoration(color: _emerald, shape: pw.BoxShape.circle)),
                pw.Expanded(child: pw.Text(line, style: const pw.TextStyle(fontSize: 8.5))),
              ]),
            ),
        ],
        k.title(tr('Sınavlar')),
        k.table(
          [tr('Tarih'), tr('Sınav'), tr('Puan'), tr('Başarı'), tr('Sıra'), tr('Sınıf ort.'), tr('Düzey')],
          [
            for (final e in h.reversed)
              [
                _date(e.exam.date),
                e.exam.name,
                _f1(e.standing.result.score),
                L10n.percent(e.pct.round()),
                '${e.standing.rank}/${e.classSize}',
                _f1(e.classMean),
                e.standing.level.name,
              ],
          ],
          leftColumn: 1,
          widths: {1: const pw.FlexColumnWidth(3)},
        ),
        if (summary.isNotEmpty) ...[
          k.title(tr('Kazanımlar (tüm sınavlar)'), tr('Üst çubuk öğrenci, alt çubuk sınıf ortalaması')),
          for (final e in summary.take(24))
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 4),
              child: pw.Row(children: [
                pw.SizedBox(width: 130, child: pw.Text(e.key, maxLines: 2, style: const pw.TextStyle(fontSize: 8))),
                pw.Expanded(
                  child: pw.Column(children: [
                    k.hbar(e.value.$1, e.value.$1 >= 0.7 ? _emerald : (e.value.$1 >= 0.5 ? _amber : _coral), height: 6),
                    pw.SizedBox(height: 2),
                    k.hbar(e.value.$2, _ink, height: 3.5),
                  ]),
                ),
                pw.SizedBox(
                  width: 60,
                  child: pw.Text('${_pct(e.value.$1)} / ${_pct(e.value.$2)}',
                      textAlign: pw.TextAlign.right, style: const pw.TextStyle(fontSize: 7.5)),
                ),
              ]),
            ),
          pw.SizedBox(height: 4),
          pw.Text(
            tr('Güçlü: {0}{1}', [summary.first.key, summary.length > 1 ? tr(' · Geliştirilmeli: {0}', [summary.last.key]) : '']),
            style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
          ),
          if (officialSourcesFor(school) && summary.length > 1 && summary.last.value.$1 < 0.5)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 3),
              child: pw.Text(
                tr('Çalışma önerisi: "{0}" konusunu MEB\'in ücretsiz MEBİ platformunda (mebi.eba.gov.tr) tekrar edin.', [summary.last.key]),
                style: const pw.TextStyle(fontSize: 8),
              ),
            ),
        ],
      ],
      k.signatures(),
    ],
  ));
}

pw.Widget _legendDot(PdfColor c, String label) => pw.Padding(
      padding: const pw.EdgeInsets.only(right: 12),
      child: pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
        pw.Container(width: 8, height: 8, decoration: pw.BoxDecoration(color: c, shape: pw.BoxShape.circle)),
        pw.SizedBox(width: 4),
        pw.Text(label, style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
      ]),
    );

pw.Widget _legendRing(PdfColor c, String label, {bool dashed = false}) => pw.Padding(
      padding: const pw.EdgeInsets.only(right: 12),
      child: pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
        pw.Container(
            width: 9,
            height: 9,
            decoration: pw.BoxDecoration(
                shape: pw.BoxShape.circle,
                border: pw.Border.all(color: dashed ? PdfColor(c.red, c.green, c.blue, 0.6) : c, width: dashed ? 1 : 1.8))),
        pw.SizedBox(width: 4),
        pw.Text(label, style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
      ]),
    );

/// "İşaretli kâğıt": okutulan kâğıdın üzerine sonuçların çizildiği görüntü
/// ([image], JPEG/PNG) tek sayfada; üstte öğrenci bilgisi, altta açıklama.
Future<void> addMarkedSheetPage(
  pw.Document doc, {
  required Exam exam,
  required Result result,
  required Uint8List image,
  Student? student,
  SchoolInfo school = const SchoolInfo(),
}) async {
  final fonts = await _Fonts.load(school.fontFamily);
  final k = _Kit(exam, school, docTitle: tr('İşaretli Kâğıt'), letterheadEveryPage: true);
  final img = pw.MemoryImage(image);
  final r = result;
  doc.addPage(pw.Page(
    theme: fonts.theme,
    textDirection: _dir,
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(30, 26, 30, 24),
    build: (ctx) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      k.header(ctx),
      pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
        pw.Expanded(
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(student?.fullName ?? tr('Eşleşmeyen kâğıt'),
                style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: _ink)),
            pw.Text('${tr('No')} ${student?.number ?? '–'} · ${student?.className ?? exam.className} · ${exam.name}',
                style: const pw.TextStyle(fontSize: 8.5, color: _muted)),
          ]),
        ),
        pw.Text('${tr('Puan')} ${_f1(r.score)} · ${tr('D')} ${r.correct} · ${tr('Y')} ${r.wrong} · ${tr('B')} ${r.blank}',
            style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: _ink)),
      ]),
      pw.SizedBox(height: 8),
      pw.Expanded(
        child: pw.Container(
          alignment: pw.Alignment.center,
          child: pw.Container(
            decoration: pw.BoxDecoration(border: pw.Border.all(color: _line, width: 0.8)),
            child: pw.Image(img, fit: pw.BoxFit.contain),
          ),
        ),
      ),
      pw.SizedBox(height: 6),
      pw.Wrap(alignment: pw.WrapAlignment.center, runSpacing: 3, children: [
        _legendRing(_emerald, tr('Doğru')),
        _legendRing(_coral, tr('Yanlış işaret')),
        _legendRing(_emerald, tr('Olması gereken'), dashed: true),
        _legendRing(_amber, tr('Boş bırakılan'), dashed: true),
      ]),
      pw.SizedBox(height: 4),
      k.footer(ctx),
    ]),
  ));
}

/// "Soru soru cevap çizelgesi": her sorunun öğrenci cevabı, doğru cevabı,
/// sonucu ve kazanımı tek tabloda.
Future<void> addAnswerSheetPages(
  pw.Document doc, {
  required Exam exam,
  required StudentStanding standing,
  required int classSize,
  Student? student,
  SchoolInfo school = const SchoolInfo(),
}) async {
  final fonts = await _Fonts.load(school.fontFamily);
  final k = _Kit(exam, school, docTitle: tr('Soru Soru Cevap Çizelgesi'), letterheadEveryPage: true);
  final r = standing.result;
  final hasOutcome = exam.questions.any((q) => (q.outcomeCode ?? '').trim().isNotEmpty);
  String outcome(Outcome o) => switch (o) {
        Outcome.correct => tr('Doğru'),
        Outcome.wrong => tr('Yanlış'),
        Outcome.blank => tr('Boş'),
        Outcome.cancelled => tr('İptal'),
      };
  PdfColor tone(Outcome o) => switch (o) {
        Outcome.correct => const PdfColor.fromInt(0xFFD1FAE5),
        Outcome.wrong => const PdfColor.fromInt(0xFFFBE0D6),
        _ => const PdfColor.fromInt(0xFFEEEFF2),
      };
  pw.Widget cell(String t, {bool bold = false, pw.TextAlign align = pw.TextAlign.center}) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2.5),
        child: pw.Text(t,
            textAlign: align,
            style: pw.TextStyle(fontSize: 8, fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal)),
      );
  final head = [tr('Soru'), tr('Cevabı'), tr('Doğru cevap'), tr('Sonuç'), if (hasOutcome) tr('Kazanım')];
  doc.addPage(pw.MultiPage(
    theme: fonts.theme,
    textDirection: _dir,
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(36, 30, 36, 30),
    header: (ctx) => k.header(ctx),
    footer: (ctx) => k.footer(ctx),
    build: (ctx) => [
      _studentBand(
        SchoolInfo.upper(tr('Soru soru cevap çizelgesi')),
        student?.fullName ?? tr('Eşleşmeyen kâğıt'),
        '${tr('No')} ${student?.number ?? '–'} · ${student?.className ?? exam.className} · ${exam.name}',
        [
          (tr('Puan'), _f1(r.score)),
          (tr('Net'), _f2(r.net)),
          (tr('Sıra'), '${standing.rank}/$classSize'),
          (tr('D / Y / B'), '${r.correct}/${r.wrong}/${r.blank}'),
        ],
      ),
      pw.SizedBox(height: 10),
      pw.Table(
        columnWidths: {
          0: const pw.FixedColumnWidth(36),
          1: const pw.FixedColumnWidth(54),
          2: const pw.FixedColumnWidth(66),
          3: const pw.FixedColumnWidth(56),
          if (hasOutcome) 4: const pw.FlexColumnWidth(),
        },
        border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.white, width: 1.5)),
        children: [
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: _ink),
            children: [
              for (final hd in head)
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                  child: pw.Text(hd,
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
                ),
            ],
          ),
          for (var i = 0; i < exam.questionCount; i++)
            pw.TableRow(
              decoration: pw.BoxDecoration(color: tone(r.outcomes[i])),
              children: [
                cell('${i + 1}', bold: true),
                cell(_answer(r.sheet.answers[i]), bold: true),
                cell(exam.questions[i].cancelled ? '–' : exam.questionAt(r.sheet.booklet, i).correct.map(_letter).join('/')),
                cell(outcome(r.outcomes[i])),
                if (hasOutcome) cell(exam.questions[i].outcomeCode ?? '', align: pw.TextAlign.left),
              ],
            ),
        ],
      ),
      pw.SizedBox(height: 6),
      pw.Text(tr('Yeşil: doğru · mercan: yanlış · gri: boş/iptal'), style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
    ],
  ));
}

/// Öğrenci ya da belge grubu başında ayraç sayfası: büyük ad ve içindekiler.
Future<void> addDividerPage(
  pw.Document doc, {
  required String title,
  required String subtitle,
  List<String> contents = const [],
  String? badge,
  SchoolInfo school = const SchoolInfo(),
}) async {
  final fonts = await _Fonts.load(school.fontFamily);
  doc.addPage(pw.Page(
    theme: fonts.theme,
    textDirection: _dir,
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(48),
    build: (ctx) => pw.Column(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
      if (badge != null)
        pw.Container(
          width: 70,
          height: 70,
          alignment: pw.Alignment.center,
          decoration: const pw.BoxDecoration(color: _ink, shape: pw.BoxShape.circle),
          child: pw.Text(badge, style: pw.TextStyle(color: PdfColors.white, fontSize: 22, fontWeight: pw.FontWeight.bold)),
        ),
      pw.SizedBox(height: 18),
      pw.Text(title,
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(fontSize: 26, fontWeight: pw.FontWeight.bold, color: _ink)),
      pw.SizedBox(height: 6),
      pw.Text(subtitle, textAlign: pw.TextAlign.center, style: const pw.TextStyle(fontSize: 11, color: _muted)),
      if (contents.isNotEmpty) ...[
        pw.SizedBox(height: 26),
        pw.Container(
          width: 300,
          padding: const pw.EdgeInsets.all(14),
          decoration: pw.BoxDecoration(
              color: _ivory, borderRadius: pw.BorderRadius.circular(12), border: pw.Border.all(color: _line)),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(tr('Bu bölümdeki belgeler'),
                style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink)),
            pw.SizedBox(height: 6),
            for (final (i, c) in contents.indexed)
              pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 3),
                child: pw.Text('${i + 1}. $c', style: const pw.TextStyle(fontSize: 9.5)),
              ),
          ]),
        ),
      ],
    ]),
  ));
}

/// Çift taraflı baskıda yeni bölüm ön yüzden başlasın diye boş sayfa.
void addBlankPage(pw.Document doc) => doc.addPage(pw.Page(pageFormat: PdfPageFormat.a4, build: (_) => pw.SizedBox()));
