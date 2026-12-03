// Yarışma yalnız nottan üretilen sorularla değil, kütüphaneye yüklenen soru
// belgelerinden ayıklanan sorularla, soru klasörleriyle ve kitapçıklarla da
// kurulur. Kurulumda "Sorular nereden gelsin?" süzgeci kaynakları ayırır.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/ai_extract.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/extract_screen.dart';
import 'package:netice/ui/race_screen.dart';

BankQuestion _q(String id, {String? noteId, String? folderId, String source = ''}) {
  final now = DateTime(2026, 12, 3);
  return BankQuestion(
    id: id,
    subject: 'Biyoloji',
    grade: '9',
    topic: 'Hücre',
    text: 'Soru $id',
    choices: const ['a', 'b', 'c', 'd'],
    choiceCount: 4,
    correct: const {0},
    noteId: noteId,
    folderId: folderId,
    source: source,
    created: now,
    updated: now,
  );
}

void main() {
  late AppStore store;
  late BankStore bank;

  setUp(() {
    L10n.use('tr');
  });

  Future<void> load(WidgetTester t) async {
    final dir = Directory.systemTemp.createTempSync('yarisma_kaynak');
    store = AppStore();
    bank = BankStore.instance;
    await t.runAsync(() async {
      await store.load(dir: dir);
      await bank.load(dir: dir);
    });
    t.view.physicalSize = const Size(430, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
  }

  testWidgets('soru kaynakları süzgeçte ayrı ayrı görünür', (t) async {
    await load(t);
    final now = DateTime(2026, 12, 3);
    bank.upsertNote(BankNote(id: 'not1', subject: 'Biyoloji', title: 'Hücre notu', body: 'Mitokondri enerji üretir.', created: now, updated: now));
    final folder = bank.addFolder('Biyoloji soru bankası', FolderKind.questions);
    bank.addQuestions([
      _q('a1', noteId: 'not1'),
      _q('a2', noteId: 'not1'),
      _q('b1', folderId: folder.id),
      _q('b2', folderId: folder.id),
      _q('c1', source: 'Yaprak test 3 · soru 1'),
      _q('c2', source: 'Yaprak test 3 · soru 2'),
      _q('d1'),
    ]);
    await t.pumpWidget(StoreScope(
      store: store,
      child: MaterialApp(home: RaceScreen(questionIds: const ['a1', 'a2', 'b1', 'b2', 'c1', 'c2', 'd1'])),
    ));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(find.text('Sorular nereden gelsin?'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('Hücre notu (2)'), findsOneWidget);
    expect(find.text('Biyoloji soru bankası (2)'), findsOneWidget);
    expect(find.text('Yaprak test 3 (2)'), findsOneWidget, reason: 'aynı belgenin soruları tek kaynak');
    expect(find.text('Diğer sorular (1)'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });

  testWidgets('belgeden ayıklanan sorular nota bağlanır, hemen yarışma kurulur', (t) async {
    await load(t);
    final now = DateTime(2026, 12, 3);
    final folder = bank.addFolder('Deneme kitabı', FolderKind.notes);
    bank.upsertNote(BankNote(
        id: 'belge1', subject: 'Biyoloji', title: 'Soru bankası', body: '1) Soru… A) … B) …', folderId: folder.id, created: now, updated: now));
    await t.pumpWidget(StoreScope(
      store: store,
      child: MaterialApp(
        home: ExtractQuestionsScreen(
          initial: [ExtractedQuestion(_q('x1'), AnswerSource.document), ExtractedQuestion(_q('x2'), AnswerSource.document)],
          initialName: 'Soru bankası',
          noteId: 'belge1',
        ),
      ),
    ));
    await t.pumpAndSettle();
    expect(find.text('Bu sorularla yarışma başlat'), findsNothing);
    await t.tap(find.text('Seçilen 2 soruyu bankaya ekle'));
    await t.pumpAndSettle();
    final added = bank.questions.where((q) => q.id == 'x1' || q.id == 'x2').toList();
    expect(added, hasLength(2));
    expect(added.every((q) => q.noteId == 'belge1'), isTrue);
    final qf = bank.folderById(added.first.folderId);
    expect(qf?.kind, FolderKind.questions);
    expect(qf?.name, folder.name, reason: 'notun klasörüyle aynı adlı soru klasörüne girer');
    await t.tap(find.text('Bu sorularla yarışma başlat'));
    await t.pumpAndSettle();
    expect(find.byType(RaceScreen), findsOneWidget);
    expect(find.text('2 soru'), findsWidgets);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
