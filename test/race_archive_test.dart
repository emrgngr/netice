// Yarışmanın soruları Kütüphane › Kitapçıklar'a cevap anahtarı, çözümler
// ve kaynaklarıyla kaydedilir; yarışma ekranından cevaplarıyla yazdırılır.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/race_screen.dart';

void main() {
  testWidgets('tek başına çalışınca sorular cevap anahtarlı kitapçık olarak arşivlenir', (t) async {
    L10n.use('tr');
    final dir = Directory.systemTemp.createTempSync('yarisma_arsiv');
    final store = AppStore();
    final bank = BankStore.instance;
    await t.runAsync(() async {
      await store.load(dir: dir);
      await bank.load(dir: dir);
    });
    final now = DateTime.now();
    bank.addQuestions([
      for (var i = 0; i < 4; i++)
        BankQuestion(
          id: 'aq$i',
          subject: 'Biyoloji',
          grade: '9',
          topic: 'Hücre',
          difficulty: Difficulty.values[i % 3],
          text: 'Soru ${i + 1}',
          choices: const ['a', 'b', 'c', 'd'],
          choiceCount: 4,
          correct: {i % 4},
          solution: 'Çözüm ${i + 1}',
          source: 'Hücre notu',
          sourceQuote: 'Mitokondri enerji üretir.',
          created: now,
          updated: now,
        ),
    ]);
    t.view.physicalSize = const Size(430, 1400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(StoreScope(
      store: store,
      child: MaterialApp(home: RaceScreen(questionIds: const ['aq0', 'aq1', 'aq2', 'aq3'], title: 'Hücre')),
    ));
    await t.pumpAndSettle();
    final before = bank.booklets.length;
    await t.scrollUntilVisible(find.text('Tek başıma çalış'), 300, scrollable: find.byType(Scrollable).first);
    await t.pumpAndSettle();
    await t.tap(find.text('Tek başıma çalış'));
    await t.pumpAndSettle();
    expect(bank.booklets.length, before + 1);
    final b = bank.booklets.firstWhere((x) => x.name.contains('Hücre'));
    expect(b.questionIds.toSet(), {'aq0', 'aq1', 'aq2', 'aq3'});
    expect(b.options.answerKeyPage, isTrue);
    expect(b.options.solutionsBooklet, isTrue);
    expect(b.options.keySource, KeySource.quote);

    // Aynı sorularla yeniden çalışınca Kitapçıklar'a ikinci kopya eklenmez.
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
    await t.pumpWidget(StoreScope(
      store: store,
      child: MaterialApp(home: RaceScreen(questionIds: const ['aq0', 'aq1', 'aq2', 'aq3'], title: 'Hücre')),
    ));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(find.text('Tek başıma çalış'), 300, scrollable: find.byType(Scrollable).first);
    await t.pumpAndSettle();
    await t.tap(find.text('Tek başıma çalış'));
    await t.pumpAndSettle();
    expect(bank.booklets.length, before + 1);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
