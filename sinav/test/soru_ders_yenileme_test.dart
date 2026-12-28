import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/bilgi_yarisi.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/hap_calisma.dart';
import 'package:netice_sinav/core/lesson.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/core/ustalik.dart';
import 'package:netice_sinav/ui/bilgi_yarisi_screen.dart';
import 'package:netice_sinav/ui/flip_card.dart';
import 'package:netice_sinav/ui/hap_calisma_screen.dart';
import 'package:netice_sinav/ui/lesson_steps_screen.dart';
import 'package:netice_sinav/ui/question_nav.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Question _q(String id, {int level = 1, int answer = 1}) => Question(id, 'Soru $id?', const ['Bir', 'İki', 'Üç', 'Dört', 'Beş'], answer, 'Açıklama', level: level);

Widget _app(Progress p, Widget home) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.day), home: home),
    );

void main() {
  group('Bilgi yarışması kuralları', () {
    test('Puan: süre ve üst üste doğru artırır, üç yanlışta biter', () {
      expect(BilgiYarisi.hesapla(0, 1), 100);
      expect(BilgiYarisi.hesapla(10, 1), 150);
      expect(BilgiYarisi.hesapla(10, 3), 180);
      expect(BilgiYarisi.hesapla(10, 50), BilgiYarisi.hesapla(10, 6));
      final y = BilgiYarisi([for (var i = 0; i < 10; i++) _q('$i')]);
      expect(y.cevapla(1, 20), isTrue);
      expect(y.puan, 200);
      for (var i = 0; i < 3; i++) {
        y.sonraki();
        expect(y.cevapla(i == 1 ? null : 0, 5), isFalse);
      }
      expect(y.can, 0);
      expect(y.sonSoru, isTrue);
      expect(y.sonuc.kareler, '🟩🟥🟥🟥⬜⬜⬜⬜⬜⬜');
      final o = YarisSonuc.oku(y.sonuc.yaz())!;
      expect((o.puan, o.dogru, o.toplam), (200, 1, 10));
    });

    test('Yarı yarıya: doğru şık kalır, bir kez kullanılır', () {
      final y = BilgiYarisi([_q('a', answer: 3), _q('b')]);
      y.yariYariya(math.Random(1));
      expect(y.elenen.length, 3);
      expect(y.elenen, isNot(contains(3)));
      y.cevapla(3, 1);
      y.sonraki();
      expect(y.elenen, isEmpty);
      expect(y.yariKullanilir, isFalse);
    });

    test('Günün soruları: aynı gün herkese aynı, ertesi gün başka', () {
      final p = demoProgress();
      final h = BilgiYarisi.havuz(p);
      expect(h.length, greaterThan(100));
      List<String> ids(String gun, Iterable<Question> h) => [for (final q in BilgiYarisi.gunun(h, 'x', gun)) q.id];
      final a = ids('2026-12-28', h);
      expect(a.toSet().length, 10);
      expect(ids('2026-12-28', h.reversed), a);
      expect(ids('2026-12-29', h).toSet().intersection(a.toSet()).length, lessThan(4));
      final l = BilgiYarisi.gunun(h, 'x', '2026-12-28').map((q) => q.level).toList();
      expect(l, [...l]..sort());
    });

    test('Her sınavda yarışacak soru var', () {
      final p = demoProgress();
      for (final e in Content.exams.where((e) => Content.questionsOf(e.id).length >= 100)) {
        p.activeExam = e.id;
        expect(BilgiYarisi.havuz(p).length, greaterThanOrEqualTo(10), reason: e.id);
      }
    });

    test('Günlük sonuç bir kez yazılır; rekor, seri ve kayıt', () {
      final p = Progress(persist: false);
      final bugun = DateTime(2026, 3, 1, 9);
      String g(int n) => dayKey(DateTime(2026, 3, 1 - n));
      const s = YarisSonuc(500, [true, false], 10);
      expect(p.yarisBitti('x', s, gun: g(1)), isTrue);
      p.yarisBitti('x', s, gun: g(2));
      expect(p.yarisSerisi('x', bugun), 2);
      p.yarisBitti('x', s, gun: g(0));
      expect(p.yarisBitti('x', const YarisSonuc(900, [true], 10), gun: g(0)), isTrue);
      expect(p.gununYarisi('x', bugun)!.puan, 500);
      expect(p.yarisSerisi('x', bugun), 3);
      expect(p.yarisRekor['x'], 900);
      final p2 = Progress(persist: false)..fromJson(p.toJson());
      expect(p2.yarisSerisi('x', bugun), 3);
      expect(p2.yarisRekor, p.yarisRekor);
    });
  });

  testWidgets('Yarışta süre dolunca can gider, sonra devam edilir', (t) async {
    final p = demoProgress()..yarisSes = false;
    await t.pumpWidget(_app(p, YarisScreen(sorular: [_q('z1'), _q('z2')], sure: 3)));
    await t.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 32; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Süre doldu'), findsOneWidget);
    expect(p.lastAnswers.containsKey('z1'), isFalse);
    await t.tap(find.byKey(const ValueKey('yaris-sonraki')));
    await t.pump();
    await t.tap(find.byKey(const ValueKey('yaris-sik-1')));
    await t.pump(const Duration(milliseconds: 400));
    expect(p.lastAnswers['z2'], isTrue);
    await t.tap(find.byKey(const ValueKey('yaris-sonraki')));
    await t.pump(const Duration(seconds: 2));
    expect(find.text('Arkadaşına meydan oku'), findsOneWidget);
  });

  test('Ustalık: aşamalar ilerlemeden hesaplanır', () {
    final p = Progress(persist: false);
    final t = Content.topicsOf('kpss_lisans').firstWhere((t) => t.questions.length >= 30 && t.haps.length >= 10);
    expect(Ustalik.of(p, t).siradaki, Asama.oku);
    p.markTopicRead(t.id);
    expect(Ustalik.of(p, t).siradaki, Asama.hap);
    for (final h in t.haps.take(10)) {
      p.seeHap(h.id);
    }
    for (final q in t.questions.take(10)) {
      p.answer(q, false);
    }
    expect(Ustalik.of(p, t).tamam(Asama.test), isFalse, reason: 'başarı düşükken geçilmez');
    p.topicStats[t.id] = [27, 3];
    expect(Ustalik.of(p, t).usta, isTrue);
  });

  testWidgets('Adım adım anlatım: metnin tamamı okunur, araya soru girer', (t) async {
    final konu = Content.topic('osmanli_kurulus')!;
    final lesson = (await t.runAsync(() => Lesson.load(konu.id)))!;
    final steps = lessonSteps(lesson, konu.questions);
    expect(steps.whereType<ReadStep>().length, greaterThan(3));
    expect(steps.whereType<AskStep>(), isNotEmpty);
    final sorulan = steps.whereType<AskStep>().map((s) => s.question.id).toList();
    expect(sorulan.toSet().length, sorulan.length);
  });

  group('Kart çevirme', () {
    testWidgets('Tam döner; hızlı dokunuşlarda takılmaz', (t) async {
      var acik = false;
      await t.pumpWidget(MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (_, set) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => set(() => acik = !acik),
              child: SizedBox(height: 300, child: FlipCard(acik: acik, on: const Center(child: Text('ÖN')), arka: const Center(child: Text('ARKA')))),
            ),
          ),
        ),
      ));
      final kart = find.byType(FlipCard);
      await t.tap(kart);
      await t.pumpAndSettle();
      expect(find.text('ARKA'), findsOneWidget);
      expect(find.text('ÖN'), findsNothing);
      // Dönüş bitmeden arka arkaya üç dokunuş: ön yüzde durur.
      for (var i = 0; i < 3; i++) {
        await t.tap(kart);
        await t.pump(const Duration(milliseconds: 90));
      }
      await t.pumpAndSettle();
      expect(find.text('ÖN'), findsOneWidget);
      expect(find.text('ARKA'), findsNothing);
    });

    testWidgets('Kart kaydırması sayfayı geri götürmez', (t) async {
      final p = demoProgress();
      final deste = [
        for (final x in Content.topicsOf('kpss_lisans').expand((t) => t.haps).take(3)) CalismaKarti(x.id, KartTur.hap, x.front, x.back, konu: 'Konu'),
      ];
      t.view.physicalSize = const Size(390, 844);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(_app(p, const Scaffold(body: Text('ana'))));
      t.state<NavigatorState>(find.byType(Navigator)).push(MaterialPageRoute<void>(builder: (_) => KartOturumuScreen(baslik: 'Deneme', deste: deste)));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const ValueKey('kart-0')));
      await t.pumpAndSettle();
      await t.drag(find.byKey(const ValueKey('kart-0')), const Offset(260, 0));
      await t.pumpAndSettle();
      expect(find.byType(KartOturumuScreen), findsOneWidget);
      expect(find.byKey(const ValueKey('kart-1')), findsOneWidget);
    }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.iOS}));
  });

  testWidgets('Şık eleme: ilk dokunuş geri getirir, ikincisi seçer', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final q = Content.topicsOf('kpss_lisans').first.questions.first;
    await t.pumpWidget(_app(demoProgress(), QuizScreen(title: 'Test', examId: 'kpss_lisans', questions: [q], mode: QuizMode.practice)));
    await t.pump(const Duration(seconds: 1));
    await t.tap(find.text('Ele'));
    await t.pump();
    await t.tap(find.byKey(const ValueKey('ele-A')));
    await t.pump();
    final a = find.byType(AnswerOption).first;
    expect(t.widget<AnswerOption>(a).out, isTrue);
    await t.tap(a);
    await t.pump();
    expect(t.widget<AnswerOption>(a).out, isFalse);
    expect(find.byType(AnswerFeedbackBar), findsNothing);
    await t.tap(a);
    await t.pump(const Duration(milliseconds: 500));
    expect(find.byType(AnswerFeedbackBar), findsOneWidget);
  });

  group('Soru şeridi', () {
    QuestionNavData veri(int n, int cur, [List<String>? ders]) =>
        QuestionNavData(count: n, current: cur, answered: (_) => false, marked: (_) => false, result: (_) => null, subjects: ders);

    test('Karma testte dersler toplanır, sıralı sınavda ayraç konur', () {
      final karma = veri(4, 0, ['A', 'B', 'A', 'B']);
      expect([for (final (ad, l) in karma.sections) '$ad$l'], ['A[0, 2]', 'B[1, 3]']);
      expect(karma.startsSection(1), isFalse);
      expect(veri(4, 0, ['A', 'A', 'B', 'B']).startsSection(2), isTrue);
    });

    for (final w in [320.0, 360.0, 390.0, 412.0, 768.0, 1366.0]) {
      testWidgets('Kenarda yarım kutu yok ($w)', (t) async {
        t.view.physicalSize = Size(w, 300);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        void bak(String ne) {
          final r = t.getRect(find.descendant(of: find.byType(QuestionStrip), matching: find.byType(ListView)));
          for (final e in find.byType(QuestionTile).evaluate()) {
            final k = t.getRect(find.byWidget(e.widget));
            final gorunen = math.min(k.right, r.right) - math.max(k.left, r.left);
            expect(gorunen <= .5 || gorunen >= k.width - .5, isTrue, reason: '$ne: kutu $k, şerit $r');
          }
        }

        for (final cur in [0, 17, 39]) {
          await t.pumpWidget(MaterialApp(home: Scaffold(body: QuestionStrip(key: ValueKey(cur), data: veri(40, cur), onJump: (_) {}))));
          await t.pumpAndSettle();
          bak('soru $cur');
        }
        await t.fling(find.byType(QuestionStrip), const Offset(140, 0), 700);
        await t.pumpAndSettle();
        bak('kaydırma');
      });
    }
  });
}
