import 'dart:async';

import 'package:flutter/services.dart' show SystemNavigator;
import 'package:material_ui/material_ui.dart';

import 'ads/ad_admin.dart';
import 'ads/ads.dart';
import 'core/flavor.dart';
import 'core/kolluk_kutuphane.dart';
import 'core/library.dart';
import 'core/mevzuat.dart';
import 'core/mevzuat_degisiklik.dart';
import 'core/pro.dart';
import 'core/pro_sinir.dart';
import 'core/official_calendar.dart';
import 'core/progress.dart';
import 'core/updates.dart';
import 'l10n/l10n.dart';
import 'ui/back_nav.dart';
import 'ui/day_night.dart';
import 'ui/onboarding_screen.dart';
import 'ui/pro_deger_ui.dart';
import 'ui/scope.dart';
import 'ui/shell.dart';
import 'ui/splash_screen.dart';
import 'ui/system_bar_guard.dart';
import 'core/search_suggest.dart';
import 'core/search_worker.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final p = Progress.instance;
  await p.load();
  // Arayüz dili: kullanıcının seçtiği ya da cihazın dili (ders içerikleri Türkçe kalır).
  await L10n.use(p.language);
  // Kütüphane: notlar, podcastler ve kalınan yerler.
  Library.instance.load();
  // Reklamlar (Netice'deki sistemin aynısı, ayrı liste): yönetici ayarları ve yayın listesi.
  AdAdmin.instance.load();
  // Reklam listesi ve yeni sürüm denetimi açılış animasyonu bitince istenir
  // (Netice'deki gibi): açılış sırasında ağ ve çözümleme işi animasyonu
  // takmasın. En geç 6 sn sonra yine de başlar; internet yoksa sessizce atlanır.
  unawaited(SplashScreen.finished.timeout(const Duration(seconds: 6), onTimeout: () {}).then((_) {
    AdService.instance.refresh();
    UpdateService.instance.check();
  }));
  // Mevzuat güncellemeleri: önce kayıtlı kopya, sonra internet (beklenmez).
  MevzuatService.instance.load();
  DegisiklikService.instance.load();
  // ÖSYM resmî sınav takvimi: geri sayım ve başvuru tarihleri buradan güncellenir.
  OfficialCalendar.instance.addListener(p.externalChanged);
  OfficialCalendar.instance.load();
  // Pro: kayıtlı durum + mağazadan geri yükleme (beklenmez).
  SinavPro.instance.start();
  // Ücretsiz sürüm sınırları (uzaktan açılana kadar kapalı).
  ProSinir.instance
    ..calismaVar = (() => p.days.values.any((d) => d.active))
    ..load();
  // Ücretsiz Pro denemesi ilk çalışmayla başlar.
  void calisma() {
    if (p.days.values.any((d) => d.active)) SinavPro.instance.noteWork();
  }

  calisma();
  p.addListener(calisma);
  // Satın alma tamamlanınca hoş geldin ekranı bir kez açılır.
  SinavPro.instance.addListener(() {
    final pro = SinavPro.instance;
    if (!pro.welcomePending || !pro.isPro) return;
    final nav = BackNav.of(L10n.code).navigatorKey.currentState;
    if (nav == null) return;
    pro.welcomePending = false;
    nav.push(MaterialPageRoute(builder: (_) => const ProHosGeldinScreen()));
  });
  runApp(SinavApp(progress: p));
  // Arama önerileri: açılış bittikten sonra arka planda hazırlanır (arama ilk açılışta da anında öneri verir).
  Future.delayed(const Duration(seconds: 3), SearchSuggest.instance.load);
  // Arama dizini (229.000+ soru, konu, hap): açılıştan hemen sonra ayrı bir
  // işlemcide bir kez kurulur; böylece aramalar anında (milisaniyeler) gelir.
  // Netice Kolluk'ta arama ana iş: dizin ve mevzuat kütüphanesi beklemeden hazırlanır.
  if (AppFlavor.kolluk) {
    SearchWorker.instance.start();
    Future.delayed(const Duration(milliseconds: 300), KollukKutuphane.instance.hazirla);
  } else {
    // Açılış animasyonu bitince kurulur: açılışta bellek ve işlemci yükü
    // üst üste binmesin (arama açılırsa dizin o anda da başlar).
    unawaited(SplashScreen.finished.timeout(const Duration(seconds: 6), onTimeout: () {}).then((_) => SearchWorker.instance.start()));
  }
}

class SinavApp extends StatelessWidget {
  final Progress progress;
  const SinavApp({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      progress: progress,
      child: ListenableBuilder(
        listenable: progress,
        // Otomatik görünüm saate bağlı: gündüz/gece geçişinde yeniden çizilir.
        builder: (context, _) {
          // Geri tuşu: Android geri, masaüstünde Esc / Alt+Sol / fare geri düğmesi.
          final back = BackNav.of(L10n.code);
          return DayNightTicker(
            enabled: progress.themeMode == 'auto',
            dayStart: progress.dayStartHour,
            nightStart: progress.nightStartHour,
            builder: (context) => MaterialApp(
              // Dil değişince tüm ekranlar yeni dille yeniden kurulur.
              key: ValueKey(L10n.code),
              navigatorKey: back.navigatorKey,
              navigatorObservers: [back.observer],
              // Android'e "geri tuşunu uygulama karşılasın mı" bilgisi her zaman
              // iletilir. Varsayılan davranış bunu uygulama "hazır" görünene kadar
              // atlıyordu; podcast için paylaşılan motorla açılan Netice Sınav'da
              // bu yüzden geri tuşu iç sayfadan bile uygulamayı kapatıyordu.
              onNavigationNotification: (n) {
                SystemNavigator.setFrameworkHandlesBack(n.canHandlePop);
                return true;
              },
              title: AppFlavor.name,
              locale: L10n.locale,
              supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              debugShowCheckedModeBanner: false,
              theme: buildTheme(SinavColors.day, font: progress.fontFamily),
              darkTheme: buildTheme(SinavColors.night, font: progress.fontFamily),
              themeMode: DayNight.resolve(progress.themeMode, dayStart: progress.dayStartHour, nightStart: progress.nightStartHour),
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(progress.textScale)),
                // Alt sistem şeridi (3 tuş / hareket çubuğu) tüm sayfalarda ayrılır.
                child: SystemBarGuard(child: back.wrap(child!)),
              ),
              home: !progress.loaded ? const _Loading() : SplashScreen(next: progress.onboarded ? const Shell() : const OnboardingScreen()),
            ),
          );
        },
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}
