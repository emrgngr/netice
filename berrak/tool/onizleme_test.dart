// Ekran önizlemeleri (örnek verilerle):
//   flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/berrak
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:berrak/core/app_state.dart';
import 'package:berrak/core/files.dart';
import 'package:berrak/core/history.dart';
import 'package:berrak/core/junk.dart';
import 'package:berrak/core/native.dart';
import 'package:berrak/core/phone_library.dart';
import 'package:berrak/core/places.dart';
import 'package:berrak/core/restore_box.dart';
import 'package:berrak/main.dart';
import 'package:berrak/ui/desktop/shell.dart';
import 'package:berrak/ui/phone/phone_home.dart';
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
          [for (var k = 0; k < 17; k++) shot('v$k', 90 + k, 0, 1240 / (k + 1) + 30, DateTime(2026, 8, 20 - k), 610 ~/ (k + 1) + 12)]);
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

AppState desktop() {
  final root = Directory.systemTemp.createTempSync('berrak_onizleme');
  final local = p.join(root.path, 'AppData', 'Local');
  for (final d in ['Downloads', 'Desktop', 'Documents', 'Pictures', 'Videos', 'Music']) {
    Directory(p.join(root.path, d)).createSync();
  }
  final s = AppState(Places(
      home: root.path, local: local, temp: p.join(local, 'Temp'),
      appData: p.join(root.path, 'AppData', 'Roaming', 'berrak'), windows: true));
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
    ], [for (var i = 0; i < 23; i++) 'C:\\Kullanıcılar\\Okul\\Belgeler\\Boş klasör $i']);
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

void main() {
  setUpAll(fonts);

  const names = ['ana', 'onbellek', 'dosyalar', 'kutu', 'rapor', 'ayarlar'];
  for (final (mode, size) in [('gunduz', const Size(1360, 860)), ('gece', const Size(1360, 860)), ('gunduz', const Size(660, 520))]) {
    for (var i = 0; i < names.length; i++) {
      final n = 'pc_${names[i]}_$mode${size.width < 1000 ? '_dar' : ''}';
      testWidgets(n, (t) async {
        final s = desktop();
        s.prefs.theme = mode;
        await show(t, size, s.prefs, DesktopShell(state: s, initial: i));
        await shoot(t, n);
        if (i == 2) {
          for (final tab in ['Aynı dosyalar', 'Boş klasörler']) {
            final f = find.textContaining(tab);
            if (f.evaluate().isEmpty) continue;
            await t.tap(f.first);
            await t.pump(const Duration(milliseconds: 400));
            await shoot(t, '${n}_${tab.split(' ').first == 'Boş' ? 'bos' : 'ayni'}');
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
          await t.ensureVisible(find.text(title));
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
        await t.ensureVisible(find.text('Belgeler'));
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
