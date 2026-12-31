// Kilitli karne ve dönem raporu önizlemesi: ekran görüntüleri.
//   FLUTTER_ROOT=... flutter test tool/pro_onizleme_ekran_test.dart [--dart-define=LANG_SHOT=en] [--dart-define=THEMES=light]
// PDF sayfaları pdftoppm ile çizilir. Çıktılar build/screenshots/pro_onizleme/.
// ignore_for_file: implementation_imports
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/pro_preview_screen.dart';
import 'package:printing/printing.dart';
import 'package:printing/src/interface.dart';

import 'screenshots_test.dart' show loadFonts, shot;

class _Pdftoppm extends PrintingPlatform {
  @override
  Stream<PdfRaster> raster(Uint8List document, List<int>? pages, double dpi) async* {
    final dir = Directory.systemTemp.createTempSync('pro_onizleme');
    final pdf = File('${dir.path}/a.pdf')..writeAsBytesSync(document);
    Process.runSync('pdftoppm', ['-r', '$dpi', '-f', '1', '-l', '1', '-singlefile', '-png', pdf.path, '${dir.path}/a']);
    final im = img.decodePng(File('${dir.path}/a.png').readAsBytesSync())!.convert(numChannels: 4);
    yield PdfRaster(im.width, im.height, im.getBytes(order: img.ChannelOrder.rgba));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('kilitli önizleme', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    debugDisableShadows = false;
    PrintingPlatform.instance = _Pdftoppm();
    AppStore.proFreeOnThisPlatform = false;
    AppStore.showDemoNotice = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/pro_onizleme').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('pro_onizleme')));
    store
      ..onboardingDone = true
      ..ratePrompted = true
      ..trialStart = DateTime.now().subtract(const Duration(days: 40))
      ..trialNoticeSeen = 2
      ..hidePromo(const Duration(days: 3650));
    final exam = store.exams.firstWhere((e) => !e.kidForm && !e.isMultiSubject && store.resultsOf(e).length > 5);

    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final (device, size) in [('telefon', const Size(360, 780)), ('masaustu', const Size(1366, 860))]) {
        for (final (name, open, chip) in <(String, Future<void> Function(BuildContext), int)>[
          ('karne', (c) => openCardsPreview(c, exam), 0),
          ('donem_not', openTermReport, 0),
          ('donem_karne', openTermReport, 1),
          ('donem_takip', openTermReport, 2),
        ]) {
          await shot(tester, NeticeApp(store: store, splash: false), size, 'pro_onizleme/${lang}_${theme}_${device}_$name', then: () async {
            Future<void> settle() async {
              for (var i = 0; i < 25; i++) {
                await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
                await tester.pump(const Duration(milliseconds: 60));
              }
            }

            open(tester.state<NavigatorState>(find.byType(Navigator).first).context);
            await settle();
            if (chip > 0) {
              await tester.tap(find.byType(ChoiceChip).at(chip));
              await settle();
            }
          });
        }
      }
    }
    debugDisableShadows = true;
  });
}
