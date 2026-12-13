import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/splash_screen.dart';

/// Açılış animasyonu tıklanınca beklemeden ana sayfaya geçer.
void main() {
  testWidgets('açılış tıklayınca geçilir', (tester) async {
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('splash_skip')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    await tester.pumpWidget(NeticeApp(store: store));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(SplashScreen), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(SplashScreen.played, isTrue);
  });
}
