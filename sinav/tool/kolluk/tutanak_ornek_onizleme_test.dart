// Örnek tutanaklar: ekran görüntüleri + 186 örneğin Word (.docx) dosyası
// → build/kolluk_tutanak_ornek/
// flutter test tool/kolluk/tutanak_ornek_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/kolluk_tutanak_ornek.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_tutanak_ornek_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('örnek tutanaklar', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final ornek = (await tester.runAsync(kollukTutanakOrnekleri))!;
    final d = Directory('build/kolluk_tutanak_ornek')..createSync(recursive: true);
    final p = demoProgress()..setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123456', 'kurum': 'Ankara İl Emniyet Müdürlüğü', 'birim': 'Kızılay Polis Merkezi Amirliği'});
    final hepsi = kollukTutanaklari();
    final ust = hepsi.firstWhere((t) => t.id == 'ust');
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, const KollukTutanakScreen()), const Size(390, 1100), '../kolluk_tutanak_ornek/tel_kart_$m', then: () async {
        await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'üst ve eşya');
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('tutanak-ust')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(p, night, KollukTutanakOrnekEkrani(t: ust, ornekler: ornek['ust']!)), const Size(390, 2000), '../kolluk_tutanak_ornek/tel_ornek_$m');
      final y = hepsi.firstWhere((t) => t.id == 'yakalama');
      await shot(tester, app(p, night, KollukTutanakOrnekEkrani(t: y, ornekler: ornek['yakalama']!)), const Size(1300, 1500), '../kolluk_tutanak_ornek/pc_ornek_$m');
    }
    debugDisableShadows = true;

    // Tüm örneklerin Word dosyaları, tutanak sırasıyla.
    var no = 0;
    for (final t in hepsi) {
      no++;
      for (final (i, o) in ornek[t.id]!.indexed) {
        final b = o.belge(t);
        File('${d.path}/word/${no.toString().padLeft(2, '0')}_${b.dosyaAdi}_ornek${i + 1}.docx')
          ..createSync(recursive: true)
          ..writeAsBytesSync(b.docx());
      }
    }
  });
}
