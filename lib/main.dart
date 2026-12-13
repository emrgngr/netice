import 'package:material_ui/material_ui.dart';

import 'core/net_proxy.dart';
import 'bank/bank_store.dart';
import 'core/ad_admin.dart';
import 'core/ads.dart';
import 'core/cloud.dart';
import 'core/font_downloads.dart';
import 'core/fonts.dart';
import 'core/pro.dart';
import 'core/store.dart';
import 'core/updates.dart';
import 'l10n/l10n.dart';
import 'ui/back_nav.dart';
import 'ui/day_night.dart';
import 'ui/home_screen.dart';
import 'ui/music_player_bar.dart';
import 'ui/splash_screen.dart';
import 'ui/system_bar_guard.dart';
import 'ui/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Windows'ta sistemin vekil sunucu ayarı ağ isteklerine uygulanır.
  SystemProxy.init();
  final store = AppStore();
  L10n.use(null);
  runApp(NeticeApp(store: store));
  store.load().then((_) async {
    store.applySavedLanguage();
    // Kütüphaneden indirilmiş yazı tipi seçildiyse uygulamaya yüklensin
    // (dosya yoksa internet varken yeniden indirilir).
    for (final k in {store.uiFont, store.school.fontFamily}) {
      final f = AppFont.of(k);
      if (f.online) FontDownloads.ensure(f);
    }
    ProService.instance.attach(store);
    // Ağır işler açılış animasyonu bitince başlar; animasyon sırasında ana
    // iş parçacığı boş kalsın, logo takılmadan oynasın.
    await SplashScreen.finished.timeout(const Duration(seconds: 6), onTimeout: () {});
    // Ana sayfaya geçiş (0,6 sn) akıcı olsun diye işler geçişten sonra ve
    // aralıklı başlar; hepsi aynı anda başlayınca ilk ana sayfa kareleri takılıyordu.
    // Reklamlar önce (ana sayfada hemen görünür; önce cihazdaki kopya okunur).
    AdService.instance.refresh();
    const gap = Duration(milliseconds: 250);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    BankStore.instance.load();
    await Future<void>.delayed(gap);
    AdAdmin.instance.load();
    await Future<void>.delayed(gap);
    CloudService.instance.attach(store);
    await Future<void>.delayed(gap);
    UpdateService.instance.check();
  });
}

class NeticeApp extends StatelessWidget {
  /// Açılış animasyonu yalnızca ilk açılışta oynar. Veri her değiştiğinde
  /// uygulama yeniden çizildiği için aynı açılış ekranı nesnesi saklanır;
  /// aksi hâlde ilk değişiklikte animasyon yarıda kesilip ana sayfa açılıyordu.
  static Widget? _splashScreen;

  final AppStore store;

  /// Açılış animasyonu gösterilsin mi (testlerde kapatılır).
  final bool splash;
  const NeticeApp({super.key, required this.store, this.splash = true});

  Widget _home() {
    if (!splash || SplashScreen.played) return const HomeScreen();
    return _splashScreen ??= const SplashScreen(next: HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return StoreScope(
      store: store,
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          // Geri tuşu (Android geri, masaüstünde Esc / Alt+Sol / fare geri düğmesi).
          final back = BackNav.of(L10n.code);
          // Ayarlar > Görünüm'de seçilen yazı tipi ve yazı boyutu.
          NTheme.family = AppFont.of(store.uiFont).family;
          final textScale = store.uiTextScale;
          // Otomatik görünüm saate bağlı: gündüz/gece geçişinde yeniden çizilir.
          return DayNightTicker(
          enabled: store.themeMode == 'auto',
          dayStart: store.dayStartHour,
          nightStart: store.nightStartHour,
          builder: (context) => MaterialApp(
          key: ValueKey(L10n.code),
          navigatorKey: back.navigatorKey,
          navigatorObservers: [back.observer],
          // Yüzen müzik çalar her sayfanın üstünde durur (yalnız müzik açıksa görünür).
          builder: (context, child) {
            // Alt sistem şeridi (3 tuş / hareket çubuğu) tüm sayfalarda ayrılır.
            final page = SystemBarGuard(child: back.wrap(MusicOverlay(navigatorKey: back.navigatorKey, child: child ?? const SizedBox())));
            if (textScale == 1.0) return page;
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(textScaler: TextScaler.linear((mq.textScaler.scale(14) / 14 * textScale).clamp(0.8, 2.2))),
              child: page,
            );
          },
          title: 'Netice',
          debugShowCheckedModeBanner: false,
          theme: NTheme.light(),
          darkTheme: NTheme.dark(),
          themeMode: DayNight.resolve(store.themeMode, dayStart: store.dayStartHour, nightStart: store.nightStartHour),
          themeAnimationDuration: const Duration(milliseconds: 350),
          locale: L10n.locale,
          supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: _home(),
          ),
          );
        },
      ),
    );
  }
}

/// Uygulama verisine her ekrandan erişim.
class StoreScope extends InheritedNotifier<AppStore> {
  const StoreScope({super.key, required AppStore store, required super.child}) : super(notifier: store);

  static AppStore of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<StoreScope>()!.notifier!;
}
