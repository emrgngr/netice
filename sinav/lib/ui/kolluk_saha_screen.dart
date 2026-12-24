import 'package:material_ui/material_ui.dart';

import '../core/kolluk_senaryo.dart';
import '../core/kolluk_tercuman.dart';
import '../l10n/l10n.dart';
import 'kolluk_aday_kontrol_screen.dart';
import 'kolluk_eskal_screen.dart';
import 'kolluk_fonetik_screen.dart';
import 'kolluk_nefes_screen.dart';
import 'kolluk_senaryo_screen.dart';
import 'kolluk_tercuman_screen.dart';
import 'theme.dart';
import 'widgets.dart';

/// "Saha becerileri": sınav kitabında olmayan, görevde işe yarayan araçlar.
class KollukSahaScreen extends StatelessWidget {
  const KollukSahaScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KollukSahaScreen()));

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ogeler = <(String, IconData, String, String, Future<void> Function(BuildContext))>[
      ('saha-senaryo', Icons.local_police_outlined, tr('Saha senaryoları'),
          tr('{0} olay, maddeye dayalı karar', [kollukSenaryolari.length]), KollukSenaryoScreen.open),
      ('saha-tercuman', Icons.translate_rounded, tr('Saha tercümanı'),
          tr('{0} dilde hazır cümle ve cevap kartları', [tercumanDilleri.length]), (x) => KollukTercumanScreen.open(x)),
      ('saha-fonetik', Icons.settings_input_antenna_rounded, tr('Telsiz ve fonetik alfabe'),
          tr('Plaka hecele, hız testi'), (x) => KollukFonetikScreen.open(x)),
      ('saha-eskal', Icons.visibility_outlined, tr('Gözlem ve eşkal hafızası'),
          tr('Şüpheliyi birkaç saniyede aklında tut'), KollukEskalScreen.open),
      ('saha-aday', Icons.monitor_weight_outlined, tr('Aday ön kontrolü'),
          tr('Boy-kilo ve renk görme ön testi'), (x) => KollukAdayKontrolScreen.open(x)),
      ('saha-nefes', Icons.self_improvement_rounded, tr('Görev sonrası toparlanma'),
          tr('Rehberli nefes, öz bakım'), KollukNefesScreen.open),
    ];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Saha becerileri'), maxLines: 2)),
      body: PageBody(max: 960, children: [
        SCard(
          key: const ValueKey('saha-ust'),
          gradient: heroGradient(c),
          art: 'kolluk',
          child: HeroArtRow(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Kitapta değil, sahada işe yarar'),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21)),
            const SizedBox(height: 6),
            Text(
              tr('Karar verme, yabancılarla iletişim, telsiz, gözlem ve toparlanma. Hepsi internetsiz çalışır.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ])),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, box) {
          final sutun = box.maxWidth > 760 ? 3 : (box.maxWidth > 480 ? 2 : 1);
          final w = (box.maxWidth - (sutun - 1) * 10) / sutun;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final (k, ikon, baslik, alt, ac) in ogeler)
              SizedBox(
                width: w,
                child: SCard(
                  key: ValueKey(k),
                  onTap: () => ac(context),
                  child: Row(children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(color: c.accSoft, shape: BoxShape.circle),
                      child: Icon(ikon, color: c.accInk),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(baslik, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15.5)),
                        const SizedBox(height: 2),
                        Text(alt, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
                      ]),
                    ),
                  ]),
                ),
              ),
          ]);
        }),
      ]),
    );
  }
}
