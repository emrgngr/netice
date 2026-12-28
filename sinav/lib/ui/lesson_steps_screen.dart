/// Adım adım konu anlatımı: her ekranda tek bölüm, üstte ilerleme çubuğu, arada
/// okunan yerle ilgili "Kendini dene" soruları. Kalınan adım hatırlanır.
library;

import 'package:material_ui/material_ui.dart';

import '../core/lesson.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/search.dart' show foldSearch;
import '../l10n/l10n.dart';
import 'konfeti.dart';
import 'konu_asama.dart';
import 'lesson_view.dart';
import 'quiz_screen.dart' show AnswerExplanation, AnswerFeedbackBar, AnswerOption, QuestionStem;
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'yazi_ayari.dart';

/// Bir adım: okunacak bölüm ya da okunanla ilgili soru.
sealed class LessonStep {
  const LessonStep();
}

class ReadStep extends LessonStep {
  final Lesson part;
  const ReadStep(this.part);
}

class AskStep extends LessonStep {
  final Question question;
  const AskStep(this.question);
}

int _words(LessonBlock b) {
  int w(String s) => s.split(RegExp(r'\s+')).length;
  return switch (b) {
    LHeading(:final text) => w(text),
    LPara(:final text) => w(text),
    LList(:final items) => items.fold(0, (a, x) => a + w(x)),
    LTable(:final header, :final rows) => [...header, for (final r in rows) ...r].fold(0, (a, x) => a + w(x)),
    LOptions(:final items) => items.fold(0, (a, x) => a + w(x.$2)),
    LBox(:final body, :final solution) => [...body, ...solution].fold(0, (a, x) => a + _words(x)),
  };
}

String _plain(LessonBlock b) => switch (b) {
      LHeading(:final text) => text,
      LPara(:final text) => text,
      LList(:final items) => items.join(' '),
      LTable(:final header, :final rows) => [...header, for (final r in rows) ...r].join(' '),
      LOptions(:final items) => items.map((x) => x.$2).join(' '),
      LBox(:final title, :final body, :final solution) => [title, ...body.map(_plain), ...solution.map(_plain)].join(' '),
    };

/// Karşılaştırma için sözcük kökleri (ilk 6 harf; ekler farkı bozmasın).
Set<String> _stems(String s) => {
      for (final w in foldSearch(s).split(RegExp(r'[^a-z0-9]+')))
        if (w.length > 4) w.length > 6 ? w.substring(0, 6) : w,
    };

/// Anlatımı adımlara böler: her `##` bölümü bir adım; [longPart] kelimeyi aşan
/// bölüm sonraki `###` alt başlığında ikiye ayrılır. Her iki okumadan sonra
/// (ve sonda) okunan yere en yakın soru sorulur.
List<LessonStep> lessonSteps(Lesson lesson, List<Question> questions, {int longPart = 260}) {
  final parts = <List<LessonBlock>>[];
  var n = 0;
  for (final b in lesson.blocks) {
    final head = b is LHeading;
    // Yalnız başlıktan oluşan parça bir sonrakine katılır.
    final onlyHeads = parts.isNotEmpty && parts.last.every((x) => x is LHeading);
    if (parts.isEmpty || (head && !onlyHeads && (b.level == 2 || n > longPart))) {
      parts.add([]);
      n = 0;
    }
    parts.last.add(b);
    n += _words(b);
  }
  final pool = [for (final q in questions) if (q.level <= 2) (q, _stems('${q.text} ${q.options[q.answer]}'))];
  final used = <String>{};
  Question? pick(Set<String> text) {
    Question? best;
    var top = 0.0;
    for (final (q, st) in pool) {
      if (st.isEmpty || used.contains(q.id)) continue;
      final v = st.where(text.contains).length / st.length;
      if (v > top) {
        top = v;
        best = q;
      }
    }
    // Okunan yerle ilgisi zayıfsa soru sorulmaz.
    if (top < .5) return null;
    used.add(best!.id);
    return best;
  }

  final out = <LessonStep>[];
  var read = <LessonBlock>[];
  for (final (k, part) in parts.indexed) {
    out.add(ReadStep(Lesson(part, part.fold(0, (a, b) => a + _words(b)))));
    read.addAll(part);
    if (k.isOdd || k == parts.length - 1) {
      final q = pick(_stems(read.map(_plain).join(' ')));
      if (q != null) out.add(AskStep(q));
      read = [];
    }
  }
  return out;
}

class LessonStepsScreen extends StatefulWidget {
  final Topic topic;
  final Lesson lesson;
  const LessonStepsScreen({super.key, required this.topic, required this.lesson});

  static Future<void> open(BuildContext context, Topic topic, Lesson lesson) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => LessonStepsScreen(topic: topic, lesson: lesson)));

  @override
  State<LessonStepsScreen> createState() => _LessonStepsScreenState();
}

class _LessonStepsScreenState extends State<LessonStepsScreen> {
  late final List<LessonStep> steps = lessonSteps(widget.lesson, validQuestions(widget.topic.questions));
  late int i = (ProgressScope.read(context).lessonPos[widget.topic.id] ?? 0).clamp(0, steps.length - 1);

  /// Verilen cevaplar (adım → şık).
  final Map<int, int> answers = {};
  int combo = 0;
  bool done = false;

  void _go(int k) {
    final p = ProgressScope.read(context);
    if (k >= steps.length) {
      setState(() => done = true);
      p.setLessonPos(widget.topic.id, 0);
      p.markTopicRead(widget.topic.id);
      return;
    }
    if (k < 0) return;
    setState(() => i = k);
    p.setLessonPos(widget.topic.id, k);
  }

  void _answer(Question q, int o) {
    if (answers.containsKey(i)) return;
    final ok = o == q.answer;
    ProgressScope.read(context).answer(q, ok);
    setState(() {
      answers[i] = o;
      combo = ok ? combo + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final step = steps[i];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: tr('Kapat'), onPressed: () => Navigator.of(context).maybePop(), icon: const Icon(Icons.close_rounded)),
        titleSpacing: 0,
        title: Semantics(
          label: '${done ? steps.length : i + 1} / ${steps.length}',
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: done ? 1 : (i + (answers.containsKey(i) ? 1 : .35)) / steps.length),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => LinearProgressIndicator(value: v, minHeight: 12, borderRadius: BorderRadius.circular(12), color: c.btn, backgroundColor: c.line),
          ),
        ),
        actions: [
          const SizedBox(width: 10),
          Center(child: Text('${done ? steps.length : i + 1}/${steps.length}', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub))),
          const YaziAyariDugmesi(),
          const SizedBox(width: 4),
        ],
      ),
      body: done
          ? _Finish(topic: widget.topic, right: [for (final e in answers.entries) if ((steps[e.key] as AskStep).question.answer == e.value) e].length, asked: answers.length)
          : Column(children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  // Her adım kendi kaydırmasıyla baştan başlar.
                  child: KeyedSubtree(
                    key: ValueKey(i),
                    child: switch (step) {
                      ReadStep(:final part) => PageBody(children: [
                          Text(widget.topic.title, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 13.5)),
                          const SizedBox(height: 10),
                          LessonView(lesson: part),
                        ]),
                      AskStep(:final question) => _ask(question),
                    },
                  ),
                ),
              ),
              _bottom(step),
            ]),
    );
  }

  Widget _ask(Question q) {
    final c = context.c;
    final a = answers[i];
    return PageBody(children: [
      Row(children: [
        GlossyIcon(Icons.psychology_alt_rounded, color: c.btn, size: 38),
        const SizedBox(width: 12),
        Expanded(child: Text(tr('Kendini dene'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink))),
      ]),
      const SizedBox(height: 16),
      QuestionStem(q: q),
      const SizedBox(height: 16),
      for (var o = 0; o < q.options.length; o++) ...[
        AnswerOption(
          letter: String.fromCharCode(65 + o),
          text: q.options[o],
          selected: a == o,
          state: a == null ? null : (o == q.answer ? true : (a == o ? false : null)),
          onTap: () => _answer(q, o),
        ),
        const SizedBox(height: 10),
      ],
      if (a != null) ...[
        const SizedBox(height: 8),
        AnswerExplanation(q: q),
      ],
    ]);
  }

  Widget _bottom(LessonStep step) {
    final c = context.c;
    if (step is AskStep && answers.containsKey(i)) {
      final q = step.question;
      return AnswerFeedbackBar(
        correct: answers[i] == q.answer,
        answer: String.fromCharCode(65 + q.answer),
        combo: combo,
        label: tr('Devam'),
        onNext: () => _go(i + 1),
        onBack: i == 0 ? null : () => _go(i - 1),
      );
    }
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: BoxDecoration(color: c.bg2, border: Border(top: BorderSide(color: c.line))),
      child: SafeArea(
        top: false,
        child: Row(children: [
          OutlinedButton(onPressed: i == 0 ? null : () => _go(i - 1), child: Icon(Icons.chevron_left_rounded, semanticLabel: tr('Önceki'))),
          const SizedBox(width: 10),
          Expanded(
            child: step is AskStep
                ? OutlinedButton(onPressed: () => _go(i + 1), child: Text(tr('Boş geç')))
                : FilledButton(onPressed: () => _go(i + 1), child: Text(i == steps.length - 1 ? tr('Bitir') : tr('Devam'))),
          ),
        ]),
      ),
    );
  }
}

/// Konu bitti: kutlama ve sıradaki aşama.
class _Finish extends StatelessWidget {
  final Topic topic;
  final int right, asked;
  const _Finish({required this.topic, required this.right, required this.asked});

  @override
  Widget build(BuildContext context) => PageBody(children: [
        SCard(
          gradient: heroGradient(context.c),
          art: 'trophy',
          radius: 26,
          padding: EdgeInsets.zero,
          child: Konfeti(
            active: true,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: HeroArtRow(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Konuyu bitirdin'), style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(topic.title, style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w600)),
                  if (asked > 0) ...[
                    const SizedBox(height: 10),
                    Text(tr('{0} sorudan {1} doğru', [asked, right]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                  ],
                ]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        KonuAsamaKarti(topic: topic, replace: true),
        const SizedBox(height: 10),
        OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: Text(tr('Tamam'))),
      ]);
}
