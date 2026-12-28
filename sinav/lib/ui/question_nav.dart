import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'theme.dart';

/// Deneme/test çözerken soru gezintisi: üstte özet + ilerleme çubuğu + kayan
/// soru şeridi, "Tüm sorular" ızgarası (filtreli, ders bölümlü).
///
/// Renkler: cevaplı yeşil (yazı beyaz), boş gri, işaretli turuncu; konu
/// testinde doğru yeşil, yanlış kırmızı. Şu anki soru kalın çerçeveyle
/// vurgulanır ve şeritte her zaman ortaya kaydırılır.
class QuestionNavData {
  final int count;
  final int current;
  final bool Function(int k) answered;
  final bool Function(int k) marked;

  /// Konu testinde: true doğru, false yanlış, null henüz gösterilmedi.
  final bool? Function(int k) result;

  /// Her sorunun dersi; tek ders varsa null (bölüm başlığı gösterilmez).
  final List<String>? subjects;

  const QuestionNavData({
    required this.count,
    required this.current,
    required this.answered,
    required this.marked,
    required this.result,
    this.subjects,
  });

  int get answeredCount => [for (var k = 0; k < count; k++) if (answered(k)) k].length;
  int get markedCount => [for (var k = 0; k < count; k++) if (marked(k)) k].length;
  int get emptyCount => count - answeredCount;

  /// Ders bölümleri: (ders adı, soru sıraları). Karma testte aynı dersin
  /// dağınık soruları tek başlık altında toplanır.
  List<(String, List<int>)> get sections {
    final s = subjects;
    if (s == null) return [('', [for (var k = 0; k < count; k++) k])];
    final out = <String, List<int>>{};
    for (var k = 0; k < count; k++) {
      out.putIfAbsent(s[k], () => []).add(k);
    }
    return [for (final e in out.entries) (e.key, e.value)];
  }

  /// [k] sorusunda yeni ders bölümü başlıyor mu? Yalnız dersler sırayla dizildiyse
  /// (gerçek sınav düzeni); karma testte her soruda ders değişir, ayraç konmaz.
  bool startsSection(int k) {
    final s = subjects;
    if (s == null || k == 0 || s[k] == s[k - 1]) return false;
    return _ordered;
  }

  bool get _ordered {
    final s = subjects!;
    var changes = 0;
    for (var k = 1; k < count; k++) {
      if (s[k] != s[k - 1]) changes++;
    }
    return changes + 1 == s.toSet().length;
  }
}

/// Doğru cevabın dolgu yeşili: iki uygulamada, gündüz ve gece aynı (yazı beyaz).
const dogruYesil = Color(0xFF047857);

/// Bir soru kutusunun renkleri.
(Color bg, Color fg, Color border) _tileColors(SinavColors c, QuestionNavData d, int k) {
  final r = d.result(k);
  if (r != null) return r ? (dogruYesil, Colors.white, dogruYesil) : (c.bad, Colors.white, c.bad);
  if (d.answered(k)) return (c.btn, Colors.white, c.btn);
  if (d.marked(k)) return (c.warn.withValues(alpha: c.dark ? .22 : .14), c.dark ? const Color(0xFFFBBF24) : c.warn, c.warn);
  return (c.card, c.sub, c.line);
}

/// Tek soru kutusu (şerit ve ızgarada ortak).
class QuestionTile extends StatelessWidget {
  final QuestionNavData data;
  final int index;
  final double size;
  final VoidCallback onTap;
  const QuestionTile({super.key, required this.data, required this.index, required this.onTap, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final (bg, fg, border) = _tileColors(c, data, index);
    // Şu anki boş soru hafif vurgulu zeminde.
    final cur = index == data.current;
    final marked = data.marked(index);
    final text = cur && bg == c.card ? c.ink : fg;
    return Semantics(
      button: true,
      selected: cur,
      label: tr('Soru {0}', [index + 1]),
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(
            child: Material(
              color: bg,
              borderRadius: BorderRadius.circular(size * .3),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(size * .3),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size * .3),
                    border: Border.all(color: cur ? c.acc : border, width: cur ? 2.5 : 1),
                    boxShadow: cur ? [BoxShadow(color: c.acc.withValues(alpha: .35), blurRadius: 10, offset: const Offset(0, 3))] : null,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: size < 40 ? 13 : 14.5, color: text),
                  ),
                ),
              ),
            ),
          ),
          // İşaretli ama cevaplı soru: sağ üstte turuncu işaret.
          if (marked && (data.answered(index) || data.result(index) != null))
            Positioned(
              right: -3,
              top: -3,
              child: Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(color: c.warn, shape: BoxShape.circle, border: Border.all(color: c.bg, width: 1.5)),
                child: const Icon(Icons.bookmark_rounded, size: 9, color: Colors.white),
              ),
            ),
        ]),
      ),
    );
  }
}

/// Üst bölüm: "3 / 20", ilerleme çubuğu, "Tüm sorular"; altında kayan numaralar.
/// Şeritte yalnız eşit kutular durur; dersin adı sorunun başında yazar.
class QuestionStrip extends StatefulWidget {
  final QuestionNavData data;
  final ValueChanged<int> onJump;

  /// Tüm sorular paneli (geniş ekranda yan panel varken null).
  final VoidCallback? onOpenGrid;
  const QuestionStrip({super.key, required this.data, required this.onJump, this.onOpenGrid});

  @override
  State<QuestionStrip> createState() => _QuestionStripState();
}

class _QuestionStripState extends State<QuestionStrip> {
  static const _enAz = 40.0, _gap = 7.0;
  final scroll = ScrollController();

  /// Bir kutunun boşluğuyla birlikte genişliği. Şeride tam sayıda kutu sığacak
  /// biçimde hesaplanır; kenarda yarım kutu kalmaz.
  double _adim = _enAz + _gap;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _center(animate: false));
  }

  @override
  void didUpdateWidget(QuestionStrip old) {
    super.didUpdateWidget(old);
    if (old.data.current != widget.data.current) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _center());
    }
  }

  /// Şu anki soruyu şeridin ortasına getirir; şerit hep kutu başında durur.
  void _center({bool animate = true}) {
    if (!mounted || !scroll.hasClients) return;
    final pos = scroll.position;
    final sigan = (pos.viewportDimension / _adim).round();
    final to = ((widget.data.current - (sigan - 1) ~/ 2) * _adim).clamp(0.0, pos.maxScrollExtent);
    if (animate) {
      scroll.animateTo(to, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic);
    } else {
      scroll.jumpTo(to);
    }
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final d = widget.data;
    final answered = d.answeredCount;
    final marked = d.markedCount;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 2),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: '${d.current + 1}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
              TextSpan(text: ' / ${d.count}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: c.mute)),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Semantics(
              label: tr('{0} / {1} cevaplı', [answered, d.count]),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: d.count == 0 ? 0 : answered / d.count),
                duration: const Duration(milliseconds: 300),
                builder: (_, v, _) => LinearProgressIndicator(value: v, minHeight: 9, borderRadius: BorderRadius.circular(9), color: c.btn, backgroundColor: c.line),
              ),
            ),
          ),
          if (marked > 0) ...[
            const SizedBox(width: 10),
            Icon(Icons.bookmark_rounded, size: 16, color: c.dark ? const Color(0xFFFBBF24) : c.warn),
            Text('$marked', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: c.dark ? const Color(0xFFFBBF24) : c.warn)),
          ],
          if (widget.onOpenGrid != null)
            TextButton.icon(
              onPressed: widget.onOpenGrid,
              style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.only(left: 10, right: 4)),
              icon: const Icon(Icons.grid_view_rounded, size: 18),
              label: Text(tr('Tüm sorular')),
            )
          else
            const SizedBox(height: 40),
        ]),
        LayoutBuilder(builder: (context, box) {
          final sigan = math.max(1, box.maxWidth ~/ (_enAz + _gap));
          final adim = box.maxWidth / sigan;
          if ((adim - _adim).abs() > .01) {
            _adim = adim;
            WidgetsBinding.instance.addPostFrameCallback((_) => _center(animate: false));
          }
          final kutu = adim - _gap;
          return SizedBox(
            height: kutu + 12,
            child: ListView.builder(
              controller: scroll,
              scrollDirection: Axis.horizontal,
              physics: _KutuFizigi(adim),
              itemExtent: adim,
              itemCount: d.count,
              itemBuilder: (_, k) => Stack(alignment: Alignment.center, children: [
                QuestionTile(data: d, index: k, size: kutu, onTap: () => widget.onJump(k)),
                // Gerçek sınav düzeninde yeni ders: kutular arasında ince çizgi.
                if (d.startsSection(k))
                  PositionedDirectional(
                    start: 0,
                    top: (kutu + 12 - 24) / 2,
                    child: Container(width: 2.5, height: 24, decoration: BoxDecoration(color: c.acc, borderRadius: BorderRadius.circular(2))),
                  ),
              ]),
            ),
          );
        }),
      ]),
    );
  }
}

/// Şerit kaydırılınca hep bir kutunun başında durur.
class _KutuFizigi extends ScrollPhysics {
  final double adim;
  const _KutuFizigi(this.adim, {super.parent});

  @override
  _KutuFizigi applyTo(ScrollPhysics? ancestor) => _KutuFizigi(adim, parent: buildParent(ancestor));

  @override
  Simulation? createBallisticSimulation(ScrollMetrics position, double velocity) {
    if (position.outOfRange) return super.createBallisticSimulation(position, velocity);
    // Hızlı savurmada gidilecek yer, en yakın kutu başına yuvarlanır.
    final hedef = super.createBallisticSimulation(position, velocity)?.x(double.infinity) ?? position.pixels;
    final to = ((hedef.isFinite ? hedef : position.pixels) / adim).round() * adim;
    final son = to.clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((son - position.pixels).abs() < toleranceFor(position).distance) return null;
    return ScrollSpringSimulation(spring, position.pixels, son, velocity, tolerance: toleranceFor(position));
  }

  @override
  bool get allowImplicitScrolling => false;
}

enum QuestionFilter { all, empty, marked, answered }

/// Tüm sorular ızgarası: filtre, ders bölümleri, renk açıklaması.
/// Alt panelde ([showSheet]) ve geniş ekranda yan panelde kullanılır.
class QuestionGrid extends StatefulWidget {
  final QuestionNavData data;
  final ValueChanged<int> onJump;
  final VoidCallback? onFinish;
  final String? finishLabel;
  final ScrollController? controller;
  final bool sheet;
  const QuestionGrid({
    super.key,
    required this.data,
    required this.onJump,
    this.onFinish,
    this.finishLabel,
    this.controller,
    this.sheet = false,
  });

  /// Telefonda/tablette alttan açılan "Tüm sorular" paneli.
  static Future<void> showSheet(BuildContext context, {required QuestionNavData data, required ValueChanged<int> onJump, VoidCallback? onFinish, String? finishLabel}) {
    final c = context.c;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: c.bg2,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      constraints: const BoxConstraints(maxWidth: 760),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: .72,
        minChildSize: .4,
        maxChildSize: .95,
        builder: (ctx, sc) => QuestionGrid(
          data: data,
          controller: sc,
          sheet: true,
          onJump: (k) {
            Navigator.of(ctx).pop();
            onJump(k);
          },
          onFinish: onFinish == null
              ? null
              : () {
                  Navigator.of(ctx).pop();
                  onFinish();
                },
          finishLabel: finishLabel,
        ),
      ),
    );
  }

  @override
  State<QuestionGrid> createState() => _QuestionGridState();
}

class _QuestionGridState extends State<QuestionGrid> {
  QuestionFilter filter = QuestionFilter.all;

  bool _match(int k) {
    final d = widget.data;
    final done = d.answered(k) || d.result(k) != null;
    return switch (filter) {
      QuestionFilter.all => true,
      QuestionFilter.empty => !done,
      QuestionFilter.marked => d.marked(k),
      QuestionFilter.answered => done,
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final d = widget.data;
    final chips = [
      (QuestionFilter.all, tr('Tümü'), d.count),
      (QuestionFilter.empty, tr('Boş'), d.emptyCount),
      (QuestionFilter.marked, tr('İşaretli'), d.markedCount),
      (QuestionFilter.answered, tr('Cevaplı'), d.answeredCount),
    ];
    final sections = d.sections;
    final anyMatch = [for (var k = 0; k < d.count; k++) if (_match(k)) k].isNotEmpty;
    return ListView(
      controller: widget.controller,
      padding: EdgeInsets.fromLTRB(18, widget.sheet ? 0 : 16, 18, 18),
      children: [
        Row(children: [
          Icon(Icons.grid_view_rounded, color: c.accInk, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(tr('Tüm sorular'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink))),
          Text(tr('{0} / {1} cevaplı', [d.answeredCount, d.count]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700, fontSize: 13)),
        ]),
        const SizedBox(height: 12),
        // Filtre: dört eşit bölme (sayı + ad); seçili olan yeşil, yazı beyaz.
        Row(children: [
          for (final (j, (f, label, n)) in chips.indexed) ...[
            if (j > 0) const SizedBox(width: 6),
            Expanded(
              child: Material(
                color: filter == f ? c.btn : c.card,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(() => filter = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: filter == f ? c.btn : c.line),
                    ),
                    child: Column(children: [
                      Text('$n', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: filter == f ? Colors.white : c.ink)),
                      Text(label,
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: filter == f ? Colors.white : c.sub)),
                    ]),
                  ),
                ),
              ),
            ),
          ],
        ]),
        const SizedBox(height: 6),
        for (final (name, qs) in sections)
          if (qs.any(_match)) ...[
            if (d.subjects != null)
              Padding(
                padding: const EdgeInsets.only(top: 14, bottom: 8),
                child: Row(children: [
                  Container(width: 4, height: 16, decoration: BoxDecoration(color: c.acc, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(width: 8),
                  Expanded(child: Text(name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                  Text(
                    tr('{0} / {1} cevaplı', [qs.where((k) => d.answered(k) || d.result(k) != null).length, qs.length]),
                    style: TextStyle(color: c.mute, fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ]),
              )
            else
              const SizedBox(height: 10),
            LayoutBuilder(builder: (_, box) {
              // Kutular satırı tam doldurur (sağda boşluk kalmaz).
              const gap = 8.0;
              final cols = ((box.maxWidth + gap) / (46 + gap)).floor().clamp(4, 14);
              final size = ((box.maxWidth - gap * (cols - 1)) / cols).clamp(36.0, 58.0);
              return Wrap(spacing: gap, runSpacing: gap, children: [
                for (final k in qs)
                  if (_match(k)) QuestionTile(data: d, index: k, size: size, onTap: () => widget.onJump(k)),
              ]);
            }),
          ],
        if (!anyMatch)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Text(
              filter == QuestionFilter.marked ? tr('İşaretli soru yok. Sonra dönmek istediğin soruda "İşaretle"ye dokun.') : tr('Bu filtrede soru yok.'),
              textAlign: TextAlign.center,
              style: TextStyle(color: c.sub, height: 1.4),
            ),
          ),
        const SizedBox(height: 16),
        Wrap(spacing: 14, runSpacing: 8, children: [
          _Legend(color: c.btn, label: tr('Cevaplı')),
          _Legend(color: c.card, border: c.line, label: tr('Boş')),
          _Legend(color: c.warn, label: tr('İşaretli')),
          _Legend(color: Colors.transparent, border: c.acc, label: tr('Şu anki soru'), thick: true),
        ]),
        if (widget.onFinish != null) ...[
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: widget.onFinish,
            icon: const Icon(Icons.flag_circle_outlined),
            label: Text(widget.finishLabel ?? tr('Testi bitir')),
          ),
        ],
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final Color? border;
  final String label;
  final bool thick;
  const _Legend({required this.color, required this.label, this.border, this.thick = false});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
          border: border == null ? null : Border.all(color: border!, width: thick ? 2 : 1),
        ),
      ),
      const SizedBox(width: 6),
      Text(label, style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
    ]);
  }
}
