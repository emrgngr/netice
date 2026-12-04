import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import '../l10n/l10n.dart';

/// Karalama kalemi renkleri (gündüz ve gecede görünür).
const scratchColors = [Color(0xFFE8467C), Color(0xFF2DD4BF), Color(0xFFF59E0B), Color(0xFF3B82F6)];

class ScratchStroke {
  final Color color;
  final double width;
  final List<Offset> points = [];
  ScratchStroke(this.color, this.width);
}

/// Soru üzerine parmakla ya da kalemle karalama katmanı. [active] değilken
/// dokunuşları alttaki şıklara geçirir, çizimler görünmeye devam eder.
class ScratchLayer extends StatelessWidget {
  final List<ScratchStroke> strokes;
  final bool active;
  final Color pen;
  final VoidCallback onChanged;
  const ScratchLayer({super.key, required this.strokes, required this.active, required this.pen, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final paint = CustomPaint(painter: _ScratchPainter(strokes), child: const SizedBox.expand());
    if (!active) return IgnorePointer(child: paint);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (d) {
        strokes.add(ScratchStroke(pen, 3.2)..points.add(d.localPosition));
        onChanged();
      },
      onPanUpdate: (d) {
        if (strokes.isEmpty) return;
        strokes.last.points.add(d.localPosition);
        onChanged();
      },
      child: paint,
    );
  }
}

class _ScratchPainter extends CustomPainter {
  final List<ScratchStroke> strokes;
  _ScratchPainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in strokes) {
      final p = Paint()
        ..color = s.color
        ..strokeWidth = s.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      if (s.points.length == 1) {
        canvas.drawCircle(s.points.first, s.width / 2, p..style = PaintingStyle.fill);
        continue;
      }
      final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
      for (final o in s.points.skip(1)) {
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(path, p);
    }
  }

  @override
  bool shouldRepaint(_ScratchPainter o) => true;
}

/// Karalama araç çubuğu: renk, geri al, temizle, kapat.
class ScratchToolbar extends StatelessWidget {
  final Color pen;
  final ValueChanged<Color> onPen;
  final VoidCallback? onUndo, onClear;
  final VoidCallback onClose;
  const ScratchToolbar({super.key, required this.pen, required this.onPen, required this.onUndo, required this.onClear, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: c.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: c.line)),
      child: Row(children: [
        Icon(Icons.draw_rounded, color: c.accInk, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(tr('Karalama açık: parmağınla ya da kalemle çiz'), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600))),
        for (final col in scratchColors)
          GestureDetector(
            onTap: () => onPen(col),
            child: Container(
              width: 24,
              height: 24,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(color: col, shape: BoxShape.circle, border: Border.all(color: col == pen ? c.ink : Colors.transparent, width: 2.5)),
            ),
          ),
        IconButton(tooltip: tr('Geri al'), onPressed: onUndo, icon: const Icon(Icons.undo_rounded), visualDensity: VisualDensity.compact),
        IconButton(tooltip: tr('Temizle'), onPressed: onClear, icon: const Icon(Icons.delete_sweep_outlined), visualDensity: VisualDensity.compact),
        IconButton(tooltip: tr('Kapat'), onPressed: onClose, icon: const Icon(Icons.close_rounded), visualDensity: VisualDensity.compact),
      ]),
    );
  }
}
