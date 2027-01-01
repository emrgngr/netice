import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/phone_library.dart';
import '../theme.dart';
import '../widgets.dart';
import 'phone_lists.dart';

const _months = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];

/// Kaydırarak ayıklama: önce hangi fotoğraflara bakılacağı seçilir.
/// Kapanınca silinenleri (kimlik → boyut) ana sayfaya verir.
class SwipeStart extends StatefulWidget {
  final List<Shot> all;
  final PhoneLibrary lib;
  const SwipeStart(this.all, this.lib, {super.key});
  @override
  State<SwipeStart> createState() => _SwipeStartState();
}

class _SwipeStartState extends State<SwipeStart> {
  final gone = <String, int>{};

  Future<void> _go(String title, List<Shot> shots) async {
    final r = await Navigator.push<Map<String, int>>(
        context, MaterialPageRoute(builder: (_) => SwipeDeck(title, shots, widget.lib)));
    if (r != null && mounted) setState(() => gone.addAll(r));
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final all = [for (final s in widget.all) if (!gone.containsKey(s.id)) s];
    final months = <(int, int), List<Shot>>{};
    for (final s in all) {
      months.putIfAbsent((s.at.year, s.at.month), () => []).add(s);
    }
    Widget card(IconData icon, String title, List<Shot> l) => Panel(
          padding: const EdgeInsets.all(16),
          onTap: l.isEmpty ? null : () => _go(title, l),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            IconDisc(icon, size: 44),
            const SizedBox(height: 12),
            Text(title, style: ts(15.5, c.ink, FontWeight.w800, 1.25)),
            const SizedBox(height: 4),
            Text('${count(l.length)} öğe · ${bytes(l.fold(0, (a, s) => a + s.size))}', style: ts(13, c.sub, FontWeight.w600)),
          ]),
        );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) Navigator.of(context).pop(gone);
      },
      child: Scaffold(
        appBar: phoneBar(context, 'Kaydırarak ayıkla', 'Hangi fotoğraflara bakalım?', () => Navigator.of(context).pop(gone)),
        body: SafeArea(
          top: false,
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
            Panel(
              color: c.emSoft, padding: const EdgeInsets.all(16),
              child: Row(children: [
                const Art('kaydir', Icons.swipe_rounded, size: 74),
                const SizedBox(width: 14),
                Expanded(
                    child: Text('Sağa kaydırın kalsın, sola kaydırın silineceklere eklensin. En sonda hepsini bir kez daha görürsünüz.',
                        style: ts(14, c.ink, FontWeight.w600))),
              ]),
            ),
            const SizedBox(height: 14),
            CardGrid(minWidth: 150, maxColumns: 4, gap: 12, children: [
              card(Icons.shuffle_rounded, 'Rastgele 30', ([...all]..shuffle()).take(30).toList()),
              card(Icons.data_usage_rounded, 'En büyük 50',
                  ([...all]..sort((a, b) => b.size.compareTo(a.size))).take(50).toList()),
              for (final m in months.entries)
                card(Icons.calendar_month_rounded, '${_months[m.key.$2 - 1]} ${m.key.$1}', m.value),
            ]),
          ]),
        ),
      ),
    );
  }
}

class SwipeDeck extends StatefulWidget {
  final String title;
  final List<Shot> shots;
  final PhoneLibrary lib;
  const SwipeDeck(this.title, this.shots, this.lib, {super.key});
  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck> with SingleTickerProviderStateMixin {
  int at = 0;
  final drop = <String>{};
  final _thumbs = <String, Future<Uint8List?>>{};
  Offset pull = Offset.zero;
  late final _fly = AnimationController(vsync: this, duration: const Duration(milliseconds: 240));
  Offset _from = Offset.zero, _to = Offset.zero;
  bool? _choice;

  @override
  void initState() {
    super.initState();
    _fly
      ..addListener(() => setState(() => pull = Offset.lerp(_from, _to, Curves.easeOut.transform(_fly.value))!))
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) _landed();
      });
  }

  @override
  void dispose() {
    _fly.dispose();
    super.dispose();
  }

  void _landed() {
    final keep = _choice;
    setState(() {
      pull = Offset.zero;
      if (keep == null) return;
      final id = widget.shots[at].id;
      keep ? drop.remove(id) : drop.add(id);
      _thumbs.remove(id);
      at++;
      _choice = null;
    });
  }

  void _decide(bool? keep) {
    if (_fly.isAnimating || at >= widget.shots.length) return;
    final w = MediaQuery.sizeOf(context).width * 1.3;
    _choice = keep;
    _from = pull;
    _to = keep == null ? Offset.zero : Offset(keep ? w : -w, pull.dy);
    _fly.forward(from: 0);
  }

  void _undo() {
    if (at == 0 || _fly.isAnimating) return;
    setState(() {
      at--;
      drop.remove(widget.shots[at].id);
    });
  }

  Future<void> _review() async {
    final l = [for (final s in widget.shots) if (drop.contains(s.id)) s];
    final gone = await Navigator.push<Map<String, int>>(
        context,
        MaterialPageRoute(builder: (_) => ShotListPage('Silinecekler', 'Kalsın dediğinize dokunun', l, widget.lib, picked: true)));
    if (!mounted) return;
    if (gone != null && gone.isNotEmpty) Navigator.of(context).pop(gone);
  }

  Future<void> _leave() async {
    if (drop.isNotEmpty &&
        !await confirm(context, title: 'Ayıklamadan çıkılsın mı?',
            lines: ['${count(drop.length)} öğeyi silineceklere eklediniz ama henüz hiçbiri silinmedi. Çıkarsanız hepsi yerinde kalır.'],
            ok: 'Çık')) {
      return;
    }
    if (mounted) Navigator.of(context).pop(<String, int>{});
  }

  Future<Uint8List?> _thumb(Shot s) => _thumbs[s.id] ??= s.thumb(900);

  Widget _photo(C c, Shot s) => ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: ColoredBox(
          color: c.dark ? const Color(0xFF0B1A14) : const Color(0xFFE4E0D4),
          child: Stack(fit: StackFit.expand, children: [
            FutureBuilder(
              key: ValueKey(s.id),
              future: _thumb(s),
              builder: (_, d) => d.data == null
                  ? Center(child: Icon(s.video ? Icons.movie_rounded : Icons.image_rounded, color: c.sub, size: 54))
                  : Image.memory(d.data!, fit: BoxFit.contain, gaplessPlayback: true),
            ),
            if (s.video)
              const Center(child: Icon(Icons.play_circle_fill_rounded, color: Color(0xE6FFFFFF), size: 74, shadows: [Shadow(blurRadius: 12)])),
            Positioned(
              left: 14, bottom: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                decoration: BoxDecoration(color: const Color(0xB3000000), borderRadius: BorderRadius.circular(16)),
                child: Text('${day(s.at)} · ${bytes(s.size)}', style: ts(13.5, Colors.white, FontWeight.w700, 1.2)),
              ),
            ),
          ]),
        ),
      );

  Widget _stamp(String text, Color color, bool left, double v) => Positioned(
        top: 26, left: left ? 22 : null, right: left ? null : 22,
        child: Opacity(
          opacity: v.clamp(0, 1),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(18)),
            child: Text(text, style: ts(18, Colors.white, FontWeight.w800, 1.2)),
          ),
        ),
      );

  Widget _round(IconData icon, String label, Color bg, Color fg, VoidCallback? onTap, [double size = 68]) =>
      Column(mainAxisSize: MainAxisSize.min, children: [
        Material(
          color: onTap == null ? bg.withValues(alpha: .35) : bg, shape: const CircleBorder(), clipBehavior: Clip.antiAlias,
          child: InkWell(
              onTap: onTap,
              child: Semantics(
                  button: true, label: label,
                  child: SizedBox.square(dimension: size, child: Icon(icon, color: fg, size: size * .46)))),
        ),
        const SizedBox(height: 6),
        ExcludeSemantics(child: Text(label, style: ts(13, C.of(context).ink, FontWeight.w700, 1.2))),
      ]);

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final n = widget.shots.length, end = at >= n;
    final size = widget.shots.where((s) => drop.contains(s.id)).fold(0, (a, s) => a + s.size);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) _leave();
      },
      child: Scaffold(
        appBar: phoneBar(context, widget.title, end ? 'Bitti' : '${count(at + 1)} / ${count(n)}', _leave, [
          TextButton(onPressed: drop.isEmpty ? null : _review, child: Text('Bitir (${count(drop.length)})')),
          const SizedBox(width: 6),
        ]),
        body: SafeArea(
          top: false,
          child: end
              ? ListView(padding: const EdgeInsets.all(18), children: [
                  EmptyNote('geri', Icons.check_circle_rounded, 'Hepsine baktınız',
                      drop.isEmpty
                          ? 'Hiçbirini silineceklere eklemediniz, hepsi yerinde.'
                          : '${count(drop.length)} öğe silineceklere eklendi, toplam ${bytes(size)}. Silmeden önce bir kez daha bakın.',
                      action: Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
                        OutlinedButton.icon(onPressed: _undo, icon: const Icon(Icons.undo_rounded, size: 20), label: const Text('Geri al')),
                        drop.isEmpty
                            ? FilledButton(onPressed: _leave, child: const Text('Kapat'))
                            : FilledButton(onPressed: _review, child: const Text('Silineceklere bak')),
                      ])),
                ])
              : Padding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
                  child: Column(children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(value: at / n, minHeight: 7, color: c.em, backgroundColor: c.emSoft)),
                    const SizedBox(height: 14),
                    Expanded(
                      child: Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
                        if (at + 1 < n)
                          Transform.scale(
                              scale: .94 + .06 * math.min(1, pull.dx.abs() / 200), child: _photo(c, widget.shots[at + 1])),
                        Transform.translate(
                          offset: pull,
                          child: Transform.rotate(
                            angle: pull.dx / 1400,
                            child: GestureDetector(
                              onPanUpdate: _fly.isAnimating ? null : (d) => setState(() => pull += d.delta),
                              onPanEnd: (d) {
                                final x = pull.dx + d.velocity.pixelsPerSecond.dx * .12;
                                _decide(x > 110 ? true : x < -110 ? false : null);
                              },
                              child: Stack(fit: StackFit.expand, children: [
                                _photo(c, widget.shots[at]),
                                _stamp('Kalsın', const Color(0xFF047857), true, pull.dx / 90),
                                _stamp('Silinsin', const Color(0xFFC62828), false, -pull.dx / 90),
                              ]),
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 16),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                      _round(Icons.delete_rounded, 'Silinsin', const Color(0xFFC62828), Colors.white, () => _decide(false)),
                      _round(Icons.undo_rounded, 'Geri al', c.goldSoft, c.goldInk, at == 0 ? null : _undo, 54),
                      _round(Icons.favorite_rounded, 'Kalsın', c.btn, Colors.white, () => _decide(true)),
                    ]),
                  ]),
                ),
        ),
      ),
    );
  }
}
