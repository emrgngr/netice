// Kütüphane klasör ve belge türü görünümünün ekran görüntüleri.
//   flutter test tool/kutuphane_klasor_test.dart
// Çıktılar build/screenshots/klasor/*.png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/note_import.dart';
import 'package:netice/ui/bank/note_screens.dart';

import 'bank_preview_test.dart' show seedBank;
import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('kütüphane klasörleri', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use(const String.fromEnvironment('LANG_SHOT', defaultValue: 'tr'));
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('klasor');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final b = BankStore.instance;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      await seedBank(b);
    });
    final now = DateTime.now();
    final weeks = ['1. Hafta · Kuvvet', '2. Hafta · Hareket', '3. Hafta · Enerji'];
    final fs = [for (final w in weeks) b.addFolder(w, FolderKind.notes)];
    b.addFolder('Deneme 1', FolderKind.questions);
    var k = 0;
    for (final (i, f) in fs.indexed) {
      for (final part in ['Giriş', 'Temel kavramlar', 'Örnek çözümler']) {
        b.upsertNote(BankNote(
          id: 'pdf${k++}',
          subject: 'Fizik',
          grade: '9',
          topic: weeks[i].split('· ').last,
          title: '${weeks[i]} · $part',
          body: 'Bu bölüm ${weeks[i]} ders notunun "$part" kısmıdır. Kuvvet, bir cismin hareket durumunu değiştiren etkidir.',
          source: 'hafta${i + 1}.pdf',
          origin: NoteOrigin.pdf,
          folderId: f.id,
          created: now,
          updated: now,
        ));
      }
    }
    b.upsertNote(BankNote(
        id: 'w1', subject: 'Fizik', title: 'Ünite özeti', body: 'Word belgesinden gelen özet.', source: 'ozet.docx', created: now, updated: now));
    b.upsertNote(BankNote(
        id: 'x1', subject: 'Fizik', title: 'Formül tablosu', body: 'F = m·a | W = F·x', source: 'formuller.xlsx', created: now, updated: now));
    final out = Directory('build/screenshots/klasor')..createSync(recursive: true);
    Future<void> page(String name, Size size, Widget Function() builder, {int tab = 0, Future<void> Function()? after}) async {
      await shot(tester, NeticeApp(store: store, splash: false), size, 'klasor/$name', then: () async {
        tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => builder()));
        await tester.pumpAndSettle();
        if (tab > 0) {
          await tester.tap(find.byType(Tab).at(tab));
          await tester.pumpAndSettle();
        }
        await after?.call();
      });
    }

    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final th = dark ? 'gece' : 'gunduz';
      b.openNoteFolder = null;
      await page('${th}_notlar_genis', const Size(1440, 900), () => const LibraryScreen(initialTab: 1));
      await page('${th}_notlar_telefon', const Size(390, 844), () => const LibraryScreen(initialTab: 1));
      b.openNoteFolder = fs.first.id;
      await page('${th}_klasor_acik', const Size(1440, 900), () => const LibraryScreen(initialTab: 1));
      await page('${th}_ekle_menusu', const Size(390, 844), () => const LibraryScreen(initialTab: 1), after: () async {
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
      });
      await page('${th}_not_yaz', const Size(1440, 900), () => NoteEditorScreen(note: b.newNote().copyWith(origin: NoteOrigin.written)));
      await page('${th}_sorular', const Size(1440, 900), () => const LibraryScreen());
      await page('${th}_belge_ekle', const Size(1440, 900), () {
        final drafts = [
          for (var w = 1; w <= 3; w++)
            for (var p = 1; p <= 2; p++)
              NoteDraft('hafta$w.pdf', NoteOrigin.pdf, 'hafta$w · Bölüm $p', 'Bölüm metni $w-$p. Kuvvet ve hareket konusunun ders notu…'),
        ];
        return DocImportScreen(drafts: drafts);
      });
    }
    expect(out.listSync().length, greaterThan(5));
    debugDisableShadows = true;
  });
}
