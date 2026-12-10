import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/ai.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/core/solve.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/solve_screen.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  setUp(() {
    SolutionBook.instance.debugClear();
    SinavPro.instance.debugSet();
  });
  tearDown(() => SinavAi.client = null);

  test('Soru türü ve kilit sözcükler', () {
    expect(detectKind(const Question('a', 'Aşağıdakilerden hangisi Osmanlı padişahı değildir?', ['a', 'b'], 0, '')), QKind.negative);
    expect(detectKind(const Question('b', 'I. Ankara\nII. Bursa\nIII. Edirne\nyukarıdakilerden hangileri başkent olmuştur?', ['a', 'b'], 0, '')), QKind.premise);
    expect(detectKind(const Question('c', '120 sayısının %25\'i kaçtır?', ['a', 'b'], 0, '')), QKind.calc);
    expect(detectKind(const Question('d', 'Boşluğa hangisi gelmelidir? I ____ to school.', ['a', 'b'], 0, ''), subjectId: 'grammar'), QKind.language);
    expect(detectKind(const Question('e', 'Hangisi en uygun başlıktır?', ['a', 'b'], 0, '')), QKind.compare);
    expect(keyWordsOf('Aşağıdakilerden hangisi doğru değildir?'), contains('değildir'));
    for (final k in QKind.values) {
      expect(k.method, isNotEmpty);
      expect(k.trap, isNotEmpty);
    }
  });

  test('İpuçları doğru cevabı hiç elemez, benzer soru kendisi olmaz', () {
    var checked = 0;
    for (final s in Content.subjects) {
      for (final t in s.topics.take(2)) {
        for (final q in t.questions.take(3)) {
          for (final chosen in [null, (q.answer + 1) % q.options.length]) {
            final p = SolvePlan.of(q, chosen: chosen);
            for (final h in p.hints) {
              expect(h.eliminate.contains(q.answer), isFalse, reason: q.id);
            }
            // Son basamakta en az iki şık kalır.
            final out = {for (final h in p.hints) ...h.eliminate};
            expect(q.options.length - out.length, greaterThanOrEqualTo(2), reason: q.id);
            // Öğrencinin yanlış şıkkı ilk elenir.
            if (chosen != null && p.hints.length > 2) expect(p.hints[2].eliminate.contains(chosen), isTrue, reason: q.id);
            expect(p.similar.any((x) => x.id == q.id), isFalse);
            expect(p.steps.last, contains(q.options[q.answer]));
            expect(p.hints.first.text, isNotEmpty);
            checked++;
          }
        }
      }
    }
    expect(checked, greaterThan(100));
  });

  test('Açıklama adımlara bölünür', () {
    expect(splitSteps('Birinci cümle. İkinci cümle! 3. adım burada.'), ['Birinci cümle.', 'İkinci cümle!', '3. adım burada.']);
    expect(splitSteps('1) Kesre çevir 2) Böl'), ['Kesre çevir', 'Böl']);
    expect(splitSteps(''), isEmpty);
  });

  test('Hata türü, ipucu ve kendi bulma kaydedilir', () {
    final p = Progress(persist: false);
    p.setMistake('q1', MistakeKind.misread.id);
    p.useHint();
    p.markSelfSolved('q2');
    p.setSolveAuto(true);
    final copy = Progress(persist: false)..fromJson(jsonDecode(jsonEncode(p.toJson())) as Map);
    expect(MistakeKind.byId(copy.mistakes['q1']), MistakeKind.misread);
    expect(copy.hintsUsed, 1);
    expect(copy.selfSolved, {'q2'});
    expect(copy.solveAuto, isTrue);
    for (final m in MistakeKind.values) {
      expect(m.advice, isNotEmpty);
    }
  });

  test('Çözüm yolu isteği ve cevabın okunması', () async {
    late Map body;
    SinavAi.client = MockClient((r) async {
      body = jsonDecode(r.body) as Map;
      return http.Response(jsonEncode(aiSolveOrnek), 200, headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final q = Content.subjects.first.topics.first.questions.first;
    final (s, a) = await SolveAi.solve(Progress(persist: false), q, 1, SolveMode.simple);
    expect(body['kind'], 'solve');
    expect(body['mode'], 'simple');
    expect(body['shared'], isTrue);
    expect(body['topic'], isNotEmpty);
    expect((body['question'] as Map)['chosen'], 1);
    expect(s.steps.length, 3);
    expect(s.options.last.$2, isTrue);
    expect(s.similar!.$3, 3);
    expect(a.used, 5);
  });

  test('Çözüm defteri sınırı: ücretsiz son 30', () {
    final b = SolutionBook.instance;
    for (var i = 0; i < SolutionBook.freeLimit + 5; i++) {
      b.put('q$i', SolveMode.full, {'steps': []});
    }
    expect(b.items.length, SolutionBook.freeLimit);
    expect(b.get('q0', 'full'), isNull);
    expect(b.get('q34', 'full'), isNotNull);
  });

  Widget app(Progress p, Widget home) => ProgressScope(progress: p, child: MaterialApp(theme: buildTheme(SinavColors.day), home: home));

  testWidgets('Çözüm yolu: ipucu, deneme ve öğretmen anlatımı', (tester) async {
    tester.view.physicalSize = const Size(1200, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SinavAi.client = MockClient((r) async => http.Response(jsonEncode(aiSolveOrnek), 200, headers: {'content-type': 'application/json; charset=utf-8'}));
    final q = Content.subjects.first.topics.first.questions.first;
    final p = Progress(persist: false);
    await tester.pumpWidget(app(p, SolveScreen(q: q, knownChoice: false, hideAnswer: true)));
    await tester.pumpAndSettle();
    expect(find.text('Çözüm, sen deneyene kadar kapalı'), findsOneWidget);
    await tester.tap(find.textContaining('İpucu al (1/'));
    await tester.pumpAndSettle();
    expect(p.hintsUsed, 1);
    // Doğru şıkkı dene.
    await tester.tap(find.text(q.options[q.answer]).last);
    await tester.pumpAndSettle();
    expect(p.selfSolved, contains(q.id));
    expect(find.text('Adım adım çözüm'), findsOneWidget);
    await tester.tap(find.text('Öğretmen anlatımı').first);
    await tester.pumpAndSettle();
    expect(find.text('Kökü oku'), findsOneWidget);
    expect(SolutionBook.instance.get(q.id, 'full'), isNotNull);
    // Derin çözüm ücretsiz sürümde Pro tanıtımını açar.
    await tester.tap(find.text('Derin çözüm'));
    await tester.pumpAndSettle();
    expect(find.text('Takıldığın her soruda yanında bir öğretmen'), findsWidgets);
  });
}
