// Çalışma föyü ekranı önizlemesi: flutter test tool/foy_onizleme_test.dart
// Görüntüler build/screenshots/foy_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/worksheet_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

String kanun(int maddeler) {
  final b = StringBuffer('TÜRK CEZA KANUNU\nKanun Numarası: 5237\n\n');
  for (var i = 1; i <= maddeler; i++) {
    b.write('Madde $i – (1) Ceza Kanununun amacı; kişi hak ve özgürlüklerini, kamu düzen ve güvenliğini, hukuk devletini, '
        'kamu sağlığını ve çevreyi, toplum barışını korumak, suç işlenmesini önlemektir.\n'
        '(2) Kanunun açıkça suç saymadığı bir fiil için kimseye ceza verilemez ve güvenlik tedbiri uygulanamaz.\n\n');
  }
  return b.toString();
}

void main() {
  testWidgets('çalışma föyü önizlemesi', (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('foy')));
    final n = BankNote(id: 'k', subject: 'Hukuk', topic: 'TCK', title: 'Türk Ceza Kanunu', body: kanun(1400), imageIds: const ['x'],
        created: DateTime(2026), updated: DateTime(2026));
    for (final dark in [false, true]) {
      final g = dark ? '_gece' : '';
      Widget app() => StoreScope(
            store: store,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: dark ? NTheme.dark() : NTheme.light(),
              home: WorksheetScreen(title: 'Çalışma föyü', notes: [n]),
            ),
          );
      await shot(tester, app(), const Size(390, 844), 'foy_1_telefon_uzun$g');
      await shot(tester, app(), const Size(390, 844), 'foy_2_telefon_bolumler$g', then: () async {
        await tester.tap(find.text('Bölümleri seç'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Madde 41–60'));
        await tester.tap(find.text('Madde 61–80'));
        await tester.pump();
      });
      await shot(tester, app(), const Size(1280, 800), 'foy_3_masaustu_uzun$g');
    }
  });
}
