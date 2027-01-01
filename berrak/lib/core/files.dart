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

/// İşi bitmiş, unutulmuş belgeler. [kind]: kurulum | arsiv | yarim | bos | gecici
class JunkDoc {
  final FoundFile file;
  final String kind;
  const JunkDoc(this.file, this.kind);

  static const names = {
    'kurulum': 'Kurulum dosyası', 'arsiv': 'Açılmış arşiv', 'yarim': 'Yarım kalmış indirme',
    'bos': 'İçi boş belge', 'gecici': 'Geçici artık',
  };
  static const why = {
    'kurulum': 'Program kurulduktan sonra gerekmez.',
    'arsiv': 'Yanında aynı adlı, dolu bir klasör var.',
    'yarim': 'İndirme tamamlanmamış, dosya açılmaz.',
    'bos': 'İçinde hiç veri yok.',
    'gecici': 'Bir program kapanırken silmeyi unutmuş.',
  };

  static const _setup = {'.exe', '.msi', '.msix', '.msixbundle', '.appx', '.dmg', '.pkg', '.apk'};
  static const _half = {'.crdownload', '.part', '.partial', '.opdownload', '.download'};
  static const _zip = {'.zip', '.rar', '.7z'};
  static const _docs = {
    '.txt', '.rtf', '.doc', '.docx', '.odt', '.xls', '.xlsx', '.csv', '.ppt', '.pptx', '.pdf', '.udf',
    '.jpg', '.jpeg', '.png', '.heic', '.mp3', '.m4a', '.wav', '.mp4', '.mov', '.zip', '.rar',
  };

  /// [loose]: İndirilenler ya da Masaüstü altında mı? Kurulum dosyası yalnız
  /// oralarda aranır; başka yerde bir programın parçası olabilir.
  static String? kindOf(String path, int size, Duration age, {required bool loose}) {
    final name = p.basename(path).toLowerCase(), ext = p.extension(name);
    if (age < const Duration(days: 2)) return null;
    if (name.startsWith('~\$') || name.startsWith('.~lock.') || ext == '.tmp') return 'gecici';
    if (name.startsWith('.')) return null;
    if (_half.contains(ext)) return 'yarim';
    if (size == 0) return _docs.contains(ext) ? 'bos' : null;
    if (age < const Duration(days: 7)) return null;
    if (loose && _setup.contains(ext)) return 'kurulum';
    if (_zip.contains(ext)) {
      try {
        final d = Directory(p.withoutExtension(path));
        if (d.existsSync() && d.listSync(followLinks: false).isNotEmpty) return 'arsiv';
      } catch (_) {}
    }
    return null;
  }
}

class FileScan {
  final int scanned, cloudSkipped;
  final List<FoundFile> large, old;
  final List<DuplicateSet> duplicates;
  final List<String> emptyDirs;
  final List<JunkDoc> junkDocs;
  const FileScan(this.scanned, this.cloudSkipped, this.large, this.old, this.duplicates, this.emptyDirs, [this.junkDocs = const []]);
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
    final large = <FoundFile>[], old = <FoundFile>[], empty = <String>[], junkDocs = <JunkDoc>[];
    final bySize = <int, List<FoundFile>>{};
    var n = 0, cloud = 0;
    final loose = [places.downloads, for (final e in places.personal.entries) if (e.key.startsWith('Masaüstü')) e.value];
    bool enter(Directory d) {
      final name = p.basename(d.path).toLowerCase();
      return !Guard.skipDirs.contains(name) && !name.startsWith('.') && guard.canEnter(d.path);
    }

    for (final r in top) {
      for (final f in walk(Directory(r), enter: enter)) {
        final name = p.basename(f.path).toLowerCase();
        final hidden = name.startsWith('.') || name.startsWith('~\$');
        if (name == 'desktop.ini' || name == 'thumbs.db' || (hidden && !name.startsWith('~\$') && !name.startsWith('.~lock.'))) continue;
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
        final k = JunkDoc.kindOf(f.path, s.size, now.difference(s.modified), loose: loose.any((d) => p.isWithin(d, f.path)));
        if (k != null) junkDocs.add(JunkDoc(x, k));
        if (hidden) continue;
        if (s.size >= minLarge) large.add(x);
        if (p.isWithin(places.downloads, f.path) && now.difference(s.modified) > oldAfter) old.add(x);
        // 16 KB altındaki kopyalar yer kazandırmaz, listeyi kalabalıklaştırır.
        if (s.size >= 16 << 10) (bySize[s.size] ??= []).add(x);
      }
      _empty(Directory(r), enter, empty);
    }
    large.sort((a, b) => b.size.compareTo(a.size));
    old.sort((a, b) => b.size.compareTo(a.size));
    junkDocs.sort((a, b) => b.file.size.compareTo(a.file.size));
    return FileScan(n, cloud, large, old, _duplicates(bySize, n, progress), empty, junkDocs);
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
