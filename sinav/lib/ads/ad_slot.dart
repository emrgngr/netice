import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/pro.dart';
import '../core/progress.dart';
import '../ui/pro_screen.dart';
import '../ui/scope.dart';
import 'compat.dart';

import 'package:qr/qr.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import 'ads.dart';

/// Video oynatılabilen platformlar (Windows için video_player_win eklidir).
bool get adVideoSupported =>
    AdSlot.debugForceVideo ||
    !AdSlot.debugNoVideo && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS || Platform.isWindows);

/// Cihazın ülke kodu (tr_TR → TR), bilinmiyorsa boş.
String deviceCountry() {
  if (AdSlot.debugCountry != null) return AdSlot.debugCountry!;
  try {
    final parts = Platform.localeName.split(RegExp('[_.@-]'));
    for (final p in parts.skip(1)) {
      if (p.length == 2 && RegExp(r'^[A-Za-z]{2}$').hasMatch(p)) return p.toUpperCase();
    }
  } catch (_) {}
  return '';
}

/// Tanıtım bağlantılarının uygulama içindeki karşılığı. Eski sürümler aynı
/// bağlantıyı web sitesinde açar.
enum AdInApp {
  /// …/sinav#pro → Pro ekranı
  pro,

  /// …/reklam-ver → reklam başvuru formu
  advertise;

  static AdInApp? of(String link) {
    final u = Uri.tryParse(link);
    if (u == null || !(u.host == 'neticeoptik.com' || u.host.endsWith('.neticeoptik.com'))) return null;
    final page = (u.pathSegments.lastOrNull ?? '').replaceFirst('.html', '');
    if (page == 'reklam-ver') return AdInApp.advertise;
    if (page == 'sinav' && u.fragment == 'pro') return AdInApp.pro;
    return null;
  }
}

/// Ağırlığa (öncelik 1–5) göre dönüş sırası: 3,2,1 → A B C A B A.
List<Ad> weightedRotation(List<Ad> list) {
  if (list.length < 2) return list;
  final top = list.map((a) => a.weight).reduce(math.max);
  return [
    for (var r = 0; r < top; r++)
      for (final a in list)
        if (a.weight > r) a,
  ];
}

/// Gösterilecek ana dosyalar: gece modunda gece görseli, A/B'de sıradaki görsel.
List<File>? adDisplayFiles(Ad ad, {required bool dark, bool variantB = false}) {
  final ads = AdService.instance;
  final main = ads.filesFor(ad);
  if (main == null || ad.type != AdType.image) return main;
  if (dark) {
    final d = ads.optionalFile(ad.mediaDark);
    if (d != null) return [d];
  }
  if (variantB) {
    final b = ads.optionalFile(ad.mediaB);
    if (b != null) return [b];
  }
  return main;
}

/// Geri sayım rozeti metni (bitişe 7 günden az kaldıysa).
String? adCountdownText(Ad ad, DateTime now) {
  if (!ad.countdown) return null;
  final rem = ad.remaining(now);
  if (rem == null || rem <= Duration.zero || rem > const Duration(days: 7)) return null;
  if (rem.inHours < 24) return tr('Bitmesine {0} saat', [math.max(1, (rem.inMinutes / 60).ceil())]);
  final days = (rem.inHours / 24).ceil();
  return tr('Bitmesine {0} gün', [days]);
}

/// Sayfadaki reklam alanı. Uygun reklam yoksa hiç yer kaplamaz (ayar açıksa
/// kart alanlarında "Burada reklamınız olsun" kartı çıkar).
/// Reklamsız kullanıcılara (Pro vb.) hiçbiri gösterilmez.
class AdSlot extends StatefulWidget {
  final AdPage page;
  final AdFormat format;
  final EdgeInsetsGeometry padding;

  const AdSlot.card(this.page, {super.key, this.padding = const EdgeInsets.symmetric(vertical: 8)})
    : format = AdFormat.card;
  const AdSlot.banner(this.page, {super.key, this.padding = EdgeInsets.zero}) : format = AdFormat.banner;

  /// Testlerde video oynatıcıyı açmamak için.
  static bool debugNoVideo = false;

  /// Testlerde (Linux) sahte oynatıcıyla video reklam göstermek için.
  static bool debugForceVideo = false;

  /// Testlerde ülke kodu.
  static String? debugCountry;

  /// Testlerde geniş ekran (QR) davranışını zorlamak için.
  static bool? debugDesktop;

  static bool get isDesktop => debugDesktop ?? (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  @override
  State<AdSlot> createState() => _AdSlotState();
}

class _AdSlotState extends State<AdSlot> {
  final _ads = AdService.instance;
  int _index = 0;
  Timer? _timer;
  String? _shownKey;
  bool _variantB = false;

  @override
  void initState() {
    super.initState();
    _ads.addListener(_changed);
    SinavPro.instance.addListener(_changed);
    _ads.refresh();
  }

  @override
  void dispose() {
    _ads.removeListener(_changed);
    SinavPro.instance.removeListener(_changed);
    _timer?.cancel();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  List<Ad> _eligible(Progress store) {
    final aud = AdAudience(
      lang: L10n.code,
      country: deviceCountry(),
      // Netice'deki "kurum türü" yerine Netice Sınav'da sınav grubu (Kamu, Dil...).
      institution: store.exam.group,
      now: DateTime.now(),
    );
    final list = _ads
        .adsFor(widget.page, widget.format, aud)
        .where((a) => a.type != AdType.video || !_AdVideo.broken.contains(_ads.fileFor(a)?.path))
        .toList();
    if (!adVideoSupported) return list.where((a) => a.type != AdType.video).toList();
    return list;
  }

  void _next() {
    if (!mounted) return;
    setState(() => _index++);
  }

  String? _prepared;

  /// Sıradaki reklamın görselini önceden açar; yoksa geçişin başında takılır,
  /// görsel yarı yolda birden belirir.
  void _prepareNext(Ad next, bool dark) {
    if (next.type == AdType.video) return;
    final file = adDisplayFiles(next, dark: dark, variantB: _ads.useVariantB(next))?.firstOrNull;
    if (file == null || file.path == _prepared) return;
    _prepared = file.path;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) precacheImage(FileImage(file), context, onError: (_, _) {});
    });
  }

  /// Yeni reklam ekrana gelince: gösterimi say, A/B sırasını belirle,
  /// sabit görselde süre sonunda sıradakine geç.
  void _schedule(Ad ad, int unique) {
    final key = '$_index/${ad.id}';
    final fresh = _shownKey != key;
    if (fresh) {
      _shownKey = key;
      _variantB = _ads.useVariantB(ad);
      _ads.recordImpression(ad, variantB: _variantB);
      _timer?.cancel();
      _timer = null;
    }
    // Reklam tek başınayken listeye yenisi eklenirse de sıra ilerlemeli.
    if (unique > 1 && ad.type == AdType.image) {
      _timer ??= Timer(Duration(seconds: ad.seconds), _next);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Uygulama verisi olmayan yerde (ör. tek başına açılan önizleme) reklam yok.
    final store = context.dependOnInheritedWidgetOfExactType<ProgressScope>()?.notifier;
    if (store == null || SinavPro.instance.adFree) return const SizedBox.shrink();
    final hl = _ads.isHighlighted(widget.page, widget.format);
    if (!hl && (_ads.isDismissed(widget.page, widget.format))) return const SizedBox.shrink();
    final list = _eligible(store);
    final banner = widget.format == AdFormat.banner;
    Widget? box;
    if (list.isEmpty) {
      final s = _ads.activeSettings;
      if (s.emptySlotCard && (hl || _ads.emptyCardTurn(widget.page, widget.format, this))) {
        box = AdEmptyCard(
          email: s.contactEmail,
          whatsapp: s.whatsapp,
          slot: '${widget.page.key}/${widget.format.name}',
          banner: banner,
          onClose: () => _ads.dismiss(widget.page, widget.format),
        );
      }
    } else {
      final rotation = weightedRotation(list);
      final ad = rotation[_index % rotation.length];
      _schedule(ad, list.length);
      final dark = Theme.of(context).brightness == Brightness.dark;
      if (list.length > 1) _prepareNext(rotation[(_index + 1) % rotation.length], dark);
      final files = adDisplayFiles(ad, dark: dark, variantB: _variantB) ?? _ads.filesFor(ad)!;
      box = AdView(
        ad: ad,
        files: files,
        turn: _index,
        banner: banner,
        showQr: AdSlot.isDesktop,
        loopVideo: list.length == 1,
        onCycle: list.length > 1 ? _next : null,
        onClose: () => _ads.dismiss(widget.page, widget.format),
        onOpen: () => _ads.recordClick(ad, variantB: _variantB),
      );
    }
    if (hl) return _highlighted(box);
    if (box == null) return const SizedBox.shrink();
    return _frame(box);
  }

  String? _scrolledFor;

  /// "Sayfada göster": alan pembe kesik çerçeveyle işaretlenir ve ekrana
  /// kaydırılır. Reklam yoksa yerine alanın adı yazan bir kutu çıkar.
  /// (Yalnız yönetim ekranından açıldığında, sahibin cihazında görünür.)
  Widget _highlighted(Widget? box) {
    final banner = widget.format == AdFormat.banner;
    final p = AdPlacement.byKey('${widget.page.key}/${widget.format.name}');
    final title = (p?.title ?? widget.page.label).toUpperCase();
    _ads.highlightShown = true;
    if (_scrolledFor != _ads.highlightKey) {
      _scrolledFor = _ads.highlightKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Scrollable.ensureVisible(context, alignment: 0.35, duration: const Duration(milliseconds: 450));
        }
      });
    }
    final inner =
        box ??
        Container(
          height: banner ? 64 : 112,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEC4899), Color(0xFF9333EA)])),
          child: Row(
            children: [
              Icon(Icons.campaign_rounded, color: Colors.white, size: banner ? 26 : 34),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('REKLAM ALANI · {0}', [title]),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      tr('Reklam yönetimi > Yeni reklam ile bu alana reklam ekleyebilirsiniz (alan {0}).', [
                        p?.no ?? '-',
                      ]),
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
    return Padding(
      padding: widget.padding,
      // heightFactor: 1 → alan yalnız reklam kadar yer kaplar. Yoksa
      // Scaffold.bottomNavigationBar içinde Center tüm ekrana yayılır ve
      // reklam sayfanın tamamını kapatır.
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: banner ? 728 : 720),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(left: 10),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: const BoxDecoration(
                  color: Color(0xFFEC4899),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                ),
                child: Text(
                  tr('REKLAM ALANI · {0} ({1})', [title, p?.no ?? '-']),
                  style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w900),
                ),
              ),
              CustomPaint(
                foregroundPainter: DashedFramePainter(color: const Color(0xFFEC4899), radius: banner ? 12 : 20),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: ClipRRect(borderRadius: BorderRadius.circular(banner ? 9 : 16), child: inner),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _frame(Widget box) {
    final banner = widget.format == AdFormat.banner;
    return Padding(
      padding: widget.padding,
      // heightFactor: 1 → alan yalnız reklam kadar yer kaplar. Yoksa
      // Scaffold.bottomNavigationBar içinde Center tüm ekrana yayılır ve
      // reklam sayfanın tamamını kapatır.
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: banner ? 728 : 720),
          child: ClipRRect(borderRadius: BorderRadius.circular(banner ? 10 : 18), child: box),
        ),
      ),
    );
  }
}

/// Sayfadaki uygun reklamlar (hedef kitle: dil, ülke, sınav grubu).
List<Ad> adsForPage(BuildContext context, AdPage page, AdFormat format) {
  final store = context.findAncestorWidgetOfExactType<ProgressScope>()?.notifier;
  if (store == null) return const [];
  final aud = AdAudience(lang: L10n.code, country: deviceCountry(), institution: store.exam.group, now: DateTime.now());
  final list = AdService.instance.adsFor(page, format, aud);
  return adVideoSupported ? list : list.where((a) => a.type != AdType.video).toList();
}

/// Tam ekran reklam (geçiş reklamı). Yalnız doğal duraklarda çağrılır:
/// deneme sonucu öncesi, günlük paket sonu, hap destesi sonu. Soru
/// çözerken asla çıkmaz. 5 saniye sonra kapatılabilir; günlük sınır ve
/// iki reklam arası süre Reklam yönetimi > Ayarlar'dan.
class AdInterstitial extends StatefulWidget {
  final Ad ad;
  final List<File> files;
  final bool variantB;
  final int closeAfter;
  const AdInterstitial({super.key, required this.ad, required this.files, this.variantB = false, this.closeAfter = 5});

  /// Uygunsa reklamı açar ve kapatılınca döner; uygun değilse hemen döner.
  static Future<void> maybeShow(BuildContext context, AdPage page) async {
    final ads = AdService.instance;
    if (!ads.fullscreenAllowed()) return;
    final list = adsForPage(context, page, AdFormat.fullscreen);
    if (list.isEmpty) return;
    final rotation = weightedRotation(list);
    final ad = rotation[math.Random().nextInt(rotation.length)];
    final b = ads.useVariantB(ad);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final files = adDisplayFiles(ad, dark: dark, variantB: b) ?? ads.filesFor(ad);
    if (files == null) return;
    ads.markFullscreen();
    ads.recordImpression(ad, variantB: b);
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, _, _) => AdInterstitial(ad: ad, files: files, variantB: b),
        transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  State<AdInterstitial> createState() => _AdInterstitialState();
}

class _AdInterstitialState extends State<AdInterstitial> {
  late int _left = widget.closeAfter;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _left--);
      if (_left <= 0) t.cancel();
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canClose = _left <= 0;
    return PopScope(
      canPop: canClose,
      child: Scaffold(
        backgroundColor: const Color(0xFF05070D),
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 52, 12, 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: AdView(
                      ad: widget.ad,
                      files: widget.files,
                      ratio: AdFormat.fullscreen.ratio,
                      showQr: AdSlot.isDesktop,
                      loopVideo: true,
                      onOpen: () => AdService.instance.recordClick(widget.ad, variantB: widget.variantB),
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                end: 10,
                top: 8,
                child: canClose
                    ? Material(
                        color: Colors.white.withValues(alpha: 0.16),
                        shape: const StadiumBorder(),
                        child: InkWell(
                          customBorder: const StadiumBorder(),
                          onTap: () => Navigator.of(context).maybePop(),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  tr('Kapat'),
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.close_rounded, color: Colors.white, size: 18),
                              ],
                            ),
                          ),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Text(
                          tr('{0} sn sonra kapatabilirsin', [_left]),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Sponsorlu hap kartı: hap bilgi destesinde kartların arasına giren,
/// "Sponsorlu" etiketli 4:5 kart. Uygun reklam yoksa hiç yer kaplamaz.
class AdNativeCard extends StatefulWidget {
  final AdPage page;
  final VoidCallback? onContinue;
  const AdNativeCard(this.page, {super.key, this.onContinue});

  /// Destede şimdi sponsorlu kart girsin mi: [shown] kart gösterildikten sonra.
  static bool turn(BuildContext context, AdPage page, int shown) {
    final every = AdService.instance.activeSettings.nativeEvery;
    if (shown <= 0 || every <= 0 || shown % every != 0) return false;
    return adsForPage(context, page, AdFormat.native).isNotEmpty;
  }

  @override
  State<AdNativeCard> createState() => _AdNativeCardState();
}

class _AdNativeCardState extends State<AdNativeCard> {
  Ad? _ad;
  bool _b = false;

  /// "Sayfada göster" ile açıldığında, reklam yoksa alanın yerini gösteren kutu.
  Widget _placeholder(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Row(
        children: [
          Text(tr('Sponsorlu'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
          const Spacer(),
          if (widget.onContinue != null)
            TextButton.icon(
              onPressed: widget.onContinue,
              icon: const Icon(Icons.skip_next_rounded),
              label: Text(tr('Geç')),
            ),
        ],
      ),
      const SizedBox(height: 8),
      Flexible(
        child: AdAreaPlaceholder(format: AdFormat.native, title: tr('Sponsorlu hap kartı')),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final ads = AdService.instance;
    final list = adsForPage(context, widget.page, AdFormat.native);
    if (list.isEmpty) {
      if (!ads.isHighlighted(widget.page, AdFormat.native)) return const SizedBox.shrink();
      return _placeholder(context);
    }
    if (_ad == null || !list.any((a) => a.id == _ad!.id)) {
      final rotation = weightedRotation(list);
      _ad = rotation[math.Random().nextInt(rotation.length)];
      _b = ads.useVariantB(_ad!);
      ads.recordImpression(_ad!, variantB: _b);
    }
    final ad = _ad!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final files = adDisplayFiles(ad, dark: dark, variantB: _b) ?? ads.filesFor(ad);
    if (files == null) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(tr('Sponsorlu'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
            ),
            const Spacer(),
            if (widget.onContinue != null)
              TextButton.icon(
                onPressed: widget.onContinue,
                icon: const Icon(Icons.skip_next_rounded),
                label: Text(tr('Geç')),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Flexible(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AdView(
              ad: ad,
              files: files,
              ratio: AdFormat.native.ratio,
              showQr: AdSlot.isDesktop,
              loopVideo: true,
              onOpen: () => ads.recordClick(ad, variantB: _b),
            ),
          ),
        ),
      ],
    );
  }
}

/// Reklam girilmemiş tam ekran / sponsorlu kart alanını gösteren pembe kutu
/// (yalnız yönetim ekranındaki "Sayfada göster" ile).
class AdAreaPlaceholder extends StatelessWidget {
  final AdFormat format;
  final String title;
  const AdAreaPlaceholder({super.key, required this.format, required this.title});

  @override
  Widget build(BuildContext context) {
    final p = AdPlacement.all.where((x) => x.format == format).firstOrNull;
    return AspectRatio(
      aspectRatio: format.ratio,
      child: CustomPaint(
        foregroundPainter: DashedFramePainter(color: const Color(0xFFEC4899), radius: 24),
        child: Container(
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFFEC4899), Color(0xFF9333EA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.campaign_rounded, color: Colors.white, size: 48),
              const SizedBox(height: 12),
              Text(
                tr('REKLAM ALANI · {0}', [title.toUpperCase()]),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                tr('Boyut {0}. Reklam yönetimi > Yeni reklam ile bu alana reklam ekleyebilirsiniz{1}.', [
                  format.size,
                  p == null ? '' : ' (alan ${p.no})',
                ]),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kesik çizgili yuvarlak çerçeve ("Sayfada göster" ve alan önizlemeleri).
class DashedFramePainter extends CustomPainter {
  final Color color;
  final double radius;
  final double width;
  const DashedFramePainter({required this.color, this.radius = 16, this.width = 2.2});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(width / 2);
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    for (final m in path.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 11) {
        canvas.drawPath(m.extractPath(d, math.min(d + 6, m.length)), p);
      }
    }
  }

  @override
  bool shouldRepaint(DashedFramePainter old) => old.color != color || old.radius != radius;
}

/// Tek bir reklamın görünümü: medya + "Reklam" etiketi, düğme, indirim kodu,
/// geri sayım ve bilgisayarda QR kodu. Cihaz önizlemesinde de kullanılır.
class AdView extends StatefulWidget {
  final Ad ad;
  final List<File> files;
  final bool banner;
  final bool showQr;
  final bool loopVideo;
  final VoidCallback? onCycle;
  final VoidCallback? onClose;

  /// Kaçıncı sıra: aynı reklam art arda gelirse slider/video baştan başlar.
  final int turn;

  /// Bağlantı açılınca (tıklama sayacı).
  final VoidCallback? onOpen;

  /// Geri sayım için "şimdi" (önizlemede sabitlenebilir).
  final DateTime? now;

  /// Biçimin en-boy oranı (tam ekran, sponsorlu kart); boşsa kart/şerit.
  final double? ratio;

  const AdView({
    super.key,
    required this.ad,
    required this.files,
    this.turn = 0,
    this.banner = false,
    this.ratio,
    this.showQr = false,
    this.loopVideo = true,
    this.onCycle,
    this.onClose,
    this.onOpen,
    this.now,
  });

  @override
  State<AdView> createState() => _AdViewState();
}

class _AdViewState extends State<AdView> {
  /// Slider'da şu an ekranda olan görsel (her görselin kendi bağlantısı olabilir).
  int _slide = 0;

  /// Bir önceki reklamın ekrandaki son görseli: video açılana kadar altta kalır.
  File? _before;

  Ad get ad => widget.ad;
  List<File> get files => widget.files;
  bool get banner => widget.banner;
  bool get showQr => widget.showQr;
  bool get loopVideo => widget.loopVideo;
  VoidCallback? get onCycle => widget.onCycle;
  VoidCallback? get onClose => widget.onClose;
  DateTime? get now => widget.now;

  String get _link => ad.linkAt(_slide);

  @override
  void didUpdateWidget(AdView old) {
    super.didUpdateWidget(old);
    if (old.ad.id != ad.id || old.turn != widget.turn) {
      _before = old.ad.type == AdType.video ? null : old.files[_slide.clamp(0, old.files.length - 1)];
    }
    if (old.ad.id != ad.id || old.turn != widget.turn || old.files.length != files.length) _slide = 0;
  }

  Future<void> _open() async {
    final link = _link;
    if (link.isEmpty) return;
    widget.onOpen?.call();
    // Netice'nin kendi sayfalarından uygulamada karşılığı olanlar burada açılır.
    switch (AdInApp.of(link)) {
      case AdInApp.pro:
        await Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => const ProScreen()));
        return;
      case AdInApp.advertise:
        final s = AdService.instance.activeSettings;
        await showAdApplicationForm(context, email: s.contactEmail, whatsapp: s.whatsapp);
        return;
      case null:
        break;
    }
    try {
      await launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final link = _link;
    final file = files.first;
    final media = switch (ad.type) {
      AdType.video =>
        adVideoSupported
            ? _AdVideo(
                key: ValueKey('${ad.id}${file.path}${ad.videoSound}/${widget.turn}'),
                file: file,
                before: _before,
                ad: ad,
                loop: loopVideo && ad.videoLoop,
                onEnd: onCycle ?? () {},
              )
            : const SizedBox.shrink(),
      AdType.slider => AdSlider.files(
        files,
        key: ValueKey('${ad.id}/${ad.style.key}/${files.length}/${widget.turn}'),
        style: ad.style,
        seconds: ad.seconds,
        onCycle: onCycle,
        onChanged: (i) {
          if (mounted && i != _slide) setState(() => _slide = i);
        },
      ),
      AdType.image => AdPicture(file, key: ValueKey(file.path)),
    };
    final countdown = adCountdownText(ad, now ?? DateTime.now());
    final qr = showQr && !banner && link.isNotEmpty;

    return AspectRatio(
      aspectRatio: widget.ratio ?? (banner ? 5 : 16 / 9),
      child: LayoutBuilder(
        builder: (context, box) {
          // Küçük alanlarda öğeler orantılı küçülür.
          final k = (banner ? box.maxHeight / 80 : box.maxWidth / 380).clamp(0.75, 1.35);
          final showCode = ad.code.isNotEmpty && (!banner || box.maxWidth >= 460);
          return Stack(
            fit: StackFit.expand,
            children: [
              Material(
                color: NColors.ink.withValues(alpha: 0.06),
                child: InkWell(
                  onTap: link.isEmpty ? null : _open,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    // Eski reklam solmaz, yenisi üstüne belirir: arada zemin parlamaz.
                    switchOutCurve: const Threshold(0),
                    layoutBuilder: (current, previous) =>
                        Stack(fit: StackFit.expand, children: [...previous, ?current]),
                    child: media,
                  ),
                ),
              ),
              PositionedDirectional(
                start: 6,
                top: 6,
                child: IgnorePointer(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _pill(tr('Reklam'), Colors.black.withValues(alpha: 0.45), 10),
                      if (countdown != null) ...[
                        const SizedBox(width: 5),
                        _pill(countdown, NColors.coral, 10 * k, icon: Icons.timer_outlined),
                      ],
                    ],
                  ),
                ),
              ),
              if (onClose != null)
                PositionedDirectional(
                  end: 2,
                  top: 2,
                  child: Tooltip(
                    message: tr('Reklamı kapat'),
                    child: InkResponse(
                      radius: 18,
                      onTap: onClose,
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.45), shape: BoxShape.circle),
                        child: const Icon(Icons.close_rounded, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              if (ad.cta.isNotEmpty || showCode || qr)
                PositionedDirectional(
                  start: banner ? null : 10 * k,
                  end:
                      (banner
                          ? 34
                          : ad.type == AdType.video
                          ? 40
                          : 10) *
                      k,
                  bottom: banner ? 0 : 10 * k,
                  top: banner ? 0 : null,
                  child: Align(
                    alignment: banner ? AlignmentDirectional.centerEnd : AlignmentDirectional.bottomEnd,
                    child: Row(
                      mainAxisSize: banner ? MainAxisSize.min : MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (showCode) _CodeChip(code: ad.code, scale: k),
                        if (!banner) const Spacer(),
                        if (banner && showCode && ad.cta.isNotEmpty) SizedBox(width: 6 * k),
                        if (ad.cta.isNotEmpty)
                          _CtaPill(label: ad.cta, scale: banner ? k * 0.85 : k, onTap: link.isEmpty ? null : _open),
                        if (qr) ...[SizedBox(width: 8 * k), _QrTile(data: link, size: 62 * k)],
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  static Widget _pill(String text, Color bg, double size, {IconData? icon}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(5)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: size + 2, color: Colors.white), const SizedBox(width: 3)],
        Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: size, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}

/// Görsel üstündeki düğme: zümrüt zemin, daima beyaz yazı.
class _CtaPill extends StatelessWidget {
  final String label;
  final double scale;
  final VoidCallback? onTap;
  const _CtaPill({required this.label, required this.scale, this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: NColors.nightEmerald,
    elevation: 3,
    shape: const StadiumBorder(),
    child: InkWell(
      customBorder: const StadiumBorder(),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14 * scale, vertical: 7 * scale),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              maxLines: 1,
              style: TextStyle(color: Colors.white, fontSize: 13 * scale, fontWeight: FontWeight.w800),
            ),
            SizedBox(width: 4 * scale),
            Icon(Icons.arrow_forward_rounded, size: 15 * scale, color: Colors.white),
          ],
        ),
      ),
    ),
  );
}

/// İndirim kodu: dokununca panoya kopyalanır.
class _CodeChip extends StatelessWidget {
  final String code;
  final double scale;
  const _CodeChip({required this.code, required this.scale});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    elevation: 3,
    borderRadius: BorderRadius.circular(9),
    child: InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: code));
        if (context.mounted) toast(context, tr('Kod kopyalandı: {0}', [code]));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10 * scale, vertical: 6 * scale),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: NColors.coral, width: 1.4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_offer_rounded, size: 14 * scale, color: NColors.coral),
            SizedBox(width: 5 * scale),
            Text(
              code,
              style: TextStyle(color: NColors.ink, fontSize: 13 * scale, fontWeight: FontWeight.w900, letterSpacing: 1),
            ),
            SizedBox(width: 5 * scale),
            Icon(Icons.copy_rounded, size: 13 * scale, color: NColors.ink.withValues(alpha: 0.55)),
          ],
        ),
      ),
    ),
  );
}

/// Bilgisayarda: telefonla okutulacak QR kodu.
class _QrTile extends StatelessWidget {
  final String data;
  final double size;
  const _QrTile({required this.data, required this.size});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tr('Telefonunuzla okutun'),
    child: Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(dimension: size, child: AdQr(data)),
          const SizedBox(height: 2),
          Text(
            tr('Telefonla aç'),
            style: TextStyle(color: NColors.ink, fontSize: math.max(8, size / 7.5), fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}

/// Bağımlılıksız QR çizimi.
class AdQr extends StatelessWidget {
  final String data;
  const AdQr(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    QrImage? img;
    try {
      img = QrImage(QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.M));
    } catch (_) {}
    if (img == null) return const SizedBox.shrink();
    return CustomPaint(painter: _QrPainter(img));
  }
}

class _QrPainter extends CustomPainter {
  final QrImage img;
  _QrPainter(this.img);

  @override
  void paint(Canvas canvas, Size size) {
    final n = img.moduleCount;
    final cell = size.shortestSide / n;
    final p = Paint()..color = NColors.ink;
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (img.isDark(r, c)) canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell + 0.3, cell + 0.3), p);
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.img != img;
}

/// Boş reklam alanı: "Burada reklamınız olsun". "Reklam ver" başvuru
/// formunu açar (isteğe bağlı WhatsApp ve e-posta da formda).
class AdEmptyCard extends StatelessWidget {
  final String email;
  final String whatsapp;

  /// Başvurunun hangi alandan geldiği (ör. home/card).
  final String slot;
  final bool banner;
  final VoidCallback? onClose;
  const AdEmptyCard({
    super.key,
    required this.email,
    this.whatsapp = '',
    this.slot = '',
    this.banner = false,
    this.onClose,
  });

  static const _gradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [NColors.ink, Color(0xFF1E3A8A)],
    ),
  );

  void _apply(BuildContext context) => showAdApplicationForm(context, email: email, whatsapp: whatsapp, slot: slot);

  Widget _close() => PositionedDirectional(
    end: 2,
    top: 2,
    child: InkResponse(
      radius: 18,
      onTap: onClose,
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
        child: const Icon(Icons.close_rounded, size: 14, color: Colors.white),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (banner) {
      return AspectRatio(
        aspectRatio: 5,
        child: LayoutBuilder(
          builder: (context, box) {
            final k = (box.maxHeight / 72).clamp(0.7, 1.3);
            return Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: _gradient,
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(12 * k, 6, 22 * k, 6),
                    child: Row(
                      children: [
                        Icon(Icons.campaign_rounded, color: NColors.amber, size: 26 * k),
                        SizedBox(width: 10 * k),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tr('Burada reklamınız olsun'),
                                style: TextStyle(color: Colors.white, fontSize: 14 * k, fontWeight: FontWeight.w900),
                              ),
                              Text(
                                tr('Öğretmenlere ve kurumlara ulaşın.'),
                                style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 11 * k),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8 * k),
                        _CtaPill(label: tr('Reklam ver'), scale: k * 0.85, onTap: () => _apply(context)),
                      ],
                    ),
                  ),
                ),
                if (onClose != null) _close(),
              ],
            );
          },
        ),
      );
    }
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: LayoutBuilder(
        builder: (context, box) {
          final k = (box.maxWidth / 380).clamp(0.75, 1.35);
          return Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: _gradient,
                child: Padding(
                  padding: EdgeInsets.all(18 * k),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.campaign_rounded, color: NColors.amber, size: 34 * k),
                      SizedBox(height: 8 * k),
                      Flexible(
                        child: Text(
                          tr('Burada reklamınız olsun'),
                          style: TextStyle(color: Colors.white, fontSize: 20 * k, fontWeight: FontWeight.w900),
                        ),
                      ),
                      SizedBox(height: 4 * k),
                      Flexible(
                        child: Text(
                          tr('Öğretmenlere ve kurumlara ulaşın. Bu alan için bize yazın.'),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12.5 * k),
                        ),
                      ),
                      SizedBox(height: 12 * k),
                      _CtaPill(label: tr('Reklam ver'), scale: k, onTap: () => _apply(context)),
                    ],
                  ),
                ),
              ),
              if (onClose != null) _close(),
            ],
          );
        },
      ),
    );
  }
}

/// Reklam başvuru formu (alttan açılan sayfa).
Future<void> showAdApplicationForm(
  BuildContext context, {
  required String email,
  String whatsapp = '',
  String slot = '',
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => AdApplicationForm(email: email, whatsapp: whatsapp, slot: slot),
);

class AdApplicationForm extends StatefulWidget {
  final String email;
  final String whatsapp;
  final String slot;
  const AdApplicationForm({super.key, required this.email, this.whatsapp = '', this.slot = ''});

  @override
  State<AdApplicationForm> createState() => _AdApplicationFormState();
}

class _AdApplicationFormState extends State<AdApplicationForm> {
  final _name = TextEditingController();
  final _company = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _company, _phone, _email, _message]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _send() async {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    final mail = _email.text.trim();
    final msg = _message.text.trim();
    String? err;
    if (name.length < 2) {
      err = tr('Adınızı yazın.');
    } else if (phone.isEmpty && mail.isEmpty) {
      err = tr('Size ulaşabilmemiz için telefon ya da e-posta yazın.');
    } else if (mail.isNotEmpty && !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(mail)) {
      err = tr('E-posta adresini kontrol edin.');
    } else if (phone.isNotEmpty && !RegExp(r'^[0-9+()\-.\s]{6,30}$').hasMatch(phone)) {
      err = tr('Telefon numarasını kontrol edin.');
    } else if (msg.length < 5) {
      err = tr('Kısaca ne tür bir reklam düşündüğünüzü yazın.');
    }
    if (err != null) {
      setState(() => _error = err);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    final res = await AdService.instance.sendApplication(
      AdApplication(
        name: name,
        company: _company.text.trim(),
        phone: phone,
        email: mail,
        message: msg,
        slot: widget.slot,
        lang: L10n.code,
        country: deviceCountry(),
      ),
    );
    if (!mounted) return;
    if (res == null) {
      Navigator.of(context).pop();
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 40),
          title: Text(tr('Başvurunuz alındı')),
          content: Text(tr('Teşekkürler! En kısa sürede size dönüş yapacağız.')),
          actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Tamam')))],
        ),
      );
      return;
    }
    setState(() {
      _sending = false;
      _error = res == 'limit'
          ? tr('Şu an gönderilemedi. Lütfen biraz sonra yeniden deneyin.')
          : tr('Gönderilemedi. İnternet bağlantınızı kontrol edin.');
    });
  }

  Future<void> _mail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: widget.email,
      query: 'subject=${Uri.encodeComponent(tr('Netice Sınav reklam alanı'))}',
    );
    try {
      await launchUrl(uri);
    } catch (_) {}
  }

  Future<void> _whatsapp() async {
    final text = Uri.encodeComponent(tr('Merhaba, Netice Sınav uygulamasında reklam vermek istiyorum.'));
    try {
      await launchUrl(Uri.parse('https://wa.me/${widget.whatsapp}?text=$text'), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65);
    InputDecoration deco(String label, IconData icon) =>
        InputDecoration(labelText: label, prefixIcon: Icon(icon), border: const OutlineInputBorder());
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(Icons.campaign_rounded, color: NColors.amber, size: 30),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tr('Netice Sınav\'da reklam verin'),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  tr('Öğretmenlere ve kurumlara ulaşın. Bilgilerinizi bırakın, size dönüş yapalım.'),
                  style: TextStyle(color: muted),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  decoration: deco(tr('Ad soyad'), Icons.person_outline_rounded),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _company,
                  textCapitalization: TextCapitalization.words,
                  decoration: deco(tr('Firma ya da kurum (isteğe bağlı)'), Icons.storefront_outlined),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: deco(tr('Telefon'), Icons.phone_outlined),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: deco(tr('E-posta'), Icons.alternate_email_rounded),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _message,
                  minLines: 3,
                  maxLines: 6,
                  maxLength: 1000,
                  decoration: deco(tr('Mesajınız'), Icons.chat_bubble_outline_rounded),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _error!,
                      style: const TextStyle(color: NColors.coral, fontWeight: FontWeight.w700),
                    ),
                  ),
                Text(
                  tr(
                    'Bilgileriniz yalnız size dönüş yapmak için Netice ekibine iletilir, başka bir amaçla kullanılmaz ve en geç bir yıl içinde silinir.',
                  ),
                  style: TextStyle(color: muted, fontSize: 12),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: NColors.nightEmerald,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _sending ? null : _send,
                  icon: _sending
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.send_rounded),
                  label: Text(tr('Gönder')),
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      onPressed: _mail,
                      icon: const Icon(Icons.mail_outline_rounded, size: 18),
                      label: Text(widget.email),
                    ),
                    if (widget.whatsapp.isNotEmpty)
                      TextButton.icon(
                        onPressed: _whatsapp,
                        icon: const Icon(Icons.chat_rounded, size: 18),
                        label: const Text('WhatsApp'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Alt kenardaki şerit reklam (Scaffold.bottomNavigationBar için).
class AdBannerBar extends StatelessWidget {
  final AdPage page;
  const AdBannerBar(this.page, {super.key});

  @override
  Widget build(BuildContext context) =>
      SafeArea(top: false, child: AdSlot.banner(page, padding: const EdgeInsets.fromLTRB(12, 6, 12, 8)));
}

/// Kendi alt düğme çubuğu olan sayfalarda şerit reklam: çubuğun hemen üstünde.
/// [child] boşsa [AdBannerBar] gibi davranır.
class AdBottomBar extends StatelessWidget {
  final AdPage page;
  final Widget? child;
  const AdBottomBar({super.key, required this.page, this.child});

  @override
  Widget build(BuildContext context) {
    final c = child;
    if (c == null) return AdBannerBar(page);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdSlot.banner(page, padding: const EdgeInsets.fromLTRB(12, 6, 12, 2)),
        c,
      ],
    );
  }
}

/// Reklam görseli. Oranı alana uyuyorsa alanı doldurur; uymuyorsa (ör. dikey
/// alanda yatay görsel) kesilmeden sığar, kenarlar bulanık devamıyla dolar.
class AdPicture extends StatefulWidget {
  final File file;
  const AdPicture(this.file, {super.key});

  /// Görselin en çok bu kadarı kesilebilir; fazlasında sığdırılır.
  static const maxCrop = 0.12;

  @override
  State<AdPicture> createState() => _AdPictureState();
}

class _AdPictureState extends State<AdPicture> {
  ImageStream? _stream;
  double? _ratio;
  late final _listener = ImageStreamListener((info, sync) {
    final r = info.image.width / info.image.height;
    info.dispose();
    if (r == _ratio) return;
    _ratio = r;
    if (!sync && mounted) setState(() {});
  }, onError: (_, _) {});

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(AdPicture old) {
    super.didUpdateWidget(old);
    if (old.file.path != widget.file.path) _resolve();
  }

  void _resolve() {
    final s = FileImage(widget.file).resolve(createLocalImageConfiguration(context));
    if (s.key == _stream?.key) return;
    _stream?.removeListener(_listener);
    _stream = s..addListener(_listener);
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  Widget _image(BoxFit fit) => Image.file(
    widget.file,
    fit: fit,
    gaplessPlayback: true,
    errorBuilder: (_, _, _) => const SizedBox.shrink(),
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final r = _ratio;
      final area = box.biggest.aspectRatio;
      final crop = r == null || !box.biggest.isFinite || area <= 0 ? 0 : 1 - math.min(r / area, area / r);
      if (crop <= AdPicture.maxCrop) return SizedBox.expand(child: _image(BoxFit.cover));
      return RepaintBoundary(
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 22, sigmaY: 22, tileMode: TileMode.clamp),
                child: _image(BoxFit.cover),
              ),
              const ColoredBox(color: Color(0x26000000)),
              _image(BoxFit.contain),
            ],
          ),
        ),
      );
    },
  );
}

/// Birden çok görseli [seconds] saniyede bir, seçilen geçişle değiştiren slider.
/// Son görselden sonra [onCycle] çağrılır (başka reklam varsa ona geçilir),
/// yoksa başa döner.
class AdSlider extends StatefulWidget {
  final List<Widget> items;
  final SlideStyle style;
  final int seconds;
  final VoidCallback? onCycle;
  final bool dots;

  /// Ekrandaki görsel değişince sırası (görsele özel bağlantı için).
  final ValueChanged<int>? onChanged;
  const AdSlider({
    super.key,
    required this.items,
    required this.style,
    this.seconds = 3,
    this.onCycle,
    this.dots = true,
    this.onChanged,
  });

  AdSlider.files(
    List<File> files, {
    Key? key,
    required SlideStyle style,
    int seconds = 3,
    VoidCallback? onCycle,
    bool dots = true,
    ValueChanged<int>? onChanged,
  }) : this(
         key: key,
         items: [
           for (final f in files) AdPicture(f),
         ],
         style: style,
         seconds: seconds,
         onCycle: onCycle,
         dots: dots,
         onChanged: onChanged,
       );

  @override
  State<AdSlider> createState() => _AdSliderState();
}

class _AdSliderState extends State<AdSlider> with SingleTickerProviderStateMixin {
  int _i = 0;
  int? _prev;
  Timer? _timer;
  late final AnimationController _c =
      AnimationController(
        vsync: this,
        duration: Duration(milliseconds: widget.style == SlideStyle.flip ? 700 : 600),
      )..addStatusListener((st) {
        if (st == AnimationStatus.completed && mounted) setState(() => _prev = null);
      });

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _prepareNext();
  }

  /// Sıradaki görseli önceden açar; yoksa ilk turda geçiş boş kutuyla başlar.
  void _prepareNext() {
    final n = widget.items.length;
    if (n < 2) return;
    final next = widget.items[(_i + 1) % n];
    final image = switch (next) {
      AdPicture(:final file) => FileImage(file),
      Image(:final image) => image,
      _ => null,
    };
    if (image != null) precacheImage(image, context, onError: (_, _) {});
  }

  @override
  void didUpdateWidget(AdSlider old) {
    super.didUpdateWidget(old);
    if (old.seconds != widget.seconds || old.items.length != widget.items.length) {
      _i = _i % widget.items.length;
      _prev = null;
      _start();
      _prepareNext();
    }
  }

  void _start() {
    _timer?.cancel();
    if (widget.items.length < 2) return;
    _timer = Timer.periodic(Duration(seconds: widget.seconds.clamp(2, 60)), (_) {
      if (!mounted || !TickerMode.valuesOf(context).enabled) return;
      if (_i == widget.items.length - 1 && widget.onCycle != null) {
        _timer?.cancel();
        widget.onCycle!();
        return;
      }
      setState(() {
        _prev = _i;
        _i = (_i + 1) % widget.items.length;
      });
      _c.forward(from: 0);
      _prepareNext();
      widget.onChanged?.call(_i);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  Widget _item(int k) => KeyedSubtree(
    key: ValueKey(k),
    child: SizedBox.expand(child: widget.items[k]),
  );

  /// Geçişin [t] (0→1) anındaki görünümü.
  List<Widget> _frame(double t, Widget out, Widget inc) {
    Widget flip(Widget w, double angle) => Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.0015)
        ..rotateY(angle),
      child: w,
    );
    switch (widget.style) {
      case SlideStyle.slide:
        return [
          FractionalTranslation(translation: Offset(-t, 0), child: out),
          FractionalTranslation(translation: Offset(1 - t, 0), child: inc),
        ];
      case SlideStyle.vertical:
        return [
          FractionalTranslation(translation: Offset(0, -t), child: out),
          FractionalTranslation(translation: Offset(0, 1 - t), child: inc),
        ];
      case SlideStyle.fade:
        return [out, Opacity(opacity: t, child: inc)];
      case SlideStyle.zoom:
        return [
          out,
          Opacity(
            opacity: t,
            child: Transform.scale(scale: 1.18 - 0.18 * t, child: inc),
          ),
        ];
      case SlideStyle.flip:
        return [
          Container(color: Colors.black.withValues(alpha: 0.08)),
          if (t < 0.5) flip(out, -t * math.pi) else flip(inc, (1 - t) * math.pi),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.items.length;
    if (n == 0) return const SizedBox.shrink();
    final i = _i % n;
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRect(
          child: AnimatedBuilder(
            animation: _c,
            builder: (_, _) {
              final prev = _prev;
              if (prev == null || !_c.isAnimating) return Stack(fit: StackFit.expand, children: [_item(i)]);
              final t = Curves.easeInOutCubic.transform(_c.value);
              return Stack(fit: StackFit.expand, children: _frame(t, _item(prev % n), _item(i)));
            },
          ),
        ),
        if (widget.dots && n > 1)
          PositionedDirectional(
            bottom: 6,
            start: 0,
            end: 0,
            child: IgnorePointer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var k = 0; k < n; k++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      width: k == i ? 16 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: k == i ? 0.95 : 0.55),
                        borderRadius: BorderRadius.circular(3),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 3)],
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Sessiz, kendiliğinden başlayan video. Ses düğmesiyle açılır; sayfa
/// arkada kalınca durur.
/// "#RRGGBB" → renk (hatalıysa siyah).
Color adHexColor(String hex) {
  final v = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return v == null || hex.length != 7 ? Colors.black : Color(0xFF000000 | v);
}

class _AdVideo extends StatefulWidget {
  final File file;
  final Ad ad;
  final bool loop;
  final VoidCallback onEnd;

  /// Video açılana kadar gösterilecek görsel (önceki reklamın son karesi).
  final File? before;
  const _AdVideo({
    super.key,
    required this.file,
    required this.ad,
    required this.loop,
    required this.onEnd,
    this.before,
  });

  /// Bu cihazda açılamayan dosyalar: sıraya bir daha alınmaz.
  static final Set<String> broken = {};

  @override
  State<_AdVideo> createState() => _AdVideoState();
}

class _AdVideoState extends State<_AdVideo> {
  VideoPlayerController? _c;
  late bool _muted = !widget.ad.videoSound;
  bool _ended = false;
  bool _failed = false;

  /// İlk kare geldi: alttaki bekleme görseli artık gerekmez.
  bool _rolling = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void didUpdateWidget(_AdVideo old) {
    super.didUpdateWidget(old);
    final c = _c;
    if (c == null || old.loop == widget.loop) return;
    // Listeye reklam eklenince/çıkınca: döngü ↔ tek oynatma.
    c.setLooping(widget.loop);
    if (widget.loop && _ended) {
      _ended = false;
      _sync();
    }
  }

  Future<void> _init() async {
    final c = VideoPlayerController.file(widget.file, videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    try {
      await c.initialize();
      await c.setVolume(_muted ? 0 : 1);
      await c.setLooping(widget.loop);
      if (!mounted) {
        await c.dispose();
        return;
      }
      c.addListener(_tick);
      setState(() => _c = c);
      _sync();
    } catch (_) {
      // Bozuk oynatıcının kapanması beklenmez: takılırsa sıra kilitlenirdi.
      unawaited(c.dispose().catchError((_) {}));
      if (mounted) {
        _AdVideo.broken.add(widget.file.path);
        setState(() => _failed = true);
        widget.onEnd();
        // Tek reklamsa sıra ilerlemez; alan boş kutu kalmasın diye yenilenir.
        AdService.instance.touch();
      }
    }
  }

  void _tick() {
    final c = _c;
    if (c == null || !mounted) return;
    final v = c.value;
    if (!_rolling && v.position > Duration.zero) setState(() => _rolling = true);
    if (!widget.loop &&
        !_ended &&
        v.duration > Duration.zero &&
        v.position >= v.duration - const Duration(milliseconds: 150)) {
      _ended = true;
      widget.onEnd();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  /// Sayfa görünmüyorsa (üstüne başka sayfa açıldıysa) durdur.
  void _sync() {
    final c = _c;
    if (c == null) return;
    if (TickerMode.valuesOf(context).enabled) {
      if (!c.value.isPlaying) c.play();
    } else if (c.value.isPlaying) {
      c.pause();
    }
  }

  @override
  void dispose() {
    _c?.removeListener(_tick);
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    if (_failed) return const SizedBox.shrink();
    final before = widget.before;
    final still = before == null ? null : AdPicture(before);
    if (c == null) {
      return still ??
          const Center(child: SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 2)));
    }
    final ad = widget.ad;
    final size = c.value.size.isEmpty ? const Size(16, 9) : c.value.size;
    Widget video(BoxFit fit, {Alignment align = Alignment.center}) => ClipRect(
      child: FittedBox(
        fit: fit,
        alignment: align,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(width: size.width, height: size.height, child: VideoPlayer(c)),
      ),
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        if (!_rolling) ?still,
        switch (ad.videoFit) {
          VideoFit.cover => video(BoxFit.cover, align: Alignment(ad.videoFocus.x, ad.videoFocus.y)),
          VideoFit.stretch => video(BoxFit.fill),
          VideoFit.color => ColoredBox(color: adHexColor(ad.videoBg), child: video(BoxFit.contain)),
          VideoFit.blur => Stack(
            fit: StackFit.expand,
            children: [
              ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18, tileMode: TileMode.clamp),
                child: video(BoxFit.cover),
              ),
              const ColoredBox(color: Color(0x33000000)),
              video(BoxFit.contain),
            ],
          ),
        },
        // "Dokununca sesli": sessizken ilk dokunuş sesi açar (bağlantı açılmaz).
        if (ad.videoTapSound && _muted)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() => _muted = false);
                c.setVolume(1);
              },
            ),
          ),
        PositionedDirectional(
          end: 6,
          bottom: 6,
          child: InkResponse(
            radius: 18,
            onTap: () {
              setState(() => _muted = !_muted);
              c.setVolume(_muted ? 0 : 1);
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.45), shape: BoxShape.circle),
              child: Icon(_muted ? Icons.volume_off_rounded : Icons.volume_up_rounded, size: 16, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
