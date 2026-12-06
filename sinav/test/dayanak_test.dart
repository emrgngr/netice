import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/dayanak.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/dayanak_ui.dart';
import 'package:netice_sinav/ui/guide_screens.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/report.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget home, {bool dark = false}) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: home),
    );

Subject _subject(String id) => Content.subjects.firstWhere((s) => s.id == id);

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(1200, 2600);
    binding.platformDispatcher.views.first.devicePixelRatio = 1;
  });

  group('dayanak verisi', () {
    test('Question ve Topic dayanağı isteğe bağlı', () {
      const q = Question('x', 'Soru', ['a', 'b', 'c', 'd', 'e'], 0, 'Açıklama');
      expect(q.source, isNull);
      const q2 = Question('y', 'Soru', ['a', 'b', 'c', 'd', 'e'], 0, 'Açıklama', source: 'Anayasa m. 104');
      expect(q2.source, 'Anayasa m. 104');
      expect(q2.level, 2);
    });

    test('üretilen içerik: hukuk ve vatandaşlıkta her sorunun dayanağı var', () {
      for (final sid in ['vatandaslik', 'hukuk', 'turkce', 'tarih', 'cografya', 'fen', 'inkilap', 'din', 'kolluk', 'askeri', 'misyon', 'mulakat']) {
        for (final t in _subject(sid).topics) {
          expect(t.source, isNotNull, reason: t.id);
          for (final q in t.questions) {
            expect(sourceOf(q), isNotNull, reason: q.id);
          }
        }
      }
      expect(_subject('hukuk').topics.firstWhere((t) => t.id == 'huk_ceza_genel').source, '5237 sayılı Türk Ceza Kanunu');
      expect(_subject('turkce').topics.firstWhere((t) => t.id == 'yazim_noktalama').source, 'TDK Yazım Kılavuzu');
      // Madde düzeyinde dayanaklar (soru metninden/açıklamadan türetilir).
      final vat = [for (final t in _subject('vatandaslik').topics) ...t.questions];
      final madde = vat.where((q) => RegExp(r'^Anayasa (geçici )?m\. \d+$').hasMatch(q.source ?? '')).length;
      expect(madde, greaterThan(100));
      // Program üretimli sayısal sorular hesaplanarak doğrulanır.
      final gen = [for (final t in _subject('matematik').topics) ...t.questions].where((q) => q.id.startsWith('q_g_'));
      expect(gen, isNotEmpty);
      expect(gen.every((q) => q.source == 'Hesaplanarak doğrulandı'), isTrue);
    });

    test('sourceOf: önce soru, sonra konu dayanağı', () {
      final t = _subject('tarih').topics.first;
      final q = t.questions.firstWhere((q) => q.source == null);
      expect(sourceOf(q), t.source);
    });

    test('dayanakUrl: kanun no ya da kısa ad → mevzuat.gov.tr', () {
      expect(dayanakUrl('Anayasa m. 104').toString(), contains('MevzuatNo=2709'));
      expect(dayanakUrl('1982 Anayasası (2017 değişiklikleriyle)').toString(), contains('MevzuatNo=2709'));
      expect(dayanakUrl('TCK m. 21').toString(), contains('MevzuatNo=5237'));
      expect(dayanakUrl('657 sayılı DMK m. 125').toString(), contains('MevzuatNo=657'));
      expect(dayanakUrl('9999 sayılı Bilinmeyen Kanun'), mevzuatHome);
      expect(dayanakUrl('TDK Yazım Kılavuzu'), isNull);
      expect(dayanakUrl('Hesaplanarak doğrulandı'), isNull);
      expect(dayanakUrl("1921 Anayasası m. 1"), isNull);
    });
  });

  group('hata bildirimi', () {
    test('e-posta konusu ve gövdesi', () {
      final q = Content.question('q_vat_3') ?? _subject('vatandaslik').topics.first.questions.first;
      final uri = ReportSheet.mailUri(q, 'Mevzuat değişti', 'Not');
      expect(uri.scheme, 'mailto');
      expect(uri.path, 'info@neticeoptik.com');
      final body = ReportSheet.mailBody(q, 'Mevzuat değişti', 'Not');
      expect(Uri.decodeComponent(uri.query), contains('subject=Soru hata bildirimi ${q.id}'));
      for (final s in [q.id, 'Vatandaşlık', q.text, 'Sebep: Mevzuat değişti', 'Uygulama sürümü:']) {
        expect(body, contains(s));
      }
    });

    test('Bildirdiklerim cihazda saklanır', () {
      final p = Progress(persist: false)..loaded = true;
      p.report('q_vat_3', reason: 'Cevap yanlış', note: 'deneme');
      final p2 = Progress(persist: false)..fromJson(p.toJson());
      expect(p2.reports.single.qid, 'q_vat_3');
      expect(p2.reports.single.reason, 'Cevap yanlış');
      expect(p2.reported, contains('q_vat_3'));
    });
  });

  testWidgets('cevaptan sonra Dayanak görünür, Hata bildir sayfası açılır', (tester) async {
    final p = demoProgress();
    final q = [for (final t in _subject('vatandaslik').topics) ...t.questions].firstWhere((q) => (q.source ?? '').startsWith('Anayasa m.'));
    await tester.pumpWidget(_app(p, QuizScreen(title: 'Deneme', examId: 'kpss_lisans', questions: [q], mode: QuizMode.practice)));
    await tester.pump();
    expect(find.byType(SourceLine), findsNothing);
    await tester.tap(find.text(q.options[q.answer]));
    await tester.pump();
    expect(find.byType(SourceLine), findsOneWidget);
    expect(find.textContaining('Dayanak: ${q.source}', findRichText: true), findsOneWidget);

    await tester.ensureVisible(find.text('Hata bildir'));
    await tester.tap(find.text('Hata bildir'));
    await tester.pumpAndSettle();
    for (final r in ['Cevap yanlış', 'Soru hatalı/eksik', 'Açıklama yanlış', 'Mevzuat değişti', 'Diğer']) {
      expect(find.text(r), findsOneWidget);
    }
    await tester.tap(find.text('Mevzuat değişti'));
    await tester.pump();
    await tester.tap(find.text('E-postayla gönder'));
    await tester.pumpAndSettle();
    expect(p.reports.last.qid, q.id);
    expect(p.reports.last.reason, 'Mevzuat değişti');

    await tester.pumpWidget(_app(p, const MyReportsScreen(), dark: true));
    await tester.pumpAndSettle();
    expect(find.textContaining('Mevzuat değişti'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Sorularımız nasıl hazırlanır ve resmî çıkmış sorular', (tester) async {
    await tester.pumpWidget(_app(demoProgress(), const QuestionMethodScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Özgün sorular'), findsOneWidget);
    expect(find.text('Otomatik denetimler'), findsOneWidget);
    expect(find.text('Resmî çıkmış sorular'), findsOneWidget);

    // Profildeki sayfa: her sınav kendi soru kitapçığı sayfasına gider.
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(demoProgress(), const OfficialPapersScreen()));
    await tester.pumpAndSettle();
    expect(find.text('DGS'), findsOneWidget);
    expect(find.text('LGS'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  test('resmî çıkmış soru bağlantıları kitapçık sayfalarına gider', () {
    final links = OfficialPapersCard.links;
    expect(links.map((l) => l.url).toSet().length, links.length);
    for (final l in links) {
      final u = Uri.parse(l.url);
      expect(u.scheme, 'https', reason: l.title);
      if (u.host.endsWith('osym.gov.tr') && u.host != 'ais.osym.gov.tr') {
        expect(u.path, startsWith('/SinavGrubu/'), reason: '${l.title}: ana sayfa değil, sınavın sayfası olmalı');
      }
    }
    // Uygulamadaki ÖSYM/MEB sınavlarının hepsinin bir bağlantısı var.
    for (final id in ['kpss_lisans', 'kpss_a', 'kpss_oabt', 'yks_tyt', 'ydt_almanca', 'ales', 'dgs', 'yds', 'yokdil_rusca', 'ekpss', 'hmgs', 'tus', 'dus', 'lgs', 'ehliyet']) {
      expect(links.any((l) => l.matches(id)), isTrue, reason: id);
    }
  });
}
