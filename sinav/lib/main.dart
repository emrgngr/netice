import 'package:material_ui/material_ui.dart';

import 'ads/ad_admin.dart';
import 'ads/ads.dart';
import 'core/library.dart';
import 'core/progress.dart';
import 'ui/onboarding_screen.dart';
import 'ui/scope.dart';
import 'ui/shell.dart';
import 'ui/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final p = Progress.instance;
  p.load();
  // Kütüphane: notlar, podcastler ve kalınan yerler.
  Library.instance.load();
  // Reklamlar (Netice'deki sistemin aynısı, ayrı liste): yönetici ayarları ve yayın listesi.
  AdAdmin.instance.load();
  AdService.instance.refresh();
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
        builder: (context, _) => MaterialApp(
          title: 'Netice Sınav',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(SinavColors.day),
          darkTheme: buildTheme(SinavColors.night),
          themeMode: switch (progress.themeMode) {
            'light' => ThemeMode.light,
            'dark' => ThemeMode.dark,
            _ => ThemeMode.system,
          },
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(progress.textScale)),
            child: child!,
          ),
          home: !progress.loaded
              ? const _Loading()
              : progress.onboarded
                  ? const Shell()
                  : const OnboardingScreen(),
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

