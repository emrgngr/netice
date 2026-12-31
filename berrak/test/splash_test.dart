import 'dart:async';
import 'dart:io';

import 'package:berrak/ui/splash.dart';
import 'package:berrak/ui/splash_melody.dart';
import 'package:berrak/ui/theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Fake extends SplashMelody {
  final Future<bool> ready;
  final log = <String>[];
  _Fake(this.ready);
  @override
  Future<bool> prepare() => ready;
  @override
  Future<void> play() async => log.add('çal');
  @override
  Future<void> fadeOut() async => log.add('kıs');
}

void main() {
  var done = 0;
  Widget app({bool enabled = true, bool still = false, SplashMelody? melody}) => MaterialApp(
      theme: theme(C.day),
      home: Builder(
          builder: (x) => MediaQuery(
              data: MediaQuery.of(x).copyWith(disableAnimations: still),
              child: Splash(enabled: enabled, melody: melody, onDone: () => done++, child: const Text('ev')))));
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

  test('melodi dosyası pakette', () => expect(File('assets/sounds/acilis.mp3').lengthSync(), greaterThan(20000)));

  testWidgets('melodi animasyonla çalar, sonunda kesilmez; geçilince kısılır', (t) async {
    final a = _Fake(Future.value(true));
    await t.pumpWidget(app(melody: a));
    await t.pump();
    await t.pump(Splash.length);
    await t.pump(const Duration(seconds: 7));
    expect(a.log, ['çal']);
    expect(done, 1);

    final b = _Fake(Future.value(true));
    await t.pumpWidget(Container(key: UniqueKey()));
    await t.pumpWidget(app(melody: b));
    await t.pump(const Duration(milliseconds: 300));
    await t.tap(paint());
    await t.pump(const Duration(seconds: 1));
    expect(b.log, ['çal', 'kıs']);
  });

  testWidgets('melodi yüklenemezse açılış sessiz sürer', (t) async {
    final a = _Fake(Completer<bool>().future);
    await t.pumpWidget(app(melody: a));
    await t.pump(Splash.wait);
    await t.pump();
    await t.pump(Splash.length);
    await t.pump(const Duration(seconds: 1));
    expect(find.text('ev'), findsOneWidget);
    expect(a.log, ['kıs']);
    await t.pump(const Duration(seconds: 7));
    expect(done, 1);
  });
}
