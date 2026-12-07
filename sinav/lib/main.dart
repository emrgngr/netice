import 'package:material_ui/material_ui.dart';

import 'ads/ad_admin.dart';
import 'ads/ads.dart';
import 'core/library.dart';
import 'core/mevzuat.dart';
import 'core/pro.dart';
import 'core/official_calendar.dart';
import 'core/progress.dart';
import 'core/updates.dart';
import 'l10n/l10n.dart';
import 'ui/day_night.dart';
import 'ui/onboarding_screen.dart';
import 'ui/scope.dart';
import 'ui/shell.dart';
import 'ui/splash_screen.dart';
import 'ui/system_bar_guard.dart';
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
  AdService.instance.refresh();
  // Yeni sürüm ve mevzuat güncellemeleri: beklenmez, internet yoksa sessizce atlanır.
  MevzuatService.instance.load();
  UpdateService.instance.check();
  // ÖSYM resmî sınav takvimi: geri sayım ve başvuru tarihleri buradan güncellenir.
  OfficialCalendar.instance.addListener(p.externalChanged);
  OfficialCalendar.instance.load();
  // Pro: kayıtlı durum + mağazadan geri yükleme (beklenmez).
  SinavPro.instance.start();
  runApp(SinavApp(progress: p));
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
        builder: (context, _) => DayNightTicker(
          enabled: progress.themeMode == 'auto',
          dayStart: progress.dayStartHour,
          nightStart: progress.nightStartHour,
          builder: (context) => MaterialApp(
          // Dil değişince tüm ekranlar yeni dille yeniden kurulur.
          key: ValueKey(L10n.code),
          title: 'Netice Sınav',
          locale: L10n.locale,
          supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          debugShowCheckedModeBanner: false,
          theme: buildTheme(SinavColors.day, font: progress.font),
          darkTheme: buildTheme(SinavColors.night, font: progress.font),
          themeMode: DayNight.resolve(progress.themeMode, dayStart: progress.dayStartHour, nightStart: progress.nightStartHour),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(progress.textScale)),
            // Alt sistem şeridi (3 tuş / hareket çubuğu) tüm sayfalarda ayrılır.
            child: SystemBarGuard(child: child!),
          ),
          home: !progress.loaded
              ? const _Loading()
              : SplashScreen(next: progress.onboarded ? const Shell() : const OnboardingScreen()),
          ),
        ),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

