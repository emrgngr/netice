import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/library.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/note_summary_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

void main() {
  final data = <String, dynamic>{
    'summary': [
      {'heading': 'Kuruluş', 'points': ['Osmanlı 1299\'da Söğüt\'te kuruldu.', 'Bursa ilk başkenttir.']},
    ],
    'haps': [
      {'title': 'İlk para', 'text': 'Orhan Bey döneminde basıldı.'},
    ],
    'terms': [
      {'term': 'Tımar', 'meaning': 'Toprak düzeni.'},
    ],
    'mnemonic': 'SÖBE',
    'questions': [
      {'question': 'İlk başkent?', 'options': ['Bursa', 'Edirne', 'İznik', 'Söğüt', 'Bilecik'], 'answer': 0, 'explanation': 'Bursa 1326.'},
    ],
  };

  test('özet modeli ve JSON', () {
    final s = NoteSummary(noteId: 'n1', title: 'Osmanlı', depth: 'orta', created: DateTime(2026), data: data);
    final back = NoteSummary.fromJson(s.toJson());
    expect(back.sections.single.$1, 'Kuruluş');
    expect(back.haps.single.$1, 'İlk para');
    expect(back.questions.single.$2.length, 5);
    expect(back.toText(), contains('Akılda tut: SÖBE'));
    expect(back.isEmpty, isFalse);
  });

  testWidgets('özet ekranı: bölüm, kavram, soru cevaplama', (t) async {
    t.view.physicalSize = const Size(1200, 2600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final note = LibraryNote(id: 'n1', title: 'Osmanlı', body: 'metin', file: '', created: DateTime(2026));
    final s = NoteSummary(noteId: 'n1', title: 'Osmanlı', depth: 'orta', created: DateTime(2026), data: data);
    final p = Progress(persist: false)..loaded = true;
    for (final dark in [false, true]) {
      await t.pumpWidget(ProgressScope(
        progress: p,
        child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: NoteSummaryScreen(note: note, summary: s)),
      ));
      expect(find.text('Kuruluş'), findsOneWidget);
      expect(find.textContaining('hap kartıyla çalış'), findsOneWidget);
      expect(find.text('SÖBE'), findsOneWidget);
    }
    await t.tap(find.text('A) Bursa'));
    await t.pump();
    expect(find.text('Doğru!'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
