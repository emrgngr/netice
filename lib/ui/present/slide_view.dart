// Bir slaydı seçilen şablonla çizer. Slayt sabit bir tuvalde (genişlik
// 1600) tasarlanır ve ekrana sığacak kadar ölçeklenir; böylece telefon,
// bilgisayar, projeksiyon ve PDF çıktısı aynı görünür.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../bank/presentation.dart';
import '../../core/fonts.dart';
import '../../l10n/l10n.dart';
import '../logo.dart';
import 'slide_theme.dart';

const slideCanvasWidth = 1600.0;

Size slideCanvas(DeckRatio r) => Size(slideCanvasWidth, (slideCanvasWidth / r.value).roundToDouble());

class SlideView extends StatelessWidget {
  final Deck deck;
  final DeckSlide slide;

  /// Görünen slaytlar arasındaki sırası (1'den).
  final int number;
  final int total;
  final SlideTheme theme;

  /// Kontrol sorusunun cevabı açık mı.
  final bool reveal;

  /// Kurum logosunun ya da slayt görselinin baytları.
  final Uint8List? Function(String? id) image;

  const SlideView({super.key, required this.deck, required this.slide, required this.number, required this.total, required this.theme, required this.image, this.reveal = false});

  /// Sunumun ayarlarına göre (vurgu rengi, yazı tipi) şablon.
  static SlideTheme themeOf(Deck d) =>
      SlideTheme.byId(d.themeId).withAccent(d.accent == null ? null : Color(d.accent!)).withFont(d.font.isEmpty ? '' : (AppFont.isValid(d.font) ? AppFont.of(d.font).family : ''));

  @override
  Widget build(BuildContext context) {
    final size = slideCanvas(deck.ratio);
    return AspectRatio(
      aspectRatio: deck.ratio.value,
      child: ClipRect(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox.fromSize(
            size: size,
            child: MediaQuery(
              // Cihazın yazı büyütme ayarı slaydı bozmasın; slayt kendi içinde ölçeklenir.
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
              child: _Canvas(view: this, size: size),
            ),
          ),
        ),
      ),
    );
  }
}

class _Canvas extends StatelessWidget {
  final SlideView view;
  final Size size;
  const _Canvas({required this.view, required this.size});

  SlideTheme get t => view.theme;
  DeckSlide get s => view.slide;
  bool get portrait => size.height > size.width * 1.1;

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.fromLTRB(110, portrait ? 150 : 90, 110, 120);
    final cover = s.kind == SlideKind.cover || s.kind == SlideKind.end;
    return DefaultTextStyle(
      style: TextStyle(fontFamily: t.bodyFont, color: t.ink, fontSize: 40, height: 1.35),
      child: Stack(
        children: [
          Positioned.fill(child: DecoratedBox(decoration: _bg())),
          Positioned.fill(
            child: CustomPaint(
              painter: _DecoPainter(t, cover: cover, kind: s.kind),
            ),
          ),
          Positioned.fill(
            child: Padding(padding: pad, child: _body()),
          ),
          Positioned(left: 110, right: 110, bottom: 38, height: 50, child: _footer()),
        ],
      ),
    );
  }

  BoxDecoration _bg() => t.bg2 == null
      ? BoxDecoration(color: t.bg)
      : BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [t.bg, t.bg2!]),
        );

  // ———————————————————————— Ortak parçalar

  String _title(String x) => t.titleUpper ? x.toUpperCase() : x;

  TextStyle _titleStyle(double size, {Color? color}) =>
      TextStyle(fontFamily: t.titleFont, fontWeight: t.titleWeight, fontSize: size, height: 1.12, letterSpacing: t.titleSpacing, color: color ?? t.ink);

  Widget _heading(String text, {double size = 74}) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _rich(_title(text), _titleStyle(size), maxLines: 2),
        const SizedBox(height: 18),
        Container(
          width: 120,
          height: 10,
          decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 6)),
        ),
        const SizedBox(height: 42),
      ],
    );
  }

  /// **vurgulu** kısımları şablonun vurgu biçimiyle yazar.
  Widget _rich(String text, TextStyle style, {int? maxLines, TextAlign align = TextAlign.start}) {
    final spans = <InlineSpan>[];
    for (final (part, on) in emphasisSpans(text)) {
      if (!on) {
        spans.add(TextSpan(text: part));
        continue;
      }
      spans.add(switch (t.highlight) {
        SlideHighlight.marker => TextSpan(
          text: part,
          style: TextStyle(fontWeight: FontWeight.w800, background: Paint()..color = t.mark),
        ),
        SlideHighlight.color => TextSpan(
          text: part,
          style: TextStyle(fontWeight: FontWeight.w800, color: t.accent),
        ),
        SlideHighlight.underline => TextSpan(
          text: part,
          style: TextStyle(fontWeight: FontWeight.w800, decoration: TextDecoration.underline, decorationColor: t.accent, decorationThickness: 3),
        ),
        SlideHighlight.pill => WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: EdgeInsets.symmetric(horizontal: (style.fontSize ?? 40) * 0.35, vertical: (style.fontSize ?? 40) * 0.06),
            decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
            child: Text(
              part,
              style: style.copyWith(color: t.onAccent(t.accent), fontWeight: FontWeight.w800),
            ),
          ),
        ),
      });
    }
    if (maxLines == null) return Text.rich(TextSpan(style: style, children: spans), textAlign: align);
    // Yazı yarım kalmasın: sığmazsa "…" yerine yazı küçültülür (en çok %50'ye),
    // satır sınırı da gerekirse iki katına çıkar; yazının tamamı slaytta kalır.
    final plain = [for (final (part, _) in emphasisSpans(text)) part].join();
    return LayoutBuilder(builder: (context, box) {
      final base = DefaultTextStyle.of(context).style.merge(style);
      final size = base.fontSize ?? 40;
      var scale = 1.0;
      var lines = maxLines;
      if (box.maxWidth.isFinite) {
        bool fits(double k, int n) {
          final tp = TextPainter(
            text: TextSpan(text: plain, style: base.copyWith(fontSize: size * k, fontWeight: FontWeight.w800)),
            maxLines: n,
            textAlign: align,
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
          )..layout(maxWidth: box.maxWidth);
          final ok = !tp.didExceedMaxLines;
          tp.dispose();
          return ok;
        }

        const steps = [1.0, 0.92, 0.85, 0.78, 0.72, 0.66, 0.6, 0.55, 0.5];
        var found = false;
        for (final n in [maxLines, maxLines * 2]) {
          for (final k in steps) {
            if (n > maxLines && k > 0.8) continue;
            if (fits(k, n)) {
              (scale, lines, found) = (k, n, true);
              break;
            }
          }
          if (found) break;
        }
        if (!found) (scale, lines) = (0.5, maxLines * 2);
      }
      final scaled = scale == 1.0 ? style : style.copyWith(fontSize: size * scale);
      return Text.rich(
        TextSpan(style: scaled, children: spans),
        maxLines: lines,
        overflow: TextOverflow.ellipsis,
        textAlign: align,
      );
    });
  }

  Widget _card({required Widget child, Color? color, EdgeInsets padding = const EdgeInsets.all(44), Color? border}) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: color ?? t.surface,
      borderRadius: BorderRadius.circular(t.radius),
      border: border == null ? null : Border.all(color: border, width: 4),
      boxShadow: t.dark || t.radius == 0 ? null : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 40, offset: const Offset(0, 16))],
    ),
    child: child,
  );

  Widget _chip(IconData icon, String label, Color c) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
    decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 36, color: t.onAccent(c)),
        const SizedBox(width: 12),
        Text(
          _title(label),
          style: TextStyle(fontFamily: t.titleFont, fontSize: 30, fontWeight: FontWeight.w800, color: t.onAccent(c), letterSpacing: 1),
        ),
      ],
    ),
  );

  double _fit(List<String> items, {double big = 60, double small = 46}) {
    final n = items.length;
    final len = items.fold<int>(0, (a, b) => a + b.length);
    if (n <= 3 && len < 220) return big;
    if (n <= 4 && len < 320) return (big + small) / 2;
    return small;
  }

  // ———————————————————————— Slayt türleri

  Widget _body() => switch (s.kind) {
    SlideKind.cover => _cover(),
    SlideKind.end => _end(),
    SlideKind.section => _section(),
    SlideKind.bullets => _bullets(),
    SlideKind.keyFact => _keyFact(),
    SlideKind.definition => _definition(),
    SlideKind.compare => _compare(),
    SlideKind.stats => _stats(),
    SlideKind.steps => _steps(),
    SlideKind.remember => _remember(),
    SlideKind.quote => _quote(),
    SlideKind.example => _example(),
    SlideKind.question => _question(),
    SlideKind.image => _image(),
    SlideKind.summary => _summary(),
    SlideKind.timeline => _timeline(),
    SlideKind.chart => _chart(),
    SlideKind.conceptMap => _conceptMap(),
    SlideKind.cycle => _cycle(),
  };

  // ———————————————————————— Görsel slaytlar (şema ve grafik)

  Color _tone(int i) => i.isEven ? t.accent : t.accent2;

  Widget _timeline() {
    final items = s.stats.take(8).toList();
    Widget event(int i, SlideStat e, {required bool up, double size = 36}) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(e.value, style: _titleStyle(size * 1.45, color: _tone(i))),
            ),
            const SizedBox(height: 8),
            _rich(e.label, TextStyle(fontSize: size, height: 1.22, color: t.ink), maxLines: 5, align: TextAlign.center),
          ],
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        Expanded(
          child: LayoutBuilder(builder: (context, c) {
            final horizontal = c.maxWidth > c.maxHeight * 1.2;
            if (!horizontal) {
              // Dikey: solda çizgi ve noktalar, sağda tarih + olay.
              return Stack(children: [
                Positioned(left: 27, top: 10, bottom: 10, child: Container(width: 6, color: t.muted.withValues(alpha: 0.3))),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (final (i, e) in items.indexed)
                      Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(color: _tone(i), shape: t.radius == 0 ? BoxShape.rectangle : BoxShape.circle, border: Border.all(color: t.bg, width: 6)),
                        ),
                        const SizedBox(width: 30),
                        SizedBox(
                          width: 260,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(e.value, style: _titleStyle(54, color: _tone(i))),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(child: _rich(e.label, TextStyle(fontSize: items.length > 6 ? 36 : 42, height: 1.25), maxLines: 3)),
                      ]),
                  ],
                ),
              ]);
            }
            final size = items.length > 6 ? 28.0 : (items.length > 4 ? 32.0 : 38.0);
            // Uzun olay yazısı yarım alana sığmazsa küçülür, taşmaz.
            Widget fit(Alignment al, Widget child) => LayoutBuilder(
                  builder: (context, k) => Align(
                    alignment: al,
                    child: FittedBox(fit: BoxFit.scaleDown, alignment: al, child: SizedBox(width: k.maxWidth, child: child)),
                  ),
                );
            return Stack(children: [
              Positioned(
                left: 0,
                right: 0,
                top: c.maxHeight / 2 - 4,
                child: Container(height: 8, decoration: BoxDecoration(color: t.muted.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(4))),
              ),
              Row(children: [
                for (final (i, e) in items.indexed)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(children: [
                        Expanded(
                          child: i.isEven ? fit(Alignment.bottomCenter, event(i, e, up: true, size: size)) : const SizedBox.shrink(),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(color: _tone(i), shape: t.radius == 0 ? BoxShape.rectangle : BoxShape.circle, border: Border.all(color: t.bg, width: 6)),
                          ),
                        ),
                        Expanded(
                          child: i.isOdd ? fit(Alignment.topCenter, event(i, e, up: false, size: size)) : const SizedBox.shrink(),
                        ),
                      ]),
                    ),
                  ),
              ]),
            ]);
          }),
        ),
      ],
    );
  }

  Widget _chart() {
    final rows = [
      for (final e in s.stats.take(8))
        if (statNumber(e.value) case final v?) (e, v),
    ];
    final maxV = rows.fold<double>(0, (a, r) => math.max(a, r.$2.abs()));
    final fs = rows.length > 5 ? 34.0 : 40.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        if (s.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 26),
            child: _rich(s.text, TextStyle(fontSize: 36, color: t.muted), maxLines: 2),
          ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final (i, (e, v)) in rows.indexed)
                Row(children: [
                  Expanded(
                    flex: 30,
                    child: _rich(e.label.isEmpty ? e.value : e.label, TextStyle(fontSize: fs, height: 1.2), maxLines: 2),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 70,
                    child: LayoutBuilder(builder: (context, c) {
                      final w = maxV <= 0 ? 0.0 : (c.maxWidth - 230) * (v.abs() / maxV);
                      return Row(children: [
                        Container(
                          width: math.max(10, w),
                          height: rows.length > 5 ? 46 : 62,
                          decoration: BoxDecoration(
                            color: _tone(i),
                            borderRadius: BorderRadiusDirectional.horizontal(end: Radius.circular(t.radius == 0 ? 0 : 14)),
                          ),
                        ),
                        const SizedBox(width: 18),
                        SizedBox(
                          width: 210,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(e.value, style: _titleStyle(fs * 1.15, color: t.ink)),
                          ),
                        ),
                      ]);
                    }),
                  ),
                ]),
            ],
          ),
        ),
      ],
    );
  }

  /// "Kavram: ilişki" maddesi → (kavram, ilişki).
  (String, String) _pair(String p) {
    final i = p.indexOf(RegExp(r'[:：]'));
    if (i <= 0 || i > 60) return (p, '');
    return (p.substring(0, i).trim(), p.substring(i + 1).trim());
  }

  /// Merkez etrafına dizilen düğümler; [lines] merkeze çizgi, [ring] düğümler arası ok.
  Widget _radial({required Widget center, required List<Widget> nodes, required double nodeW, bool lines = true, bool ring = false, bool columns = false}) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth, h = c.maxHeight;
      final cx = w / 2, cy = h / 2;
      final rx = math.max(0.0, w / 2 - nodeW / 2 - 10), ry = math.max(0.0, h / 2 - 70);
      final n = nodes.length;
      // Sütunlu düzen (kavram haritası, yatay slayt): düğümler merkezin
      // solunda ve sağında alt alta; merkezle çakışmaz.
      final left = (n + 1) ~/ 2, right = n - left;
      final pts = columns
          ? [
              for (var i = 0; i < left; i++) Offset(nodeW / 2, h * (i + 0.5) / left),
              for (var i = 0; i < right; i++) Offset(w - nodeW / 2, h * (i + 0.5) / right),
            ]
          : [
              for (var i = 0; i < n; i++)
                Offset(cx + rx * math.cos(-math.pi / 2 + 2 * math.pi * i / n), cy + ry * math.sin(-math.pi / 2 + 2 * math.pi * i / n)),
            ];
      return Stack(clipBehavior: Clip.none, children: [
        Positioned.fill(child: CustomPaint(painter: _LinksPainter(center: Offset(cx, cy), nodes: pts, color: t.muted.withValues(alpha: 0.45), lines: lines, ring: ring, rx: rx, ry: ry))),
        Positioned(left: cx - 230, top: cy - 140, width: 460, height: 280, child: Center(child: center)),
        for (final (i, p) in pts.indexed)
          Positioned(
            left: p.dx - nodeW / 2,
            top: p.dy - (portrait ? 110 : 80),
            width: nodeW,
            height: portrait ? 220 : 160,
            // Uzun düğüm yazısı kutuya sığmazsa küçülür, taşmaz.
            child: Center(child: FittedBox(fit: BoxFit.scaleDown, child: SizedBox(width: nodeW, child: nodes[i]))),
          ),
      ]);
    });
  }

  Widget _conceptMap() {
    final items = s.points.take(6).toList();
    final k = portrait ? 1.35 : 1.0;
    final hub = Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
      child: _rich(s.term.isEmpty ? s.title : s.term, TextStyle(fontFamily: t.titleFont, fontSize: 46, fontWeight: FontWeight.w800, color: t.onAccent(t.accent)),
          maxLines: 3, align: TextAlign.center),
    );
    final nodes = [
      for (final (i, p) in items.indexed)
        () {
          final (a, b) = _pair(p);
          return _card(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
            border: _tone(i + 1),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              _rich(a, TextStyle(fontFamily: t.titleFont, fontSize: 34 * k, fontWeight: FontWeight.w800, color: t.ink), maxLines: 2, align: TextAlign.center),
              if (b.isNotEmpty) ...[
                const SizedBox(height: 4),
                _rich(b, TextStyle(fontSize: 27 * k, color: t.muted, height: 1.2), maxLines: 3, align: TextAlign.center),
              ],
            ]),
          );
        }(),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _heading(s.title == s.term ? '' : s.title, size: 64),
      Expanded(child: _radial(center: hub, nodes: nodes, nodeW: portrait ? 520 : 440, columns: !portrait)),
    ]);
  }

  Widget _cycle() {
    final items = s.points.take(6).toList();
    final nodes = [
      for (final (i, p) in items.indexed)
        _card(
          color: _tone(i),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('${i + 1}', style: TextStyle(fontFamily: t.titleFont, fontSize: 30, fontWeight: FontWeight.w900, color: t.onAccent(_tone(i)))),
            _rich(p, TextStyle(fontSize: portrait ? 42 : 32, fontWeight: FontWeight.w700, height: 1.2, color: t.onAccent(_tone(i))), maxLines: 3, align: TextAlign.center),
          ]),
        ),
    ];
    final hub = Icon(Icons.autorenew_rounded, size: 120, color: t.muted.withValues(alpha: 0.5));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _heading(s.title, size: 64),
      Expanded(child: _radial(center: s.text.isEmpty ? hub : _rich(s.text, TextStyle(fontSize: 36, color: t.muted), maxLines: 4, align: TextAlign.center), nodes: nodes, nodeW: portrait ? 460 : 340, lines: false, ring: true)),
    ]);
  }

  Widget _cover() {
    final d = view.deck;
    final center = t.coverCenter;
    final align = center ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final ta = center ? TextAlign.center : TextAlign.start;
    final title = s.title.isEmpty ? d.name : s.title;
    final sub = s.text.isEmpty ? d.subtitle : s.text;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: align,
      children: [
        if (d.author.isNotEmpty || center)
          Padding(
            padding: const EdgeInsets.only(bottom: 34),
            child: Text(
              _title(d.author.isEmpty ? '' : d.author),
              style: TextStyle(fontSize: 32, color: t.accent, fontWeight: FontWeight.w700, letterSpacing: 2),
            ),
          ),
        _rich(_title(title), _titleStyle(title.length > 40 ? 92 : 112), maxLines: 3, align: ta),
        const SizedBox(height: 34),
        Container(
          width: center ? 180 : 220,
          height: 12,
          decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 8)),
        ),
        if (sub.isNotEmpty) ...[const SizedBox(height: 34), _rich(sub, TextStyle(fontSize: 44, color: t.muted, height: 1.3), maxLines: 3, align: ta)],
      ],
    );
  }

  Widget _end() => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.auto_awesome_rounded, size: 90, color: t.accent),
      const SizedBox(height: 30),
      _rich(_title(s.title.isEmpty ? tr('Teşekkürler') : s.title), _titleStyle(110), align: TextAlign.center, maxLines: 2),
      if (s.text.isNotEmpty) ...[const SizedBox(height: 26), _rich(s.text, TextStyle(fontSize: 48, color: t.muted), align: TextAlign.center, maxLines: 3)],
    ],
  );

  Widget _section() {
    // Kaçıncı bölüm olduğu sunumdaki sırasından.
    var n = 0;
    for (final x in view.deck.visible) {
      if (x.kind == SlideKind.section) n++;
      if (identical(x, s)) break;
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          n.toString().padLeft(2, '0'),
          style: TextStyle(
            fontFamily: t.titleFont,
            fontSize: portrait ? 180 : 260,
            fontWeight: FontWeight.w900,
            height: 1,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 6
              ..color = t.accent,
          ),
        ),
        const SizedBox(width: 60),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _rich(_title(s.title), _titleStyle(92), maxLines: 3),
              if (s.text.isNotEmpty) ...[const SizedBox(height: 26), _rich(s.text, TextStyle(fontSize: 40, color: t.muted), maxLines: 3)],
            ],
          ),
        ),
      ],
    );
  }

  Widget _bullets() {
    final fs = _fit(s.points);
    final pts = s.points.take(8).toList();
    final twoCols = !portrait && pts.length >= 6 && pts.every((p) => p.length < 70);
    Widget item(int i, String p) => Padding(
      padding: EdgeInsets.only(bottom: fs * 0.62),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: fs * 0.32, right: 30),
            width: fs * 0.55,
            height: fs * 0.55,
            decoration: BoxDecoration(color: i.isEven ? t.accent : t.accent2, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
          ),
          Expanded(child: _rich(p, TextStyle(fontSize: fs, height: 1.3), maxLines: 3)),
        ],
      ),
    );
    final list = [for (final (i, p) in pts.indexed) item(i, p)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        // Uzun maddeler slaydı taşırmasın: sığmazsa yazı orantılı küçülür.
        Expanded(
          child: _shrinkToFit(
            twoCols
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: list.sublist(0, (list.length / 2).ceil())),
                      ),
                      const SizedBox(width: 60),
                      Expanded(
                        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: list.sublist((list.length / 2).ceil())),
                      ),
                    ],
                  )
                : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: list),
          ),
        ),
      ],
    );
  }

  Widget _keyFact() => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _chip(Icons.bolt_rounded, s.title.isEmpty ? tr('Hap bilgi') : s.title, t.accent),
      const SizedBox(height: 46),
      _card(
        padding: const EdgeInsets.fromLTRB(60, 54, 60, 58),
        border: t.dark ? t.accent.withValues(alpha: 0.6) : null,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 12, height: 150, margin: const EdgeInsets.only(right: 46), color: t.accent),
            Expanded(child: _rich(s.text, _titleStyle(s.text.length > 120 ? 62 : 78).copyWith(fontWeight: FontWeight.w700, height: 1.25), maxLines: 5)),
          ],
        ),
      ),
    ],
  );

  Widget _definition() => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        tr('Tanım').toUpperCase(),
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: t.muted, letterSpacing: 4),
      ),
      const SizedBox(height: 18),
      _rich(_title(s.term), _titleStyle(130, color: t.accent), maxLines: 2),
      const SizedBox(height: 40),
      Container(height: 4, width: 600, color: t.accent.withValues(alpha: 0.5)),
      const SizedBox(height: 40),
      _rich(s.text, const TextStyle(fontSize: 58, height: 1.35), maxLines: 5),
    ],
  );

  /// İçerik ayrılan yere sığmazsa taşmak yerine orantılı küçülür.
  Widget _shrinkToFit(Widget child) => LayoutBuilder(
    builder: (_, c) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(width: c.maxWidth, child: child),
    ),
  );

  Widget _compare() {
    Widget col(SlideColumn c, Color color) => Expanded(
      child: _card(
        padding: const EdgeInsets.all(48),
        // Uzun maddeler kartı taşırmasın: sığmazsa yazı orantılı küçülür.
        child: _shrinkToFit(
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 16)),
                child: Text(_title(c.title), style: _titleStyle(48, color: t.onAccent(color)), maxLines: 2),
              ),
              const SizedBox(height: 34),
              for (final p in c.points.take(5))
                Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 18),
                        child: Icon(Icons.check_rounded, size: 40, color: color),
                      ),
                      Expanded(child: _rich(p, const TextStyle(fontSize: 44, height: 1.3), maxLines: 3)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    final vs = Container(
      width: 96,
      height: 96,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: t.ink, shape: BoxShape.circle),
      child: Text(
        'VS',
        style: TextStyle(fontFamily: t.titleFont, fontSize: 34, fontWeight: FontWeight.w900, color: t.bg),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        Expanded(
          child: portrait
              ? Column(
                  children: [
                    col(s.left, t.accent),
                    Padding(padding: const EdgeInsets.all(20), child: vs),
                    col(s.right, t.accent2),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    col(s.left, t.accent),
                    Padding(padding: const EdgeInsets.fromLTRB(26, 140, 26, 0), child: vs),
                    col(s.right, t.accent2),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _stats() {
    final items = s.stats.take(4).toList();
    Widget tile(int i, SlideStat st) => Expanded(
      child: _card(
        padding: const EdgeInsets.fromLTRB(40, 48, 40, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(st.value, style: _titleStyle(items.length > 2 ? 112 : 150, color: i.isEven ? t.accent : t.accent2)),
            ),
            const SizedBox(height: 18),
            _rich(st.label, TextStyle(fontSize: items.length > 2 ? 40 : 46, color: t.muted, height: 1.3), maxLines: 4),
          ],
        ),
      ),
    );
    final tiles = [for (final (i, st) in items.indexed) tile(i, st)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        Expanded(
          child: Center(
            child: portrait
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final w in tiles)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30),
                          child: Row(children: [w]),
                        ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (i, w) in tiles.indexed) ...[if (i > 0) const SizedBox(width: 36), w],
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _steps() {
    final pts = s.points.take(7).toList();
    final horizontal = !portrait && pts.length <= 5;
    Widget dot(int i) => Container(
      width: 92,
      height: 92,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: i.isEven ? t.accent : t.accent2, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
      child: Text(
        '${i + 1}',
        style: TextStyle(fontFamily: t.titleFont, fontSize: 44, fontWeight: FontWeight.w900, color: t.onAccent(i.isEven ? t.accent : t.accent2)),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        Expanded(
          child: horizontal
              ? Stack(
                  children: [
                    Positioned(left: 46, right: 46, top: 44, child: Container(height: 6, color: t.muted.withValues(alpha: 0.3))),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (i, p) in pts.indexed)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 30),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  dot(i),
                                  const SizedBox(height: 30),
                                  _rich(p, TextStyle(fontSize: pts.length > 4 ? 40 : 46, height: 1.3), maxLines: 5),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, p) in pts.indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 22),
                        child: Row(
                          children: [
                            Transform.scale(scale: 0.7, child: dot(i)),
                            const SizedBox(width: 20),
                            Expanded(child: _rich(p, const TextStyle(fontSize: 44), maxLines: 2)),
                          ],
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _remember() {
    final warm = const Color(0xFFF59E0B);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _card(
          color: t.dark ? t.surface : const Color(0xFFFFF7E6),
          border: warm,
          padding: const EdgeInsets.fromLTRB(56, 52, 56, 56),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 130,
                height: 130,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: warm, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
                child: const Icon(Icons.priority_high_rounded, size: 90, color: Color(0xFF1F1300)),
              ),
              const SizedBox(width: 50),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_title(s.title.isEmpty ? tr('Unutma!') : s.title), style: _titleStyle(66, color: t.dark ? warm : const Color(0xFF92400E))),
                    const SizedBox(height: 22),
                    _rich(s.text, TextStyle(fontSize: 54, height: 1.35, color: t.dark ? t.ink : const Color(0xFF3B2A12)), maxLines: 5),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quote() => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '“',
        style: TextStyle(fontFamily: 'Playfair Display', fontSize: 260, height: 0.8, color: t.accent),
      ),
      _rich(s.text, TextStyle(fontFamily: t.titleFont, fontSize: s.text.length > 140 ? 62 : 76, fontStyle: FontStyle.italic, height: 1.3), maxLines: 6),
      if (s.source.isNotEmpty || s.title.isNotEmpty) ...[const SizedBox(height: 40), Text('— ${s.source.isNotEmpty ? s.source : s.title}', style: TextStyle(fontSize: 36, color: t.muted))],
    ],
  );

  Widget _example() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _heading(s.title.isEmpty ? tr('Örnek') : s.title),
      _card(
        padding: const EdgeInsets.all(40),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.edit_note_rounded, size: 64, color: t.accent),
            const SizedBox(width: 30),
            Expanded(child: _rich(s.text, const TextStyle(fontSize: 48, height: 1.35), maxLines: 4)),
          ],
        ),
      ),
      const SizedBox(height: 34),
      if (s.points.isNotEmpty)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr('Çözüm').toUpperCase(),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: t.accent2, letterSpacing: 3),
              ),
              const SizedBox(height: 18),
              for (final (i, p) in s.points.take(5).indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 60,
                        child: Text(
                          '${i + 1}.',
                          style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800, color: t.accent2),
                        ),
                      ),
                      Expanded(child: _rich(p, const TextStyle(fontSize: 44), maxLines: 2)),
                    ],
                  ),
                ),
            ],
          ),
        ),
    ],
  );

  Widget _question() {
    final letters = ['A', 'B', 'C', 'D', 'E'];
    final ch = s.choices.take(5).toList();
    final ok = const Color(0xFF059669);
    Widget choice(int i) {
      final right = view.reveal && i == s.answer;
      final dim = view.reveal && i != s.answer;
      final c = right ? ok : t.surface;
      return Opacity(
        opacity: dim ? 0.45 : 1,
        child: _card(
          color: c,
          border: right ? null : t.muted.withValues(alpha: 0.25),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 26),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: right ? Colors.white : t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 999)),
                child: Text(
                  letters[i],
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: right ? ok : t.onAccent(t.accent)),
                ),
              ),
              const SizedBox(width: 26),
              // Yeşil zeminde yazı beyaz.
              Expanded(
                child: _rich(ch[i], TextStyle(fontSize: 42, color: right ? Colors.white : t.ink, fontWeight: right ? FontWeight.w700 : null), maxLines: 2),
              ),
              if (right) const Icon(Icons.check_circle_rounded, color: Colors.white, size: 54),
            ],
          ),
        ),
      );
    }

    final twoCols = !portrait && ch.length >= 4 && ch.every((c) => c.length < 60);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _chip(Icons.help_outline_rounded, s.title.isEmpty ? tr('Kontrol sorusu') : s.title, t.accent2),
        const SizedBox(height: 34),
        _rich(s.text, _titleStyle(s.text.length > 120 ? 52 : 62).copyWith(fontWeight: FontWeight.w700, height: 1.25), maxLines: 4),
        const SizedBox(height: 36),
        if (twoCols)
          for (var r = 0; r < ch.length; r += 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Row(
                children: [
                  Expanded(child: choice(r)),
                  const SizedBox(width: 22),
                  Expanded(child: r + 1 < ch.length ? choice(r + 1) : const SizedBox()),
                ],
              ),
            )
        else
          for (var i = 0; i < ch.length; i++) Padding(padding: const EdgeInsets.only(bottom: 18), child: choice(i)),
        if (view.reveal && s.explanation.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb_rounded, size: 44, color: t.accent2),
              const SizedBox(width: 16),
              Expanded(child: _rich(s.explanation, TextStyle(fontSize: 38, color: t.muted), maxLines: 3)),
            ],
          ),
        ],
      ],
    );
  }

  Widget _image() {
    final bytes = view.image(s.imageId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title),
        Expanded(
          child: Center(
            child: bytes == null
                ? Icon(Icons.image_outlined, size: 200, color: t.muted.withValues(alpha: 0.4))
                : ClipRRect(
                    borderRadius: BorderRadius.circular(t.radius),
                    child: Image.memory(bytes, fit: BoxFit.contain, filterQuality: FilterQuality.high),
                  ),
          ),
        ),
        if (s.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: _rich(s.text, TextStyle(fontSize: 34, color: t.muted), maxLines: 2),
          ),
      ],
    );
  }

  Widget _summary() {
    final pts = s.points.take(8).toList();
    final fs = _fit(pts, big: 54, small: 44);
    final twoCols = !portrait && pts.length >= 5;
    Widget item(String p) => Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 24, top: 2),
            width: 58,
            height: 58,
            decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(t.radius == 0 ? 0 : 16)),
            child: Icon(Icons.check_rounded, size: 44, color: t.onAccent(t.accent)),
          ),
          Expanded(child: _rich(p, TextStyle(fontSize: fs, height: 1.3), maxLines: 3)),
        ],
      ),
    );
    final half = (pts.length / 2).ceil();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(s.title.isEmpty ? tr('Özet') : s.title),
        Expanded(
          child: _shrinkToFit(
            twoCols
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Column(mainAxisSize: MainAxisSize.min, children: [for (final p in pts.take(half)) item(p)])),
                      const SizedBox(width: 50),
                      Expanded(child: Column(mainAxisSize: MainAxisSize.min, children: [for (final p in pts.skip(half)) item(p)])),
                    ],
                  )
                : Column(mainAxisSize: MainAxisSize.min, children: [for (final p in pts) item(p)]),
          ),
        ),
      ],
    );
  }

  // ———————————————————————— Alt bilgi: logo, kaynak, sayfa no

  Widget _footer() {
    final d = view.deck;
    Widget? logo;
    switch (d.logo) {
      case DeckLogo.none:
        logo = null;
      case DeckLogo.institution:
        final b = view.image(d.logoId);
        logo = b == null ? null : Image.memory(b, height: 50, fit: BoxFit.contain, filterQuality: FilterQuality.high);
      case DeckLogo.netice:
        logo = Opacity(
          opacity: 0.75,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              NeticeMark(size: 34, ink: t.ink, showEmpty: false),
              const SizedBox(width: 10),
              Text(
                'NETİCE',
                style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 24, fontWeight: FontWeight.w800, color: t.ink, letterSpacing: 2),
              ),
            ],
          ),
        );
    }
    final cover = s.kind == SlideKind.cover;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ?logo,
        const SizedBox(width: 24),
        Expanded(
          child: d.showSource && s.source.isNotEmpty && !cover
              ? Text(
                  s.source,
                  maxLines: 2,
                  style: TextStyle(fontSize: s.source.length > 90 ? 19 : 24, color: t.muted, height: 1.2),
                )
              : const SizedBox(),
        ),
        if (d.numbers && !cover)
          Text(
            '${view.number} / ${view.total}',
            style: TextStyle(fontSize: 26, color: t.muted, fontWeight: FontWeight.w700),
          ),
      ],
    );
  }
}

// ———————————————————————— Zemin süslemeleri

/// Kavram haritası çizgileri (merkezden düğümlere) ve döngü okları.
class _LinksPainter extends CustomPainter {
  final Offset center;
  final List<Offset> nodes;
  final Color color;
  final bool lines;
  final bool ring;
  final double rx, ry;
  _LinksPainter({required this.center, required this.nodes, required this.color, required this.lines, required this.ring, required this.rx, required this.ry});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    if (lines) {
      for (final n in nodes) {
        canvas.drawLine(center, n, p);
      }
    }
    if (ring && nodes.length >= 2) {
      final n = nodes.length;
      final rect = Rect.fromCenter(center: center, width: rx * 2, height: ry * 2);
      final step = 2 * math.pi / n;
      // Düğümlerin arasında, düğüme değmeyen yaylar ve uçlarında ok.
      final gap = step * 0.28;
      for (var i = 0; i < n; i++) {
        final a0 = -math.pi / 2 + step * i + gap;
        final sweep = step - 2 * gap;
        canvas.drawArc(rect, a0, sweep, false, p);
        final a1 = a0 + sweep;
        final tip = Offset(center.dx + rx * math.cos(a1), center.dy + ry * math.sin(a1));
        // Teğet yönü (elips üzerinde).
        final dir = Offset(-rx * math.sin(a1), ry * math.cos(a1));
        final len = dir.distance == 0 ? 1.0 : dir.distance;
        final u = Offset(dir.dx / len, dir.dy / len);
        final nrm = Offset(-u.dy, u.dx);
        final head = Path()
          ..moveTo(tip.dx + u.dx * 8, tip.dy + u.dy * 8)
          ..lineTo(tip.dx - u.dx * 26 + nrm.dx * 16, tip.dy - u.dy * 26 + nrm.dy * 16)
          ..lineTo(tip.dx - u.dx * 26 - nrm.dx * 16, tip.dy - u.dy * 26 - nrm.dy * 16)
          ..close();
        canvas.drawPath(head, Paint()..color = color);
      }
    }
  }

  @override
  bool shouldRepaint(_LinksPainter o) => o.center != center || o.nodes.length != nodes.length || o.color != color || o.rx != rx || o.ry != ry;
}

class _DecoPainter extends CustomPainter {
  final SlideTheme t;
  final bool cover;
  final SlideKind kind;
  _DecoPainter(this.t, {required this.cover, required this.kind});

  @override
  void paint(Canvas c, Size s) {
    final p = Paint()..isAntiAlias = true;
    final k = cover ? 1.0 : 0.55;
    switch (t.deco) {
      case SlideDeco.none:
        break;
      case SlideDeco.blobs:
        p.color = t.accent.withValues(alpha: 0.10 * k + 0.04);
        c.drawCircle(Offset(s.width * 0.95, s.height * 0.05), s.height * (cover ? 0.55 : 0.32), p);
        p.color = t.accent2.withValues(alpha: 0.08 * k + 0.03);
        c.drawCircle(Offset(s.width * 0.82, s.height * 1.02), s.height * (cover ? 0.38 : 0.22), p);
      case SlideDeco.glow:
        final r = s.height * (cover ? 0.9 : 0.6);
        p.shader = RadialGradient(
          colors: [
            t.accent.withValues(alpha: 0.22 * k),
            t.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: Offset(s.width * 0.9, s.height * 0.1), radius: r));
        c.drawCircle(Offset(s.width * 0.9, s.height * 0.1), r, p);
        p.shader = RadialGradient(
          colors: [
            t.accent2.withValues(alpha: 0.18 * k),
            t.accent2.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: Offset(s.width * 0.05, s.height), radius: r * 0.8));
        c.drawCircle(Offset(s.width * 0.05, s.height), r * 0.8, p);
      case SlideDeco.sidebar:
        p.color = t.accent;
        c.drawRect(Rect.fromLTWH(0, 0, cover ? 40 : 22, s.height), p);
        if (cover) {
          p.color = t.accent.withValues(alpha: 0.06);
          c.drawRect(Rect.fromLTWH(s.width * 0.66, 0, s.width * 0.34, s.height), p);
        }
      case SlideDeco.topbar:
        p.color = t.accent;
        c.drawRect(Rect.fromLTWH(0, 0, s.width, cover ? 26 : 14), p);
        p.color = t.accent.withValues(alpha: 0.35);
        c.drawRect(Rect.fromLTWH(0, s.height - 8, s.width, 8), p);
        // Köşede hafif yıldız / rozet.
        if (cover) {
          p.color = t.ink.withValues(alpha: 0.06);
          _star(c, Offset(s.width * 0.86, s.height * 0.5), s.height * 0.32, p);
        }
      case SlideDeco.grid:
        p
          ..color = t.accent2.withValues(alpha: 0.08)
          ..strokeWidth = 2;
        for (var x = 0.0; x < s.width; x += 80) {
          c.drawLine(Offset(x, 0), Offset(x, s.height), p);
        }
        for (var y = 0.0; y < s.height; y += 80) {
          c.drawLine(Offset(0, y), Offset(s.width, y), p);
        }
        p.shader = RadialGradient(
          colors: [
            t.accent.withValues(alpha: 0.25 * k),
            t.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: Offset(s.width * 0.85, s.height * 0.15), radius: s.height * 0.6));
        c.drawCircle(Offset(s.width * 0.85, s.height * 0.15), s.height * 0.6, p);
      case SlideDeco.dots:
        p.color = t.muted.withValues(alpha: 0.18);
        for (var x = 40.0; x < s.width; x += 56) {
          for (var y = 40.0; y < s.height; y += 56) {
            c.drawCircle(Offset(x, y), 2.6, p);
          }
        }
        p.color = t.accent;
        c.drawRect(Rect.fromLTWH(110, 0, 140, 10), p);
      case SlideDeco.notebook:
        p
          ..color = const Color(0xFF93C5FD).withValues(alpha: 0.55)
          ..strokeWidth = 2;
        for (var y = 120.0; y < s.height; y += 58) {
          c.drawLine(Offset(0, y), Offset(s.width, y), p);
        }
        p
          ..color = const Color(0xFFF87171).withValues(alpha: 0.7)
          ..strokeWidth = 3;
        c.drawLine(const Offset(80, 0), Offset(80, s.height), p);
        // Spiral delikleri.
        p.color = t.muted.withValues(alpha: 0.25);
        for (var y = 60.0; y < s.height; y += 110) {
          c.drawCircle(Offset(34, y), 12, p);
        }
      case SlideDeco.chalk:
        // Tebeşir tozu ve tahta çerçevesi.
        final rnd = math.Random(7);
        p.color = Colors.white.withValues(alpha: 0.035);
        for (var i = 0; i < 260; i++) {
          c.drawCircle(Offset(rnd.nextDouble() * s.width, rnd.nextDouble() * s.height), rnd.nextDouble() * 22 + 4, p);
        }
        p
          ..style = PaintingStyle.stroke
          ..strokeWidth = 22
          ..color = const Color(0xFF7C4A21);
        c.drawRect(Rect.fromLTWH(11, 11, s.width - 22, s.height - 22), p);
        p
          ..style = PaintingStyle.fill
          ..color = Colors.white.withValues(alpha: 0.85);
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(s.width * 0.72, s.height - 36, 90, 16), const Radius.circular(6)), p);
        p.color = const Color(0xFFFDE68A).withValues(alpha: 0.85);
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(s.width * 0.72 + 110, s.height - 36, 70, 16), const Radius.circular(6)), p);
      case SlideDeco.frame:
        p
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = t.accent.withValues(alpha: 0.7);
        c.drawRect(Rect.fromLTWH(40, 40, s.width - 80, s.height - 80), p);
        p.strokeWidth = 1.2;
        c.drawRect(Rect.fromLTWH(54, 54, s.width - 108, s.height - 108), p);
      case SlideDeco.bauhaus:
        p.color = t.accent;
        c.drawCircle(Offset(s.width - 140, 150), cover ? 170 : 90, p);
        p.color = t.accent2;
        c.drawRect(Rect.fromLTWH(s.width - (cover ? 420 : 250), s.height - (cover ? 300 : 170), cover ? 260 : 150, cover ? 300 : 170), p);
        p.color = const Color(0xFFFACC15);
        final path = Path()
          ..moveTo(s.width - (cover ? 160 : 90), s.height)
          ..lineTo(s.width, s.height - (cover ? 260 : 150))
          ..lineTo(s.width, s.height)
          ..close();
        c.drawPath(path, p);
      case SlideDeco.waves:
        for (var i = 0; i < 3; i++) {
          p.color = Colors.white.withValues(alpha: 0.06 + i * 0.03);
          final y0 = s.height * (0.78 + i * 0.07);
          final path = Path()..moveTo(0, y0);
          for (var x = 0.0; x <= s.width; x += 20) {
            path.lineTo(x, y0 + math.sin(x / 140 + i) * 24);
          }
          path
            ..lineTo(s.width, s.height)
            ..lineTo(0, s.height)
            ..close();
          c.drawPath(path, p);
        }
      case SlideDeco.corner:
        p.color = t.accent.withValues(alpha: 0.9);
        c.drawPath(
          Path()
            ..moveTo(s.width, 0)
            ..lineTo(s.width - (cover ? 300 : 160), 0)
            ..lineTo(s.width, cover ? 300 : 160)
            ..close(),
          p,
        );
        p.color = Colors.white.withValues(alpha: 0.06);
        _leaf(c, Offset(s.width * 0.88, s.height * 0.72), cover ? 260 : 150, p);
      case SlideDeco.columns:
        p
          ..color = t.ink
          ..strokeWidth = 3;
        c.drawLine(Offset(110, 60), Offset(s.width - 110, 60), p);
        p.strokeWidth = 1;
        c.drawLine(Offset(110, 68), Offset(s.width - 110, 68), p);
        c.drawLine(Offset(110, s.height - 100), Offset(s.width - 110, s.height - 100), p);
      case SlideDeco.diagonal:
        p.color = t.accent.withValues(alpha: cover ? 0.9 : 0.08);
        c.drawPath(
          Path()
            ..moveTo(s.width * (cover ? 0.72 : 0.86), 0)
            ..lineTo(s.width, 0)
            ..lineTo(s.width, s.height)
            ..lineTo(s.width * (cover ? 0.58 : 0.8), s.height)
            ..close(),
          p,
        );
        p.color = t.accent2.withValues(alpha: cover ? 0.9 : 0.15);
        c.drawPath(
          Path()
            ..moveTo(s.width * (cover ? 0.66 : 0.84), s.height)
            ..lineTo(s.width * (cover ? 0.7 : 0.85), s.height * 0.86)
            ..lineTo(s.width * (cover ? 0.8 : 0.9), s.height)
            ..close(),
          p,
        );
      case SlideDeco.confetti:
        final rnd = math.Random(3);
        final colors = [t.accent, t.accent2, const Color(0xFFFBBF24), const Color(0xFF34D399)];
        for (var i = 0; i < (cover ? 46 : 18); i++) {
          p.color = colors[i % colors.length].withValues(alpha: 0.35);
          final o = Offset(rnd.nextDouble() * s.width, rnd.nextDouble() * s.height);
          // Ortadaki yazının üstüne düşmesin.
          if (Rect.fromLTWH(s.width * 0.12, s.height * 0.2, s.width * 0.76, s.height * 0.6).contains(o)) continue;
          if (i.isEven) {
            c.drawCircle(o, rnd.nextDouble() * 14 + 8, p);
          } else {
            c.save();
            c.translate(o.dx, o.dy);
            c.rotate(rnd.nextDouble() * math.pi);
            c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(-14, -5, 28, 10), const Radius.circular(5)), p);
            c.restore();
          }
        }
      case SlideDeco.rings:
        p
          ..style = PaintingStyle.stroke
          ..color = Colors.white.withValues(alpha: 0.14);
        for (var i = 0; i < 5; i++) {
          p.strokeWidth = 3;
          c.drawCircle(Offset(s.width * 0.92, s.height * 0.12), 120.0 + i * 90, p);
        }
      case SlideDeco.stripes:
        final cs = [t.accent, const Color(0xFFF4A261), const Color(0xFFE9C46A), t.accent2];
        for (var i = 0; i < cs.length; i++) {
          p.color = cs[i];
          c.drawRect(Rect.fromLTWH(0, s.height - 52 + i * 13, s.width, 13), p);
        }
        if (cover) {
          for (var i = 0; i < cs.length; i++) {
            p.color = cs[i].withValues(alpha: 0.9);
            c.drawCircle(Offset(s.width - 230, s.height * 0.42), 220.0 - i * 45, p);
          }
        }
    }
  }

  void _star(Canvas c, Offset o, double r, Paint p) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final a = -math.pi / 2 + i * math.pi / 5;
      final rr = i.isEven ? r : r * 0.42;
      final pt = o + Offset(math.cos(a) * rr, math.sin(a) * rr);
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    c.drawPath(path..close(), p);
  }

  void _leaf(Canvas c, Offset o, double r, Paint p) {
    final path = Path()
      ..moveTo(o.dx, o.dy - r)
      ..quadraticBezierTo(o.dx + r * 0.9, o.dy, o.dx, o.dy + r)
      ..quadraticBezierTo(o.dx - r * 0.9, o.dy, o.dx, o.dy - r);
    c.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _DecoPainter old) => old.t != t || old.cover != cover || old.kind != kind;
}
