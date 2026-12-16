import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'brand_mark.dart';

/// Açılış müziğinin vuruşları. Beş açılış sesinin (assets/sounds/acilis_*.mp3)
/// hepsi aynı ritimdedir: 0,51 sn'den başlayarak 0,223 sn arayla beş nota,
/// ardından 2,37 sn'de güçlü vuruş (ses dosyalarından ölçüldü). Sahneler bu
/// anlara göre zamanlanır; animasyonun t değeri 0..1 = 0..3,2 sn.
class SplashBeat {
  SplashBeat._();

  /// Animasyon süresi (sn).
  static const seconds = 3.2;

  /// Görsel vuruşun sesten biraz önce başlaması (dolma/büyüme birkaç kare
  /// sürdüğü için göz, vuruşu notayla aynı anda görür).
  static const lead = 0.04;

  /// i. notanın (0..4) saniyesi (görsel öncülük dahil).
  static double noteSec(int i) => 0.508 + 0.223 * i - lead;

  /// i. notanın t değeri.
  static double note(int i) => noteSec(i) / seconds;

  /// Güçlü vuruşun t değeri (harfler "SINAV"a oturur, onay işareti konur).
  static const hit = (2.37 - 0.01) / seconds;
}

/// Netice ile aynı renkler (açılış sahnesi Netice'deki "Optik tarama" ile aynı dilde).
class _N {
  static const ink = Color(0xFF0F1B3D);
  static const emerald = Color(0xFF10B981);
  static const deepEmerald = Color(0xFF059669);
  static const pink = Color(0xFFE8467C);
}

/// Netice Sınav açılış sahnesi ("Optik tarama", Netice'deki açılışın kardeşi):
/// optik form kartı belirir, zümrüt tarama ışığı iner, daireler dolar, kart
/// uygulama simgesine dönüşür; ardından "Netice SINAV" yazısı açılır.
class SinavSplashScene extends StatelessWidget {
  final double t;
  final bool night;
  const SinavSplashScene({super.key, required this.t, required this.night});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) => _tarama(Size(c.maxWidth, c.maxHeight)));

  double seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  bool _wide(Size s) => s.width >= 700;

  Widget _tarama(Size s) {
    final wide = _wide(s);
    final cy = s.height * (wide ? 0.40 : 0.40);
    final tile = wide ? 196.0 : 168.0;
    final textTop = cy + tile / 2 + 34;
    final ink = night ? Colors.white : _N.ink;
    final cw = math.min(s.width * 0.62, wide ? 290.0 : 250.0);
    final ch = cw * 1.32;
    final pillA = seg(0.50, 0.56) * (1 - seg(0.58, 0.64));
    return Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _SoftBg(night: night, t: t, glowA: _N.pink, glowB: _N.emerald)),
      CustomPaint(painter: _ScanPainter(t: t, night: night, cy: cy, tile: tile, wide: wide)),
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
                color: _N.deepEmerald,
                borderRadius: BorderRadius.circular(99),
                boxShadow: [BoxShadow(color: _N.emerald.withValues(alpha: 0.4), blurRadius: 14, offset: const Offset(0, 4))],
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
      _footer(s, ink, _N.emerald),
    ]);
  }

  Widget _wordmark(double start, Color ink, bool wide,
      {double sloganAlpha = 0.6}) {
    final word = seg(start, start + 0.22, Curves.easeInOutCubic);
    final slogan = seg(start + 0.14, start + 0.32);
    final ln = seg(start + 0.18, start + 0.38, Curves.easeInOutCubic);
    final sinav = seg(start + 0.10, start + 0.28);
    const lineColors = [Color(0x00E8467C), _N.pink, _N.emerald, Color(0x0010B981)];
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
          child: BrandText('Netice',
              style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: wide ? 60 : 46,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.4,
                  height: 1.0,
                  color: ink)),
        ),
      ),
      const SizedBox(height: 8),
      // "SINAV" geniş harf aralığından toplanarak gelir.
      Opacity(
        opacity: sinav,
        child: Text('SINAV',
            style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: wide ? 20 : 16,
                fontWeight: FontWeight.w800,
                height: 1.0,
                letterSpacing: (wide ? 9 : 7) + 10 * (1 - sinav),
                color: night ? const Color(0xFF34D399) : _N.deepEmerald)),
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
        child: Text(tr('OKU. ÇÖZ. NETİCEYİ GÖR.'),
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

  Widget _footer(Size s, Color ink, Color bar) {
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
    Color check = _N.emerald,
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
    final m = _seg(SplashBeat.hit - 0.16, SplashBeat.hit, Curves.easeInOutCubic);
    final enter = _seg(0.02, 0.22);
    final cw = _lerp(cw0, tile, m);
    final ch = _lerp(ch0, tile, m);
    final center = Offset(s.width / 2, cy + 40 * (1 - enter));
    final card = Rect.fromCenter(center: center, width: cw, height: ch);
    final radius = _lerp(22, tile * 0.26, m);
    final rr = RRect.fromRectAndRadius(card, Radius.circular(radius));
    final ink = night ? Colors.white : _N.ink;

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

    // Tarama çizgisi kartın üstünden aşağı iner; geçtiği satırın daireleri
    // dolar. Dört satır müziğin 2.–5. notasında dolacak biçimde zamanlanır.
    final sc = _scanAt(t * SplashBeat.seconds, (gc.dy - card.top) / ch, cell / ch);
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
        ink: night ? Colors.white : _N.ink,
        ring: (night ? Colors.white : _N.ink).withValues(alpha: night ? 0.26 : 0.22),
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
              colors: [_N.emerald.withValues(alpha: 0), _N.emerald.withValues(alpha: 0.22 * la)],
            ).createShader(trail));
      canvas.drawRect(
          Rect.fromLTRB(card.left - 14, lineY - 3, card.right + 14, lineY + 3),
          Paint()
            ..color = _N.emerald.withValues(alpha: 0.55 * la)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
      canvas.drawRect(Rect.fromLTRB(card.left - 14, lineY - 1, card.right + 14, lineY + 1), Paint()..color = const Color(0xFF6EE7B7).withValues(alpha: la));
      canvas.restore();
    }

    // Vizör köşeleri: ilk notada kartın çevresinde belirir, okuma bitince içe kilitlenir.
    final vA = _seg(SplashBeat.note(0) - 0.03, SplashBeat.note(0) + 0.03) * (1 - _seg(0.58, 0.66));
    if (vA > 0) {
      final lock = _seg(0.50, 0.58, Curves.easeOutBack);
      final vr = card.inflate(_lerp(22, 10, lock));
      final len = math.min(cw, ch) * 0.16;
      final vp = Paint()
        ..color = _N.emerald.withValues(alpha: vA)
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

    // Güçlü vuruşta simgeye dönüşen kartın üzerinden geçen ışık.
    final sw = _seg(SplashBeat.hit, SplashBeat.hit + 0.17, Curves.easeInOutCubic);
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

  /// Tarama çizgisinin konumu (0..1), [sec] saniyesinde. [gcF] ızgara
  /// merkezinin, [cellF] bir hücrenin kart yüksekliğine oranı. Çizgi 0,25
  /// sn'de üstten yola çıkar, 1. satırı 2. notada, 4. satırı 5. notada geçer
  /// (aralarda sabit hızla), sonra aynı hızla kartın altına iner.
  static double _scanAt(double sec, double gcF, double cellF) {
    double pos(int row) => (gcF + cellF * (row - 1.5) + 0.3 * cellF - 0.04) / 0.92;
    const t0 = 0.25;
    final n1 = SplashBeat.noteSec(1), n4 = SplashBeat.noteSec(4);
    final a = pos(0), b = pos(3);
    final v = (b - a) / (n4 - n1);
    if (sec <= t0) return 0;
    if (sec < n1) {
      // Hızlı başlar, 1. satıra varırken satırlar arasındaki hıza yavaşlar.
      final u = (sec - t0) / (n1 - t0);
      final k = (v * (n1 - t0) / a).clamp(0.0, 1.9);
      return a * ((2 - k) * u + (k - 1) * u * u);
    }
    return _clamp01(a + v * (sec - n1));
  }

  @override
  bool shouldRepaint(_ScanPainter o) => o.t != t || o.night != night;
}

double _lerp(double a, double b, double t) => a + (b - a) * t;
// ======================================================================
// SINAV sahnesi (varsayılan)

/// "SINAV" öne çıkan açılış: optik formdaki beş cevap dairesi (A–E) sırayla
/// kalemle kodlanır, her birinde bir harf belirir (S·I·N·A·V); daireler
/// açılıp harfler büyük "SINAV" yazısına dönüşür, köşeye onay işareti konur,
/// üstte küçük "Netice", altta slogan belirir.
class SinavHeroScene extends StatelessWidget {
  final double t;
  final bool night;
  const SinavHeroScene({super.key, required this.t, required this.night});

  static const letters = ['S', 'I', 'N', 'A', 'V'];

  double seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  /// i. dairenin kodlanma anı.
  static double fillAt(int i) => SplashBeat.note(i);

  Color _final(int i) {
    final a = night ? const Color(0xFFF472A0) : _N.pink;
    final b = night ? const Color(0xFF34D399) : _N.deepEmerald;
    return i < 4 ? a : b;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final s = Size(box.maxWidth, box.maxHeight);
        final wide = s.width >= 700;
        final ink = night ? Colors.white : _N.ink;
        final cy = s.height * 0.44;
        const gap = 12.0;
        final d = math.min((s.width - 48 - 4 * gap) / 5, wide ? 104.0 : 64.0);
        final rowW = 5 * d + 4 * gap;
        final big = math.min(wide ? 168.0 : 116.0, s.width * 0.29);
        const spacing = 6.0;
        // Son yazıdaki harf genişlikleri (Anton, büyük punto).
        final widths = [
          for (final l in letters)
            (TextPainter(textDirection: TextDirection.ltr, text: TextSpan(text: l, style: TextStyle(fontFamily: 'Anton', fontSize: big, height: 1.0)))..layout()).width
        ];
        final wordW = widths.fold<double>(0, (a, b) => a + b) + spacing * 4;
        // Harfler güçlü vuruşta büyük yazıya oturur, vuruşla birlikte nabız atar.
        const hit = SplashBeat.hit;
        final m = seg(hit - 0.17, hit, Curves.easeInOutCubic);
        final pulse = 1 + 0.035 * math.sin(math.pi * seg(hit, hit + 0.12));
        final children = <Widget>[
          CustomPaint(painter: _SoftBg(night: night, t: t, glowA: _N.pink, glowB: _N.emerald, soft: 1.1)),
          CustomPaint(painter: _BubbleField(t: t, night: night)),
        ];
        // Cevap daireleri ve harf etiketleri.
        var fx = s.width / 2 - wordW / 2;
        for (var i = 0; i < 5; i++) {
          final bx = s.width / 2 - rowW / 2 + i * (d + gap) + d / 2;
          final appear = seg(0.02 + i * 0.025, 0.14 + i * 0.025, Curves.easeOutBack);
          final fill = seg(fillAt(i), fillAt(i) + 0.06, Curves.easeOutBack);
          final last = i == 4;
          final fillColor = last ? _N.deepEmerald : _N.pink;
          // Daire: kodlandıktan sonra harfe dönüşürken genişleyip söner.
          children.add(Positioned(
            left: bx - d / 2,
            top: cy - d / 2,
            width: d,
            height: d,
            child: Opacity(
              opacity: (appear.clamp(0.0, 1.0) * (1 - m)).clamp(0.0, 1.0),
              child: Transform.scale(
                scale: (0.5 + 0.5 * appear) * (1 + 0.5 * m),
                child: CustomPaint(painter: _AnswerBubble(fill: fill, color: fillColor, night: night)),
              ),
            ),
          ));
          // A–E etiketleri dairelerin üstünde.
          children.add(Positioned(
            left: bx - 20,
            width: 40,
            top: cy - d / 2 - 26,
            child: Opacity(
              opacity: (appear.clamp(0.0, 1.0) * 0.55 * (1 - seg(0.48, 0.58))).clamp(0.0, 1.0),
              child: Text(String.fromCharCode(65 + i),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'PlusJakartaSans', fontWeight: FontWeight.w800, fontSize: 13, color: ink)),
            ),
          ));
          // Harf: dairede beyaz, sonra büyük yazıdaki yerine kayar.
          final small = d * 0.62 / big;
          final scale = _lerp(small, 1, m) * pulse;
          final tx = _lerp(bx, fx + widths[i] / 2, m);
          final letterIn = seg(fillAt(i) + 0.02, fillAt(i) + 0.07);
          children.add(Positioned(
            left: tx - widths[i],
            width: widths[i] * 2,
            top: cy - big / 2,
            height: big,
            child: Opacity(
              opacity: letterIn,
              child: Transform.scale(
                scale: scale,
                child: Text(letters[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Anton', fontSize: big, height: 1.0, color: Color.lerp(Colors.white, _final(i), m))),
              ),
            ),
          ));
          fx += widths[i] + spacing;
        }
        // Onay işareti: "V" harfinin sağ üstünde (zümrüt zemin, beyaz işaret).
        final chk = seg(hit, hit + 0.10, Curves.elasticOut);
        if (chk > 0) {
          final r = big * 0.15;
          final c = Offset(s.width / 2 + wordW / 2 + r * 1.5, cy - big * 0.50);
          children.add(Positioned(
            left: c.dx - r * 2,
            top: c.dy - r * 2,
            width: r * 4,
            height: r * 4,
            child: CustomPaint(painter: _CheckBadge(k: chk, tick: seg(hit + 0.03, hit + 0.11), ripple: seg(hit, hit + 0.24))),
          ));
        }
        // Üstte küçük "Netice" (marka), altta çizgi ve slogan.
        final top = seg(hit - 0.02, hit + 0.12);
        final ln = seg(hit, hit + 0.16, Curves.easeInOutCubic);
        final slogan = seg(hit + 0.04, hit + 0.20);
        children.addAll([
          Positioned(
            left: 0,
            right: 0,
            top: cy - big / 2 - (wide ? 56 : 46) - 10 * (1 - top),
            child: Opacity(
              opacity: top,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                SizedBox.square(dimension: wide ? 30 : 24, child: CustomPaint(painter: _MiniMark(night: night))),
                const SizedBox(width: 8),
                BrandText('Netice',
                    style: TextStyle(fontFamily: 'PlusJakartaSans', fontWeight: FontWeight.w800, fontSize: wide ? 26 : 21, letterSpacing: -0.6, color: ink)),
              ]),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: cy + big / 2 + 14,
            child: Column(children: [
              Container(
                width: wordW * ln,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: LinearGradient(colors: [_final(0), _final(4)]),
                ),
              ),
              const SizedBox(height: 18),
              Opacity(
                opacity: slogan,
                child: Text(tr('OKU. ÇÖZ. NETİCEYİ GÖR.'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: wide ? 14 : 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.2 + 2 * (1 - slogan),
                        color: ink.withValues(alpha: 0.7))),
              ),
            ]),
          ),
          _progress(s, ink),
        ]);
        return Stack(fit: StackFit.expand, children: children);
      });

  Widget _progress(Size s, Color ink) => Positioned(
        left: 0,
        right: 0,
        bottom: 46,
        child: Opacity(
          opacity: seg(0.74, 0.9) * (1 - seg(0.95, 1.0)),
          child: Center(
            child: SizedBox(
              width: 96,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(value: seg(0.74, 1.0, Curves.easeInOut), minHeight: 2, color: _N.emerald, backgroundColor: ink.withValues(alpha: 0.14)),
              ),
            ),
          ),
        ),
      );
}

/// Cevap dairesi: boş halka; kodlanınca içten dışa dolar (kalemle karalanmış gibi).
class _AnswerBubble extends CustomPainter {
  final double fill;
  final Color color;
  final bool night;
  _AnswerBubble({required this.fill, required this.color, required this.night});

  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.width / 2;
    canvas.drawCircle(
        c + const Offset(0, 6),
        r * 0.95,
        Paint()
          ..color = (night ? Colors.black : _N.ink).withValues(alpha: (night ? 0.35 : 0.08) * (0.4 + 0.6 * fill))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10));
    canvas.drawCircle(c, r - 1.5, Paint()..color = night ? const Color(0xFF141B3D) : Colors.white);
    canvas.drawCircle(
        c,
        r - 1.5,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..color = (night ? Colors.white : _N.ink).withValues(alpha: night ? 0.35 : 0.28));
    if (fill > 0) {
      canvas.drawCircle(c, (r - 1.5) * fill.clamp(0.0, 1.15), Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_AnswerBubble o) => o.fill != fill || o.night != night;
}

/// Zümrüt onay rozeti, yayılan halka ile.
class _CheckBadge extends CustomPainter {
  final double k, tick, ripple;
  _CheckBadge({required this.k, required this.tick, required this.ripple});

  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.width / 4;
    if (ripple > 0 && ripple < 1) {
      canvas.drawCircle(
          c,
          r * (1 + 1.0 * ripple),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = _N.emerald.withValues(alpha: 0.6 * (1 - ripple)));
    }
    canvas.drawCircle(c, r * k, Paint()..color = _N.deepEmerald);
    if (tick > 0) {
      final path = Path()
        ..moveTo(c.dx - r * 0.45, c.dy + r * 0.02)
        ..lineTo(c.dx - r * 0.1, c.dy + r * 0.38)
        ..lineTo(c.dx + r * 0.5, c.dy - r * 0.32);
      final m = path.computeMetrics().first;
      canvas.drawPath(
          m.extractPath(0, m.length * tick),
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = r * 0.26
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round);
    }
  }

  @override
  bool shouldRepaint(_CheckBadge o) => o.k != k || o.tick != tick || o.ripple != ripple;
}

/// Küçük Netice logosu (4×4 daire, sağ üstte onay).
class _MiniMark extends CustomPainter {
  final bool night;
  _MiniMark({required this.night});

  @override
  void paint(Canvas canvas, Size s) {
    final ink = night ? Colors.white : _N.ink;
    _paintMark(canvas, s.center(Offset.zero), s.width / 4,
        fill: (_) => 1,
        ringA: 1,
        ink: ink,
        ring: ink.withValues(alpha: 0.25),
        checkK: 1,
        tickK: 1,
        check: _N.deepEmerald);
  }

  @override
  bool shouldRepaint(_MiniMark o) => o.night != night;
}

/// Arka planda yavaşça yükselen soluk cevap daireleri (optik form dokusu).
class _BubbleField extends CustomPainter {
  final double t;
  final bool night;
  _BubbleField({required this.t, required this.night});

  @override
  void paint(Canvas canvas, Size s) {
    final appear = Curves.easeOut.transform(_clamp01(t / 0.25));
    const step = 34.0;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = (night ? Colors.white : _N.ink).withValues(alpha: (night ? 0.05 : 0.045) * appear);
    final dy = -t * 40;
    final cols = (s.width / step).ceil() + 1;
    final rows = (s.height / step).ceil() + 2;
    for (var y = 0; y < rows; y++) {
      for (var x = 0; x < cols; x++) {
        final o = Offset(x * step + (y.isOdd ? step / 2 : 0), y * step + dy % step);
        canvas.drawCircle(o, 8, p);
      }
    }
  }

  @override
  bool shouldRepaint(_BubbleField o) => o.t != t || o.night != night;
}
