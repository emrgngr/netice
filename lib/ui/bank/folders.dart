import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import 'bank_widgets.dart';
import '../theme.dart';
import '../widgets.dart';
import '../sheet.dart';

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

/// Klasör şeridindeki "Arşiv" seçimi (yalnız notlar).
const archiveKey = '#arsiv';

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
Future<String?> askFolderName(BuildContext context, {String initial = '', bool rename = false, BankFolder? parent}) async {
  final c = TextEditingController(text: initial);
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.create_new_folder_outlined, size: 34),
      title: Text(rename
          ? tr('Klasörün adını değiştir')
          : parent != null
              ? tr('"{0}" içinde yeni alt klasör', [parent.name])
              : tr('Yeni klasör')),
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
/// [parentId] verilirse o klasörün içinde alt klasör açılır.
Future<BankFolder?> createFolder(BuildContext context, FolderKind kind, {String? parentId}) async {
  final name = await askFolderName(context, parent: bank.folderById(parentId));
  if (name == null) return null;
  return bank.addFolder(name, kind, parentId: parentId);
}

/// Klasörü başka bir klasörün altına ya da en üste taşıma penceresi.
Future<void> moveFolderTo(BuildContext context, BankFolder f) async {
  final blocked = bank.folderTree(f.id);
  final r = await showSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final t = Theme.of(ctx);
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
          child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(12, 0, 12, 12), children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Text(tr('"{0}" klasörünü taşı', [f.name]), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            ),
            ListTile(
              leading: const Icon(Icons.vertical_align_top_rounded),
              title: Text(tr('En üste (ana klasör yap)')),
              trailing: f.parentId == null ? const Icon(Icons.check_rounded, color: NColors.emerald) : null,
              onTap: () => Navigator.pop(ctx, unfiled),
            ),
            for (final x in bank.foldersOf(f.kind))
              if (!blocked.contains(x.id))
                ListTile(
                  contentPadding: EdgeInsetsDirectional.only(start: 16 + 22.0 * bank.folderDepth(x), end: 16),
                  leading: Icon(Icons.folder_rounded, color: folderColor(x)),
                  title: Text(x.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  trailing: f.parentId == x.id ? const Icon(Icons.check_rounded, color: NColors.emerald) : null,
                  onTap: () => Navigator.pop(ctx, x.id),
                ),
          ]),
        ),
      );
    },
  );
  if (r == null) return;
  bank.moveFolder(f.id, r == unfiled ? null : r);
  if (context.mounted) {
    final p = bank.folderById(r);
    toast(context, p == null ? tr('"{0}" ana klasör oldu.', [f.name]) : tr('"{0}" klasörü "{1}" içine taşındı.', [f.name, p.name]));
  }
}

/// Klasördeki (alt klasörleri dahil) bütün notları arşive kaldırır.
void archiveFolder(BuildContext context, BankFolder f) {
  final tree = bank.folderTree(f.id);
  final ids = [for (final n in bank.notes) if (!n.archived && tree.contains(n.folderId)) n.id];
  if (ids.isEmpty) return toast(context, tr('Klasörde arşivlenecek not yok.'));
  bank.archiveNotes(ids);
  final m = ScaffoldMessenger.of(context);
  m
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      content: Text(tr('{0} not arşive kaldırıldı.', [ids.length])),
      persist: false,
      action: SnackBarAction(label: tr('Geri al'), onPressed: () => bank.archiveNotes(ids, archived: false)),
    ));
}

/// Notları arşive kaldırır / arşivden çıkarır ve geri alma seçeneği gösterir.
void archiveNotesWithUndo(BuildContext context, Iterable<String> ids, {bool archived = true}) {
  final list = ids.toList();
  if (list.isEmpty) return;
  bank.archiveNotes(list, archived: archived);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      content: Text(archived ? tr('{0} not arşive kaldırıldı.', [list.length]) : tr('{0} not arşivden çıkarıldı.', [list.length])),
      persist: false,
      action: SnackBarAction(label: tr('Geri al'), onPressed: () => bank.archiveNotes(list, archived: !archived)),
    ));
}

/// Klasörü silme sorusu: içindekiler kalsın mı, silinsin mi?
Future<void> confirmDeleteFolder(BuildContext context, BankFolder f) async {
  final n = bank.countIn(f);
  final subs = bank.folderTree(f.id).length - 1;
  final r = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.folder_delete_outlined, color: NColors.coral, size: 34),
      title: Text(tr('"{0}" klasörü silinsin mi?', [f.name])),
      content: Text([
        if (subs > 0) tr('İçindeki {0} alt klasör de silinir.', [subs]),
        n == 0
            ? tr('Klasör boş.')
            : f.kind == FolderKind.notes
                ? tr('Klasörde {0} not var. Yalnız klasörü silerseniz notlar kütüphanede klasörsüz olarak kalır.', [n])
                : tr('Klasörde {0} soru var. Yalnız klasörü silerseniz sorular kütüphanede klasörsüz olarak kalır.', [n]),
      ].join('\n\n')),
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
  final parent = bank.folderById(f.parentId)?.id;
  final tree = bank.folderTree(f.id);
  bank.deleteFolder(f.id, withItems: r == 'all');
  if (tree.contains(bank.openNoteFolder)) bank.openNoteFolder = parent;
  if (tree.contains(bank.openQuestionFolder)) bank.openQuestionFolder = parent;
}

/// Seçilenleri klasöre taşıma penceresi. Taşındıysa true.
Future<bool> moveToFolder(BuildContext context, FolderKind kind, Set<String> ids) async {
  if (ids.isEmpty) return false;
  final current = {
    for (final id in ids)
      kind == FolderKind.notes ? bank.noteById(id)?.folderId : bank.questionById(id)?.folderId,
  };
  final r = await showSheet<String>(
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
                contentPadding: EdgeInsetsDirectional.only(start: 16 + 22.0 * bank.folderDepth(f), end: 16),
                leading: Icon(bank.folderDepth(f) == 0 ? Icons.folder_rounded : Icons.subdirectory_arrow_right_rounded, color: folderColor(f), size: 30),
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

/// Sekmenin üstündeki klasör şeridi: Tümü, ana klasörler, Klasörsüz, Arşiv,
/// + Yeni. Bir klasör açıkken yolu ("Ders › Ünite") ve alt klasörleri de
/// gösterilir; böylece içerik iç içe kategorilere ayrılabilir.
class FolderStrip extends StatelessWidget {
  final FolderKind kind;
  final String? selected;
  final ValueChanged<String?> onSelected;
  const FolderStrip({super.key, required this.kind, required this.selected, required this.onSelected});

  Future<void> _menu(BuildContext context, BankFolder f, String v) async {
    switch (v) {
      case 'rename':
        final n = await askFolderName(context, initial: f.name, rename: true);
        if (n != null) bank.renameFolder(f.id, n);
      case 'sub':
        final c = await createFolder(context, kind, parentId: f.id);
        if (c != null) onSelected(c.id);
      case 'move':
        await moveFolderTo(context, f);
      case 'archive':
        archiveFolder(context, f);
      case 'delete':
        final tree = bank.folderTree(f.id);
        await confirmDeleteFolder(context, f);
        if (bank.folderById(f.id) == null && tree.contains(selected)) onSelected(bank.folderById(f.parentId)?.id);
    }
  }

  Widget _tile(BuildContext context, BankFolder f, {bool sub = false}) => _FolderTile(
        icon: sub ? Icons.subdirectory_arrow_right_rounded : Icons.folder_rounded,
        color: folderColor(f),
        name: f.name,
        count: bank.countIn(f),
        selected: selected == f.id || (!sub && bank.folderPath(selected).any((x) => x.id == f.id)),
        onTap: () => onSelected(f.id),
        menu: (v) => _menu(context, f, v),
        notes: kind == FolderKind.notes,
      );

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final top = bank.childFolders(kind, null);
    final notes = kind == FolderKind.notes;
    final total = notes ? bank.notes.where((n) => !n.archived).length : bank.questions.length;
    final loose = notes
        ? bank.notes.where((n) => !n.archived && bank.folderById(n.folderId) == null).length
        : bank.questions.where((q) => bank.folderById(q.folderId) == null).length;
    final archived = notes ? bank.archivedCount : 0;
    final open = bank.folderById(selected);
    final path = bank.folderPath(selected);
    // Alt klasör şeridi: açık klasörün alt klasörleri; alt klasörü yoksa
    // kardeşleri (ör. 1. Hafta açıkken 2. ve 3. Hafta), böylece aynı düzeyde
    // klasörler arasında tek dokunuşla geçilir.
    final kids = open == null ? const <BankFolder>[] : bank.childFolders(kind, open.id);
    final level = open == null || kids.isNotEmpty || bank.folderById(open.parentId) == null ? open : bank.folderById(open.parentId);
    final subs = level == null ? const <BankFolder>[] : (identical(level, open) ? kids : bank.childFolders(kind, level.id));
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.7);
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
          for (final f in top) _tile(context, f),
          if (top.isNotEmpty && loose > 0)
            _FolderTile(
              icon: Icons.folder_off_outlined,
              color: NColors.gray,
              name: tr('Klasörsüz'),
              count: loose,
              selected: selected == unfiled,
              onTap: () => onSelected(unfiled),
            ),
          if (archived > 0 || selected == archiveKey)
            _FolderTile(
              icon: Icons.inventory_2_outlined,
              color: const Color(0xFF8B5CF6),
              name: tr('Arşiv'),
              count: archived,
              selected: selected == archiveKey,
              onTap: () => onSelected(archiveKey),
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
      if (open != null) ...[
        // Yol: Tümü › Ders › Ünite (dokununca o düzeye çıkılır).
        SizedBox(
          height: 34,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14), children: [
            TextButton.icon(
              style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 6)),
              onPressed: () => onSelected(null),
              icon: const Icon(Icons.home_outlined, size: 18),
              label: Text(tr('Tümü')),
            ),
            for (final f in path) ...[
              Icon(Icons.chevron_right_rounded, size: 18, color: muted),
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  foregroundColor: f.id == open.id ? folderColor(f) : muted,
                ),
                onPressed: () => onSelected(f.id),
                child: Text(f.name, style: TextStyle(fontWeight: f.id == open.id ? FontWeight.w800 : FontWeight.w600)),
              ),
            ],
          ]),
        ),
        // Alt klasörler.
        SizedBox(
          height: 56,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.fromLTRB(16, 4, 16, 4), children: [
            for (final f in subs) _tile(context, f, sub: true),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                onPressed: () => _menu(context, open, 'sub'),
                icon: const Icon(Icons.create_new_folder_outlined, size: 20),
                label: Text(tr('Alt klasör ekle')),
              ),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 8, 0),
          child: Row(children: [
            Icon(Icons.folder_open_rounded, size: 18, color: folderColor(open)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                tr('"{0}" klasörü açık. Eklediğiniz yeni içerik bu klasöre girer.', [open.name]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: t.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
            PopupMenuButton<String>(
              tooltip: tr('Klasör seçenekleri'),
              icon: const Icon(Icons.more_horiz_rounded),
              onSelected: (v) => _menu(context, open, v),
              itemBuilder: (_) => folderMenuItems(notes: notes),
            ),
          ]),
        ),
      ],
      if (selected == archiveKey)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 2, 16, 0),
          child: Row(children: [
            const Icon(Icons.inventory_2_outlined, size: 18, color: Color(0xFF8B5CF6)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                tr('Arşivdeki notlar listelerde görünmez ama silinmez. Bir notu geri almak için menüsünden "Arşivden çıkar"ı seçin.'),
                style: t.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
          ]),
        ),
    ]);
  }
}

/// Klasör menüsü: adını değiştir, alt klasör, taşı, arşivle (notlar), sil.
List<PopupMenuEntry<String>> folderMenuItems({required bool notes}) => [
      PopupMenuItem(value: 'rename', child: ListTile(leading: const Icon(Icons.drive_file_rename_outline), title: Text(tr('Adını değiştir')))),
      PopupMenuItem(value: 'sub', child: ListTile(leading: const Icon(Icons.create_new_folder_outlined), title: Text(tr('Alt klasör ekle')))),
      PopupMenuItem(value: 'move', child: ListTile(leading: const Icon(Icons.drive_file_move_outline), title: Text(tr('Başka klasöre taşı')))),
      if (notes)
        PopupMenuItem(value: 'archive', child: ListTile(leading: const Icon(Icons.inventory_2_outlined), title: Text(tr('Notlarını arşive kaldır')))),
      PopupMenuItem(
        value: 'delete',
        child: ListTile(leading: const Icon(Icons.folder_delete_outlined, color: NColors.coral), title: Text(tr('Klasörü sil'))),
      ),
    ];

class _FolderTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String name;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final ValueChanged<String>? menu;
  final bool notes;
  const _FolderTile({
    required this.icon,
    required this.color,
    required this.name,
    required this.count,
    required this.selected,
    required this.onTap,
    this.menu,
    this.notes = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final on = t.colorScheme.onSurface;
    Future<void> showMenuAt(Offset pos) async {
      final v = await showMenu<String>(
        context: context,
        position: RelativeRect.fromLTRB(pos.dx, pos.dy, pos.dx, pos.dy),
        items: folderMenuItems(notes: notes),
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
                    itemBuilder: (_) => folderMenuItems(notes: notes),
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
  if (selected == archiveKey) return true;
  final real = bank.folderById(itemFolder) != null ? itemFolder : null;
  if (selected == unfiled) return real == null;
  return real != null && bank.folderTree(selected).contains(real);
}

/// Not, seçili klasör / arşiv görünümünde listelenir mi?
bool noteInView(BankNote n, String? selected) =>
    selected == archiveKey ? n.archived : !n.archived && inFolder(n.folderId, selected);
