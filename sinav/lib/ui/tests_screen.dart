import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/models.dart';
import '../core/mevzuat.dart';
import 'quiz_screen.dart';
import 'score_screen.dart';
import 'tools_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Denemeler: deneme başlat (süreli), ders testleri, geçmiş ve gelişim.
class TestsScreen extends StatelessWidget {
  const TestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final exam = p.exam;
    final all = validQuestions(Content.questionsOf(exam.id));
    // Karma deneme gerçek sınav kadar soru ve süreyle (ör. KPSS 120 soru, 130 dk);
    // havuz daha küçükse havuzun tamamı, soru başına gerçek süreyle.
    final count = math.min(all.length, exam.questionCount);
    final minutes = math.max(5, (exam.minutes * count / exam.questionCount).round());
    final history = p.results.where((r) => r.examId == exam.id).toList().reversed.toList();
    final full = history.where((r) => r.full).toList();
    return Scaffold(
      appBar: AppBar(title: Text(tr('Deneme'))),
      body: all.isEmpty
          ? EmptyState(icon: Icons.timer_outlined, title: tr('Denemeler yakında'), text: tr('{0} denemeleri hazırlanıyor.', [exam.name]))
          : PageBody(children: [
              SCard(
                gradient: heroGradient(c),
                radius: 26,
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('KARMA DENEME'), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w800, letterSpacing: 1.2, fontSize: 12.5)),
                  const SizedBox(height: 8),
                  Text(tr('{0} soru · {1} dakika', [count, minutes]),
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(tr('Her seferinde tüm konulardan karışık yeni sorular, gerçek sınavdaki süreyle. Cevaplar sonda görünür, net otomatik hesaplanır.'),
                      style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {
                      final qs = mixedMock(exam.id, count);
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => QuizScreen(
                          title: tr('{0} karma deneme', [exam.name]),
                          examId: exam.id,
                          questions: qs,
                          mode: QuizMode.exam,
                          timeLimit: minutes * 60,
                        ),
                      ));
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(tr('Denemeyi başlat')),
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              SCard(
                onTap: () => openMyExam(context),
                child: Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
                    child: Icon(Icons.person_search_outlined, color: c.accInk),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('Benim sınavım'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      const SizedBox(height: 2),
                      Text(tr('Yalnız yanlış yaptığın ve zayıf olduğun konulardan 20 soruluk deneme'), style: TextStyle(color: c.sub, fontSize: 13)),
                    ]),
                  ),
                  Icon(Icons.chevron_right_rounded, color: c.mute),
                ]),
              ),
              const SizedBox(height: 8),
              SCard(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ScoreScreen())),
                child: Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: c.emSoft, borderRadius: BorderRadius.circular(14)),
                    child: Icon(Icons.calculate_outlined, color: c.em),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('Puan hesaplama ve cevap kontrolü'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      const SizedBox(height: 2),
                      Text(tr('Netlerinden tahmini puanını gör'), style: TextStyle(color: c.sub, fontSize: 13)),
                    ]),
                  ),
                  Icon(Icons.chevron_right_rounded, color: c.mute),
                ]),
              ),
              SectionTitle(tr('Ders testleri')),
              for (final s in Content.subjectsOf(exam.id))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => QuizScreen(
                        title: tr('{0} testi', [s.name]),
                        examId: exam.id,
                        questions: validQuestions([for (final t in s.topics) ...t.questions]),
                        mode: QuizMode.practice,
                      ),
                    )),
                    child: Row(children: [
                      Container(width: 10, height: 36, decoration: BoxDecoration(color: Color(s.color), borderRadius: BorderRadius.circular(6))),
                      const SizedBox(width: 12),
                      Expanded(child: Text(s.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                      Text(tr('{0} soru', [validQuestions([for (final t in s.topics) ...t.questions]).length]), style: TextStyle(color: c.sub)),
                      const SizedBox(width: 6),
                      Icon(Icons.chevron_right_rounded, color: c.mute),
                    ]),
                  ),
                ),
              const AdSlot.card(AdPage.tests, padding: EdgeInsets.only(top: 10)),
              if (full.length >= 2) ...[
                SectionTitle(tr('Gelişim')),
                SCard(child: SizedBox(height: 140, child: _Trend(values: [for (final r in full.reversed.take(10).toList().reversed) r.percent]))),
              ],
              SectionTitle(tr('Geçmiş'), action: history.isEmpty ? null : tr('{0} test', [history.length])),
              if (history.isEmpty)
                Text(tr('Henüz test çözmedin. İlk denemen burada görünecek.'), style: TextStyle(color: c.sub))
              else
                for (final r in history.take(20))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(children: [
                        Icon(r.full ? Icons.timer_outlined : Icons.quiz_outlined, color: c.accInk),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(r.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                            Text('${fmtDate(r.date)} · ${r.correct} D ${r.wrong} Y ${r.empty} B', style: TextStyle(fontSize: 12.5, color: c.sub)),
                          ]),
                        ),
                        Text(tr('{0} net', [fmtNet(r.net)]), style: TextStyle(fontWeight: FontWeight.w800, color: c.em)),
                      ]),
                    ),
                  ),
            ]),
    );
  }
}

class _Trend extends StatelessWidget {
  final List<double> values;
  const _Trend({required this.values});

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _TrendPainter(values, context.c), size: Size.infinite);
}

class _TrendPainter extends CustomPainter {
  final List<double> v;
  final SinavColors c;
  _TrendPainter(this.v, this.c);

  @override
  void paint(Canvas canvas, Size s) {
    if (v.length < 2) return;
    final grid = Paint()
      ..color = c.line
      ..strokeWidth = 1;
    for (final y in [0, .5, 1]) {
      canvas.drawLine(Offset(0, s.height * y), Offset(s.width, s.height * y), grid);
    }
    final pts = [
      for (var i = 0; i < v.length; i++) Offset(s.width * i / (v.length - 1), s.height * (1 - v[i] / 100)),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, Paint()
      ..color = c.acc
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round);
    for (final p in pts) {
      canvas.drawCircle(p, 4.5, Paint()..color = c.acc);
      canvas.drawCircle(p, 2, Paint()..color = c.card);
    }
  }

  @override
  bool shouldRepaint(_TrendPainter o) => true;
}

/// Karma deneme soruları: her konudan sırayla (dengeli), karışık, en çok [count] soru.
List<Question> mixedMock(String examId, int count, [math.Random? rnd]) {
  final r = rnd ?? math.Random();
  final pools = [
    for (final t in Content.topicsOf(examId))
      if (validQuestions(t.questions).isNotEmpty) [...validQuestions(t.questions)]..shuffle(r),
  ]..shuffle(r);
  final out = <Question>[];
  for (var i = 0; out.length < count && pools.any((p) => i < p.length); i++) {
    for (final p in pools) {
      if (i < p.length && out.length < count) out.add(p[i]);
    }
  }
  return out..shuffle(r);
}
