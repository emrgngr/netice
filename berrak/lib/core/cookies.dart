import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as p;

import 'places.dart';

/// Bir tarayıcı profilinin çerez dosyası. Yalnız site adı ve sayısı okunur,
/// çerezin içeriğine bakılmaz.
class CookieFile {
  final String browser, appName, path;
  final Set<String> apps;
  const CookieFile(this.browser, this.appName, this.path, this.apps);
}

/// Bir sitenin bütün tarayıcılardaki çerezleri.
class CookieSite {
  final String name;
  final int count;
  final Set<String> browsers;

  /// Siteye değil, siteler arasında izlemeye yarayan reklam ve ölçüm adresi.
  final bool tracker;
  const CookieSite(this.name, this.count, this.browsers, this.tracker);
}

class CookieScan {
  final List<CookieSite> sites;

  /// Açık olduğu için okunamayan tarayıcılar.
  final Set<String> open;
  final Set<String> failed;
  const CookieScan(this.sites, {this.open = const {}, this.failed = const {}});
  int get total => sites.fold(0, (a, b) => a + b.count);
  int get trackers => sites.where((s) => s.tracker).length;
}

class Cookies {
  final Places places;
  const Cookies(this.places);

  List<CookieFile> files() {
    final support = places.mac ? p.join(places.local, 'Application Support') : places.local;
    final out = <CookieFile>[];
    void chromium(String name, List<String> dir, Set<String> apps) {
      final base = Directory(p.joinAll([support, ...dir]));
      for (final prof in _dirs(base)) {
        for (final f in [p.join(prof, 'Network', 'Cookies'), p.join(prof, 'Cookies')]) {
          if (_file(f)) out.add(CookieFile(name, name, f, apps));
        }
      }
    }

    final w = !places.mac;
    chromium('Chrome', w ? ['Google', 'Chrome', 'User Data'] : ['Google', 'Chrome'], {w ? 'chrome.exe' : 'google chrome'});
    chromium('Edge', w ? ['Microsoft', 'Edge', 'User Data'] : ['Microsoft Edge'], {w ? 'msedge.exe' : 'microsoft edge'});
    chromium('Brave', w ? ['BraveSoftware', 'Brave-Browser', 'User Data'] : ['BraveSoftware', 'Brave-Browser'],
        {w ? 'brave.exe' : 'brave browser'});
    final fox = w
        ? p.join(places.home, 'AppData', 'Roaming', 'Mozilla', 'Firefox', 'Profiles')
        : p.join(support, 'Firefox', 'Profiles');
    for (final prof in _dirs(Directory(fox))) {
      final f = p.join(prof, 'cookies.sqlite');
      if (_file(f)) out.add(CookieFile('Firefox', 'Firefox', f, {w ? 'firefox.exe' : 'firefox'}));
    }
    return out;
  }

  static bool _file(String f) => FileSystemEntity.typeSync(f, followLinks: false) == FileSystemEntityType.file;

  static List<String> _dirs(Directory d) {
    try {
      return [for (final e in d.listSync(followLinks: false)) if (e is Directory) e.path];
    } catch (_) {
      return const [];
    }
  }

  CookieScan scan(Set<String> running) {
    final n = <String, int>{}, who = <String, Set<String>>{};
    final open = <String>{}, failed = <String>{};
    for (final f in files()) {
      if (f.apps.any(running.contains)) {
        open.add(f.browser);
        continue;
      }
      try {
        final db = Sqlite(f.path);
        try {
          final (table, host) = _table(db);
          for (final (h, k) in db.pairs('SELECT $host, COUNT(*) FROM $table GROUP BY $host')) {
            final s = site(h);
            if (s.isEmpty) continue;
            n[s] = (n[s] ?? 0) + k;
            (who[s] ??= {}).add(f.browser);
          }
        } finally {
          db.close();
        }
      } catch (_) {
        failed.add(f.browser);
      }
    }
    final l = [for (final e in n.entries) CookieSite(e.key, e.value, who[e.key]!, trackers.contains(e.key))]
      ..sort((a, b) => b.count != a.count ? b.count.compareTo(a.count) : a.name.compareTo(b.name));
    return CookieScan(l, open: open, failed: failed);
  }

  /// Yalnız [chosen] sitelerin çerezlerini siler; silinen çerez sayısını döner.
  int clean(Set<String> chosen, Set<String> running) {
    var total = 0;
    for (final f in files()) {
      if (chosen.isEmpty || f.apps.any(running.contains)) continue;
      try {
        final db = Sqlite(f.path);
        try {
          final (table, host) = _table(db);
          final hosts = [for (final (h, _) in db.pairs('SELECT $host, COUNT(*) FROM $table GROUP BY $host')) if (chosen.contains(site(h))) h];
          if (hosts.isEmpty) continue;
          db.run('BEGIN IMMEDIATE');
          var n = 0;
          try {
            for (final h in hosts) {
              n += db.run('DELETE FROM $table WHERE $host = ?', h);
            }
            db.run('COMMIT');
          } catch (_) {
            db.run('ROLLBACK');
            rethrow;
          }
          total += n;
        } finally {
          db.close();
        }
      } catch (_) {} // kilitli ya da okunamayan dosyaya dokunulmaz
    }
    return total;
  }

  static (String, String) _table(Sqlite db) =>
      db.pairs("SELECT name, 1 FROM sqlite_master WHERE type = 'table' AND name = 'moz_cookies'").isEmpty
          ? ('cookies', 'host_key')
          : ('moz_cookies', 'host');

  static const _second = {
    'com', 'net', 'org', 'gov', 'edu', 'co', 'ac', 'bel', 'k12', 'av', 'dr', 'web', 'gen', 'info', 'biz',
    'name', 'tel', 'tv', 'bbs', 'pol', 'tsk', 'kep', 'ne', 'or', 'go', 'gob', 'gouv',
  };

  /// "www.ornek.com.tr" ve ".ornek.com.tr" aynı sitedir.
  static String site(String host) {
    var h = host.toLowerCase();
    while (h.startsWith('.')) {
      h = h.substring(1);
    }
    if (h.contains(':') || RegExp(r'^[\d.]+$').hasMatch(h)) return h;
    final l = h.split('.');
    if (l.length <= 2) return h;
    final n = l.last.length == 2 && _second.contains(l[l.length - 2]) ? 3 : 2;
    return l.sublist(l.length - n).join('.');
  }

  /// Yaygın reklam ve ölçüm adresleri. Silinince günlük kullanılan
  /// bir sitenin oturumu kapanmaz.
  static const trackers = {
    '2mdn.net', '33across.com', '360yield.com', '3lift.com', 'adform.net', 'adgrx.com', 'adition.com', 'admatic.com.tr',
    'adnxs.com', 'adroll.com', 'adsrvr.org', 'adsymptotic.com', 'adtechus.com', 'agkn.com', 'amazon-adsystem.com',
    'bidr.io', 'bidswitch.net', 'bluekai.com', 'bounceexchange.com', 'casalemedia.com', 'clarity.ms', 'contextweb.com',
    'creativecdn.com', 'criteo.com', 'criteo.net', 'crwdcntrl.net', 'demdex.net', 'dotomi.com', 'doubleclick.net',
    'emxdgt.com', 'everesttech.net', 'exelator.com', 'eyeota.net', 'flashtalking.com', 'gemius.pl', 'go-mpulse.net',
    'hotjar.com', 'id5-sync.com', 'intentiq.com', 'krxd.net', 'lijit.com', 'liadm.com', 'mathtag.com', 'media.net',
    'mookie1.com', 'nexx360.io', 'omnitagjs.com', 'openx.net', 'outbrain.com', 'pubmatic.com', 'quantserve.com',
    'quantcount.com', 'rfihub.com', 'rlcdn.com', 'rubiconproject.com', 'scorecardresearch.com', 'semasio.net',
    'servedby-buysellads.com', 'serving-sys.com', 'sharethrough.com', 'simpli.fi', 'sitescout.com', 'smaato.net',
    'smartadserver.com', 'spotxchange.com', 'springserve.com', 'stackadapt.com', 'taboola.com', 'tapad.com', 'teads.tv',
    'tribalfusion.com', 'turn.com', 'undertone.com', 'w55c.net', 'yieldmo.com', 'zemanta.com', 'zeotap.com',
  };
}

typedef _OpenC = Int32 Function(Pointer<Utf8>, Pointer<Pointer<Void>>, Int32, Pointer<Utf8>);
typedef _OpenD = int Function(Pointer<Utf8>, Pointer<Pointer<Void>>, int, Pointer<Utf8>);
typedef _PrepC = Int32 Function(Pointer<Void>, Pointer<Utf8>, Int32, Pointer<Pointer<Void>>, Pointer<Void>);
typedef _PrepD = int Function(Pointer<Void>, Pointer<Utf8>, int, Pointer<Pointer<Void>>, Pointer<Void>);
typedef _BindC = Int32 Function(Pointer<Void>, Int32, Pointer<Utf8>, Int32, Pointer<Void>);
typedef _BindD = int Function(Pointer<Void>, int, Pointer<Utf8>, int, Pointer<Void>);

/// İşletim sisteminin kendi SQLite kitaplığı; programa ek dosya konmaz.
/// Olmayan dosya oluşturulmaz.
class Sqlite {
  static final _l = DynamicLibrary.open(Platform.isWindows
      ? 'winsqlite3.dll'
      : Platform.isMacOS
          ? '/usr/lib/libsqlite3.dylib'
          : 'libsqlite3.so.0');
  static final _open = _l.lookupFunction<_OpenC, _OpenD>('sqlite3_open_v2');
  static final _prep = _l.lookupFunction<_PrepC, _PrepD>('sqlite3_prepare_v2');
  static final _bind = _l.lookupFunction<_BindC, _BindD>('sqlite3_bind_text');
  static int Function(Pointer<Void>) _p(String n) =>
      _l.lookupFunction<Int32 Function(Pointer<Void>), int Function(Pointer<Void>)>(n);
  static final _step = _p('sqlite3_step'), _fin = _p('sqlite3_finalize'), _close = _p('sqlite3_close'), _changes = _p('sqlite3_changes');
  static final _text = _l.lookupFunction<Pointer<Utf8> Function(Pointer<Void>, Int32), Pointer<Utf8> Function(Pointer<Void>, int)>(
      'sqlite3_column_text');
  static final _int = _l.lookupFunction<Int32 Function(Pointer<Void>, Int32), int Function(Pointer<Void>, int)>('sqlite3_column_int');

  late final Pointer<Void> _db;

  Sqlite(String path, {bool create = false}) {
    final name = path.toNativeUtf8(), out = calloc<Pointer<Void>>();
    try {
      final r = _open(name, out, create ? 6 : 2, nullptr); // OKUMA+YAZMA
      _db = out.value;
      if (r != 0) {
        _close(_db);
        throw StateError('açılamadı ($r)');
      }
    } finally {
      calloc
        ..free(name)
        ..free(out);
    }
  }

  void _each(String sql, String? arg, void Function(Pointer<Void>) row) {
    final q = sql.toNativeUtf8(), out = calloc<Pointer<Void>>(), a = arg?.toNativeUtf8();
    try {
      final r = _prep(_db, q, -1, out, nullptr);
      if (r != 0) throw StateError('okunamadı ($r)');
      final st = out.value;
      try {
        if (a != null) _bind(st, 1, a, -1, nullptr);
        int k;
        while ((k = _step(st)) == 100) {
          row(st);
        }
        if (k != 101) throw StateError('tamamlanamadı ($k)');
      } finally {
        _fin(st);
      }
    } finally {
      calloc
        ..free(q)
        ..free(out);
      if (a != null) calloc.free(a);
    }
  }

  List<(String, int)> pairs(String sql) {
    final l = <(String, int)>[];
    _each(sql, null, (s) {
      final t = _text(s, 0);
      if (t != nullptr) l.add((t.toDartString(), _int(s, 1)));
    });
    return l;
  }

  /// Değişen satır sayısını döner.
  int run(String sql, [String? arg]) {
    _each(sql, arg, (_) {});
    return _changes(_db);
  }

  void close() => _close(_db);
}
