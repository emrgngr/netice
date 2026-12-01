import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Müzik bölümündeki bir parça.
///
/// İki kaynaktan gelir: (1) "muzik-arsivi" sürümündeki hazır liste
/// (tool/muzik/hazirla.py), (2) kullanıcının "Müzik bul" ile Wikimedia
/// Commons'tan bulup eklediği parçalar ([kind] 'bulunan', [directUrl] dolu).
/// Her ikisinde de kaydın kendisi Public domain ya da CC0 lisanslıdır.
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

  /// 'bati' (Batı klasik), 'turk' (Türk müziği) ya da 'bulunan' (kullanıcının bulduğu).
  final String kind;

  /// Arşiv dışındaki parçanın doğrudan MP3 adresi.
  final String? directUrl;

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
    this.directUrl,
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
        directUrl: j['adres'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'ad': title,
        'besteci': composer,
        'icra': performer,
        'lisans': license,
        'lisansAdresi': licenseUrl,
        'kaynak': source,
        'dosya': file,
        'sure': seconds,
        'boyut': bytes,
        'tur': kind,
        if (directUrl != null) 'adres': directUrl,
      };

  bool get turkish => kind == 'turk';
  bool get found => kind == 'bulunan';

  String get url => directUrl ?? '${MusicService.baseUrl}/$file';
}

/// Kullanıcının oluşturduğu çalma listesi.
class MusicPlaylist {
  final String id;
  String name;
  final List<String> trackIds;
  MusicPlaylist({required this.id, required this.name, List<String>? trackIds}) : trackIds = trackIds ?? [];

  factory MusicPlaylist.fromJson(Map<String, dynamic> j) => MusicPlaylist(
        id: j['id'] as String,
        name: j['ad'] as String? ?? '',
        trackIds: [for (final t in (j['parcalar'] as List? ?? const [])) t as String],
      );

  Map<String, dynamic> toJson() => {'id': id, 'ad': name, 'parcalar': trackIds};
}

/// "Müzik bul" ekranındaki hazır keşif konuları: arama sözcükleri Wikimedia
/// Commons'ta kullanılır, sonuçlardan yalnız kamu malı / CC0 olanlar alınır.
class MusicTopic {
  final String key;
  final String query;
  const MusicTopic(this.key, this.query);

  static const all = [
    MusicTopic('piyano', 'piano sonata OR nocturne OR prelude musopen'),
    MusicTopic('senfoni', 'symphony orchestra musopen'),
    MusicTopic('barok', 'Bach OR Vivaldi OR Handel OR Telemann concerto'),
    MusicTopic('yayli', 'string quartet OR cello OR violin sonata'),
    MusicTopic('gitar', 'classical guitar'),
    MusicTopic('opera', 'opera aria OR overture'),
    MusicTopic('turk', 'Ottoman OR taksim OR saz semaisi OR peşrev OR Turkish march'),
    MusicTopic('marslar', 'march military band'),
    MusicTopic('caz', 'jazz 1920s OR ragtime'),
    MusicTopic('halk', 'folk song traditional'),
    MusicTopic('sakin', 'lullaby OR adagio OR largo OR romance'),
    MusicTopic('koro', 'choir OR chorus OR motet'),
  ];
}

/// Arka plan müziği: uygulama içinde gezinirken çalan, isteğe bağlı çalar.
///
/// Varsayılan kapalıdır: kullanıcı bir parça başlatmadan hiçbir şey çalmaz.
/// Parçalar uygulamanın içinde değildir; ilk çalışta cihaza indirilir
/// (GitHub ve Wikimedia dosyaları "indirilecek dosya" olarak gönderdiği için
/// doğrudan akış bazı cihazlarda çalmıyordu), sonra internetsiz de çalar.
class MusicService extends ChangeNotifier {
  MusicService._();
  static final instance = MusicService._();

  static const baseUrl = 'https://github.com/emrgngr/netice/releases/download/muzik-arsivi';
  static const commonsApi = 'https://commons.wikimedia.org/w/api.php';

  /// Wikimedia, istekte uygulamanın adını ve iletişim adresini ister.
  static const _headers = {
    'User-Agent': 'NeticeApp/1.0 (https://www.neticeoptik.com; info@neticeoptik.com)',
    'Api-User-Agent': 'NeticeApp/1.0 (https://www.neticeoptik.com; info@neticeoptik.com)',
  };

  /// Testlerde çalar ve ağ kullanılmaz.
  static bool testMode = false;

  /// Arşiv + kullanıcının bulduğu parçalar.
  List<MusicTrack> tracks = const [];
  List<MusicTrack> _archive = const [];
  final List<MusicTrack> _found = [];
  final List<MusicPlaylist> playlists = [];

  /// Çalınan liste (null: tüm müzikler). Sonraki/önceki bu listede ilerler.
  String? queueListId;

  bool loading = false;
  bool loadFailed = false;

  /// Son hata (ör. internet yok); arayüzde gösterilir.
  String? error;

  /// Çalan (ya da duraklatılmış) parçanın sırası; null ise çalar kapalı.
  int? index;
  bool playing = false;
  bool buffering = false;
  double volume = 0.5;
  bool shuffle = false;

  /// Tek parçayı tekrar çal.
  bool repeatOne = false;

  /// Çalar küçültülmüş mü (yalnız yuvarlak düğme görünür).
  bool collapsed = false;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  final Set<String> downloaded = {};
  final Map<String, double> downloading = {};

  /// Otomatik bulma sürüyor mu (konu anahtarı).
  String? discovering;

  AudioPlayer? _player;
  Directory? _dir;
  bool _prefsLoaded = false;
  int _playToken = 0;
  final _rnd = Random();

  MusicTrack? get current => index == null || index! >= tracks.length ? null : tracks[index!];
  bool get active => current != null;

  MusicTrack? byId(String id) {
    for (final t in tracks) {
      if (t.id == id) return t;
    }
    return null;
  }

  MusicPlaylist? playlistById(String? id) {
    if (id == null) return null;
    for (final p in playlists) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Çalınan listenin parçaları (sırasıyla).
  List<MusicTrack> get queue {
    final pl = playlistById(queueListId);
    if (pl == null) return tracks;
    return [for (final id in pl.trackIds) ?byId(id)];
  }

  /// Testlerde müzik klasörü (path_provider yerine).
  static Directory? debugFolder;

  Future<Directory> _folder() async {
    final d = _dir ??= debugFolder ?? Directory('${(await getApplicationSupportDirectory()).path}/muzik');
    if (!d.existsSync()) d.createSync(recursive: true);
    return d;
  }

  File _fileFor(Directory d, MusicTrack t) => File('${d.path}/${t.file}');

  void _rebuild() {
    final playingId = current?.id;
    final ids = <String>{};
    tracks = [
      for (final t in [..._archive, ..._found])
        if (ids.add(t.id)) t,
    ];
    if (playingId != null) {
      final i = tracks.indexWhere((t) => t.id == playingId);
      index = i < 0 ? null : i;
    }
  }

  /// Ses düzeyi, karışık çalma, çalma listeleri ve bulunan parçalar.
  Future<void> _loadPrefs() async {
    if (_prefsLoaded || testMode) return;
    _prefsLoaded = true;
    try {
      final d = await _folder();
      final f = File('${d.path}/ayar.json');
      if (f.existsSync()) {
        final j = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
        volume = ((j['ses'] as num?)?.toDouble() ?? volume).clamp(0.0, 1.0);
        shuffle = j['karisik'] as bool? ?? shuffle;
        repeatOne = j['tekrar'] as bool? ?? repeatOne;
        playlists
          ..clear()
          ..addAll([for (final p in (j['listeler'] as List? ?? const [])) MusicPlaylist.fromJson(p as Map<String, dynamic>)]);
      }
      final k = File('${d.path}/kutuphane.json');
      if (k.existsSync()) {
        _found
          ..clear()
          ..addAll([for (final p in (jsonDecode(k.readAsStringSync()) as List)) MusicTrack.fromJson(p as Map<String, dynamic>)]);
      }
      _rebuild();
    } catch (_) {}
  }

  void _savePrefs() {
    if (testMode) return;
    _folder().then((d) {
      File('${d.path}/ayar.json').writeAsStringSync(jsonEncode({
        'ses': volume,
        'karisik': shuffle,
        'tekrar': repeatOne,
        'listeler': [for (final p in playlists) p.toJson()],
      }));
      File('${d.path}/kutuphane.json').writeAsStringSync(jsonEncode([for (final t in _found) t.toJson()]));
    }).catchError((_) {});
  }

  /// Parça listesini yükler: önce cihazdaki kopya, sonra internetten güncel liste.
  Future<void> loadList({bool force = false}) async {
    await _loadPrefs();
    if (loading || (_archive.isNotEmpty && !force)) return;
    if (testMode) return;
    loading = true;
    loadFailed = false;
    notifyListeners();
    final d = await _folder();
    final cache = File('${d.path}/muzik.json');
    try {
      if (_archive.isEmpty && cache.existsSync()) _parse(cache.readAsStringSync());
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
      } else if (_archive.isEmpty) {
        loadFailed = true;
      }
    } catch (_) {
      if (_archive.isEmpty) loadFailed = true;
    }
    loading = false;
    notifyListeners();
  }

  void _parse(String body) {
    final j = jsonDecode(body) as Map<String, dynamic>;
    _archive = [for (final p in (j['parcalar'] as List? ?? const [])) MusicTrack.fromJson(p as Map<String, dynamic>)];
    _rebuild();
  }

  void _scanDownloads(Directory d) {
    downloaded
      ..clear()
      ..addAll(tracks.where((t) => _fileFor(d, t).existsSync()).map((t) => t.id));
  }

  /// Testler ve önizleme görselleri için hazır liste.
  void debugSetTracks(List<MusicTrack> list, {int? playingIndex, bool isPlaying = false}) {
    _archive = list;
    _found.clear();
    playlists.clear();
    queueListId = null;
    tracks = list;
    index = playingIndex;
    playing = isPlaying;
    error = null;
    notifyListeners();
  }

  AudioPlayer _ensurePlayer() {
    final existing = _player;
    if (existing != null) return existing;
    final p = AudioPlayer(playerId: 'netice_muzik');
    // Varsayılan konum güncelleyici her karede (saniyede 60 kez) yerel
    // oynatıcıya soru sorar ve yanıtı beklemez. Windows'ta her soru yavaş
    // olduğundan istekler birikiyor, Duraklat/Ses gibi komutlar sıranın
    // sonunda dakikalarca bekliyordu. Konum artık sırayla, yarım saniyede bir sorulur.
    p.positionUpdater = SerialPositionUpdater(getPosition: p.getCurrentPosition);
    // Android'de müzik ses odağını alır; okuma bip sesleri odağı almadığı için
    // müzik onlarla kesilmez. Masaüstünde bu ayar yoktur, hata yok sayılır.
    if (Platform.isAndroid || Platform.isIOS) {
      p.setAudioContext(AudioContextConfig(focus: AudioContextConfigFocus.gain).build()).catchError((_) {});
    }
    p.onPlayerComplete.listen((_) => repeatOne && index != null ? play(index!) : next(auto: true));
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
    p.onLog.listen((_) {}, onError: (Object e) {
      error = 'oynatilamadi';
      buffering = false;
      playing = false;
      notifyListeners();
    });
    return _player = p;
  }

  /// [i]. parçayı baştan çalar. Parça cihazda yoksa önce indirilir, sonra
  /// cihazdaki dosyadan çalınır (her platformda güvenilir yol budur).
  Future<void> play(int i, {String? fromList}) async {
    if (i < 0 || i >= tracks.length) return;
    await _loadPrefs();
    if (fromList != null) queueListId = fromList == '' ? null : fromList;
    final token = ++_playToken;
    index = i;
    collapsed = false;
    error = null;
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
      final f = _fileFor(await _folder(), t);
      if (!f.existsSync()) {
        final ok = await download(t);
        if (token != _playToken) return; // bu arada başka parça seçildi
        if (!ok) {
          error = 'indirilemedi';
          buffering = false;
          playing = false;
          notifyListeners();
          return;
        }
      }
      await p.setVolume(volume);
      await p.play(DeviceFileSource(f.path, mimeType: 'audio/mpeg'));
    } catch (_) {
      if (token != _playToken) return;
      error = 'oynatilamadi';
      buffering = false;
      playing = false;
      notifyListeners();
    }
  }

  /// Çal / duraklat. Çalar kapalıysa listenin başından (karışıksa rastgele) başlar.
  Future<void> toggle() async {
    if (!active) {
      if (tracks.isEmpty) await loadList();
      final q = queue;
      if (q.isEmpty) return;
      final t = shuffle ? q[_rnd.nextInt(q.length)] : q.first;
      return play(tracks.indexOf(t));
    }
    if (testMode) {
      playing = !playing;
      notifyListeners();
      return;
    }
    final p = _ensurePlayer();
    if (playing) {
      await p.pause();
    } else if (buffering) {
      return;
    } else if (p.source == null || error != null) {
      await play(index!);
    } else {
      _applyVolume();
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
    final q = queue;
    if (q.isEmpty) return;
    final cur = current;
    final pos = cur == null ? -1 : q.indexOf(cur);
    MusicTrack n;
    if (shuffle && q.length > 1) {
      do {
        n = q[_rnd.nextInt(q.length)];
      } while (n == cur);
    } else {
      n = q[(pos + 1) % q.length];
    }
    return play(tracks.indexOf(n));
  }

  Future<void> previous() async {
    final q = queue;
    if (q.isEmpty) return;
    // Parçanın ortasındaysa aynı parçanın başına, başındaysa öncekine döner.
    if (position.inSeconds > 4 && index != null) return seek(Duration.zero);
    final cur = current;
    final pos = cur == null ? 0 : max(0, q.indexOf(cur));
    return play(tracks.indexOf(q[(pos - 1 + q.length) % q.length]));
  }

  Future<void> seek(Duration d) async {
    position = d;
    notifyListeners();
    if (!testMode) await _player?.seek(d);
  }

  Timer? _volumeSave;

  /// Ses düzeyi (0–1). Çubuk sürüklenirken her harekette çağrılır: çizgi
  /// hemen güncellenir, ayar dosyası ise sürükleme bitince bir kez yazılır
  /// (Windows'ta her harekette dosya yazmak çubuğu takılı gösteriyordu).
  void setVolume(double v) {
    volume = (v.clamp(0.0, 1.0) * 100).roundToDouble() / 100;
    notifyListeners();
    _applyVolume();
    if (testMode) return;
    _volumeSave?.cancel();
    _volumeSave = Timer(const Duration(milliseconds: 600), _savePrefs);
  }

  /// Sesi bir adım (%10) açar ya da kısar.
  void stepVolume(int dir) => setVolume(volume + dir * 0.1);

  bool _volumeBusy = false;
  bool _volumePending = false;

  /// Ses düzeyini oynatıcıya iletir. Çubuk sürüklenirken art arda gelen
  /// değerler birikmesin diye aynı anda tek istek gider; arada gelenlerden
  /// yalnız sonuncusu uygulanır.
  Future<void> _applyVolume() async {
    final p = _player;
    if (p == null || testMode) return;
    if (_volumeBusy) {
      _volumePending = true;
      return;
    }
    _volumeBusy = true;
    try {
      do {
        _volumePending = false;
        try {
          await p.setVolume(volume);
        } catch (_) {}
      } while (_volumePending);
    } finally {
      _volumeBusy = false;
    }
  }

  void setShuffle(bool v) {
    shuffle = v;
    notifyListeners();
    _savePrefs();
  }

  void setRepeatOne(bool v) {
    repeatOne = v;
    notifyListeners();
    _savePrefs();
  }

  void setCollapsed(bool v) {
    collapsed = v;
    notifyListeners();
  }

  /// Müziği tamamen kapatır; çalar ekrandan kalkar.
  Future<void> close() async {
    _playToken++;
    index = null;
    playing = false;
    buffering = false;
    error = null;
    position = Duration.zero;
    notifyListeners();
    if (!testMode) await _player?.stop();
  }

  // ---------------------------------------------------------------- listeler

  MusicPlaylist createPlaylist(String name, {List<String> trackIds = const []}) {
    final p = MusicPlaylist(
      id: 'l${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim().isEmpty ? 'Liste ${playlists.length + 1}' : name.trim(),
      trackIds: [...trackIds],
    );
    playlists.add(p);
    notifyListeners();
    _savePrefs();
    return p;
  }

  void renamePlaylist(MusicPlaylist p, String name) {
    if (name.trim().isEmpty) return;
    p.name = name.trim();
    notifyListeners();
    _savePrefs();
  }

  void deletePlaylist(MusicPlaylist p) {
    playlists.remove(p);
    if (queueListId == p.id) queueListId = null;
    notifyListeners();
    _savePrefs();
  }

  void addToPlaylist(MusicPlaylist p, MusicTrack t) {
    if (!p.trackIds.contains(t.id)) p.trackIds.add(t.id);
    notifyListeners();
    _savePrefs();
  }

  void removeFromPlaylist(MusicPlaylist p, MusicTrack t) {
    p.trackIds.remove(t.id);
    notifyListeners();
    _savePrefs();
  }

  void movePlaylistTrack(MusicPlaylist p, int from, int to) {
    if (from < 0 || from >= p.trackIds.length) return;
    final id = p.trackIds.removeAt(from);
    p.trackIds.insert(to.clamp(0, p.trackIds.length), id);
    notifyListeners();
    _savePrefs();
  }

  // ---------------------------------------------------------- müzik bulma

  /// Wikimedia Commons'ta telifsiz (Public domain / CC0) ses kaydı arar.
  /// Yalnız MP3 olarak çalınabilenler döner (Commons ogg dosyalarının MP3
  /// kopyasını da sunar). Zaten kütüphanede olanlar işaretlenmez, elenmez.
  Future<List<MusicTrack>> search(String query, {int limit = 40}) async {
    final uri = Uri.parse(commonsApi).replace(queryParameters: {
      'action': 'query',
      'format': 'json',
      'formatversion': '2',
      'generator': 'search',
      'gsrnamespace': '6',
      'gsrlimit': '$limit',
      'gsrsearch': '$query filetype:audio',
      'prop': 'videoinfo',
      'viprop': 'url|size|mime|extmetadata|derivatives',
      'viextmetadatafilter': 'LicenseShortName|LicenseUrl|Artist|ObjectName',
      'origin': '*',
    });
    // Yavaş ya da kesik bağlantıda ikinci deneme daha küçük bir yanıtla yapılır.
    Object? last;
    for (final (n, wait) in [(limit, 30), (min(limit, 15), 60)]) {
      try {
        final u = uri.replace(queryParameters: {...uri.queryParameters, 'gsrlimit': '$n'});
        final r = await http.get(u, headers: _headers).timeout(Duration(seconds: wait));
        if (r.statusCode != 200) throw HttpException('HTTP ${r.statusCode}');
        return parseCommonsSearch(utf8.decode(r.bodyBytes));
      } catch (e) {
        last = e;
      }
    }
    lastSearchError = describeNetError(last);
    throw last ?? const HttpException('arama');
  }

  /// Son arama hatasının kısa açıklaması (ekranda küçük yazıyla gösterilir;
  /// kullanıcı ekran görüntüsü gönderdiğinde nedeni anlaşılsın).
  String? lastSearchError;

  static String describeNetError(Object? e) {
    if (e == null) return '';
    if (e is TimeoutException) return 'timeout';
    if (e is HandshakeException || e is TlsException) return 'TLS: ${e.toString().replaceAll(RegExp(r'\s+'), ' ')}';
    if (e is SocketException) return 'Socket: ${e.osError?.message ?? e.message}'.trim();
    final s = e.toString().replaceAll(RegExp(r'\s+'), ' ');
    return s.length > 160 ? s.substring(0, 160) : s;
  }

  /// Commons arama yanıtını parçalara çevirir (testte örnek yanıtla denenir).
  static List<MusicTrack> parseCommonsSearch(String body) {
    final j = jsonDecode(body) as Map<String, dynamic>;
    final pages = ((j['query'] as Map<String, dynamic>?)?['pages'] as List?) ?? const [];
    final out = <(int, MusicTrack)>[];
    for (final raw in pages) {
      final p = raw as Map<String, dynamic>;
      final infos = p['videoinfo'] as List? ?? p['imageinfo'] as List? ?? const [];
      if (infos.isEmpty) continue;
      final ii = infos.first as Map<String, dynamic>;
      final meta = (ii['extmetadata'] as Map<String, dynamic>?) ?? const {};
      String m(String k) => cleanHtml(((meta[k] as Map<String, dynamic>?)?['value'] ?? '').toString());
      final license = m('LicenseShortName');
      if (!isFreeLicense(license)) continue;
      final seconds = ((ii['duration'] as num?) ?? 0).round();
      // Süre bilinmiyorsa (0) kabul edilir; biliniyorsa çok kısa/uzun olanlar elenir.
      if (seconds != 0 && (seconds < 45 || seconds > 1500)) continue;
      // Çalınabilir MP3: dosyanın kendisi ya da Commons'un MP3 kopyası.
      String? mp3;
      if ((ii['mime'] as String? ?? '').startsWith('audio/mpeg')) {
        mp3 = ii['url'] as String?;
      } else {
        for (final d in (ii['derivatives'] as List? ?? const [])) {
          final dm = d as Map<String, dynamic>;
          if ((dm['type'] as String? ?? '').startsWith('audio/mpeg')) {
            mp3 = dm['src'] as String?;
            break;
          }
        }
      }
      if (mp3 == null || mp3.isEmpty) continue;
      final title = p['title'] as String? ?? '';
      final name = trackNameFromFile(title);
      if (name.isEmpty) continue;
      final id = 'c${(p['pageid'] as num?)?.toInt() ?? title.hashCode.abs()}';
      var artist = m('Artist');
      if (artist.toLowerCase().contains('unknown')) artist = '';
      out.add((
        (p['index'] as num?)?.toInt() ?? out.length,
        MusicTrack(
          id: id,
          title: name,
          composer: artist.length > 80 ? '${artist.substring(0, 77)}...' : artist,
          license: license,
          licenseUrl: m('LicenseUrl'),
          source: ii['descriptionurl'] as String? ?? '',
          file: '$id.mp3',
          seconds: seconds,
          bytes: seconds * 16000, // yaklaşık (128 kbps)
          kind: 'bulunan',
          directUrl: mp3,
        ),
      ));
    }
    out.sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final e in out) e.$2];
  }

  /// Yalnız kayıt üzerinde hiçbir şart olmayan lisanslar kabul edilir.
  static bool isFreeLicense(String name) {
    final l = name.toLowerCase().trim();
    if (l.isEmpty) return false;
    if (RegExp(r'\bby\b|gfdl|gpl|\bsa\b|fal|art libre|nc|nd').hasMatch(l) && !l.startsWith('public domain')) return false;
    return l.startsWith('public domain') || l.startsWith('cc0') || l.startsWith('pd') || l == 'pdm' || l.startsWith('pdm');
  }

  static String cleanHtml(String s) => s
      .replaceAll(RegExp(r'<[^>]+>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#039;', "'")
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  /// 'File:Chopin - Nocturne_op_9.ogg' -> 'Chopin - Nocturne op 9'
  static String trackNameFromFile(String title) => title
      .replaceFirst(RegExp(r'^(File|Dosya):'), '')
      .replaceFirst(RegExp(r'\.(ogg|oga|opus|mp3|flac|wav|webm)$', caseSensitive: false), '')
      .replaceAll('_', ' ')
      .trim();

  bool inLibrary(MusicTrack t) => tracks.any((x) => x.id == t.id);

  /// Bulunan parçayı kütüphaneye ekler ve cihaza indirir.
  Future<bool> addFound(MusicTrack t, {MusicPlaylist? toList, bool downloadNow = true}) async {
    await _loadPrefs();
    if (!inLibrary(t)) {
      _found.add(t);
      _rebuild();
    }
    if (toList != null) addToPlaylist(toList, t);
    notifyListeners();
    _savePrefs();
    if (!downloadNow) return true;
    return download(t);
  }

  void removeFound(MusicTrack t) {
    if (current?.id == t.id) close();
    _found.removeWhere((x) => x.id == t.id);
    for (final p in playlists) {
      p.trackIds.remove(t.id);
    }
    _rebuild();
    removeDownload(t);
    notifyListeners();
    _savePrefs();
  }

  /// Otomatik bul: konuya göre arar, kütüphanede olmayan ilk [count] parçayı
  /// ekler, indirir ve konunun adını taşıyan bir çalma listesine koyar.
  /// Eklenen parça sayısını döndürür.
  Future<int> discover(MusicTopic topic, String listName, {int count = 8}) async {
    if (discovering != null) return 0;
    discovering = topic.key;
    error = null;
    notifyListeners();
    try {
      final results = await search(topic.query);
      final fresh = [
        for (final t in results)
          if (!inLibrary(t)) t,
      ].take(count).toList();
      if (fresh.isEmpty) return 0;
      var list = playlists.where((p) => p.name == listName).firstOrNull;
      list ??= createPlaylist(listName);
      for (final t in fresh) {
        await addFound(t, toList: list, downloadNow: false);
      }
      // İndirme sırayla, arka planda sürer; liste hemen görünür.
      unawaited(() async {
        for (final t in fresh) {
          await download(t);
        }
      }());
      return fresh.length;
    } catch (_) {
      error = 'aranamadi';
      return -1;
    } finally {
      discovering = null;
      notifyListeners();
    }
  }

  // --------------------------------------------------------------- indirme

  /// Parçayı cihaza indirir: internet olmadan da çalar.
  Future<bool> download(MusicTrack t) async {
    if (testMode) return true;
    if (downloaded.contains(t.id)) return true;
    if (downloading.containsKey(t.id)) {
      // Aynı parça zaten iniyor: bitmesini bekle.
      while (downloading.containsKey(t.id)) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      return downloaded.contains(t.id);
    }
    downloading[t.id] = 0;
    notifyListeners();
    final d = await _folder();
    final tmp = File('${d.path}/${t.file}.part');
    final client = http.Client();
    try {
      final req = http.Request('GET', Uri.parse(t.url))..headers.addAll(_headers);
      final res = await client.send(req).timeout(const Duration(seconds: 40));
      if (res.statusCode != 200) throw HttpException('HTTP ${res.statusCode}');
      final total = res.contentLength ?? t.bytes;
      final sink = tmp.openWrite();
      var got = 0;
      await for (final chunk in res.stream.timeout(const Duration(seconds: 40))) {
        sink.add(chunk);
        got += chunk.length;
        if (total > 0) {
          downloading[t.id] = (got / total).clamp(0.0, 1.0);
          notifyListeners();
        }
      }
      await sink.close();
      if (got < 1000) throw const FileSystemException('boş dosya');
      final dest = _fileFor(d, t);
      if (dest.existsSync()) dest.deleteSync();
      await tmp.rename(dest.path);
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

  Future<void> downloadAll([List<MusicTrack>? list]) async {
    for (final t in List.of(list ?? tracks)) {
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

/// Çalan parçanın konumunu sırayla sorar: bir yanıt gelmeden yenisi
/// istenmez, böylece yerel oynatıcıya giden komutlar birikmez.
class SerialPositionUpdater extends PositionUpdater {
  final Duration interval;
  bool _active = false;
  bool _loopAlive = false;

  SerialPositionUpdater({required super.getPosition, this.interval = const Duration(milliseconds: 500)});

  @override
  void start() {
    _active = true;
    if (_loopAlive) return; // tek döngü: önceki hâlâ çalışıyorsa o devam eder
    _loopAlive = true;
    () async {
      try {
        while (_active) {
          try {
            await update();
          } catch (_) {}
          if (!_active) break;
          await Future<void>.delayed(interval);
        }
      } finally {
        _loopAlive = false;
      }
    }();
  }

  @override
  void stop() => _active = false;
}
