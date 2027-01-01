import 'dart:io';
import 'dart:typed_data';

import 'package:berrak/core/app_state.dart';
import 'package:berrak/core/cookies.dart';
import 'package:berrak/core/files.dart';
import 'package:berrak/core/phone_library.dart';
import 'package:berrak/core/places.dart';
import 'package:berrak/core/schedule.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  late Places places;
  setUp(() {
    root = Directory(Directory.systemTemp.createTempSync('cerez_test_').resolveSymbolicLinksSync());
    final local = p.join(root.path, 'AppData', 'Local');
    places = Places(home: root.path, local: local, temp: p.join(local, 'Temp'),
        appData: p.join(root.path, 'AppData', 'Roaming', 'netice'), windows: true);
  });
  tearDown(() => root.deleteSync(recursive: true));

  File put(String rel, int size, int days) {
    final f = File(p.join(root.path, rel))..createSync(recursive: true);
    f.writeAsBytesSync(Uint8List(size));
    return f..setLastModifiedSync(DateTime.now().subtract(Duration(days: days)));
  }

  String db(String rel, String table, String host, List<String> hosts) {
    final f = p.join(root.path, rel);
    Directory(p.dirname(f)).createSync(recursive: true);
    final d = Sqlite(f, create: true)..run('CREATE TABLE $table ($host TEXT, value TEXT)');
    for (final h in hosts) {
      d.run("INSERT INTO $table VALUES (?, 'x')", h);
    }
    d.close();
    return f;
  }

  test('site adı: alt adresler birleşir, ülke uzantısı korunur', () {
    expect([for (final h in ['.www.ornek.com.tr', 'a.b.ornek.com', 'localhost', '192.168.1.1', '.ornek.co.uk', 'x.github.io']) Cookies.site(h)],
        ['ornek.com.tr', 'ornek.com', 'localhost', '192.168.1.1', 'ornek.co.uk', 'github.io']);
  });

  test('çerez: yalnız seçilen site silinir, açık tarayıcıya dokunulmaz', () {
    final chrome = db('AppData/Local/Google/Chrome/User Data/Default/Network/Cookies', 'cookies', 'host_key',
        ['.okul.com.tr', 'www.okul.com.tr', '.doubleclick.net', ".tuh'af.com"]);
    final fox = db('AppData/Roaming/Mozilla/Firefox/Profiles/a.default/cookies.sqlite', 'moz_cookies', 'host', ['.doubleclick.net', 'okul.com.tr']);
    final c = Cookies(places);
    final r = c.scan({});
    expect({for (final x in r.sites) x.name: x.count}, {'okul.com.tr': 3, 'doubleclick.net': 2, "tuh'af.com": 1});
    expect(r.trackers, 1);
    expect(r.sites.first.browsers, {'Chrome', 'Firefox'});

    final open = c.scan({'chrome.exe'});
    expect(open.open, {'Chrome'});
    expect(open.total, 2);
    expect(c.clean({'doubleclick.net'}, {'chrome.exe'}), 1); // yalnız Firefox
    expect(c.clean({'doubleclick.net', "tuh'af.com"}, {}), 2);
    expect([for (final x in c.scan({}).sites) (x.name, x.count)], [('okul.com.tr', 3)]);
    for (final f in [chrome, fox]) {
      expect(File(f).existsSync(), isTrue);
    }
  });

  test('bozuk çerez dosyası değişmez, sorun söylenir', () {
    final f = put('AppData/Local/Google/Chrome/User Data/Default/Network/Cookies', 5000, 1);
    final r = Cookies(places).scan({});
    expect(r.sites, isEmpty);
    expect(r.failed, {'Chrome'});
    expect(Cookies(places).clean({'a.com'}, {}), 0);
    expect(f.lengthSync(), 5000);
  });

  test('çöp belgeler: türü ve yaşı doğru olanlar bulunur', () {
    put('Downloads/kur.exe', 90, 30);
    put('Downloads/yeni.exe', 90, 1);
    put('Documents/arac.exe', 90, 30); // program parçası olabilir
    put('Downloads/film.mp4.crdownload', 90, 5);
    put('Downloads/inen.crdownload', 90, 0);
    put('Documents/~\$plan.docx', 90, 5);
    put('Documents/bos.docx', 0, 5);
    put('Documents/isaret', 0, 5);
    put('Documents/.gizli', 0, 5);
    put('Documents/ders.zip', 90, 30);
    put('Documents/ders/1.pdf', 90, 30);
    put('Documents/tek.zip', 90, 30);
    final s = FileScanner(places).scan([p.join(root.path, 'Downloads'), p.join(root.path, 'Documents')]);
    expect({for (final d in s.junkDocs) d.file.name: d.kind}, {
      'kur.exe': 'kurulum', 'film.mp4.crdownload': 'yarim', '~\$plan.docx': 'gecici', 'bos.docx': 'bos', 'ders.zip': 'arsiv',
    });
  });

  test('öneriler büyükten küçüğe; aynı dosya toplamda bir kez sayılır', () {
    final s = AppState(places);
    FoundFile f(String n, int mb) => FoundFile(p.join(root.path, n), mb << 20, DateTime(2026));
    final big = f('a.iso', 900);
    s.files = FileScan(3, 0, [big], [big, f('b.exe', 50)], [DuplicateSet([f('c', 200), f('d', 200)])], const [], [JunkDoc(f('b.exe', 50), 'kurulum')]);
    expect([for (final t in s.spaceTips) (t.id, t.size >> 20)], [('eski', 950), ('buyuk', 900), ('ayni', 200), ('cop', 50)]);
    expect(s.spaceTotal >> 20, 1150);
    expect(s.spaceTips.firstWhere((t) => t.id == 'cop').tab, 3);
  });

  test('küçültme: yalnız değen videolar, en çok kazandıran üstte', () {
    Shot v(String id, int mb, int sec) => Shot(id, DateTime(2026), mb << 20, 1920, 1080, (_) async => null, seconds: sec);
    final l = [v('kucuk', 10, 60), v('sıkı', 30, 90), v('orta', 120, 60), v('buyuk', 900, 300), v('foto', 50, 0)];
    expect([for (final s in ShrinkTo.hd.worth(l)) s.id], ['buyuk', 'orta']);
  });

  test('zamanlanmış bakım: dosyalar doğru yazılır', () {
    final x = Schedule.xml(r'C:\A & B\berrak.exe', 'hafta', DateTime(2027, 1, 5));
    expect(x, contains(r'<Command>C:\A &amp; B\berrak.exe</Command><Arguments>--bakim</Arguments>'));
    expect(x, contains('2027-01-05T12:00:00'));
    expect(Schedule.xml('a', 'ay', DateTime(2027)), contains('<Day>1</Day>'));
    expect(Schedule.plist('/A/berrak', 'ay'), contains('<key>Day</key><integer>1</integer>'));
  });

  test('zamanlanmış bakım: Windows görevi gerçekten kurulur ve kaldırılır', () async {
    const name = 'Netice Berrak Deneme';
    for (final e in ['hafta', 'ay']) {
      expect(await Schedule.set(e, exe: r'C:\Windows\System32\where.exe', name: name), isTrue);
    }
    expect((await Process.run('schtasks', ['/Query', '/TN', name])).exitCode, 0);
    expect(await Schedule.set('', name: name), isTrue);
    expect((await Process.run('schtasks', ['/Query', '/TN', name])).exitCode, isNot(0));
  }, skip: !Platform.isWindows);
}
