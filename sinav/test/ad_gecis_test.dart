// Reklam alanında geçişler: görsel ↔ slider ↔ video takılmadan sürmeli.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/ads/ad_slot.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:video_player/video_player.dart';
// ignore: depend_on_referenced_packages
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

import 'demo.dart';

/// Gerçek oynatıcı yerine: açılışı ve bitişi testin yönettiği video.
class _FakeVideo extends VideoPlayerPlatform {
  final Map<int, StreamController<VideoEvent>> events = {};
  final List<String> calls = [];
  bool broken = false;
  int _n = 0;

  int get last => _n;
  int get playing => events.length;

  void ready() => events[_n]!.add(
    VideoEvent(
      eventType: VideoEventType.initialized,
      duration: const Duration(seconds: 15),
      size: const Size(1280, 720),
    ),
  );
  void finish() => events[_n]!.add(VideoEvent(eventType: VideoEventType.completed));

  @override
  Future<void> init() async {}
  @override
  Future<int?> createWithOptions(VideoCreationOptions options) async {
    final id = ++_n;
    final c = events[id] = StreamController<VideoEvent>();
    if (broken) c.addError(PlatformException(code: 'acilamadi', message: 'x'));
    return id;
  }

  @override
  Stream<VideoEvent> videoEventsFor(int id) => events[id]!.stream;
  @override
  Future<void> dispose(int id) async => events.remove(id);
  @override
  Future<void> play(int id) async => calls.add('play $id');
  @override
  Future<void> pause(int id) async {}
  @override
  Future<void> setLooping(int id, bool v) async => calls.add('loop $id $v');
  @override
  Future<void> setVolume(int id, double v) async {}
  @override
  Future<void> setPlaybackSpeed(int id, double v) async {}
  @override
  Future<void> seekTo(int id, Duration p) async {}
  @override
  Future<Duration> getPosition(int id) async => const Duration(seconds: 1);
  @override
  Future<void> setMixWithOthers(bool v) async {}
  @override
  Widget buildViewWithOptions(VideoViewOptions o) => ColoredBox(key: ValueKey('v${o.playerId}'), color: Colors.red);
}

void main() {
  const base = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/medya';
  final files = {
    for (var i = 1; i <= 3; i++) '$base/$i.jpg': File('../test/fixtures/ads/slider$i.jpg'),
    '$base/v.mp4': File('../test/fixtures/ads/serit.jpg'),
  };
  const image = Ad(id: 'g', type: AdType.image, media: '$base/3.jpg', seconds: 4);
  const slider = Ad(
    id: 's',
    type: AdType.slider,
    media: '$base/1.jpg',
    slides: ['$base/1.jpg', '$base/2.jpg'],
    seconds: 3,
  );
  const video = Ad(id: 'v', type: AdType.video, media: '$base/v.mp4');
  final ads = AdService.instance;
  // Hazırlaması uzun sürer; testler aynı veriyi paylaşır.
  final store = demoProgress();
  late _FakeVideo player;

  setUp(() {
    VideoPlayerPlatform.instance = player = _FakeVideo();
    AdSlot.debugForceVideo = true;
    AdSlot.debugCountry = 'TR';
    ads.dismissed.clear();
  });
  tearDown(() => AdSlot.debugForceVideo = false);

  Future<void> show(WidgetTester tester, List<Ad> list) async {
    ads.debugSet(list, files);
    await tester.pumpWidget(
      ProgressScope(
        progress: store,
        child: const MaterialApp(home: Scaffold(body: AdSlot.card(AdPage.home))),
      ),
    );
    await tester.pump();
  }

  String shown(WidgetTester tester) => tester.widget<AdView>(find.byType(AdView)).ad.id;

  /// Saniye saniye ilerletir.
  Future<void> seconds(WidgetTester tester, int n) async {
    for (var i = 0; i < n * 2; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }
  }

  Future<void> close(WidgetTester tester) => tester.pumpWidget(const SizedBox());

  bool hasFile(WidgetTester tester, String name) => tester
      .widgetList<Image>(find.byType(Image))
      .any((i) => i.image is FileImage && (i.image as FileImage).file.path.endsWith(name));

  testWidgets('tek görsel gösterilirken listeye yeni reklam gelince sıra ilerler', (tester) async {
    await show(tester, [image]);
    await seconds(tester, 1);
    ads.debugSet([image, slider], files);
    await seconds(tester, 5);
    expect(shown(tester), 's');
    await close(tester);
  });

  testWidgets('öncelikli slider art arda gelince donmaz', (tester) async {
    await show(tester, [slider.copyWith(weight: 3), image]);
    // Sıra: s g s s. Üçüncü ve dördüncü tur aynı slider.
    final seen = <String>[];
    for (var i = 0; i < 80; i++) {
      await tester.pump(const Duration(milliseconds: 500));
      if (seen.isEmpty || seen.last != shown(tester)) seen.add(shown(tester));
    }
    expect(seen.length, greaterThanOrEqualTo(4), reason: '$seen');
    await close(tester);
  });

  testWidgets('öncelikli video art arda gelince baştan oynar', (tester) async {
    await show(tester, [video.copyWith(weight: 2), image]);
    player.ready();
    await seconds(tester, 1);
    player.finish(); // v → g
    await seconds(tester, 1);
    expect(shown(tester), 'g');
    await seconds(tester, 4); // g → v
    expect(shown(tester), 'v');
    player.ready();
    await seconds(tester, 1);
    final before = player.last;
    player.finish(); // v → v (sıra başa döndü)
    await seconds(tester, 1);
    expect(shown(tester), 'v');
    expect(player.last, before + 1);
    await close(tester);
  });

  testWidgets('slider → video: video açılana kadar son görsel ekranda kalır', (tester) async {
    await show(tester, [slider, video]);
    await seconds(tester, 8);
    expect(shown(tester), 'v');
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(hasFile(tester, 'slider2.jpg'), isTrue);
    player.ready();
    await seconds(tester, 1);
    expect(find.byType(VideoPlayer), findsOneWidget);
    expect(hasFile(tester, 'slider2.jpg'), isFalse);
    await close(tester);
  });

  testWidgets('tek video dönerken yeni reklam gelince döngü biter, sıra ilerler', (tester) async {
    await show(tester, [video]);
    player.ready();
    await seconds(tester, 1);
    expect(player.calls, contains('loop 1 true'));
    ads.debugSet([video, image], files);
    await seconds(tester, 1);
    expect(player.calls.last, 'loop 1 false');
    player.finish();
    await seconds(tester, 1);
    expect(shown(tester), 'g');
    await close(tester);
  });

  testWidgets('açılamayan video boş kutu bırakmaz ve sırayı kilitlemez', (tester) async {
    player.broken = true;
    await show(tester, [video]);
    await seconds(tester, 1);
    expect(find.byType(AdView), findsNothing);
    ads.debugSet([video, slider], files);
    await seconds(tester, 1);
    expect(shown(tester), 's');
    expect(player.last, 1);
    await close(tester);
  });

  testWidgets('slider sıradaki görseli önceden hazırlar', (tester) async {
    await tester.runAsync(() async {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
    });
    await show(tester, [slider]);
    await tester.pump(const Duration(milliseconds: 100));
    final next = await tester.runAsync(
      () => FileImage(files['$base/2.jpg']!).obtainCacheStatus(configuration: ImageConfiguration.empty),
    );
    expect(next!.tracked, isTrue);
    await close(tester);
  });

  testWidgets('sıradaki reklamın görseli önceden hazırlanır', (tester) async {
    await tester.runAsync(() async {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
    });
    await show(tester, [slider, image]);
    await tester.pump(const Duration(milliseconds: 100));
    final next = await tester.runAsync(
      () => FileImage(files['$base/3.jpg']!).obtainCacheStatus(configuration: ImageConfiguration.empty),
    );
    expect(next!.tracked, isTrue);
    await close(tester);
  });

  testWidgets('orana uymayan görsel kesilmeden sığdırılır, uyan görsel alanı doldurur', (tester) async {
    final f = files['$base/1.jpg']!;
    await tester.runAsync(() async {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      final done = Completer<void>();
      FileImage(f)
          .resolve(ImageConfiguration.empty)
          .addListener(ImageStreamListener((_, _) => done.isCompleted ? null : done.complete()));
      await done.future;
    });
    Future<Set<BoxFit?>> fits(double ratio) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(width: 320, child: AspectRatio(aspectRatio: ratio, child: AdPicture(f))),
          ),
        ),
      );
      await tester.pump();
      return tester.widgetList<Image>(find.byType(Image)).map((i) => i.fit).toSet();
    }

    expect(await fits(16 / 9), {BoxFit.cover});
    expect(await fits(4 / 5), {BoxFit.cover, BoxFit.contain});
  });

  testWidgets('alt şerit yalnız kendi yüksekliği kadar yer kaplar', (tester) async {
    ads.debugSet([image.copyWith(format: AdFormat.banner)], files);
    await tester.pumpWidget(
      ProgressScope(
        progress: store,
        child: const MaterialApp(home: Scaffold(bottomNavigationBar: AdBannerBar(AdPage.home))),
      ),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(AdBannerBar)).height, lessThan(200));
    await close(tester);
  });
}
