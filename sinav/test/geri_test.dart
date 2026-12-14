import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/main.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/home_screen.dart';
import 'package:netice_sinav/ui/notebook_screen.dart';
import 'package:netice_sinav/ui/shell.dart';

import 'demo.dart';

/// Android geri tuşu: Flutter'a "popRoute" gelir.
Future<void> androidBack(WidgetTester t) async {
  await t.binding.handlePopRoute();
  await t.pumpAndSettle();
}

Future<void> openMenu(WidgetTester t, String entry) async {
  await t.tap(find.byType(MenuButton).first);
  await t.pumpAndSettle();
  await t.enterText(find.widgetWithText(TextField, 'Menüde ara'), entry);
  await t.pumpAndSettle();
  await t.tap(find.descendant(of: find.byType(AppMenuDrawer), matching: find.text(entry)).last);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('telefon: menüden açılan sayfa ve sekmelerde geri tuşu önceki sayfaya döner', (t) async {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 2.6;
    addTearDown(t.view.reset);
    await t.pumpWidget(SinavApp(progress: demoProgress()));
    await t.pumpAndSettle();
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);

    // Menüden iç sayfa (yeni sayfa açılır) → geri → ana sayfa, uygulama kapanmaz.
    await openMenu(t, 'Kullanım kılavuzu');
    expect(nav.canPop(), isTrue);
    await androidBack(t);
    expect(nav.canPop(), isFalse);
    expect(find.byType(Shell), findsOneWidget);

    // Menüden sekme (Defter) → geri → ana sayfa sekmesi; ana sayfada geri uygulamayı kapatır.
    await openMenu(t, 'Defter');
    expect(find.byType(NotebookScreen), findsOneWidget);
    expect(await t.binding.handlePopRoute(), isTrue);
    await t.pumpAndSettle();
    expect(find.byType(NotebookScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(await t.binding.handlePopRoute(), isFalse);
  });

  testWidgets('telefon: soldan sağa kaydırınca önceki sayfaya dönülür', (t) async {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 2.6;
    addTearDown(t.view.reset);
    await t.pumpWidget(SinavApp(progress: demoProgress()));
    await t.pumpAndSettle();
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);
    await openMenu(t, 'Sınav günü kontrol listesi');
    expect(nav.canPop(), isTrue);
    final size = t.view.physicalSize / t.view.devicePixelRatio;
    await t.flingFrom(Offset(40, size.height * 0.75), Offset(size.width * 0.8, 0), 1500);
    await t.pumpAndSettle();
    expect(nav.canPop(), isFalse);
  });

  testWidgets('masaüstü: Esc ve Alt+Sol önceki sayfaya / sekmeye döner', (t) async {
    t.view.physicalSize = const Size(1600, 1000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(SinavApp(progress: demoProgress()));
    await t.pumpAndSettle();
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);

    await openMenu(t, 'Kullanım kılavuzu');
    expect(nav.canPop(), isTrue);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(nav.canPop(), isFalse);

    await openMenu(t, 'Kullanım kılavuzu');
    // BackNav aynı basışın yankısını 450 ms (gerçek saat) içinde yok sayar.
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 600)));
    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.pumpAndSettle();
    expect(nav.canPop(), isFalse);
  });
}
