import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../theme.dart';
import '../widgets.dart';
import 'ai_note_screen.dart';
import 'ai_questions_screen.dart';
import 'bank_widgets.dart';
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
  late String? _noteId = widget.noteId;

  Future<void> _writeNote() async {
    final id = await AiNoteScreen.open(context, returnNote: true);
    if (id != null && mounted) setState(() => _noteId = id);
  }

  Future<void> _pickNote() async {
    final notes = [...bank.notes.where((n) => !n.archived)]..sort((a, b) => b.updated.compareTo(a.updated));
    if (notes.isEmpty) return toast(context, tr('Kütüphanede henüz not yok.'));
    final n = await showModalBottomSheet<BankNote>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
          child: ListView(shrinkWrap: true, children: [
            for (final x in notes)
              ListTile(
                leading: IconBadge(noteIcon(x.kind), color: noteColor(x.kind)),
                title: Text(x.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text([x.subject, x.topicLabel, x.author].where((s) => s.isNotEmpty).toSet().join(' · '), maxLines: 1),
                onTap: () => Navigator.pop(ctx, x),
              ),
          ]),
        ),
      ),
    );
    if (n != null && mounted) setState(() => _noteId = n.id);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return ListenableBuilder(
      listenable: bank,
      builder: (context, _) {
        final note = bank.noteById(_noteId);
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
                if (note == null)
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
                          label: Text(tr('Kütüphanemden not seç')),
                        ),
                      ]),
                    ),
                  )
                else ...[
                  Card(
                    child: ListTile(
                      leading: IconBadge(noteIcon(note.kind), color: noteColor(note.kind)),
                      title: Text(note.displayTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Text([note.subject, note.grade, if (note.author.isNotEmpty) tr('Hazırlayan: {0}', [note.author])]
                          .where((s) => s.trim().isNotEmpty)
                          .join(' · ')),
                      onTap: () => NoteViewScreen.open(context, note),
                      trailing: TextButton(onPressed: () => setState(() => _noteId = null), child: Text(tr('Değiştir'))),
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
