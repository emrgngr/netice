import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import 'exam_picker.dart';
import 'library_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

/// Konu haritası: ders › konu. Okunan konular yeşil onaylı, çözülen soruların
/// başarısı konu kartında görünür.
class StudyScreen extends StatelessWidget {
  const StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final subjects = Content.subjectsOf(p.activeExam);
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.study),
      appBar: AppBar(
        title: const Text('Çalış'),
        actions: [
          IconButton(
            tooltip: 'Kütüphane ve podcast',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LibraryScreen())),
            icon: const Icon(Icons.headphones_rounded),
          ),
          TextButton.icon(onPressed: () => ExamPicker.open(context), icon: const Icon(Icons.swap_horiz_rounded), label: Text(p.exam.name)),
          const SizedBox(width: 8),
        ],
      ),
      body: subjects.isEmpty
          ? EmptyState(
              icon: Icons.hourglass_top_rounded,
              title: 'İçerik yakında',
              text: '${p.exam.name} için konu özetleri ve sorular hazırlanıyor. Şimdilik KPSS GY-GK ve YDS içerikleri hazır.',
              action: FilledButton(onPressed: () => ExamPicker.open(context), child: const Text('Başka sınav seç')),
            )
          : PageBody(children: [
              const _PodcastBanner(),
              for (final s in subjects) ...[
                SectionTitle(s.name),
                for (final t in s.topics) ...[
                  _TopicCard(subjectColor: Color(s.color), topicId: t.id),
                  const SizedBox(height: 10),
                ],
              ],
              const SizedBox(height: 8),
              Text('Yeni konular içerik güncellemeleriyle eklenir.', textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
            ]),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final Color subjectColor;
  final String topicId;
  const _TopicCard({required this.subjectColor, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final t = Content.topic(topicId)!;
    final read = p.readTopics.contains(t.id);
    final rate = p.topicRate(t.id);
    return SCard(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: t))),
      child: Row(children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(color: subjectColor.withValues(alpha: .14), borderRadius: BorderRadius.circular(14)),
          child: Icon(read ? Icons.check_rounded : Icons.menu_book_outlined, color: read ? c.em : subjectColor),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15.5)),
            const SizedBox(height: 4),
            Text('${t.minutes} dk okuma · ${t.haps.length} hap bilgi · ${t.questions.length} soru', style: TextStyle(fontSize: 12.5, color: c.sub)),
          ]),
        ),
        if (rate != null)
          Pill('%${(rate * 100).round()}', bg: rate >= .7 ? c.emSoft : c.accSoft, fg: rate >= .7 ? c.em : c.accInk)
        else
          Icon(Icons.chevron_right_rounded, color: c.mute),
      ]),
    );
  }
}

/// Kütüphane ve podcast girişi: notlarını ekle, kulaklıkla dinle.
class _PodcastBanner extends StatelessWidget {
  const _PodcastBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 4),
      child: SCard(
        color: c.accSoft,
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LibraryScreen())),
        child: Row(children: [
          Icon(Icons.headphones_rounded, color: c.accInk, size: 30),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Kütüphane ve podcast', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15.5)),
              const SizedBox(height: 2),
              Text('Notlarını ekle, özetini kulaklıkla dinle.', style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: c.mute),
        ]),
      ),
    );
  }
}
