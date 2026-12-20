// Gece/gündüz "Sistem" seçeneği: uygulama cihazın açık/koyu ayarını izler,
// ayar uygulama açıkken değişince de hemen geçer; Gündüz/Gece elle seçilince
// cihaz ayarı yok sayılır; seçim yeniden açılışta korunur. "Otomatik" saate
// göre çalışır (bkz. day_night_test.dart).
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';

void main() {
  late AppStore store;
  late Directory dir;

  Future<void> pumpApp(WidgetTester t, String mode, Brightness device) async {
    dir = Directory.systemTemp.createTempSync('tema');
    store = AppStore();
    await t.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.themeMode = mode;
    t.platformDispatcher.platformBrightnessTestValue = device;
    addTearDown(t.platformDispatcher.clearPlatformBrightnessTestValue);
    t.view.physicalSize = const Size(400, 860);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(NeticeApp(store: store, splash: false));
    await t.pumpAndSettle();
  }

  Brightness shown(WidgetTester t) => Theme.of(t.element(find.byType(Scaffold).first)).brightness;

  testWidgets('Sistem: cihaz koyuysa gece, açıksa gündüz; açıkken değişince hemen geçer', (t) async {
    await pumpApp(t, 'system', Brightness.dark);
    expect(shown(t), Brightness.dark);
    t.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await t.pumpAndSettle();
    expect(shown(t), Brightness.light);
    t.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await t.pumpAndSettle();
    expect(shown(t), Brightness.dark);
  });

  testWidgets('Ana sayfa: üst menü şeridi koyu, simgeler her temada açık', (t) async {
    await pumpApp(t, 'light', Brightness.light);
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light, reason: 'koyu üst şeritte açık simge');
  });

  testWidgets('Sistem: üst çubuk simgeleri temaya uyar', (t) async {
    await pumpApp(t, 'system', Brightness.dark);
    // Ana sayfanın üstü her temada koyu şerit; temaya uyma iç sayfada denetlenir.
    Navigator.of(t.element(find.byType(Scaffold).first))
        .push(MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: AppBar(title: const Text('İç sayfa')))));
    await t.pumpAndSettle();
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light, reason: 'koyu zeminde açık simge');
    t.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await t.pumpAndSettle();
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.dark, reason: 'açık zeminde koyu simge');
  });

  testWidgets('Gündüz ve Gece seçilince cihaz ayarı yok sayılır', (t) async {
    await pumpApp(t, 'light', Brightness.dark);
    expect(shown(t), Brightness.light);
    store.setThemeMode('dark');
    await t.pumpAndSettle();
    t.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await t.pumpAndSettle();
    expect(shown(t), Brightness.dark);
    store.setThemeMode('system');
    await t.pumpAndSettle();
    expect(shown(t), Brightness.light);
  });

  test('Sistem seçimi yeniden açılışta korunur', () async {
    final d = Directory.systemTemp.createTempSync('tema_kayit');
    final a = AppStore();
    await a.load(dir: d);
    a.themeMode = 'dark';
    a.setThemeMode('system');
    await a.save();
    final b = AppStore();
    await b.load(dir: d);
    expect(b.themeMode, 'system');
  });

  test('Eski sürümün "Otomatik" (system) seçimi saate göre Otomatik olur', () async {
    final d = Directory.systemTemp.createTempSync('tema_eski');
    final a = AppStore();
    await a.load(dir: d);
    a.setThemeMode('system');
    a.setDayNightHours(dayStart: 8, nightStart: 20);
    await a.save();
    final f = File('${d.path}/netice_data.json');
    // Eski kayıt: sürüm işareti yok.
    final txt = f.readAsStringSync();
    expect(txt.contains('"themeV":2,'), isTrue);
    f.writeAsStringSync(txt.replaceAll('"themeV":2,', ''));
    final b = AppStore();
    await b.load(dir: d);
    expect(b.themeMode, 'auto');
    expect(b.dayStartHour, 8);
    expect(b.nightStartHour, 20);
    final c = AppStore();
    expect(c.themeMode, 'auto', reason: 'yeni kurulumda varsayılan Otomatik');
  });
}
