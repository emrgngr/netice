import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../pro_screen.dart';
import '../widgets.dart';
import 'bank_widgets.dart';
import 'folders.dart';
import 'note_screens.dart';
import '../sheet.dart';

/// Kitapçık hazırlarken ders notlarıyla ne yapılacağı.
enum NoteSourceAction {
  /// Notların konularındaki bankadaki soruları kitapçığa ekle.
  addQuestions,

  /// Notların ders ve konularından otomatik seç (zorluk oranıyla).
  autoPick,

  /// Seçilen nottan yapay zekâyla soru üret.
  generate,

  /// Notları kitapçığın sonuna konu notu olarak ekle.
  appendix,
}

class NoteSourceResult {
  final NoteSourceAction action;
  final List<BankNote> notes;
  const NoteSourceResult(this.action, this.notes);

  Set<String> get subjects => {for (final n in notes) if (n.subject.trim().isNotEmpty) n.subject.trim()};
  Set<String> get topics => {for (final n in notes) if (n.topic.trim().isNotEmpty) n.topic.trim()};
}

/// Kütüphane > Notlar'daki ders notlarını listeleyip seçtirir: ders ve
/// konuya göre gruplu, aranabilir; altta seçilen notlarla yapılacak işler.
class NoteSourceSheet extends StatefulWidget {
  final List<String> appendedNoteIds;
  const NoteSourceSheet({super.key, this.appendedNoteIds = const []});

  static Future<NoteSourceResult?> show(BuildContext context, {List<String> appendedNoteIds = const []}) =>
      showSheet<NoteSourceResult>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => NoteSourceSheet(appendedNoteIds: appendedNoteIds),
      );

  @override
  State<NoteSourceSheet> createState() => _NoteSourceSheetState();
}

class _NoteSourceSheetState extends State<NoteSourceSheet> {
  final Set<String> _sel = {};
  String _q = '';

  /// Klasör süzgeci: null tümü, [unfiled] klasörsüzler.
  String? _folder;

  bool _match(BankNote n) {
    final q = _q.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [n.displayTitle, n.subject, n.topic, n.outcome, n.grade, ...n.tags, n.body].any((s) => s.toLowerCase().contains(q));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final folders = bank.foldersOf(FolderKind.notes);
    // Klasör sırası kütüphanedeki gibi (ada göre), klasörsüzler en sonda.
    final folderOrder = {for (final (i, f) in folders.indexed) f.id: i};
    int fIndex(BankNote n) => folderOrder[bank.folderById(n.folderId)?.id] ?? folders.length;
    final list = bank.notes.where((n) => !n.archived && _match(n) && inFolder(n.folderId, _folder)).toList()
      ..sort((a, b) {
        final f = fIndex(a).compareTo(fIndex(b));
        if (f != 0) return f;
        final s = a.subject.toLowerCase().compareTo(b.subject.toLowerCase());
        if (s != 0) return s;
        final k = a.topicLabel.toLowerCase().compareTo(b.topicLabel.toLowerCase());
        return k != 0 ? k : a.displayTitle.toLowerCase().compareTo(b.displayTitle.toLowerCase());
      });
    final groups = <String, List<BankNote>>{};
    for (final n in list) {
      final subject = n.subject.trim().isEmpty ? tr('Dersi belirtilmemiş') : n.subject.trim();
      // Klasör varsa önce klasör, sonra ders: "1. Hafta › Fizik".
      final folder = folders.isEmpty ? null : (bank.folderById(n.folderId)?.name ?? tr('Klasörsüz'));
      groups.putIfAbsent(folder == null ? subject : '$folder › $subject', () => []).add(n);
    }
    final chosen = [for (final n in bank.notes) if (_sel.contains(n.id)) n];
    final matched = chosen.isEmpty ? const <BankQuestion>[] : bank.questionsForNotes(chosen);
    final ready = matched.where((q) => q.complete).length;
    NoteSourceResult res(NoteSourceAction a) => NoteSourceResult(a, chosen);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, scroll) => SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Ders notlarından'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(
                tr('Kütüphane > Notlar bölümüne eklediğiniz notları seçin. Konularındaki soruları ekleyebilir, nottan yeni soru üretebilir ya da notu kitapçığın sonuna koyabilirsiniz.'),
                style: t.textTheme.bodySmall?.copyWith(color: muted),
              ),
              const SizedBox(height: 10),
              TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(isDense: true, hintText: tr('Not, ders, konu ara'), prefixIcon: const Icon(Icons.search_rounded)),
              ),
              if (folders.isNotEmpty) ...[
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (final (id, label, color) in [
                      (null, tr('Tümü'), null),
                      for (final f in folders) (f.id, bank.folderLabel(f), folderColor(f)),
                      (unfiled, tr('Klasörsüz'), null),
                    ])
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          avatar: color == null ? null : Icon(Icons.folder_rounded, size: 18, color: _folder == id ? null : color),
                          label: Text(label),
                          selected: _folder == id,
                          onSelected: (_) => setState(() => _folder = id),
                        ),
                      ),
                  ]),
                ),
              ],
            ]),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text(tr('Bu aramaya uyan not yok.'), style: TextStyle(color: muted)))
                : ListView(controller: scroll, padding: const EdgeInsets.fromLTRB(12, 6, 12, 8), children: [
                    for (final g in groups.entries) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 12, 8, 4),
                        child: Row(children: [
                          Expanded(
                            child: Text('${g.key} · ${g.value.length}',
                                style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                          ),
                          TextButton(
                            onPressed: () => setState(() {
                              final ids = g.value.map((n) => n.id);
                              if (ids.every(_sel.contains)) {
                                _sel.removeAll(ids);
                              } else {
                                _sel.addAll(ids);
                              }
                            }),
                            child: Text(g.value.every((n) => _sel.contains(n.id)) ? tr('Bırak') : tr('Tümünü seç')),
                          ),
                        ]),
                      ),
                      for (final n in g.value)
                        Card(
                          margin: const EdgeInsets.only(bottom: 6),
                          child: CheckboxListTile(
                            value: _sel.contains(n.id),
                            onChanged: (v) => setState(() => v == true ? _sel.add(n.id) : _sel.remove(n.id)),
                            secondary: IconBadge(noteIcon(n.kind), color: noteColor(n.kind)),
                            title: Text(n.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                            subtitle: Text(
                              [
                                n.topicLabel != n.displayTitle ? n.topicLabel : '',
                                n.grade,
                                n.kind.label,
                                if (widget.appendedNoteIds.contains(n.id)) tr('kitapçıkta'),
                              ].where((s) => s.trim().isNotEmpty).join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                    ],
                  ]),
          ),
          if (chosen.isNotEmpty)
            Container(
              decoration: BoxDecoration(border: Border(top: BorderSide(color: t.dividerColor))),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(
                  tr('{0} not seçili · konularında bankada {1} soru var', [chosen.length, ready]),
                  style: t.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  FilledButton.icon(
                    onPressed: ready == 0 ? null : () => Navigator.pop(context, res(NoteSourceAction.addQuestions)),
                    icon: const Icon(Icons.playlist_add_rounded),
                    label: Text(tr('{0} soruyu ekle', [ready])),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: ready == 0 ? null : () => Navigator.pop(context, res(NoteSourceAction.autoPick)),
                    icon: const Icon(Icons.tune_rounded),
                    label: Text(tr('Oranla seç')),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: chosen.length == 1 ? () => Navigator.pop(context, res(NoteSourceAction.generate)) : null,
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: Text(chosen.length == 1 ? tr('Nottan soru üret') : tr('Soru üretmek için tek not seçin')),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context, res(NoteSourceAction.appendix)),
                    icon: const Icon(Icons.post_add_rounded),
                    label: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(tr('Kitapçığın sonuna ekle')),
                      const SizedBox(width: 6),
                      const ProBadge(),
                    ]),
                  ),
                ]),
              ]),
            ),
        ]),
      ),
    );
  }
}

/// Seçili soru sayısının çok altında kalan durumlar için kısa açıklama.
String noteSourceHint(int added, int skipped) => skipped == 0
    ? tr('{0} soru kitapçığa eklendi.', [added])
    : tr('{0} soru eklendi, {1} soru zaten kitapçıktaydı.', [added, skipped]);
