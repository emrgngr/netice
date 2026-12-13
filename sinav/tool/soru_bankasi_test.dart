// Soru bankası önizlemesi: flutter test tool/soru_bankasi_test.dart [--dart-define=DILLER=tr,en]
// → build/ekranlar/banka_<dil>_<tel|pc|liste|gece>.png
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/exam_picker.dart';
import 'package:netice_sinav/ui/question_bank_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('soru bankası önizleme', (tester) async {
    await tester.runAsync(loadFonts);
    const langs = String.fromEnvironment('DILLER', defaultValue: 'tr');
    for (final lang in langs.split(',')) {
      await tester.runAsync(() => L10n.use(lang));
      final p = demoProgress();
      await shot(tester, app(p, false, const QuestionBankScreen(examId: 'guv_polis_akademisi')), const Size(390, 2000), 'banka_${lang}_tel');
      await shot(tester, app(p, true, const QuestionBankScreen(examId: 'kpss_lisans', subjectId: 'matematik')), const Size(390, 2000), 'banka_${lang}_gece');
      await shot(tester, app(p, false, const QuestionBankScreen(examId: 'kpss_lisans')), const Size(1366, 1500), 'banka_${lang}_pc');
      await shot(tester, app(p, false, Builder(builder: (c) => Scaffold(body: Center(child: TextButton(onPressed: () => ExamPicker.open(c), child: const Text('aç')))))),
          const Size(390, 844), 'banka_${lang}_liste', then: () async {
        await tester.tap(find.text('aç'));
        for (var i = 0; i < 12; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      });
    }
    await tester.runAsync(() => L10n.use('tr'));
  });
}
