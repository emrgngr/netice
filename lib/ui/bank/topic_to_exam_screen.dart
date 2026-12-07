import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../theme.dart';
import '../widgets.dart';
import 'ai_note_screen.dart';
import 'ai_questions_screen.dart';
import 'bank_widgets.dart';
import 'booklet_wizard_screen.dart';
import 'note_flow.dart';
import 'note_screens.dart';

/// "Konudan sınava": öğretmenin bütün yolu tek ekranda. Konu → ders notu
/// (yapay zekâyla, kaynakçalı, öğretmenin adıyla ya da kütüphaneden) →
/// sorular (istenen sınav tarzında, şekilli) → kitapçık ve optik form →
/// okuma → analiz. Her adım bir öncekinin sonucuyla açılır.
class TopicToExamScreen extends StatefulWidget {
  final String? noteId;
  const TopicToExamScreen({super.key, this.noteId});

  static Future<void> open(BuildContext context, {String? noteId}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicToExamScreen(noteId: noteId)));

  @override
  State<TopicToExamScreen> createState() => _TopicToExamScreenState();
}

class _TopicToExamScreenState extends State<TopicToExamScreen> {
  /// Seçili notlar (kütüphaneden birden çok not seçilebilir).
  late List<String> _noteIds = [?widget.noteId];

  Future<void> _writeNote() async {
    final id = await AiNoteScreen.open(context, returnNote: true);
    if (id != null && mounted) setState(() => _noteIds = [id]);
  }

  /// Kütüphaneden not seçimi: bir ya da birden çok not, "Tümünü seç" ile hepsi.
  Future<void> _pickNote() async {
    final notes = [...bank.notes.where((n) => !n.archived)]..sort((a, b) => b.updated.compareTo(a.updated));
    if (notes.isEmpty) return toast(context, tr('Kütüphanede henüz not yok.'));
    final r = await showModalBottomSheet<List<String>>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => NoteMultiPicker(notes: notes, initial: _noteIds.toSet()),
    );
    if (r != null && r.isNotEmpty && mounted) setState(() => _noteIds = r);
  }

  /// Seçili notlardan üretilmiş sorularla kitapçık; soru yoksa önce üretilir.
  Future<void> _booklet(List<BankNote> notes) async {
    final ids = {for (final n in notes) n.id};
    final qs = [for (final q in bank.questions) if (q.noteId != null && ids.contains(q.noteId)) q.id];
    if (qs.isEmpty) {
      toast(context, tr('Bu notlardan henüz soru yok. Önce soruları üretin, sonra kitapçık ve cevap anahtarını oluşturun.'));
      return AiQuestionsScreen.openMany(context, notes);
    }
    await BookletWizardScreen.open(context, questionIds: qs);
  }

  List<Widget> _manyNotes(BuildContext context, List<BankNote> notes) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final ids = {for (final n in notes) n.id};
    final qCount = bank.questions.where((q) => q.noteId != null && ids.contains(q.noteId)).length;
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              IconBadge(Icons.library_books_rounded, color: NColors.emerald),
              const SizedBox(width: 12),
              Expanded(
                child: Text(tr('{0} not seçildi', [notes.length]), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              ),
              TextButton(onPressed: _pickNote, child: Text(tr('Değiştir'))),
            ]),
            const SizedBox(height: 8),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final n in notes)
                InputChip(
                  avatar: Icon(noteIcon(n.kind), size: 16, color: noteColor(n.kind)),
                  label: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 240),
                    child: Text(n.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  onPressed: () => NoteViewScreen.open(context, n),
                  onDeleted: () => setState(() => _noteIds = [for (final id in _noteIds) if (id != n.id) id]),
                ),
            ]),
          ]),
        ),
      ),
      const SizedBox(height: 10),
      FilledButton.icon(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          backgroundColor: NColors.buttonBg(dark),
          foregroundColor: NColors.onGreen,
        ),
        onPressed: () => AiQuestionsScreen.openMany(context, notes),
        icon: const Icon(Icons.auto_awesome_rounded),
        label: Text(tr('Seçili {0} nottan soru oluştur', [notes.length])),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: () => _booklet(notes),
        icon: const Icon(Icons.auto_stories_rounded),
        label: Text(qCount == 0 ? tr('Kitapçık ve cevap anahtarı') : tr('{0} soruyla kitapçık ve cevap anahtarı', [qCount])),
      ),
      const SizedBox(height: 14),
      Text(tr('Her notun adımları'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      for (final n in notes) ...[
        Text(n.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        NoteFlowCard(note: n),
        const SizedBox(height: 10),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return ListenableBuilder(
      listenable: bank,
      builder: (context, _) {
        final notes = [for (final id in _noteIds) ?bank.noteById(id)];
        final note = notes.length == 1 ? notes.first : null;
        return Scaffold(
          appBar: AppBar(title: Text(tr('Konudan sınava'))),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: ListView(padding: const EdgeInsets.fromLTRB(14, 4, 14, 32), children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                  decoration: BoxDecoration(color: NColors.emerald, borderRadius: BorderRadius.circular(18)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Konudan sınava, tek yolda'),
                        style: t.textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(
                      tr('1. Kaynakçalı ders notu (sizin adınızla) · 2. İstediğiniz sınav tarzında sorular · 3. Kitapçık ve cevap anahtarı · 4. Optik form · 5. Hızlı okuma · 6. Analiz ve raporlar'),
                      style: const TextStyle(color: Colors.white, height: 1.4),
                    ),
                  ]),
                ),
                const SizedBox(height: 14),
                if (notes.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Text(tr('1. Ders notu'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(tr('Yeni bir konu için yapay zekâyla not yazdırın ya da kütüphanenizdeki bir notla başlayın.'), style: t.textTheme.bodySmall),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                          onPressed: _writeNote,
                          icon: const Icon(Icons.auto_awesome_rounded),
                          label: Text(tr('Yapay zekâyla not hazırla')),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                          onPressed: _pickNote,
                          icon: const Icon(Icons.library_books_outlined),
                          label: Text(tr('Kütüphanemden not seç (bir ya da birden çok)')),
                        ),
                      ]),
                    ),
                  )
                else if (note == null)
                  ..._manyNotes(context, notes)
                else ...[
                  Card(
                    child: ListTile(
                      leading: IconBadge(noteIcon(note.kind), color: noteColor(note.kind)),
                      title: Text(note.displayTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Text([note.subject, note.grade, if (note.author.isNotEmpty) tr('Hazırlayan: {0}', [note.author])]
                          .where((s) => s.trim().isNotEmpty)
                          .join(' · ')),
                      onTap: () => NoteViewScreen.open(context, note),
                      trailing: TextButton(onPressed: _pickNote, child: Text(tr('Değiştir'))),
                    ),
                  ),
                  const SizedBox(height: 10),
                  NoteFlowCard(note: note, open: true),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => AiQuestionsScreen.open(context, note),
                    icon: const Icon(Icons.style_rounded),
                    label: Text(tr('Sınav tarzı, şekilli sorular ve konu seçerek soru üret')),
                  ),
                ],
              ]),
            ),
          ),
        );
      },
    );
  }
}

/// Kütüphaneden not seçme sayfası: her notun yanında onay kutusu, üstte
/// "Tümünü seç", altta "N notla devam et". Tek dokunuş da seçer/bırakır.
class NoteMultiPicker extends StatefulWidget {
  final List<BankNote> notes;
  final Set<String> initial;
  const NoteMultiPicker({super.key, required this.notes, this.initial = const {}});

  @override
  State<NoteMultiPicker> createState() => _NoteMultiPickerState();
}

class _NoteMultiPickerState extends State<NoteMultiPicker> {
  late final Set<String> _sel = {...widget.initial.where((id) => widget.notes.any((n) => n.id == id))};
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final q = _q.trim().toLowerCase();
    final shown = [
      for (final n in widget.notes)
        if (q.isEmpty || '${n.displayTitle} ${n.subject} ${n.topicLabel}'.toLowerCase().contains(q)) n,
    ];
    final all = shown.isNotEmpty && shown.every((n) => _sel.contains(n.id));
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 12, 4),
            child: Row(children: [
              Expanded(
                child: Text(tr('Hangi notlar kullanılsın?'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              ),
              TextButton.icon(
                onPressed: shown.isEmpty
                    ? null
                    : () => setState(() => all ? _sel.removeAll(shown.map((n) => n.id)) : _sel.addAll(shown.map((n) => n.id))),
                icon: Icon(all ? Icons.deselect_rounded : Icons.select_all_rounded, size: 20),
                label: Text(all ? tr('Seçimi kaldır') : tr('Tümünü seç · {0}', [shown.length])),
              ),
            ]),
          ),
          if (widget.notes.length > 6)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(isDense: true, hintText: tr('Not ara'), prefixIcon: const Icon(Icons.search_rounded)),
              ),
            ),
          Flexible(
            child: ListView(shrinkWrap: true, children: [
              for (final x in shown)
                CheckboxListTile(
                  value: _sel.contains(x.id),
                  onChanged: (v) => setState(() => v == true ? _sel.add(x.id) : _sel.remove(x.id)),
                  controlAffinity: ListTileControlAffinity.leading,
                  secondary: IconBadge(noteIcon(x.kind), color: noteColor(x.kind)),
                  title: Text(x.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text([x.subject, x.topicLabel, x.author].where((s) => s.isNotEmpty).toSet().join(' · '), maxLines: 1),
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: NColors.buttonBg(dark),
                foregroundColor: NColors.onGreen,
              ),
              onPressed: _sel.isEmpty
                  ? null
                  : () => Navigator.pop(context, [for (final n in widget.notes) if (_sel.contains(n.id)) n.id]),
              icon: const Icon(Icons.check_rounded),
              label: Text(_sel.isEmpty ? tr('Not seçin') : tr('{0} notla devam et', [_sel.length])),
            ),
          ),
        ]),
      ),
    );
  }
}
