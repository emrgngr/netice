import 'package:material_ui/material_ui.dart';
import '../widgets.dart' show FitText;

import '../../bank/bank_models.dart';
import '../../core/models.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../bulk_scan_ui.dart';
import '../exam_screen.dart';
import '../race_screen.dart';
import '../theme.dart';
import 'ai_questions_screen.dart';
import 'bank_widgets.dart';
import 'extract_screen.dart';
import '../present/presentation_screens.dart' show DeckSetupScreen;
import 'booklet_wizard_screen.dart';
import 'library_screen.dart' show QuestionCard;
import 'question_editor_screen.dart';
import 'note_screens.dart' show NoteEditorScreen;

/// Notun sınava giden yolu: soru üret → bankada → kitapçık → sınav ve optik
/// form → okut. Her adım nerede kaldığını gösterir ve bir dokunuşla sıradaki
/// işe götürür.
class NoteFlowCard extends StatefulWidget {
  final BankNote note;

  /// Adımlar açık başlasın mı ("Konudan sınava" sihirbazında açık).
  final bool open;
  const NoteFlowCard({super.key, required this.note, this.open = false});

  @override
  State<NoteFlowCard> createState() => _NoteFlowCardState();
}

class _NoteFlowCardState extends State<NoteFlowCard> {
  late bool _open = widget.open;

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final qs = bank.questions.where((q) => q.noteId == note.id).toList();
    final ids = {for (final q in qs) q.id};
    final booklets = bank.booklets.where((b) => b.questionIds.any(ids.contains)).toList()..sort((a, b) => b.updated.compareTo(a.updated));
    final exams = <Exam>[
      for (final b in booklets)
        for (final id in b.examIds) ?store.examById(id),
    ];
    final scanned = exams.fold(0, (a, e) => a + store.sheetsOf(e.id).length);
    final booklet = booklets.firstOrNull;
    final exam = exams.firstOrNull;

    final steps = <_Step>[
      _Step(
        icon: Icons.menu_book_rounded,
        title: tr('Ders notu'),
        status: [
          if (note.author.trim().isNotEmpty) tr('Hazırlayan: {0}', [note.author.trim()]),
          if (note.refs.isNotEmpty) tr('{0} kaynak', [note.refs.length]),
          if (note.author.trim().isEmpty && note.refs.isEmpty) tr('Not hazır. Adınızı ve kaynakçayı ekleyebilirsiniz.'),
        ].join(' · '),
        done: true,
        action: tr('Notu düzenle'),
        onTap: () => NoteEditorScreen.open(context, note),
      ),
      _Step(
        icon: Icons.auto_awesome_rounded,
        title: tr('Soru üret'),
        status: qs.isEmpty ? tr('Yapay zekâ bu nottan soru önerir; beğendiklerinizi seçersiniz.') : tr('{0} soru üretildi.', [qs.length]),
        done: qs.isNotEmpty,
        action: qs.isEmpty ? tr('Bu nottan soru üret') : tr('Daha fazla üret'),
        onTap: () => AiQuestionsScreen.open(context, note),
      ),
      _Step(
        icon: Icons.inventory_2_outlined,
        title: tr('Soru bankasında'),
        status: qs.isEmpty ? tr('Eklediğiniz sorular bankaya, notun klasörüyle aynı adlı klasöre girer.') : tr('{0} soru bankada, düzenlenebilir.', [qs.length]),
        done: qs.isNotEmpty,
        action: qs.isEmpty ? null : tr('Soruları gör'),
        onTap: () => NoteQuestionsScreen.open(context, note),
      ),
      _Step(
        icon: Icons.menu_book_rounded,
        title: tr('Kitapçık ve cevap anahtarı'),
        status: booklet == null
            ? tr('Sorulardan A–H kitapçık, cevap anahtarı ve PDF hazırlanır.')
            : booklets.length == 1
                ? tr('"{0}" kitapçığı hazır.', [booklet.name])
                : tr('{0} kitapçıkta kullanıldı.', [booklets.length]),
        done: booklet != null,
        action: qs.isEmpty ? null : (booklet == null ? tr('Kitapçık oluştur') : tr('Kitapçığı aç')),
        onTap: () => booklet == null ? BookletWizardScreen.open(context, questionIds: [for (final q in qs) q.id]) : BookletWizardScreen.open(context, booklet: booklet),
      ),
      _Step(
        icon: Icons.print_outlined,
        title: tr('Sınav ve optik form'),
        status: exam == null
            ? tr('Kitapçığın son adımında "Sınav oluştur": cevap anahtarı sınava girer, optik formlar basılır.')
            : exams.length == 1
                ? tr('"{0}" sınavı hazır.', [exam.className.isEmpty ? exam.name : '${exam.name} · ${exam.className}'])
                : tr('{0} sınıf için sınav hazır.', [exams.length]),
        done: exam != null,
        action: exam != null ? tr('Sınavı aç, form yazdır') : (booklet != null ? tr('Sınav oluştur') : null),
        onTap: () => exam != null
            ? Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExamScreen(examId: exam.id)))
            : BookletWizardScreen.open(context, booklet: booklet),
      ),
      _Step(
        icon: Icons.document_scanner_outlined,
        title: tr('Sınavı oku'),
        status: exam == null
            ? tr('Sınavdan sonra cevap kâğıtları telefonla ya da tarayıcıyla okutulur.')
            : scanned == 0
                ? tr('Henüz kâğıt okutulmadı.')
                : tr('{0} kâğıt okundu.', [scanned]),
        done: scanned > 0,
        action: exam == null ? null : tr('Okut'),
        onTap: () => exam == null ? null : startExamScan(context, exam),
      ),
      _Step(
        icon: Icons.insights_rounded,
        title: tr('Analiz ve raporlar'),
        status: scanned == 0
            ? tr('Okunan kâğıtlardan sınıf, öğrenci, soru ve kazanım analizleri, karneler ve raporlar hazırlanır.')
            : tr('Analizler hazır: sınıf, öğrenci, soru ve kazanım.'),
        done: scanned > 0,
        action: exam != null && scanned > 0 ? tr('Analizleri aç') : null,
        onTap: () => exam == null ? null : Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExamScreen(examId: exam.id))),
      ),
    ];
    final next = steps.indexWhere((s) => !s.done);

    final cur = next < 0 ? null : steps[next];
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        InkWell(
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 6, 10),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Bu nottan sınava'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  // Adım noktaları: tamamlanan yeşil, sıradaki koyu.
                  Row(children: [
                    for (final (k, s) in steps.indexed) ...[
                      if (k > 0) Expanded(child: Container(height: 2, color: (s.done ? NColors.emerald : t.colorScheme.outlineVariant).withValues(alpha: 0.7))),
                      Tooltip(
                        message: s.title,
                        child: Icon(
                          s.done ? Icons.check_circle_rounded : (k == next ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded),
                          size: 20,
                          color: s.done ? NColors.emerald : (k == next ? t.colorScheme.onSurface : muted),
                        ),
                      ),
                    ],
                  ]),
                  const SizedBox(height: 6),
                  Text(
                    cur == null ? tr('Tüm adımlar tamam: sonuçlar sınav ekranında.') : tr('Sıradaki adım {0}/{1}: {2}', [next + 1, steps.length, cur.title]),
                    style: t.textTheme.bodySmall?.copyWith(color: muted, fontWeight: FontWeight.w600),
                  ),
                ]),
              ),
              Icon(_open ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: muted),
            ]),
          ),
        ),
        if (!_open && cur == null && exam != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExamScreen(examId: exam.id))),
                icon: const Icon(Icons.insights_rounded),
                label: Text(tr('Analizleri aç')),
              ),
            ),
          ),
        if (!_open && cur?.action != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton.icon(onPressed: cur!.onTap, icon: Icon(cur.icon), label: Text(cur.action!)),
            ),
          ),
        if (_open)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
            child: Column(children: [
              for (final (i, s) in steps.indexed) _StepRow(step: s, index: i + 1, current: i == next, last: i == steps.length - 1),
            ]),
          ),
        // Sınav öncesi çalışma: bu notun sorularıyla tek başına ya da arkadaşlarla
        // yarış. Not, hazır soruları olan bir belgeyse (soru bankası, test kitabı)
        // sorular yapay zekâ üretmeden belgeden ayıklanabilir.
        if (qs.isNotEmpty || note.body.trim().length >= 40 || note.imageIds.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(spacing: 8, runSpacing: 8, children: [
                if (qs.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => RaceScreen.open(context, questionIds: [for (final q in qs) q.id], title: note.displayTitle),
                    icon: const Icon(Icons.emoji_events_outlined),
                    label: Text(tr('Yarışma başlat')),
                  ),
                if (note.body.trim().length >= 40 || note.imageIds.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => ExtractQuestionsScreen.openNote(context, note),
                    icon: const Icon(Icons.document_scanner_outlined),
                    label: Text(tr('Belgedeki hazır soruları ayıkla')),
                  ),
                if (note.body.trim().length >= 40 || note.imageIds.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => DeckSetupScreen.open(context, note),
                    icon: const Icon(Icons.slideshow_outlined),
                    label: Text(tr('Bu belgeden sunum hazırla')),
                  ),
              ]),
            ),
          ),
      ]),
    );
  }
}

class _Step {
  final IconData icon;
  final String title;
  final String status;
  final bool done;
  final String? action;
  final VoidCallback onTap;
  _Step({required this.icon, required this.title, required this.status, required this.done, required this.action, required this.onTap});
}

class _StepRow extends StatelessWidget {
  final _Step step;
  final int index;
  final bool current;
  final bool last;
  const _StepRow({required this.step, required this.index, required this.current, required this.last});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    final color = step.done ? NColors.emerald : (current ? NColors.ink : NColors.gray);
    final dark = t.brightness == Brightness.dark;
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          width: 34,
          child: Column(children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: step.done ? NColors.emerald : (current ? (dark ? Colors.white : NColors.ink) : Colors.transparent),
                shape: BoxShape.circle,
                border: Border.all(color: step.done || current ? Colors.transparent : color.withValues(alpha: 0.5), width: 1.5),
              ),
              alignment: Alignment.center,
              child: step.done
                  ? const Icon(Icons.check_rounded, size: 18, color: Colors.white)
                  : Text('$index',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: current ? (dark ? NColors.ink : Colors.white) : muted,
                      )),
            ),
            if (!last) Expanded(child: Container(width: 2, color: (step.done ? NColors.emerald : t.colorScheme.outlineVariant).withValues(alpha: 0.6))),
          ]),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(step.icon, size: 18, color: step.done ? NColors.emerald : muted),
                const SizedBox(width: 6),
                Expanded(child: Text(step.title, style: const TextStyle(fontWeight: FontWeight.w800))),
              ]),
              const SizedBox(height: 2),
              Text(step.status, style: t.textTheme.bodySmall?.copyWith(color: muted)),
              if (step.action != null) ...[
                const SizedBox(height: 6),
                current
                    ? FilledButton(
                        style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                        onPressed: step.onTap,
                        child: Text(step.action!),
                      )
                    : OutlinedButton(
                        style: OutlinedButton.styleFrom(visualDensity: VisualDensity.compact),
                        onPressed: step.onTap,
                        child: Text(step.action!),
                      ),
              ],
            ]),
          ),
        ),
      ]),
    );
  }
}

/// Bir nottan üretilen sorular: düzenle, kitapçık oluştur.
class NoteQuestionsScreen extends StatelessWidget {
  final String noteId;
  const NoteQuestionsScreen({super.key, required this.noteId});

  static Future<void> open(BuildContext context, BankNote n) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => NoteQuestionsScreen(noteId: n.id)));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: bank,
        builder: (context, _) {
          final n = bank.noteById(noteId);
          final qs = bank.questions.where((q) => q.noteId == noteId).toList();
          return Scaffold(
            appBar: AppBar(title: FitText(n?.displayTitle ?? tr('Sorular'), maxLines: 2), actions: [
              if (qs.isNotEmpty)
                IconButton(
                  tooltip: tr('Yarışma başlat'),
                  onPressed: () => RaceScreen.open(context, questionIds: [for (final q in qs) q.id], title: n?.displayTitle ?? ''),
                  icon: const Icon(Icons.emoji_events_outlined),
                ),
            ]),
            bottomNavigationBar: qs.isEmpty
                ? null
                : SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                        onPressed: () => BookletWizardScreen.open(context, questionIds: [for (final q in qs) q.id]),
                        icon: const Icon(Icons.menu_book_rounded),
                        label: Text(tr('{0} soruyla kitapçık ve cevap anahtarı oluştur', [qs.length])),
                      ),
                    ),
                  ),
            body: qs.isEmpty
                ? ListView(children: [
                    BankEmpty(
                      icon: Icons.quiz_outlined,
                      title: tr('Bu nottan henüz soru yok'),
                      text: tr('"Bu nottan soru üret" ile yapay zekâdan soru isteyin.'),
                      actions: [
                        if (n != null)
                          FilledButton.icon(
                            onPressed: () => AiQuestionsScreen.open(context, n),
                            icon: const Icon(Icons.auto_awesome_rounded),
                            label: Text(tr('Bu nottan soru üret')),
                          ),
                      ],
                    ),
                  ])
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: ListView(padding: const EdgeInsets.fromLTRB(12, 8, 12, 24), children: [
                        for (final q in qs) QuestionCard(q: q, onTap: () => QuestionEditorScreen.open(context, q)),
                      ]),
                    ),
                  ),
          );
        },
      );
}
