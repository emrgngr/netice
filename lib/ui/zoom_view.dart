import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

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
  final List<PdfPreviewPageData> pages;
  final double maxPageWidth;
  final BoxDecoration? pageDecoration;

  const ZoomablePdfPages({super.key, required this.pages, this.maxPageWidth = 820, this.pageDecoration});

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
                        itemCount: widget.pages.length,
                        itemBuilder: (context, i) {
                          final pg = widget.pages[i];
                          return Listener(
                            onPointerSignal: (e) => _onSignal(e, viewport, _viewportOrigin()),
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: i == widget.pages.length - 1 ? 0 : _gap),
                              child: Center(
                                child: SizedBox(
                                  width: pageW,
                                  child: AspectRatio(
                                    aspectRatio: pg.aspectRatio,
                                    child: DecoratedBox(
                                      decoration: widget.pageDecoration ??
                                          BoxDecoration(color: Colors.white, boxShadow: [
                                            BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 14, offset: const Offset(0, 4)),
                                          ]),
                                      child: ClipRRect(
                                        borderRadius: widget.pageDecoration?.borderRadius ?? BorderRadius.zero,
                                        child: Image(image: pg.image, fit: BoxFit.fill, filterQuality: FilterQuality.medium, gaplessPlayback: true),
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

/// Hazır yakınlaştırılabilir PDF önizlemesi: [PdfPreview] ile aynı
/// ayarlar, sayfalar [ZoomablePdfPages] ile gösterilir.
class ZoomPdfPreview extends StatelessWidget {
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
  Widget build(BuildContext context) => DecoratedBox(
        decoration: scrollViewDecoration ?? const BoxDecoration(),
        child: PdfPreview.builder(
          build: makePdf,
          initialPageFormat: initialPageFormat ?? PdfPageFormat.a4,
          canChangePageFormat: false,
          canChangeOrientation: false,
          canDebug: false,
          pdfFileName: pdfFileName,
          maxPageWidth: maxPageWidth,
          dpi: ZoomablePdfPages.dpiFor(context, maxPageWidth: maxPageWidth),
          scrollViewDecoration: scrollViewDecoration,
          actionBarTheme: actionBarTheme,
          loadingWidget: loadingWidget ?? const Center(child: CircularProgressIndicator()),
          pagesBuilder: (context, pages) =>
              ZoomablePdfPages(pages: pages, maxPageWidth: maxPageWidth, pageDecoration: pageDecoration),
        ),
      );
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
