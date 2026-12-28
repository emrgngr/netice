import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/sinav_denemesi.dart';
import '../core/sinav_yolu.dart';
import 'ders_yolu.dart';
import 'exam_picker.dart';
import 'library_screen.dart';
import 'question_bank_screen.dart';
import 'scope.dart';
import 'sinav_bilgi_screen.dart';
import 'sinav_denemesi_screen.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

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
        title: FitText(tr('Çalış'), maxLines: 1),
        actions: [
          IconButton(
            tooltip: tr('Kütüphane ve podcast'),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LibraryScreen())),
            icon: const Icon(Icons.headphones_rounded),
          ),
          if (subjects.isNotEmpty) IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.exam(context, p.activeExam), icon: const Icon(Icons.picture_as_pdf_outlined)),
          TextButton.icon(onPressed: () => ExamPicker.open(context), icon: const Icon(Icons.swap_horiz_rounded), label: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * .28),
                  child: FitText(p.exam.name, maxLines: 2, minScale: 0.7))),
          const SizedBox(width: 8),
        ],
      ),
      body: subjects.isEmpty
          ? EmptyState(
              icon: Icons.hourglass_top_rounded,
              title: tr('İçerik yakında'),
              text: tr('{0} için konu özetleri ve sorular hazırlanıyor. Şimdilik KPSS GY-GK ve YDS içerikleri hazır.', [p.exam.name]),
              action: FilledButton(onPressed: () => ExamPicker.open(context), child: Text(tr('Başka sınav seç'))),
            )
          : LayoutBuilder(builder: (context, box) {
              // Geniş ekranda konular yan yana kart ızgarası; telefonda tek sütun kart.
              final wide = box.maxWidth >= 700;
              return PageBody(max: wide ? 1180 : 760, children: [
              const SizedBox(height: 4),
              _SinavBasligi(ad: p.exam.name, subjects: subjects),
              const SizedBox(height: 10),
              SinavBilgiKarti(examId: p.activeExam),
              const SizedBox(height: 10),
              const _PodcastBanner(),
              const SizedBox(height: 10),
              Center(child: YolListeSecici(yol: p.pathView, onChanged: p.setPathView)),
              if (p.pathView)
                Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: SinavDersYolu(examId: p.activeExam)))
              else
              for (final s in subjects) ...[
                SectionTitle(s.name, action: tr('PDF'), onAction: () => PdfExport.topics(context, s.name, s.topics, subtitle: p.exam.name)),
                if (wide)
                  TileGrid(wide: 3, children: [for (final t in s.topics) _TopicTile(subjectColor: Color(s.color), topicId: t.id)])
                else
                  for (final t in s.topics) ...[
                    _TopicCard(subjectColor: Color(s.color), topicId: t.id),
                    const SizedBox(height: 10),
                  ],
              ],
              const SizedBox(height: 8),
              Text(tr('Yeni konular içerik güncellemeleriyle eklenir.'), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
            ]);
            }),
    );
  }
}

/// Seçilen sınav: ders, konu ve soru sayısı; dokununca sınav değiştirilir.
class _SinavBasligi extends StatelessWidget {
  final String ad;
  final List<Subject> subjects;
  const _SinavBasligi({required this.ad, required this.subjects});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final konu = subjects.fold<int>(0, (a, s) => a + s.topics.length);
    final soru = Content.questionCount(ProgressScope.of(context).activeExam);
    return SCard(
      key: const ValueKey('sinav-basligi'),
      gradient: heroGradient(c),
      onTap: () => ExamPicker.open(context),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Hazırlandığın sınav'), style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700, fontSize: 13)),
        const SizedBox(height: 3),
        Text(ad, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21, height: 1.25)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (i, m) in [
            (Icons.menu_book_rounded, tr('{0} ders', [subjects.length])),
            (Icons.route_rounded, tr('{0} konu', [konu])),
            (Icons.quiz_rounded, tr('{0} soru', [fmtInt(soru)])),
            (Icons.swap_horiz_rounded, tr('Sınavı değiştir')),
          ])
            Pill(m, icon: i, bg: Colors.white.withValues(alpha: .18), fg: Colors.white),
        ]),
      ]),
    );
  }
}

/// Seçilen sınavın müfredatından kurulan ders yolu.
class SinavDersYolu extends StatelessWidget {
  final String examId;
  const SinavDersYolu({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    final yol = sinavYolu(examId);
    final bul = {for (final y in yol) y.ders.id: y};
    return DersYolu(
      key: ValueKey('sinav-yolu-$examId'),
      subjects: [for (final y in yol) y.ders],
      pay: (s) {
        final y = bul[s.id]!;
        if (y.sayi == null) return y.bolum == null ? null : tr(y.bolum!);
        final n = birimMetni(y.sayi!, y.birim);
        return y.bolum == null || tr(y.bolum!) == s.name ? tr('Sınavda {0}', [n]) : '${tr(y.bolum!)}: $n';
      },
      onTest: (s) => QuestionBankScreen.open(context, examId: examId, subjectId: s.id),
      ekBasi: yol.where((y) => y.ek).firstOrNull?.ders,
      son: SinavProvasiKarti(examId: examId),
    );
  }
}

/// Yolun sonu: sınav düzeninde denemeler; yoksa karma deneme sekmesine götürür.
class SinavProvasiKarti extends StatelessWidget {
  final String examId;
  const SinavProvasiKarti({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final takim = DenemeTakimi.of(examId).firstOrNull;
    if (takim == null) return const SizedBox.shrink();
    return SCard(
      key: const ValueKey('yol-provasi'),
      gradient: heroGradient(c),
      art: 'exams',
      onTap: () => DenemeTakimiScreen.open(context, takim),
      child: HeroArtRow(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.flag_rounded, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(tr('Yolun sonu: sınav provası'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18))),
          ]),
          const SizedBox(height: 6),
          Text(tr('{0} deneme · {1} soru · {2} dakika', [takim.adet, takim.soru, takim.dakika]), style: TextStyle(color: Colors.white.withValues(alpha: .88), fontWeight: FontWeight.w600, height: 1.4)),
        ]),
      ),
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
            Text(tr('{0} dk okuma · {1} hap bilgi · {2} soru', [t.minutes, t.haps.length, validQuestions(t.questions).length]), style: TextStyle(fontSize: 12.5, color: c.sub)),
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

/// Geniş ekranda konu kartı (ızgara içinde).
class _TopicTile extends StatelessWidget {
  final Color subjectColor;
  final String topicId;
  const _TopicTile({required this.subjectColor, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final t = Content.topic(topicId)!;
    final read = p.readTopics.contains(t.id);
    final rate = p.topicRate(t.id);
    return FeatureTile(
      icon: read ? Icons.check_rounded : Icons.menu_book_outlined,
      tint: read ? c.em : subjectColor,
      title: t.title,
      text: tr('{0} dk okuma · {1} hap bilgi · {2} soru', [t.minutes, t.haps.length, validQuestions(t.questions).length]),
      trailing: rate == null ? null : '%${(rate * 100).round()}',
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: t))),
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
              Text(tr('Kütüphane ve podcast'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15.5)),
              const SizedBox(height: 2),
              Text(tr('Notlarını ekle, özetini kulaklıkla dinle.'), style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: c.mute),
        ]),
      ),
    );
  }
}
