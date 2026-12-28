import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/pro.dart';
import '../core/pro_sinir.dart';
import '../l10n/l10n.dart';
import 'pro_deger_ui.dart';
import 'pro_kilit.dart';
import 'theme.dart';
import 'widgets.dart';

/// Netice Sınav Pro ekranı: özellikler, planlar ve satın alma.
/// Satış kapalıyken planlar fiyatsız tanıtılır ve "Yakında" notu çıkar.
class ProScreen extends StatelessWidget {
  const ProScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pro = SinavPro.instance;
    return ListenableBuilder(
      listenable: ProSinir.instance, // Pro değişince de haber verir.
      builder: (context, _) {
        final c = context.c;
        final active = pro.plan;
        return Scaffold(
          appBar: AppBar(title: FitText(tr('Netice Sınav Pro'), maxLines: 2)),
          body: PageBody(max: 1080, children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(colors: [c.btn, c.em], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 34),
                const SizedBox(height: 8),
                Text(active != null ? tr('Pro açık: {0}', [active.title]) : tr('Reklamsız çalış, yapay zekâdan daha çok yararlan'),
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900, height: 1.25)),
                const SizedBox(height: 6),
                Text(ProSinir.instance.planli
                        ? tr('Konu anlatımları, hap bilgiler ve tüm bölümler herkese açık. Pro soru, deneme ve belge sınırlarını kaldırır, reklamları kapatır, yapay zekâ hakkını artırır.')
                        : tr('Sorular, özetler, denemeler ve tüm bölümler herkese ücretsiz. Pro reklamları kaldırır, yapay zekâ hakkını artırır ve podcastlerini profesyonel stüdyo sesiyle dinletir.'),
                    style: const TextStyle(color: Colors.white, height: 1.45)),
                if (pro.inTrial) ...[
                  const SizedBox(height: 10),
                  Text(
                    ProDenemeKarti.durum(),
                    key: const ValueKey('pro-deneme'),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, height: 1.4),
                  ),
                  const SizedBox(height: 4),
                  Text(tr('Denemede yapay zekâ ve stüdyo ses hakkı ücretsiz sürümdeki kadardır.'), style: const TextStyle(color: Colors.white, height: 1.4)),
                ],
                const SizedBox(height: 10),
                Text(tr('Tek Pro, her şey dahil: 185 sınav ve Netice Kolluk Akademi. Ayrı paket yok.'),
                    style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w800, height: 1.4)),
                if (active != null) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70)),
                    onPressed: () => ProHosGeldinScreen.open(context),
                    icon: const Icon(Icons.card_giftcard_rounded),
                    label: Text(tr('Pro\'nun sana açtıkları')),
                  ),
                ],
              ]),
            ),
            if (active != null) const ProKazancKarti(),
            const SizedBox(height: 14),
            if (ProSinir.instance.planli) ...[
              SectionTitle(tr('Ücretsiz ve Pro')),
              const ProUcretsizTablosu(),
              const SizedBox(height: 14),
            ],
            const KollukAkademiProKarti(),
            const SizedBox(height: 14),
            TileGrid(wide: 3, children: [
              for (final f in ProFeature.all)
                FeatureTile(icon: Icons.check_circle_rounded, tint: c.em, title: f.title, text: f.detail, textLines: 10),
            ]),
            const SizedBox(height: 6),
            SectionTitle(tr('Planlar')),
            TileGrid(phone: 1, wide: 3, minTile: 200, children: [for (final p in ProPlan.values) _PlanCard(plan: p, active: active == p)]),
            const SizedBox(height: 10),
            const ProFiyatGuvencesi(),
            SectionTitle(tr('Neden Netice Sınav Pro?')),
            const ProKarsilastirmaTablosu(),
            SectionTitle(tr('Fiyat karşılaştırması')),
            const ProFiyatKarsilastirma(),
            const SizedBox(height: 10),
            if (!pro.salesOpen)
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 8),
                child: SCard(
                  padding: const EdgeInsets.all(14),
                  child: Row(children: [
                    Icon(Icons.schedule_rounded, color: c.accInk),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        SinavPro.platformSupported
                            ? tr('Pro satışı çok yakında açılacak. Açıldığında bu ekrandan tek dokunuşla alabileceksin.')
                            : tr('Bu cihazda Pro satışı çok yakında. Şimdilik telefonundan alabilirsin.'),
                        style: TextStyle(color: c.ink, height: 1.4),
                      ),
                    ),
                  ]),
                ),
              ),
            if (pro.message != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(pro.message!, textAlign: TextAlign.center, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
              ),
            if (SinavPro.platformSupported) ...[
              const SizedBox(height: 6),
              Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
                TextButton(onPressed: pro.restore, child: Text(tr('Satın alımları geri yükle'))),
                if (active != null)
                  TextButton(
                    onPressed: () => launchUrl(Uri.parse(pro.manageUrl), mode: LaunchMode.externalApplication),
                    child: Text(tr('Aboneliği yönet')),
                  ),
              ]),
            ],
            const SizedBox(height: 6),
            Text(
              tr('Abonelik, dönem bitmeden en az 24 saat önce iptal edilmezse kendiliğinden yenilenir. İptal ve plan değişikliği mağazadaki hesap ayarlarından yapılır. Hesap gerekmez; verilerin cihazında kalır.'),
              textAlign: TextAlign.center,
              style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
            ),
            const SizedBox(height: 8),
            Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
              TextButton(
                onPressed: () => launchUrl(Uri.parse('https://www.neticeoptik.com/sinav-gizlilik'), mode: LaunchMode.externalApplication),
                child: Text(tr('Gizlilik')),
              ),
              TextButton(
                onPressed: () => launchUrl(Uri.parse('https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'), mode: LaunchMode.externalApplication),
                child: Text(tr('Kullanım koşulları')),
              ),
            ]),
          ]),
        );
      },
    );
  }
}

class _PlanCard extends StatelessWidget {
  final ProPlan plan;
  final bool active;
  const _PlanCard({required this.plan, required this.active});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pro = SinavPro.instance;
    final best = plan == ProPlan.yearly;
    return SCard(
        radius: 24,
        padding: const EdgeInsets.all(16),
        color: best ? (c.dark ? const Color(0xFF0F2E2A) : const Color(0xFFF0FBF6)) : null,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(plan.title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink))),
            if (best && !active)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(20)),
                child: Text(tr('En avantajlı'), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            if (active)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(20)),
                child: Text(tr('Etkin'), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
              ),
          ]),
          const SizedBox(height: 4),
          if (pro.salesOpen) Text(pro.priceOf(plan), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: c.accInk)),
          Text(plan.note, style: TextStyle(color: c.sub, height: 1.4)),
          if (pro.salesOpen && !active) ...[
            const Spacer(),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                onPressed: pro.busy ? null : () => pro.buy(plan),
                child: Text(tr('Pro\'ya geç')),
              ),
            ),
          ],
        ]),
    );
  }
}
