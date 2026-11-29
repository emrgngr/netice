// Kütüphane › Logolar ve kitapçık oluşturucudaki logo / kapak seçimi:
//   flutter test tool/logo_preview_test.dart
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/booklet_wizard_screen.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/theme.dart';

import 'bank_preview_test.dart' show seedBank;
import 'screenshots_test.dart' show loadFonts, shot;

Uint8List logo(int r, int g, int b) {
  final im = img.Image(width: 300, height: 300, numChannels: 4)..clear(img.ColorRgba8(0, 0, 0, 0));
  img.fillCircle(im, x: 150, y: 150, radius: 145, color: img.ColorRgb8(r, g, b));
  img.fillCircle(im, x: 150, y: 150, radius: 110, color: img.ColorRgb8(255, 255, 255));
  img.fillCircle(im, x: 150, y: 150, radius: 70, color: img.ColorRgb8(246, 182, 50));
  return Uint8List.fromList(img.encodePng(im));
}

Widget _themed(Widget home, AppStore store) => StoreScope(
      store: store,
      child: MaterialApp(debugShowCheckedModeBanner: false, theme: NTheme.light(), home: home),
    );

void main() {
  testWidgets('logolar', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('logoshots');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.seedDemo();
    final b = BankStore.instance;
    late BankLogo first;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      await seedBank(b);
      first = await b.addLogo(logo(19, 37, 79), 'Atatürk Anadolu Lisesi');
      await b.addLogo(logo(4, 120, 87), 'Bilim Kursu');
    });
    final k = b.bookletById('k1')!;
    b.upsertBooklet(k.copyWith(options: k.options.copyWith(coverPage: true, coverDesign: CoverDesign.official, logoId: first.imageId)));

    const phone = Size(390, 844);
    await shot(tester, _themed(const LibraryScreen(initialTab: 4), store), phone, 'logolar_kutuphane');
    await shot(tester, _themed(BookletWizardScreen(booklet: b.bookletById('k1')), store), const Size(390, 1500), 'logolar_kitapcik',
        then: () async {
      await tester.tap(find.text('Görünüm'));
    });
    debugDisableShadows = true;
  });
}
