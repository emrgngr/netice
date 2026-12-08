import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/ui/bank/topic_to_exam_screen.dart';
import 'package:netice/ui/system_bar_guard.dart';

void main() {
  testWidgets('Alt şerit payı ayrılır, iç sayfaya sıfır bildirilir', (t) async {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 3;
    t.view.padding = const FakeViewPadding(bottom: 144); // 48 dp 3 tuşlu şerit
    t.view.viewPadding = const FakeViewPadding(bottom: 144);
    addTearDown(t.view.reset);
    double? innerBottom;
    await t.pumpWidget(MaterialApp(
      builder: (c, child) => SystemBarGuard(child: child!),
      home: Builder(builder: (c) {
        innerBottom = MediaQuery.of(c).viewPadding.bottom;
        return Scaffold(
          body: ListView(padding: const EdgeInsets.all(8), children: const [SizedBox(height: 2000)]),
          bottomNavigationBar: const SizedBox(key: Key('alt'), height: 40),
        );
      }),
    ));
    expect(innerBottom, 0);
    final r = t.getRect(find.byKey(const Key('alt')));
    expect(r.bottom, 800 - 48);
  });

  for (final inset in [48.0, 24.0]) {
    testWidgets('Konudan sınava: son kart alt şeridin üstünde ($inset dp)', (t) async {
      t.view.physicalSize = const Size(1080, 900);
      t.view.devicePixelRatio = 3;
      t.view.padding = FakeViewPadding(bottom: inset * 3, top: 72);
      t.view.viewPadding = FakeViewPadding(bottom: inset * 3, top: 72);
      addTearDown(t.view.reset);
      await t.pumpWidget(MaterialApp(
        builder: (c, child) => SystemBarGuard(child: child!),
        home: const TopicToExamScreen(),
      ));
      await t.pumpAndSettle();
      await t.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await t.pumpAndSettle();
      final btn = find.byType(Card).last;
      expect(t.getRect(btn).bottom, lessThanOrEqualTo(300 - inset));
    });
  }

  test('Alt şerit: gece modunda açık simgeler, gri perde kapalı', () {
    final night = SystemBarGuard.navStyle(ThemeData(brightness: Brightness.dark, scaffoldBackgroundColor: const Color(0xFF0B1020)));
    expect(night.systemNavigationBarColor, const Color(0xFF0B1020));
    expect(night.systemNavigationBarIconBrightness, Brightness.light);
    expect(night.systemNavigationBarContrastEnforced, isFalse);
    final day = SystemBarGuard.navStyle(ThemeData(brightness: Brightness.light));
    expect(day.systemNavigationBarIconBrightness, Brightness.dark);
  });
}
