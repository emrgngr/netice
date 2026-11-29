// Güncelleme duyurusu önizlemesi: flutter test tool/guncelleme_preview_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/core/updates.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/theme.dart';
import 'package:netice/ui/update_ui.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('güncelleme ekranları', (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore()
      ..onboardingDone = true
      ..loaded = true
      ..ratePrompted = true;
    store.seedDemo();
    store.lastSeenVersion = '99.0.0'; // önizlemede yenilik penceresi kendiliğinden açılmasın
    store.promptedUpdate = '1.0.4'; // bilgi penceresi ayrı görüntüde
    UpdateService.instance.debugSetLatest('1.0.4', notes: {
      '1.0.4': const [
        ReleaseItem('Yeni sürüm çıkınca uygulama kendiliğinden haber verir; Android\'de güncelleme uygulamanın içinden yapılır.'),
        ReleaseItem('Optik form okuma daha hızlı.'),
        ReleaseItem('Karne PDF\'inde yeni tema seçenekleri.'),
        ReleaseItem('Küçük düzeltmeler ve hız iyileştirmeleri.'),
      ],
    });
    Widget app(Widget home, {bool dark = false}) => StoreScope(
        store: store,
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: home));
    await shot(tester, app(const HomeScreen()), const Size(390, 900), 'guncelleme_1_telefon_kart');
    await shot(tester, app(const HomeScreen(), dark: true), const Size(390, 900), 'guncelleme_2_telefon_kart_gece');
    await shot(tester, app(const HomeScreen()), const Size(1280, 800), 'guncelleme_3_masaustu_kart');
    for (final dark in [false, true]) {
      await shot(tester, app(const HomeScreen(), dark: dark), const Size(390, 900),
          dark ? 'guncelleme_5_bilgi_penceresi_gece' : 'guncelleme_4_bilgi_penceresi', then: () async {
        store.promptedUpdate = null;
        maybeShowUpdatePrompt(tester.element(find.byType(HomeScreen)), store);
      });
    }
    await shot(
        tester,
        app(Scaffold(
          backgroundColor: Colors.black54,
          body: Center(
            child: WhatsNewDialog(version: '1.0.3', items: [for (final n in releaseNotes()) ...n.items]),
          ),
        )),
        const Size(390, 760),
        'guncelleme_6_yenilikler');
    UpdateService.instance.debugSetLatest(null, notes: const {});
  });
}
