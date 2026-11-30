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
    await t.ensureVisible(find.byKey(const Key('parca_b')));
    await t.pumpAndSettle();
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

  test('çalma listesi: sonraki/önceki yalnız listede ilerler', () async {
    final m = MusicService.instance;
    final l = m.createPlaylist('Sabah', trackIds: ['c', 'a']);
    expect(m.playlists.single.name, 'Sabah');
    await m.play(m.tracks.indexWhere((t) => t.id == 'c'), fromList: l.id);
    expect(m.queue.map((t) => t.id), ['c', 'a']);
    await m.next();
    expect(m.current?.id, 'a');
    await m.next();
    expect(m.current?.id, 'c', reason: 'liste sonunda başa döner, b atlanır');
    m.addToPlaylist(l, m.byId('b')!);
    m.movePlaylistTrack(l, 2, 0);
    expect(l.trackIds, ['b', 'c', 'a']);
    m.removeFromPlaylist(l, m.byId('c')!);
    expect(l.trackIds, ['b', 'a']);
    m.renamePlaylist(l, 'Akşam');
    expect(l.name, 'Akşam');
    m.deletePlaylist(l);
    expect(m.playlists, isEmpty);
    expect(m.queueListId, isNull);
    expect(m.queue.length, 3, reason: 'liste silinince tüm müzikler çalınır');
  });

  test('tek parça tekrarı ve karışık çalma ayarı', () async {
    final m = MusicService.instance;
    m.setRepeatOne(true);
    expect(m.repeatOne, isTrue);
    m.setRepeatOne(false);
    m.setShuffle(true);
    await m.play(0);
    await m.next();
    expect(m.current?.id, isNot('a'), reason: 'karışıkta aynı parça art arda çalmaz');
    m.setShuffle(false);
  });

  test('Commons arama yanıtı: yalnız kamu malı / CC0 ve MP3 çalınabilenler', () {
    String page(int id, String title, String license, {String mime = 'application/ogg', bool mp3 = true, num duration = 200}) =>
        '{"pageid":$id,"index":$id,"title":"$title","videoinfo":[{"url":"https://upload.wikimedia.org/x/$id.ogg",'
        '"descriptionurl":"https://commons.wikimedia.org/wiki/$title","mime":"$mime","duration":$duration,'
        '"extmetadata":{"LicenseShortName":{"value":"$license"},"Artist":{"value":"<a href=\\"x\\">Musopen</a>"}},'
        '"derivatives":[${mp3 ? '{"src":"https://upload.wikimedia.org/t/$id.ogg.mp3","type":"audio/mpeg; codecs=\\"mp3\\""}' : ''}]}]}';
    final body = '{"query":{"pages":['
        '${page(1, 'File:Chopin_-_Nocturne_op._9.ogg', 'Public domain')},'
        '${page(2, 'File:Modern piece.ogg', 'CC BY-SA 4.0')},'
        '${page(3, 'File:Bach Air.ogg', 'CC0')},'
        '${page(4, 'File:Only ogg.ogg', 'Public domain', mp3: false)},'
        '${page(5, 'File:Speech.ogg', 'Public domain', duration: 3)},'
        '${page(6, 'File:Direct.mp3', 'Public domain', mime: 'audio/mpeg', mp3: false)},'
        '${page(7, 'File:Attribution.ogg', 'CC BY 3.0')}'
        ']}}';
    final r = MusicService.parseCommonsSearch(body);
    expect(r.map((t) => t.title), ['Chopin - Nocturne op. 9', 'Bach Air', 'Direct']);
    expect(r.first.directUrl, 'https://upload.wikimedia.org/t/1.ogg.mp3');
    expect(r.first.composer, 'Musopen');
    expect(r.first.found, isTrue);
    expect(r.last.directUrl, 'https://upload.wikimedia.org/x/6.ogg');
    expect(MusicService.isFreeLicense('Public domain'), isTrue);
    expect(MusicService.isFreeLicense('CC0'), isTrue);
    expect(MusicService.isFreeLicense('CC BY 4.0'), isFalse);
    expect(MusicService.isFreeLicense('CC BY-NC 2.0'), isFalse);
  });

  test('bulunan parça eklenir, listeye konur ve kaldırılır', () async {
    final m = MusicService.instance;
    const f = MusicTrack(id: 'c99', title: 'Bulunan', composer: '', file: 'c99.mp3', kind: 'bulunan', directUrl: 'https://x/y.mp3');
    final l = m.createPlaylist('Keşif');
    await m.addFound(f, toList: l);
    expect(m.inLibrary(f), isTrue);
    expect(l.trackIds, ['c99']);
    expect(m.byId('c99')?.url, 'https://x/y.mp3');
    m.removeFound(f);
    expect(m.inLibrary(f), isFalse);
    expect(l.trackIds, isEmpty);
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
