import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ads/ads.dart';
import '../ads/compat.dart';

/// Netice'nin sosyal medya hesapları (Netice ile aynı hesaplar). Adresler
/// Reklam yönetimi > Ayarlar'dan gelir; henüz yayınlanmadıysa Netice'nin
/// bilinen hesapları gösterilir.
class SocialLinks extends StatelessWidget {
  final bool showTitle;
  final double size;

  /// Önizleme ve testler için: verilirse yayındaki ayarlar yerine bu kullanılır.
  final Map<String, String>? links;

  /// Koyu zemin (masaüstü yan menü): X simgesine ince açık çerçeve.
  final bool onDark;
  const SocialLinks({super.key, this.showTitle = true, this.size = 40, this.links, this.onDark = false});

  static const defaults = {
    'instagram': 'https://www.instagram.com/neticeoptik/',
    'facebook': 'https://www.facebook.com/neticeoptik',
    'youtube': 'https://www.youtube.com/@neticeoptik',
    'x': 'https://x.com/neticeoptik',
  };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AdService.instance,
      builder: (context, _) {
        final s = AdService.instance.settings.social;
        final m = links ?? (s.isEmpty ? defaults : s);
        final items = [
          for (final n in SocialNetwork.values)
            if (m[n.key] case final u? when u.isNotEmpty) (n, u),
        ];
        if (items.isEmpty) return const SizedBox.shrink();
        final muted = Theme.of(context).colorScheme.onSurfaceVariant;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showTitle) ...[
              Text(tr('Bizi takip edin'), style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
            ],
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final (n, u) in items)
                  Tooltip(
                    message: n.label,
                    child: Semantics(
                      link: true,
                      label: n.label,
                      child: InkResponse(
                        radius: size * .65,
                        onTap: () => launchUrl(Uri.parse(u), mode: LaunchMode.externalApplication),
                        child: SocialIcon(n, size: size, onDark: onDark),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
