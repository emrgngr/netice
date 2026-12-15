import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/quick_answer.dart';
import 'package:netice_sinav/core/search.dart';
import 'package:netice_sinav/main.dart';
import 'package:netice_sinav/ui/app_menu.dart';

import 'demo.dart';

void main() {
  test('arama: Türkçe harf farkı yok, başlık önce', () {
    final e = [
      SearchEntry(SearchKind.topic, 'Anayasa hukuku', subtitle: 'Vatandaşlık'),
      SearchEntry(SearchKind.feature, 'Puan hesaplama', keywords: 'net'),
      SearchEntry(SearchKind.question, 'Türkiye Cumhuriyeti Anayasası kaç yılında kabul edildi?'),
    ];
    expect(runSearch(e, 'anayasa').first.title, 'Anayasa hukuku');
    expect(runSearch(e, 'TURKIYE').single.kind, SearchKind.question);
    expect(runSearch(e, 'net').single.title, 'Puan hesaplama');
    expect(runSearch(e, 'yok-boyle-bir-sey'), isEmpty);
  });

  testWidgets('hamburger menü: gruplar, menüde arama ve sekme geçişi', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(SinavApp(progress: demoProgress()));
    await tester.pumpAndSettle();
    expect(find.byType(SearchBox), findsOneWidget);

    await tester.tap(find.byType(MenuButton));
    await tester.pumpAndSettle();
    expect(find.text('ANA BÖLÜMLER'), findsOneWidget);
    // Üç ana kategori menünün başında.
    expect(find.text('SINAV KATEGORİLERİ'), findsOneWidget);
    expect(find.byKey(const ValueKey('kat-ulusal')), findsOneWidget);
    expect(find.byKey(const ValueKey('kat-uluslararasi')), findsOneWidget);
    expect(find.byKey(const ValueKey('kat-kolluk')), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Menüde ara'), 'kronometre');
    await tester.pumpAndSettle();
    expect(find.text('Fiziki yeterlilik'), findsOneWidget);
    expect(find.descendant(of: find.byType(AppMenuDrawer), matching: find.text('Düello')), findsNothing);

    await tester.enterText(find.widgetWithText(TextField, 'kronometre'), 'defter');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Defter').last);
    await tester.pumpAndSettle();
    expect(find.byType(AppMenuDrawer), findsNothing);
  });

  testWidgets('hızlı arama: konu bulunur ve açılır; Ctrl+F arar', (tester) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(SinavApp(progress: demoProgress()));
    await tester.pumpAndSettle();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsOneWidget);

    final topic = Content.topicsOf('kpss_lisans').first;
    final sw = Stopwatch()..start();
    await tester.enterText(find.byType(TextField), topic.title);
    await tester.pump();
    sw.stop();
    expect(find.text('KONULAR'), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, topic.title).first);
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(find.text(topic.title), findsWidgets);
  });

  test('hızlı cevap: kolluk kavramı kaynağıyla bulunur, kısa sorguda yok', () {
    final a = quickAnswer('ifade alma')!;
    expect(a.topic.id, 'km_gozalti');
    expect(a.main.heading, contains('İfade alma'));
    expect(a.kanunlar, isNotEmpty);
    expect(a.kanunlar.first.metinGunu, isNotNull);
    expect(quickAnswer('gözaltı süresi')!.topic.id, 'km_gozalti');
    expect(quickAnswer('bekçi çalışma süresi')!.topic.id, 'km_bekci');
    expect(quickAnswer('ab'), isNull);
    expect(quickAnswer('qwxz zzyq'), isNull);
  });

  testWidgets('hızlı cevap kartı: Konunun tamamı konuyu açar', (tester) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(SinavApp(progress: demoProgress()));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(SearchBox));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ifade alma');
    await tester.pump();
    await tester.pump();
    expect(find.byType(QuickAnswerCard), findsOneWidget);
    expect(find.textContaining('Resmî metne göre güncellendi'), findsOneWidget);
    await tester.tap(find.text('Konunun tamamı'));
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(find.textContaining('Yakalama, Gözaltına Alma'), findsWidgets);
  });
}
