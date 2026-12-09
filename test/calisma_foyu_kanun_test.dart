import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/worksheet_screen.dart';
import 'package:netice/ui/zoom_view.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/worksheet_parts.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/pdf_pages.dart';
import 'package:netice/reports/notes_pdf.dart';

/// Kanun metni gibi çok uzun notlar: föy hızlı ve doğrusal oluşmalı
/// (eski kod her satırda metnin tamamını kopyalıyor, telefonda uygulama
/// kapanıyordu); bölüm (madde) seçilebilmeli; sayfa tahmini makul olmalı.
String kanun(int maddeler) {
  final b = StringBuffer('TÜRK CEZA KANUNU\r\nKanun Numarası\t: 5237\r\nKabul Tarihi\t: 26/9/2004\r\n\r\n');
  for (var i = 1; i <= maddeler; i++) {
    b.write('Madde $i – (1) Ceza Kanununun amacı; kişi hak ve özgürlüklerini, kamu düzen ve güvenliğini, hukuk devletini, '
        'kamu sağlığını ve çevreyi, toplum barışını korumak, suç işlenmesini önlemektir.\r\n');
    b.write('(2) Kanunun açıkça suç saymadığı bir fiil için kimseye ceza verilemez ve güvenlik tedbiri uygulanamaz. '
        'Kanunda yazılı cezalardan başka bir ceza ve güvenlik tedbirine hükmolunamaz.\r\n');
    b.write('a) Kamu görevlisi: Kamusal faaliyetin yürütülmesine atama veya seçilme yoluyla katılan kişi,\r\n\r\n\r\n');
  }
  return b.toString();
}

BankNote note(String body) =>
    BankNote(id: 'k', subject: 'Hukuk', topic: 'TCK', title: 'Türk Ceza Kanunu', body: body, created: DateTime(2026), updated: DateTime(2026));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('kanun maddeleri föy bölümleri olur, seçilenler föye girer', () {
    final n = note(kanun(345));
    final parts = worksheetPartsOf(n);
    expect(parts.first.title, 'Madde 1–20');
    expect(parts.first.start, 0); // kanun adı ilk bölümde kalır
    expect(parts.last.title, contains('345'));
    final picked = noteWithParts(n, parts, {0, 1});
    expect(picked.body, startsWith('TÜRK CEZA KANUNU'));
    expect(picked.body, contains('Madde 40 –'));
    expect(picked.body.contains('Madde 41 –'), isFalse);
    expect(identical(noteWithParts(n, parts, {for (var i = 0; i < parts.length; i++) i}), n), isTrue);
    // Kısa notta bölüm seçimi yok.
    expect(worksheetPartsOf(note('Kısa not')), isEmpty);
  });

  test('başlıksız ve maddesiz uzun metin eşit parçalara bölünür', () {
    final n = note([for (var i = 0; i < 3000; i++) 'Paragraf $i bir iki üç dört beş altı yedi sekiz dokuz on.'].join('\n'));
    final parts = worksheetPartsOf(n);
    expect(parts.length, greaterThan(3));
    expect(parts.first.start, 0);
    expect(parts.last.end, n.body.length);
    for (var i = 1; i < parts.length; i++) {
      expect(parts[i].start, parts[i - 1].end);
    }
  });

  test('çok uzun kanun notundan föy ve belge hızlı oluşur', () async {
    final n = note(kanun(1000)); // ~400.000 karakter
    final sw = Stopwatch()..start();
    final foy = await buildNotesPdf(title: 'Föy', school: const SchoolInfo(), sections: [NotesSection('', [n])], image: (_) => null);
    final pages = pdfPageCount(foy)!;
    expect(pages, greaterThan(60));
    // Tahmin gerçek sayfa sayısına yakın olmalı (ekrandaki "≈ N sayfa").
    final est = estimateWorksheetPages([n]);
    // ignore: avoid_print
    print('kanun: ${n.body.length} karakter, ${'\n'.allMatches(n.body).length} satır, $pages sayfa, tahmin $est');
    expect(est, inInclusiveRange(pages * 0.6, pages * 1.5));
    final doc = await buildNoteDocumentPdf(note: n, school: const SchoolInfo(), image: (_) => null,
        options: const WorksheetOptions(scale: 0.85, noteLines: 4));
    expect(pdfPageCount(doc)!, greaterThan(40));
    // Eski kod bu notta (satır başına tüm metni kopyalayarak) çok daha yavaştı.
    expect(sw.elapsed, lessThan(const Duration(seconds: 60)));
  }, timeout: const Timeout(Duration(minutes: 3)));

  testWidgets('çok uzun notta föy kendiliğinden oluşmaz, bölüm seçilir', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final n = note(kanun(1000));
    await tester.pumpWidget(StoreScope(
      store: AppStore(),
      child: MaterialApp(home: WorksheetScreen(title: 'Çalışma föyü', notes: [n])),
    ));
    await tester.pump();
    // Uyarı kartı: önizleme (PDF üretimi) başlamaz.
    expect(find.byType(ZoomPdfPreview), findsNothing);
    expect(find.textContaining('çok uzun'), findsOneWidget);

    // Bölüm penceresi: hiçbirini seçip yalnız ilk 20 maddeyi seç.
    await tester.tap(find.text('Bölümleri seç'));
    await tester.pumpAndSettle();
    expect(find.text('Madde 1–20'), findsOneWidget);
    await tester.tap(find.text('Hiçbiri'));
    await tester.pump();
    await tester.tap(find.text('Madde 1–20'));
    await tester.pump();
    await tester.tap(find.text('Tamam'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ZoomPdfPreview), findsOneWidget);
    expect(find.textContaining('çok uzun'), findsNothing);
  });
}
