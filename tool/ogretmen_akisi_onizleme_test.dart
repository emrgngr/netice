// "Konudan sınava" öğretmen akışı ekranlarının önizlemesi.
//   flutter test tool/ogretmen_akisi_onizleme_test.dart
// Çıktılar build/screenshots/akis_*.png ve build/screenshots/akis_not.pdf.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/ai_note.dart';
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/question_style.dart';
import 'package:netice/bank/svg_figure.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/reports/notes_pdf.dart';
import 'package:netice/ui/bank/ai_note_screen.dart';
import 'package:netice/ui/bank/ai_questions_screen.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/bank/style_picker.dart';
import 'package:netice/ui/bank/topic_to_exam_screen.dart';
import 'package:netice/ui/home_screen.dart' show TopicToExamCard;
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

const _svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 320 200">'
    '<polygon points="20,180 300,180 120,30" fill="#E8F7F1" stroke="#222" stroke-width="2"/>'
    '<text x="10" y="196" font-family="sans-serif" font-size="15">A</text>'
    '<text x="302" y="196" font-family="sans-serif" font-size="15">B</text>'
    '<text x="116" y="24" font-family="sans-serif" font-size="15">C</text>'
    '<text x="44" y="172" font-family="sans-serif" font-size="14">50°</text>'
    '<text x="250" y="172" font-family="sans-serif" font-size="14">x</text>'
    '<text x="112" y="62" font-family="sans-serif" font-size="14">70°</text></svg>';

void main() {
  testWidgets('öğretmen akışı ekranları', timeout: const Timeout(Duration(minutes: 4)), (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore();
    final tmp = Directory.systemTemp.createTempSync('akis');
    await tester.runAsync(() => store.load(dir: tmp));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.school = store.school.copyWith(teacher: 'Ayşe Kaya', name: 'Atatürk Anadolu Lisesi');
    final b = BankStore.instance;
    await tester.runAsync(() => b.load(dir: tmp));
    await tester.runAsync(() => AiUsage.instance.load(dir: tmp));

    final note = parseAiNote({
      'title': 'Fotosentez ve Işığın Etkisi',
      'intro': 'Fotosentez, yeşil bitkilerin ışık enerjisini kullanarak karbondioksit ve sudan besin ürettiği süreçtir [1].',
      'sections': [
        {'heading': 'Fotosentez nedir', 'body': 'Fotosentez kloroplastlarda gerçekleşir [2]. Işık enerjisi, glikozdaki kimyasal enerjiye dönüşür [1, 2].\n• Girdiler: karbondioksit, su, ışık\n• Ürünler: glikoz, oksijen'},
        {'heading': 'Işığın etkisi', 'body': 'Işık şiddeti arttıkça fotosentez hızı belli bir sınıra kadar artar [3].\n1. Düşük ışıkta hız düşüktür\n2. Doyma noktasından sonra hız sabitlenir'},
        {'heading': 'Diğer etmenler', 'body': 'Sıcaklık, karbondioksit miktarı ve su da fotosentez hızını etkiler [3].'},
      ],
      'key_terms': [
        {'term': 'Klorofil', 'definition': 'Işığı soğuran yeşil pigment'},
        {'term': 'Kloroplast', 'definition': 'Fotosentezin gerçekleştiği organel'},
      ],
      'summary': ['Fotosentezde ışık enerjisi kimyasal enerjiye dönüşür.', 'Işık, sıcaklık ve CO₂ hızı etkiler.'],
      'sources': [
        {'title': 'Biyoloji 9 Ders Kitabı, 3. ünite', 'url': '', 'material': true},
        {'title': 'Photosynthesis', 'url': 'https://www.britannica.com/science/photosynthesis', 'page_age': '2025'},
        {'title': 'Fotosentez hızını etkileyen faktörler', 'url': 'https://ogmmateryal.eba.gov.tr/', 'page_age': '2024'},
      ],
    }, const AiNoteOptions(topic: 'Fotosentez', subject: 'Biyoloji', grade: '9. sınıf'), author: 'Ayşe Kaya');
    b.upsertNote(note);
    b.upsertStyle(MyStyle(
      id: 'st1',
      name: '9. sınıf deneme tarzım',
      description: 'Kökler 2–3 cümlelik günlük hayat senaryosuyla başlar; her testte 2 grafik sorusu.',
      examples: '1) Ali, saksıdaki bitkisini karanlık bir odaya koyuyor…\nA) … B) … C) … D) …',
      choices: 4,
      formats: const ['context', 'data'],
      figures: true,
      created: DateTime(2026),
    ));
    final draft = BankQuestion(
      id: 'q1',
      subject: 'Matematik',
      topic: 'Üçgende açılar',
      type: QuestionType.multiple,
      text: 'Şekildeki ABC üçgeninde verilenlere göre x kaç derecedir?',
      choices: const ['50', '60', '70', '80'],
      correct: const {1},
      solution: 'İç açılar toplamı 180°: 50 + 70 + x = 180, x = 60.',
      cognitive: CognitiveLevel.apply,
      created: DateTime(2026),
      updated: DateTime(2026),
    );
    final png = await tester.runAsync(() => _svgPng());
    final q = png == null ? draft : draft.copyWith(imageId: await tester.runAsync(() => b.saveImage(png)));

    Widget app(Widget home, bool dark) => StoreScope(
        store: store, child: MaterialApp(debugShowCheckedModeBanner: false, theme: dark ? NTheme.dark() : NTheme.light(), home: home));
    for (final dark in [false, true]) {
      final n = dark ? '_gece' : '';
      await shot(tester, app(const Scaffold(body: Padding(padding: EdgeInsets.all(16), child: TopicToExamCard())), dark), const Size(390, 200), 'akis_0_pano_karti$n');
      await shot(tester, app(const TopicToExamScreen(), dark), const Size(390, 900), 'akis_1_konudan_sinava$n');
      await shot(tester, app(const AiNoteScreen(topic: 'Fotosentez ve ışığın etkisi', subject: 'Biyoloji', grade: '9. sınıf'), dark), const Size(390, 2400), 'akis_2_not_hazirla$n');
      await shot(tester, app(NoteViewScreen(noteId: note.id), dark), const Size(390, 2600), 'akis_3_not_goster$n');
      await shot(tester, app(AiQuestionsScreen(noteId: note.id, initialDrafts: [q]), dark), const Size(390, 3200), 'akis_4_soru_tarzi$n');
      await shot(tester, app(MyStyleEditor(style: b.myStyles.first), dark), const Size(390, 1500), 'akis_5_tarzim$n');
      await shot(tester, app(TopicToExamScreen(noteId: note.id), dark), const Size(390, 1500), 'akis_6_akis_adimlari$n');
    }
    await shot(tester, app(TopicToExamScreen(noteId: note.id), false), const Size(1280, 1100), 'akis_7_masaustu');
    await shot(tester, app(NoteEditorScreen(note: note, isNew: false), false), const Size(390, 2200), 'akis_8_not_duzenle');
    // Web sitesi görselleri (web-sitesi/img/pc_konudan_sinav.jpg, tel_sekilli_soru.jpg).
    await shot(tester, app(TopicToExamScreen(noteId: note.id), false), const Size(1280, 800), 'site_pc_konudan_sinav');
    await shot(tester, app(AiQuestionsScreen(noteId: note.id, initialDrafts: [q]), false), const Size(390, 844), 'site_tel_sekilli_soru',
        then: () async {
      await tester.scrollUntilVisible(find.text(q.text), 300, scrollable: find.byType(Scrollable).first);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -260));
    });
    final pdf = await tester.runAsync(() => buildNoteDocumentPdf(note: note, school: store.school, image: (_) => null));
    Directory('build/screenshots').createSync(recursive: true);
    File('build/screenshots/akis_not.pdf').writeAsBytesSync(pdf!);
  });
}

Future<Uint8List?> _svgPng() async {
  // Testte Printing.raster yok; önizleme için SVG pdftoppm ile çizilir.
  try {
    final dir = Directory.systemTemp.createTempSync('svg');
    final pdfFile = File('${dir.path}/f.pdf');
    final doc = await svgPdf(_svg);
    pdfFile.writeAsBytesSync(doc);
    final r = await Process.run('pdftoppm', ['-png', '-r', '144', '-singlefile', pdfFile.path, '${dir.path}/f']);
    if (r.exitCode != 0) return null;
    return File('${dir.path}/f.png').readAsBytesSync();
  } catch (_) {
    return null;
  }
}
