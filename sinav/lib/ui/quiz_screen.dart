import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ads.dart';

import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../core/pro_sinir.dart';
import '../core/solve.dart';
import '../core/time_alerts.dart';
import 'time_alert_screen.dart';
import 'solve_screen.dart';
import 'ders_simge.dart';
import 'konfeti.dart';
import 'pro_kilit.dart';
import 'community_screens.dart';
import 'dayanak_ui.dart';
import 'question_nav.dart';
import 'report.dart';
import 'scope.dart';
import 'scratch.dart';
import 'share_card.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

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

  /// Bittiğinde sonuçla birlikte çağrılır (ör. Türkiye geneli deneme sonucu gönderir).
  final void Function(TestResult r)? onResult;

  /// Sonuç ekranı gösterilmesin (ör. günlük paket kendi ekranına döner).
  final bool showResult;

  /// Konu testi günlük ücretsiz soru hakkından düşmesin (yanlış defteri, günlük paket).
  final bool haktanSay;

  const QuizScreen({
    super.key,
    required this.title,
    required this.examId,
    required this.questions,
    required this.mode,
    this.timeLimit,
    this.onFinished,
    this.onResult,
    this.showResult = true,
    this.haktanSay = true,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  /// Mevzuat değişikliğiyle kaldırılan sorular çıkarılır (hepsi kaldırıldıysa liste olduğu gibi kalır).
  late final List<Question> questions = () {
    final v = validQuestions(widget.questions);
    return v.isEmpty ? widget.questions : v;
  }();
  late final List<int?> answers = List.filled(questions.length, null);
  final Set<int> revealed = {};
  int i = 0;
  int seconds = 0;
  Timer? timer;
  bool finished = false;

  /// Süreli testte süre uyarıları (melodi, titreşim, kısa yazı).
  TimeAlertWatcher? alerts;
  String? alertText;
  Timer? _alertHide;

  /// "Sonra dönmek için" işaretlenen sorular.
  final Set<int> marked = {};
  final PageController pages = PageController();

  /// Her sorunun dersi; denemede birden çok ders varsa bölüm başlıkları için.
  late final List<String>? subjects = () {
    final s = [
      for (final q in questions)
        () {
          final t = Content.topicOfQuestion(q.id);
          return t == null ? tr('Diğer') : (Content.subjectOfTopic(t.id)?.name ?? tr('Diğer'));
        }()
    ];
    return s.toSet().length > 1 ? s : null;
  }();

  /// Soru üzerine karalama (soru başına ayrı).
  final Map<int, List<ScratchStroke>> scratch = {};
  bool drawing = false;
  Color pen = scratchColors.first;

  bool get practice => widget.mode == QuizMode.practice;

  /// Konu testinde cevaplamadan önce alınan ipuçları (soru → basamak).
  final Map<int, int> hintLv = {};
  final Map<int, SolvePlan> _plans = {};
  SolvePlan _plan(int k) => _plans.putIfAbsent(k, () => SolvePlan.of(questions[k]));

  Set<int> _eliminated(int k) => {for (final h in _plan(k).hints.take(hintLv[k] ?? 0)) ...h.eliminate};

  void _hint() {
    final n = _plan(i).hints.length;
    final cur = hintLv[i] ?? 0;
    if (cur >= n) return;
    ProgressScope.read(context).useHint();
    setState(() => hintLv[i] = cur + 1);
  }

  @override
  void initState() {
    super.initState();
    if (widget.timeLimit != null) alerts = TimeAlertWatcher(ProgressScope.read(context), widget.timeLimit!);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || finished) return;
      setState(() => seconds++);
      final lim = widget.timeLimit;
      if (lim == null) return;
      if (seconds >= lim) {
        alerts?.end();
        _finish();
        return;
      }
      final say = alerts?.tick(lim - seconds);
      if (say != null) _showAlert(say);
    });
  }

  void _showAlert(String text) {
    _alertHide?.cancel();
    setState(() => alertText = text);
    _alertHide = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => alertText = null);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _alertHide?.cancel();
    pages.dispose();
    super.dispose();
  }

  void _choose(int o) {
    if (practice && revealed.contains(i)) return;
    if (practice && _eliminated(i).contains(o)) return;
    if (practice && widget.haktanSay) {
      if (!ProSinir.instance.izinVar(Kota.soru)) {
        proKilitAc(context, Kota.soru);
        return;
      }
      ProSinir.instance.kullan(Kota.soru);
    }
    setState(() => answers[i] = answers[i] == o && !practice ? null : o);
    if (practice) {
      final q = questions[i];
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
          title: Text(tr('Testi bitir')),
          content: Text(tr('{0} soru boş. Yine de bitirmek istiyor musun?', [empty])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Devam et'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Bitir'))),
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
    for (var k = 0; k < questions.length; k++) {
      final q = questions[k];
      final a = answers[k];
      final t = Content.topicOfQuestion(q.id);
      final s = t == null ? tr('Diğer') : (Content.subjectOfTopic(t.id)?.name ?? tr('Diğer'));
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
      total: questions.length,
      correct: correct,
      wrong: wrong,
      seconds: seconds,
      full: widget.mode == QuizMode.exam,
      bySubject: bySubject,
    );
    if (widget.mode != QuizMode.duel) p.addResult(r);
    widget.onFinished?.call(correct, seconds);
    widget.onResult?.call(r);
    if (!widget.showResult || widget.mode == QuizMode.duel) {
      Navigator.of(context).pop();
      return;
    }
    // Doğal durak: sonuç açılmadan önce (ayarlara göre) tam ekran reklam.
    await AdInterstitial.maybeShow(context, AdPage.result);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => ResultScreen(result: r, questions: questions, answers: List.of(answers)),
    ));
  }

  /// Soruya gider: komşu soruya kaydırarak, uzak soruya doğrudan.
  void _go(int k) {
    if (k < 0 || k >= questions.length || k == i) return;
    final far = (k - i).abs() > 1;
    setState(() => i = k);
    if (!pages.hasClients) return;
    if (far) {
      pages.jumpToPage(k);
    } else {
      pages.animateToPage(k, duration: const Duration(milliseconds: 260), curve: Curves.easeOutCubic);
    }
  }

  void _toggleMark() => setState(() => marked.contains(i) ? marked.remove(i) : marked.add(i));

  QuestionNavData get _nav => QuestionNavData(
        count: questions.length,
        current: i,
        answered: (k) => practice ? revealed.contains(k) : answers[k] != null,
        marked: marked.contains,
        result: (k) => practice && revealed.contains(k) ? answers[k] == questions[k].answer : null,
        subjects: subjects,
      );

  void _openGrid() => QuestionGrid.showSheet(
        context,
        data: _nav,
        onJump: _go,
        onFinish: _confirmFinish,
        finishLabel: practice ? tr('Bitir') : tr('Testi bitir'),
      );

  /// Bilgisayarda klavye: ← → soru değiştirir, A–E şık seçer.
  KeyEventResult _onKey(FocusNode _, KeyEvent e) {
    if (e is! KeyDownEvent || drawing) return KeyEventResult.ignored;
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.arrowRight) {
      _go(i + 1);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowLeft) {
      _go(i - 1);
      return KeyEventResult.handled;
    }
    final label = k.keyLabel.toUpperCase();
    if (label.length == 1) {
      final o = label.codeUnitAt(0) - 65;
      if (o >= 0 && o < questions[i].options.length) {
        _choose(o);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final q = questions[i];
    final n = questions.length;
    final shown = practice && revealed.contains(i);
    final left = widget.timeLimit == null ? null : widget.timeLimit! - seconds;
    final wide = MediaQuery.sizeOf(context).width >= 1100;
    final nav = _nav;
    final main = Column(children: [
      QuestionStrip(data: nav, onJump: _go, onOpenGrid: wide ? null : _openGrid),
      AnimatedSize(
        duration: const Duration(milliseconds: 220),
        child: alertText == null
            ? const SizedBox(width: double.infinity)
            : Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: c.warn.withValues(alpha: .16), borderRadius: BorderRadius.circular(14), border: Border.all(color: c.warn)),
                child: Row(children: [
                  Icon(Icons.alarm_rounded, color: c.ink, size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: Text(alertText!, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                ]),
              ),
      ),
      if (drawing)
        ScratchToolbar(
          pen: pen,
          onPen: (v) => setState(() => pen = v),
          onUndo: (scratch[i]?.isEmpty ?? true) ? null : () => setState(() => scratch[i]!.removeLast()),
          onClear: (scratch[i]?.isEmpty ?? true) ? null : () => setState(() => scratch[i]!.clear()),
          onClose: () => setState(() => drawing = false),
        ),
      if (practice && widget.haktanSay)
        const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: ProKalanSatiri(Kota.soru, esik: 10)),
      Expanded(
        // Soruyu sağa-sola kaydırarak geçiş (karalama açıkken kapalı).
        child: PageView.builder(
          controller: pages,
          itemCount: n,
          physics: drawing ? const NeverScrollableScrollPhysics() : const PageScrollPhysics(),
          onPageChanged: (k) {
            if (k != i) setState(() => i = k);
          },
          itemBuilder: (_, k) => _page(k),
        ),
      ),
      Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
        decoration: BoxDecoration(color: c.bg2, border: Border(top: BorderSide(color: c.line))),
        child: SafeArea(
          top: false,
          child: Row(children: [
            OutlinedButton(
              onPressed: i == 0 ? null : () => _go(i - 1),
              child: const Icon(Icons.chevron_left_rounded),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: i == n - 1
                  ? FilledButton(onPressed: _confirmFinish, child: Text(practice ? tr('Bitir') : tr('Testi bitir')))
                  : FilledButton(
                      onPressed: () => _go(i + 1),
                      child: Text(practice && !shown ? tr('Boş geç') : tr('Sonraki')),
                    ),
            ),
            if (!practice && i < n - 1) ...[
              const SizedBox(width: 10),
              OutlinedButton(onPressed: _confirmFinish, child: Text(tr('Bitir'))),
            ],
          ]),
        ),
      ),
    ]);
    return Scaffold(
      appBar: AppBar(
        title: FitText(widget.title, maxLines: 2),
        actions: [
          Center(
            child: Tooltip(
              message: alerts == null ? '' : tr('Süre uyarıları'),
              child: InkWell(
                borderRadius: BorderRadius.circular(99),
                onTap: alerts == null ? null : () => showTimeAlertQuick(context, alerts!, () => setState(() {})),
                child: Pill(fmtDuration(left ?? seconds),
                    icon: alerts == null
                        ? Icons.timer_outlined
                        : (alerts!.muted || !ProgressScope.read(context).timeAlertOn ? Icons.notifications_off_outlined : Icons.alarm_rounded),
                    bg: left != null && left < 60 ? c.bad.withValues(alpha: .15) : null,
                    fg: left != null && left < 60 ? c.bad : null),
              ),
            ),
          ),
          IconButton(
            tooltip: drawing ? tr('Karalamayı kapat') : tr('Soru üzerine karala'),
            isSelected: drawing,
            onPressed: () => setState(() => drawing = !drawing),
            icon: const Icon(Icons.draw_outlined),
            selectedIcon: Icon(Icons.draw_rounded, color: c.accInk),
          ),
          IconButton(
            tooltip: tr('Hata bildir'),
            onPressed: () => ReportSheet.open(context, q),
            icon: const Icon(Icons.flag_outlined),
          ),
        ],
      ),
      body: Focus(
        autofocus: true,
        onKeyEvent: _onKey,
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: main))),
                // Geniş ekranda tüm sorular sağda hep açık.
                Container(
                  width: 340,
                  decoration: BoxDecoration(color: c.bg2, border: Border(left: BorderSide(color: c.line))),
                  child: QuestionGrid(data: nav, onJump: _go),
                ),
              ])
            : Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: main)),
      ),
    );
  }

  /// Bir sorunun sayfası (kaydırmalı geçişte her soru kendi sayfasında).
  Widget _page(int k) {
    final c = context.c;
    final q = questions[k];
    final shown = practice && revealed.contains(k);
    final isMarked = marked.contains(k);
    final markColor = c.dark ? const Color(0xFFFBBF24) : c.warn;
    return SingleChildScrollView(
      physics: drawing ? const NeverScrollableScrollPhysics() : null,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Stack(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Text(tr('Soru {0}', [k + 1]), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800)),
            if (subjects != null) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text('· ${subjects![k]}', style: TextStyle(color: c.mute, fontWeight: FontWeight.w700, fontSize: 13)),
              ),
            ],
            const Spacer(),
            TextButton.icon(
              onPressed: k == i ? _toggleMark : null,
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                foregroundColor: isMarked ? markColor : c.sub,
                backgroundColor: isMarked ? c.warn.withValues(alpha: c.dark ? .22 : .14) : null,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              icon: Icon(isMarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, size: 18),
              label: Text(isMarked ? tr('İşaretli') : tr('İşaretle')),
            ),
          ]),
          const SizedBox(height: 4),
          Text(q.text, style: TextStyle(fontSize: 17, height: 1.5, fontWeight: FontWeight.w600, color: c.ink)),
          const SizedBox(height: 18),
          for (var o = 0; o < q.options.length; o++) ...[
            _Option(
              letter: String.fromCharCode(65 + o),
              text: q.options[o],
              selected: answers[k] == o,
              state: !shown ? null : (o == q.answer ? true : (answers[k] == o ? false : null)),
              out: practice && !shown && _eliminated(k).contains(o),
              onTap: () {
                if (k == i) _choose(o);
              },
            ),
            const SizedBox(height: 10),
          ],
          if (practice && !shown)
            _HintBar(
                plan: _plan(k),
                level: hintLv[k] ?? 0,
                onHint: _hint,
                onPath: () => SolveScreen.open(context, q, null, knownChoice: false, hideAnswer: true)),
          if (shown) ...[
            const SizedBox(height: 4),
            _Explanation(q: q, chosen: answers[k]),
          ],
          const SizedBox(height: 80),
        ]),
        Positioned.fill(
          child: ScratchLayer(
            strokes: scratch.putIfAbsent(k, () => []),
            active: drawing && k == i,
            pen: pen,
            onChanged: () => setState(() {}),
          ),
        ),
      ]),
    );
  }
}

class _Option extends StatelessWidget {
  final String letter;
  final String text;
  final bool selected;
  final bool? state; // true doğru, false yanlış, null nötr

  /// İpucuyla elenen şık: soluk ve üstü çizili.
  final bool out;
  final VoidCallback onTap;
  const _Option({required this.letter, required this.text, required this.selected, required this.state, required this.onTap, this.out = false});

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
    final tile = Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: out ? null : onTap,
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
            Expanded(
                child: Text(text,
                    style: TextStyle(fontSize: 15.5, height: 1.35, color: c.ink, fontWeight: FontWeight.w500, decoration: out ? TextDecoration.lineThrough : null))),
          ]),
        ),
      ),
    );
    return out ? Opacity(opacity: .38, child: tile) : tile;
  }
}

/// Konu testinde cevaplamadan önce: kademeli ipucu ve "Çözüm yolu".
class _HintBar extends StatelessWidget {
  final SolvePlan plan;
  final int level;
  final VoidCallback onHint;
  final VoidCallback onPath;
  const _HintBar({required this.plan, required this.level, required this.onHint, required this.onPath});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final n = plan.hints.length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final h in plan.hints.take(level))
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(h.title, style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk)),
            const SizedBox(height: 3),
            Text(h.text, style: TextStyle(color: c.ink, height: 1.45)),
          ]),
        ),
      Wrap(spacing: 8, runSpacing: 6, children: [
        if (level < n)
          TextButton.icon(
            onPressed: onHint,
            icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
            label: Text(level == 0 ? tr('Takıldım: ipucu ver') : tr('Bir ipucu daha ({0}/{1})', [level + 1, n])),
          ),
        TextButton.icon(onPressed: onPath, icon: const Icon(Icons.route_outlined, size: 18), label: Text(tr('Çözüm yolu'))),
      ]),
    ]);
  }
}

class _Explanation extends StatelessWidget {
  final Question q;
  final int? chosen;
  const _Explanation({required this.q, required this.chosen});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ok = chosen == q.answer;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: ok ? c.emSoft : c.accSoft, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(ok ? Icons.check_circle_rounded : Icons.info_outline_rounded, color: ok ? c.em : c.accInk, size: 20),
          const SizedBox(width: 6),
          Text(ok ? tr('Doğru!') : tr('Doğru cevap: {0}', [String.fromCharCode(65 + q.answer)]), style: TextStyle(fontWeight: FontWeight.w800, color: ok ? c.em : c.accInk)),
        ]),
        const SizedBox(height: 6),
        Text(q.explanation, style: TextStyle(height: 1.45, color: c.ink)),
        const SizedBox(height: 6),
        SourceLine(q: q),
        if (!ok) ...[
          const SizedBox(height: 6),
          Text(tr('Bu soru yanlış defterine eklendi.'), style: TextStyle(fontSize: 12.5, color: c.sub, fontWeight: FontWeight.w600)),
        ],
        Wrap(alignment: WrapAlignment.end, children: [
          DiscussButton(qid: q.id, text: q.text),
          SolveButton(q: q, chosen: chosen),
          ReportButton(q: q),
        ]),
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
    final hedefli = target != null && r.full;
    // Kupa ve konfeti: hedef yakalandıysa, hedef yoksa %70 ve üstünde.
    final basari = hedefli ? r.percent >= target : r.percent >= 70;
    final penalty = wrongPenalty(r.examId);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sonuç'), maxLines: 2)),
      body: PageBody(children: [
        SCard(
          gradient: heroGradient(c),
          art: basari ? 'trophy' : 'results',
          radius: 26,
          padding: EdgeInsets.zero,
          child: Konfeti(
            active: basari,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: HeroArtRow(
                size: 124,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (hedefli) ...[
                    Text(r.percent >= target ? tr('Hedefini yakaladın 🎯') : tr('Hedefe {0} puan', [(target - r.percent).round()]),
                        style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                  ],
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text.rich(TextSpan(children: [
                      TextSpan(text: fmtNet(r.net), style: const TextStyle(fontSize: 50, fontWeight: FontWeight.w800, letterSpacing: -1.2, height: 1.15)),
                      const TextSpan(text: ' net', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                    ], style: const TextStyle(color: Colors.white))),
                  ),
                  const SizedBox(height: 4),
                  Text(tr('%{0} başarı', [r.percent.round()]), style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  Text(r.title, style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(tr('Süre {0}', [fmtDuration(r.seconds)]), style: TextStyle(color: Colors.white.withValues(alpha: .8))),
                ]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _Stat(tr('Doğru'), '${r.correct}', c.em)),
          const SizedBox(width: 10),
          Expanded(child: _Stat(tr('Yanlış'), '${r.wrong}', c.bad)),
          const SizedBox(width: 10),
          Expanded(child: _Stat(tr('Boş'), '${r.empty}', c.mute)),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            flex: 4,
            child: FilledButton.icon(
              onPressed: () => ShareCardScreen.open(context, ShareKind.result, result: r),
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12)),
              icon: const Icon(Icons.ios_share_rounded),
              label: FitText(tr('Paylaş'), maxLines: 1),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: OutlinedButton.icon(
              onPressed: () => PdfExport.result(context, r.title, questions, answers),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 10)),
              icon: const Icon(Icons.picture_as_pdf_outlined),
              label: FitText(tr('PDF'), maxLines: 1),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 10)),
              child: FitText(tr('Tamam'), maxLines: 1),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        Text(penalty == 0 ? tr('Bu sınavda yanlışlar doğruları götürmez.') : tr('{0} yanlış 1 doğruyu götürür.', [penalty]),
            textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
        const AdSlot.card(AdPage.result, padding: EdgeInsets.only(top: 10)),
        if (r.bySubject.length > 1) ...[
          SectionTitle(tr('Ders ders')),
          TileGrid(phone: 2, wide: 4, minTile: 130, children: [
            for (final e in r.bySubject.entries)
              FeatureTile(
                icon: dersAdiSimge(e.key),
                tint: dersAdiRenk(e.key) ?? c.em,
                bar: e.value.fold(0, (a, v) => a + v) == 0 ? 0 : e.value[0] / e.value.fold(0, (a, v) => a + v),
                title: e.key,
                trailing: tr('{0} net', [fmtNet(netOf(r.examId, e.value[0], e.value[1]))]),
                text: '${e.value[0]} D · ${e.value[1]} Y · ${e.value[2]} B',
              ),
          ]),
        ],
        SectionTitle(tr('Çözümler')),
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
          title: Text(q.text, style: TextStyle(fontSize: 14, color: c.ink, fontWeight: FontWeight.w600)),
          subtitle: Text(
            answer == null
                ? tr('Boş · Doğru: {0}', [String.fromCharCode(65 + q.answer)])
                : ok
                    ? tr('Doğru')
                    : tr('Senin: {0} · Doğru: {1}', [String.fromCharCode(65 + answer!), String.fromCharCode(65 + q.answer)]),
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
            const SizedBox(height: 6),
            SourceLine(q: q),
            Wrap(alignment: WrapAlignment.end, children: [
              DiscussButton(qid: q.id, text: q.text),
              SolveButton(q: q, chosen: answer),
              ReportButton(q: q),
            ]),
          ],
        ),
      ),
    );
  }
}
