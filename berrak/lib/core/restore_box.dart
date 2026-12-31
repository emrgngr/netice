import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'files.dart';
import 'places.dart';

class BoxItem {
  final String id, original, stored;
  final int size;
  final DateTime at;
  const BoxItem(this.id, this.original, this.stored, this.size, this.at);
  String get name => p.basename(original);

  Map<String, Object> toJson() => {
        'id': id, 'original': original, 'stored': stored, 'size': size,
        'at': at.toIso8601String(),
      };
  static BoxItem fromJson(Map<String, dynamic> j) => BoxItem(j['id'] as String, j['original'] as String,
      j['stored'] as String, j['size'] as int, DateTime.parse(j['at'] as String));
}

class MoveResult {
  final int size, moved;
  final List<String> failed;
  const MoveResult(this.size, this.moved, this.failed);
}

/// Geri getirme kutusu: kişisel dosyalar silinmez, önce buraya taşınır.
/// Dosya aynı diskte kaldığı için taşıma anında biter; yer, kutu boşaltılınca açılır.
class RestoreBox {
  final Places places;
  late final guard = Guard(places);
  final List<BoxItem> items = [];
  var _seq = 0;

  RestoreBox(this.places) {
    load();
  }

  File get _index => File(p.join(places.appData, 'kutu.json'));
  int get total => items.fold(0, (a, b) => a + b.size);

  void load() {
    items.clear();
    if (!_index.existsSync()) return;
    final List<dynamic> list;
    try {
      list = jsonDecode(_index.readAsStringSync()) as List<dynamic>;
    } catch (_) {
      // Dizin bozulduysa üstüne yazılmaz, incelenebilsin diye kenara alınır.
      _index.renameSync('${_index.path}.bozuk-${DateTime.now().millisecondsSinceEpoch}');
      return;
    }
    for (final j in list) {
      final it = BoxItem.fromJson(j as Map<String, dynamic>);
      if (FileSystemEntity.typeSync(it.stored) != FileSystemEntityType.notFound) items.add(it);
    }
  }

  void _save() {
    _index.parent.createSync(recursive: true);
    final t = File('${_index.path}.tmp');
    t.writeAsStringSync(jsonEncode([for (final i in items) i.toJson()]), flush: true);
    t.renameSync(_index.path);
  }

  /// Kutu, dosyayla aynı diskte olmalı (yoksa büyük dosyayı kopyalamak gerekir).
  String _folderFor(String path) {
    final own = p.join(places.appData, 'kutu');
    if (!places.windows || p.rootPrefix(path).toLowerCase() == p.rootPrefix(own).toLowerCase()) return own;
    return p.join(p.rootPrefix(path), Guard.restoreFolder);
  }

  MoveResult moveIn(Iterable<FoundFile> files) {
    var size = 0, n = 0;
    final failed = <String>[];
    for (final f in files) {
      if (_move(f.path, f.size, f.modified)) {
        size += f.size;
        n++;
      } else {
        failed.add(f.path);
      }
    }
    return MoveResult(size, n, failed);
  }

  /// Aynı dosyalar: her kümede en az bir kopyanın yerinde ve değişmemiş
  /// olduğu taşımadan hemen önce yeniden denetlenir.
  MoveResult moveDuplicates(List<DuplicateSet> sets, Set<String> chosen) {
    var size = 0, n = 0;
    final failed = <String>[];
    for (final s in sets) {
      final go = s.files.where((f) => chosen.contains(f.path)).toList();
      if (go.isEmpty) continue;
      final kept = s.files.where((f) => !chosen.contains(f.path) && _same(f)).toList();
      if (kept.isEmpty) {
        failed.addAll(go.map((f) => f.path));
        continue;
      }
      final r = moveIn(go);
      size += r.size;
      n += r.moved;
      failed.addAll(r.failed);
    }
    return MoveResult(size, n, failed);
  }

  static bool _same(FoundFile f) {
    final s = FileStat.statSync(f.path);
    return s.type == FileSystemEntityType.file && s.size == f.size && s.modified == f.modified;
  }

  bool _move(String path, int size, DateTime modified) {
    if (!guard.canMove(path)) return false;
    try {
      final s = FileStat.statSync(path);
      // Taramadan sonra değişen dosyaya dokunulmaz.
      if (s.type != FileSystemEntityType.file || s.size != size || s.modified != modified) return false;
      final now = DateTime.now();
      final id = '${now.microsecondsSinceEpoch}-${_seq++}';
      final d = Directory(p.join(_folderFor(path), id))..createSync(recursive: true);
      final to = p.join(d.path, p.basename(path));
      items.insert(0, BoxItem(id, path, to, size, now));
      _save(); // önce kayıt, sonra taşıma: yarıda kalırsa dosya kaybolmaz
      try {
        File(path).renameSync(to);
        return true;
      } catch (_) {
        items.removeWhere((i) => i.id == id);
        _save();
        d.deleteSync();
        return false;
      }
    } catch (_) {
      return false;
    }
  }

  /// Boş klasörler doğrudan silinir; içi doluysa sistem zaten izin vermez.
  int removeEmptyDirs(Iterable<String> dirs) {
    var n = 0;
    bool rm(Directory d) {
      if (!guard.canMove(d.path)) return false;
      try {
        for (final e in d.listSync(followLinks: false)) {
          if (e is! Directory || !rm(e)) return false;
        }
        d.deleteSync();
        return true;
      } catch (_) {
        return false;
      }
    }

    for (final d in dirs) {
      if (rm(Directory(d))) n++;
    }
    return n;
  }

  /// Dosyayı eski yerine koyar. O yerde aynı adlı dosya varsa üstüne yazmaz.
  /// Dönen değer dosyanın yeni yolu, olmadıysa null.
  String? restore(BoxItem it) {
    try {
      Directory(p.dirname(it.original)).createSync(recursive: true);
      var to = it.original;
      final ext = p.extension(to), base = p.withoutExtension(to);
      for (var i = 1; FileSystemEntity.typeSync(to) != FileSystemEntityType.notFound; i++) {
        to = '$base (geri getirilen${i > 1 ? ' $i' : ''})$ext';
      }
      File(it.stored).renameSync(to);
      _drop(it);
      return to;
    } catch (_) {
      return null;
    }
  }

  /// Kalıcı siler.
  CleanCount purge(Iterable<BoxItem> list) {
    var size = 0, n = 0;
    for (final it in list.toList()) {
      try {
        File(it.stored).deleteSync();
        size += it.size;
        n++;
        _drop(it);
      } catch (_) {}
    }
    return CleanCount(size, n);
  }

  CleanCount purgeOlderThan(Duration d) =>
      purge(items.where((i) => DateTime.now().difference(i.at) > d));

  void _drop(BoxItem it) {
    items.removeWhere((i) => i.id == it.id);
    _save();
    try {
      Directory(p.dirname(it.stored)).deleteSync();
    } catch (_) {}
  }
}

class CleanCount {
  final int size, count;
  const CleanCount(this.size, this.count);
}
