import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/music.dart';
import 'package:netice/ui/music_player_bar.dart';
import 'package:netice/ui/music_screen.dart';

const _tracks = [
  MusicTrack(id: 'a', title: 'Für Elise', composer: 'B', file: 'a.mp3', seconds: 176),
  MusicTrack(id: 'b', title: 'Clair', composer: 'D', file: 'b.mp3', seconds: 304),
];
Widget _app() {
  final key = GlobalKey<NavigatorState>();
  return MaterialApp(
    navigatorKey: key,
    builder: (_, child) => MusicOverlay(navigatorKey: key, child: child!),
    home: Builder(builder: (context) => Scaffold(body: Center(child: TextButton(onPressed: () => MusicScreen.open(context), child: const Text('Aç'))))),
  );
}
void main() {
  setUp(() { MusicService.testMode = true; MusicService.instance.debugSetTracks(_tracks); MusicService.instance.close(); });
  for (final kind in [PointerDeviceKind.mouse, PointerDeviceKind.touch]) {
  testWidgets('ses çubuğu sürüklenir, düğmelerle açılır/kısılır ($kind)', (t) async {
    t.view.physicalSize = const Size(1400, 900); t.view.devicePixelRatio = 1;
    await t.pumpWidget(_app());
    await t.tap(find.text('Aç')); await t.pumpAndSettle();
    await MusicService.instance.play(0); await t.pumpAndSettle();
    final s = find.byKey(const Key('muzik_ses'));
    final r = t.getRect(s);
    MusicService.instance.setVolume(0.5); await t.pump();
    await t.tapAt(Offset(r.left + r.width * 0.9, r.center.dy), kind: kind); await t.pumpAndSettle();
    expect(MusicService.instance.volume, closeTo(0.92, 0.03));
    await t.dragFrom(Offset(r.left + r.width*0.9, r.center.dy), Offset(-r.width*0.7, 0), kind: kind); await t.pumpAndSettle();
    expect(MusicService.instance.volume, lessThan(0.3));
    await t.tap(find.byKey(const Key('muzik_ac'))); await t.pump();
    final v = MusicService.instance.volume;
    await t.tap(find.byKey(const Key('muzik_kis'))); await t.pump();
    expect(MusicService.instance.volume, closeTo(v - 0.1, 0.001));
    expect(find.text('%${(MusicService.instance.volume * 100).round()}'), findsOneWidget);
    expect(t.widget<Slider>(s).value, MusicService.instance.volume, reason: 'çizgi ses düzeyiyle birlikte hareket eder');
    await t.pageBack(); await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('muzik_bar_ses'))); await t.pump();
    final b = t.getRect(find.byKey(const Key('muzik_bar_ses_cubugu')));
    await t.tapAt(Offset(b.left + b.width*0.9, b.center.dy), kind: kind); await t.pump();
    expect(MusicService.instance.volume, closeTo(0.9, 0.03));
    await t.dragFrom(Offset(b.left + b.width*0.9, b.center.dy), Offset(-b.width*0.7, 0), kind: kind); await t.pump();
    expect(MusicService.instance.volume, lessThan(0.3));
    expect(find.byKey(const Key('muzik_bar_ses_cubugu')), findsOneWidget, reason: 'çubuğu sürüklemek çaları taşımaz/kapatmaz');
    MusicService.instance.setVolume(0.5); await t.pump();
    await t.tap(find.byKey(const Key('muzik_bar_ac'))); await t.pump();
    expect(MusicService.instance.volume, closeTo(0.6, 0.001));
    await t.tap(find.byKey(const Key('muzik_bar_kis'))); await t.pump();
    await t.tap(find.byKey(const Key('muzik_bar_kis'))); await t.pump();
    expect(MusicService.instance.volume, closeTo(0.4, 0.001));
    expect(find.text('%40'), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
  });
  }
}
