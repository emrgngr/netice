/// Konunun dört aşaması (oku, hap, test, usta): halka, kart ve aşamayı başlatma.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/lesson.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/ustalik.dart';
import '../l10n/l10n.dart';
import 'hap_screen.dart';
import 'lesson_steps_screen.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

String asamaAdi(Asama a) => switch (a) {
      Asama.oku => tr('Oku'),
      Asama.hap => tr('Hap bilgi'),
      Asama.test => tr('Test'),
      Asama.usta => tr('Usta'),
    };

IconData asamaSimge(Asama a) => switch (a) {
      Asama.oku => Icons.menu_book_rounded,
      Asama.hap => Icons.bolt_rounded,
      Asama.test => Icons.quiz_rounded,
      Asama.usta => Icons.star_rounded,
    };

/// Sıradaki aşamanın düğme yazısı.
String asamaEylem(Asama a, {bool yarim = false}) => switch (a) {
      Asama.oku => yarim ? tr('Kaldığın yerden devam et') : tr('Adım adım öğren'),
      Asama.hap => tr('{0} hap bilgi çalış', [Ustalik.hapHedef]),
      Asama.test => tr('Kısa test çöz'),
      Asama.usta => tr('Ustalık testi çöz'),
    };

/// Aşamayı başlatır. [replace] ile bitiş ekranının yerine açılır.
Future<void> asamaBaslat(BuildContext context, Topic t, Asama a, {bool replace = false}) async {
  final p = ProgressScope.read(context);
  final nav = Navigator.of(context);
  final Widget ekran;
  switch (a) {
    case Asama.oku:
      final l = await Lesson.load(t.id);
      ekran = l == null ? TopicScreen(topic: t) : LessonStepsScreen(topic: t, lesson: l);
    case Asama.hap:
      ekran = HapScreen(title: t.title, haps: oturumHaplari(p, t.haps, Ustalik.hapHedef));
    case Asama.test:
    case Asama.usta:
      final n = a == Asama.test ? 10 : 20;
      ekran = QuizScreen(title: t.title, examId: p.activeExam, questions: oturumSorulari(p, validQuestions(t.questions), n), mode: QuizMode.practice);
  }
  if (!nav.mounted) return;
  final yol = MaterialPageRoute<void>(builder: (_) => ekran);
  await (replace ? nav.pushReplacement(yol) : nav.push(yol));
}

/// Dört parçalı halka: her parça bir aşama, dolduğu kadar boyanır.
class AsamaHalkasi extends StatelessWidget {
  final Ustalik u;
  final double size;
  final Widget child;
  const AsamaHalkasi({super.key, required this.u, required this.child, this.size = 84});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _HalkaPainter([for (final a in Asama.values) u.oran[a]!], u.usta ? SinavColors.gold : c.btn, c.dark ? c.empty.withValues(alpha: .18) : c.line),
        child: Center(child: child),
      ),
    );
  }
}

class _HalkaPainter extends CustomPainter {
  final List<double> v;
  final Color color, track;
  _HalkaPainter(this.v, this.color, this.track);

  @override
  void paint(Canvas canvas, Size s) {
    const stroke = 6.0, gap = .22;
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, s.width - stroke, s.height - stroke);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    const full = math.pi / 2 - gap;
    for (final (k, x) in v.indexed) {
      final start = -math.pi / 2 + k * math.pi / 2 + gap / 2;
      canvas.drawArc(rect, start, full, false, p..color = track);
      if (x > 0) canvas.drawArc(rect, start, full * x.clamp(0, 1), false, p..color = color);
    }
  }

  @override
  bool shouldRepaint(_HalkaPainter o) => o.color != color || o.track != track || o.v.toString() != v.toString();
}

/// Dört aşama yan yana + sıradaki aşamanın düğmesi (konu sayfası, yol, bitiş).
class KonuAsamaKarti extends StatelessWidget {
  final Topic topic;
  final bool replace;

  /// Aşama başlamadan önce (ör. alt sayfayı kapat).
  final VoidCallback? onStart;
  const KonuAsamaKarti({super.key, required this.topic, this.replace = false, this.onStart});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final u = Ustalik.of(p, topic);
    final next = u.siradaki;
    void basla(Asama a) {
      // Alt sayfa kapanınca bu bağlam gider: gezgin bağlamı önce alınır.
      final ctx = onStart == null ? context : Navigator.of(context).context;
      onStart?.call();
      asamaBaslat(ctx, topic, a, replace: replace);
    }

    bool acik(Asama a) => switch (a) {
          Asama.oku => true,
          Asama.hap => topic.haps.isNotEmpty,
          _ => topic.questions.isNotEmpty,
        };
    return SCard(
      padding: const EdgeInsets.fromLTRB(10, 16, 10, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final a in Asama.values)
            Expanded(
              child: InkWell(
                key: ValueKey('asama-${a.name}'),
                borderRadius: BorderRadius.circular(16),
                onTap: acik(a) ? () => basla(a) : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                  child: Column(children: [
                    Stack(clipBehavior: Clip.none, alignment: Alignment.center, children: [
                      Ring(value: u.oran[a]!, size: 54, stroke: 5, color: a == Asama.usta && u.tamam(a) ? SinavColors.gold : c.btn, track: c.dark ? null : c.line,
                          child: Icon(u.tamam(a) && a != Asama.usta ? Icons.check_rounded : asamaSimge(a),
                              size: 24, color: u.tamam(a) ? (a == Asama.usta ? SinavColors.gold : c.em) : (a == next ? c.accInk : c.mute))),
                    ]),
                    const SizedBox(height: 7),
                    Text(asamaAdi(a),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5, height: 1.2, fontWeight: a == next ? FontWeight.w800 : FontWeight.w600, color: a == next ? c.ink : c.sub)),
                  ]),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 14),
        if (next == null)
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.workspace_premium_rounded, color: SinavColors.gold),
            const SizedBox(width: 8),
            Flexible(child: Text(tr('Bu konuda ustasın'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
          ])
        else if (acik(next))
          FilledButton.icon(
            key: const ValueKey('asama-devam'),
            onPressed: () => basla(next),
            icon: Icon(asamaSimge(next)),
            label: Text(asamaEylem(next, yarim: p.lessonPos.containsKey(topic.id))),
          ),
        if (next == Asama.test || next == Asama.usta) ...[
          const SizedBox(height: 10),
          Text(
            next == Asama.test
                ? tr('{0} soruda en az %{1} başarı bu aşamayı tamamlar.', [math.min(Ustalik.testHedef, topic.questions.length), (Ustalik.testBasari * 100).round()])
                : tr('{0} soruda en az %{1} başarı bu aşamayı tamamlar.', [u.gerekenSoru, (Ustalik.ustaBasari * 100).round()]),
            textAlign: TextAlign.center,
            style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35),
          ),
        ],
      ]),
    );
  }
}
