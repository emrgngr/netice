import 'package:material_ui/material_ui.dart';

import '../core/pro.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'pro_screen.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';

/// Deneme bitip Pro alınmadıysa özet ekranını bir kez açar. Gösterildiyse true.
Future<bool> maybeShowTrialEnd(BuildContext context, AppStore store) async {
  if (!store.trialEndDue || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
  store.markTrialEndSeen();
  await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrialEndScreen(), fullscreenDialog: true));
  return true;
}

/// Deneme sonu: öğretmenin Netice ile yaptıkları, denemede kullandığı Pro
/// özellikleri ve "Pro'ya geç" / "Ücretsiz devam et".
class TrialEndScreen extends StatelessWidget {
  const TrialEndScreen({super.key});

  /// Denemede hiç Pro özelliği açılmadıysa tanıtılanlar.
  static const _suggested = [
    ProFeature.termReport,
    ProFeature.studentCards,
    ProFeature.bulkParent,
    ProFeature.bookletVariants,
  ];

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final soft = scheme.onSurface.withValues(alpha: 0.68);
    final totals = store.ownTotals;
    final used = [
      for (final n in store.trialUsed)
        for (final f in ProFeature.values)
          if (f.name == n) f,
    ];
    final features = used.isEmpty ? _suggested : used.take(6).toList();

    Widget card(IconData icon, String title, String text, {bool number = false}) => Container(
          padding: const EdgeInsets.fromLTRB(12, 14, 8, 14),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest.withValues(alpha: dark ? 0.45 : 0.6),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: NColors.emerald, size: 24),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: number ? 24 : 14, height: 1.25)),
            const SizedBox(height: 3),
            Text(text, style: TextStyle(color: soft, fontSize: 13, height: 1.35)),
          ]),
        );

    Future<void> openPro() async {
      final nav = Navigator.of(context);
      await nav.push(MaterialPageRoute(builder: (_) => const ProScreen(), fullscreenDialog: true));
      if (store.isPro && context.mounted) nav.pop();
    }

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(builder: (context, box) {
          final w = box.maxWidth;
          final side = w > 900 ? (w - 860) / 2 : 20.0;
          final wide = w >= 640;
          return Column(children: [
            Expanded(
              child: ListView(padding: EdgeInsets.fromLTRB(side, 20, side, 16), children: [
                Container(
                  key: const ValueKey('trial-end'),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0B5B45), Color(0xFF04281F)],
                    ),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const ProBadge(),
                    const SizedBox(height: 12),
                    Text(tr('Pro denemeniz bitti'),
                        style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800, height: 1.2)),
                    const SizedBox(height: 8),
                    Text(
                      tr('Deneme boyunca Pro\'nun bütün özellikleri açıktı. Öğrencileriniz, sınavlarınız ve raporlarınız olduğu gibi duruyor.'),
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.9), height: 1.45),
                    ),
                  ]),
                ),
                if (totals.sheets > 0) ...[
                  SectionTitle(tr('Netice ile bugüne kadar')),
                  ServiceGrid(columns: 3, gap: 10, children: [
                    card(Icons.document_scanner_outlined, '${totals.sheets}', tr('okunan kâğıt'), number: true),
                    card(Icons.assignment_turned_in_outlined, '${totals.exams}', tr('sınav'), number: true),
                    card(Icons.groups_outlined, '${totals.students}', tr('öğrenci'), number: true),
                  ]),
                ],
                SectionTitle(used.isEmpty ? tr('Pro ile açılan özellikler') : tr('Denemede kullandığınız Pro özellikleri')),
                ServiceGrid(columns: wide ? 3 : 2, gap: 10, children: [
                  for (final f in features) card(proFeatureIcon(f), f.title, f.detail),
                ]),
                const SizedBox(height: 16),
                Text(
                  tr('Okuma, sonuçlar, temel analiz ve Excel ücretsiz kalır. Kart bilginiz alınmadı, hiçbir ücret çekilmez.'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: soft, fontSize: 13, height: 1.45),
                ),
              ]),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(side, 8, side, 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SizedBox(
                  height: 54,
                  child: FilledButton(
                    key: const ValueKey('trial-end-pro'),
                    style: FilledButton.styleFrom(
                      backgroundColor: NColors.deepEmerald,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      textStyle: TextStyle(fontFamily: NTheme.family, fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    onPressed: openPro,
                    // Mağaza satışı kapalı derlemede "Pro'ya geç" demek yanıltır.
                    child: Text(ProService.salesDisabled ? tr('Pro\'yu incele') : tr('Pro\'ya geç')),
                  ),
                ),
                TextButton(
                  key: const ValueKey('trial-end-free'),
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: Text(tr('Ücretsiz devam et')),
                ),
              ]),
            ),
          ]);
        }),
      ),
    );
  }
}
