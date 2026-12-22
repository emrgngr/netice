import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ads/ads.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Ana sayfanın altındaki öneri kartı. Reklam yönetimi > Ayarlar >
/// "Öneri kartını düzenle"den ürün listesi girildiyse o ürünler (mağaza adı,
/// görsel, fiyat, bağlantı, sıra ve gösterilecek ürün sayısı panelden) çıkar;
/// girilmediyse aynı ailedeki Netice Optik Okuyucu'yu tanıtır. "Öneri kartı"
/// anahtarıyla açılıp kapanır; kullanıcı kapatırsa bu oturumda bir daha çıkmaz.
class PromoCard extends StatefulWidget {
  /// Yönetim ekranındaki önizleme için: verilirse yayındaki ayarlar yerine bu
  /// liste, ürün sayısı ve sıra kullanılır; kapatma düğmesi gizlenir.
  final PromoFeed? feed;
  final int? count;
  final bool? shuffle;
  const PromoCard({super.key, this.feed, this.count, this.shuffle});

  static bool _hidden = false;

  @override
  State<PromoCard> createState() => _PromoCardState();
}

class _PromoCardState extends State<PromoCard> {
  static final _url = Uri.parse('https://www.neticeoptik.com/?utm_source=netice_sinav&utm_medium=app');

  /// "Her açılışta farklı ürünler" için oturumluk başlangıç.
  static final _seed = math.Random().nextInt(1 << 20);

  Future<void> _open(Uri u) async {
    try {
      final ok = await launchUrl(u, mode: LaunchMode.externalApplication);
      if (!ok && mounted) _toast();
    } catch (_) {
      if (mounted) _toast();
    }
  }

  void _toast() => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(tr('Bağlantı açılamadı.')), behavior: SnackBarBehavior.floating));

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AdService.instance,
      builder: (context, _) {
        final set = AdService.instance.activeSettings;
        final preview = widget.feed != null;
        if (!preview && (PromoCard._hidden || !set.promoCard)) return const SizedBox.shrink();
        final feed = widget.feed ?? set.promo;
        // Mağaza ürünleri Türkçedir; yabancı dilde Netice ailesi kartı kalır.
        if (feed != null && (preview || L10n.code == 'tr')) return _products(context, feed, set, preview);
        return _family(context);
      },
    );
  }

  Widget _closeButton(BuildContext context) => IconButton(
    tooltip: tr('Kapat'),
    onPressed: () => setState(() => PromoCard._hidden = true),
    icon: Icon(Icons.close_rounded, color: context.c.mute, size: 20),
  );

  /// Panelden girilen ürünler.
  Widget _products(BuildContext context, PromoFeed feed, AdSettings set, bool preview) {
    final c = context.c;
    final items = feed.visible(
      widget.count ?? set.promoCount,
      shuffle: widget.shuffle ?? set.promoShuffle,
      seed: preview ? 0 : _seed,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: SCard(
        padding: const EdgeInsets.fromLTRB(16, 8, 6, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(color: c.mute.withValues(alpha: 0.5)),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tr('Önerilen'),
                    style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: c.sub),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    feed.store,
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: c.ink),
                  ),
                ),
                if (!preview) _closeButton(context) else const SizedBox(height: 40),
              ],
            ),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 10, top: 4),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _open(PromoFeed.tagged(feed.url)),
                  child: Ink(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: c.accSoft),
                    child: Row(
                      children: [
                        Icon(Icons.shopping_bag_outlined, color: c.accInk),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            tr('{0} mağazasını keşfedin', [feed.store]),
                            style: TextStyle(fontWeight: FontWeight.w700, color: c.ink),
                          ),
                        ),
                        Icon(Icons.open_in_new_rounded, size: 18, color: c.sub),
                      ],
                    ),
                  ),
                ),
              )
            else
              SizedBox(
                height: 222,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(right: 10, top: 4),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final it = items[i];
                    return SizedBox(
                      width: 140,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => _open(PromoFeed.tagged(it.url)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: SizedBox(
                                height: 112,
                                width: 140,
                                child: it.image == null
                                    ? _placeholder(context)
                                    : promoImage(it.image!, () => _placeholder(context)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              it.title,
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, height: 1.25, color: c.ink),
                            ),
                            if (it.price.isNotEmpty)
                              Text(it.price, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  static Widget _placeholder(BuildContext context) => Container(
    color: context.c.accSoft,
    child: Center(child: Icon(Icons.shopping_bag_outlined, color: context.c.accInk)),
  );

  /// Hazır kart: Netice ailesinden Netice Optik Okuyucu.
  Widget _family(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: SCard(
        onTap: () => _open(_url),
        child: Row(
          children: [
            const BrandMark(size: 46),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr('NETİCE AİLESİNDEN'),
                    style: TextStyle(color: c.accInk, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: .8),
                  ),
                  const SizedBox(height: 2),
                  Text(tr('Netice Optik Okuyucu'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  const SizedBox(height: 2),
                  Text(
                    tr('Öğretmenine öner: optik formları telefonla saniyede okur, sonucu hemen verir.'),
                    style: TextStyle(color: c.sub, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            _closeButton(context),
          ],
        ),
      ),
    );
  }
}

/// Ürün görseli: panelden seçilen yerel dosya, önbellekteki kopya ya da internet.
Widget promoImage(String url, Widget Function() placeholder) {
  final file = AdService.instance.fileOf(url);
  if (file != null) {
    return Image.file(file, fit: BoxFit.cover, errorBuilder: (_, _, _) => placeholder());
  }
  return Image.network(url, fit: BoxFit.cover, errorBuilder: (_, _, _) => placeholder());
}
