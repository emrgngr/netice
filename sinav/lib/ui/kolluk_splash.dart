import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'kolluk_logo.dart';

/// Netice Kolluk açılışı: kalkan simgesi büyüyerek gelir, altında
/// "Netice KOLLUK" yazısı ve altın çizgi, en sonda slogan belirir.
/// [t] 0–1 arası (açılış sesiyle eş zamanlı, SplashScreen sürer).
class KollukSplashScene extends StatelessWidget {
  final double t;
  final bool night;
  const KollukSplashScene({super.key, required this.t, required this.night});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final wide = box.maxWidth >= 700;
        final mark = math.min(wide ? 150.0 : 112.0, box.maxWidth * .32);
        final logo = _seg(0, .35, Curves.easeOutBack);
        final word = _seg(.30, .55);
        final line = _seg(.50, .72);
        final slogan = _seg(.62, .85);
        final ink = night ? Colors.white : const Color(0xFF0F1B3D);
        return Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Opacity(
              opacity: logo.clamp(0.0, 1.0),
              child: Transform.scale(scale: .6 + .4 * logo, child: KollukLogo(size: mark, stil: KollukLogoStil.rutbeKare)),
            ),
            SizedBox(height: wide ? 26 : 20),
            Opacity(
              opacity: word,
              child: Transform.translate(
                offset: Offset(0, 14 * (1 - word)),
                child: Theme(
                  data: Theme.of(context).copyWith(brightness: night ? Brightness.dark : Brightness.light),
                  child: KollukLockup(height: wide ? 84 : 64, onDark: night, sadeceYazi: true),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: (wide ? 120 : 90) * line,
              height: 2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                gradient: const LinearGradient(colors: [Color(0x00E2B857), kollukAltin, Color(0x00E2B857)]),
              ),
            ),
            const SizedBox(height: 14),
            Opacity(
              opacity: slogan,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(tr('Sahada doğru karar, sınavda net başarı.'),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: wide ? 17 : 14, fontWeight: FontWeight.w600, color: ink.withValues(alpha: .78))),
              ),
            ),
          ]),
        );
      });
}
