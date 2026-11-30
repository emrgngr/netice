import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import 'bank_widgets.dart';
import '../theme.dart';
import '../widgets.dart';

/// Klasör renkleri (sırayla).
const folderColors = <Color>[
  Color(0xFF2563EB),
  Color(0xFF10B981),
  Color(0xFFF2B33D),
  Color(0xFFE8613C),
  Color(0xFF7C5CE0),
  Color(0xFF0E7490),
  Color(0xFFDB2777),
  Color(0xFF65A30D),
];

Color folderColor(BankFolder f) => folderColors[f.color % folderColors.length];

/// Klasör süzgecinin değeri: null tümü, [unfiled] klasörsüzler, diğerleri
/// klasör kimliği.
const unfiled = '';

/// Belge türünün simgesi ve rengi.
IconData originIcon(NoteOrigin o) => switch (o) {
      NoteOrigin.written => Icons.edit_note_rounded,
      NoteOrigin.pdf => Icons.picture_as_pdf_rounded,
      NoteOrigin.word => Icons.description_rounded,
      NoteOrigin.excel => Icons.table_chart_rounded,
      NoteOrigin.photo => Icons.photo_rounded,
    };

Color originColor(NoteOrigin o) => switch (o) {
      NoteOrigin.written => NColors.emerald,
      NoteOrigin.pdf => const Color(0xFFDC2626),
      NoteOrigin.word => const Color(0xFF2563EB),
      NoteOrigin.excel => const Color(0xFF16A34A),
      NoteOrigin.photo => NColors.coral,
    };

/// Klasör adı sorar (yeni ya da yeniden adlandırma).
Future<String?> askFolderName(BuildContext context, {String initial = '', bool rename = false}) async {
  final c = TextEditingController(text: initial);
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.create_new_folder_outlined, size: 34),
      title: Text(rename ? tr('Klasörün adını değiştir') : tr('Yeni klasör')),
      content: TextField(
        controller: c,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: tr('Klasör adı'), hintText: tr('ör. 1. Hafta · Kuvvet ve Hareket')),
        onSubmitted: (v) => Navigator.pop(ctx, v),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(rename ? tr('Kaydet') : tr('Oluştur'))),
      ],
    ),
  );
  c.dispose();
  final n = r?.trim() ?? '';
  return n.isEmpty ? null : n;
}

/// Yeni klasör açar; açılanı döndürür.
Future<BankFolder?> createFolder(BuildContext context, FolderKind kind) async {
  final name = await askFolderName(context);
  if (name == null) return null;
  return bank.addFolder(name, kind);
}

/// Klasörü silme sorusu: içindekiler kalsın mı, silinsin mi?
Future<void> confirmDeleteFolder(BuildContext context, BankFolder f) async {
  final n = bank.countIn(f);
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.folder_delete_outlined, color: NColors.coral, size: 34),
      title: Text(tr('"{0}" klasörü silinsin mi?', [f.name])),
      content: Text(n == 0
          ? tr('Klasör boş.')
          : f.kind == FolderKind.notes
              ? tr('Klasörde {0} not var. Yalnız klasörü silerseniz notlar kütüphanede klasörsüz olarak kalır.', [n])
              : tr('Klasörde {0} soru var. Yalnız klasörü silerseniz sorular kütüphanede klasörsüz olarak kalır.', [n])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
        if (n > 0)
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'all'),
            child: Text(tr('İçindekilerle sil'), style: const TextStyle(color: NColors.coral)),
          ),
        FilledButton(onPressed: () => Navigator.pop(ctx, 'folder'), child: Text(n == 0 ? tr('Sil') : tr('Yalnız klasörü sil'))),
      ],
    ),
  );
  if (r == null) return;
  bank.deleteFolder(f.id, withItems: r == 'all');
  if (bank.openNoteFolder == f.id) bank.openNoteFolder = null;
  if (bank.openQuestionFolder == f.id) bank.openQuestionFolder = null;
}

/// Seçilenleri klasöre taşıma penceresi. Taşındıysa true.
Future<bool> moveToFolder(BuildContext context, FolderKind kind, Set<String> ids) async {
  if (ids.isEmpty) return false;
  final current = {
    for (final id in ids)
      kind == FolderKind.notes ? bank.noteById(id)?.folderId : bank.questionById(id)?.folderId,
  };
  final r = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final t = Theme.of(ctx);
      final list = bank.foldersOf(kind);
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
          child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(12, 0, 12, 12), children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Text(
                kind == FolderKind.notes ? tr('{0} notu klasöre taşı', [ids.length]) : tr('{0} soruyu klasöre taşı', [ids.length]),
                style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.create_new_folder_outlined)),
              title: Text(tr('Yeni klasör oluştur'), style: const TextStyle(fontWeight: FontWeight.w700)),
              onTap: () => Navigator.pop(ctx, '+'),
            ),
            for (final f in list)
              ListTile(
                leading: Icon(Icons.folder_rounded, color: folderColor(f), size: 30),
                title: Text(f.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(kind == FolderKind.notes ? tr('{0} not', [bank.countIn(f)]) : tr('{0} soru', [bank.countIn(f)])),
                trailing: current.length == 1 && current.first == f.id ? const Icon(Icons.check_rounded, color: NColors.emerald) : null,
                onTap: () => Navigator.pop(ctx, f.id),
              ),
            if (current.any((c) => c != null)) ...[
              const Divider(),
              ListTile(
                leading: const Icon(Icons.folder_off_outlined),
                title: Text(tr('Klasörden çıkar')),
                subtitle: Text(tr('Kütüphanede kalır, yalnız klasörsüz olur')),
                onTap: () => Navigator.pop(ctx, unfiled),
              ),
            ],
          ]),
        ),
      );
    },
  );
  if (r == null || !context.mounted) return false;
  String? target = r;
  if (r == '+') {
    final f = await createFolder(context, kind);
    if (f == null) return false;
    target = f.id;
  }
  final folderId = target == unfiled ? null : target;
  kind == FolderKind.notes ? bank.moveNotes(ids, folderId) : bank.moveQuestions(ids, folderId);
  if (context.mounted) {
    final f = bank.folderById(folderId);
    toast(context, f == null ? tr('Klasörden çıkarıldı.') : tr('"{0}" klasörüne taşındı.', [f.name]));
  }
  return true;
}

/// Sekmenin üstündeki klasör şeridi: Tümü, klasörler, Klasörsüz, + Yeni.
class FolderStrip extends StatelessWidget {
  final FolderKind kind;
  final String? selected;
  final ValueChanged<String?> onSelected;
  const FolderStrip({super.key, required this.kind, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final list = bank.foldersOf(kind);
    final total = kind == FolderKind.notes ? bank.notes.length : bank.questions.length;
    final loose = kind == FolderKind.notes
        ? bank.notes.where((n) => bank.folderById(n.folderId) == null).length
        : bank.questions.where((q) => bank.folderById(q.folderId) == null).length;
    final open = list.where((f) => f.id == selected).firstOrNull;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SizedBox(
        height: 64,
        child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.fromLTRB(16, 8, 16, 4), children: [
          _FolderTile(
            icon: Icons.all_inbox_rounded,
            color: NColors.gray,
            name: tr('Tümü'),
            count: total,
            selected: selected == null,
            onTap: () => onSelected(null),
          ),
          for (final f in list)
            _FolderTile(
              icon: Icons.folder_rounded,
              color: folderColor(f),
              name: f.name,
              count: bank.countIn(f),
              selected: selected == f.id,
              onTap: () => onSelected(f.id),
              menu: (v) async {
                if (v == 'rename') {
                  final n = await askFolderName(context, initial: f.name, rename: true);
                  if (n != null) bank.renameFolder(f.id, n);
                } else if (v == 'delete') {
                  await confirmDeleteFolder(context, f);
                  if (selected == f.id) onSelected(null);
                }
              },
            ),
          if (list.isNotEmpty && loose > 0)
            _FolderTile(
              icon: Icons.folder_off_outlined,
              color: NColors.gray,
              name: tr('Klasörsüz'),
              count: loose,
              selected: selected == unfiled,
              onTap: () => onSelected(unfiled),
            ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: () async {
                final f = await createFolder(context, kind);
                if (f != null) onSelected(f.id);
              },
              icon: const Icon(Icons.create_new_folder_outlined),
              label: Text(tr('Yeni klasör')),
            ),
          ),
        ]),
      ),
      if (open != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 2, 12, 0),
          child: Row(children: [
            Icon(Icons.folder_open_rounded, size: 18, color: folderColor(open)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                tr('"{0}" klasörü açık. Eklediğiniz yeni içerik bu klasöre girer.', [open.name]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.7)),
              ),
            ),
            TextButton(
              onPressed: () async {
                final n = await askFolderName(context, initial: open.name, rename: true);
                if (n != null) bank.renameFolder(open.id, n);
              },
              child: Text(tr('Adını değiştir')),
            ),
            TextButton(
              onPressed: () async {
                await confirmDeleteFolder(context, open);
                if (bank.folderById(open.id) == null) onSelected(null);
              },
              child: Text(tr('Klasörü sil'), style: const TextStyle(color: NColors.coral)),
            ),
          ]),
        ),
    ]);
  }
}

class _FolderTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String name;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final ValueChanged<String>? menu;
  const _FolderTile({
    required this.icon,
    required this.color,
    required this.name,
    required this.count,
    required this.selected,
    required this.onTap,
    this.menu,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final on = t.colorScheme.onSurface;
    Future<void> showMenuAt(Offset pos) async {
      final v = await showMenu<String>(
        context: context,
        position: RelativeRect.fromLTRB(pos.dx, pos.dy, pos.dx, pos.dy),
        items: [
          PopupMenuItem(value: 'rename', child: ListTile(leading: const Icon(Icons.drive_file_rename_outline), title: Text(tr('Adını değiştir')))),
          PopupMenuItem(
            value: 'delete',
            child: ListTile(leading: const Icon(Icons.folder_delete_outlined, color: NColors.coral), title: Text(tr('Klasörü sil'))),
          ),
        ],
      );
      if (v != null) menu?.call(v);
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Material(
        color: selected ? color.withValues(alpha: 0.16) : t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: selected ? color : Colors.transparent, width: 1.6),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: menu == null
              ? null
              : () {
                  final box = context.findRenderObject() as RenderBox?;
                  showMenuAt(box == null ? Offset.zero : box.localToGlobal(box.size.bottomLeft(Offset.zero)));
                },
          onSecondaryTapUp: menu == null ? null : (d) => showMenuAt(d.globalPosition),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 180),
                child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, color: on)),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(color: on.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
                child: Text('$count', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.75))),
              ),
              if (menu != null)
                SizedBox(
                  width: 28,
                  child: PopupMenuButton<String>(
                    tooltip: tr('Klasör seçenekleri'),
                    padding: EdgeInsets.zero,
                    iconSize: 18,
                    icon: Icon(Icons.more_vert_rounded, size: 18, color: on.withValues(alpha: 0.6)),
                    onSelected: menu,
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'rename', child: ListTile(leading: const Icon(Icons.drive_file_rename_outline), title: Text(tr('Adını değiştir')))),
                      PopupMenuItem(
                        value: 'delete',
                        child: ListTile(leading: const Icon(Icons.folder_delete_outlined, color: NColors.coral), title: Text(tr('Klasörü sil'))),
                      ),
                    ],
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Klasör süzgecine uyuyor mu?
bool inFolder(String? itemFolder, String? selected) {
  if (selected == null) return true;
  final real = bank.folderById(itemFolder) != null ? itemFolder : null;
  return selected == unfiled ? real == null : real == selected;
}
