/// Pro denemesi bitince bir kez açılan özet: denemede yapılanlar, Pro ile
/// açık kalacaklar ve "Pro'ya geç" / "Ücretsiz devam et".
library;

import 'package:material_ui/material_ui.dart';

import '../core/pro.dart';
import '../core/pro_deger.dart';
import '../core/pro_sinir.dart';
import '../l10n/l10n.dart';
import 'pro_deger_ui.dart';
import 'pro_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

Future<bool> maybeShowTrialEnd(BuildContext context) async {
  final pro = SinavPro.instance;
  if (!pro.trialEndDue) return false;
  pro.markTrialEndSeen();
  await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProDenemeSonuScreen(), fullscreenDialog: true));
  return true;
}

class ProDenemeSonuScreen extends StatelessWidget {
  const ProDenemeSonuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pro = SinavPro.instance;
    final k = ProKazanc.hesapla(ProgressScope.of(context), pro.trialBegan, bitis: pro.trialEnd);
    final stats = [
      (Icons.task_alt_rounded, k.soru, tr('çözülen soru')),
      (Icons.check_rounded, k.dogru, tr('doğru cevap')),
      (Icons.timer_outlined, k.dakika, tr('dakika çalışma')),
      (Icons.menu_book_rounded, k.konu, tr('okunan konu')),
      (Icons.style_outlined, k.hap, tr('hap kartı')),
    ].where((s) => s.$2 > 0).toList();

    Future<void> openPro() async {
      final nav = Navigator.of(context);
      await nav.push(MaterialPageRoute(builder: (_) => const ProScreen()));
      if (pro.paid && context.mounted) nav.pop();
    }

    return Scaffold(
      appBar: AppBar(title: FitText(tr('Netice Sınav Pro'), maxLines: 2)),
      body: PageBody(max: 860, children: [
        SCard(
          key: const ValueKey('pro-deneme-sonu'),
          gradient: heroGradient(c),
          padding: const EdgeInsets.all(22),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const ProRozet(size: 14),
            const SizedBox(height: 14),
            Text(tr('Pro denemen bitti'), style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, height: 1.2)),
            const SizedBox(height: 8),
            Text(
              tr('Notların, yanlışların ve ilerlemen olduğu gibi duruyor.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.45),
            ),
          ]),
        ),
        if (stats.isNotEmpty) ...[
          SectionTitle(tr('Denemede yaptıkların')),
          TileGrid(phone: 2, wide: 3, minTile: 150, children: [
            for (final (icon, n, label) in stats) FeatureTile(icon: icon, tint: c.em, title: fmtInt(n), text: label, arrow: false),
          ]),
        ],
        SectionTitle(tr('Pro ile devam edersen')),
        TileGrid(phone: 1, wide: 3, minTile: 220, children: [
          for (final a in proAcilanlar(SinavPro.aiLimitPro).where((a) => const {0, 1, 3, 4, 6}.contains(a.simge)))
            FeatureTile(icon: proAcilanSimge(a.simge), tint: c.em, title: a.baslik, text: a.metin, textLines: 6, arrow: false),
        ]),
        const SizedBox(height: 18),
        FilledButton(
          key: const ValueKey('deneme-sonu-pro'),
          style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: openPro,
          child: Text(tr('Pro\'ya geç')),
        ),
        const SizedBox(height: 4),
        TextButton(
          key: const ValueKey('deneme-sonu-ucretsiz'),
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(tr('Ücretsiz devam et')),
        ),
        const SizedBox(height: 6),
        Text(
          ProSinir.instance.planli
              ? tr('Konu anlatımları, hap bilgiler, yanlış defteri ve günde {0} yeni soru ücretsiz kalır. Kart bilgin alınmadı, hiçbir ücret çekilmez.', [ProSinir.instance.sinir(Kota.soru)])
              : tr('Sorular, özetler ve denemeler ücretsiz kalır. Kart bilgin alınmadı, hiçbir ücret çekilmez.'),
          textAlign: TextAlign.center,
          style: TextStyle(color: c.mute, height: 1.4),
        ),
      ]),
    );
  }
}
