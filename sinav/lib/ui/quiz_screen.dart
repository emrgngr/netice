import 'dart:async';

import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import 'package:share_plus/share_plus.dart';

import '../core/content.dart';
import '../core/models.dart';
import '../core/progress.dart';
import 'report.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

enum QuizMode {
  /// Konu testi: her sorudan sonra doğru cevap ve açıklama görünür.
  practice,

  /// Deneme: süreli, cevaplar sonda görünür, net hesaplanır.
  exam,

  /// Düello: deneme gibi ama sonuç düello ekranına döner.
  duel,
}

/// Soru çözme ekranı (konu testi, deneme, düello, yanlış defteri tekrarı).
class QuizScreen extends StatefulWidget {
  final String title;
  final String examId;
  final List<Question> questions;
  final QuizMode mode;

  /// Süre sınırı (saniye); null ise süre ileri sayar.
  final int? timeLimit;

  /// Bittiğinde çağrılır (doğru, süre). Düello ve günlük paket kullanır.
  final void Function(int correct, int seconds)? onFinished;

  /// Sonuç ekranı gösterilmesin (ör. günlük paket kendi ekranına döner).
  final bool showResult;

  const QuizScreen({
    super.key,
    required this.title,
    required this.examId,
    required this.questions,
    required this.mode,
    this.timeLimit,
    this.onFinished,
    this.showResult = true,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<int?> answers = List.filled(widget.questions.length, null);
  final Set<int> revealed = {};
  int i = 0;
  int seconds = 0;
  Timer? timer;
  bool finished = false;

  bool get practice => widget.mode == QuizMode.practice;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || finished) return;
      setState(() => seconds++);
      if (widget.timeLimit != null && seconds >= widget.timeLimit!) _finish();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _choose(int o) {
    if (practice && revealed.contains(i)) return;
    setState(() => answers[i] = answers[i] == o && !practice ? null : o);
    if (practice) {
      final q = widget.questions[i];
      ProgressScope.read(context).answer(q, o == q.answer);
      setState(() => revealed.add(i));
    }
  }

  Future<void> _confirmFinish() async {
    final empty = answers.where((a) => a == null).length;
    if (!practice && empty > 0) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Testi bitir'),
          content: Text('$empty soru boş. Yine de bitirmek istiyor musun?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Devam et')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Bitir')),
          ],
        ),
      );
      if (ok != true) return;
    }
    _finish();
  }

  Future<void> _finish() async {
    if (finished) return;
    finished = true;
    timer?.cancel();
    final p = ProgressScope.read(context);
    var correct = 0, wrong = 0;
    final bySubject = <String, List<int>>{};
    for (var k = 0; k < widget.questions.length; k++) {
      final q = widget.questions[k];
      final a = answers[k];
      final t = Content.topicOfQuestion(q.id);
      final s = t == null ? 'Diğer' : (Content.subjectOfTopic(t.id)?.name ?? 'Diğer');
      final row = bySubject.putIfAbsent(s, () => [0, 0, 0]);
      if (a == null) {
        row[2]++;
      } else if (a == q.answer) {
        correct++;
        row[0]++;
      } else {
        wrong++;
        row[1]++;
      }
      // Pratikte cevaplar seçildiği anda kaydedildi.
      if (!practice && a != null) p.answer(q, a == q.answer);
    }
    final r = TestResult(
      date: DateTime.now(),
      examId: widget.examId,
      title: widget.title,
      total: widget.questions.length,
      correct: correct,
      wrong: wrong,
      seconds: seconds,
      full: widget.mode == QuizMode.exam,
      bySubject: bySubject,
    );
    if (widget.mode != QuizMode.duel) p.addResult(r);
    widget.onFinished?.call(correct, seconds);
    if (!widget.showResult || widget.mode == QuizMode.duel) {
      Navigator.of(context).pop();
      return;
    }
    // Doğal durak: sonuç açılmadan önce (ayarlara göre) tam ekran reklam.
    await AdInterstitial.maybeShow(context, AdPage.result);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => ResultScreen(result: r, questions: widget.questions, answers: List.of(answers)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final q = widget.questions[i];
    final n = widget.questions.length;
    final shown = practice && revealed.contains(i);
    final left = widget.timeLimit == null ? null : widget.timeLimit! - seconds;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          Center(
            child: Pill(fmtDuration(left ?? seconds),
                icon: Icons.timer_outlined,
                bg: left != null && left < 60 ? c.bad.withValues(alpha: .15) : null,
                fg: left != null && left < 60 ? c.bad : null),
          ),
          IconButton(
            tooltip: 'Hatalı soru bildir',
            onPressed: () => ReportSheet.open(context, q),
            icon: const Icon(Icons.flag_outlined),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: n,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (_, k) {
                    final a = answers[k];
                    Color bg = c.card;
                    Color fg = c.sub;
                    if (practice && revealed.contains(k)) {
                      final ok = a == widget.questions[k].answer;
                      bg = ok ? c.em : c.bad;
                      fg = Colors.white;
                    } else if (a != null) {
                      bg = c.accSoft;
                      fg = c.accInk;
                    }
                    return InkWell(
                      onTap: () => setState(() => i = k),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: k == i ? c.acc : c.line, width: k == i ? 2 : 1),
                        ),
                        child: Text('${k + 1}', style: TextStyle(fontWeight: FontWeight.w800, color: fg)),
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 16), children: [
                Text('Soru ${i + 1}', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(q.text, style: TextStyle(fontSize: 17, height: 1.5, fontWeight: FontWeight.w600, color: c.ink)),
                const SizedBox(height: 18),
                for (var o = 0; o < q.options.length; o++) ...[
                  _Option(
                    letter: String.fromCharCode(65 + o),
                    text: q.options[o],
                    selected: answers[i] == o,
                    state: !shown ? null : (o == q.answer ? true : (answers[i] == o ? false : null)),
                    onTap: () => _choose(o),
                  ),
                  const SizedBox(height: 10),
                ],
                if (shown) ...[
                  const SizedBox(height: 4),
                  _Explanation(q: q, ok: answers[i] == q.answer),
                ],
              ]),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: BoxDecoration(color: c.bg2, border: Border(top: BorderSide(color: c.line))),
              child: SafeArea(
                top: false,
                child: Row(children: [
                  OutlinedButton(
                    onPressed: i == 0 ? null : () => setState(() => i--),
                    child: const Icon(Icons.chevron_left_rounded),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: i == n - 1
                        ? FilledButton(onPressed: _confirmFinish, child: Text(practice ? 'Bitir' : 'Testi bitir'))
                        : FilledButton(
                            onPressed: () => setState(() => i++),
                            child: Text(practice && !shown ? 'Boş geç' : 'Sonraki'),
                          ),
                  ),
                  if (!practice && i < n - 1) ...[
                    const SizedBox(width: 10),
                    OutlinedButton(onPressed: _confirmFinish, child: const Text('Bitir')),
                  ],
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final String letter;
  final String text;
  final bool selected;
  final bool? state; // true doğru, false yanlış, null nötr
  final VoidCallback onTap;
  const _Option({required this.letter, required this.text, required this.selected, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Color border = c.line, bg = c.card, circle = c.bg, letterColor = c.sub;
    if (state == true) {
      border = c.em;
      bg = c.emSoft;
      circle = c.btn;
      letterColor = Colors.white;
    } else if (state == false) {
      border = c.bad;
      bg = c.bad.withValues(alpha: .1);
      circle = c.bad;
      letterColor = Colors.white;
    } else if (selected) {
      border = c.acc;
      bg = c.accSoft;
      circle = c.acc;
      letterColor = c.dark ? const Color(0xFF08102A) : Colors.white;
    }
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: border, width: 1.5)),
          child: Row(children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: circle, shape: BoxShape.circle, border: Border.all(color: border)),
              child: Text(letter, style: TextStyle(fontWeight: FontWeight.w800, color: letterColor)),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: TextStyle(fontSize: 15.5, height: 1.35, color: c.ink, fontWeight: FontWeight.w500))),
          ]),
        ),
      ),
    );
  }
}

class _Explanation extends StatelessWidget {
  final Question q;
  final bool ok;
  const _Explanation({required this.q, required this.ok});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: ok ? c.emSoft : c.accSoft, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(ok ? Icons.check_circle_rounded : Icons.info_outline_rounded, color: ok ? c.em : c.accInk, size: 20),
          const SizedBox(width: 6),
          Text(ok ? 'Doğru!' : 'Doğru cevap: ${String.fromCharCode(65 + q.answer)}', style: TextStyle(fontWeight: FontWeight.w800, color: ok ? c.em : c.accInk)),
        ]),
        const SizedBox(height: 6),
        Text(q.explanation, style: TextStyle(height: 1.45, color: c.ink)),
        if (!ok) ...[
          const SizedBox(height: 6),
          Text('Bu soru yanlış defterine eklendi.', style: TextStyle(fontSize: 12.5, color: c.sub, fontWeight: FontWeight.w600)),
        ],
      ]),
    );
  }
}

/// Test/deneme sonucu: net, doğru-yanlış-boş, ders ders, çözümler.
class ResultScreen extends StatelessWidget {
  final TestResult result;
  final List<Question> questions;
  final List<int?> answers;
  const ResultScreen({super.key, required this.result, required this.questions, required this.answers});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final r = result;
    final target = p.targets[r.examId];
    final penalty = wrongPenalty(r.examId);
    return Scaffold(
      appBar: AppBar(title: const Text('Sonuç')),
      body: PageBody(children: [
        SCard(
          gradient: heroGradient(c),
          radius: 26,
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            Ring(
              value: r.percent / 100,
              size: 116,
              stroke: 11,
              color: c.acc2,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(fmtNet(r.net), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: Colors.white)),
                Text('net', style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w600)),
              ]),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('%${r.percent.round()} başarı', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Süre ${fmtDuration(r.seconds)}', style: TextStyle(color: Colors.white.withValues(alpha: .75))),
                if (target != null && r.full) ...[
                  const SizedBox(height: 8),
                  Text(r.percent >= target ? 'Hedefini yakaladın 🎯' : 'Hedefe ${(target - r.percent).round()} puan',
                      style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800)),
                ],
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _Stat('Doğru', '${r.correct}', c.em)),
          const SizedBox(width: 10),
          Expanded(child: _Stat('Yanlış', '${r.wrong}', c.bad)),
          const SizedBox(width: 10),
          Expanded(child: _Stat('Boş', '${r.empty}', c.mute)),
        ]),
        const SizedBox(height: 8),
        Text(penalty == 0 ? 'Bu sınavda yanlışlar doğruları götürmez.' : '$penalty yanlış 1 doğruyu götürür.',
            textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
        const AdSlot.card(AdPage.result, padding: EdgeInsets.only(top: 10)),
        if (r.bySubject.length > 1) ...[
          const SectionTitle('Ders ders'),
          for (final e in r.bySubject.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(children: [
                  Expanded(child: Text(e.key, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
                  Text('${e.value[0]} D · ${e.value[1]} Y · ${e.value[2]} B', style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 12),
                  Text('${fmtNet(netOf(r.examId, e.value[0], e.value[1]))} net', style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk)),
                ]),
              ),
            ),
        ],
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => SharePlus.instance.share(ShareParams(
                text: 'Netice Sınav ile ${r.title}: ${fmtNet(r.net)} net, %${r.percent.round()} başarı! '
                    'Sen de dene: https://www.neticeoptik.com/sinav',
              )),
              icon: const Icon(Icons.ios_share_rounded),
              label: const Text('Paylaş'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Tamam'))),
        ]),
        const SectionTitle('Çözümler'),
        for (var k = 0; k < questions.length; k++) ...[
          _ReviewTile(index: k, q: questions[k], answer: answers[k]),
          const SizedBox(height: 8),
        ],
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, value;
  final Color color;
  const _Stat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color)),
        Text(label, style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final int index;
  final Question q;
  final int? answer;
  const _ReviewTile({required this.index, required this.q, required this.answer});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ok = answer == q.answer;
    final color = answer == null ? c.mute : (ok ? c.em : c.bad);
    return SCard(
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          leading: CircleAvatar(
            radius: 15,
            backgroundColor: color,
            child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
          ),
          title: Text(q.text, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 14, color: c.ink, fontWeight: FontWeight.w600)),
          subtitle: Text(
            answer == null
                ? 'Boş · Doğru: ${String.fromCharCode(65 + q.answer)}'
                : ok
                    ? 'Doğru'
                    : 'Senin: ${String.fromCharCode(65 + answer!)} · Doğru: ${String.fromCharCode(65 + q.answer)}',
            style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12.5),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.text, style: TextStyle(color: c.ink, height: 1.45)),
            const SizedBox(height: 8),
            Text('${String.fromCharCode(65 + q.answer)}) ${q.options[q.answer]}', style: TextStyle(color: c.em, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(q.explanation, style: TextStyle(color: c.sub, height: 1.45)),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(onPressed: () => ReportSheet.open(context, q), icon: const Icon(Icons.flag_outlined, size: 18), label: const Text('Hatalı soru bildir')),
            ),
          ],
        ),
      ),
    );
  }
}
