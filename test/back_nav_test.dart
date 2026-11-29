import 'dart:io';

import 'package:flutter/gestures.dart' show kBackMouseButton, PointerDeviceKind;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/back_nav.dart';
import 'package:netice/ui/profile_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/students_screen.dart';

/// Geri tuşu her yerde bir önceki sayfaya döner.
Widget _app(BackNav back, {Widget? home}) => MaterialApp(
  navigatorKey: back.navigatorKey,
  navigatorObservers: [back.observer],
  builder: (_, child) => back.wrap(child!),
  home:
      home ??
      Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: Column(
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (ctx) => Scaffold(
                        appBar: AppBar(title: const Text('İkinci')),
                        body: TextButton(
                          onPressed: () => showDialog<void>(
                            context: ctx,
                            builder: (_) => const AlertDialog(title: Text('Pencere')),
                          ),
                          child: const Text('Pencere aç'),
                        ),
                      ),
                    ),
                  ),
                  child: const Text('Aç'),
                ),
              ],
            ),
          ),
        ),
      ),
);

int _lang = 0;
BackNav _fresh() => BackNav.of('test${_lang++}');

Future<void> _open(WidgetTester t) async {
  await t.tap(find.text('Aç'));
  await t.pumpAndSettle();
  expect(find.text('İkinci'), findsOneWidget);
}

Future<void> _mouseBack(WidgetTester t) async {
  final g = await t.createGesture(kind: PointerDeviceKind.mouse, buttons: kBackMouseButton);
  await g.down(const Offset(400, 300));
  await g.up();
  await t.pumpAndSettle();
}

void main() {
  testWidgets('masaüstü: Esc bir önceki sayfaya döner', (t) async {
    await t.pumpWidget(_app(_fresh()));
    await _open(t);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.text('İkinci'), findsNothing);
    expect(find.text('Aç'), findsOneWidget);
  });

  testWidgets('masaüstü: Alt+Sol ok bir önceki sayfaya döner', (t) async {
    await t.pumpWidget(_app(_fresh()));
    await _open(t);
    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.pumpAndSettle();
    expect(find.text('İkinci'), findsNothing);
  });

  testWidgets('masaüstü: farenin geri düğmesi bir önceki sayfaya döner', (t) async {
    await t.pumpWidget(_app(_fresh()));
    await _open(t);
    await _mouseBack(t);
    expect(find.text('İkinci'), findsNothing);
    expect(find.text('Aç'), findsOneWidget);
  });

  testWidgets('fare geri düğmesi tek basışta yalnız bir sayfa kapatır', (t) async {
    // Öğrenci listesi → öğrenci sayfası → işaretli kâğıt
    final back = _fresh();
    await t.pumpWidget(_app(back, home: const Scaffold(body: Text('Liste'))));
    final nav = back.navigatorKey.currentState!;
    nav.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Öğrenci'))));
    await t.pumpAndSettle();
    nav.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Kâğıt'))));
    await t.pumpAndSettle();

    // Bazı fareler Windows'ta aynı basışı hem fare düğmesi hem "tarayıcı geri" tuşu olarak gönderir.
    final g = await t.createGesture(kind: PointerDeviceKind.mouse, buttons: kBackMouseButton);
    await g.down(const Offset(400, 300));
    await t.sendKeyEvent(LogicalKeyboardKey.browserBack, platform: 'windows');
    await g.up();
    await t.pumpAndSettle();
    expect(find.text('Kâğıt'), findsNothing);
    expect(find.text('Öğrenci'), findsOneWidget);

    // Biraz sonra yeniden basınca bir önceki sayfaya devam eder.
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
    await _mouseBack(t);
    expect(find.text('Öğrenci'), findsNothing);
    expect(find.text('Liste'), findsOneWidget);
  });

  testWidgets('pencere açıkken Esc yalnız pencereyi kapatır, sayfa kalır', (t) async {
    await t.pumpWidget(_app(_fresh()));
    await _open(t);
    await t.tap(find.text('Pencere aç'));
    await t.pumpAndSettle();
    expect(find.text('Pencere'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.text('Pencere'), findsNothing);
    expect(find.text('İkinci'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.text('İkinci'), findsNothing);
  });

  testWidgets('sekmeli ekranda geri önce bir önceki sekmeye döner', (t) async {
    final back = _fresh();
    await t.pumpWidget(_app(back));
    back.navigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => DefaultTabController(
          length: 3,
          child: TabBackScope(
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Sınav'),
                bottom: const TabBar(
                  tabs: [
                    Tab(text: 'Sonuçlar'),
                    Tab(text: 'Analiz'),
                    Tab(text: 'Kontrol'),
                  ],
                ),
              ),
              body: const TabBarView(children: [Text('S-içerik'), Text('A-içerik'), Text('K-içerik')]),
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Analiz'));
    await t.pumpAndSettle();
    await t.tap(find.text('Kontrol'));
    await t.pumpAndSettle();
    expect(find.text('K-içerik'), findsOneWidget);

    await t.binding.handlePopRoute(); // Android geri tuşu
    await t.pumpAndSettle();
    expect(find.text('A-içerik'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('S-içerik'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('Sınav'), findsNothing);
    expect(find.text('Aç'), findsOneWidget);
  });

  test('sekme geçmişi döngü oluşturmaz', () {
    final h = TabBackHistory();
    h.moved(0, 1);
    h.moved(1, 2);
    h.moved(2, 1); // 1'e dönüş: geçmiş 0'da biter
    expect(h.back(), 0);
    expect(h.back(), isNull);
  });

  group('telefon ana ekranı', () {
    late AppStore store;
    setUp(() {});

    Future<void> pumpHome(WidgetTester t) async {
      store = AppStore();
      await t.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('backnav')));
      store.onboardingDone = true;
      store.ratePrompted = true;
      t.view.physicalSize = const Size(400, 860);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(NeticeApp(store: store, splash: false));
      await t.pumpAndSettle();
    }

    testWidgets('geri tuşu önceki sekmeye, sonra ana sayfaya döner', (t) async {
      await pumpHome(t);
      await t.tap(find.byIcon(Icons.groups_outlined).last);
      await t.pumpAndSettle();
      expect(find.byType(StudentsScreen), findsOneWidget);
      await t.tap(find.byIcon(Icons.person_outline_rounded).last);
      await t.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsOneWidget);
      await t.tap(find.byIcon(Icons.settings_outlined).last);
      await t.pumpAndSettle();
      expect(find.byType(SettingsScreen), findsOneWidget);

      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsOneWidget);
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(find.byType(StudentsScreen), findsOneWidget);
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(find.byType(StudentsScreen), findsNothing);
      expect(find.byType(SettingsScreen), findsNothing);
    });
  });
}
