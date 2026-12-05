// Belgeden bölünerek alınan notlar: kartlar, bölüm sayfaları, "Bölümler" listesi.
// NOT_PDF=<pdf> flutter test tool/not_bolum_onizleme_test.dart
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/note_split.dart';
import 'package:netice/core/doc_text.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/note_original.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

Widget _themed(Widget home, AppStore store) => StoreScope(
      store: store,
      child: MaterialApp(debugShowCheckedModeBanner: false, theme: NTheme.light(), home: home),
    );

void main() {
  testWidgets('not bölümleri', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final path = Platform.environment['NOT_PDF']!;
    final name = path.split('/').last;
    final pdf = File(path).readAsBytesSync();
    final pngs = <Uint8List>[];
    await tester.runAsync(() async {
      final t = Directory.systemTemp.createTempSync('sayfa');
      await Process.run('pdftoppm', ['-r', '60', '-png', path, '${t.path}/s']);
      final files = t.listSync().whereType<File>().where((f) => f.path.endsWith('.png')).toList()..sort((a, b) => a.path.compareTo(b.path));
      pngs.addAll([for (final f in files) f.readAsBytesSync()]);
    });
    NoteBodySwitch.debugPages = (_) => Stream.fromIterable(pngs);
    final store = AppStore();
    final tmp = Directory.systemTemp.createTempSync('notbol');
    await tester.runAsync(() => store.load(dir: tmp));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    final ids = <String>[];
    late String whole;
    await tester.runAsync(() async {
      await b.load(dir: tmp);
      final doc = await b.saveDocument(pdf, name);
      final text = documentText(pdf, name).replaceAll(RegExp(r'\n{3,}'), '\n\n').trim();
      final base = name.replaceAll(RegExp(r'\.[^.]+$'), '');
      final parts = splitNoteText(text);
      var last = '';
      final now = DateTime.now();
      final notes = <BankNote>[];
      for (var i = 0; i < parts.length; i++) {
        final p = parts[i];
        var head = p.title.isNotEmpty ? p.title : partHeading(p.body);
        if (head.isEmpty && last.isNotEmpty) head = '$last (devam)';
        if (p.title.isNotEmpty || partHeading(p.body).isNotEmpty) last = head;
        notes.add(BankNote(
            id: BankStore.newId('n'),
            title: '$base · $head',
            subject: 'Ceza Hukuku',
            body: p.body,
            source: name,
            origin: NoteOrigin.pdf,
            docId: doc,
            created: now,
            updated: now));
      }
      b.addNotes(notes);
      ids.addAll(notes.map((n) => n.id));
      final w = b.newNote().copyWith(title: base, subject: 'Ceza Hukuku', body: text, source: name, origin: NoteOrigin.pdf, docId: doc);
      whole = w.id;
      await NoteBodySwitch.preparePages(notes.first);
      b.upsertNote(w);
    });
    await shot(tester, _themed(const LibraryScreen(initialTab: 1), store), const Size(1280, 900), 'bolum_kutuphane_masaustu');
    await shot(tester, _themed(const LibraryScreen(initialTab: 1), store), const Size(390, 900), 'bolum_kutuphane_telefon');
    await shot(tester, _themed(NoteViewScreen(noteId: ids[4]), store), const Size(390, 1400), 'bolum_5_3_telefon');
    await shot(tester, _themed(NoteViewScreen(noteId: ids[3]), store), const Size(1280, 1200), 'bolum_5_masaustu');
    await shot(tester, _themed(NoteViewScreen(noteId: ids[4]), store), const Size(390, 1400), 'bolum_5_3_metin', then: () async {
      await tester.tap(find.text('Metin'));
    });
    await shot(tester, _themed(NoteViewScreen(noteId: whole), store), const Size(1280, 1200), 'tum_belge_bolumler');
    await shot(tester, _themed(NoteViewScreen(noteId: whole), store), const Size(1280, 1200), 'tum_belge_7_2_git', then: () async {
      final t = find.text('7.2 Sık karıştırılan diğer çiftler');
      await tester.scrollUntilVisible(t, 80, scrollable: find.descendant(of: find.byType(ExpansionTile), matching: find.byType(Scrollable)).first);
      await tester.tap(t.first);
      await tester.pumpAndSettle();
    });
    await shot(tester, _themed(NoteViewScreen(noteId: whole), store), const Size(390, 1100), 'tum_belge_metin_9_git', then: () async {
      await tester.tap(find.text('Metin'));
      await tester.pumpAndSettle();
      final t = find.descendant(of: find.byType(ExpansionTile), matching: find.text('9. Örnek Olaylar'));
      await tester.scrollUntilVisible(t, 80, scrollable: find.descendant(of: find.byType(ExpansionTile), matching: find.byType(Scrollable)).first);
      await tester.tap(t.first);
      await tester.pumpAndSettle();
    });
    debugDisableShadows = true;
  });
}
