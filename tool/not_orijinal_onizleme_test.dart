// Belgeden alınan notun "Orijinal belge" / "Metin" görünümü.
// NOT_PDF=<pdf> NOT_SAYFALAR=<pdftoppm png klasörü> flutter test tool/not_orijinal_onizleme_test.dart
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/doc_text.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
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
    final dir = env['NOT_SAYFALAR'];
    final pngs = dir == null
        ? <Uint8List>[]
        : (Directory(dir).listSync().whereType<File>().where((f) => f.path.endsWith('.png')).toList()..sort((a, b) => a.path.compareTo(b.path)))
            .map((f) => f.readAsBytesSync())
            .toList();
    NoteBodySwitch.debugPages = (_) => Stream.fromIterable(pngs);
    final store = AppStore();
    final tmp = Directory.systemTemp.createTempSync('notorj');
    await tester.runAsync(() => store.load(dir: tmp));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    late String id;
    await tester.runAsync(() async {
      await b.load(dir: tmp);
      const name = 'mesleki-yazisma-1-hafta-ogrenci-ders-notu.pdf';
      final doc = await b.saveDocument(pdf, name);
      final n = b.newNote().copyWith(
          title: 'Mesleki Yazışma 1. Hafta', subject: 'Mesleki Yazışma', body: documentText(pdf, name), source: name, docId: doc);
      b.upsertNote(n);
      id = n.id;
    });
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(390, 1500), 'not_orijinal');
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(390, 1100), 'not_metin', then: () async {
      await tester.tap(find.text('Metin'));
    });
    await shot(tester, _themed(NoteViewScreen(noteId: id), store), const Size(1280, 900), 'not_orijinal_masaustu');
    debugDisableShadows = true;
  });
}
