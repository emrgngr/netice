import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import '../l10n/l10n.dart';
import 'brand_mark.dart';

/// Açılış ekranı için alternatif sahneler (önizleme / seçim için).
///
/// * `tarama`  – Optik tarama: optik form kartı belirir, zümrüt tarama ışığı
///   iner, daireler dolar, kart uygulama simgesine dönüşür.
/// * `zumrut`  – Zümrüt sahne: tüm ekran zümrüt, beyaz daireler yukarıdan
///   düşüp N'yi çizer, su halkaları yayılır. Yazılar beyaz.
/// * `izgara`  – Işık ızgarası: ekran baştan sona optik dairelerle dolu, ortadan
///   bir ışık dalgası geçer, kamera yaklaşır, ortadaki 16 daire logoya dönüşür.
/// * `vitrin`  – Vitrin: rapor, karne, grafik ve optik form kartları süzülerek
///   gelir, ortada logo belirir; uygulamanın ne yaptığını ilk saniyede anlatır.
class SplashScene extends StatelessWidget {
  final String style;
  final double t;
  final bool night;
  const SplashScene({super.key, required this.style, required this.t, required this.night});

  static const styles = ['tarama', 'zumrut', 'izgara', 'vitrin'];

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        final s = Size(c.maxWidth, c.maxHeight);
        return switch (style) {
          'tarama' => _tarama(s),
          'zumrut' => _zumrut(s),
          'izgara' => _izgara(s),
          _ => _vitrin(s),
        };
      });

  double seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  bool _wide(Size s) => s.width >= 700;

  // ---------------------------------------------------------------- Tarama
  Widget _tarama(Size s) {
    final wide = _wide(s);
    final cy = s.height * (wide ? 0.40 : 0.40);
    final tile = wide ? 196.0 : 168.0;
    final textTop = cy + tile / 2 + 34;
    final ink = night ? Colors.white : NColors.ink;
    final cw = math.min(s.width * 0.62, wide ? 290.0 : 250.0);
    final ch = cw * 1.32;
    final pillA = seg(0.50, 0.56) * (1 - seg(0.58, 0.64));
    final logoA = seg(0.68, 0.80);
    return Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _SoftBg(night: night, t: t, glowA: const Color(0xFF8B9CFF), glowB: NColors.emerald)),
      CustomPaint(painter: _ScanPainter(t: t, night: night, cy: cy, tile: tile, wide: wide)),
      // Kart simgeye dönüşünce asıl Netice logosu (uygulama simgesi) belirir,
      // ışık onun üzerinden geçer.
      if (logoA > 0)
        Positioned(
          left: s.width / 2 - tile / 2,
          top: cy - tile / 2,
          child: Opacity(
            opacity: logoA,
            child: SizedBox.square(
              dimension: tile,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(tile * 0.26),
                child: Image.asset('assets/icon/netice_icon_1024.png',
                    width: tile, height: tile, fit: BoxFit.cover, filterQuality: FilterQuality.high, gaplessPlayback: true),
              ),
            ),
          ),
        ),
      if (logoA > 0) CustomPaint(painter: _ScanSweepPainter(t: t, night: night, cy: cy, tile: tile)),
      // "Okundu" rozeti: zümrüt zemin, beyaz yazı.
      if (pillA > 0)
        Positioned(
          left: s.width / 2 + cw / 2 - 64,
          top: cy - ch / 2 - 14 + 6 * (1 - pillA),
          child: Opacity(
            opacity: pillA,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: NColors.deepEmerald,
                borderRadius: BorderRadius.circular(99),
                boxShadow: [BoxShadow(color: NColors.emerald.withValues(alpha: 0.4), blurRadius: 14, offset: const Offset(0, 4))],
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                const SizedBox(width: 4),
                Text(tr('Okundu'),
                    style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ),
          ),
        ),
      Positioned(left: 0, right: 0, top: textTop, child: _wordmark(0.62, ink, wide)),
      _footer(s, ink, NColors.emerald),
    ]);
  }

  // ---------------------------------------------------------------- Zümrüt
  Widget _zumrut(Size s) {
    final wide = _wide(s);
    final cy = s.height * 0.40;
    final logo = wide ? 176.0 : 132.0;
    return Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _EmeraldPainter(t: t, night: night, cy: cy, logo: logo)),
      Positioned(left: 0, right: 0, top: cy + logo / 2 + 44, child: _wordmark(0.52, Colors.white, wide, line: Colors.white, sloganAlpha: 0.85)),
      _footer(s, Colors.white, Colors.white, alpha: 0.78),
    ]);
  }

  // ---------------------------------------------------------------- Izgara
  Widget _izgara(Size s) {
    final wide = _wide(s);
    final cy = s.height * 0.40;
    final finalCell = wide ? 46.0 : 36.0;
    final ink = night ? Colors.white : NColors.ink;
    return Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _SoftBg(night: night, t: t, glowA: const Color(0xFF8B9CFF), glowB: NColors.emerald, soft: 0.6)),
      CustomPaint(painter: _FieldPainter(t: t, night: night, cy: cy, finalCell: finalCell, wide: wide)),
      Positioned(left: 0, right: 0, top: cy + finalCell * 2 + 46, child: _wordmark(0.60, ink, wide, gradientLine: true)),
      _footer(s, ink, const Color(0xFF6D7CF0)),
    ]);
  }

  // ---------------------------------------------------------------- Vitrin
  Widget _vitrin(Size s) {
    final wide = _wide(s);
    final cy = s.height * 0.40;
    final tile = wide ? 172.0 : 140.0;
    final ink = night ? Colors.white : NColors.ink;
    final cards = wide ? _desktopCards : _phoneCards;
    final logoIn = seg(0.26, 0.46, Curves.easeOutBack);
    final dim = 1 - 0.35 * seg(0.55, 0.75);
    return Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _SoftBg(night: night, t: t, glowA: const Color(0xFF8B9CFF), glowB: NColors.emerald, soft: 1.2)),
      for (var i = 0; i < cards.length; i++) _floatCard(s, cards[i], i, dim),
      Positioned(
        left: s.width / 2 - tile / 2,
        top: cy - tile / 2,
        child: Opacity(
          opacity: seg(0.26, 0.38),
          child: Transform.scale(
            scale: 0.6 + 0.4 * logoIn,
            child: SizedBox.square(
              dimension: tile,
              child: CustomPaint(painter: _TilePainter(t: t, night: night, start: 0.34)),
            ),
          ),
        ),
      ),
      Positioned(left: 0, right: 0, top: cy + tile / 2 + 34, child: _wordmark(0.52, ink, wide)),
      _footer(s, ink, NColors.emerald),
    ]);
  }

  static const _phoneCards = [
    _CardSpec(_CardKind.score, Offset(-0.24, -0.29), -0.10, 0.00),
    _CardSpec(_CardKind.donut, Offset(0.26, -0.22), 0.09, 0.05),
    _CardSpec(_CardKind.form, Offset(-0.25, 0.33), 0.08, 0.09),
    _CardSpec(_CardKind.report, Offset(0.25, 0.39), -0.07, 0.13),
  ];

  static const _desktopCards = [
    _CardSpec(_CardKind.score, Offset(-0.30, -0.24), -0.08, 0.00),
    _CardSpec(_CardKind.donut, Offset(0.29, -0.26), 0.08, 0.04),
    _CardSpec(_CardKind.form, Offset(-0.36, 0.12), 0.06, 0.08),
    _CardSpec(_CardKind.report, Offset(0.35, 0.10), -0.06, 0.11),
    _CardSpec(_CardKind.trend, Offset(-0.20, 0.36), -0.04, 0.14),
    _CardSpec(_CardKind.items, Offset(0.21, 0.38), 0.05, 0.17),
  ];

  Widget _floatCard(Size s, _CardSpec c, int i, double dim) {
    final wide = _wide(s);
    final w = wide ? 196.0 : 150.0;
    final h = wide ? 124.0 : 100.0;
    final k = seg(0.02 + c.delay, 0.34 + c.delay, Curves.easeOutCubic);
    final ox = c.pos.dx * (wide ? s.width : s.width * 1.05);
    final oy = c.pos.dy * s.height;
    // Ekranın dışından gelir, sonra yavaşça süzülür.
    final from = Offset(ox * 2.4, oy * 1.8);
    final drift = Offset(math.sin(t * 5 + i) * 5, math.cos(t * 4 + i * 1.7) * 6);
    final p = Offset.lerp(from, Offset(ox, oy), k)! + drift;
    final cx = s.width / 2 + p.dx;
    final cy = s.height * 0.40 + p.dy;
    final m = Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..rotateY((1 - k) * (c.pos.dx > 0 ? -0.9 : 0.9))
      ..rotateZ(c.tilt * (0.4 + 0.6 * k));
    return Positioned(
      left: cx - w / 2,
      top: cy - h / 2,
      child: Opacity(
        opacity: (seg(0.02 + c.delay, 0.2 + c.delay) * dim).clamp(0.0, 1.0),
        child: Transform(
          alignment: Alignment.center,
          transform: m,
          child: _MiniCard(kind: c.kind, night: night, width: w, height: h, t: t),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- Ortak
  Widget _wordmark(double start, Color ink, bool wide,
      {Color? line, double sloganAlpha = 0.6, bool gradientLine = false}) {
    final word = seg(start, start + 0.22, Curves.easeInOutCubic);
    final slogan = seg(start + 0.14, start + 0.32);
    final ln = seg(start + 0.18, start + 0.38, Curves.easeInOutCubic);
    final lineColors = gradientLine
        ? [const Color(0x008B9CFF), const Color(0xFF6D7CF0), NColors.emerald, const Color(0x0010B981)]
        : [(line ?? NColors.emerald).withValues(alpha: 0), line ?? NColors.emerald, (line ?? NColors.emerald).withValues(alpha: 0)];
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Transform.translate(
        offset: Offset(0, 12 * (1 - word)),
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (r) {
            final x = -0.25 + word * 1.5;
            return LinearGradient(
              colors: const [Colors.white, Colors.white, Colors.transparent],
              stops: [0, (x - 0.12).clamp(0.0, 1.0), x.clamp(0.0, 1.0)],
            ).createShader(r);
          },
          child: BrandText(tr('Netice'),
              style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: wide ? 60 : 46,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.4,
                  height: 1.0,
                  color: ink)),
        ),
      ),
      const SizedBox(height: 16),
      Container(
        width: (wide ? 96 : 72) * ln,
        height: 2,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(1), gradient: LinearGradient(colors: lineColors)),
      ),
      const SizedBox(height: 14),
      Opacity(
        opacity: slogan,
        child: Text(tr('KÂĞITTAN SONUCA, SANİYELER İÇİNDE'),
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: wide ? 13 : 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.4 + 2 * (1 - slogan),
                color: ink.withValues(alpha: sloganAlpha))),
      ),
    ]);
  }

  Widget _footer(Size s, Color ink, Color bar, {double alpha = 0.5}) {
    // Yalnız ince ilerleme çizgisi (alt bilgi yazısı kullanıcı isteğiyle kaldırıldı).
    final out = seg(0.95, 1.0);
    return Stack(children: [
      Positioned(
        left: 0,
        right: 0,
        bottom: 46,
        child: Opacity(
          opacity: seg(0.74, 0.9) * (1 - out),
          child: Center(
            child: SizedBox(
              width: 96,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: seg(0.74, 1.0, Curves.easeInOut),
                  minHeight: 2,
                  color: bar,
                  backgroundColor: ink.withValues(alpha: 0.14),
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

// ======================================================================
// Ortak çizim yardımcıları

/// N harfinin çizim sırası (sol sütun aşağı, çapraz, sağ sütun yukarı).
const _order = [(0, 0), (0, 1), (0, 2), (0, 3), (1, 1), (2, 2), (3, 3), (3, 2), (3, 1)];
bool _inN(int x, int y) => _order.contains((x, y)) || (x == 3 && y == 0);

double _clamp01(double v) => v.clamp(0.0, 1.0);

/// Logo ızgarası: [fill] her N dairesi için 0..1 doluluk, [checkK] onay
/// dairesi büyüklüğü, [tickK] onay çizgisi ilerlemesi.
void _paintMark(Canvas canvas, Offset center, double cell,
    {required double Function(int i) fill,
    required double ringA,
    required Color ink,
    required Color ring,
    required double checkK,
    required double tickK,
    Color check = NColors.emerald,
    Color tick = Colors.white,
    double glow = 0}) {
  final r = cell * 0.36;
  final origin = center - Offset(cell * 2, cell * 2);
  if (ringA > 0) {
    final rp = Paint()
      ..color = ring.withValues(alpha: ring.a * ringA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, cell * 0.06);
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        canvas.drawCircle(origin + Offset(cell * (x + 0.5), cell * (y + 0.5)), r * 0.92, rp);
      }
    }
  }
  final dot = Paint()..color = ink;
  for (var i = 0; i < _order.length; i++) {
    final k = fill(i);
    if (k <= 0) continue;
    final (x, y) = _order[i];
    canvas.drawCircle(origin + Offset(cell * (x + 0.5), cell * (y + 0.5)), r * k, dot);
  }
  final c = origin + Offset(cell * 3.5, cell * 0.5);
  if (checkK > 0) {
    if (glow > 0) {
      canvas.drawCircle(
          c,
          r * 1.9,
          Paint()
            ..color = check.withValues(alpha: 0.35 * glow)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8));
    }
    canvas.drawCircle(c, r * checkK, Paint()..color = check);
  }
  if (tickK > 0) {
    final path = Path()
      ..moveTo(c.dx - r * 0.45, c.dy + r * 0.02)
      ..lineTo(c.dx - r * 0.1, c.dy + r * 0.38)
      ..lineTo(c.dx + r * 0.5, c.dy - r * 0.32);
    final m = path.computeMetrics().first;
    canvas.drawPath(
        m.extractPath(0, m.length * tickK),
        Paint()
          ..color = tick
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.26
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);
  }
}

/// Ferah zemin: açık (gece koyu) degrade ve iki yumuşak renkli ışık.
class _SoftBg extends CustomPainter {
  final bool night;
  final double t;
  final Color glowA, glowB;
  final double soft;
  _SoftBg({required this.night, required this.t, required this.glowA, required this.glowB, this.soft = 1});

  @override
  void paint(Canvas canvas, Size s) {
    final rect = Offset.zero & s;
    canvas.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: night
                ? const [Color(0xFF0F1530), Color(0xFF0B1026), Color(0xFF070A1A)]
                : const [Color(0xFFF7F8FE), Color(0xFFF1F3FC), Color(0xFFEDEFFA)],
          ).createShader(rect));
    final a = t * math.pi * 2 * 0.3;
    final appear = Curves.easeOut.transform(_clamp01(t / 0.3));
    final big = math.max(s.width, s.height);
    final blobs = [
      (Offset(s.width * (0.15 + 0.05 * math.sin(a)), s.height * (0.16 + 0.03 * math.cos(a))), big * 0.55, glowA),
      (Offset(s.width * (0.88 - 0.05 * math.cos(a)), s.height * (0.80 + 0.03 * math.sin(a))), big * 0.55, glowB),
    ];
    for (final (c, r, color) in blobs) {
      canvas.drawCircle(
          c,
          r,
          Paint()
            ..shader = RadialGradient(colors: [
              color.withValues(alpha: (night ? 0.22 : 0.30) * soft * appear),
              color.withValues(alpha: 0),
            ]).createShader(Rect.fromCircle(center: c, radius: r)));
    }
  }

  @override
  bool shouldRepaint(_SoftBg o) => o.t != t || o.night != night;
}

// ======================================================================
// Tarama

class _ScanPainter extends CustomPainter {
  final double t;
  final bool night;
  final double cy;
  final double tile;
  final bool wide;
  _ScanPainter({required this.t, required this.night, required this.cy, required this.tile, required this.wide});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(_clamp01((t - a) / (b - a)));

  static final Map<(double, int), List<TextPainter>> _labelCache = {};

  /// A–D ve 1–4 etiketleri bir kez dizilir, sonraki karelerde yeniden kullanılır.
  static List<TextPainter> _labels(double size, Color ink) => _labelCache.putIfAbsent((size, ink.toARGB32()), () {
        if (_labelCache.length > 8) _labelCache.clear();
        return [
          for (final l in ['A', 'B', 'C', 'D', '1', '2', '3', '4'])
            TextPainter(
                textDirection: TextDirection.ltr,
                text: TextSpan(text: l, style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: size, fontWeight: FontWeight.w700, color: ink)))
              ..layout(),
        ];
      });

  @override
  void paint(Canvas canvas, Size s) {
    final cw0 = math.min(s.width * 0.62, wide ? 290.0 : 250.0);
    final ch0 = cw0 * 1.32;
    final m = _seg(0.58, 0.74, Curves.easeInOutCubic);
    final enter = _seg(0.02, 0.22);
    final cw = _lerp(cw0, tile, m);
    final ch = _lerp(ch0, tile, m);
    final center = Offset(s.width / 2, cy + 40 * (1 - enter));
    final card = Rect.fromCenter(center: center, width: cw, height: ch);
    final radius = _lerp(22, tile * 0.26, m);
    final rr = RRect.fromRectAndRadius(card, Radius.circular(radius));
    final ink = night ? Colors.white : NColors.ink;

    // Giriş saydamlığı için katman yalnız giriş sürerken açılır; tam ekran
    // katman her karede çizilirse zayıf ekran kartlarında kare düşürür.
    final layered = enter < 1;
    if (layered) canvas.saveLayer(card.inflate(120), Paint()..color = Colors.white.withValues(alpha: enter));

    // Kart gölgesi ve gövdesi.
    canvas.drawRRect(
        rr.shift(const Offset(0, 18)),
        Paint()
          ..color = (night ? Colors.black : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.5 : 0.14)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 26));
    canvas.drawRRect(
        rr,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: night ? const [Color(0xFF222C5C), Color(0xFF141B3D)] : const [Colors.white, Color(0xFFF4F6FD)],
          ).createShader(card));
    canvas.drawRRect(
        rr.deflate(0.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = (night ? Colors.white : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.14 : 0.10));

    // Formun başlık satırları ve köşe işaretleri (kart simgeye dönüşürken kaybolur).
    final hA = (1 - m * 1.6).clamp(0.0, 1.0);
    if (hA > 0) {
      final bar = Paint()..color = ink.withValues(alpha: (night ? 0.16 : 0.10) * hA);
      final l = card.left + cw * 0.12;
      for (final (y, w) in [(0.09, 0.46), (0.15, 0.30), (0.21, 0.62)]) {
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(l, card.top + ch * y, cw * w, ch * 0.026), const Radius.circular(4)), bar);
      }
      final mk = Paint()..color = ink.withValues(alpha: 0.75 * hA);
      final q = cw * 0.045;
      for (final p in [
        Offset(card.left + cw * 0.06, card.top + ch * 0.32),
        Offset(card.right - cw * 0.06 - q, card.top + ch * 0.32),
        Offset(card.left + cw * 0.06, card.bottom - ch * 0.06 - q),
        Offset(card.right - cw * 0.06 - q, card.bottom - ch * 0.06 - q),
      ]) {
        canvas.drawRect(Rect.fromLTWH(p.dx, p.dy, q, q), mk);
      }
    }

    // Daire ızgarası.
    final g = _lerp(cw0 * 0.58, tile * 0.58, m);
    final cell = g / 4;
    final cell0 = cw0 * 0.58 / 4;
    final gc = Offset(center.dx, _lerp(card.top + ch * 0.66, center.dy, m));
    // Harf ve satır etiketleri.
    if (hA > 0) {
      // Etiketler kart küçülürken de aynı boyda kalır ve saydamlığı katmanla
      // verilir; böylece yazı her karede yeniden dizilmez (önbellekten çizilir).
      final labels = _labels(cell0 * 0.30, ink);
      canvas.saveLayer(card, Paint()..color = Colors.white.withValues(alpha: 0.45 * hA));
      for (var x = 0; x < 4; x++) {
        final tp = labels[x];
        tp.paint(canvas, gc + Offset(cell * (x - 1.5) - tp.width / 2, -cell * 2 - tp.height - 2));
      }
      for (var y = 0; y < 4; y++) {
        final tp = labels[4 + y];
        tp.paint(canvas, gc + Offset(-cell * 2 - tp.width - 4, cell * (y - 1.5) - tp.height / 2));
      }
      canvas.restore();
    }

    // Tarama çizgisi kartın üstünden aşağı iner; geçtiği satırın daireleri dolar.
    final sc = _seg(0.20, 0.52, Curves.easeInOut);
    final lineY = card.top + ch * (0.04 + 0.92 * sc);
    double fillOf(int i) {
      final (_, y) = _order[i];
      final by = gc.dy + cell * (y - 1.5);
      return Curves.easeOutBack.transform(_clamp01((lineY - by) / (cell * 0.9)));
    }

    final checkY = gc.dy - cell * 1.5;
    final checkK = Curves.elasticOut.transform(_clamp01((t - 0.46) / 0.2));
    _paintMark(canvas, gc, cell,
        fill: fillOf,
        ringA: 1,
        ink: night ? Colors.white : NColors.ink,
        ring: (night ? Colors.white : NColors.ink).withValues(alpha: night ? 0.26 : 0.22),
        checkK: lineY > checkY ? checkK : 0,
        tickK: _clamp01((t - 0.50) / 0.10),
        glow: _seg(0.46, 0.55) * (1 - 0.6 * _seg(0.6, 0.9)));

    if (sc > 0 && sc < 1) {
      final la = math.min(1.0, math.min(sc * 8, (1 - sc) * 8));
      canvas.save();
      canvas.clipRRect(rr.inflate(14));
      final trail = Rect.fromLTRB(card.left - 14, lineY - ch * 0.22, card.right + 14, lineY);
      canvas.drawRect(
          trail,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [NColors.emerald.withValues(alpha: 0), NColors.emerald.withValues(alpha: 0.22 * la)],
            ).createShader(trail));
      canvas.drawRect(
          Rect.fromLTRB(card.left - 14, lineY - 3, card.right + 14, lineY + 3),
          Paint()
            ..color = NColors.emerald.withValues(alpha: 0.55 * la)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
      canvas.drawRect(Rect.fromLTRB(card.left - 14, lineY - 1, card.right + 14, lineY + 1), Paint()..color = const Color(0xFF6EE7B7).withValues(alpha: la));
      canvas.restore();
    }

    // Vizör köşeleri: kartın çevresinde belirir, okuma bitince içe kilitlenir.
    final vA = _seg(0.10, 0.20) * (1 - _seg(0.58, 0.66));
    if (vA > 0) {
      final lock = _seg(0.50, 0.58, Curves.easeOutBack);
      final vr = card.inflate(_lerp(22, 10, lock));
      final len = math.min(cw, ch) * 0.16;
      final vp = Paint()
        ..color = NColors.emerald.withValues(alpha: vA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;
      for (final (p, dx, dy) in [
        (vr.topLeft, 1.0, 1.0),
        (vr.topRight, -1.0, 1.0),
        (vr.bottomLeft, 1.0, -1.0),
        (vr.bottomRight, -1.0, -1.0),
      ]) {
        canvas.drawPath(
            Path()
              ..moveTo(p.dx, p.dy + dy * len)
              ..lineTo(p.dx, p.dy + dy * 8)
              ..quadraticBezierTo(p.dx, p.dy, p.dx + dx * 8, p.dy)
              ..lineTo(p.dx + dx * len, p.dy),
            vp);
      }
    }

    // Simgeye dönüştükten sonra üzerinden geçen ışık.
    final sw = _seg(0.70, 0.88, Curves.easeInOutCubic);
    if (sw > 0 && sw < 1) {
      canvas.save();
      canvas.clipRRect(rr);
      canvas.translate(card.left - cw * 0.7 + sw * cw * 2.2, 0);
      canvas.skew(-0.45, 0);
      final band = Rect.fromLTWH(0, card.top - ch * 0.2, cw * 0.32, ch * 1.4);
      canvas.drawRect(
          band,
          Paint()
            ..shader = LinearGradient(colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: night ? 0.22 : 0.7),
              Colors.white.withValues(alpha: 0),
            ]).createShader(band));
      canvas.restore();
    }
    if (layered) canvas.restore();
  }

  @override
  bool shouldRepaint(_ScanPainter o) => o.t != t || o.night != night;
}

double _lerp(double a, double b, double t) => a + (b - a) * t;

/// Logo belirdikten sonra üzerinden geçen ışık (logonun üstünde çizilir).
class _ScanSweepPainter extends CustomPainter {
  final double t;
  final bool night;
  final double cy;
  final double tile;
  _ScanSweepPainter({required this.t, required this.night, required this.cy, required this.tile});

  @override
  void paint(Canvas canvas, Size s) {
    final sw = Curves.easeInOutCubic.transform(_clamp01((t - 0.70) / 0.18));
    if (sw <= 0 || sw >= 1) return;
    final card = Rect.fromCenter(center: Offset(s.width / 2, cy), width: tile, height: tile);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(card, Radius.circular(tile * 0.26)));
    canvas.translate(card.left - tile * 0.7 + sw * tile * 2.2, 0);
    canvas.skew(-0.45, 0);
    final band = Rect.fromLTWH(0, card.top - tile * 0.2, tile * 0.32, tile * 1.4);
    canvas.drawRect(
        band,
        Paint()
          ..shader = LinearGradient(colors: [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0.28),
            Colors.white.withValues(alpha: 0),
          ]).createShader(band));
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ScanSweepPainter o) => o.t != t || o.night != night;
}

// ======================================================================
// Zümrüt

class _EmeraldPainter extends CustomPainter {
  final double t;
  final bool night;
  final double cy;
  final double logo;
  _EmeraldPainter({required this.t, required this.night, required this.cy, required this.logo});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(_clamp01((t - a) / (b - a)));

  @override
  void paint(Canvas canvas, Size s) {
    final rect = Offset.zero & s;
    canvas.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: night
                ? const [Color(0xFF07614A), Color(0xFF053F35), Color(0xFF06212A)]
                : const [Color(0xFF0FA676), Color(0xFF058C63), Color(0xFF04694F)],
          ).createShader(rect));
    final center = Offset(s.width / 2, cy);
    final big = math.max(s.width, s.height);

    // Yumuşak ışık huzmeleri.
    final a = t * math.pi * 2 * 0.25;
    for (final (o, r, al) in [
      (Offset(s.width * (0.2 + 0.05 * math.sin(a)), s.height * 0.1), big * 0.6, night ? 0.10 : 0.16),
      (Offset(s.width * (0.85 - 0.05 * math.cos(a)), s.height * 0.95), big * 0.6, night ? 0.08 : 0.12),
    ]) {
      canvas.drawCircle(
          o,
          r,
          Paint()
            ..shader = RadialGradient(colors: [Colors.white.withValues(alpha: al), Colors.white.withValues(alpha: 0)])
                .createShader(Rect.fromCircle(center: o, radius: r)));
    }
    if (night) {
      canvas.drawCircle(
          center,
          big * 0.5,
          Paint()
            ..shader = RadialGradient(colors: [NColors.emerald.withValues(alpha: 0.28), NColors.emerald.withValues(alpha: 0)])
                .createShader(Rect.fromCircle(center: center, radius: big * 0.5)));
    }

    // Su halkaları: logodan dışa doğru sürekli yayılır.
    final appear = _seg(0.12, 0.35);
    for (var k = 0; k < 5; k++) {
      final ph = ((t * 1.4 - k * 0.2) % 1 + 1) % 1;
      final rad = logo * 0.45 + ph * big * 0.75;
      canvas.drawCircle(
          center,
          rad,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.4
            ..color = Colors.white.withValues(alpha: 0.22 * (1 - ph) * appear));
    }

    // Yükselen küçük optik daireler.
    final rnd = math.Random(5);
    for (var i = 0; i < 26; i++) {
      final x = rnd.nextDouble() * s.width;
      final y0 = rnd.nextDouble() * s.height;
      final sp = 30 + rnd.nextDouble() * 60;
      final y = (y0 - t * sp) % s.height;
      final r = 3 + rnd.nextDouble() * 6;
      final filled = rnd.nextDouble() < 0.35;
      canvas.drawCircle(
          Offset(x, y),
          r,
          Paint()
            ..color = Colors.white.withValues(alpha: (filled ? 0.16 : 0.22) * appear)
            ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
            ..strokeWidth = 1.2);
    }

    // Logo: beyaz daireler yukarıdan düşüp yerine oturur.
    final cell = logo / 4;
    final origin = center - Offset(cell * 2, cell * 2);
    final r = cell * 0.36;
    final ringA = _seg(0.08, 0.24);
    final rp = Paint()
      ..color = Colors.white.withValues(alpha: 0.38 * ringA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = cell * 0.06;
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        if (_inN(x, y)) continue;
        canvas.drawCircle(origin + Offset(cell * (x + 0.5), cell * (y + 0.5)), r * 0.92, rp);
      }
    }
    for (var i = 0; i < _order.length; i++) {
      final (x, y) = _order[i];
      final st = 0.14 + i * 0.03;
      final k = _clamp01((t - st) / 0.12);
      if (k <= 0) {
        canvas.drawCircle(origin + Offset(cell * (x + 0.5), cell * (y + 0.5)), r * 0.92, rp);
        continue;
      }
      final drop = Curves.easeOutBack.transform(k);
      final p = origin + Offset(cell * (x + 0.5), cell * (y + 0.5) - 90 * (1 - drop));
      canvas.drawCircle(p, r, Paint()..color = Colors.white.withValues(alpha: _clamp01(k * 3)));
      // Oturduğu an küçük bir halka.
      final w = _clamp01((t - st - 0.08) / 0.14);
      if (w > 0 && w < 1) {
        canvas.drawCircle(
            origin + Offset(cell * (x + 0.5), cell * (y + 0.5)),
            r * (1 + 1.6 * w),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.5
              ..color = Colors.white.withValues(alpha: 0.6 * (1 - w)));
      }
    }
    // Onay: beyaz daire, zümrüt onay çizgisi.
    final c = origin + Offset(cell * 3.5, cell * 0.5);
    final ck = Curves.elasticOut.transform(_clamp01((t - 0.44) / 0.24));
    if (ck > 0) {
      canvas.drawCircle(
          c,
          r * 2.1,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.35 * _seg(0.44, 0.52) * (1 - 0.7 * _seg(0.56, 0.85)))
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10));
      canvas.drawCircle(c, r * ck, Paint()..color = Colors.white);
      final pr = _clamp01((t - 0.49) / 0.12);
      if (pr > 0) {
        final path = Path()
          ..moveTo(c.dx - r * 0.45, c.dy + r * 0.02)
          ..lineTo(c.dx - r * 0.1, c.dy + r * 0.38)
          ..lineTo(c.dx + r * 0.5, c.dy - r * 0.32);
        final m = path.computeMetrics().first;
        canvas.drawPath(
            m.extractPath(0, m.length * pr),
            Paint()
              ..color = NColors.deepEmerald
              ..style = PaintingStyle.stroke
              ..strokeWidth = r * 0.28
              ..strokeCap = StrokeCap.round
              ..strokeJoin = StrokeJoin.round);
      }
    }

    // Kenar gölgesi.
    canvas.drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            radius: 1.0,
            colors: [Colors.transparent, Colors.black.withValues(alpha: night ? 0.45 : 0.18)],
            stops: const [0.55, 1.0],
          ).createShader(rect));
  }

  @override
  bool shouldRepaint(_EmeraldPainter o) => o.t != t || o.night != night;
}

// ======================================================================
// Izgara

class _FieldPainter extends CustomPainter {
  final double t;
  final bool night;
  final double cy;
  final double finalCell;
  final bool wide;
  _FieldPainter({required this.t, required this.night, required this.cy, required this.finalCell, required this.wide});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(_clamp01((t - a) / (b - a)));

  double _hash(int x, int y) {
    final v = math.sin(x * 127.1 + y * 311.7) * 43758.5453;
    return v - v.floorToDouble();
  }

  @override
  void paint(Canvas canvas, Size s) {
    final center = Offset(s.width / 2, cy);
    final z = _seg(0.34, 0.62, Curves.easeInOutCubic);
    final sp0 = wide ? 30.0 : 26.0;
    final sp = _lerp(sp0, finalCell, z);
    final ink = night ? Colors.white : NColors.ink;
    final appear = _seg(0.0, 0.18);
    final maxD = math.sqrt(s.width * s.width + s.height * s.height) / 2;
    final waveR = _seg(0.04, 0.50, Curves.easeInOutSine) * maxD * 1.15;
    const indigo = Color(0xFF6D7CF0);

    final nx = (s.width / 2 / sp).ceil() + 1;
    final ny = (math.max(cy, s.height - cy) / sp).ceil() + 1;
    final ringStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (var gy = -ny; gy < ny; gy++) {
      for (var gx = -nx; gx < nx; gx++) {
        final p = center + Offset((gx + 0.5) * sp, (gy + 0.5) * sp);
        final logoCell = gx >= -2 && gx <= 1 && gy >= -2 && gy <= 1;
        final d = (p - center).distance;
        // Kenarlara doğru ve kamera yaklaştıkça dış daireler söner.
        final edge = 1 - _clamp01((d / maxD - 0.35) / 0.65);
        final fieldA = logoCell ? 1.0 : (edge * (1 - 0.6 * z));
        if (fieldA <= 0.01) continue;
        final r = sp * 0.34 * (logoCell ? 1 : (1 - 0.15 * z));
        ringStroke.color = ink.withValues(alpha: (night ? 0.13 : 0.11) * fieldA * appear * (logoCell ? 1.6 : 1));
        canvas.drawCircle(p, r, ringStroke);
        if (logoCell) continue;
        // Işık dalgası geçerken rastgele daireler bir an dolup söner.
        final h = _hash(gx, gy);
        if (h < 0.42) {
          final w = math.exp(-math.pow((d - waveR) / (sp * 1.6), 2).toDouble());
          if (w > 0.02) {
            final col = h < 0.14 ? NColors.emerald : (h < 0.28 ? indigo : ink);
            canvas.drawCircle(p, r * (0.6 + 0.4 * w), Paint()..color = col.withValues(alpha: 0.75 * w * fieldA));
          }
        }
      }
    }

    // Logonun arkasında hafif hale.
    final halo = _seg(0.36, 0.7);
    canvas.drawCircle(
        center,
        sp * 4,
        Paint()
          ..shader = RadialGradient(colors: [
            (night ? NColors.emerald : Colors.white).withValues(alpha: (night ? 0.18 : 0.85) * halo),
            (night ? NColors.emerald : Colors.white).withValues(alpha: 0),
          ]).createShader(Rect.fromCircle(center: center, radius: sp * 4)));

    _paintMark(canvas, center, sp,
        fill: (i) => Curves.easeOutBack.transform(_clamp01((t - (0.36 + i * 0.024)) / 0.09)),
        ringA: 1,
        ink: ink,
        ring: ink.withValues(alpha: night ? 0.30 : 0.24),
        checkK: Curves.elasticOut.transform(_clamp01((t - 0.56) / 0.22)),
        tickK: _clamp01((t - 0.60) / 0.1),
        glow: _seg(0.56, 0.64) * (1 - 0.6 * _seg(0.68, 0.95)));

    // Onay anında yayılan halkalar.
    final c = center + Offset(sp * 1.5, -sp * 1.5);
    for (var k = 0; k < 2; k++) {
      final w = _seg(0.58 + k * 0.07, 0.9 + k * 0.07);
      if (w <= 0 || w >= 1) continue;
      canvas.drawCircle(
          c,
          sp * (0.4 + 5 * w),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = NColors.emerald.withValues(alpha: 0.5 * (1 - w)));
    }
  }

  @override
  bool shouldRepaint(_FieldPainter o) => o.t != t || o.night != night;
}

// ======================================================================
// Vitrin

enum _CardKind { score, donut, form, report, trend, items }

class _CardSpec {
  final _CardKind kind;
  final Offset pos; // ekran genişliği/yüksekliği oranında, merkeze göre
  final double tilt;
  final double delay;
  const _CardSpec(this.kind, this.pos, this.tilt, this.delay);
}

/// Logolu cam karo (Vitrin sahnesi).
class _TilePainter extends CustomPainter {
  final double t;
  final bool night;
  final double start;
  _TilePainter({required this.t, required this.night, required this.start});

  @override
  void paint(Canvas canvas, Size s) {
    final tile = RRect.fromRectAndRadius(Offset.zero & s, Radius.circular(s.width * 0.26));
    canvas.drawRRect(
        tile.shift(const Offset(0, 16)),
        Paint()
          ..color = (night ? Colors.black : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.5 : 0.18)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24));
    canvas.drawRRect(
        tile,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: night ? const [Color(0xFF2A3570), Color(0xFF141B3D)] : const [Colors.white, Color(0xFFF2F4FC)],
          ).createShader(tile.outerRect));
    canvas.drawRRect(
        tile.deflate(0.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = (night ? Colors.white : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.18 : 0.10));
    final ink = night ? Colors.white : NColors.ink;
    _paintMark(canvas, s.center(Offset.zero), s.width * 0.58 / 4,
        fill: (i) => Curves.easeOutBack.transform(_clamp01((t - (start + i * 0.022)) / 0.08)),
        ringA: _clamp01((t - start + 0.06) / 0.1),
        ink: ink,
        ring: ink.withValues(alpha: 0.22),
        checkK: Curves.elasticOut.transform(_clamp01((t - (start + 0.22)) / 0.22)),
        tickK: _clamp01((t - (start + 0.26)) / 0.1),
        glow: _clamp01((t - start - 0.22) / 0.08));
    final sw = Curves.easeInOutCubic.transform(_clamp01((t - 0.64) / 0.22));
    if (sw > 0 && sw < 1) {
      canvas.save();
      canvas.clipRRect(tile);
      canvas.translate(-s.width * 0.7 + sw * s.width * 2.2, 0);
      canvas.skew(-0.45, 0);
      final band = Rect.fromLTWH(0, -s.height * 0.2, s.width * 0.32, s.height * 1.4);
      canvas.drawRect(
          band,
          Paint()
            ..shader = LinearGradient(colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: night ? 0.22 : 0.7),
              Colors.white.withValues(alpha: 0),
            ]).createShader(band));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_TilePainter o) => o.t != t || o.night != night;
}

/// Uygulamanın gerçek çıktılarını anımsatan küçük kart.
class _MiniCard extends StatelessWidget {
  final _CardKind kind;
  final bool night;
  final double width, height, t;
  const _MiniCard({required this.kind, required this.night, required this.width, required this.height, required this.t});

  @override
  Widget build(BuildContext context) {
    final ink = night ? NColors.nightInk : NColors.ink;
    final sub = ink.withValues(alpha: 0.55);
    final k = width / 150;
    TextStyle ts(double size, FontWeight w, Color c) => TextStyle(fontFamily: 'PlusJakartaSans', fontSize: size * k, fontWeight: w, color: c, height: 1.1);
    const indigo = Color(0xFF6D7CF0);
    final grow = Curves.easeOutCubic.transform(_clamp01((t - 0.2) / 0.4));
    Widget body = switch (kind) {
      _CardKind.score => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Sınıf ortalaması'), style: ts(10, FontWeight.w600, sub)),
          SizedBox(height: 4 * k),
          Text((78.4 * grow).toStringAsFixed(1).replaceAll('.', ','), style: ts(24, FontWeight.w800, ink)),
          const Spacer(),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (final (i, v) in [0.55, 0.8, 0.62, 0.95, 0.72, 0.88].indexed)
              Container(
                margin: EdgeInsets.only(right: 5 * k),
                width: 12 * k,
                height: 26 * k * v * grow + 2,
                decoration: BoxDecoration(color: i == 3 ? NColors.emerald : indigo.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(4)),
              ),
          ]),
        ]),
      _CardKind.donut => Row(children: [
          SizedBox.square(
            dimension: 54 * k,
            child: CustomPaint(painter: _DonutPainter(0.86 * grow, ink.withValues(alpha: 0.10))),
          ),
          SizedBox(width: 10 * k),
          Expanded(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('%${(86 * grow).round()}', style: ts(20, FontWeight.w800, ink)),
              SizedBox(height: 2 * k),
              Text(tr('Başarı'), style: ts(10, FontWeight.w600, sub)),
            ]),
          ),
        ]),
      _CardKind.form => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Optik form'), style: ts(10, FontWeight.w600, sub)),
          const Spacer(),
          for (final row in const [
            [1, 0, 0, 0],
            [0, 0, 1, 0],
            [0, 1, 0, 0],
          ])
            Padding(
              padding: EdgeInsets.only(top: 4 * k),
              child: Row(children: [
                for (final v in row)
                  Container(
                    margin: EdgeInsets.only(right: 7 * k),
                    width: 14 * k,
                    height: 14 * k,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: v == 1 ? ink : null,
                      border: Border.all(color: ink.withValues(alpha: 0.3), width: 1.2),
                    ),
                  ),
                const Spacer(),
                Icon(Icons.check_circle_rounded, size: 14 * k, color: NColors.emerald),
              ]),
            ),
        ]),
      _CardKind.report => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(tr('Karne'), style: ts(12, FontWeight.w800, ink)),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6 * k, vertical: 2 * k),
              decoration: BoxDecoration(color: NColors.deepEmerald, borderRadius: BorderRadius.circular(99)),
              child: Text('PDF', style: ts(8, FontWeight.w800, Colors.white)),
            ),
          ]),
          const Spacer(),
          for (final w in [0.9, 0.7, 0.8])
            Padding(
              padding: EdgeInsets.only(top: 5 * k),
              child: Row(children: [
                Icon(Icons.check_rounded, size: 11 * k, color: NColors.emerald),
                SizedBox(width: 5 * k),
                Expanded(
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: w,
                    child: Container(height: 6 * k, decoration: BoxDecoration(color: ink.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(3))),
                  ),
                ),
              ]),
            ),
        ]),
      _CardKind.trend => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Gelişim'), style: ts(10, FontWeight.w600, sub)),
          SizedBox(height: 6 * k),
          Expanded(child: CustomPaint(size: Size.infinite, painter: _TrendPainter(grow))),
        ]),
      _CardKind.items => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Madde analizi'), style: ts(10, FontWeight.w600, sub)),
          const Spacer(),
          for (final (i, v) in [0.85, 0.6, 0.35].indexed)
            Padding(
              padding: EdgeInsets.only(top: 5 * k),
              child: Row(children: [
                Text('${i + 1}', style: ts(9, FontWeight.w700, sub)),
                SizedBox(width: 6 * k),
                Expanded(
                  child: Stack(children: [
                    Container(height: 7 * k, decoration: BoxDecoration(color: ink.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(4))),
                    FractionallySizedBox(
                      widthFactor: v * grow,
                      child: Container(
                          height: 7 * k,
                          decoration: BoxDecoration(
                              color: [NColors.emerald, indigo, NColors.amber][i], borderRadius: BorderRadius.circular(4))),
                    ),
                  ]),
                ),
              ]),
            ),
        ]),
    };
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(12 * k),
      decoration: BoxDecoration(
        color: night ? const Color(0xFF1A2147) : Colors.white,
        borderRadius: BorderRadius.circular(20 * k),
        border: Border.all(color: (night ? Colors.white : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.10 : 0.08)),
        boxShadow: [
          BoxShadow(
              color: (night ? Colors.black : const Color(0xFF3B4BC8)).withValues(alpha: night ? 0.45 : 0.13),
              blurRadius: 30,
              offset: const Offset(0, 14)),
        ],
      ),
      child: body,
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double v;
  final Color track;
  _DonutPainter(this.v, this.track);
  @override
  void paint(Canvas canvas, Size s) {
    final r = Rect.fromLTWH(4, 4, s.width - 8, s.height - 8);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s.width * 0.14
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = track);
    canvas.drawArc(
        r,
        -math.pi / 2,
        math.pi * 2 * v,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = s.width * 0.14
          ..strokeCap = StrokeCap.round
          ..color = NColors.emerald);
  }

  @override
  bool shouldRepaint(_DonutPainter o) => o.v != v;
}

class _TrendPainter extends CustomPainter {
  final double k;
  _TrendPainter(this.k);
  @override
  void paint(Canvas canvas, Size s) {
    const pts = [0.7, 0.55, 0.62, 0.4, 0.45, 0.22, 0.1];
    final path = Path();
    for (var i = 0; i < pts.length; i++) {
      final p = Offset(s.width * i / (pts.length - 1), s.height * pts[i]);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    final m = path.computeMetrics().first;
    final part = m.extractPath(0, m.length * k);
    final fill = Path.from(part)
      ..lineTo(s.width * k, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(
        fill,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [NColors.emerald.withValues(alpha: 0.3), NColors.emerald.withValues(alpha: 0)],
          ).createShader(Offset.zero & s));
    canvas.drawPath(
        part,
        Paint()
          ..color = NColors.emerald
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);
  }

  @override
  bool shouldRepaint(_TrendPainter o) => o.k != k;
}
