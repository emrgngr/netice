import 'dart:io';

import 'package:path/path.dart' as p;

/// Bilgisayardaki yerler. Testler sahte bir kullanıcı klasörü verebilir.
class Places {
  final String home, local, temp;
  final bool windows, mac;

  /// Programın kendi klasörü (ayar, geçmiş, geri getirme kutusu). Asla taranmaz.
  final String appData;

  const Places({
    required this.home,
    required this.local,
    required this.temp,
    required this.appData,
    this.windows = false,
    this.mac = false,
  });

  factory Places.system(String appData) {
    final e = Platform.environment;
    final home = (Platform.isWindows ? e['USERPROFILE'] : e['HOME']) ?? Directory.current.path;
    final local = Platform.isWindows
        ? (e['LOCALAPPDATA'] ?? p.join(home, 'AppData', 'Local'))
        : p.join(home, 'Library');
    return Places(
      home: home,
      local: local,
      // TEMP değişkeni başka bir klasörü gösteriyor olabilir; ona güvenilmez.
      temp: Platform.isWindows ? p.join(local, 'Temp') : Directory.systemTemp.path,
      appData: appData,
      windows: Platform.isWindows,
      mac: Platform.isMacOS,
    );
  }

  /// Kişisel dosya taramasının başlangıç klasörleri (yalnız var olanlar).
  Map<String, String> get personal {
    final m = {
      'İndirilenler': p.join(home, 'Downloads'),
      'Masaüstü': p.join(home, 'Desktop'),
      'Belgeler': p.join(home, 'Documents'),
      'Resimler': p.join(home, 'Pictures'),
      'Videolar': p.join(home, windows ? 'Videos' : 'Movies'),
      'Müzik': p.join(home, 'Music'),
    };
    // OneDrive yedeği açıksa Masaüstü/Belgeler orada durur.
    final od = p.join(home, 'OneDrive');
    for (final e in {'Masaüstü': 'Desktop', 'Belgeler': 'Documents', 'Resimler': 'Pictures'}.entries) {
      final d = p.join(od, e.value);
      if (Directory(d).existsSync()) m['${e.key} (OneDrive)'] = d;
    }
    return {
      for (final e in m.entries)
        if (Directory(e.value).existsSync()) e.key: e.value
    };
  }

  String get downloads => p.join(home, 'Downloads');
}

/// Dokunulmaz yerler. Bütün silme ve taşıma yolları buradan geçer.
class Guard {
  final Places places;
  const Guard(this.places);

  static final _systemNames = {
    'windows', 'program files', 'program files (x86)', 'programdata', r'$recycle.bin',
    'system volume information', 'recovery', 'boot', 'perflogs', r'$windows.~bt', r'$windows.~ws',
    'windows.old', 'msocache',
  };
  static const _unixRoots = {
    'system', 'library', 'applications', 'usr', 'bin', 'sbin', 'etc', 'private', 'opt', 'dev',
    'proc', 'sys', 'boot', 'lib', 'cores',
  };

  /// Taramada içine girilmeyen klasör adları: program ve proje klasörleri.
  static const skipDirs = {
    'appdata', 'node_modules', '.git', '.svn', 'library', '.gradle', '.cache', r'$recycle.bin',
    'system volume information', restoreFolder0,
  };
  static const restoreFolder = 'Netice Geri Getir';
  static const restoreFolder0 = 'netice geri getir';

  /// Kişisel dosya taraması bu klasörden başlayabilir mi?
  String? refuseRoot(String dir) {
    final d = p.normalize(p.absolute(dir));
    if (isSystem(d)) return 'Bu klasör Windows\'a ya da programlara ait. Güvenlik için taranmaz.';
    if (p.isWithin(places.local, d) || p.equals(places.local, d)) {
      return 'Bu klasör programların ayarlarını tutar. Güvenlik için taranmaz.';
    }
    return null;
  }

  bool isSystem(String path) {
    final parts = p.split(p.normalize(p.absolute(path)));
    if (parts.length < 2) return false; // sürücü kökü: alt klasörler ayrıca elenir
    final first = parts[1].toLowerCase();
    return places.windows ? _systemNames.contains(first) : _unixRoots.contains(first);
  }

  /// Tarama bu klasörün içine girebilir mi?
  bool canEnter(String dir) =>
      !isSystem(dir) &&
      ![places.appData, places.local].any((own) => p.equals(own, dir) || p.isWithin(own, dir));

  /// Kullanıcı dosyası kutuya taşınabilir mi?
  bool canMove(String path) {
    final d = p.normalize(p.absolute(path));
    if (isSystem(d)) return false;
    for (final own in [places.appData, places.local, p.join(places.home, 'AppData')]) {
      if (p.equals(own, d) || p.isWithin(own, d)) return false;
    }
    if (p.equals(d, places.home) || p.isWithin(d, places.home)) return false;
    if (places.personal.values.any((r) => p.equals(r, d))) return false;
    return true;
  }
}
