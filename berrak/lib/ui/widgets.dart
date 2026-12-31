import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';

TextStyle ts(double size, Color color, [FontWeight w = FontWeight.w500, double h = 1.4]) =>
    TextStyle(fontSize: size, color: color, fontWeight: w, height: h);

/// Canva ile hazırlanan 3B çizim; yoksa aynı yerde simge durur.
class Art extends StatelessWidget {
  final String name;
  final IconData icon;
  final double size;
  const Art(this.name, this.icon, {super.key, this.size = 92});
  @override
  Widget build(BuildContext context) => Image.asset('assets/cizim/$name.webp',
      width: size, height: size, fit: BoxFit.contain, excludeFromSemantics: true,
      errorBuilder: (_, _, _) => IconDisc(icon, size: size * .62));
}

class IconDisc extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? color, bg;
  const IconDisc(this.icon, {super.key, this.size = 48, this.color, this.bg});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Container(
      width: size, height: size, alignment: Alignment.center,
      decoration: BoxDecoration(color: bg ?? c.emSoft, borderRadius: BorderRadius.circular(size * .34)),
      child: Icon(icon, size: size * .52, color: color ?? c.em),
    );
  }
}

/// Yuvarlak köşeli kart. [selected] zümrüt çerçeve çizer.
class Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final bool selected;
  final Color? color;
  const Panel({super.key, required this.child, this.padding = const EdgeInsets.all(22), this.onTap,
      this.selected = false, this.color});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final shape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: selected ? c.em : c.line, width: selected ? 2 : 1));
    return Material(
      color: color ?? c.card, shape: shape, clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
    );
  }
}

/// Eşit genişlikte, satır içinde eşit boyda kartlar.
class CardGrid extends StatelessWidget {
  final List<Widget> children;
  final double minWidth, gap;
  final int maxColumns;
  const CardGrid({super.key, required this.children, this.minWidth = 300, this.gap = 16, this.maxColumns = 4});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, b) {
        final n = math.max(1, math.min(maxColumns, ((b.maxWidth + gap) / (minWidth + gap)).floor()));
        return Column(children: [
          for (var i = 0; i < children.length; i += n)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : gap),
              child: IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var k = 0; k < n; k++) ...[
                    if (k > 0) SizedBox(width: gap),
                    Expanded(child: i + k < children.length ? children[i + k] : const SizedBox()),
                  ]
                ]),
              ),
            ),
        ]);
      });
}

class Heading extends StatelessWidget {
  final String title, sub;
  final Widget? trailing;
  const Heading(this.title, this.sub, {super.key, this.trailing});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: ts(28, c.ink, FontWeight.w800, 1.2)),
            const SizedBox(height: 6),
            Text(sub, style: ts(15, c.sub)),
          ]),
        ),
        if (trailing != null) ...[const SizedBox(width: 20), trailing!],
      ]),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.fromLTRB(2, 28, 2, 14),
      child: Text(text, style: ts(18, C.of(context).ink, FontWeight.w800)));
}

/// Zümrüt üst panel. Ana düğmesi altındır.
class Hero2 extends StatelessWidget {
  final Widget child;
  const Hero2({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: DecoratedBox(
        decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.hero1, c.hero2])),
        child: CustomPaint(painter: _Pearls(), child: Padding(padding: const EdgeInsets.all(28), child: child)),
      ),
    );
  }
}

/// Logodaki ızgara, panelin köşesinde çok silik.
class _Pearls extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final fill = Paint()..color = const Color(0x0DFFFFFF);
    final ring = Paint()
      ..color = const Color(0x14FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const g = ['1002', '1101', '1011', '1001'];
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        final o = Offset(s.width - 230 + x * 64, 24 + y * 64);
        canvas.drawCircle(o, 22, g[y][x] == '1' ? fill : ring);
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class GoldButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  const GoldButton(this.label, this.icon, this.onPressed, {super.key});
  @override
  Widget build(BuildContext context) => FilledButton.icon(
        style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFE9C46A), foregroundColor: const Color(0xFF2B1F05),
            disabledBackgroundColor: const Color(0x55E9C46A), disabledForegroundColor: const Color(0xCCFFFFFF)),
        onPressed: onPressed, icon: Icon(icon, size: 21), label: Text(label),
      );
}

/// Disk doluluk halkası.
class DiskRing extends StatelessWidget {
  final double ratio, size;
  const DiskRing(this.ratio, {super.key, this.size = 150});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: ratio), duration: const Duration(milliseconds: 900), curve: Curves.easeOutCubic,
        builder: (_, v, _) => SizedBox.square(
          dimension: size,
          child: CustomPaint(
            painter: _Ring(v),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('%${(v * 100).round()}', style: ts(size * .24, Colors.white, FontWeight.w800, 1.1)),
              Text('dolu', style: ts(size * .095, const Color(0xFFD5EBE2), FontWeight.w600)),
            ]),
          ),
        ),
      );
}

class _Ring extends CustomPainter {
  final double v;
  _Ring(this.v);
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width * .1;
    final r = Rect.fromLTWH(w / 2, w / 2, s.width - w, s.height - w);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = const Color(0x26FFFFFF));
    canvas.drawArc(r, -math.pi / 2, math.pi * 2 * v, false,
        p..color = v > .9 ? const Color(0xFFFF9B8A) : v > .75 ? const Color(0xFFE9C46A) : const Color(0xFF5CF5BC));
  }

  @override
  bool shouldRepaint(_Ring o) => o.v != v;
}

/// Sayfanın altında duran seçim çubuğu.
class ActionBar2 extends StatelessWidget {
  final String title, sub;
  final List<Widget> actions;
  const ActionBar2({super.key, required this.title, required this.sub, required this.actions});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Text(title, style: ts(18, c.ink, FontWeight.w800, 1.3)),
      Text(sub, style: ts(13.5, c.sub)),
    ]);
    return Material(
      color: c.card, elevation: 10, shadowColor: const Color(0x55000000),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
        child: LayoutBuilder(
          builder: (_, b) => b.maxWidth < 560
              ? Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  text,
                  const SizedBox(height: 10),
                  Wrap(spacing: 10, runSpacing: 8, alignment: WrapAlignment.end, children: actions),
                ])
              : Row(children: [
                  Expanded(child: text),
                  for (final a in actions) Padding(padding: const EdgeInsets.only(left: 10), child: a),
                ]),
        ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color? color, bg;
  const Pill(this.text, {super.key, this.icon, this.color, this.bg});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(color: bg ?? c.emSoft, borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 15, color: color ?? c.em), const SizedBox(width: 5)],
        Flexible(child: Text(text, style: ts(12.5, color ?? c.em, FontWeight.w700))),
      ]),
    );
  }
}

/// Seçenek hapı (klasör, süre, boyut seçimi).
class Choice extends StatelessWidget {
  final String text;
  final bool on;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  const Choice(this.text, this.on, this.onTap, {super.key, this.onRemove});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Semantics(
      button: true, selected: on,
      child: Material(
        color: on ? c.btn : c.card,
        shape: StadiumBorder(side: BorderSide(color: on ? c.btn : c.line, width: 1.4)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(child: Text(text, style: ts(14, on ? Colors.white : c.ink, FontWeight.w700, 1.2))),
              if (onRemove != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: InkWell(onTap: onRemove, child: Icon(Icons.close, size: 17, color: on ? Colors.white : c.sub)),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

class EmptyNote extends StatelessWidget {
  final String art, title, text;
  final IconData icon;
  final Widget? action;
  const EmptyNote(this.art, this.icon, this.title, this.text, {super.key, this.action});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Panel(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 42),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(children: [
            Art(art, icon, size: 150),
            const SizedBox(height: 14),
            Text(title, textAlign: TextAlign.center, style: ts(20, c.ink, FontWeight.w800)),
            const SizedBox(height: 6),
            Text(text, textAlign: TextAlign.center, style: ts(15, c.sub)),
            if (action != null) ...[const SizedBox(height: 20), action!],
          ]),
        ),
      ),
    );
  }
}

Future<bool> confirm(BuildContext context,
    {required String title, required List<String> lines, required String ok, bool danger = false}) async {
  final c = C.of(context);
  return await showDialog<bool>(
        context: context,
        builder: (x) => AlertDialog(
          title: Text(title, style: ts(21, c.ink, FontWeight.w800)),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final l in lines)
                Padding(padding: const EdgeInsets.only(bottom: 10), child: Text(l, style: ts(15, c.sub))),
            ]),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          actions: [
            OutlinedButton(onPressed: () => Navigator.pop(x, false), child: const Text('Vazgeç')),
            FilledButton(
                style: danger ? FilledButton.styleFrom(backgroundColor: const Color(0xFFC62828)) : null,
                onPressed: () => Navigator.pop(x, true), child: Text(ok)),
          ],
        ),
      ) ??
      false;
}

void toast(BuildContext context, String text) => ScaffoldMessenger.of(context)
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating, width: math.min(560, MediaQuery.sizeOf(context).width - 32),
      backgroundColor: const Color(0xFF062C22), duration: const Duration(seconds: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      content: Text(text, style: ts(14.5, Colors.white, FontWeight.w600))));
