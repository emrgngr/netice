import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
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

class PhoneScan {
  final int photos;
  final List<List<Shot>> similar;
  final List<Shot> screenshots, videos;
  const PhoneScan(this.photos, this.similar, this.screenshots, this.videos);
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
    final screens = <Shot>[], videos = <Shot>[];
    var done = 0, photos = 0;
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
        if (e.type == AssetType.video) {
          if (size >= 30 << 20) videos.add(shot);
        } else if (e.type == AssetType.image) {
          photos++;
          if (_isScreenshot(e)) {
            screens.add(shot);
          } else {
            final t = await e.thumbnailDataWithSize(const ThumbnailSize.square(72), quality: 80);
            if (t != null) thumbs.add((e, t));
          }
        }
      }
      final data = [for (final t in thumbs) t.$2];
      final hashes = await compute(_hashAll, data);
      for (var i = 0; i < thumbs.length; i++) {
        final e = thumbs[i].$1, h = hashes[i];
        if (h != null) prints.add(PhotoPrint(e.id, h, e.createDateTime, e.width * e.height));
      }
      progress(done, total);
    }
    final groups = await compute(groupSimilar, prints);
    videos.sort((a, b) => b.size.compareTo(a.size));
    screens.sort((a, b) => a.at.compareTo(b.at)); // en eskiler üstte
    return PhoneScan(photos, [for (final g in groups) [for (final p in g) shots[p.id]!]], screens, videos);
  }

  /// Büyük gösterimde fotoğrafın en boy oranı korunur.
  static ThumbnailSize _fit(AssetEntity e, int px) {
    final w = e.orientatedWidth, h = e.orientatedHeight;
    if (w == 0 || h == 0) return ThumbnailSize.square(px);
    return w > h ? ThumbnailSize(px, px * h ~/ w) : ThumbnailSize(px * w ~/ h, px);
  }

  static List<int?> _hashAll(List<Uint8List> l) => [for (final t in l) photoHash(t)];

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
  Future<void> openSettings() => PhotoManager.openSetting();

  @override
  Future<void> openStorage() => _ch.invokeMethod('depolama');
}
