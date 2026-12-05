import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/mevzuat_kaynak.dart';
import '../core/models.dart';
import 'hap_screen.dart';
import 'library_screen.dart';
import 'mevzuat_screen.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Konu özeti: kısa bölümler + "Sınavda çıkar" kutusu + hap bilgi ve test.
class TopicScreen extends StatelessWidget {
  final Topic topic;
  const TopicScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final s = Content.subjectOfTopic(topic.id);
    final read = p.readTopics.contains(topic.id);
    final questions = validQuestions(topic.questions);
    final removed = MevzuatService.instance.removedIn(topic);
    return Scaffold(
      appBar: AppBar(title: Text(s?.name ?? tr('Konu')), actions: [
        IconButton(tooltip: tr('Podcast olarak dinle'), onPressed: () => makePodcast(context, topic: topic), icon: const Icon(Icons.headphones_rounded)),
        const SizedBox(width: 4),
      ]),
      body: PageBody(children: [
        Text(topic.title, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: c.ink, height: 1.2)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          Pill(tr('{0} dk okuma', [topic.minutes]), icon: Icons.schedule_rounded),
          Pill(tr('{0} hap bilgi', [topic.haps.length]), icon: Icons.medication_outlined, bg: c.emSoft, fg: c.em),
          if (read) Pill(tr('Okundu'), icon: Icons.check_rounded, bg: c.emSoft, fg: c.em),
        ]),
        if (kanunlarOf(topic.id).isNotEmpty) ...[
          const SizedBox(height: 10),
          Align(alignment: Alignment.centerLeft, child: MevzuatLinkChip(topicId: topic.id)),
        ],
        const SizedBox(height: 18),
        for (final part in topic.summary) ...[
          Text(part.heading, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: c.ink)),
          const SizedBox(height: 6),
          Text(part.body, style: TextStyle(fontSize: 15.5, height: p.lineHeight, color: c.ink.withValues(alpha: .88))),
          const SizedBox(height: 18),
        ],
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.accSoft,
            borderRadius: BorderRadius.circular(18),
            border: Border(left: BorderSide(color: c.acc, width: 4)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.star_rounded, color: c.accInk, size: 20),
              const SizedBox(width: 6),
              Text(tr('SINAVDA ÇIKAR'), style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1, color: c.accInk, fontSize: 13)),
            ]),
            const SizedBox(height: 10),
            for (final m in topic.mustKnow)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(padding: const EdgeInsets.only(top: 7), child: Container(width: 6, height: 6, decoration: BoxDecoration(color: c.acc, shape: BoxShape.circle))),
                  const SizedBox(width: 10),
                  Expanded(child: Text(m, style: TextStyle(fontSize: 15, height: 1.45, fontWeight: FontWeight.w600, color: c.ink))),
                ]),
              ),
          ]),
        ),
        if (removed > 0) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: c.warn.withValues(alpha: .14), borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              Icon(Icons.gavel_rounded, color: c.warn, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(tr('Mevzuat değişikliği nedeniyle {0} soru kaldırıldı.', [removed]),
                    style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600)),
              ),
            ]),
          ),
        ],
        const SizedBox(height: 22),
        if (!read)
          FilledButton.icon(
            onPressed: () => p.markTopicRead(topic.id),
            icon: const Icon(Icons.check_rounded),
            label: Text(tr('Okudum')),
          ),
        if (!read) const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => makePodcast(context, topic: topic),
          icon: const Icon(Icons.headphones_rounded),
          label: Text(tr('Podcast olarak dinle')),
        ),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HapScreen(title: topic.title, haps: topic.haps))),
              icon: const Icon(Icons.medication_outlined),
              label: Text(tr('Hap bilgiler')),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: (read ? FilledButton.icon : OutlinedButton.icon)(
              onPressed: questions.isEmpty
                  ? null
                  : () {
                      p.markTopicRead(topic.id);
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => QuizScreen(title: topic.title, examId: p.activeExam, questions: questions, mode: QuizMode.practice),
                      ));
                    },
              icon: const Icon(Icons.quiz_outlined),
              label: Text(tr('{0} soru çöz', [questions.length])),
            ),
          ),
        ]),
        const AdSlot.card(AdPage.topic, padding: EdgeInsets.only(top: 18)),
      ]),
    );
  }
}
