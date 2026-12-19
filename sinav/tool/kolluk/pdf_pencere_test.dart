// PDF penceresi (Önizle · Yazdır · İndir) ekran görüntüleri → build/pdf_pencere/*.png
// flutter test tool/kolluk/pdf_pencere_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/pdf_kota.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/pdf_export_sheet.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('pdf penceresi', (tester) async {
    await loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    PdfKota.instance.debugSet();
    final p = demoProgress()..activeExam = AppFlavor.defaultExam;
    const tel = Size(400, 860);
    final ders = kollukMevzuat.first;
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, KollukDersScreen(subject: ders)), tel, '../pdf_pencere/ders_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('kders-pdf')));
        await tester.pumpAndSettle();
      });
      final t = kollukTutanaklari().first;
      await shot(
        tester,
        app(p, night, Builder(builder: (c) => Scaffold(body: Center(child: FilledButton(onPressed: () => PdfExport.document(c, t.ad, t.pdfBloklari({})), child: const Text('aç')))))),
        tel,
        '../pdf_pencere/tutanak_$m',
        then: () async {
          await tester.tap(find.text('aç'));
          await tester.pumpAndSettle();
        },
      );
    }
  });
}
