import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Başarı anında [child] arkasına bir kez yağan konfeti. Parçalar yerine oturur ve
/// durur. Cihazda "hareketi azalt" açıksa doğrudan durmuş hâli görünür.
class Konfeti extends StatefulWidget {
  final bool active;
  final Widget child;
  const Konfeti({super.key, required this.active, required this.child});

  @override
  State<Konfeti> createState() => _KonfetiState();
}

class _KonfetiState extends State<Konfeti> with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.active || _anim.isAnimating || _anim.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _anim.value = 1;
    } else {
      _anim.forward();
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.active) return widget.child;
    return Stack(children: [
      Positioned.fill(
        child: IgnorePointer(
          child: RepaintBoundary(child: CustomPaint(painter: _KonfetiPainter(_anim, context.c.acc2, Directionality.of(context) == TextDirection.rtl))),
        ),
      ),
      widget.child,
    ]);
  }
}

class _KonfetiPainter extends CustomPainter {
  final Animation<double> anim;
  final Color accent;
  final bool rtl;
  _KonfetiPainter(this.anim, this.accent, this.rtl) : super(repaint: anim);

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(7);
    final colors = [accent, Colors.white, const Color(0xFF7BE0B4), Color.lerp(accent, Colors.white, .45)!];
    for (var i = 0; i < 26; i++) {
      // Parçalar çizimin olduğu yanda toplanır, yazının üstüne binmez.
      final fx = .56 + rnd.nextDouble() * .42;
      final x = (rtl ? 1 - fx : fx) * size.width;
      final endY = (.05 + rnd.nextDouble() * .9) * size.height;
      final delay = rnd.nextDouble() * .35;
      final spin = rnd.nextDouble() * math.pi * 2;
      final w = 4 + rnd.nextDouble() * 4;
      final t = Curves.easeOutCubic.transform(((anim.value - delay) / (1 - delay)).clamp(0.0, 1.0));
      if (t == 0) continue;
      canvas
        ..save()
        ..translate(x + math.sin(t * math.pi * 2 + spin) * 8 * (1 - t), -12 + (endY + 12) * t)
        ..rotate(spin + (1 - t) * 7);
      final paint = Paint()..color = colors[i % colors.length].withValues(alpha: .85);
      if (i % 4 == 0) {
        canvas.drawCircle(Offset.zero, w * .45, paint);
      } else {
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: w * 1.5, height: w * .75), const Radius.circular(1.5)), paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_KonfetiPainter old) => old.accent != accent || old.rtl != rtl;
}
