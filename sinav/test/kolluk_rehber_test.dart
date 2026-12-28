import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget home, {bool dark = false}) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: home),
    );

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(1200, 2600);
    binding.platformDispatcher.views.first.devicePixelRatio = 1;
  });

  test('rehber verisi: dersler, roller ve saha kartları uygulamadaki içerikle eşleşir', () {
    expect(kollukMevzuat.length, 8);
    final n = kollukSayilar();
    expect(n.konu, greaterThanOrEqualTo(76));
    expect(n.soru, greaterThan(2000));
    // Rollerdeki her konu kimliği uygulamada var.
    for (final r in kollukRolleri) {
      for (final id in [...r.temel, ...r.sik, ...r.tamamlayici]) {
        expect(Content.topic(id), isNotNull, reason: '${r.id}: $id');
      }
      for (final e in r.sinavlar) {
        expect(Content.exams.any((x) => x.id == e), isTrue, reason: '${r.id}: $e');
      }
    }
    // Her saha kartı bölümü bir konu özetine bağlanır.
    for (final k in sahaKartlari) {
      expect(k.bolumler.length, k.refs.length, reason: k.id);
    }
    expect(varsayilanRol('guv_bekci'), 'bekci_aday');
    expect(varsayilanRol('kpss_lisans'), 'polis');
    final s = kollukSureleri();
    expect(s, isNotEmpty);
    expect(s.every((b) => b.topic.id.startsWith('km_')), isTrue);
    expect(kollukKarma(kollukMevzuatKonulari, 20, seed: 1).length, 20);
  });

  testWidgets('kolluk rehberi açılır; arama, rol seçimi ve alt sayfalar çalışır', (tester) async {
    final p = (demoProgress(fresh: true)..finishOnboarding(selected: ['guv_jsga'], active: 'guv_jsga', target: 75, goal: 40, name: 'Deniz'));
    await tester.pumpWidget(_app(p, const KollukRehberiScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Kolluk rehberi'), findsWidgets);
    expect(find.text('Saha kartları'), findsOneWidget);
    expect(find.text('Mevzuat bölümleri'), findsOneWidget);
    // POMEM yalnız aday görevinin adında geçer (kullanıcı kararı 2026-12-19).
    expect(find.textContaining('POMEM').evaluate().every((e) => (e.widget as Text).data == 'POMEM öğrenci adayı'), isTrue);
    // Sınava göre varsayılan rol: Jandarma.
    expect(find.text('Jandarma'), findsWidgets);

    // Arama: hızlı cevap ve konular.
    await tester.enterText(find.byKey(const ValueKey('kolluk-ara')), 'gözaltı süresi');
    await tester.pumpAndSettle();
    expect(find.text('Hızlı cevap'), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('kolluk-ara')), '');
    await tester.pumpAndSettle();

    // Rol değiştirme kaydedilir.
    await tester.ensureVisible(find.byKey(const ValueKey('rol-bekci')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rol-bekci')));
    await tester.pumpAndSettle();
    expect(p.kollukRol, 'bekci');

    // Rol yolu sayfası.
    await tester.ensureVisible(find.byKey(const ValueKey('rol-karti')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rol-karti')));
    await tester.pumpAndSettle();
    expect(find.text('Önce kendi mevzuatın'), findsWidgets);
    expect(find.textContaining('Çarşı ve Mahalle Bekçileri Kanunu'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Saha kartı.
    await tester.ensureVisible(find.text('Yakalama ve gözaltı'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yakalama ve gözaltı'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gözaltı süresi'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Ders sayfası.
    await tester.ensureVisible(find.byKey(const ValueKey('ders-kmev_trafik')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('ders-kmev_trafik')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Karayolları Trafik Kanunu'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Süreler ve sayılar.
    await tester.ensureVisible(find.text('Süreler ve sayılar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Süreler ve sayılar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Mevzuattaki süre'), findsOneWidget);
  });

  testWidgets('kolluk rehberi gece görünümünde ve telefonda taşmadan açılır', (tester) async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(390, 2400);
    final p = (demoProgress(fresh: true)..finishOnboarding(selected: ['guv_polis_akademisi'], active: 'guv_polis_akademisi', target: 75, goal: 40, name: 'Deniz'));
    await tester.pumpWidget(_app(p, const KollukRehberiScreen(), dark: true));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Polis Akademisi öğrenci adayı'), findsWidgets);
  });
}
