import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import '../l10n/l10n.dart';

/// Karalama kalemi renkleri (gündüz ve gecede görünür).
const scratchColors = [Color(0xFFE8467C), Color(0xFF2DD4BF), Color(0xFFF59E0B), Color(0xFF3B82F6)];

/// Kalem, fosforlu vurgu kalemi ve silgi.
enum ScratchTool { pen, marker, eraser }

class ScratchStroke {
  final Color color;
  final double width;
  final List<Offset> points = [];
  ScratchStroke(this.color, this.width);

  /// Silgi [o] noktasında bu çizgiye değiyor mu?
  bool hit(Offset o, double r) {
    final reach = r + width / 2;
    if (points.length == 1) return (points.first - o).distance <= reach;
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1], ab = points[i] - a;
      final len2 = ab.distanceSquared;
      final t = len2 == 0 ? 0.0 : (((o - a).dx * ab.dx + (o - a).dy * ab.dy) / len2).clamp(0.0, 1.0);
      if ((a + ab * t - o).distance <= reach) return true;
    }
    return false;
  }
}

/// Soru üzerine karalama katmanı. [active] değilken dokunuşları alttaki şıklara
/// geçirir, çizimler görünmeye devam eder. Açıkken tek parmak ya da kalem çizer;
/// iki parmak (bilgisayarda fare tekerleği) sayfayı kaydırır.
class ScratchLayer extends StatefulWidget {
  final List<ScratchStroke> strokes;
  final bool active;
  final Color pen;
  final ScratchTool tool;
  final VoidCallback onChanged;

  /// Sayfayı bu kadar kaydır (iki parmak ya da tekerlek).
  final ValueChanged<double>? onScroll;
  const ScratchLayer({super.key, required this.strokes, required this.active, required this.pen, required this.onChanged, this.tool = ScratchTool.pen, this.onScroll});

  @override
  State<ScratchLayer> createState() => _ScratchLayerState();
}

class _ScratchLayerState extends State<ScratchLayer> {
  final _down = <int>{};
  int? _drawing;
  ScratchStroke? _stroke;

  void _start(PointerDownEvent e) {
    _down.add(e.pointer);
    if (_down.length > 1) {
      // İkinci parmak geldi: yeni başlayan çizgi bırakılır, sayfa kaydırılır.
      if (_stroke != null) widget.strokes.remove(_stroke);
      _stroke = null;
      _drawing = null;
      widget.onChanged();
      return;
    }
    _drawing = e.pointer;
    if (widget.tool == ScratchTool.eraser) {
      _erase(e.localPosition);
      return;
    }
    final marker = widget.tool == ScratchTool.marker;
    _stroke = ScratchStroke(marker ? widget.pen.withValues(alpha: .32) : widget.pen, marker ? 18 : 3.2)..points.add(e.localPosition);
    widget.strokes.add(_stroke!);
    widget.onChanged();
  }

  void _move(PointerMoveEvent e) {
    if (_down.length > 1) {
      // Her parmak kendi hareketini bildirir: ortalaması kadar kaydırılır.
      widget.onScroll?.call(-e.delta.dy / _down.length);
      return;
    }
    if (e.pointer != _drawing) return;
    if (widget.tool == ScratchTool.eraser) {
      _erase(e.localPosition);
    } else if (_stroke != null) {
      _stroke!.points.add(e.localPosition);
      widget.onChanged();
    }
  }

  void _end(PointerEvent e) {
    _down.remove(e.pointer);
    if (e.pointer == _drawing) {
      _drawing = null;
      _stroke = null;
    }
  }

  void _erase(Offset o) {
    final n = widget.strokes.length;
    widget.strokes.removeWhere((s) => s.hit(o, 12));
    if (widget.strokes.length != n) widget.onChanged();
  }

  @override
  void didUpdateWidget(ScratchLayer old) {
    super.didUpdateWidget(old);
    if (!widget.active) {
      _down.clear();
      _drawing = null;
      _stroke = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final paint = CustomPaint(painter: _ScratchPainter(widget.strokes), child: const SizedBox.expand());
    if (!widget.active) return IgnorePointer(child: paint);
    return Listener(
      onPointerDown: _start,
      onPointerMove: _move,
      onPointerUp: _end,
      onPointerCancel: _end,
      onPointerSignal: (e) {
        if (e is PointerScrollEvent) widget.onScroll?.call(e.scrollDelta.dy);
      },
      onPointerPanZoomUpdate: (e) => widget.onScroll?.call(-e.panDelta.dy),
      // Dokunuş hemen sahiplenilir: yatay çizgi "geri dön" kaydırması sayılmasın.
      child: RawGestureDetector(
        behavior: HitTestBehavior.opaque,
        gestures: {
          EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(EagerGestureRecognizer.new, (_) {}),
        },
        child: paint,
      ),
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

/// Karalama çubuğu: ekranın altında, başparmağın altında tek satır.
/// Kalem / vurgu kalemi / silgi, renkler (silgide "Hepsini sil"), geri al, kapat.
class ScratchDock extends StatelessWidget {
  final Color pen;
  final ScratchTool tool;
  final ValueChanged<Color> onPen;
  final ValueChanged<ScratchTool> onTool;
  final VoidCallback? onUndo, onClear;
  final VoidCallback onClose;
  const ScratchDock({
    super.key,
    required this.pen,
    required this.tool,
    required this.onPen,
    required this.onTool,
    required this.onUndo,
    required this.onClear,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget button(IconData icon, String tip, VoidCallback? onTap, {bool on = false, Color? color}) => Tooltip(
          message: tip,
          child: Semantics(
            button: true,
            selected: on,
            label: tip,
            child: InkResponse(
              onTap: onTap,
              radius: 24,
              child: Container(
                width: 38,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: on ? c.btn : null, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, size: 21, color: on ? Colors.white : (onTap == null ? c.mute.withValues(alpha: .5) : color ?? c.ink)),
              ),
            ),
          ),
        );
    return Material(
      color: c.bg2,
      child: Container(
        decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line))),
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
        alignment: Alignment.center,
        // Çok dar ekranda satır kırılmaz, bütün çubuk birlikte küçülür.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            button(Icons.edit_rounded, tr('Kalem'), () => onTool(ScratchTool.pen), on: tool == ScratchTool.pen),
            button(Icons.border_color_rounded, tr('Vurgu kalemi'), () => onTool(ScratchTool.marker), on: tool == ScratchTool.marker),
            button(Icons.auto_fix_normal_rounded, tr('Silgi'), () => onTool(ScratchTool.eraser), on: tool == ScratchTool.eraser),
            Container(width: 1, height: 26, margin: const EdgeInsets.symmetric(horizontal: 7), color: c.line),
            if (tool == ScratchTool.eraser)
              TextButton(
                onPressed: onClear,
                style: TextButton.styleFrom(foregroundColor: c.bad, minimumSize: const Size(128, 40), padding: const EdgeInsets.symmetric(horizontal: 8)),
                child: Text(tr('Hepsini sil')),
              )
            else
              for (final col in scratchColors)
                Semantics(
                  button: true,
                  selected: col == pen,
                  child: GestureDetector(
                    key: ValueKey('kalem-${scratchColors.indexOf(col)}'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onPen(col),
                    child: SizedBox(
                      width: 32,
                      height: 40,
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 140),
                          width: col == pen ? 27 : 21,
                          height: col == pen ? 27 : 21,
                          decoration: BoxDecoration(color: col, shape: BoxShape.circle, border: col == pen ? Border.all(color: c.ink, width: 2.5) : null),
                        ),
                      ),
                    ),
                  ),
                ),
            Container(width: 1, height: 26, margin: const EdgeInsets.symmetric(horizontal: 7), color: c.line),
            button(Icons.undo_rounded, tr('Geri al'), onUndo),
            button(Icons.close_rounded, tr('Karalamayı kapat'), onClose),
          ]),
        ),
      ),
    );
  }
}
