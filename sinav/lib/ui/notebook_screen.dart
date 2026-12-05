import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import 'ai_screens.dart';
import 'hap_screen.dart';
import 'dayanak_ui.dart';
import 'quiz_screen.dart';
import 'report.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Yanlış defteri: yanlış yapılan sorular burada toplanır. İki kez doğru
/// çözülen soru defterden kendiliğinden çıkar. "Tekrar et" kartları da burada.
class NotebookScreen extends StatelessWidget {
  const NotebookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final topicIds = Content.topicsOf(p.activeExam).map((t) => t.id).toSet();
    final wrong = validQuestions([
      for (final id in p.wrongBook.keys)
        if (Content.question(id) case final q? when topicIds.contains(Content.topicOfQuestion(id)?.id)) q,
    ]);
    final haps = Content.hapsOf(p.activeExam).where((h) => p.seenHaps.contains(h.id) && !p.knownHaps.contains(h.id)).toList();

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.notebook),
      appBar: AppBar(title: Text(tr('Defter'))),
      body: PageBody(children: [
        Row(children: [
          Expanded(
            child: SCard(
              onTap: wrong.isEmpty
                  ? null
                  : () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => QuizScreen(title: tr('Yanlışlarımı tekrar et'), examId: p.activeExam, questions: [...wrong]..shuffle(), mode: QuizMode.practice),
                      )),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.sticky_note_2_outlined, color: c.accInk),
                const SizedBox(height: 10),
                Text('${wrong.length}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: c.ink)),
                Text(tr('yanlış soru'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Text(wrong.isEmpty ? tr('Defter boş') : tr('Tekrar et →'), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SCard(
              onTap: haps.isEmpty ? null : () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HapScreen(title: tr('Tekrar kartları'), haps: haps))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.replay_rounded, color: c.em),
                const SizedBox(height: 10),
                Text('${haps.length}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: c.ink)),
                Text(tr('tekrar kartı'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Text(haps.isEmpty ? tr('Hepsini biliyorsun') : tr('Kartlara bak →'), style: TextStyle(color: c.em, fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
        ]),
        if (wrong.isEmpty)
          EmptyState(
            icon: Icons.task_alt_rounded,
            title: tr('Yanlış defterin temiz'),
            text: tr('Yanlış yaptığın sorular buraya düşer. İki kez doğru çözdüğün soru defterden kendiliğinden çıkar.'),
          )
        else ...[
          SectionTitle(tr('Sorular')),
          for (final q in wrong)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(Content.topicOfQuestion(q.id)?.title ?? '', style: TextStyle(fontSize: 12, color: c.accInk, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(q.text, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink, height: 1.35)),
                      const SizedBox(height: 6),
                      Text(tr('Doğru: {0}) {1}', [String.fromCharCode(65 + q.answer), q.options[q.answer]]), style: TextStyle(color: c.em, fontWeight: FontWeight.w700, fontSize: 13)),
                      const SizedBox(height: 4),
                      SourceLine(q: q),
                    ]),
                  ),
                  IconButton(
                    tooltip: tr('Yanlışımı açıkla'),
                    onPressed: () => ExplainScreen.open(context, q, null, knownChoice: false),
                    icon: Icon(Icons.auto_awesome_rounded, color: c.accInk),
                  ),
                  IconButton(
                    tooltip: tr('Hata bildir'),
                    onPressed: () => ReportSheet.open(context, q),
                    icon: Icon(Icons.flag_outlined, color: c.sub),
                  ),
                  IconButton(
                    tooltip: tr('Öğrendim, defterden çıkar'),
                    onPressed: () => p.removeFromWrongBook(q.id),
                    icon: Icon(Icons.check_circle_outline_rounded, color: c.em),
                  ),
                ]),
              ),
            ),
        ],
      ]),
    );
  }
}
