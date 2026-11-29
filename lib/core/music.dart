import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Müzik bölümündeki bir parça. Liste "muzik-arsivi" sürümündeki muzik.json
/// dosyasından gelir (tool/muzik/hazirla.py üretir); her kayıt Wikimedia
/// Commons'ta Public domain ya da CC0 lisanslıdır.
class MusicTrack {
  final String id;
  final String title;
  final String composer;
  final String performer;
  final String license;
  final String licenseUrl;
  final String source;
  final String file;
  final int seconds;
  final int bytes;

  /// 'bati' (Batı klasik müziği) ya da 'turk' (klasik Türk müziği).
  final String kind;

  const MusicTrack({
    required this.id,
    required this.title,
    required this.composer,
    this.performer = '',
    this.license = '',
    this.licenseUrl = '',
    this.source = '',
    required this.file,
    this.seconds = 0,
    this.bytes = 0,
    this.kind = 'bati',
  });

  factory MusicTrack.fromJson(Map<String, dynamic> j) => MusicTrack(
        id: j['id'] as String,
        title: j['ad'] as String? ?? '',
        composer: j['besteci'] as String? ?? '',
        performer: j['icra'] as String? ?? '',
        license: j['lisans'] as String? ?? '',
        licenseUrl: j['lisansAdresi'] as String? ?? '',
        source: j['kaynak'] as String? ?? '',
        file: j['dosya'] as String? ?? '${j['id']}.mp3',
        seconds: (j['sure'] as num?)?.toInt() ?? 0,
        bytes: (j['boyut'] as num?)?.toInt() ?? 0,
        kind: j['tur'] as String? ?? 'bati',
      );

  bool get turkish => kind == 'turk';

  String get url => '${MusicService.baseUrl}/$file';
}

/// Arka plan müziği: uygulama içinde gezinirken çalan, isteğe bağlı çalar.
///
/// Varsayılan kapalıdır: kullanıcı Müzik bölümünden bir parça başlatmadan
/// hiçbir şey çalmaz, uygulama açılırken de kendiliğinden başlamaz.
/// Parçalar uygulamanın içinde değildir (boyut büyümesin); internetten akışla
/// çalınır, istenirse cihaza indirilip internetsiz de dinlenir.
class MusicService extends ChangeNotifier {
  MusicService._();
  static final instance = MusicService._();

  static const baseUrl = 'https://github.com/emrgngr/netice/releases/download/muzik-arsivi';

  /// Testlerde çalar ve ağ kullanılmaz.
  @visibleForTesting
  static bool testMode = false;

  List<MusicTrack> tracks = const [];
  bool loading = false;
  bool loadFailed = false;

  /// Çalan (ya da duraklatılmış) parçanın sırası; null ise çalar kapalı.
  int? index;
  bool playing = false;
  bool buffering = false;
  double volume = 0.5;
  bool shuffle = false;

  /// Çalar küçültülmüş mü (yalnız yuvarlak düğme görünür).
  bool collapsed = false;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  final Set<String> downloaded = {};
  final Map<String, double> downloading = {};

  AudioPlayer? _player;
  Directory? _dir;
  bool _prefsLoaded = false;
  final _rnd = Random();

  MusicTrack? get current => index == null || index! >= tracks.length ? null : tracks[index!];
  bool get active => current != null;

  Future<Directory> _folder() async {
    final d = _dir ??= Directory('${(await getApplicationSupportDirectory()).path}/muzik');
    if (!d.existsSync()) d.createSync(recursive: true);
    return d;
  }

  File _fileFor(Directory d, MusicTrack t) => File('${d.path}/${t.file}');

  /// Ses düzeyi ve karışık çalma tercihi.
  Future<void> _loadPrefs() async {
    if (_prefsLoaded || testMode) return;
    _prefsLoaded = true;
    try {
      final f = File('${(await _folder()).path}/ayar.json');
      if (f.existsSync()) {
        final j = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
        volume = ((j['ses'] as num?)?.toDouble() ?? volume).clamp(0.0, 1.0);
        shuffle = j['karisik'] as bool? ?? shuffle;
      }
    } catch (_) {}
  }

  void _savePrefs() {
    if (testMode) return;
    _folder().then((d) {
      File('${d.path}/ayar.json').writeAsStringSync(jsonEncode({'ses': volume, 'karisik': shuffle}));
    }).catchError((_) {});
  }

  /// Parça listesini yükler: önce cihazdaki kopya, sonra internetten güncel liste.
  Future<void> loadList({bool force = false}) async {
    if (loading || (tracks.isNotEmpty && !force)) return;
    await _loadPrefs();
    if (testMode) return;
    loading = true;
    loadFailed = false;
    notifyListeners();
    final d = await _folder();
    final cache = File('${d.path}/muzik.json');
    try {
      if (tracks.isEmpty && cache.existsSync()) _parse(cache.readAsStringSync());
    } catch (_) {}
    _scanDownloads(d);
    notifyListeners();
    try {
      final r = await http.get(Uri.parse('$baseUrl/muzik.json')).timeout(const Duration(seconds: 30));
      if (r.statusCode == 200) {
        final body = utf8.decode(r.bodyBytes);
        _parse(body);
        cache.writeAsStringSync(body);
        _scanDownloads(d);
      } else if (tracks.isEmpty) {
        loadFailed = true;
      }
    } catch (_) {
      if (tracks.isEmpty) loadFailed = true;
    }
    loading = false;
    notifyListeners();
  }

  void _parse(String body) {
    final j = jsonDecode(body) as Map<String, dynamic>;
    final playingId = current?.id;
    tracks = [for (final p in (j['parcalar'] as List? ?? const [])) MusicTrack.fromJson(p as Map<String, dynamic>)];
    if (playingId != null) {
      final i = tracks.indexWhere((t) => t.id == playingId);
      index = i < 0 ? null : i;
    }
  }

  void _scanDownloads(Directory d) {
    downloaded
      ..clear()
      ..addAll(tracks.where((t) => _fileFor(d, t).existsSync()).map((t) => t.id));
  }

  /// Testler ve önizleme görselleri için hazır liste.
  @visibleForTesting
  void debugSetTracks(List<MusicTrack> list, {int? playingIndex, bool isPlaying = false}) {
    tracks = list;
    index = playingIndex;
    playing = isPlaying;
    notifyListeners();
  }

  AudioPlayer _ensurePlayer() {
    final existing = _player;
    if (existing != null) return existing;
    final p = AudioPlayer(playerId: 'netice_muzik');
    // Android'de müzik ses odağını alır (başka uygulamanın müziği durur);
    // okuma bip sesleri odağı almadığı için müzik onlarla kesilmez.
    p.setAudioContext(AudioContextConfig(focus: AudioContextConfigFocus.gain).build()).catchError((_) {});
    p.onPlayerComplete.listen((_) => next(auto: true));
    p.onPositionChanged.listen((d) {
      position = d;
      notifyListeners();
    });
    p.onDurationChanged.listen((d) {
      duration = d;
      notifyListeners();
    });
    p.onPlayerStateChanged.listen((s) {
      final now = s == PlayerState.playing;
      if (now != playing) {
        playing = now;
        if (now) buffering = false;
        notifyListeners();
      }
    });
    return _player = p;
  }

  /// [i]. parçayı baştan çalar.
  Future<void> play(int i) async {
    if (i < 0 || i >= tracks.length) return;
    await _loadPrefs();
    index = i;
    collapsed = false;
    position = Duration.zero;
    duration = Duration(seconds: tracks[i].seconds);
    if (testMode) {
      playing = true;
      notifyListeners();
      return;
    }
    buffering = true;
    notifyListeners();
    final t = tracks[i];
    try {
      final p = _ensurePlayer();
      await p.stop();
      await p.setVolume(volume);
      final f = _fileFor(await _folder(), t);
      if (f.existsSync()) {
        await p.play(DeviceFileSource(f.path, mimeType: 'audio/mpeg'));
      } else {
        await p.play(UrlSource(t.url, mimeType: 'audio/mpeg'));
      }
    } catch (_) {
      buffering = false;
      playing = false;
      notifyListeners();
    }
  }

  /// Çal / duraklat. Çalar kapalıysa listenin başından (karışıksa rastgele) başlar.
  Future<void> toggle() async {
    if (!active) {
      if (tracks.isEmpty) await loadList();
      if (tracks.isEmpty) return;
      return play(shuffle ? _rnd.nextInt(tracks.length) : 0);
    }
    if (testMode) {
      playing = !playing;
      notifyListeners();
      return;
    }
    final p = _ensurePlayer();
    if (playing) {
      await p.pause();
    } else {
      await p.resume();
    }
  }

  /// Çalıyorsa duraklatır (ör. video rehber açılınca). Sonra kendiliğinden başlamaz.
  Future<void> pause() async {
    if (!playing) return;
    if (testMode) {
      playing = false;
      notifyListeners();
      return;
    }
    await _player?.pause();
  }

  Future<void> next({bool auto = false}) async {
    if (tracks.isEmpty) return;
    final i = index ?? -1;
    if (shuffle && tracks.length > 1) {
      var n = i;
      while (n == i) {
        n = _rnd.nextInt(tracks.length);
      }
      return play(n);
    }
    return play((i + 1) % tracks.length);
  }

  Future<void> previous() async {
    if (tracks.isEmpty) return;
    // Parçanın başındaysa öncekine, değilse aynı parçanın başına döner.
    if (position.inSeconds > 4 && index != null) return seek(Duration.zero);
    final i = index ?? 0;
    return play((i - 1 + tracks.length) % tracks.length);
  }

  Future<void> seek(Duration d) async {
    position = d;
    notifyListeners();
    if (!testMode) await _player?.seek(d);
  }

  void setVolume(double v) {
    volume = v.clamp(0.0, 1.0);
    _player?.setVolume(volume);
    notifyListeners();
    _savePrefs();
  }

  void setShuffle(bool v) {
    shuffle = v;
    notifyListeners();
    _savePrefs();
  }

  void setCollapsed(bool v) {
    collapsed = v;
    notifyListeners();
  }

  /// Müziği tamamen kapatır; çalar ekrandan kalkar.
  Future<void> close() async {
    index = null;
    playing = false;
    buffering = false;
    position = Duration.zero;
    notifyListeners();
    if (!testMode) await _player?.stop();
  }

  /// Parçayı cihaza indirir: internet olmadan da çalar.
  Future<bool> download(MusicTrack t) async {
    if (downloaded.contains(t.id) || downloading.containsKey(t.id) || testMode) return true;
    downloading[t.id] = 0;
    notifyListeners();
    final d = await _folder();
    final tmp = File('${d.path}/${t.file}.part');
    final client = http.Client();
    try {
      final res = await client.send(http.Request('GET', Uri.parse(t.url)));
      if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
      final total = res.contentLength ?? t.bytes;
      final sink = tmp.openWrite();
      var got = 0;
      await for (final chunk in res.stream) {
        sink.add(chunk);
        got += chunk.length;
        if (total > 0) {
          downloading[t.id] = got / total;
          notifyListeners();
        }
      }
      await sink.close();
      await tmp.rename(_fileFor(d, t).path);
      downloaded.add(t.id);
      return true;
    } catch (_) {
      try {
        if (tmp.existsSync()) tmp.deleteSync();
      } catch (_) {}
      return false;
    } finally {
      client.close();
      downloading.remove(t.id);
      notifyListeners();
    }
  }

  Future<void> downloadAll() async {
    for (final t in List.of(tracks)) {
      if (!downloaded.contains(t.id)) await download(t);
    }
  }

  Future<void> removeDownload(MusicTrack t) async {
    try {
      final f = _fileFor(await _folder(), t);
      if (f.existsSync()) f.deleteSync();
    } catch (_) {}
    downloaded.remove(t.id);
    notifyListeners();
  }

  /// İndirilen parçaların toplam boyutu (bayt).
  int get downloadedBytes => tracks.where((t) => downloaded.contains(t.id)).fold(0, (a, t) => a + t.bytes);
}

/// 3:25 biçiminde süre.
String formatTrackTime(Duration d) {
  final s = d.inSeconds;
  final h = s ~/ 3600;
  final m = (s % 3600) ~/ 60;
  final ss = (s % 60).toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}
