// Belgeden alınan notun "Orijinal belge" / "Metin" görünümü.
// NOT_PDF=<pdf> NOT_SAYFALAR=<pdftoppm png klasörü> flutter test tool/not_orijinal_onizleme_test.dart
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/doc_text.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/folders.dart';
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
  testWidgets('not orijinal görünüm', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final env = Platform.environment;
    final pdf = File(env['NOT_PDF'] ?? 'test/fixtures/harf_aralikli.pdf').readAsBytesSync();
    // Sayfalar önceden pdftoppm ile görsele çevrilir (Printing.raster test ortamında yok).
    final pages = <int, List<Uint8List>>{};
    Future<void> render(Uint8List pdf) async {
      final t = Directory.systemTemp.createTempSync('sayfa');
      File('${t.path}/b.pdf').writeAsBytesSync(pdf);
      await Process.run('pdftoppm', ['-r', '90', '-png', '-l', '3', '${t.path}/b.pdf', '${t.path}/s']);
      final files = t.listSync().whereType<File>().where((f) => f.path.endsWith('.png')).toList()..sort((a, b) => a.path.compareTo(b.path));
      pages[pdf.length] = [for (final f in files) f.readAsBytesSync()];
    }

    NoteBodySwitch.debugPages = (pdf) => Stream.fromIterable(pages[pdf.length] ?? const []);
    final store = AppStore();
    final tmp = Directory.systemTemp.createTempSync('notorj');
    await tester.runAsync(() => store.load(dir: tmp));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    late String id;
    final ids = <String>[];
    await tester.runAsync(() async {
      await b.load(dir: tmp);
      const name = 'mesleki-yazisma-1-hafta-ogrenci-ders-notu.pdf';
      final doc = await b.saveDocument(pdf, name);
      await render(pdf);
      final n = b.newNote().copyWith(
          title: 'Mesleki Yazışma 1. Hafta', subject: 'Mesleki Yazışma', body: documentText(pdf, name), source: name, docId: doc);
      b.upsertNote(n);
      id = n.id;
      for (final (file, title) in [('ornek_not.docx', 'Mesleki Yazışma 2. Hafta'), ('ornek_tablo.xlsx', '9-A not çizelgesi')]) {
        final bytes = File('test/fixtures/$file').readAsBytesSync();
        final d = await b.saveDocument(bytes, file);
        final m = b.newNote().copyWith(title: title, body: documentText(bytes, file), source: file, origin: NoteOrigin.ofFile(file), docId: d);
        b.upsertNote(m);
        ids.add(m.id);
        await render((await NoteBodySwitch.prepare(m))!);
      }
    });
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(390, 1500), 'not_orijinal');
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(390, 1100), 'not_metin', then: () async {
      await tester.tap(find.text('Metin'));
    });
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(1280, 900), 'not_orijinal_masaustu');
    await shot(tester, _themed(NoteViewScreen(noteId: ids[0]), store), const Size(390, 1300), 'not_word');
    await shot(tester, _themed(NoteViewScreen(noteId: ids[1]), store), const Size(390, 1100), 'not_excel');
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(390, 1500), 'not_akis', then: () async {
      await tester.tap(find.text('Bu nottan sınava'));
    });
    // Kategoriler: ders › hafta alt klasörleri ve arşiv.
    late String week;
    await tester.runAsync(() async {
      final ders = b.addFolder('Mesleki Yazışma', FolderKind.notes);
      final w1 = b.addFolder('1. Hafta', FolderKind.notes, parentId: ders.id);
      b.addFolder('2. Hafta', FolderKind.notes, parentId: ders.id);
      b.addFolder('3. Hafta', FolderKind.notes, parentId: ders.id);
      b.addFolder('Anayasa Hukuku', FolderKind.notes);
      b.addFolder('Ceza Hukuku', FolderKind.notes);
      b.moveNotes([id, ...ids], w1.id);
      final old = b.newNote().copyWith(title: 'Geçen yılın özeti', body: 'Eski not', folderId: ders.id);
      b.upsertNote(old);
      b.archiveNotes([old.id]);
      week = w1.id;
    });
    b.openNoteFolder = week;
    await shot(tester, _themed(const LibraryScreen(initialTab: 1), store), const Size(390, 900), 'not_klasorler');
    b.openNoteFolder = archiveKey;
    await shot(tester, _themed(const LibraryScreen(initialTab: 1), store), const Size(390, 700), 'not_arsiv');
    b.openNoteFolder = null;
    debugDisableShadows = true;
  });
}
