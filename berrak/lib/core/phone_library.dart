import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:photo_manager/photo_manager.dart';

import 'native.dart';
import 'photo_groups.dart';

enum Access { full, limited, none }

/// Ekranların kullandığı fotoğraf bilgisi (testte sahtesi verilir).
class Shot {
  final String id;
  final DateTime at;
  final int size, width, height, seconds;
  final Future<Uint8List?> Function(int px) thumb;
  const Shot(this.id, this.at, this.size, this.width, this.height, this.thumb, {this.seconds = 0});
  bool get video => seconds > 0;
}

/// Telefonun dosya penceresinden seçilen belge.
class Doc {
  final String id, name;
  final int size;
  final DateTime? at;
  final bool canDelete;
  const Doc(this.id, this.name, this.size, {this.at, this.canDelete = true});

  Doc.from(Map<dynamic, dynamic> m)
      : id = m['id'] as String,
        name = m['name'] as String,
        size = m['size'] as int? ?? 0,
        at = (m['at'] as int? ?? 0) == 0 ? null : DateTime.fromMillisecondsSinceEpoch(m['at'] as int),
        canDelete = m['canDelete'] as bool? ?? false;

  String get ext {
    final i = name.lastIndexOf('.');
    return i <= 0 || name.length - i > 6 ? '' : name.substring(i + 1).toLowerCase();
  }
}

/// Eklenen seçimleri birleştirir: aynı dosya bir kez, en büyük üstte.
List<Doc> mergeDocs(List<Doc> a, List<Doc> b) =>
    {for (final d in a) d.id: d, for (final d in b) d.id: d}.values.toList()
      ..sort((x, y) => y.size != x.size ? y.size.compareTo(x.size) : x.name.compareTo(y.name));

/// Tarama sonucu. [all] kaydırarak ayıklamanın kaynağıdır (en yeni önce).
class PhoneScan {
  final int photos, photoBytes, videoBytes;
  final List<List<Shot>> similar, same;
  final List<Shot> screenshots, videos, blurry, chat, records, all;
  const PhoneScan(this.photos, this.similar, this.screenshots, this.videos,
      {this.photoBytes = 0, this.videoBytes = 0, this.same = const [], this.blurry = const [],
      this.chat = const [], this.records = const [], this.all = const []});

  /// Silinenler çıkarılmış hâli; tek kalan grup listeden düşer.
  PhoneScan without(Set<String> gone) {
    List<Shot> k(List<Shot> l) => [for (final s in l) if (!gone.contains(s.id)) s];
    List<List<Shot>> g(List<List<Shot>> l) => [for (final x in l) if (k(x).length > 1) k(x)];
    int size(bool video) => all.where((s) => gone.contains(s.id) && s.video == video).fold(0, (a, s) => a + s.size);
    return PhoneScan(photos - all.where((s) => gone.contains(s.id) && !s.video).length, g(similar), k(screenshots), k(videos),
        photoBytes: photoBytes - size(false), videoBytes: videoBytes - size(true), same: g(same),
        blurry: k(blurry), chat: k(chat), records: k(records), all: k(all));
  }

  /// Silinmesi önerilebilecekler (her dosya bir kez sayılır).
  int get hint {
    final m = <String, int>{
      for (final g in [...same, ...similar]) for (final s in g.skip(1)) s.id: s.size,
      for (final s in [...blurry, ...screenshots, ...records, ...videos]) s.id: s.size,
    };
    return m.values.fold(0, (a, b) => a + b);
  }
}

/// Telefonda yüklü uygulama. Boyut ve son kullanım, izin verilmediyse boştur.
class PhoneApp {
  final String id, name;
  final int size;
  final DateTime installed;
  final DateTime? used;
  final Uint8List? icon;
  const PhoneApp(this.id, this.name, this.size, this.installed, {this.used, this.icon});

  PhoneApp.from(Map<dynamic, dynamic> m)
      : id = m['id'] as String,
        name = m['name'] as String,
        size = m['size'] as int? ?? 0,
        installed = DateTime.fromMillisecondsSinceEpoch(m['installed'] as int? ?? 0),
        used = (m['used'] as int? ?? 0) == 0 ? null : DateTime.fromMillisecondsSinceEpoch(m['used'] as int),
        icon = m['icon'] as Uint8List?;
}

class PhoneApps {
  final List<PhoneApp> list;

  /// "Kullanım erişimi" verildi mi? Verilmediyse yalnız kurulum dosyasının boyutu bilinir.
  final bool access;
  const PhoneApps(this.list, this.access);
}

/// Telefonun ölçülen durumu. Bilinmeyen değer null kalır, uydurulmaz.
class PhoneStatus {
  final String model, system;
  final int? battery, ram, ramFree;
  final double? heat;
  final bool charging;
  final Duration up;
  const PhoneStatus(this.model, this.system, this.up,
      {this.battery, this.heat, this.charging = false, this.ram, this.ramFree});

  PhoneStatus.from(Map<dynamic, dynamic> m)
      : model = m['model'] as String? ?? '',
        system = m['system'] as String? ?? '',
        battery = m['battery'] as int?,
        heat = (m['heat'] as num?)?.toDouble(),
        charging = m['charging'] as bool? ?? false,
        ram = m['ram'] as int?,
        ramFree = m['ramFree'] as int?,
        up = Duration(milliseconds: m['up'] as int? ?? 0);
}

/// Küçültülen videonun hedefi: kısa kenar ve saniyedeki veri.
enum ShrinkTo {
  hd(720, 2500000, '720p', 'En çok yer açar'),
  fullHd(1080, 5000000, '1080p', 'Görüntü daha net kalır');

  final int side, bitrate;
  final String label, note;
  const ShrinkTo(this.side, this.bitrate, this.label, this.note);

  /// Yaklaşık yeni boyut (ses dahil).
  int estimate(int seconds) => (bitrate + 128000) ~/ 8 * seconds;

  /// Küçültmeye değen videolar: en az üçte biri kazanılacak, en çok kazandıran üstte.
  List<Shot> worth(Iterable<Shot> videos) {
    int gain(Shot s) => s.size - estimate(s.seconds);
    return [for (final s in videos) if (s.video && s.size > 20 << 20 && gain(s) * 3 > s.size) s]
      ..sort((a, b) => gain(b).compareTo(gain(a)));
  }
}

abstract class PhoneLibrary {
  Future<DiskInfo?> disk();
  Future<Access> ask();
  Future<PhoneScan> scan(void Function(int done, int total) progress, bool Function() stopped);

  /// Silinenler telefonun çöp kutusunda 30 gün bekler mi? (iPhone ve Android 11+)
  bool get recoverable;

  /// Telefonun kendi onay penceresiyle siler; gerçekten silinenleri döner.
  Future<List<String>> remove(List<String> ids);
  /// Telefonun dosya penceresini açar; vazgeçilirse boş liste döner.
  Future<List<Doc>> pickDocs();

  /// Belgeleri kalıcı siler (telefonda belgeler için çöp kutusu yoktur);
  /// gerçekten silinenleri döner.
  Future<List<String>> removeDocs(List<String> ids);
  Future<PhoneApps> apps();

  /// Telefonun kendi kaldırma penceresini açar; kaldırıldıysa true.
  Future<bool> uninstall(String id);
  Future<void> appDetails(String id);
  Future<void> openUsageAccess();
  Future<PhoneStatus?> status();

  /// Videonun küçük kopyasını galeriye ekler, özgününe dokunmaz. Yeni boyutu
  /// döner; kazanç yoksa ya da durdurulduysa 0.
  Future<int> shrink(Shot s, ShrinkTo to, void Function(double) progress);
  Future<void> stopShrink();
  Future<void> openSettings();
  Future<void> openStorage();
}

class RealPhoneLibrary implements PhoneLibrary {
  static const _ch = MethodChannel('netice/cihaz');
  final _entities = <String, AssetEntity>{};
  var _sdk = 0;

  @override
  bool get recoverable => Platform.isIOS || _sdk >= 30;

  @override
  Future<DiskInfo?> disk() async {
    try {
      final m = await _ch.invokeMapMethod<String, dynamic>('disk');
      _sdk = m?['sdk'] as int? ?? 0;
      final t = m?['total'] as int? ?? 0;
      return t == 0 ? null : DiskInfo('', t, m!['free'] as int);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Access> ask() async {
    final s = await PhotoManager.requestPermissionExtend();
    return s == PermissionState.authorized
        ? Access.full
        : s == PermissionState.limited
            ? Access.limited
            : Access.none;
  }

  @override
  Future<PhoneScan> scan(void Function(int, int) progress, bool Function() stopped) async {
    final roots = await PhotoManager.getAssetPathList(onlyAll: true, type: RequestType.common);
    if (roots.isEmpty) return const PhoneScan(0, [], [], []);
    final total = await roots.first.assetCountAsync;
    final prints = <PhotoPrint>[];
    final shots = <String, Shot>{};
    final screens = <Shot>[], videos = <Shot>[], blurry = <Shot>[], chat = <Shot>[], records = <Shot>[], every = <Shot>[];
    var done = 0, photos = 0, photoBytes = 0, videoBytes = 0;
    for (var page = 0; page * 60 < total && !stopped(); page++) {
      final list = await roots.first.getAssetListPaged(page: page, size: 60);
      if (list.isEmpty) break;
      final thumbs = <(AssetEntity, Uint8List)>[];
      for (final e in list) {
        if (stopped()) break;
        _entities[e.id] = e;
        done++;
        int size;
        try {
          size = await e.fileSize;
        } catch (_) {
          size = 0;
        }
        final shot = Shot(e.id, e.createDateTime, size, e.width, e.height,
            (px) => px > 600
                ? e.thumbnailDataWithOption(ThumbnailOption(size: _fit(e, px)))
                : e.thumbnailDataWithSize(ThumbnailSize.square(px)), seconds: e.duration);
        shots[e.id] = shot;
        if (e.type == AssetType.video || e.type == AssetType.image) every.add(shot);
        if (_isChat(e)) chat.add(shot);
        if (e.type == AssetType.video) {
          videoBytes += size;
          if (_isRecord(e)) records.add(shot);
          if (size >= 30 << 20) videos.add(shot);
        } else if (e.type == AssetType.image) {
          photos++;
          photoBytes += size;
          if (_isScreenshot(e)) {
            screens.add(shot);
          } else {
            final t = await e.thumbnailDataWithSize(const ThumbnailSize.square(160), quality: 85);
            if (t != null) thumbs.add((e, t));
          }
        }
      }
      final data = [for (final t in thumbs) t.$2];
      final looks = await compute(_lookAll, data);
      for (var i = 0; i < thumbs.length; i++) {
        final e = thumbs[i].$1, h = looks[i].hash;
        if (looks[i].blurry) blurry.add(shots[e.id]!);
        if (h != null) prints.add(PhotoPrint(e.id, h, e.createDateTime, e.width * e.height));
      }
      progress(done, total);
    }
    // Birebir kopyalar önce ayrılır; benzerlerde her kopya kümesinden yalnız biri görünür.
    final copies = <String, List<PhotoPrint>>{};
    for (final x in prints) {
      final s = shots[x.id]!.size;
      copies.putIfAbsent(s == 0 ? x.id : '${x.hash}/$s/${x.pixels}', () => []).add(x);
    }
    for (final g in copies.values) {
      g.sort((a, b) => a.at.compareTo(b.at)); // ilk çekilen kalır
    }
    final groups = await compute(groupSimilar, [for (final g in copies.values) g.first]);
    chat.sort((a, b) => b.size.compareTo(a.size));
    records.sort((a, b) => b.size.compareTo(a.size));
    every.sort((a, b) => b.at.compareTo(a.at));
    videos.sort((a, b) => b.size.compareTo(a.size));
    screens.sort((a, b) => a.at.compareTo(b.at)); // en eskiler üstte
    return PhoneScan(photos, [for (final g in groups) [for (final p in g) shots[p.id]!]], screens, videos,
        photoBytes: photoBytes, videoBytes: videoBytes, blurry: blurry, chat: chat, records: records, all: every,
        same: [for (final g in copies.values) if (g.length > 1) [for (final p in g) shots[p.id]!]]);
  }

  /// Büyük gösterimde fotoğrafın en boy oranı korunur.
  static ThumbnailSize _fit(AssetEntity e, int px) {
    final w = e.orientatedWidth, h = e.orientatedHeight;
    if (w == 0 || h == 0) return ThumbnailSize.square(px);
    return w > h ? ThumbnailSize(px, px * h ~/ w) : ThumbnailSize(px * w ~/ h, px);
  }

  static List<({int? hash, bool blurry})> _lookAll(List<Uint8List> l) => [for (final t in l) photoLook(t)];

  /// WhatsApp klasöründen gelenler (yalnız Android klasör adını bildirir).
  static bool _isChat(AssetEntity e) => (e.relativePath ?? '').toLowerCase().contains('whatsapp');

  static bool _isRecord(AssetEntity e) =>
      RegExp('screen.?record|ekran.?kayd|rpreplay|screenrecorder', caseSensitive: false)
          .hasMatch('${e.relativePath} ${e.title}');

  /// iPhone ekran görüntüsünü bir bayrakla işaretler (subtype bit 4);
  /// Android'de klasör ya da dosya adından anlaşılır.
  static bool _isScreenshot(AssetEntity e) => Platform.isIOS
      ? e.subtype & 4 != 0
      : RegExp('screenshot|ekran', caseSensitive: false).hasMatch('${e.relativePath} ${e.title}');

  @override
  Future<List<String>> remove(List<String> ids) async {
    // Kullanıcı sistem penceresinde vazgeçerse boş liste döner; ikinci bir
    // silme yolu denenmez.
    if (Platform.isAndroid && recoverable) {
      return PhotoManager.editor.android.moveToTrash([for (final i in ids) _entities[i]!]);
    }
    return PhotoManager.editor.deleteWithIds(ids);
  }

  @override
  Future<List<Doc>> pickDocs() async =>
      [for (final m in await _ch.invokeListMethod<Map<dynamic, dynamic>>('belgeSec') ?? const []) Doc.from(m)];

  @override
  Future<List<String>> removeDocs(List<String> ids) async =>
      await _ch.invokeListMethod<String>('belgeSil', ids) ?? const [];

  @override
  Future<PhoneApps> apps() async {
    final m = await _ch.invokeMapMethod<String, dynamic>('uygulamalar') ?? const {};
    final l = [for (final a in m['list'] as List<dynamic>? ?? const []) PhoneApp.from(a as Map<dynamic, dynamic>)]
      ..sort((a, b) => b.size.compareTo(a.size));
    return PhoneApps(l, m['access'] as bool? ?? false);
  }

  @override
  Future<bool> uninstall(String id) async => await _ch.invokeMethod<bool>('kaldir', id) ?? false;
  @override
  Future<void> appDetails(String id) => _ch.invokeMethod('uygulamaBilgisi', id);
  @override
  Future<void> openUsageAccess() => _ch.invokeMethod('kullanimIzni');

  @override
  Future<PhoneStatus?> status() async {
    final m = await _ch.invokeMapMethod<String, dynamic>('durum');
    return m == null ? null : PhoneStatus.from(m);
  }

  @override
  Future<int> shrink(Shot s, ShrinkTo to, void Function(double) progress) async {
    final e = _entities[s.id]!;
    final out = File(p.join((await getTemporaryDirectory()).path, 'berrak_kucuk.mp4'));
    if (out.existsSync()) out.deleteSync();
    _ch.setMethodCallHandler((c) async {
      if (c.method == 'ilerleme') progress((c.arguments as num).toDouble().clamp(0, 1));
    });
    try {
      final ok = await _ch.invokeMethod<bool>('videoKucult', {
        'id': Platform.isAndroid ? await e.getMediaUrl() : e.id,
        'out': out.path, 'side': to.side, 'bitrate': to.bitrate,
      });
      final size = ok == true && out.existsSync() ? out.lengthSync() : 0;
      if (size == 0 || size > s.size * .9) return 0;
      final name = p.basenameWithoutExtension(e.title ?? await e.titleAsync);
      await PhotoManager.editor.saveVideo(out,
          title: '${name.isEmpty ? 'video' : name}_kucuk.mp4', creationDate: e.createDateTime,
          relativePath: Platform.isAndroid ? 'Movies/Netice Berrak' : null);
      return size;
    } finally {
      _ch.setMethodCallHandler(null);
      if (out.existsSync()) out.deleteSync();
    }
  }

  @override
  Future<void> stopShrink() => _ch.invokeMethod('videoDurdur');

  @override
  Future<void> openSettings() => PhotoManager.openSetting();

  @override
  Future<void> openStorage() => _ch.invokeMethod('depolama');
}
