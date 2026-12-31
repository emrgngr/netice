import 'package:berrak/ui/splash.dart';
import 'package:berrak/ui/theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  var done = 0;
  Widget app({bool enabled = true, bool still = false}) => MaterialApp(
      theme: theme(C.day),
      home: Builder(
          builder: (x) => MediaQuery(
              data: MediaQuery.of(x).copyWith(disableAnimations: still),
              child: Splash(enabled: enabled, onDone: () => done++, child: const Text('ev')))));
  setUp(() => done = 0);
  Finder paint() => find.byWidgetPredicate((w) => w is CustomPaint && w.painter is SplashPainter);

  testWidgets('kendiliğinden biter, iş bir kez çağrılır', (t) async {
    await t.pumpWidget(app());
    await t.pump(const Duration(milliseconds: 100));
    expect(find.text('ev'), findsNothing);
    await t.pump(Splash.length);
    await t.pump(const Duration(milliseconds: 50));
    expect(find.text('ev'), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 7));
    expect(paint(), findsNothing);
    expect(done, 1);
  });

  testWidgets('dokununca ve tuşla geçilir', (t) async {
    for (final key in [false, true]) {
      done = 0;
      await t.pumpWidget(Container(key: UniqueKey()));
      await t.pumpWidget(app());
      await t.pump(const Duration(milliseconds: 300));
      key ? await t.sendKeyEvent(LogicalKeyboardKey.space) : await t.tap(paint());
      await t.pump();
      expect(find.text('ev'), findsOneWidget);
      await t.pump(const Duration(seconds: 1));
      await t.pump();
      expect(paint(), findsNothing);
      expect(done, 1);
    }
  });

  testWidgets('kapalıysa ya da sistemde hareket azaltılmışsa hiç gösterilmez', (t) async {
    for (final a in [app(enabled: false), app(still: true)]) {
      done = 0;
      await t.pumpWidget(Container(key: UniqueKey()));
      await t.pumpWidget(a);
      expect(find.text('ev'), findsOneWidget);
      expect(paint(), findsNothing);
      expect(done, 1);
    }
  });
}
