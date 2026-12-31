import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:berrak/core/files.dart';
import 'package:berrak/core/history.dart';
import 'package:berrak/core/junk.dart';
import 'package:berrak/core/native.dart';
import 'package:berrak/core/places.dart';
import 'package:berrak/core/restore_box.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  late Places places;
  final win = Platform.isWindows;

  File put(String rel, {int size = 20 << 10, int fill = 1, int days = 0}) {
    final f = File(p.join(root.path, rel))..createSync(recursive: true);
    f.writeAsBytesSync(List.filled(size, fill));
    if (days > 0) f.setLastModifiedSync(DateTime.now().subtract(Duration(days: days)));
    return f;
  }

  setUp(() {
    root = Directory.systemTemp.createTempSync('temizlik_test_');
    // Sistem geçici klasörü Linux/Mac'te /tmp ya da /private altında olabilir;
    // sembolik bağlantısız gerçek yol kullanılır.
    root = Directory(root.resolveSymbolicLinksSync());
    final local = p.join(root.path, 'AppData', 'Local');
    places = Places(
        home: root.path, local: local, temp: p.join(local, 'Temp'),
        appData: p.join(root.path, 'AppData', 'Roaming', 'netice'), windows: true);
    for (final d in ['Downloads', 'Desktop', 'Documents', 'Pictures']) {
      Directory(p.join(root.path, d)).createSync();
    }
  });
  tearDown(() => root.deleteSync(recursive: true));

  group('önbellek', () {
    test('yalnız önbellek silinir; şifre, geçmiş, çerez ve yeni geçici dosya kalır', () {
      const prof = 'AppData/Local/Google/Chrome/User Data/Default';
      final cache = put('$prof/Cache/Cache_Data/f_1');
      final keep = [
        put('$prof/Login Data'), put('$prof/History'), put('$prof/Network/Cookies'),
        put('AppData/Local/Temp/yeni.tmp'), put('AppData/Local/Baska/dosya.dat', days: 90),
      ];
      final oldTemp = put('AppData/Local/Temp/alt/eski.tmp', days: 5);
      final j = Junk(places);
      final r = j.scan({});
      expect(r.map((x) => x.kind.id), containsAll(['temp', 'chrome']));
      for (final x in r.where((x) => !x.kind.recycleBin)) {
        j.clean(x.kind);
      }
      expect(cache.existsSync(), false);
      expect(oldTemp.existsSync(), false);
      for (final k in keep) {
        expect(k.existsSync(), true, reason: k.path);
      }
    });

    test('program açıksa işaretlenir', () {
      put('AppData/Local/Google/Chrome/User Data/Default/Cache/a');
      final r = Junk(places).scan({'chrome.exe'}).firstWhere((x) => x.kind.id == 'chrome');
      expect(r.appOpen, true);
    });

    test('bağlantı klasörünün gösterdiği yere dokunulmaz', () {
      final doc = put('Documents/tez.docx', days: 50);
      Directory(places.temp).createSync(recursive: true);
      Link(p.join(places.temp, 'baglanti')).createSync(p.join(root.path, 'Documents'));
      final j = Junk(places);
      j.clean(j.kinds().first);
      expect(doc.existsSync(), true);
    }, skip: win ? 'Windows\'ta bağlantı açmak yönetici izni ister' : false);
  });

  group('kişisel dosyalar', () {
    FileScan scan({int large = 1 << 20}) =>
        FileScanner(places).scan(places.personal.values.toList(), minLarge: large);

    test('aynı içerik bulunur, aynı boyda farklı içerik bulunmaz', () {
      put('Documents/rapor.pdf', size: 90000);
      put('Downloads/rapor (1).pdf', size: 90000);
      final x = put('Documents/baska.pdf', size: 90000);
      x.writeAsBytesSync([...List.filled(89999, 1), 2]); // yalnız son bayt farklı
      final d = scan().duplicates;
      expect(d.length, 1);
      expect(d.first.files.map((f) => f.name), ['rapor.pdf', 'rapor (1).pdf']);
      expect(d.first.waste, 90000);
    });

    test('büyük, eski indirilen ve boş klasör', () {
      put('Pictures/film.mp4', size: 2 << 20);
      put('Downloads/eski.zip', days: 200);
      put('Downloads/yeni.zip', fill: 2);
      Directory(p.join(root.path, 'Documents', 'bos', 'ic')).createSync(recursive: true);
      final s = scan();
      expect(s.large.map((f) => f.name), ['film.mp4']);
      expect(s.old.map((f) => f.name), ['eski.zip']);
      expect(s.emptyDirs, [p.join(root.path, 'Documents', 'bos')]);
      expect(RestoreBox(places).removeEmptyDirs(s.emptyDirs), 1);
    });

    test('sistem ve program klasörleri taranmaz ve taşınmaz', () {
      final g = Guard(const Places(
          home: '/Users/a', local: '/Users/a/Library', temp: '/tmp', appData: '/Users/a/Library/n'));
      expect(g.refuseRoot('/usr/lib'), isNotNull);
      expect(g.refuseRoot('/Users/a/Library/Mail'), isNotNull);
      expect(g.refuseRoot('/Users/a/Documents'), isNull);
      expect(g.canMove('/System/x'), false);
      expect(g.canMove('/Users/a'), false);
      expect(g.canMove('/Users'), false);
      expect(g.canMove('/Users/a/Documents/x.pdf'), true);
    });

    if (win) {
      test('Windows yolları', () {
        const g = Guard(Places(home: r'C:\Users\a', local: r'C:\Users\a\AppData\Local',
            temp: r'C:\Users\a\AppData\Local\Temp', appData: r'C:\Users\a\AppData\Roaming\n', windows: true));
        expect(g.refuseRoot(r'C:\Windows\System32'), isNotNull);
        expect(g.refuseRoot(r'c:\program files\Office'), isNotNull);
        expect(g.canMove(r'C:\Users\a\AppData\Roaming\Word\x.dot'), false);
        expect(g.canMove(r'C:\Users\a\Documents\x.pdf'), true);
        expect(g.canMove(r'D:\Ders\x.pdf'), true);
      });
    }
  });

  group('geri getirme kutusu', () {
    test('taşınan dosya aynen geri gelir, var olanın üstüne yazılmaz', () {
      final f = put('Documents/a.txt', size: 50000, fill: 7);
      final s = f.statSync();
      final box = RestoreBox(places);
      expect(box.moveIn([FoundFile(f.path, s.size, s.modified)]).moved, 1);
      expect(f.existsSync(), false);
      put('Documents/a.txt', size: 10, fill: 9);
      final again = RestoreBox(places); // program yeniden açıldı
      expect(again.items.single.original, f.path);
      final to = again.restore(again.items.single)!;
      expect(p.basename(to), 'a (geri getirilen).txt');
      expect(File(to).readAsBytesSync(), List.filled(50000, 7));
      expect(f.lengthSync(), 10);
      expect(RestoreBox(places).items, isEmpty);
    });

    test('taramadan sonra değişen dosya taşınmaz', () {
      final f = put('Documents/a.txt');
      final s = f.statSync();
      f.writeAsStringSync('yeni hali');
      final r = RestoreBox(places).moveIn([FoundFile(f.path, s.size, s.modified)]);
      expect(r.moved, 0);
      expect(f.readAsStringSync(), 'yeni hali');
    });

    test('bütün kopyalar seçilse de ya da saklanan silinse de son kopya gitmez', () {
      final a = put('Documents/a.pdf', size: 40000), b = put('Downloads/a.pdf', size: 40000);
      final sets = FileScanner(places).scan(places.personal.values.toList()).duplicates;
      final box = RestoreBox(places);
      expect(box.moveDuplicates(sets, {a.path, b.path}).moved, 0);
      a.deleteSync();
      expect(box.moveDuplicates(sets, {b.path}).moved, 0);
      expect(b.existsSync(), true);
    });

    test('süresi dolan kalıcı silinir, yenisi kalır', () {
      final f = put('Documents/a.txt');
      final s = f.statSync();
      final box = RestoreBox(places)..moveIn([FoundFile(f.path, s.size, s.modified)]);
      expect(box.purgeOlderThan(const Duration(days: 30)).count, 0);
      expect(box.purgeOlderThan(const Duration(days: -1)).count, 1);
      expect(box.items, isEmpty);
    });
  });

  test('geçmiş ve ayarlar saklanır; yalnız gerçekten yer açan işler toplanır', () {
    final s = Store(places.appData);
    s.prefs.org = 'Örnek Okul';
    s.savePrefs();
    s.add(HistoryItem(DateTime.now(), 'temizlik', 'Chrome', 100, 1));
    s.add(HistoryItem(DateTime.now(), 'kutuya', 'Dosya', 900, 1));
    final t = Store(places.appData);
    expect(t.prefs.org, 'Örnek Okul');
    expect(t.freedSince(DateTime(2000)), 100);
  });

  test('Windows işlevleri gerçek bilgisayarda yanıt verir', () async {
    final d = await Native.disks();
    expect(d, isNotEmpty);
    expect(d.first.total, greaterThan(d.first.free));
    expect(Native.recycleBin().count, greaterThanOrEqualTo(0));
    expect(Native.cloudOnly(Platform.resolvedExecutable), isFalse);
    expect(await Native.running(), contains('explorer.exe'));
  }, skip: !win);
}
