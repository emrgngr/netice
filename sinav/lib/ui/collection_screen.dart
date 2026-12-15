import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/models.dart';
import '../core/progress.dart';
import 'hap_screen.dart';
import 'scope.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

const _gold1 = Color(0xFFFBBF24);
const _gold2 = Color(0xFFF472B6);

/// Hap bilgi koleksiyonu: gördüğün kartlar albüme düşer; "Sınavda çıkar"
/// kartları parlak (nadir) kartlardır.
class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final subjects = Content.subjectsOf(p.activeExam);
    final all = Content.hapsOf(p.activeExam);
    final got = all.where((h) => p.seenHaps.contains(h.id)).length;
    final shiny = all.where((h) => h.hot && p.seenHaps.contains(h.id)).length;
    final shinyAll = all.where((h) => h.hot).length;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Hap bilgi koleksiyonu')), actions: [
        if (all.isNotEmpty) IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.haps(context, tr('{0} hap bilgileri', [p.exam.name]), all), icon: const Icon(Icons.picture_as_pdf_outlined)),
        const SizedBox(width: 4),
      ]),
      body: all.isEmpty
          ? EmptyState(icon: Icons.collections_bookmark_outlined, title: tr('Koleksiyon yakında'), text: tr('Bu sınavın hap bilgileri hazırlanıyor.'))
          : PageBody(max: 980, children: [
              SCard(
                gradient: heroGradient(c),
                art: 'soru_bankasi',
                radius: 24,
                padding: const EdgeInsets.all(18),
                child: Row(children: [
                  Ring(
                    value: got / all.length,
                    size: 86,
                    stroke: 9,
                    color: c.acc2,
                    child: Text('${(got / all.length * 100).round()}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('{0} / {1} kart toplandı', [got, all.length]), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(tr('✨ {0} / {1} parlak kart', [shiny, shinyAll]), style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(tr('Parlak kartlar sınavda sık çıkan bilgilerdir.'), style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 12.5)),
                    ]),
                  ),
                ]),
              ),
              for (final s in subjects)
                if (s.topics.any((t) => t.haps.isNotEmpty)) ...[
                  SectionTitle(s.name, action: '${[for (final t in s.topics) ...t.haps].where((h) => p.seenHaps.contains(h.id)).length} / ${s.topics.fold<int>(0, (a, t) => a + t.haps.length)}'),
                  LayoutBuilder(builder: (context, box) {
                    final cols = math.max(3, (box.maxWidth / 150).floor());
                    final w = (box.maxWidth - (cols - 1) * 10) / cols;
                    final haps = [for (final t in s.topics) ...t.haps];
                    return Wrap(spacing: 10, runSpacing: 10, children: [
                      for (final h in haps) SizedBox(width: w, height: w * 1.3, child: _HapCard(hap: h, p: p, color: Color(s.color), all: haps)),
                    ]);
                  }),
                ],
            ]),
    );
  }
}

class _HapCard extends StatelessWidget {
  final Hap hap;
  final Progress p;
  final Color color;
  final List<Hap> all;
  const _HapCard({required this.hap, required this.p, required this.color, required this.all});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final seen = p.seenHaps.contains(hap.id);
    final known = p.knownHaps.contains(hap.id);
    void open() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HapScreen(title: tr('Hap bilgi'), haps: [hap])));
    if (!seen) {
      return InkWell(
        onTap: open,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(color: c.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: c.line, width: 1.5)),
          alignment: Alignment.center,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.lock_outline_rounded, color: c.mute, size: 26),
            const SizedBox(height: 6),
            Text(hap.hot ? tr('Parlak kart') : tr('Kilitli'), style: TextStyle(color: c.mute, fontWeight: FontWeight.w700, fontSize: 12)),
          ]),
        ),
      );
    }
    final inner = Container(
      margin: EdgeInsets.all(hap.hot ? 3 : 0),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(hap.hot ? 13 : 16),
        border: hap.hot ? null : Border.all(color: known ? c.em : color.withValues(alpha: .6), width: 1.5),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const Spacer(),
          if (hap.hot) const Text('✨', style: TextStyle(fontSize: 14)),
          if (known) Icon(Icons.check_circle_rounded, color: c.em, size: 16),
        ]),
        const SizedBox(height: 6),
        // Uzun soru kartın ortasında kesilmesin: sığan satır kadar gösterilir, sonu "…".
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final lineH = 12.5 * 1.3 * MediaQuery.textScalerOf(context).scale(1);
              final lines = (box.maxHeight / lineH).floor().clamp(1, 12);
              return Text(hap.front, maxLines: lines, overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.3));
            },
          ),
        ),
      ]),
    );
    return InkWell(
      onTap: open,
      borderRadius: BorderRadius.circular(16),
      child: hap.hot
          ? Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(colors: [_gold1, _gold2], begin: Alignment.topLeft, end: Alignment.bottomRight),
                boxShadow: [BoxShadow(color: _gold1.withValues(alpha: .35), blurRadius: 12)],
              ),
              child: inner,
            )
          : inner,
    );
  }
}

/// Konu haritası "fethet": her konu bir bölge; okudukça ve doğru çözdükçe
/// bölge renklenir, %90'ı geçince fethedilir.
class ConquerScreen extends StatelessWidget {
  const ConquerScreen({super.key});

  /// Konunun fetih oranı (0–1): okuma %40, çözülen soru %30, başarı %30.
  static double score(Progress p, Topic t) {
    var v = p.readTopics.contains(t.id) ? .4 : 0.0;
    final s = p.topicStats[t.id];
    if (s != null && t.questions.isNotEmpty) {
      v += .3 * math.min(1, (s[0] + s[1]) / t.questions.length);
      v += .3 * (p.topicRate(t.id) ?? 0);
    }
    final seen = t.haps.where((h) => p.seenHaps.contains(h.id)).length;
    if (t.haps.isNotEmpty && v < 1) v = math.min(1, v + .05 * seen / t.haps.length);
    return v.clamp(0, 1).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final topics = Content.topicsOf(p.activeExam);
    final done = topics.where((t) => score(p, t) >= .9).length;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Konu haritası'))),
      body: topics.isEmpty
          ? EmptyState(icon: Icons.map_outlined, title: tr('Harita yakında'), text: tr('Bu sınavın konuları hazırlanıyor.'))
          : PageBody(max: 980, children: [
              SCard(
                gradient: heroGradient(c),
                art: 'sinavlar',
                radius: 24,
                padding: const EdgeInsets.all(18),
                child: Row(children: [
                  const Text('🏰', style: TextStyle(fontSize: 40)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('{0} / {1} konu fethedildi', [done, topics.length]), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(tr('Konuyu oku, hap bilgilerine bak, sorularını doğru çöz; bölge renklenir.'),
                          style: TextStyle(color: Colors.white.withValues(alpha: .8), height: 1.35)),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: 8),
              Wrap(spacing: 14, runSpacing: 6, children: [
                _Legend(color: c.line, text: tr('Keşfedilmedi')),
                _Legend(color: c.acc.withValues(alpha: .5), text: tr('Kuşatmada')),
                _Legend(color: c.em, text: tr('Fethedildi')),
              ]),
              for (final s in Content.subjectsOf(p.activeExam)) ...[
                SectionTitle(s.name),
                Wrap(spacing: 10, runSpacing: 10, children: [
                  for (final t in s.topics) _Region(topic: t, value: score(p, t), color: Color(s.color)),
                ]),
              ],
            ]),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;
  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 14, height: 14, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(color: context.c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
      ]);
}

class _Region extends StatelessWidget {
  final Topic topic;
  final double value;
  final Color color;
  const _Region({required this.topic, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final won = value >= .9;
    final bg = won ? c.em : Color.lerp(c.card, color, value * .8)!;
    final fg = won || value > .45 ? Colors.white : c.ink;
    return InkWell(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: topic))),
      borderRadius: BorderRadius.circular(18),
      child: ClipPath(
        clipper: _HexClipper(),
        child: Container(
          width: 150,
          height: 112,
          color: bg,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          alignment: Alignment.center,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(won ? '🚩' : '${(value * 100).round()}%', style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: won ? 20 : 15)),
            const SizedBox(height: 4),
            Text(topic.title, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis,
                style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 12, height: 1.2)),
          ]),
        ),
      ),
    );
  }
}

class _HexClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    final d = s.width * .16;
    return Path()
      ..moveTo(d, 0)
      ..lineTo(s.width - d, 0)
      ..lineTo(s.width, s.height / 2)
      ..lineTo(s.width - d, s.height)
      ..lineTo(d, s.height)
      ..lineTo(0, s.height / 2)
      ..close();
  }

  @override
  bool shouldReclip(_HexClipper o) => false;
}
