import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';

import 'files.dart';
import 'format.dart';
import 'history.dart';
import 'junk.dart';
import 'native.dart';
import 'places.dart';
import 'restore_box.dart';

/// Bilgisayar sürümünün durumu. Uzun işler ayrı iş parçacığında yürür.
class AppState extends ChangeNotifier {
  final Places places;
  final Store store;
  final RestoreBox box;

  List<DiskInfo> disks = const [];
  List<JunkResult>? junk;
  final Set<String> junkSelected = {};
  FileScan? files;

  /// Taramaya katılan klasörler.
  final Set<String> folders = {};

  bool junkBusy = false, filesBusy = false;
  String note = '';
  Isolate? _iso;
  Completer<FileScan?>? _scan;

  AppState(this.places)
      : store = Store(places.appData),
        box = RestoreBox(places) {
    folders.addAll(places.personal.values);
    folders.addAll(store.prefs.extraFolders);
  }

  Prefs get prefs => store.prefs;

  Future<void> start() async {
    if (prefs.keepDays > 0) {
      final r = box.purgeOlderThan(Duration(days: prefs.keepDays));
      if (r.count > 0) _log('bosalt', 'Süresi dolan dosyalar', r.size, r.count);
    }
    await refreshDisks();
  }

  Future<void> refreshDisks() async {
    disks = await Native.disks();
    notifyListeners();
  }

  void _log(String kind, String title, int size, int count, [int skipped = 0]) =>
      store.add(HistoryItem(DateTime.now(), kind, title, size, count, skipped));

  void savePrefs() {
    store.savePrefs();
    notifyListeners();
  }

  // Önbellek -------------------------------------------------------------

  Future<void> scanJunk() async {
    if (junkBusy) return;
    junkBusy = true;
    notifyListeners();
    try {
      final running = await Native.running();
      final pl = places;
      junk = await Isolate.run(() => Junk(pl).scan(running));
      junkSelected
        ..clear()
        ..addAll(junk!.where((j) => j.kind.recommended && !j.appOpen).map((j) => j.kind.id));
    } finally {
      junkBusy = false;
      notifyListeners();
    }
  }

  int get junkSize =>
      (junk ?? const []).where((j) => junkSelected.contains(j.kind.id)).fold(0, (a, b) => a + b.size);
  int get junkTotal => (junk ?? const []).fold(0, (a, b) => a + b.size);

  void toggleJunk(String id) {
    junkSelected.contains(id) ? junkSelected.remove(id) : junkSelected.add(id);
    notifyListeners();
  }

  Future<CleanResult> cleanJunk() async {
    junkBusy = true;
    notifyListeners();
    var sum = const CleanResult(0, 0, 0);
    try {
      final running = await Native.running();
      final pl = places;
      for (final j in [...junk!]) {
        // Program taramadan sonra açılmış olabilir.
        if (!junkSelected.contains(j.kind.id) || j.kind.apps.any(running.contains)) continue;
        final k = j.kind;
        final r = await Isolate.run(() => Junk(pl).clean(k));
        sum += r;
        if (r.removed > 0) _log('temizlik', k.title, r.freed, r.removed, r.skipped);
      }
    } finally {
      junkBusy = false;
    }
    await scanJunk();
    await refreshDisks();
    return sum;
  }

  // Kişisel dosyalar -----------------------------------------------------

  Future<void> scanFiles() async {
    if (filesBusy) return;
    filesBusy = true;
    note = 'Başlıyor';
    notifyListeners();
    final port = ReceivePort();
    final done = _scan = Completer<FileScan?>();
    final sub = port.listen((m) {
      if (m is String) {
        note = m;
        notifyListeners();
      } else if (!done.isCompleted) {
        done.complete(m is FileScan ? m : null);
      }
    });
    try {
      _iso = await Isolate.spawn(
          _scanEntry,
          (port.sendPort, places, folders.toList(), prefs.largeMb << 20, Duration(days: prefs.oldDays)),
          onError: port.sendPort);
      final r = await done.future;
      if (r != null) files = r;
    } finally {
      await sub.cancel();
      port.close();
      _iso = null;
      filesBusy = false;
      notifyListeners();
    }
  }

  void cancelScan() {
    _iso?.kill(priority: Isolate.immediate);
    if (_scan?.isCompleted == false) _scan!.complete(null);
  }

  static void _scanEntry((SendPort, Places, List<String>, int, Duration) a) {
    final r = FileScanner(a.$2).scan(a.$3,
        minLarge: a.$4, oldAfter: a.$5, progress: (n, s) => a.$1.send('$s · ${count(n)} dosya'));
    a.$1.send(r);
  }

  void _forget(bool Function(String) gone) {
    final f = files;
    if (f == null) return;
    files = FileScan(
        f.scanned, f.cloudSkipped,
        [for (final x in f.large) if (!gone(x.path)) x],
        [for (final x in f.old) if (!gone(x.path)) x],
        [
          for (final d in f.duplicates)
            if (d.files.where((x) => !gone(x.path)).length > 1)
              DuplicateSet([for (final x in d.files) if (!gone(x.path)) x])
        ],
        [for (final d in f.emptyDirs) if (!gone(d)) d]);
  }

  MoveResult moveFiles(List<FoundFile> list, String title) => _moved(box.moveIn(list), title);
  MoveResult moveCopies(Set<String> chosen) => _moved(box.moveDuplicates(files!.duplicates, chosen), 'Aynı dosyalar');

  MoveResult _moved(MoveResult r, String title) {
    if (r.moved > 0) _log('kutuya', title, r.size, r.moved, r.failed.length);
    final inBox = {for (final i in box.items) i.original};
    _forget(inBox.contains);
    notifyListeners();
    return r;
  }

  int removeEmpty() {
    final n = box.removeEmptyDirs(files!.emptyDirs);
    if (n > 0) _log('klasor', 'Boş klasörler', 0, n);
    final f = files!;
    files = FileScan(f.scanned, f.cloudSkipped, f.large, f.old, f.duplicates, const []);
    notifyListeners();
    return n;
  }

  // Geri getirme kutusu --------------------------------------------------

  int restore(Iterable<BoxItem> items) {
    var n = 0, size = 0;
    for (final i in items.toList()) {
      if (box.restore(i) != null) {
        n++;
        size += i.size;
      }
    }
    if (n > 0) _log('geri', 'Geri getirilen dosyalar', size, n);
    notifyListeners();
    return n;
  }

  Future<CleanCount> purge(Iterable<BoxItem> items) async {
    final r = box.purge(items);
    if (r.count > 0) _log('bosalt', 'Kutudan kalıcı silinenler', r.size, r.count);
    await refreshDisks();
    return r;
  }
}
