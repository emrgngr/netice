import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import '../l10n/l10n.dart';

/// Netice ızgarası (4×4 daire, sağ üstte onay) + altında SINAV.
class BrandMark extends StatelessWidget {
  final double size;
  final bool showWord;
  const BrandMark({super.key, this.size = 40, this.showWord = false});

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _GridPainter(context.c));
}

class _GridPainter extends CustomPainter {
  final SinavColors c;
  _GridPainter(this.c);

  // 1 dolu, 0 boş, 2 onay
  static const _rows = [
    [1, 0, 0, 2],
    [1, 1, 0, 1],
    [1, 0, 1, 1],
    [1, 0, 0, 1],
  ];

  @override
  void paint(Canvas canvas, Size s) {
    final step = s.width / 4;
    final r = step * .38;
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        final o = Offset(step * (x + .5), step * (y + .5));
        final v = _rows[y][x];
        if (v == 1) {
          canvas.drawCircle(o, r, Paint()..color = c.dot);
        } else if (v == 0) {
          canvas.drawCircle(o, r * .9, Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1, r * .18)
            ..color = c.empty);
        } else {
          canvas.drawCircle(o, r, Paint()..color = c.em);
          final p = Path()
            ..moveTo(o.dx - r * .45, o.dy + r * .02)
            ..lineTo(o.dx - r * .1, o.dy + r * .38)
            ..lineTo(o.dx + r * .5, o.dy - r * .35);
          canvas.drawPath(p, Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = r * .26
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = Colors.white);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter o) => o.c != c;
}

/// Yatay logo: ızgara + "Netice" + altında aralıklı "SINAV" (zümrüt).
class BrandLockup extends StatelessWidget {
  final double height;
  const BrandLockup({super.key, this.height = 40});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      BrandMark(size: height),
      SizedBox(width: height * .28),
      Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Netice', style: TextStyle(fontSize: height * .56, height: 1, fontWeight: FontWeight.w800, color: c.ink, letterSpacing: -.5)),
        SizedBox(height: height * .06),
        Text('SINAV', style: TextStyle(fontSize: height * .26, height: 1, fontWeight: FontWeight.w800, color: c.em, letterSpacing: height * .14)),
      ]),
    ]);
  }
}

/// Yuvarlak köşeli kart.
class SCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;
  final double radius;
  const SCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.onTap, this.color, this.gradient, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final box = BoxDecoration(
      color: gradient == null ? (color ?? c.card) : null,
      gradient: gradient,
      borderRadius: BorderRadius.circular(radius),
      border: gradient == null ? Border.all(color: c.line) : null,
      boxShadow: c.dark ? null : [BoxShadow(color: const Color(0xFF0F1B3D).withValues(alpha: .05), blurRadius: 18, offset: const Offset(0, 6))],
    );
    return Container(
      decoration: box,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Lacivert kahraman kart zemini.
LinearGradient heroGradient(SinavColors c) =>
    LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.hero1, c.hero2]);

/// Halka gösterge (hedef halkası).
class Ring extends StatelessWidget {
  final double value; // 0–1
  final double size;
  final double stroke;
  final Color? color;
  final Color? track;
  final Widget? child;
  const Ring({super.key, required this.value, this.size = 96, this.stroke = 10, this.color, this.track, this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1).toDouble()),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (_, v, ch) => CustomPaint(
          painter: _RingPainter(v, stroke, color ?? c.acc, track ?? Colors.white.withValues(alpha: .14)),
          child: Center(child: ch),
        ),
        child: child,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double v, stroke;
  final Color color, track;
  _RingPainter(this.v, this.stroke, this.color, this.track);

  @override
  void paint(Canvas canvas, Size s) {
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, s.width - stroke, s.height - stroke);
    canvas.drawArc(rect, 0, math.pi * 2, false, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track);
    if (v > 0) {
      canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * v, false, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color);
    }
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.v != v || o.color != color;
}

/// İnce ilerleme çubuğu.
class Bar extends StatelessWidget {
  final double value;
  final Color? color;
  final double height;
  const Bar({super.key, required this.value, this.color, this.height = 6});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(children: [
          Positioned.fill(child: ColoredBox(color: c.line)),
          FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: value.clamp(0, 1).toDouble(),
            heightFactor: 1,
            child: ColoredBox(color: color ?? c.acc),
          ),
        ]),
      ),
    );
  }
}

/// Bölüm başlığı + isteğe bağlı sağ bağlantı.
class SectionTitle extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle(this.text, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Row(children: [
        Expanded(child: Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink))),
        if (action != null)
          InkWell(
            onTap: onAction,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Text(action!, style: TextStyle(fontWeight: FontWeight.w700, color: c.accInk)),
            ),
          ),
      ]),
    );
  }
}

/// Kare simge + altında yazı (hızlı erişim).
class QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? badge;
  const QuickTile({super.key, required this.icon, required this.label, required this.onTap, this.badge});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(color: c.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: c.line)),
              child: Icon(icon, color: c.accInk, size: 26),
            ),
            if (badge != null)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: c.acc, borderRadius: BorderRadius.circular(10)),
                  child: Text(badge!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: c.dark ? const Color(0xFF08102A) : Colors.white)),
                ),
              ),
          ]),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, maxLines: 2, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.sub, height: 1.2)),
        ]),
      ),
    );
  }
}

/// Küçük etiket.
class Pill extends StatelessWidget {
  final String text;
  final Color? bg;
  final Color? fg;
  final IconData? icon;
  const Pill(this.text, {super.key, this.bg, this.fg, this.icon});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg ?? c.accSoft, borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 14, color: fg ?? c.accInk), const SizedBox(width: 4)],
        Flexible(child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg ?? c.accInk))),
      ]),
    );
  }
}

/// Sayfa gövdesi: geniş ekranda ortalanmış, en çok [max] genişlikte.
class PageBody extends StatelessWidget {
  final List<Widget> children;
  final double max;
  final EdgeInsets padding;
  const PageBody({super.key, required this.children, this.max = 760, this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 32)});

  @override
  Widget build(BuildContext context) => ListView(
        padding: EdgeInsets.zero,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: max),
              child: Padding(padding: padding, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children)),
            ),
          ),
        ],
      );
}

/// Boş durum.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final Widget? action;
  const EmptyState({super.key, required this.icon, required this.title, required this.text, this.action});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(color: c.accSoft, shape: BoxShape.circle),
          child: Icon(icon, size: 36, color: c.accInk),
        ),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 6),
        Text(text, textAlign: TextAlign.center, style: TextStyle(color: c.sub, height: 1.4)),
        if (action != null) ...[const SizedBox(height: 18), action!],
      ]),
    );
  }
}

String fmtDuration(int seconds) {
  final m = seconds ~/ 60, s = seconds % 60;
  return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
}

String fmtNet(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2).replaceAll('.', ',');

List<String> get trMonths => [tr('Ocak'), tr('Şubat'), tr('Mart'), tr('Nisan'), tr('Mayıs'), tr('Haziran'), tr('Temmuz'), tr('Ağustos'), tr('Eylül'), tr('Ekim'), tr('Kasım'), tr('Aralık')];

String fmtDate(DateTime d) => '${d.day} ${trMonths[d.month - 1]} ${d.year}';
