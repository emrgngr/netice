import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/flavor.dart';
import '../l10n/l10n.dart';

// Bu dosya Netice (lib/ui) ve Netice Sınav / Netice Kolluk (sinav/lib/ui)
// uygulamalarında aynıdır (yalnız utm kaynağı satırı farklı); birini
// değiştirince ötekine de kopyalayın.

/// "Diğer sitelerimiz" (Çook Tatlı Hayat, SepetMix): web sitesinin altbilgisindeki
/// kartların uygulamadaki karşılığı. Bilgiler sitedeki
/// https://www.neticeoptik.com/diger-siteler.json dosyasından okunur (günde en çok
/// bir kez, istekte kullanıcıya ait bilgi yok); internet yoksa son indirilen ya da
/// uygulamaya gömülü kopya (assets/diger_siteler/) kullanılır. Her siteye en çok
/// 10 görsellik slider.
class OtherSite {
  final String id, name, url, logo, description;
  final int color;
  final List<String> bullets;
  final List<({String src, String link})> images;
  const OtherSite({
    required this.id,
    required this.name,
    required this.url,
    required this.logo,
    this.description = '',
    this.color = 0xFFD4A63C,
    this.bullets = const [],
    this.images = const [],
  });

  static const maxImages = 10;

  factory OtherSite.fromJson(Map<String, dynamic> j) {
    int color = 0xFFD4A63C;
    final hex = '${j['renk'] ?? ''}'.replaceFirst('#', '');
    if (hex.length == 6) color = int.tryParse('FF$hex', radix: 16) ?? color;
    return OtherSite(
      id: '${j['kimlik'] ?? ''}',
      name: '${j['ad'] ?? ''}',
      url: '${j['adres'] ?? ''}',
      logo: '${j['logo'] ?? ''}',
      description: '${j['aciklama'] ?? ''}',
      color: color,
      bullets: [for (final m in (j['maddeler'] as List? ?? const [])) '$m'],
      images: [
        for (final g in (j['gorseller'] as List? ?? const []).take(maxImages))
          if (g is Map && '${g['src'] ?? ''}'.isNotEmpty) (src: '${g['src']}', link: '${g['baglanti'] ?? ''}'),
      ],
    );
  }

  String get domain => url.replaceFirst(RegExp(r'^https?://'), '').replaceAll(RegExp(r'/$'), '');

  /// Sitenin adresi, kaynak etiketiyle (hangi uygulamadan gelindiği sayılabilsin).
  Uri visitUri([String link = '']) {
    final base = link.isNotEmpty ? link : (url.endsWith('/') ? url : '$url/');
    final u = Uri.parse(base);
    return u.replace(queryParameters: {
      ...u.queryParameters,
      'utm_source': OtherSitesService.source,
      'utm_medium': 'app',
      'utm_campaign': 'diger_$id',
    });
  }
}

class OtherSitesService extends ChangeNotifier {
  OtherSitesService._();
  static final instance = OtherSitesService._();

  static const site = 'https://www.neticeoptik.com/';
  static const feedUrl = '${site}diger-siteler.json';
  static const assetDir = 'assets/diger_siteler/';

  /// utm_source: uygulama adı (netice_app, netice_sinav, netice_kolluk).
  static String source = AppFlavor.kolluk ? 'netice_kolluk' : 'netice_sinav';

  /// Testler/önizleme için: verilirse ağa çıkılmaz.
  static List<OtherSite>? debugSites;

  List<OtherSite> _sites = const [];
  List<OtherSite> get sites => debugSites ?? _sites;
  bool _started = false;

  Future<File?> _cacheFile() async {
    try {
      final d = await getApplicationSupportDirectory();
      return File('${d.path}${Platform.pathSeparator}diger_siteler.json');
    } catch (_) {
      return null;
    }
  }

  List<OtherSite> _parse(String s) {
    final j = jsonDecode(s);
    return [
      for (final e in (j['siteler'] as List? ?? const []))
        if (e is Map<String, dynamic>) OtherSite.fromJson(e),
    ].where((e) => e.name.isNotEmpty && e.url.isNotEmpty).toList();
  }

  /// İlk çağrıda gömülü/önbellekteki listeyi yükler, sonra günde bir kez yeniler.
  Future<void> ensureLoaded() async {
    if (_started || debugSites != null) return;
    _started = true;
    final cache = await _cacheFile();
    try {
      if (cache != null && await cache.exists()) {
        _sites = _parse(await cache.readAsString());
      }
    } catch (_) {}
    if (_sites.isEmpty) {
      try {
        _sites = _parse(await rootBundle.loadString('${assetDir}diger-siteler.json'));
      } catch (_) {}
    }
    notifyListeners();
    try {
      final fresh = cache != null && await cache.exists() &&
          DateTime.now().difference(await cache.lastModified()) < const Duration(hours: 20);
      if (fresh) return;
      final r = await http.get(Uri.parse(feedUrl)).timeout(const Duration(seconds: 12));
      if (r.statusCode != 200) return;
      final body = utf8.decode(r.bodyBytes);
      final list = _parse(body);
      if (list.isEmpty) return;
      _sites = list;
      await cache?.writeAsString(body);
      notifyListeners();
    } catch (_) {}
  }
}

/// Bölüm: başlık + her site için bir kart. Geniş ekranda kartlar yan yana.
class OtherSitesSection extends StatefulWidget {
  /// true dönerse hiç çizilmez (ör. Pro: hiç tanıtım yok).
  final bool hidden;
  final EdgeInsetsGeometry padding;
  const OtherSitesSection({super.key, this.hidden = false, this.padding = const EdgeInsets.symmetric(vertical: 12)});

  @override
  State<OtherSitesSection> createState() => _OtherSitesSectionState();
}

class _OtherSitesSectionState extends State<OtherSitesSection> {
  @override
  void initState() {
    super.initState();
    OtherSitesService.instance.ensureLoaded();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hidden) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: OtherSitesService.instance,
      builder: (context, _) {
        final sites = OtherSitesService.instance.sites;
        if (sites.isEmpty) return const SizedBox.shrink();
        final muted = Theme.of(context).colorScheme.onSurfaceVariant;
        return Padding(
          padding: widget.padding,
          child: LayoutBuilder(builder: (context, c) {
            final cols = c.maxWidth >= 1100 ? 2 : 1;
            final wideCard = c.maxWidth / cols >= 520;
            const gap = 16.0;
            final w = (c.maxWidth - gap * (cols - 1)) / cols;
            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
                child: Text(tr('Diğer sitelerimiz').toUpperCase(),
                    style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.6)),
              ),
              Wrap(spacing: gap, runSpacing: gap, children: [
                for (final s in sites) SizedBox(width: w, child: OtherSiteCard(site: s, wide: wideCard)),
              ]),
            ]);
          }),
        );
      },
    );
  }
}

Future<void> _open(Uri u) async {
  try {
    await launchUrl(u, mode: LaunchMode.externalApplication);
  } catch (_) {}
}

class OtherSiteCard extends StatelessWidget {
  final OtherSite site;
  final bool wide;
  const OtherSiteCard({super.key, required this.site, this.wide = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final accent = Color(site.color);
    final fg = t.colorScheme.onSurface;
    final muted = t.colorScheme.onSurfaceVariant;
    // Açık temada ince marka rengi, koyuda okunur açık tonu.
    final domainColor = dark ? Color.lerp(accent, Colors.white, .45)! : Color.lerp(accent, Colors.black, .12)!;

    final slider = ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(aspectRatio: 16 / 9, child: OtherSiteSlider(site: site)),
    );
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _open(site.visitUri()),
        child: Wrap(spacing: 12, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              border: dark ? null : Border.all(color: const Color(0x14000000)),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 104),
              child: _SiteImage(site.logo, fit: BoxFit.contain, fallback: Center(child: Text(site.name))),
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(site.name, style: TextStyle(color: fg, fontSize: 17, fontWeight: FontWeight.w800, height: 1.2)),
            Text(site.domain, style: TextStyle(color: domainColor, fontSize: 13, fontWeight: FontWeight.w600)),
          ]),
        ]),
      ),
      if (site.description.isNotEmpty) ...[
        const SizedBox(height: 10),
        Text(tr(site.description), style: TextStyle(color: muted, fontSize: 13.5, height: 1.4)),
      ],
      if (site.bullets.isNotEmpty) ...[
        const SizedBox(height: 8),
        for (final b in site.bullets)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 18,
                height: 18,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, size: 13, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(tr(b), style: TextStyle(color: fg, fontSize: 13.5, fontWeight: FontWeight.w600))),
            ]),
          ),
      ],
      const SizedBox(height: 8),
      OutlinedButton.icon(
        onPressed: () => _open(site.visitUri()),
        style: OutlinedButton.styleFrom(
          foregroundColor: dark ? Colors.white : fg,
          side: BorderSide(color: accent, width: 1.5),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
        iconAlignment: IconAlignment.end,
        icon: Icon(L10n.rtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded, size: 18),
        label: Text(tr('Siteyi ziyaret et'),
            style: DefaultTextStyle.of(context).style.copyWith(
                color: dark ? Colors.white : fg, fontWeight: FontWeight.w700, fontSize: 14)),
      ),
    ]);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.colorScheme.surfaceContainerHighest.withValues(alpha: dark ? .45 : .6),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: accent.withValues(alpha: .45)),
      ),
      child: wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(flex: 12, child: slider),
              const SizedBox(width: 16),
              Expanded(flex: 10, child: Padding(padding: const EdgeInsetsDirectional.only(end: 6), child: info)),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              slider,
              Padding(padding: const EdgeInsets.fromLTRB(4, 12, 4, 4), child: info),
            ]),
    );
  }
}

/// En çok 10 görsellik slider: 5 sn'de bir kendiliğinden geçer, parmakla
/// kaydırılır, altta noktalar; görsele dokununca o görselin bağlantısı açılır.
class OtherSiteSlider extends StatefulWidget {
  final OtherSite site;
  final Duration interval;
  const OtherSiteSlider({super.key, required this.site, this.interval = const Duration(seconds: 5)});

  @override
  State<OtherSiteSlider> createState() => _OtherSiteSliderState();
}

class _OtherSiteSliderState extends State<OtherSiteSlider> {
  final _pc = PageController();
  Timer? _timer;
  int _index = 0;

  int get _count => widget.site.images.length;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  void _restart() {
    _timer?.cancel();
    if (_count < 2) return;
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted || !_pc.hasClients) return;
      if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
      final next = (_index + 1) % _count;
      if (next == 0) {
        _pc.jumpToPage(0);
      } else {
        _pc.animateToPage(next, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic);
      }
    });
  }

  @override
  void didUpdateWidget(covariant OtherSiteSlider old) {
    super.didUpdateWidget(old);
    if (old.site.images.length != _count) {
      _index = 0;
      _restart();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.site;
    if (_count == 0) {
      return InkWell(
        onTap: () => _open(s.visitUri()),
        child: Container(
          color: Colors.white,
          alignment: Alignment.center,
          child: SizedBox(height: 48, child: _SiteImage(s.logo, fit: BoxFit.contain, fallback: Text(s.name))),
        ),
      );
    }
    return Stack(fit: StackFit.expand, children: [
      Listener(
        onPointerDown: (_) => _timer?.cancel(),
        onPointerUp: (_) => _restart(),
        child: PageView.builder(
          controller: _pc,
          itemCount: _count,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) {
            final g = s.images[i];
            return Semantics(
              link: true,
              label: '${s.name} ${i + 1}/$_count',
              child: GestureDetector(
                onTap: () => _open(s.visitUri(g.link)),
                child: _SiteImage(g.src, fit: BoxFit.cover, fallback: Container(color: Color(s.color).withValues(alpha: .2))),
              ),
            );
          },
        ),
      ),
      if (_count > 1)
        Positioned(
          left: 0,
          right: 0,
          bottom: 8,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < _count; i++)
                GestureDetector(
                  onTap: () {
                    _pc.animateToPage(i, duration: const Duration(milliseconds: 400), curve: Curves.easeOutCubic);
                    _restart();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == _index ? 20 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: i == _index ? Colors.white : Colors.white.withValues(alpha: .6),
                      borderRadius: BorderRadius.circular(99),
                      boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 3)],
                    ),
                  ),
                ),
            ]),
        ),
    ]);
  }
}

/// Site görseli: önce neticeoptik.com'dan (yeni eklenen görseller), olmazsa
/// uygulamaya gömülü aynı adlı dosya, o da yoksa [fallback].
class _SiteImage extends StatelessWidget {
  final String src;
  final BoxFit fit;
  final Widget fallback;
  const _SiteImage(this.src, {required this.fit, required this.fallback});

  static bool debugAssetsOnly = false;

  @override
  Widget build(BuildContext context) {
    final name = src.split('/').last;
    final asset = Image.asset('${OtherSitesService.assetDir}$name',
        fit: fit, errorBuilder: (_, _, _) => fallback);
    if (debugAssetsOnly || OtherSitesService.debugSites != null) return asset;
    final url = src.startsWith('http') ? src : '${OtherSitesService.site}$src';
    return Image.network(url, fit: fit, errorBuilder: (_, _, _) => asset);
  }
}
