import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/music.dart';
import 'package:netice/ui/music_player_bar.dart';
import 'package:netice/ui/music_screen.dart';

const _tracks = [
  MusicTrack(id: 'a', title: 'Für Elise', composer: 'Ludwig van Beethoven', file: 'a.mp3', seconds: 176),
  MusicTrack(id: 'b', title: 'Clair de lune', composer: 'Claude Debussy', file: 'b.mp3', seconds: 304),
  MusicTrack(id: 'c', title: 'Kürdîlihicazkâr Saz Semâisi', composer: 'Tanburi Cemil Bey', file: 'c.mp3', seconds: 200, kind: 'turk'),
];

Widget _app() {
  final key = GlobalKey<NavigatorState>();
  return MaterialApp(
    navigatorKey: key,
    builder: (_, child) => MusicOverlay(navigatorKey: key, child: child!),
    home: Builder(
      builder: (context) => Scaffold(
        body: Center(child: TextButton(onPressed: () => MusicScreen.open(context), child: const Text('Aç'))),
      ),
    ),
  );
}

void main() {
  setUp(() {
    MusicService.testMode = true;
    MusicService.instance.debugSetTracks(_tracks);
    MusicService.instance.close();
  });

  testWidgets('müzik varsayılan kapalı: çalar görünmez', (t) async {
    await t.pumpWidget(_app());
    expect(MusicService.instance.playing, isFalse);
    expect(find.byKey(const Key('muzik_bar_cal')), findsNothing);
  });

  testWidgets('parça seçilince her sayfada yüzen çalar çıkar, kapatınca kalkar', (t) async {
    await t.pumpWidget(_app());
    await t.tap(find.text('Aç'));
    await t.pumpAndSettle();
    // Batı ve Türk müziği ayrı bölümlerde.
    expect(find.text('Batı klasik müziği'), findsOneWidget);
    expect(find.text('Klasik Türk müziği'), findsOneWidget);
    await t.tap(find.byKey(const Key('parca_b')));
    await t.pump();
    expect(MusicService.instance.current?.id, 'b');
    expect(MusicService.instance.playing, isTrue);
    // Müzik sayfasındayken yüzen çalar gizli.
    expect(find.byKey(const Key('muzik_bar_cal')), findsNothing);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.byKey(const Key('muzik_bar_cal')), findsOneWidget);
    expect(find.text('Clair de lune'), findsOneWidget);

    // Duraklat ve sonraki.
    await t.tap(find.byKey(const Key('muzik_bar_cal')));
    await t.pump();
    expect(MusicService.instance.playing, isFalse);
    await MusicService.instance.next();
    await t.pump();
    expect(MusicService.instance.current?.id, 'c');
    await MusicService.instance.next();
    expect(MusicService.instance.current?.id, 'a', reason: 'liste sona erince başa döner');

    // Küçült: yuvarlak düğme, dokununca yeniden açılır.
    await t.pump();
    await t.tap(find.byKey(const Key('muzik_kucult')));
    await t.pump();
    expect(find.byKey(const Key('muzik_disk')), findsOneWidget);
    await t.tap(find.byKey(const Key('muzik_disk')));
    await t.pump();
    expect(find.byKey(const Key('muzik_bar_cal')), findsOneWidget);

    // Ses düzeyi.
    await t.tap(find.byKey(const Key('muzik_bar_ses')));
    await t.pump();
    expect(find.byKey(const Key('muzik_bar_ses_cubugu')), findsOneWidget);
    MusicService.instance.setVolume(0.2);
    expect(MusicService.instance.volume, 0.2);

    await t.tap(find.byKey(const Key('muzik_bar_kapat')));
    await t.pump();
    expect(MusicService.instance.active, isFalse);
    expect(find.byKey(const Key('muzik_bar_cal')), findsNothing);
  });

  test('önceki: parçanın ortasındaysa başa sarar', () async {
    final m = MusicService.instance;
    await m.play(1);
    await m.seek(const Duration(seconds: 30));
    await m.previous();
    expect(m.current?.id, 'b');
    expect(m.position, Duration.zero);
    await m.previous();
    expect(m.current?.id, 'a');
  });

  test('liste dosyası okunur', () {
    final t = MusicTrack.fromJson({
      'id': 'x', 'ad': 'Peşrev', 'besteci': 'Itri', 'tur': 'turk', 'lisans': 'Public domain',
      'kaynak': 'https://commons.wikimedia.org/wiki/File:X.ogg', 'dosya': 'x.mp3', 'sure': 200, 'boyut': 1000,
    });
    expect(t.turkish, isTrue);
    expect(t.url, '${MusicService.baseUrl}/x.mp3');
    expect(formatTrackTime(const Duration(seconds: 200)), '3:20');
  });
}
