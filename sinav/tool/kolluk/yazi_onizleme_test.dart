// Yazı tipi ve punto ayarı önizlemesi → build/yazi_ayari/*.png
// flutter test tool/kolluk/yazi_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';
import 'package:netice_sinav/ui/tools_screen.dart';
import 'package:netice_sinav/ui/topic_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show loadFonts;

Widget _app(Progress p, Widget home) => ProgressScope(
      progress: p,
      child: Builder(
        builder: (context) {
          final pp = ProgressScope.of(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            supportedLocales: const [Locale('tr')],
            locale: const Locale('tr'),
            theme: buildTheme(SinavColors.day, font: pp.font),
            builder: (c, child) => MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(pp.textScale)), child: child!),
            home: home,
          );
        },
      ),
    );

Future<void> _kaydet(WidgetTester tester, String ad) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/yazi_ayari/$ad.png')..parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('yazı ayarı', (tester) async {
    await tester.runAsync(() async {
      await loadFonts();
      for (final f in Directory('assets/fonts/extra').listSync().whereType<File>().where((f) => f.path.endsWith('-Regular.ttf'))) {
        final aile = f.uri.pathSegments.last.replaceAll('-Regular.ttf', '');
        final l = FontLoader(aile)
          ..addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())))
          ..addFont(Future.value(ByteData.sublistView(File(f.path.replaceAll('-Regular', '-Bold')).readAsBytesSync())));
        await l.load();
      }
    });
    tester.view.physicalSize = const Size(390, 844) * 2;
    tester.view.devicePixelRatio = 2;
    final p = demoProgress();
    // 1) Okuma ve ses ekranı
    await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: _app(p, const ReadingSettingsScreen())));
    await tester.pump(const Duration(seconds: 1));
    await _kaydet(tester, '1_ayarlar_ust');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
    await tester.pump(const Duration(milliseconds: 500));
    await _kaydet(tester, '2_ayarlar_yazi_tipleri');
    // 2) Konu anlatımı: Literata, %130
    p.setFont('Literata');
    p.setTextScale(1.3);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: _app(p, TopicScreen(topic: Content.topic('km_arama')!))));
    await tester.pump(const Duration(seconds: 1));
    await _kaydet(tester, '3_anlatim_literata_130');
    await tester.tap(find.byKey(const ValueKey('yazi-ayari')));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await _kaydet(tester, '4_aa_penceresi');
  });
}
