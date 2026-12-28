import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/progress.dart';
import 'hap_screen.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// 5 dakikalık günlük paket: 1 hap bilgi + 3 soru + 1 tekrar.
/// Her gün aynı paket gelir (tarihe göre seçilir), ertesi gün yenisi.
class DailyPackScreen extends StatefulWidget {
  const DailyPackScreen({super.key});

  @override
  State<DailyPackScreen> createState() => _DailyPackScreenState();
}

class _DailyPackScreenState extends State<DailyPackScreen> {
  int step = 0; // 0 hap, 1 sorular, 2 tekrar, 3 bitti

  /// Paket açılışta bir kez seçilir (çözerken yanlış defteri değişse de
  /// adımlar kaymasın).
  late final pack = _pack(ProgressScope.read(context));

  static int _seed() {
    final d = DateTime.now();
    return d.year * 1000 + d.month * 40 + d.day;
  }

  (Hap?, List<Question>, Question?) _pack(Progress p) {
    final rnd = math.Random(_seed() + p.activeExam.hashCode);
    final haps = Content.hapsOf(p.activeExam).where((h) => !p.knownHaps.contains(h.id)).toList();
    final allHaps = haps.isEmpty ? Content.hapsOf(p.activeExam) : haps;
    final hap = allHaps.isEmpty ? null : allHaps[rnd.nextInt(allHaps.length)];
    final qs = validQuestions(Content.questionsOf(p.activeExam))..shuffle(rnd);
    final wrong = p.wrongBook.keys.map(Content.question).whereType<Question>().where((q) => qs.any((x) => x.id == q.id)).toList();
    final review = wrong.isNotEmpty ? wrong[rnd.nextInt(wrong.length)] : null;
    final three = qs.where((q) => q.id != review?.id).take(3).toList();
    return (hap, three, review ?? (qs.length > 3 ? qs[3] : null));
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final (hap, qs, review) = pack;
    final steps = [
      (tr('1 hap bilgi'), Icons.medication_outlined, hap == null ? tr('Yok') : hap.front),
      (tr('3 soru'), Icons.quiz_outlined, tr('{0} soru, anında çözüm', [qs.length])),
      (tr('1 tekrar'), Icons.replay_rounded, review == null ? tr('Tekrar edilecek soru yok') : tr('Yanlış defterinden ya da yeni bir soru')),
    ];

    Future<void> run() async {
      final nav = Navigator.of(context);
      if (step == 0 && hap != null) {
        await nav.push(MaterialPageRoute(builder: (_) => HapScreen(title: tr('Günlük paket · hap bilgi'), haps: [hap])));
        setState(() => step = 1);
      } else if (step <= 1) {
        await nav.push(MaterialPageRoute(
          builder: (_) => QuizScreen(title: tr('Günlük paket · 3 soru'), examId: p.activeExam, questions: qs, mode: QuizMode.practice, haktanSay: false, showResult: false),
        ));
        setState(() => step = 2);
      } else if (step == 2) {
        if (review != null) {
          await nav.push(MaterialPageRoute(
            builder: (_) => QuizScreen(title: tr('Günlük paket · tekrar'), examId: p.activeExam, questions: [review], mode: QuizMode.practice, haktanSay: false, showResult: false),
          ));
        }
        p.finishDailyPack();
        if (!context.mounted) return;
        await AdInterstitial.maybeShow(context, AdPage.dailyPack);
        setState(() => step = 3);
      }
    }

    return Scaffold(
      appBar: AppBar(title: FitText(tr('5 dakikalık paket'), maxLines: 2)),
      body: PageBody(max: 560, children: [
        Text(step == 3 ? tr('Bugünkü paket bitti 🎉') : tr('Bugünün paketi'), style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 6),
        Text(step == 3 ? tr('Serin bugün de sürdü. Yarın yeni paket seni bekliyor.') : tr('Toplam yaklaşık 5 dakika. Adımları sırayla tamamla.'),
            style: TextStyle(color: c.sub)),
        const SizedBox(height: 18),
        for (var k = 0; k < steps.length; k++) ...[
          SCard(
            color: k < step ? c.emSoft : null,
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: k < step ? c.btn : c.accSoft, borderRadius: BorderRadius.circular(14)),
                child: Icon(k < step ? Icons.check_rounded : steps[k].$2, color: k < step ? Colors.white : c.accInk),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(steps[k].$1, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  const SizedBox(height: 2),
                  Text(steps[k].$3, style: TextStyle(color: c.sub, fontSize: 13)),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 8),
        if (step < 3)
          FilledButton.icon(onPressed: run, icon: const Icon(Icons.play_arrow_rounded), label: Text(step == 0 ? tr('Başla') : tr('Sonraki adım')))
        else
          FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(tr('Ana sayfaya dön'))),
        if (step == 3) const AdSlot.card(AdPage.dailyPack, padding: EdgeInsets.only(top: 18)),
      ]),
    );
  }
}
