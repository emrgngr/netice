
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'app_info.dart';
import 'format.dart';
import 'history.dart';
import 'native.dart';

const kindNames = {
  'temizlik': 'Önbellek temizlendi',
  'cerez': 'Çerez silindi',
  'kutuya': 'Kutuya taşındı',
  'bosalt': 'Kalıcı silindi',
  'geri': 'Geri getirildi',
  'klasor': 'Boş klasör silindi',
};

/// Seçilen tarih aralığının temizlik raporu (kurumlar için imzalı alt bölüm).
Future<Uint8List> buildReport(Prefs prefs, List<HistoryItem> items, DateTime from, List<DiskInfo> disks) async {
  Future<pw.Font> f(String w) async =>
      pw.Font.ttf(await rootBundle.load('assets/fonts/PlusJakartaSans_$w.ttf'));
  final base = await f('400Regular'), bold = await f('700Bold');
  final logo = pw.MemoryImage((await rootBundle.load('assets/brand/simge.png')).buffer.asUint8List());
  const ink = PdfColor.fromInt(0xFF0F1B3D), em = PdfColor.fromInt(0xFF047857), sub = PdfColor.fromInt(0xFF55606F);
  final now = DateTime.now();
  final freed = items.where((i) => i.frees).fold(0, (a, b) => a + b.size);
  final moved = items.where((i) => i.kind == 'kutuya').fold(0, (a, b) => a + b.size);
  final doc = pw.Document(title: 'Temizlik raporu', author: appName);
  pw.Widget info(String k, String v) => pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(children: [
        pw.SizedBox(width: 95, child: pw.Text(k, style: const pw.TextStyle(color: sub, fontSize: 10))),
        pw.Expanded(child: pw.Text(v.isEmpty ? '-' : v, style: pw.TextStyle(font: bold, fontSize: 10.5))),
      ]));
  pw.Widget box(String k, String v) => pw.Expanded(
      child: pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
              color: const PdfColor.fromInt(0xFFE3F3EC), borderRadius: pw.BorderRadius.circular(10)),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(v, style: pw.TextStyle(font: bold, fontSize: 17, color: em)),
            pw.Text(k, style: const pw.TextStyle(fontSize: 9.5, color: sub)),
          ])));
  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4, margin: const pw.EdgeInsets.all(40),
    theme: pw.ThemeData.withFont(base: base, bold: bold).copyWith(
        defaultTextStyle: pw.TextStyle(font: base, fontSize: 10.5, color: ink)),
    footer: (c) => pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
      pw.Text('$appName $appVersion · $appSite', style: const pw.TextStyle(fontSize: 8.5, color: sub)),
      pw.Text('${c.pageNumber} / ${c.pagesCount}', style: const pw.TextStyle(fontSize: 8.5, color: sub)),
    ]),
    build: (_) => [
      pw.Row(children: [
        pw.Image(logo, width: 44),
        pw.SizedBox(width: 12),
        pw.Expanded(
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          if (prefs.org.isNotEmpty) pw.Text(prefs.org, style: pw.TextStyle(font: bold, fontSize: 12)),
          pw.Text('Bilgisayar temizlik raporu', style: pw.TextStyle(font: bold, fontSize: 19)),
        ])),
      ]),
      pw.SizedBox(height: 16),
      info('Bilgisayar', prefs.device),
      info('Dönem', '${day(from)} - ${day(now)}'),
      info('Rapor tarihi', dayTime(now)),
      for (final d in disks)
        info('Disk ${d.root}', '${bytes(d.free)} boş, ${bytes(d.total)} toplam (%${(d.ratio * 100).round()} dolu)'),
      pw.SizedBox(height: 14),
      pw.Row(children: [
        box('Açılan yer', bytes(freed)),
        pw.SizedBox(width: 10),
        box('Kutuya taşınan', bytes(moved)),
        pw.SizedBox(width: 10),
        box('Yapılan işlem', count(items.length)),
      ]),
      pw.SizedBox(height: 16),
      if (items.isEmpty) pw.Text('Bu dönemde işlem yapılmadı.'),
      if (items.isNotEmpty)
        pw.TableHelper.fromTextArray(
          headers: ['Tarih', 'İşlem', 'Ne', 'Dosya', 'Boyut', 'Atlanan'],
          data: [
            for (final i in items)
              [dayTime(i.at), kindNames[i.kind] ?? i.kind, i.title, count(i.count), bytes(i.size), count(i.skipped)]
          ],
          headerStyle: pw.TextStyle(font: bold, fontSize: 9.5, color: PdfColors.white),
          headerDecoration: const pw.BoxDecoration(color: em),
          cellStyle: const pw.TextStyle(fontSize: 9.5),
          cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
          border: const pw.TableBorder(
              horizontalInside: pw.BorderSide(color: PdfColor.fromInt(0xFFE3DFD3), width: .7)),
          columnWidths: const {
            0: pw.FixedColumnWidth(88), 1: pw.FixedColumnWidth(104), 2: pw.FlexColumnWidth(),
            3: pw.FixedColumnWidth(46), 4: pw.FixedColumnWidth(54), 5: pw.FixedColumnWidth(48),
          },
        ),
      pw.SizedBox(height: 10),
      pw.Text(
          'Atlanan dosyalar o sırada başka bir program tarafından kullanıldığı için silinmedi. '
          'Kutuya taşınan dosyalar geri getirilebilir ve kutu boşaltılana kadar yer kaplar.',
          style: const pw.TextStyle(fontSize: 8.5, color: sub)),
      pw.SizedBox(height: 34),
      pw.Row(mainAxisAlignment: pw.MainAxisAlignment.end, children: [
        pw.Column(children: [
          pw.Text(prefs.person.isEmpty ? 'İşlemi yapan' : prefs.person, style: pw.TextStyle(font: bold)),
          pw.SizedBox(height: 26),
          pw.Container(width: 150, height: .8, color: sub),
          pw.SizedBox(height: 3),
          pw.Text('İmza', style: const pw.TextStyle(fontSize: 9, color: sub)),
        ])
      ]),
    ],
  ));
  return doc.save();
}
