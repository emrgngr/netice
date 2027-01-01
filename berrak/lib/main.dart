import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'ads/ads.dart';
import 'core/app_info.dart';
import 'core/app_state.dart';
import 'core/history.dart';
import 'core/places.dart';
import 'core/schedule.dart';
import 'ui/desktop/shell.dart';
import 'ui/phone/phone_home.dart';
import 'ui/splash.dart';
import 'ui/splash_melody.dart';
import 'ui/theme.dart';

Future<void> main([List<String> args = const []]) async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = p.join((await getApplicationSupportDirectory()).path, 'berrak');
  if (Platform.isAndroid || Platform.isIOS) {
    final store = Store(dir);
    final home = Splash(
        enabled: store.prefs.splash,
        melody: store.prefs.melody ? SplashMelody() : null,
        onDone: () => AdService.instance.start(dir),
        child: PhoneHome(store: store));
    runApp(ListenableBuilder(
        listenable: themeChanged, builder: (_, _) => BerrakApp(prefs: store.prefs, home: home)));
    return;
  }
  final s = AppState(Places.system(dir));
  // Disk bilgisi hemen, kutu bakımı açılış animasyonundan sonra.
  // Zamanlanmış bakım: animasyon ve melodi olmadan açılır, hemen bakar, hiçbir şeyi silmez.
  final planned = args.contains(Schedule.flag);
  final home = Splash(enabled: s.prefs.splash && !planned, melody: s.prefs.melody && !planned ? SplashMelody() : null, onDone: () {
    s.start();
    if (planned) s.checkup();
    AdService.instance.start(dir);
  }, child: DesktopShell(state: s));
  runApp(ListenableBuilder(listenable: s, builder: (_, _) => BerrakApp(prefs: s.prefs, home: home)));
  await s.refreshDisks();
}

class BerrakApp extends StatelessWidget {
  final Prefs prefs;
  final Widget home;
  const BerrakApp({super.key, required this.prefs, required this.home});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: appName, debugShowCheckedModeBanner: false,
        theme: theme(C.day), darkTheme: theme(C.night),
        themeMode: switch (prefs.theme) { 'gunduz' => ThemeMode.light, 'gece' => ThemeMode.dark, _ => ThemeMode.system },
        home: home,
      );
}
