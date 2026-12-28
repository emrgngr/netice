import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/kolluk_basucu.dart';
import '../core/mevzuat.dart';
import '../core/mevzuat_kaynak.dart';
import '../core/models.dart';
import '../core/lesson.dart';
import 'guide_screens.dart' show OfficialPapersCard;
import 'hap_screen.dart';
import 'kolluk_basucu_screen.dart';
import 'konu_asama.dart';
import 'lesson_view.dart';
import 'library_screen.dart';
import 'mevzuat_screen.dart';
import 'question_bank_screen.dart';
import 'scope.dart';
import 'yazi_ayari.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Konu: ayrıntılı anlatım (varsa) ya da kısa özet + "Sınavda çıkar" kutusu + hap bilgi ve test.
class TopicScreen extends StatefulWidget {
  final Topic topic;
  const TopicScreen({super.key, required this.topic});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  Lesson? _lesson;
  bool _loaded = false;
  bool _short = false; // kısa özet görünümü

  Topic get topic => widget.topic;

  @override
  void initState() {
    super.initState();
    Lesson.load(topic.id).then((l) {
      if (!mounted) return;
      setState(() {
        _lesson = l;
        _loaded = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final lesson = _lesson;
    final full = lesson != null && !_short;
    final p = ProgressScope.of(context);
    final c = context.c;
    final s = Content.subjectOfTopic(topic.id);
    final read = p.readTopics.contains(topic.id);
    final questions = validQuestions(topic.questions);
    final removed = MevzuatService.instance.removedIn(topic);
    return Scaffold(
      appBar: AppBar(title: FitText(s?.name ?? tr('Konu'), maxLines: 2), actions: [
        const YaziAyariDugmesi(),
        IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.topic(context, topic), icon: const Icon(Icons.picture_as_pdf_outlined)),
        IconButton(tooltip: tr('Podcast olarak dinle'), onPressed: () => makePodcast(context, topic: topic), icon: const Icon(Icons.headphones_rounded)),
        const SizedBox(width: 4),
      ]),
      body: PageBody(children: [
        Text(topic.title, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: c.ink, height: 1.2)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          Pill(tr('{0} dk okuma', [full ? lesson.minutes : topic.minutes]), icon: Icons.schedule_rounded),
          Pill(tr('{0} hap bilgi', [topic.haps.length]), icon: Icons.medication_outlined, bg: c.emSoft, fg: c.em),
          if (read) Pill(tr('Okundu'), icon: Icons.check_rounded, bg: c.emSoft, fg: c.em),
        ]),
        const SizedBox(height: 14),
        KonuAsamaKarti(topic: topic),
        if (kanunlarOf(topic.id).isNotEmpty) ...[
          const SizedBox(height: 10),
          Align(alignment: Alignment.centerLeft, child: MevzuatLinkChip(topicId: topic.id)),
          const SizedBox(height: 8),
          KonuGuncellikSatiri(topicId: topic.id),
        ],
        // MEBİ (MEB'in ücretsiz platformu) ortaokul ve lise konularını kapsar:
        // LGS ve YKS hazırlananlara konuyu orada da çalışma kısayolu.
        if (p.exams.any((e) => e == 'lgs' || e.startsWith('yks_') || e.startsWith('ydt_'))) ...[
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: ActionChip(
              avatar: Icon(Icons.school_outlined, size: 18, color: c.accInk),
              label: Text(tr('Bu konuyu MEBİ\'de çalış')),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: topic.title));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(tr('"{0}" kopyalandı. MEBİ açılınca arama kutusuna yapıştır.', [topic.title])),
                ));
                await OfficialPapersCard.open(context, 'https://mebi.eba.gov.tr/');
              },
            ),
          ),
        ],
        if (lesson != null) ...[
          const SizedBox(height: 16),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, icon: const Icon(Icons.menu_book_rounded, size: 18), label: Text(tr('Konu anlatımı'))),
              ButtonSegment(value: true, icon: const Icon(Icons.bolt_rounded, size: 18), label: Text(tr('Kısa özet'))),
            ],
            selected: {_short},
            showSelectedIcon: false,
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? (c.dark ? c.bg : Colors.white) : c.ink),
              backgroundColor: WidgetStateProperty.resolveWith((st) => st.contains(WidgetState.selected) ? c.acc : Colors.transparent),
            ),
            onSelectionChanged: (v) => setState(() => _short = v.first),
          ),
        ],
        const SizedBox(height: 18),
        if (!_loaded)
          const SizedBox(height: 4)
        else if (full)
          LessonView(lesson: lesson)
        else
          for (final part in topic.summary) ...[
          Text(part.heading, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
          const SizedBox(height: 6),
          Text(part.body, style: TextStyle(fontSize: 16, height: p.lineHeight, color: c.ink)),
          const SizedBox(height: 18),
        ],
        if (full) const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.accSoft,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.acc.withValues(alpha: .4)),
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
        // Kolluk konularında: bu konuyla ilgili sık yapılan hatalar ve doğru bilinen yanlışlar.
        if (topic.id.startsWith('km_')) ...[
          for (final h in kollukHatalari.where((h) => h.konu == topic.id).take(1)) ...[
            const SizedBox(height: 4),
            SectionTitle(tr('Sahada ve masada sık yapılan hatalar')),
            for (final x in kollukHatalari.where((x) => x.konu == h.konu)) ...[HataKarti(hata: x), const SizedBox(height: 8)],
          ],
          for (final y in yanlisBilinenler.where((y) => y.konu == topic.id).take(1)) ...[
            const SizedBox(height: 4),
            SectionTitle(tr('Doğru bilinen yanlışlar')),
            for (final x in yanlisBilinenler.where((x) => x.konu == y.konu)) ...[YanlisKarti(yanlis: x), const SizedBox(height: 8)],
          ],
        ],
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
                      // Konu yüzlerce soru içerebilir: soru bankası konuya süzülmüş açılır
                      // (kaç soru, zorluk, çözmediklerim, süreli/alıştırma seçilir).
                      QuestionBankScreen.open(context, examId: p.activeExam, topicId: topic.id);
                    },
              icon: const Icon(Icons.quiz_outlined),
              label: Text(tr('{0} soru çöz', [fmtInt(questions.length)])),
            ),
          ),
        ]),
        const AdSlot.card(AdPage.topic, padding: EdgeInsets.only(top: 18)),
      ]),
    );
  }
}
