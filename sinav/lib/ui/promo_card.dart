import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ads/ads.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Ana sayfanın altındaki Netice öneri kartı: aynı ailedeki Netice Optik
/// Okuyucu'yu tanıtır. Reklam yönetimi > Ayarlar > "Netice öneri kartı" ile
/// açılıp kapanır; kullanıcı kapatırsa bu oturumda bir daha çıkmaz.
class PromoCard extends StatefulWidget {
  const PromoCard({super.key});

  static bool _hidden = false;

  @override
  State<PromoCard> createState() => _PromoCardState();
}

class _PromoCardState extends State<PromoCard> {
  static final _url = Uri.parse('https://www.neticeoptik.com/?utm_source=netice_sinav&utm_medium=app');

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AdService.instance,
      builder: (context, _) {
        if (PromoCard._hidden || !AdService.instance.activeSettings.promoCard) return const SizedBox.shrink();
        final c = context.c;
        return Padding(
          padding: const EdgeInsets.only(top: 14),
          child: SCard(
            onTap: () => launchUrl(_url, mode: LaunchMode.externalApplication),
            child: Row(children: [
              const BrandMark(size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('NETİCE AİLESİNDEN'), style: TextStyle(color: c.accInk, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: .8)),
                  const SizedBox(height: 2),
                  Text(tr('Netice Optik Okuyucu'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  const SizedBox(height: 2),
                  Text(tr('Öğretmenine öner: optik formları telefonla saniyede okur, sonucu hemen verir.'),
                      style: TextStyle(color: c.sub, fontSize: 13, height: 1.35)),
                ]),
              ),
              IconButton(
                tooltip: tr('Kapat'),
                onPressed: () => setState(() => PromoCard._hidden = true),
                icon: Icon(Icons.close_rounded, color: c.mute, size: 20),
              ),
            ]),
          ),
        );
      },
    );
  }
}
