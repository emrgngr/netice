// Soru çözme, ders yolu ve adım adım anlatım önizlemesi.
// flutter test tool/soru_ders_onizleme_test.dart [--dart-define=NETICE_APP=kolluk] [--dart-define=CIHAZ=tel|kucuk|pc] [--dart-define=DIL=de]
//   → build/soru_ders/<uygulama>/*.png
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/bilgi_yarisi.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/lesson.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/bilgi_yarisi_screen.dart';
import 'package:netice_sinav/ui/lesson_steps_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scratch.dart';
import 'package:netice_sinav/ui/share_card.dart';
import 'package:netice_sinav/ui/study_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart' show mixedMock;
import 'package:netice_sinav/ui/topic_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;
import 'kesik.dart';

const _cihaz = String.fromEnvironment('CIHAZ', defaultValue: 'tel');
const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');
final _sorun = <String>[];

Future<void> _bekle(WidgetTester t) async {
  for (var k = 0; k < 10; k++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _cek(WidgetTester t, String ad) async {
  final x = t.takeException();
  if (x != null) _sorun.add('HATA $ad: ${'$x'.split('\n').first}');
  kesikTopla(ad, _sorun);
  await t.runAsync(() async {
    final b = t.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final d = await img.toByteData(format: ui.ImageByteFormat.png);
    File('build/soru_ders/${AppFlavor.kolluk ? 'kolluk' : 'sinav'}/${_dil == 'tr' ? '' : '${_dil}_'}${_cihaz}_$ad.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(d!.buffer.asUint8List());
  });
}

Future<void> _kur(WidgetTester t) async {
    debugDisableShadows = false;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('sd').path);
    await t.runAsync(loadFonts);
    final size = switch (_cihaz) { 'pc' => const Size(1366, 820), 'kucuk' => const Size(320, 640), _ => const Size(390, 844) };
    t.view.physicalSize = size * 2;
    t.view.devicePixelRatio = 2;
    t.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 40) : FakeViewPadding.zero;
    t.view.viewPadding = t.view.padding;
}

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
  testWidgets('soru ve ders', timeout: Timeout.none, (t) async {
    await _kur(t);
    final size = t.view.physicalSize / 2;
    final konu = Content.topic(AppFlavor.kolluk ? 'km_arama' : 'osmanli_kurulus')!;
    final lesson = (await t.runAsync(() => Lesson.load(konu.id)))!;
    final karma = AppFlavor.kolluk ? kollukKarma(kollukMevzuatKonulari, 20, seed: 4) : mixedMock('kpss_lisans', 40, math.Random(4));
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      Future<void> ac(Widget w, {bool dolu = true}) async {
        await t.pumpWidget(const SizedBox());
        final p = demoProgress();
        p.pathView = true;
        if (AppFlavor.kolluk) {
          final ts = kollukMevzuat.first.topics;
          for (final (k, x) in ts.take(3).indexed) {
            p.markTopicRead(x.id);
            for (final h in x.haps.take(k == 2 ? 6 : 10)) {
              p.seeHap(h.id, known: true);
            }
            for (final (i, q) in x.questions.take(k == 0 ? 30 : (k == 1 ? 12 : 0)).indexed) {
              p.answer(q, i % 8 != 1);
            }
          }
          p.newBadges.clear();
        }
        await t.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(p, night, w)));
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
        await _bekle(t);
      }

      // 1. Karma test: ilk soru, çizim, eleme, cevap geri bildirimi.
      await ac(QuizScreen(title: tr('Karma kolluk testi'), examId: 'pmyo', questions: karma, mode: QuizMode.practice));
      await _cek(t, '1_soru_$m');
      await t.tap(find.byTooltip(tr('Yanlış olduğunu düşündüğün şıkkı ele')).first);
      await t.pump();
      await t.tap(find.byKey(const ValueKey('ele-A')).first);
      await t.pump();
      await t.tap(find.byTooltip(tr('Soru üzerine karala')).first);
      await _bekle(t);
      await t.tap(find.byTooltip(tr('Vurgu kalemi')));
      await t.tap(find.byKey(const ValueKey('kalem-2')));
      await t.pump();
      final r = t.getRect(find.byType(ScratchLayer).first);
      await t.dragFrom(r.topLeft + const Offset(8, 14), Offset(r.width * .6, 0));
      await t.tap(find.byTooltip(tr('Kalem')));
      await t.tap(find.byKey(const ValueKey('kalem-0')));
      await t.pump();
      final g = await t.startGesture(r.topLeft + Offset(r.width * .3, 60));
      for (var a = 0.0; a < 6.6; a += .3) {
        await g.moveTo(r.topLeft + Offset(r.width * .3 + 60 * math.sin(a), 38 + 22 * math.cos(a)));
      }
      await g.up();
      await _bekle(t);
      await _cek(t, '2_cizim_eleme_$m');
      await t.tap(find.byTooltip(tr('Silgi')));
      await _bekle(t);
      if (!night) await _cek(t, '2b_silgi_$m');
      await t.tap(find.descendant(of: find.byType(ScratchDock), matching: find.byIcon(Icons.close_rounded)));
      await _bekle(t);
      for (var k = 0; k < 4; k++) {
        final dogru = k < 3 ? karma[k].answer : (karma[k].answer + 1) % karma[k].options.length;
        final opt = find.descendant(of: find.byType(QuizScreen), matching: find.widgetWithText(AnswerOption, String.fromCharCode(65 + dogru)));
        await t.ensureVisible(opt.last);
        await _bekle(t);
        await t.tap(opt.last);
        await _bekle(t);
        if (find.byType(AnswerFeedbackBar).evaluate().isEmpty) {
          await t.tap(opt.last); // elenmişti: ilk dokunuş geri getirir
          await _bekle(t);
        }
        if (k == 2) await _cek(t, '3_dogru_$m');
        if (k == 3) await _cek(t, '4_yanlis_$m');
        if (k < 3) {
          await t.tap(find.widgetWithText(FilledButton, tr('Sonraki')));
          await _bekle(t);
        }
      }
      if (size.width < 1100) {
        await t.tap(find.text(tr('Tüm sorular')).first);
        await _bekle(t);
        await _cek(t, '5_tum_sorular_$m');
      }
      // 2. Ders yolu.
      await ac(AppFlavor.kolluk
          ? NeticeKollukScreen(baslik: tr('Mevzuat'), sekme: KollukSekme.anlatim, sekmeler: const [KollukSekme.mevzuat, KollukSekme.kutuphane, KollukSekme.anlatim, KollukSekme.sozluk])
          : const StudyScreen());
      await _cek(t, '6_yol_$m');
      final durak = find.byKey(ValueKey('durak-${(AppFlavor.kolluk ? kollukMevzuat.first.topics : Content.subjectsOf('kpss_lisans').first.topics)[1].id}'));
      if (durak.evaluate().isNotEmpty) {
        await t.ensureVisible(durak);
        await _bekle(t);
        await _cek(t, '6b_yol_devam_$m');
        await t.tap(durak);
        await _bekle(t);
        await _cek(t, '7_durak_$m');
      }
      // 3. Konu sayfası ve adım adım anlatım.
      await ac(TopicScreen(topic: konu));
      await _cek(t, '8_konu_$m');
      await ac(LessonStepsScreen(topic: konu, lesson: lesson));
      await _cek(t, '9_adim_$m');
      final steps = lessonSteps(lesson, konu.questions);
      final soru = steps.indexWhere((s) => s is AskStep);
      for (var k = 0; k < (soru < 0 ? 2 : soru); k++) {
        await t.tap(find.text(tr('Devam')).last);
        await _bekle(t);
      }
      if (soru >= 0) {
        final q = (steps[soru] as AskStep).question;
        final opt = find.widgetWithText(AnswerOption, String.fromCharCode(65 + q.answer));
        await t.ensureVisible(opt);
        await t.tap(opt);
        await _bekle(t);
      }
      await _cek(t, '10_kendini_dene_$m');
      while (find.text(tr('Bu konuda ustasın')).evaluate().isEmpty && find.byKey(const ValueKey('asama-oku')).evaluate().isEmpty) {
        final d = [tr('Devam'), tr('Bitir'), tr('Boş geç')].map((x) => find.text(x)).firstWhere((f) => f.evaluate().isNotEmpty);
        await t.tap(d.last);
        await _bekle(t);
      }
      await _cek(t, '11_bitti_$m');
    }
    // ignore: avoid_print
    print('SORUNLAR (${_sorun.length}):\n${_sorun.toSet().join('\n')}');
    debugDisableShadows = true;
  });

  testWidgets('bilgi yarismasi', timeout: Timeout.none, (t) async {
    await _kur(t);
    Future<void> bas(Finder f) async {
      await t.ensureVisible(f);
      await t.pump();
      await t.tap(f);
      await _bekle(t);
    }

    final p = demoProgress()..yarisSes = false;
    Future<void> ac(Widget w) async {
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(p, false, w)));
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await _bekle(t);
    }

    await ac(const BilgiYarisiScreen());
    await _cek(t, '12_yaris_giris');
    await bas(find.byKey(const ValueKey('yaris-gunluk')));
    await _cek(t, '13_yaris_soru');
    final sorular = t.widget<YarisScreen>(find.byType(YarisScreen)).sorular;
    for (var k = 0; k < sorular.length; k++) {
      final q = sorular[k];
      if (k == 1) {
        await t.tap(find.byKey(const ValueKey('joker-yari')));
        await t.tap(find.byKey(const ValueKey('joker-sure')));
        await _bekle(t);
        await _cek(t, '14_yaris_joker');
      }
      await bas(find.byKey(ValueKey('yaris-sik-${k == 4 ? (q.answer + 1) % q.options.length : q.answer}')));
      if (k == 2) await _cek(t, '15_yaris_dogru');
      if (k == 4) await _cek(t, '16_yaris_yanlis');
      await bas(find.byKey(const ValueKey('yaris-sonraki')));
    }
    await t.pump(const Duration(seconds: 2));
    await _cek(t, '17_yaris_bitis');
    await t.drag(find.byType(ListView).last, const Offset(0, -600));
    await _bekle(t);
    await _cek(t, '17b_yaris_bitis_alt');
    final s = p.gununYarisi(BilgiYarisi.alan(p))!;
    await ac(ShareCardScreen(kind: ShareKind.yarisma, yaris: s, gunluk: true));
    await _cek(t, '18_yaris_paylas');
    await ac(const BilgiYarisiScreen());
    await _cek(t, '19_yaris_giris_bitti');
    await ac(const Scaffold(body: Padding(padding: EdgeInsets.fromLTRB(16, 60, 16, 0), child: Column(children: [BilgiYarisiKarti()]))));
    await _cek(t, '20_yaris_kart');
    // ignore: avoid_print
    print('YARIS SORUNLAR (${_sorun.length}):\n${_sorun.toSet().join('\n')}');
    debugDisableShadows = true;
  });
}
