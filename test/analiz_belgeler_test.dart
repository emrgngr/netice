import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/exam_screen.dart';

void main() {
  testWidgets('Analiz: önce sonuç, üç ana belge ve hepsini açan "Tüm belgeler"', (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Test yazı tipi gerçek yazıdan çok daha geniş ve yüksek.
    tester.platformDispatcher.textScaleFactorTestValue = 0.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final store = AppStore();
    store.exams.add(Exam(
      id: 'e1',
      name: 'Deneme',
      className: '9-A',
      date: DateTime(2026, 11, 22),
      questions: [for (var i = 0; i < 5; i++) Question(no: i + 1, correct: {0})],
      choiceCount: 5,
    ));
    store.sheets.addAll([
      for (var s = 0; s < 4; s++) Sheet(examId: 'e1', studentId: 's$s', answers: [for (var i = 0; i < 5; i++) Answer.choice(i <= s ? 0 : 1)]),
    ]);
    await tester.pumpWidget(StoreScope(store: store, child: const MaterialApp(home: ExamScreen(examId: 'e1'))));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Analiz'));
    await tester.pumpAndSettle();

    // Kaydırmadan: ortalama ve ana belgeler; az gerekenler ekranda değil.
    expect(find.text('Sınıf ortalaması'), findsOneWidget);
    expect(find.text('Sınav raporu'), findsOneWidget);
    expect(find.text('Öğrenci karnesi'), findsOneWidget);
    expect(find.text('Excel sonuç belgesi'), findsOneWidget);
    expect(find.text('Velilere toplu gönder'), findsNothing);

    await tester.tap(find.textContaining('Tüm belgeler ('));
    await tester.pumpAndSettle();
    expect(find.text('Velilere toplu gönder'), findsOneWidget);
    expect(find.text('Öğretim önerileri'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
