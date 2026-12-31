import 'dart:io';

import 'package:path/path.dart' as p;

import 'native.dart';
import 'places.dart';

/// Güvenle silinebilen, sistemin ya da programın kendiliğinden yeniden
/// oluşturduğu dosyalar. Şifre, geçmiş, çerez ve kişisel dosya buraya girmez.
class JunkKind {
  final String id, title, what;

  /// Bu klasörlerin İÇİ temizlenir, kendileri durur.
  final List<String> roots;

  /// Bu süreden yeni dosyalara dokunulmaz (kullanımda olabilir).
  final Duration minAge;

  /// Bu programlar açıksa temizlik önerilmez.
  final Set<String> apps;
  final String appName;
  final bool recommended, recycleBin;

  const JunkKind(this.id, this.title, this.what, this.roots,
      {this.minAge = Duration.zero,
      this.apps = const {},
      this.appName = '',
      this.recommended = true,
      this.recycleBin = false});
}

class JunkResult {
  final JunkKind kind;
  final int size, count;
  final bool appOpen;
  const JunkResult(this.kind, this.size, this.count, this.appOpen);
}

class CleanResult {
  final int freed, removed, skipped;
  const CleanResult(this.freed, this.removed, this.skipped);
  CleanResult operator +(CleanResult o) =>
      CleanResult(freed + o.freed, removed + o.removed, skipped + o.skipped);
}

class Junk {
  final Places places;
  const Junk(this.places);

  List<JunkKind> kinds() {
    final l = places.local;
    List<String> chromium(List<String> base) {
      final out = <String>[];
      final d = Directory(p.joinAll([l, ...base]));
      for (final prof in _dirs(d)) {
        for (final c in ['Cache', 'Code Cache', 'GPUCache']) {
          out.add(p.join(prof, c));
        }
      }
      return out;
    }

    List<String> firefox(String dir) =>
        [for (final prof in _dirs(Directory(dir))) p.join(prof, 'cache2')];

    if (places.mac) {
      return [
        JunkKind('temp', 'Geçici dosyalar', 'Programların iş bitince silmeyi unuttuğu dosyalar.', [places.temp],
            minAge: const Duration(days: 2)),
        JunkKind('safari', 'Safari önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre ve geçmiş silinmez.',
            [p.join(l, 'Caches', 'com.apple.Safari')], apps: {'safari'}, appName: 'Safari'),
        JunkKind('chrome', 'Chrome önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre ve geçmiş silinmez.',
            chromium(['Caches', 'Google', 'Chrome']), apps: {'google chrome'}, appName: 'Chrome'),
        JunkKind('firefox', 'Firefox önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre ve geçmiş silinmez.',
            firefox(p.join(l, 'Caches', 'Firefox', 'Profiles')), apps: {'firefox'}, appName: 'Firefox'),
        JunkKind('logs', 'Eski kayıt dosyaları', 'Programların tuttuğu, 7 günden eski günlükler.',
            [p.join(l, 'Logs')], minAge: const Duration(days: 7)),
      ];
    }
    return [
      JunkKind('temp', 'Geçici dosyalar',
          'Programların iş bitince silmeyi unuttuğu dosyalar. Son 2 günün dosyalarına dokunulmaz.', [places.temp],
          minAge: const Duration(days: 2)),
      JunkKind('chrome', 'Chrome önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre, geçmiş ve oturumlar kalır.',
          chromium(['Google', 'Chrome', 'User Data']), apps: {'chrome.exe'}, appName: 'Chrome'),
      JunkKind('edge', 'Edge önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre, geçmiş ve oturumlar kalır.',
          chromium(['Microsoft', 'Edge', 'User Data']), apps: {'msedge.exe'}, appName: 'Edge'),
      JunkKind('brave', 'Brave önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre, geçmiş ve oturumlar kalır.',
          chromium(['BraveSoftware', 'Brave-Browser', 'User Data']), apps: {'brave.exe'}, appName: 'Brave'),
      JunkKind('firefox', 'Firefox önbelleği', 'Ziyaret edilen sitelerin kopyaları. Şifre, geçmiş ve oturumlar kalır.',
          firefox(p.join(l, 'Mozilla', 'Firefox', 'Profiles')), apps: {'firefox.exe'}, appName: 'Firefox'),
      JunkKind('errors', 'Hata raporları', 'Programlar çöktüğünde kalan kayıtlar. 7 günden yeniler korunur.', [
        p.join(l, 'CrashDumps'),
        p.join(l, 'Microsoft', 'Windows', 'WER', 'ReportArchive'),
        p.join(l, 'Microsoft', 'Windows', 'WER', 'ReportQueue'),
      ], minAge: const Duration(days: 7)),
      JunkKind('graphics', 'Ekran kartı önbelleği',
          'Oyun ve programların hazır çizimleri. Silinince ilk açılış biraz yavaşlar.', [p.join(l, 'D3DSCache')],
          minAge: const Duration(days: 7), recommended: false),
      const JunkKind('bin', 'Geri dönüşüm kutusu', 'Daha önce sildiğiniz dosyalar. Boşaltınca geri gelmez.', [],
          recommended: false, recycleBin: true),
    ];
  }

  static List<String> _dirs(Directory d) {
    try {
      return [
        for (final e in d.listSync(followLinks: false))
          if (e is Directory) e.path
      ];
    } catch (_) {
      return const [];
    }
  }

  List<JunkResult> scan(Set<String> running) {
    final out = <JunkResult>[];
    for (final k in kinds()) {
      if (k.recycleBin) {
        final b = Native.recycleBin();
        if (b.count > 0) out.add(JunkResult(k, b.size, b.count, false));
        continue;
      }
      var size = 0, n = 0;
      for (final f in _files(k)) {
        size += f.$2;
        n++;
      }
      if (n > 0) out.add(JunkResult(k, size, n, k.apps.any(running.contains)));
    }
    return out;
  }

  /// Bağlantılar (kısayol klasörler) izlenmez; yalnız kökün gerçekten altındaki
  /// dosyalar döner.
  Iterable<(File, int)> _files(JunkKind k) sync* {
    final limit = DateTime.now().subtract(k.minAge);
    for (final root in k.roots) {
      if (FileSystemEntity.typeSync(root, followLinks: false) != FileSystemEntityType.directory) continue;
      for (final f in walk(Directory(root))) {
        if (_own(f.path)) continue;
        try {
          final s = f.statSync();
          if (k.minAge > Duration.zero && s.modified.isAfter(limit)) continue;
          yield (f, s.size);
        } catch (_) {}
      }
    }
  }

  bool _own(String path) => p.isWithin(places.appData, path);

  CleanResult clean(JunkKind k) {
    if (k.recycleBin) {
      final b = Native.recycleBin();
      return Native.emptyRecycleBin() ? CleanResult(b.size, b.count, 0) : CleanResult(0, 0, b.count);
    }
    var freed = 0, n = 0, skip = 0;
    for (final (f, size) in _files(k).toList()) {
      try {
        f.deleteSync();
        freed += size;
        n++;
      } catch (_) {
        skip++; // başka program kullanıyor
      }
    }
    for (final r in k.roots) {
      _pruneEmpty(Directory(r), k.minAge, top: true);
    }
    return CleanResult(freed, n, skip);
  }

  bool _pruneEmpty(Directory d, Duration minAge, {bool top = false}) {
    if (FileSystemEntity.typeSync(d.path, followLinks: false) != FileSystemEntityType.directory) return false;
    try {
      if (!top && DateTime.now().difference(d.statSync().modified) < minAge) return false;
      var empty = true;
      for (final e in d.listSync(followLinks: false)) {
        if (e is Directory && !_own(p.join(e.path, 'x'))) {
          if (!_pruneEmpty(e, minAge)) empty = false;
        } else {
          empty = false;
        }
      }
      if (empty && !top) {
        d.deleteSync();
        return true;
      }
    } catch (_) {}
    return false;
  }
}

/// Klasör ağacını gezer; okunamayan klasörü atlar, bağlantıları izlemez.
Iterable<File> walk(Directory root, {bool Function(Directory)? enter}) sync* {
  final stack = [root];
  while (stack.isNotEmpty) {
    final d = stack.removeLast();
    List<FileSystemEntity> items;
    try {
      items = d.listSync(followLinks: false);
    } catch (_) {
      continue;
    }
    for (final e in items) {
      if (e is File) {
        yield e;
      } else if (e is Directory && (enter == null || enter(e))) {
        stack.add(e);
      }
    }
  }
}
