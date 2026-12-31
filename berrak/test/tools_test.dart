import 'dart:io';
import 'dart:ui';

import 'package:berrak/core/app_state.dart';
import 'package:berrak/core/phone_library.dart';
import 'package:berrak/core/photo_groups.dart';
import 'package:berrak/core/places.dart';
import 'package:berrak/core/system_tools.dart';
import 'package:berrak/ui/desktop/map_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

class _Tools implements SystemTools {
  var list = const [Program('Eski', 'x', size: 500), Program('Yeni', 'y', size: 300)];
  @override
  Future<List<Program>> programs() async => list;
  @override
  Future<bool> uninstall(Program x) async => true;
  @override
  Future<PcStatus?> status() async => const PcStatus('a', 'b', 100, 5, Duration(days: 8));
  @override
  Future<List<StartupItem>> startup() async => throw Exception('engelli');
  @override
  Future<bool> setStartup(StartupItem i, bool on) async => false;
}

void main() {
  test('kaldırma komutu: bilinen biçimler ayrılır, anlaşılmayan çalıştırılmaz', () {
    const id = '{12345678-ABCD-1234-ABCD-1234567890AB}';
    expect(parseUninstall('MsiExec.exe /I$id'), (exe: 'msiexec.exe', args: '/X$id'));
    expect(parseUninstall(r'"C:\Program Files\A B\unins000.exe" /SILENT'), (exe: r'C:\Program Files\A B\unins000.exe', args: '/SILENT'));
    expect(parseUninstall(r'C:\Program Files\A B\uninst.exe'), (exe: r'C:\Program Files\A B\uninst.exe', args: ''));
    expect(parseUninstall(r'C:\X\u.exe -a "C:\Y\z.exe"'), (exe: r'C:\X\u.exe', args: r'-a "C:\Y\z.exe"'));
    expect(parseUninstall('cmd /c del *'), isNull);
    expect(parseUninstall(r'"\\sunucu\x.exe"'), isNull);
  });

  test('disk haritası toplamları tutar, alanlar boyutla orantılı ve taşmaz', () {
    final d = Directory.systemTemp.createTempSync('harita');
    addTearDown(() => d.deleteSync(recursive: true));
    void put(String n, int size) => File(p.join(d.path, n))
      ..createSync(recursive: true)
      ..writeAsBytesSync(Uint8List(size));
    put('a/b/1.bin', 3 << 20);
    put('a/2.bin', 1 << 20);
    put('c/3.bin', 2000);
    put('4.bin', 5000);
    final f = measure(d.path);
    expect((f.size, f.files, f.own), ((4 << 20) + 7000, 4, 5000));
    expect([for (final s in f.sub) s.name], ['a', 'c']);
    final parts = mapParts(f);
    expect(parts.fold(0, (a, b) => a + b.size), f.size);
    const box = Rect.fromLTWH(0, 0, 900, 400);
    final sizes = [500, 300, 120, 50, 20, 10];
    final r = squarify(sizes, box);
    for (final (i, x) in r.indexed) {
      expect(x.width * x.height, closeTo(sizes[i] / 1000 * 360000, 1));
      expect(box.inflate(.01).contains(x.topLeft) && box.inflate(.01).contains(x.bottomRight), isTrue);
    }
  });

  test('genel bakım: bir bölüm okunamasa da diğerleri tamamlanır; kaldırılan program kayda geçer', () async {
    final d = Directory.systemTemp.createTempSync('bakim');
    addTearDown(() => d.deleteSync(recursive: true));
    final t = _Tools();
    final s = AppState(Places(home: d.path, local: p.join(d.path, 'l'), temp: p.join(d.path, 'l', 'Temp'), appData: p.join(d.path, 'x')), tools: t);
    await s.checkup();
    expect(s.checked, isNotNull);
    expect(s.startup, isNull);
    expect(s.advice.map((a) => a.title), containsAll(['Bilgisayar 8 gündür açık', 'Bellek neredeyse dolu']));
    await s.loadPrograms();
    await s.uninstall(s.programs!.first);
    await s.loadPrograms();
    expect(s.store.history, isEmpty);
    t.list = [t.list.last];
    await s.loadPrograms();
    expect((s.store.history.single.title, s.store.history.single.size), ('Eski kaldırıldı', 500));
  });

  test('bulanık fotoğraf ayırt edilir, net ve düz renk olan işaretlenmez', () {
    final i = img.Image(width: 160, height: 160);
    for (final q in i) {
      final v = ((q.x ~/ 20 + q.y ~/ 20).isEven ? 40 : 210) + (q.x * 7 + q.y * 13) % 11;
      q.setRgb(v, v, v);
    }
    expect(photoLook(img.encodePng(i)).blurry, isFalse);
    expect(photoLook(img.encodePng(img.gaussianBlur(i, radius: 9))).blurry, isTrue);
    expect(photoLook(img.encodePng(img.fill(img.Image(width: 160, height: 160), color: img.ColorRgb8(90, 90, 90)))).blurry, isFalse);
  });

  test('silinenler telefon taramasının bütün listelerinden düşer', () {
    Shot s(String id, [int sec = 0]) => Shot(id, DateTime(2026), 10, 1, 1, (_) async => null, seconds: sec);
    final a = s('a'), b = s('b'), v = s('v', 5);
    final r = PhoneScan(2, const [], [a], [v], photoBytes: 20, videoBytes: 10, same: [[a, b]], chat: [a, v], all: [a, b, v]);
    expect(r.hint, 30);
    final x = r.without({'a', 'v'});
    expect((x.photos, x.photoBytes, x.videoBytes, x.same.length, x.chat.length, x.all.length, x.hint), (1, 10, 0, 0, 0, 1, 0));
  });

  test('gerçek Windows araçları okunur', () async {
    final t = RealSystemTools();
    final st = await t.status();
    expect(st!.ram, greaterThan(1 << 30));
    expect(st.top, isNotEmpty);
    expect(await t.programs(), isNotEmpty);
    await t.startup();
    // Var olmayan bir ad için işaret yazılır, geri okunur ve temizlenir.
    const i = StartupItem('Netice Berrak Deneme', 'x', 'Run');
    try {
      expect(await t.setStartup(i, false), isTrue);
      expect(await t.setStartup(i, true), isTrue);
    } finally {
      await Process.run('reg', ['delete', r'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run', '/v', i.name, '/f']);
    }
  }, skip: !Platform.isWindows || Platform.environment['CI'] == null, timeout: const Timeout(Duration(minutes: 4)));
}
