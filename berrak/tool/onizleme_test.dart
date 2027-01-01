// Ekran önizlemeleri (örnek verilerle):
//   flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/berrak
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:berrak/core/app_state.dart';
import 'package:berrak/core/cookies.dart';
import 'package:berrak/core/files.dart';
import 'package:berrak/core/history.dart';
import 'package:berrak/core/junk.dart';
import 'package:berrak/core/native.dart';
import 'package:berrak/core/phone_library.dart';
import 'package:berrak/core/places.dart';
import 'package:berrak/core/restore_box.dart';
import 'package:berrak/core/system_tools.dart';
import 'package:berrak/main.dart';
import 'package:berrak/ui/desktop/shell.dart';
import 'package:berrak/ui/phone/phone_home.dart';
import 'package:berrak/ui/phone/phone_swipe.dart';
import 'package:berrak/ui/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

const out = String.fromEnvironment('CIKTI', defaultValue: '/tmp/berrak');
const mb = 1 << 20;
final key = GlobalKey();

Future<void> fonts() async {
  final f = FontLoader('PlusJakartaSans');
  for (final e in Directory('assets/fonts').listSync()) {
    f.addFont(File(e.path).readAsBytes().then((b) => ByteData.sublistView(b)));
  }
  await f.load();
  final root = p.dirname(p.dirname(p.dirname(p.dirname(p.dirname(Platform.resolvedExecutable)))));
  for (final d in [root, '/home/user/flutter/bin/cache/artifacts', '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts']) {
    final m = File(p.join(d, 'material_fonts', 'MaterialIcons-Regular.otf'));
    if (m.existsSync()) {
      await (FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(m.readAsBytesSync())))).load();
      break;
    }
  }
}

Uint8List scene(int seed, int shift) {
  final r = Random(seed);
  final hue = r.nextDouble(), i = img.Image(width: 240, height: 240);
  final a = r.nextDouble() * 6, sunX = 40 + r.nextInt(150) + shift;
  for (final q in i) {
    final hill = 150 + 26 * sin((q.x + shift) / 38 + a), hill2 = 186 + 16 * sin((q.x + shift) / 25 + a * 2);
    final sun = pow(q.x - sunX, 2) + pow(q.y - 62, 2) < 520;
    final (h, s, l) = q.y > hill2
        ? (hue * .2 + .28, .45, .26)
        : q.y > hill
            ? (hue * .2 + .33, .4, .4)
            : sun
                ? (.13, .9, .8)
                : (.52 + hue * .5, .55, .55 + q.y / 520);
    final c = HSLColor.fromAHSL(1, h % 1 * 360, s, l.clamp(0, 1).toDouble()).toColor();
    q.setRgb(c.r * 255, c.g * 255, c.b * 255);
  }
  return img.encodeJpg(i);
}

class FakeLibrary implements PhoneLibrary {
  final Access access;
  FakeLibrary([this.access = Access.full]);
  static final _pics = <String, Uint8List>{};
  @override
  bool get recoverable => true;
  Shot shot(String id, int seed, int shift, double size, DateTime at, [int sec = 0]) {
    final d = _pics[id] ??= scene(seed, shift);
    return Shot(id, at, (size * mb).round(), 4000, 3000, (_) => SynchronousFuture2(d), seconds: sec);
  }

  @override
  Future<DiskInfo?> disk() async => const DiskInfo('', 128 << 30, 11 << 30);
  @override
  Future<Access> ask() async => access;
  @override
  Future<void> openSettings() async {}
  @override
  Future<void> openStorage() async {}
  @override
  Future<List<Doc>> pickDocs() async => [
        Doc('b1', 'Yıllık plan 2026.docx', 3 * mb, at: DateTime(2026, 9, 4)),
        Doc('b2', 'Matematik soru bankası (tarama).pdf', 412 * mb, at: DateTime(2026, 3, 18)),
        Doc('b3', 'Eski telefon yedeği.zip', 1870 * mb, at: DateTime(2025, 6, 2)),
        Doc('b4', 'Veli toplantısı ses kaydı.m4a', 96 * mb, at: DateTime(2026, 11, 12)),
        Doc('b5', 'Sunum Atatürk Haftası son düzeltilmiş hali.pptx', 148 * mb, at: DateTime(2026, 11, 9)),
        Doc('b6', 'Not çizelgesi.xlsx', mb ~/ 2, at: DateTime(2026, 12, 20)),
        Doc('b7', 'Paylaşılan belge.pdf', 21 * mb, canDelete: false),
      ];
  @override
  Future<List<String>> removeDocs(List<String> ids) async => ids.where((i) => i != 'b6').toList();
  @override
  Future<List<String>> remove(List<String> ids) async => ids;
  @override
  Future<PhoneScan> scan(progress, stopped) async => PhoneScan(4218, [
        for (var g = 0; g < 14; g++)
          [for (var k = 0; k < 2 + g * 2 % 5; k++) shot('g$g-$k', g, k * 5, 3.4 + g * .3 + k * .2, DateTime(2026, 12 - g ~/ 2, 27 - g))]
      ], [for (var k = 0; k < 46; k++) shot('e$k', 40 + k, 0, .8 + k % 5 * .4, DateTime(2025, 1 + k ~/ 5, 1 + k % 28))],
          [for (var k = 0; k < 17; k++) shot('v$k', 90 + k, 0, 1240 / (k + 1) + 30, DateTime(2026, 8, 20 - k), 610 ~/ (k + 1) + 12)],
          photoBytes: 17 << 30, videoBytes: 38 << 30,
          same: [for (var g = 0; g < 6; g++) [for (var k = 0; k < 2 + g % 2; k++) shot('s$g-$k', 20 + g, 0, 4.1 + g * .2, DateTime(2026, 6, 2 + g * 3 + k))]],
          blurry: [for (var k = 0; k < 9; k++) shot('b$k', 60 + k, 0, 2.2 + k * .1, DateTime(2026, 4, 1 + k * 2))],
          records: [for (var k = 0; k < 4; k++) shot('r$k', 120 + k, 0, 310 / (k + 1), DateTime(2026, 2, 3 + k), 90 + k * 30)],
          chat: [for (var k = 0; k < 230; k++) shot('w$k', k % 30, 0, 88 / (k + 1) + .4, DateTime(2026, 10, 1).subtract(Duration(days: k)), k % 7 == 0 ? 25 : 0)],
          all: [for (var k = 0; k < 160; k++) shot('a$k', k, 0, 3.1 + k % 9, DateTime(2026, 12, 29).subtract(Duration(days: k)), k % 11 == 10 ? 34 : 0),
            for (var k = 0; k < 5; k++) shot('z$k', 130 + k, 0, 980 / (k + 1) + 60, DateTime(2026, 7, 19 - k), 520 ~/ (k + 1) + 20)]);
  @override
  Future<PhoneApps> apps() async {
    final now = DateTime.now();
    return PhoneApps([
      for (final (i, (n, m, d)) in const [
        ('Araba Yarışı', 3480, 214), ('Video Düzenleyici', 1920, 41), ('Harita', 910, 0), ('Müzik', 770, 1),
        ('Eski Banka Uygulaması', 420, 390), ('Yemek Tarifleri', 260, 97), ('El Feneri', 38, 510)].indexed)
        PhoneApp('app$i', n, m * mb, DateTime(2025), used: now.subtract(Duration(days: d)))
    ], true);
  }

  @override
  Future<bool> uninstall(String id) async => true;
  @override
  Future<void> appDetails(String id) async {}
  @override
  Future<void> openUsageAccess() async {}
  @override
  Future<int> shrink(Shot s, ShrinkTo to, void Function(double) progress) async => to.estimate(s.seconds);
  @override
  Future<void> stopShrink() async {}
  @override
  Future<PhoneStatus?> status() async => const PhoneStatus('Örnek Telefon', 'Android 16', Duration(days: 12, hours: 5),
      battery: 64, heat: 31.4, ram: 8 << 30, ramFree: 3 << 30);
}

/// Küçük resim ilk karede görünsün.
class SynchronousFuture2<T> implements Future<T> {
  final T v;
  SynchronousFuture2(this.v);
  @override
  Future<R> then<R>(dynamic Function(T) onValue, {Function? onError}) {
    final r = onValue(v);
    return r is Future<R> ? r : Future<R>.value(r as R);
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeTools implements SystemTools {
  @override
  Future<List<StartupItem>> startup() async => const [
        StartupItem('Bulut Yedek', 'x', 'Run', publisher: 'Bulut Yedek Eşitleme · Örnek Yazılım'),
        StartupItem('Müzik Çalar', 'x', 'Run', publisher: 'Örnek Müzik'),
        StartupItem('Oyun Merkezi', 'x', 'Run', publisher: 'Örnek Oyun', on: false),
        StartupItem('Sohbet', 'x', 'Run', publisher: 'Örnek İletişim'),
        StartupItem('Ses Sürücüsü', 'x', 'Run', publisher: 'Ses Denetim Masası · Örnek Donanım', locked: true),
        StartupItem('Yazıcı İzleyici', 'x', 'StartupFolder'),
      ];
  @override
  Future<bool> setStartup(StartupItem i, bool on) async => true;
  @override
  Future<List<Program>> programs() async => [
        for (final (n, b, m, d) in const [
          ('Video Stüdyosu', 'Örnek Medya', 6240, 210), ('Üç Boyutlu Çizim', 'Örnek Tasarım', 4810, 480), ('Ofis Programı', 'Örnek Yazılım', 3120, 700),
          ('Oyun Merkezi', 'Örnek Oyun', 1870, 95), ('Ekran Kaydedici', 'Örnek Medya', 412, 40), ('Tarayıcı', 'Örnek Ağ', 388, 12),
          ('PDF Okuyucu', 'Örnek Belge', 204, 320), ('Eski Yazıcı Sürücüsü', 'Örnek Donanım', 0, 1200)])
          Program(n, 'x', publisher: b, size: m * mb, installed: DateTime(2026, 12, 31).subtract(Duration(days: d)))
      ];
  @override
  Future<bool> uninstall(Program x) async => true;
  @override
  Future<PcStatus?> status() async => const PcStatus('Windows 11 Pro', 'Örnek İşlemci, 8 çekirdek', 16 << 30, 5 << 30, Duration(days: 9, hours: 3), battery: 82, top: [
        Proc('Tarayıcı', 2900 * mb), Proc('Video Stüdyosu', 1480 * mb), Proc('Ofis Programı', 640 * mb), Proc('Sohbet', 410 * mb),
        Proc('Bulut Yedek', 220 * mb), Proc('Müzik Çalar', 190 * mb),
      ]);
}

Folder _folder(String path, int m, [List<Folder> sub = const [], int own = 0]) => Folder(path, m * mb, m * 3, own * mb, sub);

AppState desktop() {
  final root = Directory.systemTemp.createTempSync('berrak_onizleme');
  final local = p.join(root.path, 'AppData', 'Local');
  for (final d in ['Downloads', 'Desktop', 'Documents', 'Pictures', 'Videos', 'Music']) {
    Directory(p.join(root.path, d)).createSync();
  }
  final s = AppState(Places(
      home: root.path, local: local, temp: p.join(local, 'Temp'),
      appData: p.join(root.path, 'AppData', 'Roaming', 'berrak'), windows: true), tools: FakeTools());
  final h = root.path;
  s.map = _folder(h, 214000, [
    _folder('$h/Videolar', 82000, [_folder('$h/Videolar/Mezuniyet', 41000), _folder('$h/Videolar/Dersler', 30000)], 11000), _folder('$h/AppData', 46000), _folder('$h/İndirilenler', 31000), _folder('$h/Resimler', 22000),
    _folder('$h/Belgeler', 14500), _folder('$h/Masaüstü', 8200), _folder('$h/Müzik', 4100), _folder('$h/Oyunlar', 2600), _folder('$h/Projeler', 1500), _folder('$h/.yedek', 600),
  ], 900);
  s.checked = DateTime(2026, 12, 31);
  FakeTools()
    ..startup().then((v) => s.startup = v)
    ..programs().then((v) => s.programs = v)
    ..status().then((v) => s.status = v);
  s.prefs
    ..org = 'Örnek Anadolu Lisesi'
    ..device = 'Bilgisayar Laboratuvarı 07'
    ..person = 'Bilişim Birimi';
  final now = DateTime.now();
  FoundFile f(String n, double m, int days, [String dir = 'İndirilenler']) =>
      FoundFile('C:\\Kullanıcılar\\Okul\\$dir/$n', (m * mb).round(), now.subtract(Duration(days: days)));
  final sizes = {'temp': 2140, 'chrome': 1380, 'edge': 612, 'firefox': 240, 'errors': 96, 'graphics': 310};
  s
    ..disks = const [DiskInfo('C:\\', 476 << 30, 58 << 30), DiskInfo('D:\\', 931 << 30, 604 << 30)]
    ..junk = [
      for (final k in Junk(s.places).kinds())
        if (sizes[k.id] != null) JunkResult(k, sizes[k.id]! * mb, sizes[k.id]! * 7, k.id == 'edge'),
      JunkResult(Junk(s.places).kinds().last, 860 * mb, 143, false),
    ]
    ..files = FileScan(48210, 312, [
      f('Mezuniyet töreni 2025.mp4', 3420, 210, 'Videolar'), f('Windows kurulum.iso', 5120, 400),
      f('Deneme sınavı kayıtları.zip', 1210, 150), f('Tanıtım filmi ham.mov', 980, 95, 'Masaüstü'),
      f('Arşiv 2024.rar', 640, 330, 'Belgeler'), f('Ders kaydı 12.mp4', 410, 60, 'Videolar'),
    ], [
      f('kurulum_yazici.exe', 182, 420), f('Yıllık plan taslağı.docx', 2.1, 260), f('ornek_sorular.pdf', 14.6, 190),
      f('fotoğraflar.zip', 720, 300), f('sunum_eski.pptx', 38, 140),
    ], [
      DuplicateSet([f('Tören fotoğrafı.jpg', 8.2, 90, 'Resimler'), f('Tören fotoğrafı (1).jpg', 8.2, 80), f('Tören fotoğrafı - Kopya.jpg', 8.2, 70, 'Masaüstü')]),
      DuplicateSet([f('Ders notları.pdf', 46, 120, 'Belgeler'), f('Ders notları (2).pdf', 46, 100)]),
      DuplicateSet([f('Tanıtım.mp4', 512, 200, 'Videolar'), f('Tanıtım.mp4', 512, 190, 'Masaüstü')]),
    ], [for (var i = 0; i < 23; i++) 'C:\\Kullanıcılar\\Okul\\Belgeler\\Boş klasör $i'], [
      JunkDoc(f('ofis_kurulum.exe', 1480, 210), 'kurulum'), JunkDoc(f('Ders materyalleri.zip', 860, 120), 'arsiv'),
      JunkDoc(f('film_arsivi.mp4.crdownload', 312, 44), 'yarim'), JunkDoc(f('kurulum_yazici.exe', 182, 420), 'kurulum'),
      JunkDoc(f('~\$Yıllık plan.docx', .1, 90, 'Belgeler'), 'gecici'), JunkDoc(f('Yeni Metin Belgesi.txt', 0, 300, 'Masaüstü'), 'bos'),
    ])
    ..cookies = CookieScan([
      for (final (n, k, t, b) in const [
        ('okul.example', 42, false, {'Chrome', 'Edge'}), ('reklam-agi.example', 38, true, {'Chrome'}), ('haber.example', 31, false, {'Chrome'}),
        ('olcum.example', 27, true, {'Chrome', 'Firefox'}), ('banka.example', 19, false, {'Edge'}), ('alisveris.example', 17, false, {'Chrome', 'Firefox'}),
        ('izleyici.example', 14, true, {'Chrome'}), ('eposta.example', 12, false, {'Chrome'}), ('video.example', 9, false, {'Firefox'})])
        CookieSite(n, k, b, t)
    ], open: {'Brave'});
  s.junkSelected.addAll(['temp', 'chrome', 'firefox', 'errors']);
  final put = <FoundFile>[];
  for (final (n, m) in [('Eski kayıt.mp4', 740), ('kurulum.exe', 212), ('Rapor kopyası.docx', 3), ('Fotoğraf (1).jpg', 7)]) {
    final x = File(p.join(root.path, 'Downloads', n))..createSync(recursive: true);
    x.openSync(mode: FileMode.write)
      ..truncateSync(m * mb)
      ..closeSync();
    put.add(FoundFile(x.path, m * mb, x.lastModifiedSync()));
  }
  s.box.moveIn(put);
  final b = [...s.box.items];
  s.box.items
    ..clear()
    ..addAll([
      for (final (i, x) in b.indexed)
        BoxItem(x.id, 'C:\\Kullanıcılar\\Okul\\İndirilenler/${x.name}', x.stored, x.size, now.subtract(Duration(days: i * 6 + 1)))
    ]);
  for (final (d, k, t, m, n) in [
    (20, 'temizlik', 'Geçici dosyalar', 1730, 5120), (9, 'kutuya', 'Aynı dosyalar', 962, 14),
    (6, 'temizlik', 'Chrome önbelleği', 904, 7210), (3, 'bosalt', 'Kutudan kalıcı silinenler', 2210, 31), (1, 'klasor', 'Boş klasörler', 0, 12),
  ]) {
    s.store.add(HistoryItem(now.subtract(Duration(days: d)), k, t, m * mb, n, k == 'temizlik' ? 6 : 0));
  }
  return s;
}

Future<void> shoot(WidgetTester t, String name) async {
  // Testlerde gölgeler gri çizgi olarak çizilir; görüntüde gerçeği görünsün.
  debugDisableShadows = false;
  for (final r in t.allRenderObjects) {
    r.markNeedsPaint();
  }
  await t.runAsync(() async {
    for (final e in t.elementList(find.byType(Image))) {
      await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
    }
  });
  await t.pump(const Duration(milliseconds: 1200));
  await t.pump(const Duration(milliseconds: 600));
  await t.runAsync(() async {
    final i = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage(pixelRatio: 2);
    final b = await i.toByteData(format: ui.ImageByteFormat.png);
    File('$out/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(b!.buffer.asUint8List());
  });
  debugDisableShadows = true;
}

Future<void> show(WidgetTester t, Size size, Prefs prefs, Widget home) async {
  t.view
    ..physicalSize = size * 2
    ..devicePixelRatio = 2;
  addTearDown(t.view.reset);
  await t.pumpWidget(RepaintBoundary(key: key, child: BerrakApp(key: UniqueKey(), prefs: prefs, home: home)));
  await t.pump();
}

/// Telefon ana sayfası tembel çizilir; kart görününceye dek kaydırılır.
Future<void> reach(WidgetTester t, String text) async {
  final s = t.state<ScrollableState>(find.byType(Scrollable).first).position;
  for (var y = 0.0; ; y += 250) {
    s.jumpTo(y.clamp(0, s.maxScrollExtent));
    await t.pump();
    if (find.text(text).hitTestable().evaluate().isNotEmpty || y > s.maxScrollExtent) return;
  }
}

void main() {
  setUpAll(fonts);

  const names = ['ana', 'onbellek', 'cerez', 'dosyalar', 'harita', 'programlar', 'baslangic', 'durum', 'kutu', 'rapor', 'ayarlar'];
  for (final (mode, size) in [('gunduz', const Size(1360, 860)), ('gece', const Size(1360, 860)), ('gunduz', const Size(660, 520))]) {
    for (var i = 0; i < names.length; i++) {
      final n = 'pc_${names[i]}_$mode${size.width < 1000 ? '_dar' : ''}';
      testWidgets(n, (t) async {
        final s = desktop();
        s.prefs.theme = mode;
        await show(t, size, s.prefs, DesktopShell(state: s, initial: i));
        await shoot(t, n);
        if (i == 0) {
          await reach(t, 'Yer açma önerileri');
          await shoot(t, '${n}_oneri');
        }
        if (i == 2) {
          await t.tap(find.text('İzleyicileri seç'));
          await t.pump(const Duration(milliseconds: 400));
          await shoot(t, '${n}_secili');
        }
        if (i == 3) {
          for (final tab in ['Aynı dosyalar', 'Çöp belgeler', 'Boş klasörler']) {
            final f = find.textContaining(tab);
            if (f.evaluate().isEmpty) continue;
            await t.tap(f.first);
            await t.pump(const Duration(milliseconds: 400));
            await shoot(t, '${n}_${const {'Boş': 'bos', 'Çöp': 'cop'}[tab.split(' ').first] ?? 'ayni'}');
          }
        }
      });
    }
  }

  for (final mode in ['gunduz', 'gece']) {
    for (final w in [360.0, 412.0]) {
      testWidgets('tel_$mode$w', (t) async {
        final d = Directory.systemTemp.createTempSync('berrak_tel');
        final store = Store(d.path)..prefs.theme = mode;
        final n = 'tel_${mode}_${w.round()}';
        await show(t, Size(w, 860), store.prefs, PhoneHome(store: store, library: FakeLibrary()));
        await shoot(t, '${n}_1ilk');
        await t.tap(find.byType(GoldButton));
        await t.pump();
        await t.pump();
        await shoot(t, '${n}_2sonuc');
        for (final (x, title) in [('3benzer', 'Benzer fotoğraflar'), ('4video', 'Büyük videolar')]) {
          await reach(t, title);
          await t.tap(find.text(title));
          await t.pump();
          await t.pump(const Duration(seconds: 1));
          if (x == '3benzer') {
            await t.tap(find.text('Öneriler dışındakileri seç'));
          } else {
            await t.tap(find.text('Hepsi'));
          }
          await t.pump();
          await shoot(t, '${n}_$x');
          if (x == '3benzer') {
            await t.tap(find.text('Sil'));
            await t.pump();
            await t.pump(const Duration(seconds: 1));
            expect(find.text('0 grup'), findsOneWidget);
          }
          await t.tap(find.byTooltip('Geri'));
          await t.pump();
          await t.pump(const Duration(seconds: 6));
          await t.pump(const Duration(seconds: 1));
        }
        expect(store.history.single.count, greaterThan(20));
        await reach(t, 'Kaydırarak ayıkla');
        await t.tap(find.text('Kaydırarak ayıkla'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}_8kaydir');
        await t.tap(find.text('Aralık 2026'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        for (final x in ['Silinsin', 'Kalsın', 'Silinsin']) {
          await t.tap(find.bySemanticsLabel(x).last);
          await t.pump();
          await t.pump(const Duration(milliseconds: 400));
          await t.pump();
        }
        final g = await t.startGesture(t.getCenter(find.byType(SwipeDeck)));
        await g.moveBy(const Offset(-30, 0));
        await g.moveBy(const Offset(-80, 10));
        await t.pump();
        await shoot(t, '${n}_9deste');
        await g.up();
        await t.pump();
        await t.pump(const Duration(milliseconds: 400));
        await t.pump();
        await t.tap(find.textContaining('Bitir'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}_9silinecek');
        await t.tap(find.text('Sil'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await t.tap(find.byTooltip('Geri').last);
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await t.tap(find.byTooltip('Geri').last);
        await t.pump();
        await t.pump(const Duration(seconds: 6));
        await t.pump(const Duration(seconds: 1));
        for (final (x, title) in [('a_uygulama', 'Uygulamalar'), ('b_durum', 'Telefon durumu'), ('c_gecmis', 'Geçmiş'), ('d_bulanik', 'Bulanık fotoğraflar'), ('e_ayni', 'Aynı fotoğraflar')]) {
          await reach(t, title);
          await t.tap(find.text(title));
          await t.pump();
          await t.pump(const Duration(seconds: 1));
          if (x == 'a_uygulama') await t.tap(find.text('El Feneri'));
          await shoot(t, '$n$x');
          await t.tap(find.byTooltip('Geri').last);
          await t.pump();
          await t.pump(const Duration(seconds: 1));
        }
        await reach(t, 'Yer açma önerileri');
        await shoot(t, '${n}f_oneri');
        await reach(t, 'Bir daha dolmasın');
        await t.tap(find.text('Bir daha dolmasın'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}g_rehber');
        await t.tap(find.byTooltip('Geri').last);
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await reach(t, 'Videoları küçült');
        await t.tap(find.text('Videoları küçült'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await t.tap(find.text('Hepsi'));
        await t.pump();
        await shoot(t, '${n}h_kucult');
        await t.tap(find.text('Küçült'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}i_kucultuldu');
        await t.tap(find.text('Eskilerini sil'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await t.tap(find.byTooltip('Geri').last);
        await t.pump();
        await t.pump(const Duration(seconds: 6));
        await t.pump(const Duration(seconds: 1));
        expect(store.history.where((h) => h.title == 'Küçültülen videolar').single.size, greaterThan(0));
        await reach(t, 'Belgeler');
        await t.tap(find.text('Belgeler'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}_5belge');
        await t.tap(find.text('Sil'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}_6belge_onay');
        await t.tap(find.text('Kalıcı sil'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        await shoot(t, '${n}_7belge_sonuc');
        await t.tap(find.byTooltip('Geri'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        expect(store.history.where((h) => h.title == 'Belgeler').single.count, 5);
      });
    }
  }
}
