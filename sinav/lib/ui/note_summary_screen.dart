import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../ads/compat.dart' show toast;
import '../core/ai.dart';
import '../core/lesson.dart';
import '../core/library.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'hap_screen.dart';
import 'pdf_export_sheet.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// "Özet çıkar": nottan yapay zekâyla özet, hap kartları, kavramlar ve sorular.
/// Özet hazırsa doğrudan açılır; [again] ile yeniden çıkarılır.
Future<void> makeNoteSummary(BuildContext context, LibraryNote note, {bool again = false}) async {
  final lib = Library.instance;
  final old = lib.summaries[note.id];
  if (old != null && !again) {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => NoteSummaryScreen(note: note, summary: old)));
    return;
  }
  var depth = old?.depth ?? 'orta';
  var questions = 5;
  final ok = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) {
        final c = ctx.c;
        ButtonStyle seg() => ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.btn : c.card),
              foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.ink),
            );
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Özet çıkar'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 4),
              Text(note.title, style: TextStyle(color: c.sub)),
              const SizedBox(height: 16),
              Text(tr('Özet ne kadar ayrıntılı olsun?'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'kisa', label: Text(tr('Kısa'))),
                  ButtonSegment(value: 'orta', label: Text(tr('Orta'))),
                  ButtonSegment(value: 'detayli', label: Text(tr('Ayrıntılı'))),
                ],
                selected: {depth},
                showSelectedIcon: false,
                style: seg(),
                onSelectionChanged: (s) => set(() => depth = s.first),
              ),
              const SizedBox(height: 14),
              Text(tr('Sonunda kaç soru olsun?'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
              const SizedBox(height: 8),
              SegmentedButton<int>(
                segments: [for (final n in const [0, 5, 10]) ButtonSegment(value: n, label: Text(n == 0 ? tr('Soru yok') : '$n'))],
                selected: {questions},
                showSelectedIcon: false,
                style: seg(),
                onSelectionChanged: (s) => set(() => questions = s.first),
              ),
              const SizedBox(height: 10),
              Text(
                tr('Notun yapay zekâyla özetlenir: bölüm bölüm özet, hap bilgi kartları, anahtar kavramlar ve 5 şıklı sorular. Yalnız notundaki bilgiler kullanılır. İnternet gerekir, aylık yapay zekâ hakkından 2 birim düşer.'),
                style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                onPressed: () => Navigator.pop(ctx, true),
                icon: const Icon(Icons.auto_awesome_rounded),
                label: Text(tr('Özeti çıkar')),
              ),
            ]),
          ),
        );
      },
    ),
  );
  if (ok != true || !context.mounted) return;
  final p = ProgressScope.read(context);
  var cancelled = false;
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: Row(children: [
          const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3)),
          const SizedBox(width: 18),
          Expanded(child: Text(tr('Özet çıkarılıyor… Bu 15–45 saniye sürebilir.'))),
        ]),
        actions: [
          TextButton(
            onPressed: () {
              cancelled = true;
              Navigator.pop(ctx);
            },
            child: Text(tr('Vazgeç')),
          ),
        ],
      ),
    ),
  );
  try {
    final a = await SinavAi.summary(p, title: note.title, text: note.body, depth: depth, questions: questions);
    if (cancelled || !context.mounted) return;
    Navigator.of(context, rootNavigator: true).pop();
    final s = NoteSummary(noteId: note.id, title: note.title, depth: depth, created: DateTime.now(), data: a.data);
    if (s.isEmpty) throw const AiError('incomplete');
    lib.saveSummary(s);
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => NoteSummaryScreen(note: note, summary: s)));
  } on AiError catch (err) {
    if (cancelled || !context.mounted) return;
    Navigator.of(context, rootNavigator: true).pop();
    toast(context, err.message);
  }
}

/// Not özetinin PDF'i: bölümler, hap bilgiler, kavramlar, akılda tutma
/// ipucu ve sorular (sonda cevap anahtarı).
List<LessonBlock> ozetPdf(NoteSummary s) {
  const harf = 'ABCDEFGH';
  final qs = s.questions;
  return [
    for (final (h, ps) in s.sections) ...[if (h.isNotEmpty) LHeading(h, 2), LList(ps, false)],
    if (s.haps.isNotEmpty) ...[LHeading(tr('Hap bilgiler'), 2), LTable([tr('Hap bilgi'), tr('Bilgi')], [for (final (a, b) in s.haps) ['**$a**', b]])],
    if (s.terms.isNotEmpty) ...[LHeading(tr('Kavramlar'), 2), LTable([tr('Kavram'), tr('Anlamı')], [for (final (a, b) in s.terms) ['**$a**', b]])],
    if (s.mnemonic.isNotEmpty) LBox(BoxKind.akilda, '', [LPara(s.mnemonic)], const []),
    if (qs.isNotEmpty) ...[
      LHeading(tr('Sorular'), 2),
      for (final (i, (q, opts, _, _)) in qs.indexed) ...[
        LPara('**${i + 1}.** $q'),
        LOptions([for (final (k, o) in opts.indexed) if (k < harf.length) (harf[k], o)]),
      ],
      LHeading(tr('Cevap anahtarı'), 2),
      LTable(['#', tr('Doğru cevap'), tr('Çözüm')], [
        for (final (i, (_, _, a, e)) in qs.indexed) ['${i + 1}', a >= 0 && a < harf.length ? harf[a] : '', e],
      ]),
    ],
  ];
}

class NoteSummaryScreen extends StatelessWidget {
  final LibraryNote note;
  final NoteSummary summary;
  const NoteSummaryScreen({super.key, required this.note, required this.summary});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = summary;
    final haps = [for (var i = 0; i < s.haps.length; i++) Hap('ozet:${note.id}:$i', s.haps[i].$1, s.haps[i].$2)];
    return Scaffold(
      appBar: AppBar(
        title: FitText(s.title, maxLines: 2),
        actions: [
          PdfButton(onPressed: () => PdfExport.document(context, s.title, ozetPdf(s), subtitle: note.title)),
          IconButton(
            tooltip: tr('Kopyala'),
            icon: const Icon(Icons.copy_rounded),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: s.toText()));
              toast(context, tr('Özet kopyalandı.'));
            },
          ),
          IconButton(
            tooltip: tr('Yeniden çıkar'),
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              Navigator.pop(context);
              makeNoteSummary(context, note, again: true);
            },
          ),
        ],
      ),
      body: PageBody(children: [
        if (haps.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HapScreen(title: s.title, haps: haps))),
              icon: const Icon(Icons.style_rounded),
              label: Text(tr('{0} hap kartıyla çalış', [haps.length])),
            ),
          ),
        for (final (h, points) in s.sections)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SCard(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(h, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink)),
                const SizedBox(height: 6),
                for (final pt in points)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Padding(padding: const EdgeInsets.only(top: 7), child: Icon(Icons.circle, size: 6, color: c.accInk)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(pt, style: TextStyle(color: c.ink, height: 1.45))),
                    ]),
                  ),
              ]),
            ),
          ),
        if (s.mnemonic.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SCard(
              padding: const EdgeInsets.all(14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.lightbulb_rounded, color: c.warn),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Akılda tut'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                    Text(s.mnemonic, style: TextStyle(color: c.ink, height: 1.45)),
                  ]),
                ),
              ]),
            ),
          ),
        if (s.terms.isNotEmpty) ...[
          SectionTitle(tr('Anahtar kavramlar')),
          SCard(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final (t, m) in s.terms)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text.rich(TextSpan(children: [
                    TextSpan(text: '$t: ', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                    TextSpan(text: m, style: TextStyle(color: c.sub)),
                  ])),
                ),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        if (s.questions.isNotEmpty) ...[
          SectionTitle(tr('Kendini dene')),
          for (var i = 0; i < s.questions.length; i++) _SummaryQuestion(n: i + 1, q: s.questions[i]),
        ],
        const SizedBox(height: 8),
        Text(
          tr('Özet yapay zekâyla yalnız senin notundan çıkarıldı; önemli bilgileri notunla karşılaştır.'),
          textAlign: TextAlign.center,
          style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
        ),
      ]),
    );
  }
}

class _SummaryQuestion extends StatefulWidget {
  final int n;
  final (String, List<String>, int, String) q;
  const _SummaryQuestion({required this.n, required this.q});

  @override
  State<_SummaryQuestion> createState() => _SummaryQuestionState();
}

class _SummaryQuestionState extends State<_SummaryQuestion> {
  int? chosen;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final (text, options, answer, explanation) = widget.q;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${widget.n}. $text', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink, height: 1.4)),
          const SizedBox(height: 8),
          for (var i = 0; i < options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: chosen != null ? null : () => setState(() => chosen = i),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: c.line),
                    color: chosen == null
                        ? null
                        : i == answer
                            ? c.good.withValues(alpha: .18)
                            : i == chosen
                                ? c.bad.withValues(alpha: .18)
                                : null,
                  ),
                  child: Text('${String.fromCharCode(65 + i)}) ${options[i]}', style: TextStyle(color: c.ink)),
                ),
              ),
            ),
          if (chosen != null) ...[
            const SizedBox(height: 4),
            Text(chosen == answer ? tr('Doğru!') : tr('Doğru cevap: {0}', [String.fromCharCode(65 + answer)]),
                style: TextStyle(fontWeight: FontWeight.w800, color: chosen == answer ? c.good : c.bad)),
            if (explanation.isNotEmpty) Text(explanation, style: TextStyle(color: c.sub, height: 1.4)),
          ],
        ]),
      ),
    );
  }
}
