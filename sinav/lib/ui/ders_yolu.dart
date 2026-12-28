/// Ders yolu: konular dersin altında kıvrılan bir yolda durur. Halka dört
/// aşamayı gösterir; kalınan konu işaretlidir. Kilit yoktur, her konu açılabilir.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../core/ustalik.dart';
import '../l10n/l10n.dart';
import 'ders_simge.dart';
import 'konu_asama.dart';
import 'scope.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

class DersYolu extends StatefulWidget {
  final List<Subject> subjects;
  final String Function(Subject s)? ad;

  /// Dersin sınavdaki payı ("Türkçe: 40 soru"); başlığın altında görünür.
  final String? Function(Subject s)? pay;

  /// Dersin sonundaki "Ders testi" düğmesi; null ise düğme yok.
  final void Function(Subject s)? onTest;

  /// Bu dersten önce "Ek çalışma" başlığı gelir.
  final Subject? ekBasi;

  /// Yolun sonundaki kart (ör. sınav provası).
  final Widget? son;
  const DersYolu({super.key, required this.subjects, this.ad, this.pay, this.onTest, this.ekBasi, this.son});

  @override
  State<DersYolu> createState() => _DersYoluState();
}

class _DersYoluState extends State<DersYolu> {
  /// Elle açılıp kapatılan dersler; dokunulmadıysa kalınan ders açıktır.
  final Map<String, bool> _acik = {};

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final simdi = siradakiKonu(p, [for (final s in widget.subjects) ...s.topics]);
    final simdiDers = widget.subjects.where((s) => s.topics.contains(simdi)).firstOrNull ?? widget.subjects.firstOrNull;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (simdi != null) ...[
        const SizedBox(height: 6),
        _Devam(topic: simdi),
      ],
      for (final s in widget.subjects) ...[
        if (s == widget.ekBasi) ...[
          SectionTitle(tr('Ek çalışma')),
          Text(tr('Sınavın soru dağılımında ayrı bölümü olmayan ama hazırlığını tamamlayan dersler.'), style: TextStyle(color: c.sub, height: 1.4)),
        ],
        const SizedBox(height: 14),
        _DersBasligi(
          s: s,
          pay: widget.pay?.call(s),
          ad: widget.ad?.call(s) ?? s.name,
          acik: _acik[s.id] ?? s == simdiDers,
          onTap: () => setState(() => _acik[s.id] = !(_acik[s.id] ?? s == simdiDers)),
        ),
        if (_acik[s.id] ?? s == simdiDers)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(children: [
              for (final (k, t) in s.topics.indexed)
                _Durak(key: ValueKey('durak-${t.id}'), topic: t, sira: k, son: k == s.topics.length - 1, simdi: t == simdi),
              if (widget.onTest != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: OutlinedButton.icon(
                    key: ValueKey('ders-testi-${s.id}'),
                    onPressed: () => widget.onTest!(s),
                    icon: const Icon(Icons.quiz_outlined),
                    label: Text(tr('Ders testi: {0}', [widget.ad?.call(s) ?? s.name]), textAlign: TextAlign.center),
                  ),
                ),
            ]),
          ),
      ],
      if (widget.son != null) ...[const SizedBox(height: 18), widget.son!],
      const SizedBox(height: 14),
      Text(tr('Konular kilitli değildir; istediğin konudan başlayabilirsin.'), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
    ]);
  }
}

/// "Kaldığın yer": tek dokunuşla sıradaki aşama.
class _Devam extends StatelessWidget {
  final Topic topic;
  const _Devam({required this.topic});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final u = Ustalik.of(p, topic);
    final next = u.siradaki ?? Asama.usta;
    return SCard(
      gradient: heroGradient(c),
      art: 'guide',
      radius: 26,
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        HeroArtRow(
          size: 76,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(u.baslandi ? tr('Kaldığın yer') : tr('Buradan başla'), style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800, fontSize: 13)),
            const SizedBox(height: 4),
            Text(topic.title, style: const TextStyle(color: Colors.white, fontSize: 19, height: 1.25, fontWeight: FontWeight.w800)),
          ]),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
          key: const ValueKey('yol-devam'),
          onPressed: () => asamaBaslat(context, topic, next),
          icon: Icon(asamaSimge(next)),
          label: Text(asamaEylem(next, yarim: p.lessonPos.containsKey(topic.id))),
        ),
      ]),
    );
  }
}

class _DersBasligi extends StatelessWidget {
  final Subject s;
  final String ad;
  final String? pay;
  final bool acik;
  final VoidCallback onTap;
  const _DersBasligi({required this.s, required this.ad, required this.acik, required this.onTap, this.pay});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final biten = s.topics.where((t) => Ustalik.of(p, t).gecti).length;
    return SCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(children: [
        GlossyIcon(dersAdiSimge(s.name), color: Color(s.color), size: 46),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ad, style: TextStyle(fontSize: 16.5, height: 1.25, fontWeight: FontWeight.w800, color: c.ink)),
            if (pay != null) ...[const SizedBox(height: 5), Pill(pay!, icon: Icons.fact_check_outlined)],
            const SizedBox(height: 8),
            Bar(value: s.topics.isEmpty ? 0 : biten / s.topics.length, color: c.btn, height: 8),
            const SizedBox(height: 6),
            Text(tr('{0} / {1} konu tamam', [biten, s.topics.length]), style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
          ]),
        ),
        const SizedBox(width: 8),
        Icon(acik ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: c.mute),
      ]),
    );
  }
}

/// Yoldaki konu: solda halkalı düğme, sağında adı ve durumu.
class _Durak extends StatelessWidget {
  final Topic topic;
  final int sira;
  final bool son, simdi;
  const _Durak({super.key, required this.topic, required this.sira, required this.son, required this.simdi});

  static const _cap = 76.0;

  /// Yolun kıvrımı: düğmenin soldan uzaklığı.
  static double _x(int k, double w) => (w * .05) + math.min(w * .22, 110) * (1 - math.cos(k * math.pi / 2.5)) / 2;

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final u = Ustalik.of(p, topic);
    final altin = u.usta;
    final dolu = u.baslandi || simdi;
    final durum = altin
        ? tr('Usta')
        : u.siradaki != null && u.baslandi
            ? tr('Sırada: {0}', [asamaAdi(u.siradaki!)])
            : tr('{0} dk okuma', [topic.minutes]);
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final x = _x(sira, w);
      return CustomPaint(
        painter: _YolPainter(
          once: sira == 0 ? null : _x(sira - 1, w) + _cap / 2,
          x: x + _cap / 2,
          sonra: son ? null : _x(sira + 1, w) + _cap / 2,
          color: c.dark ? c.line : c.empty,
          rtl: Directionality.of(context) == TextDirection.rtl,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => _ac(context),
          child: Padding(
            padding: EdgeInsetsDirectional.only(start: x, top: 11, bottom: 11, end: 6),
            child: Row(children: [
              Container(
                // Zemin rengi yolun çizgisini halkanın altında kapatır.
                decoration: BoxDecoration(color: c.bg, shape: BoxShape.circle),
                child: AsamaHalkasi(
                  u: u,
                  size: _cap,
                  child: Container(
                    width: _cap - 20,
                    height: _cap - 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: altin ? SinavColors.gold : (dolu ? c.btn : c.card),
                      border: dolu || altin ? null : Border.all(color: c.line, width: 1.5),
                      boxShadow: simdi ? [BoxShadow(color: c.btn.withValues(alpha: .35), blurRadius: 16, offset: const Offset(0, 5))] : null,
                    ),
                    child: Icon(
                      altin ? Icons.star_rounded : (u.gecti ? Icons.check_rounded : asamaSimge(u.siradaki ?? Asama.usta)),
                      size: 28,
                      color: altin ? SinavColors.goldInk : (dolu ? Colors.white : c.mute),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  if (simdi) ...[
                    Pill(u.baslandi ? tr('Kaldığın yer') : tr('Buradan başla'), icon: Icons.play_arrow_rounded),
                    const SizedBox(height: 5),
                  ],
                  Text(topic.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, height: 1.25, color: c.ink)),
                  const SizedBox(height: 3),
                  Text(durum, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: altin ? c.accInk : c.sub)),
                ]),
              ),
            ]),
          ),
        ),
      );
    });
  }

  void _ac(BuildContext context) {
    final c = context.c;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.bg2,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 620),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: SafeArea(
          top: false,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
            Text(topic.title, style: TextStyle(fontSize: 20, height: 1.25, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('{0} dk okuma · {1} hap bilgi · {2} soru', [topic.minutes, topic.haps.length, topic.questions.length]), style: TextStyle(color: c.sub)),
            const SizedBox(height: 14),
            KonuAsamaKarti(topic: topic, onStart: () => Navigator.of(ctx).pop()),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: topic)));
              },
              icon: const Icon(Icons.article_outlined),
              label: Text(tr('Konu sayfasını aç')),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Önceki, bu ve sonraki düğmeyi birleştiren kesikli yol.
class _YolPainter extends CustomPainter {
  final double? once, sonra;
  final double x;
  final Color color;
  final bool rtl;
  _YolPainter({required this.once, required this.x, required this.sonra, required this.color, required this.rtl});

  @override
  void paint(Canvas canvas, Size s) {
    if (rtl) {
      canvas.translate(s.width, 0);
      canvas.scale(-1, 1);
    }
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 5;
    final my = s.height / 2;
    void yol(double x0, double y0, double y1, double x1) {
      final path = Path()
        ..moveTo(x0, y0)
        ..cubicTo(x0, (y0 + y1) / 2, x1, (y0 + y1) / 2, x1, y1);
      for (final m in path.computeMetrics()) {
        for (var d = 0.0; d < m.length; d += 13) {
          canvas.drawPath(m.extractPath(d, math.min(d + 3, m.length)), p);
        }
      }
    }

    // Satır sınırında iki düğmenin ortası: iki satırın çizgisi aynı noktada buluşur.
    if (once != null) yol((once! + x) / 2, 0, my, x);
    if (sonra != null) yol(x, my, s.height, (x + sonra!) / 2);
  }

  @override
  bool shouldRepaint(_YolPainter o) => o.once != once || o.x != x || o.sonra != sonra || o.color != color || o.rtl != rtl;
}

/// Yol / liste seçimi (ders sayfalarının üstünde).
class YolListeSecici extends StatelessWidget {
  final bool yol;
  final ValueChanged<bool> onChanged;
  const YolListeSecici({super.key, required this.yol, required this.onChanged});

  @override
  Widget build(BuildContext context) => SegmentedButton<bool>(
        key: const ValueKey('yol-liste'),
        segments: [
          ButtonSegment(value: true, icon: const Icon(Icons.route_rounded, size: 18), label: Text(tr('Ders yolu'))),
          ButtonSegment(value: false, icon: const Icon(Icons.view_agenda_outlined, size: 18), label: Text(tr('Liste'))),
        ],
        selected: {yol},
        showSelectedIcon: false,
        onSelectionChanged: (v) => onChanged(v.first),
      );
}
