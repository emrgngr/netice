import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

import 'junk.dart';
import 'native.dart';
import 'places.dart';

class FoundFile {
  final String path;
  final int size;
  final DateTime modified;
  const FoundFile(this.path, this.size, this.modified);
  String get name => p.basename(path);
  String get folder => p.dirname(path);
}

class DuplicateSet {
  /// En az iki, içeriği bire bir aynı dosya. İlki saklanması önerilendir.
  final List<FoundFile> files;
  const DuplicateSet(this.files);
  int get size => files.first.size;
  int get waste => size * (files.length - 1);
}

class FileScan {
  final int scanned, cloudSkipped;
  final List<FoundFile> large, old;
  final List<DuplicateSet> duplicates;
  final List<String> emptyDirs;
  const FileScan(this.scanned, this.cloudSkipped, this.large, this.old, this.duplicates, this.emptyDirs);
}

class FileScanner {
  final Places places;
  FileScanner(this.places);
  late final guard = Guard(places);

  /// [minLarge] bayttan büyükler, İndirilenler'de [oldAfter] süresinden eskiler,
  /// aynı içerikli dosyalar ve boş klasörler. Hiçbir şeyi değiştirmez.
  FileScan scan(List<String> roots,
      {int minLarge = 100 << 20,
      Duration oldAfter = const Duration(days: 90),
      void Function(int files, String note)? progress}) {
    // İç içe seçilen klasörlerde aynı dosya iki kez sayılmasın.
    final top = <String>[];
    for (final r in roots.map((r) => p.normalize(p.absolute(r))).toSet().toList()
      ..sort((a, b) => a.length.compareTo(b.length))) {
      if (guard.refuseRoot(r) == null && !top.any((t) => p.equals(t, r) || p.isWithin(t, r))) top.add(r);
    }
    final now = DateTime.now();
    final large = <FoundFile>[], old = <FoundFile>[], empty = <String>[];
    final bySize = <int, List<FoundFile>>{};
    var n = 0, cloud = 0;
    bool enter(Directory d) {
      final name = p.basename(d.path).toLowerCase();
      return !Guard.skipDirs.contains(name) && !name.startsWith('.') && guard.canEnter(d.path);
    }

    for (final r in top) {
      for (final f in walk(Directory(r), enter: enter)) {
        final name = p.basename(f.path).toLowerCase();
        if (name == 'desktop.ini' || name == 'thumbs.db' || name.startsWith('.') || name.startsWith('~\$')) continue;
        n++;
        if (n % 400 == 0) progress?.call(n, 'Dosyalara bakılıyor');
        if (Native.cloudOnly(f.path)) {
          cloud++;
          continue;
        }
        final FileStat s;
        try {
          s = f.statSync();
        } catch (_) {
          continue;
        }
        if (s.type != FileSystemEntityType.file) continue;
        final x = FoundFile(f.path, s.size, s.modified);
        if (s.size >= minLarge) large.add(x);
        if (p.isWithin(places.downloads, f.path) && now.difference(s.modified) > oldAfter) old.add(x);
        // 16 KB altındaki kopyalar yer kazandırmaz, listeyi kalabalıklaştırır.
        if (s.size >= 16 << 10) (bySize[s.size] ??= []).add(x);
      }
      _empty(Directory(r), enter, empty);
    }
    large.sort((a, b) => b.size.compareTo(a.size));
    old.sort((a, b) => b.size.compareTo(a.size));
    return FileScan(n, cloud, large, old, _duplicates(bySize, n, progress), empty);
  }

  List<DuplicateSet> _duplicates(
      Map<int, List<FoundFile>> bySize, int n, void Function(int, String)? progress) {
    final out = <DuplicateSet>[];
    final groups = bySize.values.where((g) => g.length > 1).toList();
    var i = 0;
    for (final g in groups) {
      if (++i % 20 == 0) progress?.call(n, 'Aynı dosyalar karşılaştırılıyor (%${100 * i ~/ groups.length})');
      for (final h in _split(g, headHash)) {
        if (h.length < 2) continue;
        for (final same in _split(h, fullHash)) {
          if (same.length < 2) continue;
          same.sort(_keepOrder);
          out.add(DuplicateSet(same));
        }
      }
    }
    out.sort((a, b) => b.waste.compareTo(a.waste));
    return out;
  }

  static Iterable<List<FoundFile>> _split(List<FoundFile> g, String Function(File) key) {
    final m = <String, List<FoundFile>>{};
    for (final f in g) {
      try {
        (m[key(File(f.path))] ??= []).add(f);
      } catch (_) {}
    }
    return m.values;
  }

  /// Saklanacak kopya: önce İndirilenler dışında olan, sonra adı "kopya/(1)"
  /// taşımayan, sonra en eski.
  int _keepOrder(FoundFile a, FoundFile b) {
    int score(FoundFile f) =>
        (p.isWithin(places.downloads, f.path) ? 2 : 0) +
        (RegExp(r'(\(\d+\)|kopya|copy)', caseSensitive: false).hasMatch(f.name) ? 1 : 0);
    final s = score(a).compareTo(score(b));
    if (s != 0) return s;
    final t = a.modified.compareTo(b.modified);
    return t != 0 ? t : a.path.compareTo(b.path);
  }

  static String headHash(File f) {
    final r = f.openSync();
    try {
      return sha1.convert(r.readSync(64 << 10)).toString();
    } finally {
      r.closeSync();
    }
  }

  static String fullHash(File f) {
    final r = f.openSync();
    Digest? d;
    final sink = sha256.startChunkedConversion(_One((v) => d = v));
    try {
      final buf = Uint8List(1 << 20);
      int k;
      while ((k = r.readIntoSync(buf)) > 0) {
        // Özet, verilen parçayı hemen işlemeyebilir; kopyası verilir.
        sink.add(Uint8List.fromList(Uint8List.sublistView(buf, 0, k)));
      }
    } finally {
      r.closeSync();
    }
    sink.close();
    return d!.toString();
  }

  /// İçinde (alt klasörleri dahil) hiç dosya olmayan en üst klasörler.
  bool _empty(Directory d, bool Function(Directory) enter, List<String> out, {bool top = true}) {
    List<FileSystemEntity> items;
    try {
      items = d.listSync(followLinks: false);
    } catch (_) {
      return false;
    }
    final kids = <String>[];
    var empty = true;
    for (final e in items) {
      if (e is Directory && enter(e)) {
        final sub = <String>[];
        if (_empty(e, enter, sub, top: false)) {
          kids.add(e.path);
        } else {
          empty = false;
          kids.addAll(sub);
        }
      } else {
        empty = false;
      }
    }
    if (empty && !top) return true;
    out.addAll(kids);
    return false;
  }
}

class _One implements Sink<Digest> {
  final void Function(Digest) f;
  _One(this.f);
  @override
  void add(Digest d) => f(d);
  @override
  void close() {}
}
