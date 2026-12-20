import 'dart:io';

import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/home_screen.dart';

void main() {
  testWidgets('telefonda açılış ana sayfaya geçer', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('phone_open')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    await tester.pumpWidget(NeticeApp(store: store));
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tester.takeException(), isNull);
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
