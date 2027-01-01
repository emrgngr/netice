import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import 'cookies.dart';
import 'files.dart';
import 'format.dart';
import 'history.dart';
import 'junk.dart';
import 'native.dart';
import 'places.dart';
import 'restore_box.dart';
import 'schedule.dart';
import 'system_tools.dart';

/// Sayfa sırası; menü ve yönlendirmeler bu numaraları kullanır.
const pHome = 0, pJunk = 1, pCookies = 2, pFiles = 3, pMap = 4, pPrograms = 5, pStartup = 6, pStatus = 7, pBox = 8, pReport = 9, pSettings = 10;

/// Yer açma önerisi: ne yapılırsa en çok ne kadar yer açılır. [size] bilinmiyorsa 0.
/// [tab] Dosyalarım sayfasının bölümüdür, [settings] Windows ayar sayfası.
class SpaceTip {
  final String id, title, text;
  final int size, tab;
  final int? page;
  final String? settings;
  const SpaceTip(this.id, this.title, this.text, {this.size = 0, this.page, this.tab = 0, this.settings});
}

/// Ölçüme dayanan öneri; [page] varsa dokununca o sayfa açılır.
class Advice {
  final String title, text;
  final int? page;
  const Advice(this.title, this.text, [this.page]);
}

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

  /// Windows/Mac araçları (testte sahtesi).
  final SystemTools tools;
  List<StartupItem>? startup;
  List<Program>? programs;
  PcStatus? status;
  bool toolBusy = false, checkBusy = false;
  DateTime? checked;
  String toolError = '';

  Folder? map;
  bool mapBusy = false;
  String mapNote = '';
  Isolate? _mapIso;
  Completer<Folder?>? _mapDone;

  AppState(this.places, {SystemTools? tools})
      : tools = tools ?? RealSystemTools(),
        store = Store(places.appData),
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
    // Program güncellenince ya da taşınınca görev yeni yeri göstersin.
    if (prefs.schedule.isNotEmpty) await Schedule.set(prefs.schedule);
  }

  /// Zamanlanmış bakımı kurar ya da kapatır.
  Future<bool> setSchedule(String every) async {
    if (!await Schedule.set(every)) return false;
    prefs.schedule = every;
    savePrefs();
    return true;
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

  // Bilgisayar araçları --------------------------------------------------

  Future<void> _tool(Future<void> Function() f) async {
    toolBusy = true;
    toolError = '';
    notifyListeners();
    try {
      await f();
    } catch (_) {
      toolError = 'Bu bilgi okunamadı. Kurumunuzun güvenlik ayarı engellemiş olabilir.';
    } finally {
      toolBusy = false;
      notifyListeners();
    }
  }

  Future<void> loadStartup() => _tool(() async => startup = await tools.startup());

  Future<bool> setStartup(StartupItem i, bool on) async {
    var ok = false;
    await _tool(() async {
      ok = await tools.setStartup(i, on);
      startup = await tools.startup();
    });
    return ok;
  }

  final _removing = <Program>[];

  /// Liste yenilenince, kaldırması başlatılan program gitmişse kayda geçer.
  Future<void> loadPrograms() => _tool(() async {
        programs = await tools.programs();
        final now = {for (final x in programs!) x.name};
        for (final x in [..._removing]) {
          if (now.contains(x.name)) continue;
          _removing.remove(x);
          _log('temizlik', '${x.name} kaldırıldı', x.size, 1);
        }
        await refreshDisks();
      });

  Future<bool> uninstall(Program x) async {
    final ok = await tools.uninstall(x);
    if (ok) _removing.add(x);
    return ok;
  }

  Future<void> loadStatus() => _tool(() async {
        status = await tools.status();
        await refreshDisks();
        if (status == null) toolError = 'Bu bilgisayar durum bilgisini vermedi.';
      });

  // Çerezler -------------------------------------------------------------

  CookieScan? cookies;
  final Set<String> cookieSelected = {};
  bool cookieBusy = false;

  Future<void> scanCookies() async {
    if (cookieBusy) return;
    cookieBusy = true;
    notifyListeners();
    try {
      final running = await Native.running();
      final pl = places;
      cookies = await Isolate.run(() => Cookies(pl).scan(running));
      cookieSelected.retainAll({for (final x in cookies!.sites) x.name});
    } finally {
      cookieBusy = false;
      notifyListeners();
    }
  }

  void toggleCookie(String site) {
    cookieSelected.contains(site) ? cookieSelected.remove(site) : cookieSelected.add(site);
    notifyListeners();
  }

  void selectCookies(Iterable<String> sites) {
    cookieSelected
      ..clear()
      ..addAll(sites);
    notifyListeners();
  }

  Future<int> cleanCookies() async {
    cookieBusy = true;
    notifyListeners();
    var n = 0;
    try {
      final running = await Native.running();
      final pl = places, chosen = {...cookieSelected};
      n = await Isolate.run(() => Cookies(pl).clean(chosen, running));
      if (n > 0) _log('cerez', '${count(chosen.length)} sitenin çerezleri', 0, n);
      cookieSelected.clear();
    } finally {
      cookieBusy = false;
    }
    await scanCookies();
    return n;
  }

  // Öneriler -------------------------------------------------------------

  /// Taramalarda bulunanlardan çıkan, en çok yer açandan başlayan öneriler.
  List<SpaceTip> get spaceTips {
    const min = 20 << 20;
    int sum(Iterable<FoundFile> l) => l.fold(0, (a, b) => a + b.size);
    final f = files;
    final bin = (junk ?? const <JunkResult>[]).where((j) => j.kind.recycleBin).fold(0, (a, b) => a + b.size);
    final big = [...?programs]..sort((a, b) => b.size.compareTo(a.size));
    final top = [for (final x in big.take(3)) if (x.size > 1 << 30) x];
    final l = [
      SpaceTip('onbellek', 'Önbelleği temizleyin', 'Kişisel dosyanıza dokunmaz. Programlar gerekeni yeniden oluşturur.', size: junkTotal - bin, page: pJunk),
      SpaceTip('kutu', 'Geri dönüşüm kutusunu boşaltın', 'Daha önce sildiğiniz dosyalar hâlâ yer kaplıyor.', size: bin, page: pJunk),
      SpaceTip('geri', 'Geri getirme kutusunu boşaltın', 'Buraya taşıdıklarınız siz boşaltana kadar diskte durur.',
          size: box.items.fold(0, (a, b) => a + b.size), page: pBox),
      if (f != null) ...[
        SpaceTip('ayni', 'Fazla kopyaları kaldırın', 'Aynı dosyanın ${count(f.duplicates.fold(0, (a, b) => a + b.files.length - 1))} fazla kopyası var. Birer tanesi kalır.',
            size: f.duplicates.fold(0, (a, b) => a + b.waste), page: pFiles),
        SpaceTip('buyuk', 'Büyük dosyaları harici diske alın', '${count(f.large.length)} büyük dosya var. Sık açmadıklarınızı taşımanız yeter.',
            size: sum(f.large), page: pFiles, tab: 1),
        SpaceTip('eski', 'Eski indirilenlere bakın', 'İndirilenler klasöründe ${count(f.old.length)} dosya uzun süredir değişmedi.', size: sum(f.old), page: pFiles, tab: 2),
        SpaceTip('cop', 'Çöp belgeleri kaldırın', 'Kurulum dosyaları, açılmış arşivler ve yarım kalmış indirmeler.',
            size: sum(f.junkDocs.map((d) => d.file)), page: pFiles, tab: 3),
      ],
      if (top.isNotEmpty)
        SpaceTip('program', 'Kullanmadığınız programı kaldırın', 'En çok yer kaplayanlar: ${top.map((x) => x.name).join(', ')}.',
            size: top.fold(0, (a, b) => a + b.size), page: pPrograms),
    ].where((t) => t.size >= min).toList()
      ..sort((a, b) => b.size.compareTo(a.size));
    if (oldWindows) {
      l.add(const SpaceTip('windows', 'Önceki Windows\'u kaldırın',
          'Büyük güncellemeden kalan eski sürüm duruyor. Bunu yalnız Windows güvenle siler: "Geçici dosyalar"ı açın.', settings: 'storagesense'));
    }
    return l;
  }

  /// Öneriler içinde aynı dosya iki başlıkta geçebilir; toplamda bir kez sayılır.
  int get spaceTotal {
    final m = <String, int>{};
    final f = files;
    if (f != null) {
      for (final x in [...f.large, ...f.old, ...f.junkDocs.map((d) => d.file), ...f.duplicates.expand((d) => d.files.skip(1))]) {
        m[x.path] = x.size;
      }
    }
    return junkTotal + box.items.fold<int>(0, (a, b) => a + b.size) + m.values.fold<int>(0, (a, b) => a + b);
  }

  bool oldWindows = false;

  List<Advice> get advice {
    final x = status;
    final on = startup?.where((i) => i.on).length ?? 0;
    return [
      for (final d in disks)
        if (d.ratio > .9)
          Advice('${d.root == '/' ? 'Disk' : 'Disk ${d.root}'} dolmak üzere', 'Yalnız ${bytes(d.free)} yer kaldı. Yeri neyin doldurduğuna bakın.', pMap),
      if (x != null && x.up.inDays >= 7)
        Advice('Bilgisayar ${x.up.inDays} gündür açık', 'Yeniden başlatmak takılmaların çoğunu giderir ve bekleyen güncellemeleri tamamlar.'),
      if (x != null && x.ramFree / x.ram < .1)
        const Advice('Bellek neredeyse dolu', 'İşiniz biten programları ve tarayıcı sekmelerini kapatın.'),
      if (on > 8) Advice('$on program açılışta başlıyor', 'Gerekmeyenleri kapatırsanız bilgisayar daha hızlı açılır.', pStartup),
    ];
  }

  /// Genel bakım: hepsine birden bakar, hiçbir şeyi silmez ve değiştirmez.
  Future<void> checkup() async {
    if (checkBusy) return;
    checkBusy = true;
    notifyListeners();
    Future<void> quiet(Future<void> Function() f) async {
      try {
        await f();
      } catch (_) {}
    }

    try {
      await Future.wait([
        quiet(scanJunk),
        if (folders.isNotEmpty) quiet(scanFiles),
        quiet(() async {
          await loadStartup();
          await loadPrograms();
          await loadStatus();
        }),
      ]);
      oldWindows = places.windows && Directory(p.join(p.rootPrefix(places.home), 'Windows.old')).existsSync();
      checked = DateTime.now();
    } finally {
      checkBusy = false;
      notifyListeners();
    }
  }

  Future<void> scanMap(String root) async {
    if (mapBusy) return;
    mapBusy = true;
    mapNote = 'Başlıyor';
    notifyListeners();
    final port = ReceivePort();
    final done = _mapDone = Completer<Folder?>();
    final sub = port.listen((m) {
      if (m is String) {
        mapNote = m;
        notifyListeners();
      } else if (!done.isCompleted) {
        done.complete(m is Folder ? m : null);
      }
    });
    try {
      _mapIso = await Isolate.spawn(_mapEntry, (port.sendPort, root), onError: port.sendPort);
      map = await done.future ?? map;
    } finally {
      await sub.cancel();
      port.close();
      _mapIso = null;
      mapBusy = false;
      notifyListeners();
    }
  }

  void cancelMap() {
    _mapIso?.kill(priority: Isolate.immediate);
    if (_mapDone?.isCompleted == false) _mapDone!.complete(null);
  }

  static void _mapEntry((SendPort, String) a) =>
      a.$1.send(measure(a.$2, progress: (n, d) => a.$1.send('${count(n)} dosyaya bakıldı')));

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
        [for (final d in f.emptyDirs) if (!gone(d)) d],
        [for (final d in f.junkDocs) if (!gone(d.file.path)) d]);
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
    files = FileScan(f.scanned, f.cloudSkipped, f.large, f.old, f.duplicates, const [], f.junkDocs);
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
