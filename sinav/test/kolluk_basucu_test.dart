import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/kolluk_basucu.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/kolluk_basucu_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget home, {bool dark = false}) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: home),
    );

void main() {
  test('teşkilatlar: tekil, her kategoride en az bir, konu ve sınavlar geçerli', () {
    final ids = kollukTeskilatlari.map((t) => t.id).toList();
    expect(ids.toSet().length, ids.length);
    for (final k in TeskilatKategori.values) {
      expect(kollukTeskilatlari.where((t) => t.kategori == k), isNotEmpty, reason: k.name);
    }
    for (final t in kollukTeskilatlari) {
      expect(t.yetkiler, isNotEmpty, reason: t.id);
      expect(t.mevzuat, isNotEmpty, reason: t.id);
      for (final k in t.konular) {
        expect(Content.topic(k), isNotNull, reason: '${t.id}: $k');
      }
      for (final e in t.sinavlar) {
        expect(Content.exams.any((x) => x.id == e), isTrue, reason: '${t.id}: $e');
      }
      if (t.rol.isNotEmpty) expect(kollukRolleri.any((r) => r.id == t.rol), isTrue, reason: t.id);
      // Her yetki dayanağıyla (parantez içinde madde) yazılır.
      for (final y in t.yetkiler) {
        expect(RegExp(r'\(.*m\. ').hasMatch(y), isTrue, reason: y);
      }
    }
  });

  test('hatalar ve yanlışlar: tekil, dayanaklı, geçerli konu ve teşkilat', () {
    expect(kollukHatalari.length, greaterThanOrEqualTo(60));
    expect(yanlisBilinenler.length, greaterThanOrEqualTo(45));
    expect(kollukHatalari.where((h) => h.yer == HataYeri.masa).length, greaterThanOrEqualTo(20));
    final ids = [...kollukHatalari.map((h) => h.id), ...yanlisBilinenler.map((y) => y.id)];
    expect(ids.toSet().length, ids.length);
    final tesk = kollukTeskilatlari.map((t) => t.id).toSet();
    for (final h in kollukHatalari) {
      expect(Content.topic(h.konu), isNotNull, reason: h.id);
      expect(h.dayanak, contains('m. '), reason: h.id);
      expect(tesk.containsAll(h.teskilatlar), isTrue, reason: h.id);
      expect('${h.hata}${h.dogru}'.contains('POMEM'), isFalse);
    }
    for (final y in yanlisBilinenler) {
      expect(Content.topic(y.konu), isNotNull, reason: y.id);
      expect(y.dayanak, contains('m. '), reason: y.id);
      expect(tesk.containsAll(y.teskilatlar), isTrue, reason: y.id);
    }
    // Her teşkilatın en az bir hatası ya da yanlışı vardır.
    for (final t in kollukTeskilatlari) {
      expect(kollukHatalari.any((h) => h.teskilatlar.contains(t.id)) || yanlisBilinenler.any((y) => y.teskilatlar.contains(t.id)), isTrue, reason: t.id);
    }
  });

  test('doğru mu yanlış mı testi: iki şık, doğru cevap', () {
    for (var seed = 0; seed < 10; seed++) {
      final qs = yanlisTesti(20, seed: seed);
      expect(qs.length, 20);
      for (final q in qs) {
        expect(q.options.length, 2);
        expect(q.answer, q.id.endsWith('_d') ? 0 : 1);
      }
    }
    expect(kollukHataHaplari().length, kollukHatalari.length);
  });

  testWidgets('teşkilatlar ve hatalar sekmeleri, teşkilat ayrıntısı taşmadan açılır', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final p = demoProgress();
    await tester.pumpWidget(_app(p, const NeticeKollukScreen(sekme: KollukSekme.teskilat), dark: true));
    await tester.pumpAndSettle();
    expect(find.byType(KollukTeskilatlarSekmesi), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('teskilat-bekci')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('teskilat-bekci')));
    await tester.pumpAndSettle();
    expect(find.byType(TeskilatDetayScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.byKey(const ValueKey('teskilat-rol')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('teskilat-rol')));
    await tester.pumpAndSettle();
    expect(p.kollukRol, 'bekci');

    await tester.pumpWidget(const SizedBox());
    for (final t in kollukTeskilatlari) {
      await tester.pumpWidget(_app(p, TeskilatDetayScreen(teskilat: t)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: t.id);
    }

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(_app(p, const NeticeKollukScreen(sekme: KollukSekme.hatalar)));
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byKey(ValueKey('hata-bolum-$i')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    await tester.enterText(find.byKey(const ValueKey('kolluk-hata-ara')), 'müdafi');
    await tester.pumpAndSettle();
    expect(find.byType(YanlisKarti), findsWidgets);
  });
}
