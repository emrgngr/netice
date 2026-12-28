import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/bilgi_yarisi.dart';
import 'package:netice_sinav/core/community.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/core/sinav_yolu.dart';
import 'package:netice_sinav/ui/community_screens.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget w) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.day), home: w),
    );

Progress _p() => demoProgress(fresh: true)..finishOnboarding(selected: ['kpss_lisans'], active: 'kpss_lisans', target: 75, goal: 40, name: 'Deniz');

void main() {
  tearDown(() => Community.client = null);

  testWidgets('Meydan: kural onayı, gönderi, cevap sayısı, engelleme', (t) async {
    t.view.physicalSize = const Size(400, 1400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final istek = <String>[];
    Community.client = MockClient((r) async {
      istek.add('${r.method} ${r.url.path} ${r.url.queryParameters['q'] ?? ''}');
      final simdi = DateTime.now().millisecondsSinceEpoch;
      final m = r.method == 'GET'
          ? {
              'comments': [
                {'id': 7, 'nick': 'Mert', 'text': 'Selam', 'created': simdi, 'likes': 1, 'liked': false, 'mine': false, 'replies': 2, 'who': 'abc'},
              ]
            }
          : {'id': 8, 'nick': 'Deniz', 'text': (jsonDecode(r.body) as Map)['text'], 'created': simdi, 'likes': 0, 'liked': false, 'mine': true, 'replies': 0, 'who': 'ben'};
      return http.Response.bytes(utf8.encode(jsonEncode(m)), 200);
    });
    final p = _p();
    await t.pumpWidget(_app(p, const MeydanScreen()));
    await t.pumpAndSettle();
    expect(find.text('Selam'), findsOneWidget);
    expect(find.text('2 cevap'), findsOneWidget);
    expect(istek.first, 'GET /t/yorum meydan:${AppFlavor.kolluk ? 'kolluk' : 'sinav'}-tr:genel');

    await t.enterText(find.byKey(const ValueKey('yazi-kutusu')), 'Merhaba arkadaşlar');
    await t.tap(find.byKey(const ValueKey('yazi-gonder')));
    await t.pumpAndSettle();
    expect(istek.where((x) => x.startsWith('POST')), isEmpty); // önce kurallar
    await t.tap(find.byKey(const ValueKey('meydan-kural')));
    await t.pumpAndSettle();
    expect(p.meydanKural, isTrue);
    expect(find.text('Merhaba arkadaşlar'), findsOneWidget);

    await t.tap(find.descendant(of: find.byKey(const ValueKey('yazi-7')), matching: find.byIcon(Icons.more_horiz_rounded)));
    await t.pumpAndSettle();
    await t.tap(find.text('Bu kişiyi engelle'));
    await t.pumpAndSettle();
    expect(find.text('Selam'), findsNothing);
    expect(p.engelliler, {'abc': 'Mert'});
    final geri = Progress(persist: false)..fromJson(jsonDecode(jsonEncode(p.toJson())) as Map<String, dynamic>);
    expect(geri.engelliler, {'abc': 'Mert'});
    p.engelKaldir('abc');
    await t.pumpAndSettle();
  });

  testWidgets('konu testinde süre ve joker: kapalı gelir, yarı yarıya, çift cevap, süre bitişi', (t) async {
    t.view.physicalSize = const Size(400, 1400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final p = _p();
    final sorular = Content.questionsOf('kpss_lisans').where((q) => q.options.length == 5 && BilgiYarisi.uygun(q)).take(3).toList();
    await t.pumpWidget(_app(p, QuizScreen(title: 'Deneme', examId: 'kpss_lisans', questions: sorular, mode: QuizMode.practice)));
    await t.pump();
    expect(find.byKey(const ValueKey('joker-yari')), findsNothing);
    await t.tap(find.byKey(const ValueKey('sure-joker')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('test-sure-15')));
    await t.pumpAndSettle();
    expect(p.testSure, 15);
    int cikan() => t.widgetList<AnswerOption>(find.byType(AnswerOption)).where((o) => o.out).length;

    await t.tap(find.byKey(const ValueKey('joker-cift')));
    await t.pump();
    final yanlis = sorular[0].answer == 0 ? 1 : 0;
    await t.tap(find.byType(AnswerOption).at(yanlis));
    await t.pump();
    expect(cikan(), 1);
    expect(find.byType(AnswerFeedbackBar), findsNothing); // soru sürüyor
    await t.tap(find.byKey(const ValueKey('joker-yari')));
    await t.pump();
    expect(cikan(), 3);
    for (var i = 0; i < 16; i++) {
      await t.pump(const Duration(seconds: 1));
    }
    expect(find.byType(AnswerFeedbackBar), findsOneWidget);
    expect(find.textContaining('Süre doldu'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  test('sınavın ders yolu: müfredat sırası, soru sayısı, yalnız o sınavın konuları', () {
    final kpss = sinavYolu('kpss_lisans');
    expect([for (final y in kpss.take(3)) (y.ders.id, y.sayi)], [('turkce', 30), ('matematik', 30), ('tarih', 27)]);
    expect(kpss.any((y) => y.ek), isFalse);
    expect(sinavYolu('yks_tyt').expand((y) => y.ders.topics).any((k) => k.id == 'fel_ogretim'), isFalse);
    for (final e in Content.exams) {
      final hepsi = Content.subjectsOf(e.id);
      final yol = sinavYolu(e.id);
      expect({for (final y in yol) y.ders.id}, {for (final s in hepsi) s.id}, reason: e.id);
      expect(yol.length, hepsi.length, reason: e.id);
      for (final y in yol) {
        if (hepsi.firstWhere((s) => s.id == y.ders.id).topics.isNotEmpty) expect(y.ders.topics, isNotEmpty, reason: '${e.id} ${y.ders.id}');
      }
    }
  });

  test('bekçinin yolunda jandarma mevzuatı yok; her görevin yarış havuzu dolu', () {
    if (!AppFlavor.kolluk) return;
    for (final r in ['bekci', 'bekci_aday']) {
      expect(kollukRol(r).tumKonular.any((k) => k.id == 'km_jandarma'), isFalse, reason: r);
    }
    for (final r in [...kollukPersonelRolleri, ...kollukAdayRolleri]) {
      final h = r.tumKonular.expand((k) => k.questions);
      expect(h.length, greaterThan(50), reason: r.id);
    }
  });

  test('soru kimlikleri topluluk sunucusunun kabul ettiği biçimde', () {
    final kural = RegExp(r'^[a-z0-9_:.-]{2,80}$', caseSensitive: false);
    expect([for (final s in Content.subjects) for (final k in s.topics) for (final q in k.questions) if (!kural.hasMatch(q.id)) q.id], isEmpty);
  });
}
