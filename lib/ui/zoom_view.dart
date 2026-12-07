import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../core/error_text.dart';
import '../core/pdf_pages.dart';
import '../l10n/l10n.dart';
import 'theme.dart';

/// Belge ve rapor ekranlarında ortak yakınlaştırma araçları.
///
/// * Köşedeki küçük düğme grubu: Küçült (−), yüzde (dokununca sığdır),
///   Büyüt (+) ve Sığdır.
/// * Telefonda iki parmakla, masaüstünde Ctrl (Mac'te Cmd) + fare tekerleği
///   ve Ctrl + / Ctrl − / Ctrl 0 ile yakınlaştırma.
/// * Çift dokunma: sığdırılmışsa büyütür, büyütülmüşse sığdırır.

const double kZoomMin = 0.5;
const double kZoomMax = 5;
const double _step = 1.25;

double _clampZoom(double z) => z.clamp(kZoomMin, kZoomMax).toDouble();

bool get _ctrlDown {
  final k = HardwareKeyboard.instance;
  return k.isControlPressed || k.isMetaPressed;
}

/// Köşede duran −  %100  +  ⤢ düğme grubu.
class ZoomControls extends StatelessWidget {
  final double zoom;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onFit;
  final bool? canZoomIn;
  final bool? canZoomOut;

  const ZoomControls(
      {super.key, required this.zoom, required this.onZoomIn, required this.onZoomOut, required this.onFit, this.canZoomIn, this.canZoomOut});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Gündüz lacivert zemin + beyaz, gece koyu kart zemini + açık yazı.
    final bg = dark ? NColors.darkSurface : NColors.ink;
    final fg = dark ? NColors.nightInk : Colors.white;
    final pct = (zoom * 100).round();
    Widget btn(IconData icon, String tip, VoidCallback? onTap) => IconButton(
          tooltip: tip,
          onPressed: onTap,
          icon: Icon(icon, size: 22),
          color: fg,
          disabledColor: fg.withValues(alpha: 0.35),
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        );
    return Material(
      color: bg.withValues(alpha: 0.94),
      elevation: 6,
      shadowColor: Colors.black45,
      shape: StadiumBorder(side: BorderSide(color: dark ? Colors.white24 : Colors.transparent)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          btn(Icons.remove_rounded, tr('Belgeyi küçült'), (canZoomOut ?? zoom > kZoomMin + 0.001) ? onZoomOut : null),
          Tooltip(
            message: tr('Ekrana sığdır'),
            child: InkWell(
              onTap: onFit,
              customBorder: const StadiumBorder(),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 52, minHeight: 40),
                child: Center(
                  child: Text(L10n.percent(pct),
                      style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 13, fontFeatures: const [FontFeature.tabularFigures()])),
                ),
              ),
            ),
          ),
          btn(Icons.add_rounded, tr('Belgeyi büyüt'), (canZoomIn ?? zoom < kZoomMax - 0.001) ? onZoomIn : null),
          Container(width: 1, height: 22, margin: const EdgeInsets.symmetric(horizontal: 2), color: fg.withValues(alpha: 0.25)),
          btn(Icons.fit_screen_rounded, tr('Ekrana sığdır'), onFit),
        ]),
      ),
    );
  }
}

/// Ctrl/Cmd + (+, −, 0) kısayolları.
class ZoomShortcuts extends StatelessWidget {
  final Widget child;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onFit;
  const ZoomShortcuts({super.key, required this.child, required this.onZoomIn, required this.onZoomOut, required this.onFit});

  @override
  Widget build(BuildContext context) {
    final map = <ShortcutActivator, VoidCallback>{};
    for (final mod in const [(true, false), (false, true)]) {
      SingleActivator a(LogicalKeyboardKey k, {bool shift = false}) =>
          SingleActivator(k, control: mod.$1, meta: mod.$2, shift: shift);
      map[a(LogicalKeyboardKey.equal)] = onZoomIn;
      map[a(LogicalKeyboardKey.equal, shift: true)] = onZoomIn;
      map[a(LogicalKeyboardKey.add)] = onZoomIn;
      map[a(LogicalKeyboardKey.add, shift: true)] = onZoomIn;
      map[a(LogicalKeyboardKey.numpadAdd)] = onZoomIn;
      map[a(LogicalKeyboardKey.minus)] = onZoomOut;
      map[a(LogicalKeyboardKey.numpadSubtract)] = onZoomOut;
      map[a(LogicalKeyboardKey.digit0)] = onFit;
      map[a(LogicalKeyboardKey.numpad0)] = onFit;
    }
    return CallbackShortcuts(bindings: map, child: Focus(autofocus: true, child: child));
  }
}

/// Düğme grubunu içeriğin alt köşesine yerleştirir.
class _WithControls extends StatelessWidget {
  final Widget child;
  final Widget controls;
  const _WithControls({required this.child, required this.controls});

  @override
  Widget build(BuildContext context) => Stack(children: [
        Positioned.fill(child: child),
        PositionedDirectional(end: 14, bottom: 14, child: SafeArea(top: false, left: false, right: false, child: controls)),
      ]);
}

// ————————————————————————————————————————————— PDF sayfaları

/// PDF önizlemesinin (printing) sayfa listesi: yakınlaştırılabilir.
/// `PdfPreview.builder(pagesBuilder: (c, pages) => ZoomablePdfPages(pages: pages))`
class ZoomablePdfPages extends StatefulWidget {
  /// Sayfa sayısı.
  final int pageCount;

  /// [i]. sayfanın en/boy oranı (çizilmemiş sayfalar için de yer ayrılır).
  final double Function(int i) aspectRatioOf;

  /// [i]. sayfanın içeriği (görüntü ya da yükleniyor göstergesi).
  final Widget Function(BuildContext context, int i) pageBuilder;
  final double maxPageWidth;
  final BoxDecoration? pageDecoration;

  /// Önceden çizilmiş sayfalar (printing [PdfPreview] çıktısı).
  ZoomablePdfPages({super.key, required List<PdfPreviewPageData> pages, this.maxPageWidth = 820, this.pageDecoration})
      : pageCount = pages.length,
        aspectRatioOf = ((i) => pages[i].aspectRatio),
        pageBuilder = ((context, i) =>
            Image(image: pages[i].image, fit: BoxFit.fill, filterQuality: FilterQuality.medium, gaplessPlayback: true));

  /// Sayfalar ekrana geldikçe çizilir ([ZoomPdfPreview]); uzun belgelerde
  /// bellek yalnız görünen sayfalar kadar kullanılır.
  const ZoomablePdfPages.lazy({
    super.key,
    required this.pageCount,
    required this.aspectRatioOf,
    required this.pageBuilder,
    this.maxPageWidth = 820,
    this.pageDecoration,
  });

  /// Yakınlaştırınca bulanık olmasın diye sayfalar daha yüksek çözünürlükte çizilir.
  static double dpiFor(BuildContext context, {double maxPageWidth = 820}) {
    final mq = MediaQuery.of(context);
    final w = math.min(mq.size.width - 32, maxPageWidth) * mq.devicePixelRatio;
    final base = w / PdfPageFormat.a4.width * 72;
    return base.clamp(170, 240).toDouble();
  }

  @override
  State<ZoomablePdfPages> createState() => _ZoomablePdfPagesState();
}

class _ZoomablePdfPagesState extends State<ZoomablePdfPages> {
  final _v = ScrollController();
  final _h = ScrollController();
  double _zoom = 1;

  // İki parmakla yakınlaştırma (dokunma noktaları elle izlenir; liste kaydırması
  // ile yarışmasın).
  final _touches = <int, Offset>{};
  double? _pinchStartDist;
  double _pinchStartZoom = 1;

  static const _pad = 12.0;
  static const _gap = 14.0;

  @override
  void dispose() {
    _v.dispose();
    _h.dispose();
    super.dispose();
  }

  double _fitWidth(double viewport) => math.max(120, math.min(viewport - 2 * _pad, widget.maxPageWidth));

  /// [focal] görünüm içindeki nokta (yoksa orta) yerinde kalacak biçimde yakınlaştır.
  void _setZoom(double z, {Offset? focal, Size? viewport}) {
    z = _clampZoom(z);
    if ((z - _zoom).abs() < 0.0005) return;
    final ratio = z / _zoom;
    final size = viewport ?? (context.size ?? Size.zero);
    final f = focal ?? Offset(size.width / 2, size.height / 2);
    final vx = _h.hasClients ? _h.offset : 0.0;
    final vy = _v.hasClients ? _v.offset : 0.0;
    setState(() => _zoom = z);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_v.hasClients) {
        final p = _v.position;
        _v.jumpTo(((vy + f.dy) * ratio - f.dy).clamp(p.minScrollExtent, p.maxScrollExtent));
      }
      if (_h.hasClients) {
        final p = _h.position;
        _h.jumpTo(((vx + f.dx) * ratio - f.dx).clamp(p.minScrollExtent, p.maxScrollExtent));
      }
    });
  }

  void _zoomIn() => _setZoom(_zoom * _step);
  void _zoomOut() => _setZoom(_zoom / _step);
  void _fit() => _setZoom(1);

  void _onSignal(PointerSignalEvent e, Size viewport, Offset origin) {
    if (e is! PointerScrollEvent || !_ctrlDown) return;
    GestureBinding.instance.pointerSignalResolver.register(e, (ev) {
      final s = ev as PointerScrollEvent;
      final dy = s.scrollDelta.dy;
      if (dy == 0) return;
      _setZoom(_zoom * math.exp(-dy / 600), focal: s.position - origin, viewport: viewport);
    });
  }

  double get _pinchDist {
    final p = _touches.values.toList();
    return (p[0] - p[1]).distance;
  }

  @override
  Widget build(BuildContext context) {
    final controls = ZoomControls(zoom: _zoom, onZoomIn: _zoomIn, onZoomOut: _zoomOut, onFit: _fit);
    return ZoomShortcuts(
      onZoomIn: _zoomIn,
      onZoomOut: _zoomOut,
      onFit: _fit,
      child: _WithControls(
        controls: controls,
        child: LayoutBuilder(builder: (context, box) {
          final viewport = box.biggest;
          final pageW = _fitWidth(viewport.width) * _zoom;
          final contentW = math.max(viewport.width, pageW + 2 * _pad);
          return Listener(
            onPointerDown: (e) {
              if (e.kind != PointerDeviceKind.touch) return;
              _touches[e.pointer] = e.localPosition;
              if (_touches.length == 2) {
                _pinchStartDist = _pinchDist;
                _pinchStartZoom = _zoom;
                setState(() {}); // kaydırmayı durdur
              }
            },
            onPointerMove: (e) {
              if (!_touches.containsKey(e.pointer)) return;
              _touches[e.pointer] = e.localPosition;
              final start = _pinchStartDist;
              if (_touches.length == 2 && start != null && start > 0) {
                final p = _touches.values.toList();
                _setZoom(_pinchStartZoom * _pinchDist / start, focal: (p[0] + p[1]) / 2, viewport: viewport);
              }
            },
            onPointerUp: (e) => _endTouch(e.pointer),
            onPointerCancel: (e) => _endTouch(e.pointer),
            child: GestureDetector(
              onDoubleTapDown: (d) => _lastTap = d.localPosition,
              onDoubleTap: () => _zoom > 1.05 ? _fit() : _setZoom(2, focal: _lastTap, viewport: viewport),
              child: Scrollbar(
                controller: _h,
                notificationPredicate: (n) => n.depth == 0 && n.metrics.axis == Axis.horizontal,
                child: SingleChildScrollView(
                  controller: _h,
                  scrollDirection: Axis.horizontal,
                  physics: _touches.length >= 2 ? const NeverScrollableScrollPhysics() : null,
                  child: SizedBox(
                    width: contentW,
                    height: viewport.height,
                    child: Scrollbar(
                      controller: _v,
                      child: ListView.builder(
                        controller: _v,
                        physics: _touches.length >= 2 ? const NeverScrollableScrollPhysics() : null,
                        padding: const EdgeInsets.fromLTRB(_pad, _pad, _pad, 84),
                        itemCount: widget.pageCount,
                        itemBuilder: (context, i) {
                          return Listener(
                            onPointerSignal: (e) => _onSignal(e, viewport, _viewportOrigin()),
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: i == widget.pageCount - 1 ? 0 : _gap),
                              child: Center(
                                child: SizedBox(
                                  width: pageW,
                                  child: AspectRatio(
                                    aspectRatio: widget.aspectRatioOf(i),
                                    child: DecoratedBox(
                                      decoration: widget.pageDecoration ??
                                          BoxDecoration(color: Colors.white, boxShadow: [
                                            BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 14, offset: const Offset(0, 4)),
                                          ]),
                                      child: ClipRRect(
                                        borderRadius: widget.pageDecoration?.borderRadius ?? BorderRadius.zero,
                                        child: widget.pageBuilder(context, i),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Offset? _lastTap;

  /// Bu durum nesnesinin (görünümün) ekrandaki sol üst köşesi.
  Offset _viewportOrigin() {
    final box = context.findRenderObject();
    return box is RenderBox && box.hasSize ? box.localToGlobal(Offset.zero) : Offset.zero;
  }

  void _endTouch(int pointer) {
    if (_touches.remove(pointer) == null) return;
    if (_touches.length < 2 && _pinchStartDist != null) {
      _pinchStartDist = null;
      setState(() {}); // kaydırma yeniden açılsın
    }
  }
}

/// Hazır yakınlaştırılabilir PDF önizlemesi: alttaki Yazdır / Paylaş
/// çubuğu ve [ZoomablePdfPages] sayfaları.
///
/// printing paketinin [PdfPreview]'u belgenin bütün sayfalarını aynı anda
/// çizer; telefonda her sayfa çizilirken 10–20 MB ham görüntü belleğe
/// gelir ve uzun belgelerde (ör. bütün notlardan çalışma föyü) uygulama
/// "Out of Memory" hatası verir. Burada belge bir kez üretilir, sayfalar
/// ekrana geldikçe tek tek çizilir ve yalnız son [_keepPages] sayfa
/// bellekte tutulur.
class ZoomPdfPreview extends StatefulWidget {
  final LayoutCallback makePdf;
  final String? pdfFileName;
  final PdfPageFormat? initialPageFormat;
  final double maxPageWidth;
  final BoxDecoration? scrollViewDecoration;
  final BoxDecoration? pageDecoration;
  final PdfActionBarTheme actionBarTheme;
  final Widget? loadingWidget;

  const ZoomPdfPreview({
    super.key,
    required this.makePdf,
    this.pdfFileName,
    this.initialPageFormat,
    this.maxPageWidth = 820,
    this.scrollViewDecoration,
    this.pageDecoration,
    this.actionBarTheme = const PdfActionBarTheme(),
    this.loadingWidget,
  });

  @override
  State<ZoomPdfPreview> createState() => _ZoomPdfPreviewState();
}

/// Bellekte tutulan en çok çizilmiş sayfa (PNG) sayısı.
const _keepPages = 16;

int? _countPages(Uint8List b) => pdfPageCount(b);

class _ZoomPdfPreviewState extends State<ZoomPdfPreview> {
  Uint8List? _bytes;
  int _count = 0;
  Object? _error;
  PrintingInfo? _info;
  double _dpi = 170;

  final _images = <int, MemoryImage>{};
  final _aspects = <int, double>{};
  final _failed = <int>{};

  /// Ekranda (ya da hemen yakınında) olup henüz çizilmemiş sayfalar.
  final _wanted = <int>{};
  bool _working = false;
  int _lastShown = 0;

  PdfPageFormat get _format => widget.initialPageFormat ?? PdfPageFormat.a4;

  @override
  void initState() {
    super.initState();
    _load();
    Printing.info().then((i) {
      if (mounted) setState(() => _info = i);
    }).ignore();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _dpi = ZoomablePdfPages.dpiFor(context, maxPageWidth: widget.maxPageWidth);
  }

  @override
  void dispose() {
    for (final im in _images.values) {
      im.evict().ignore();
    }
    _images.clear();
    _wanted.clear();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final b = await widget.makePdf(_format);
      // Büyük belgelerde sayma ayrı iş parçacığında (ekran donmasın).
      var n = (b.length < 4 << 20 ? _countPages(b) : await compute(_countPages, b)) ?? 0;
      if (n <= 0) {
        // Sayfa sayısı okunamadı: çok düşük çözünürlükte bir kez çizerek say.
        var k = 0;
        await for (final r in Printing.raster(b, dpi: 6)) {
          _aspects[k++] = r.width / r.height;
        }
        n = k;
      }
      if (!mounted) return;
      setState(() {
        _bytes = b;
        _count = n;
      });
    } catch (e, s) {
      _report(e, s, 'while generating a PDF');
      if (mounted) setState(() => _error = e);
    }
  }

  void _report(Object e, StackTrace s, String what) => FlutterError.reportError(
      FlutterErrorDetails(exception: e, stack: s, library: 'netice', context: ErrorDescription(what)));

  void _want(int i) {
    if (_images.containsKey(i) || _failed.contains(i)) return;
    _wanted.add(i);
    _pump();
  }

  Future<void> _pump() async {
    final bytes = _bytes;
    if (_working || bytes == null) return;
    _working = true;
    try {
      while (mounted && _wanted.isNotEmpty) {
        final i = _wanted.first;
        _wanted.remove(i);
        if (_images.containsKey(i)) continue;
        try {
          final r = await Printing.raster(bytes, pages: [i], dpi: _dpi).first;
          final png = await r.toPng();
          if (!mounted) return;
          setState(() {
            _images[i] = MemoryImage(png);
            _aspects[i] = r.width / r.height;
            _lastShown = i;
            _trim();
          });
        } catch (e, s) {
          _report(e, s, 'while rastering page $i');
          if (!mounted) return;
          setState(() => _failed.add(i));
        }
      }
    } finally {
      _working = false;
    }
  }

  /// Bellekte en çok [_keepPages] sayfa kalsın: son çizilen sayfaya en
  /// uzak olanlar bırakılır (yeniden görününce tekrar çizilir).
  void _trim() {
    while (_images.length > _keepPages) {
      final far = _images.keys.reduce((a, b) => (a - _lastShown).abs() >= (b - _lastShown).abs() ? a : b);
      _images.remove(far)?.evict().ignore();
    }
  }

  Future<void> _print() async {
    final b = _bytes;
    if (b == null) return;
    await Printing.layoutPdf(onLayout: (_) async => b, name: widget.pdfFileName ?? 'document.pdf', format: _format);
  }

  Future<void> _share(BuildContext btn) async {
    final b = _bytes;
    if (b == null) return;
    final box = btn.findRenderObject();
    Rect? bounds;
    if (box is RenderBox && box.hasSize) bounds = box.localToGlobal(Offset.zero) & box.size;
    await Printing.sharePdf(bytes: b, filename: widget.pdfFileName ?? 'document.pdf', bounds: bounds);
  }

  Widget _body(BuildContext context) {
    final err = _error;
    if (err != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.error_outline_rounded, size: 40, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 12),
            Text(tr('Önizleme hazırlanamadı: {0}', [errorText(err)]), textAlign: TextAlign.center),
          ]),
        ),
      );
    }
    if (_bytes == null) return widget.loadingWidget ?? const Center(child: CircularProgressIndicator());
    final fallback = _format.width / _format.height;
    return ZoomablePdfPages.lazy(
      pageCount: _count,
      maxPageWidth: widget.maxPageWidth,
      pageDecoration: widget.pageDecoration,
      aspectRatioOf: (i) => _aspects[i] ?? (i > 0 ? _aspects[i - 1] : null) ?? fallback,
      pageBuilder: (context, i) => _PageSlot(
        index: i,
        image: _images[i],
        failed: _failed.contains(i),
        onNeed: _want,
        onGone: _wanted.remove,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bar = widget.actionBarTheme;
    final theme = Theme.of(context);
    final ready = _bytes != null;
    final actions = <Widget>[
      if (_info?.canPrint ?? false)
        IconButton(icon: const Icon(Icons.print), tooltip: tr('Yazdır'), onPressed: ready ? _print : null),
      if (_info?.canShare ?? false)
        Builder(
          builder: (btn) => IconButton(icon: const Icon(Icons.share), tooltip: tr('Paylaş'), onPressed: ready ? () => _share(btn) : null),
        ),
    ];
    return DecoratedBox(
      decoration: widget.scrollViewDecoration ?? const BoxDecoration(),
      child: Column(children: [
        Expanded(child: _body(context)),
        if (actions.isNotEmpty)
          IconTheme.merge(
            data: IconThemeData(color: bar.iconColor ?? theme.primaryIconTheme.color ?? Colors.white),
            child: Material(
              elevation: bar.elevation,
              color: bar.backgroundColor ?? theme.primaryColor,
              textStyle: bar.textStyle,
              child: SizedBox(
                width: double.infinity,
                height: bar.height,
                child: SafeArea(
                  child: Wrap(
                    spacing: bar.actionSpacing,
                    alignment: bar.alignment,
                    runAlignment: bar.runAlignment,
                    crossAxisAlignment: bar.crossAxisAlignment,
                    children: actions,
                  ),
                ),
              ),
            ),
          ),
      ]),
    );
  }
}

/// Önizlemedeki bir sayfanın yeri: ekrana gelince çizilmesini ister,
/// ekrandan çıkınca isteği geri alır.
class _PageSlot extends StatefulWidget {
  final int index;
  final MemoryImage? image;
  final bool failed;
  final void Function(int i) onNeed;
  final void Function(int i) onGone;
  const _PageSlot({required this.index, required this.image, required this.failed, required this.onNeed, required this.onGone});

  @override
  State<_PageSlot> createState() => _PageSlotState();
}

class _PageSlotState extends State<_PageSlot> {
  @override
  void initState() {
    super.initState();
    _ask();
  }

  @override
  void didUpdateWidget(covariant _PageSlot old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) widget.onGone(old.index);
    _ask();
  }

  void _ask() {
    if (widget.image != null || widget.failed) return;
    // Çizim isteği kare bittikten sonra (build sırasında setState olmasın).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.image == null && !widget.failed) widget.onNeed(widget.index);
    });
  }

  @override
  void dispose() {
    widget.onGone(widget.index);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final im = widget.image;
    if (im != null) return Image(image: im, fit: BoxFit.fill, filterQuality: FilterQuality.medium, gaplessPlayback: true);
    return ColoredBox(
      color: Colors.white,
      child: Center(
        child: widget.failed
            ? const Icon(Icons.broken_image_outlined, color: Colors.black38, size: 36)
            : Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.5)),
                const SizedBox(height: 10),
                Text(tr('Sayfa {0}', [widget.index + 1]), style: const TextStyle(color: Colors.black45, fontSize: 12)),
              ]),
      ),
    );
  }
}

// ————————————————————————————————————————————— Görüntüler

/// Tek bir görüntü (işaretli kâğıt, form sayfası…) için [InteractiveViewer]
/// ve köşede yakınlaştırma düğmeleri.
class ZoomableImageView extends StatefulWidget {
  final Widget child;
  final double maxScale;

  /// Çift dokunmayla büyüt/sığdır (görüntüye dokunarak işlem yapılan
  /// ekranlarda kapatılır, dokunuşlar gecikmesin).
  final bool doubleTapZoom;
  const ZoomableImageView({super.key, required this.child, this.maxScale = kZoomMax, this.doubleTapZoom = true});

  @override
  State<ZoomableImageView> createState() => _ZoomableImageViewState();
}

class _ZoomableImageViewState extends State<ZoomableImageView> with SingleTickerProviderStateMixin {
  final _c = TransformationController();
  late final AnimationController _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 180));
  Animation<Matrix4>? _tween;
  Offset? _lastTap;

  @override
  void initState() {
    super.initState();
    _c.addListener(_changed);
    _anim.addListener(() {
      final t = _tween;
      if (t != null) _c.value = t.value;
    });
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _c.removeListener(_changed);
    _c.dispose();
    _anim.dispose();
    super.dispose();
  }

  double get _scale => _c.value.getMaxScaleOnAxis();

  void _animateTo(Matrix4 m) {
    _tween = Matrix4Tween(begin: _c.value.clone(), end: m).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOut));
    _anim.forward(from: 0);
  }

  Matrix4 _scaled(double target, Offset focal) {
    final s = (target.clamp(1.0, widget.maxScale)).toDouble();
    final ratio = s / _scale;
    // focal noktası yerinde kalsın.
    final m = Matrix4.identity()
      ..translateByDouble(focal.dx, focal.dy, 0, 1)
      ..scaleByDouble(ratio, ratio, 1, 1)
      ..translateByDouble(-focal.dx, -focal.dy, 0, 1);
    final r = m * _c.value;
    return r;
  }

  Offset get _center {
    final s = context.size ?? Size.zero;
    return Offset(s.width / 2, s.height / 2);
  }

  void _zoomIn() => _animateTo(_scaled(_scale * _step, _center));
  void _zoomOut() => _scale / _step <= 1.001 ? _fit() : _animateTo(_scaled(_scale / _step, _center));
  void _fit() => _animateTo(Matrix4.identity());

  @override
  Widget build(BuildContext context) => ZoomShortcuts(
        onZoomIn: _zoomIn,
        onZoomOut: _zoomOut,
        onFit: _fit,
        child: _WithControls(
          controls: ZoomControls(
            zoom: _scale,
            canZoomIn: _scale < widget.maxScale - 0.001,
            canZoomOut: _scale > 1.001,
            onZoomIn: _zoomIn,
            onZoomOut: _zoomOut,
            onFit: _fit,
          ),
          child: GestureDetector(
            onDoubleTapDown: widget.doubleTapZoom ? (d) => _lastTap = d.localPosition : null,
            onDoubleTap: widget.doubleTapZoom ? () => _scale > 1.05 ? _fit() : _animateTo(_scaled(2.5, _lastTap ?? _center)) : null,
            child: InteractiveViewer(
              transformationController: _c,
              maxScale: widget.maxScale,
              child: widget.child,
            ),
          ),
        ),
      );
}
