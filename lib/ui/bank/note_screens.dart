import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../bank/note_outline.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../../reports/notes_pdf.dart';
import '../report_preview_screen.dart';
import '../theme.dart';
import '../widgets.dart';
import 'bank_widgets.dart';
import 'extract_screen.dart';
import '../present/presentation_screens.dart' show DeckSetupScreen;
import 'folders.dart';
import 'image_tools.dart';
import 'note_flow.dart';
import 'note_original.dart';
import 'note_refs_editor.dart';

Color noteColor(NoteKind k) => k == NoteKind.tip ? NColors.amber : NColors.emerald;
IconData noteIcon(NoteKind k) => k == NoteKind.tip ? Icons.bolt_rounded : Icons.menu_book_rounded;

/// Konu özeti / hap bilgi düzenleyici.
class NoteEditorScreen extends StatefulWidget {
  final BankNote note;
  final bool isNew;
  const NoteEditorScreen({super.key, required this.note, this.isNew = true});

  /// [note] verilmezse boş yeni not; bankada varsa düzenleme.
  static Future<void> open(BuildContext context, [BankNote? note, NoteKind kind = NoteKind.summary]) {
    final n = note ?? bank.newNote(kind: kind).copyWith(origin: NoteOrigin.written);
    return Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => NoteEditorScreen(note: n, isNew: bank.noteById(n.id) == null)));
  }

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late BankNote _n = widget.note;
  late final _title = TextEditingController(text: _n.title);
  late final _body = TextEditingController(text: _n.body);
  late final _subject = TextEditingController(text: _n.subject.isEmpty && widget.isNew ? bank.lastSubject : _n.subject);
  late final _grade = TextEditingController(text: _n.grade.isEmpty && widget.isNew ? bank.lastGrade : _n.grade);
  late final _topic = TextEditingController(text: _n.topic.isEmpty && widget.isNew ? bank.lastTopic : _n.topic);
  late final _outcome = TextEditingController(text: _n.outcome);
  late final _tags = TextEditingController(text: _n.tags.join(', '));
  late final _source = TextEditingController(text: _n.source);
  late final _author = TextEditingController(text: _n.author.isEmpty && widget.isNew ? defaultAuthor(context) : _n.author);
  late List<NoteRef> _refs = _n.refs;
  late CitationStyle _cite = _n.citation;
  late bool _dirty = widget.isNew && (_n.body.isNotEmpty || _n.imageIds.isNotEmpty);
  late String? _folder = widget.isNew && _n.folderId == null && bank.folderById(bank.openNoteFolder) != null ? bank.openNoteFolder : _n.folderId;
  late bool _more = _n.outcome.isNotEmpty || _n.tags.isNotEmpty || _n.source.isNotEmpty;

  @override
  void dispose() {
    for (final c in [_title, _body, _subject, _grade, _topic, _outcome, _tags, _source, _author]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Kaydeder; [again] ise aynı ders ve klasörde yeni bir not açar.
  void _save({bool again = false}) {
    final n = _n.copyWith(
      title: _title.text.trim(),
      body: _body.text.trim(),
      subject: _subject.text.trim(),
      grade: _grade.text.trim(),
      topic: _topic.text.trim(),
      outcome: _outcome.text.trim(),
      tags: [for (final t in _tags.text.split(RegExp(r'[,;]'))) if (t.trim().isNotEmpty) t.trim()],
      source: _source.text.trim(),
      author: _author.text.trim(),
      refs: _refs,
      citeStyle: _cite,
      folderId: _folder,
      clearFolder: _folder == null,
    );
    if (n.body.isEmpty && n.imageIds.isEmpty && n.title.isEmpty) return toast(context, tr('Notun metnini yazın ya da görsel ekleyin.'));
    bank.upsertNote(n);
    _dirty = false;
    final f = bank.folderById(n.folderId);
    final msg = widget.isNew
        ? (f != null ? tr('Not "{0}" klasörüne eklendi.', [f.name]) : tr('Not kütüphaneye eklendi.'))
        : tr('Not kaydedildi.');
    final hint = n.topic.isEmpty && n.outcome.isEmpty ? ' ${tr('İpucu: konu yazarsanız not, analizde o konuda zayıf öğrencilere önerilir.')}' : '';
    if (again) {
      final next = bank.newNote(kind: n.kind).copyWith(origin: NoteOrigin.written, folderId: n.folderId);
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => NoteEditorScreen(note: next)));
    } else {
      Navigator.pop(context);
    }
    toast(context, msg + hint);
  }

  Future<void> _addImage() async {
    final b = await pickBankImage(context);
    if (b == null) return;
    final id = await bank.saveImage(b);
    setState(() {
      _n = _n.copyWith(imageIds: [..._n.imageIds, id]);
      _dirty = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = noteColor(_n.kind);
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (popped, _) async {
        if (popped) return;
        final r = await showDialog<String>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(tr('Değişiklikler kaydedilsin mi?')),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, 'discard'), child: Text(tr('Kaydetme'))),
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: () => Navigator.pop(ctx, 'save'), child: Text(tr('Kaydet'))),
            ],
          ),
        );
        if (!context.mounted) return;
        if (r == 'save') _save();
        if (r == 'discard') {
          _dirty = false;
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.isNew ? tr('Yeni not') : tr('Notu düzenle')),
          actions: [
            Padding(padding: const EdgeInsets.only(right: 10), child: FilledButton(onPressed: _save, child: Text(tr('Kaydet')))),
          ],
        ),
        bottomNavigationBar: widget.isNew
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                  child: Row(children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _save(again: true),
                        icon: const Icon(Icons.playlist_add_rounded),
                        label: Text(tr('Kaydet, yenisini yaz'), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.check_rounded), label: Text(tr('Kaydet'))),
                    ),
                  ]),
                ),
              )
            : null,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: ListView(padding: const EdgeInsets.fromLTRB(14, 8, 14, 32), children: [
                SegmentedButton<NoteKind>(
                  segments: [
                    for (final k in NoteKind.values) ButtonSegment(value: k, label: Text(k.label), icon: Icon(noteIcon(k))),
                  ],
                  selected: {_n.kind},
                  onSelectionChanged: (s) => setState(() {
                    _n = _n.copyWith(kind: s.first);
                    _dirty = true;
                  }),
                ),
                const SizedBox(height: 6),
                Text(
                  _n.kind == NoteKind.tip
                      ? tr('Hap bilgi: kısa, akılda kalıcı kural ya da formül. Karnelerde ve zayıf konu önerilerinde önce bunlar çıkar.')
                      : tr('Konu özeti: konunun ders notu ya da özeti. Çalışma föylerine eklenir.'),
                  style: TextStyle(fontSize: 12.5, color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
                ),
                // 1) Yeri: klasör, ders, sınıf, konu.
                SectionTitle(tr('Hangi konuya ait?')),
                _FolderPicker(
                  value: _folder,
                  onChanged: (v) => setState(() {
                    _folder = v;
                    _dirty = true;
                  }),
                ),
                const SizedBox(height: 10),
                LayoutBuilder(builder: (context, box) {
                  final a = SuggestField(
                      controller: _subject, label: tr('Ders'), icon: Icons.menu_book_outlined, options: () => bank.subjects, onChanged: (_) => _dirty = true);
                  final b = SuggestField(
                      controller: _grade, label: tr('Sınıf / düzey'), icon: Icons.stairs_outlined, options: () => bank.grades, onChanged: (_) => _dirty = true);
                  return box.maxWidth >= 560
                      ? Row(children: [Expanded(child: a), const SizedBox(width: 10), Expanded(child: b)])
                      : Column(children: [a, const SizedBox(height: 10), b]);
                }),
                const SizedBox(height: 10),
                SuggestField(
                    controller: _topic,
                    label: tr('Konu / ünite'),
                    icon: Icons.topic_outlined,
                    options: () => bank.topicsOf(_subject.text.trim()),
                    onChanged: (_) => _dirty = true),
                // 2) İçerik.
                SectionTitle(tr('Not içeriği')),
                TextField(
                  controller: _title,
                  onChanged: (_) => _dirty = true,
                  textCapitalization: TextCapitalization.sentences,
                  style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  decoration: InputDecoration(labelText: tr('Başlık'), prefixIcon: Icon(noteIcon(_n.kind), color: c)),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _author,
                  onChanged: (_) => _dirty = true,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: tr('Hazırlayan'),
                    helperMaxLines: 3,
                    helperText: tr('Adınız PDF\'te kapakta ve "© yıl Ad Soyad" satırında yazar.'),
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _body,
                  onChanged: (_) => _dirty = true,
                  minLines: 8,
                  // Uzun metin kutunun içinde kayar; tüm sayfa her tuşta
                  // yeniden dizilmez.
                  maxLines: 22,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    alignLabelWithHint: true,
                    labelText: tr('Metin'),
                    hintText: tr('Konu özetini, kuralı ya da formülü yazın…'),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(spacing: 10, runSpacing: 10, children: [
                  for (final id in _n.imageIds)
                    Stack(children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: t.colorScheme.outlineVariant),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: BankImage(id, height: 120, width: 160),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: IconButton.filledTonal(
                          visualDensity: VisualDensity.compact,
                          tooltip: tr('Kaldır'),
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () => setState(() {
                            _n = _n.copyWith(imageIds: [..._n.imageIds]..remove(id));
                            _dirty = true;
                          }),
                        ),
                      ),
                    ]),
                  OutlinedButton.icon(onPressed: _addImage, icon: const Icon(Icons.add_photo_alternate_outlined), label: Text(tr('Görsel ekle'))),
                ]),
                // Kaynakça ve atıf biçimi.
                const SizedBox(height: 14),
                Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: _refs.isNotEmpty,
                    leading: const Icon(Icons.library_books_outlined),
                    title: Text(_refs.isEmpty ? tr('Kaynakça') : tr('Kaynakça · {0} kaynak', [_refs.length]), style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(tr('APA, MLA, Chicago, IEEE, İSNAD…'), style: TextStyle(fontSize: 12.5, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
                    childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                    children: [
                      RefsEditor(
                        refs: _refs,
                        style: _cite,
                        onChanged: (r, st) => setState(() {
                          _refs = r;
                          _cite = st;
                          _dirty = true;
                        }),
                      ),
                    ],
                  ),
                ),
                // 3) Ek bilgiler (çoğu zaman gerekmez, kapalı durur).
                const SizedBox(height: 14),
                Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: _more,
                    onExpansionChanged: (v) => _more = v,
                    leading: const Icon(Icons.tune_rounded),
                    title: Text(tr('Ek bilgiler (isteğe bağlı)'), style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(tr('Kazanım, etiketler, kaynak'), style: TextStyle(fontSize: 12.5, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
                    childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                    children: [
                      SuggestField(
                          controller: _outcome,
                          label: tr('Kazanım (isteğe bağlı)'),
                          icon: Icons.flag_outlined,
                          options: () => bank.outcomesOf(_subject.text.trim()),
                          onChanged: (_) => _dirty = true),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _tags,
                        onChanged: (_) => _dirty = true,
                        decoration: InputDecoration(labelText: tr('Etiketler'), hintText: tr('virgülle ayırın: deneme, LGS, tekrar'), prefixIcon: const Icon(Icons.tag_rounded)),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _source,
                        onChanged: (_) => _dirty = true,
                        decoration: InputDecoration(labelText: tr('Kaynak (isteğe bağlı)'), prefixIcon: const Icon(Icons.bookmark_border_rounded)),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Düzenleyicide klasör seçimi: klasörler, yeni klasör, klasörsüz.
class _FolderPicker extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;
  const _FolderPicker({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final list = bank.foldersOf(FolderKind.notes);
    final f = bank.folderById(value);
    return Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
      ChoiceChip(
        showCheckmark: false,
        avatar: const Icon(Icons.folder_off_outlined, size: 18),
        label: Text(tr('Klasörsüz')),
        selected: f == null,
        onSelected: (_) => onChanged(null),
      ),
      for (final x in list)
        ChoiceChip(
          showCheckmark: false,
          avatar: Icon(Icons.folder_rounded, size: 18, color: folderColor(x)),
          label: Text(bank.folderLabel(x)),
          selected: x.id == f?.id,
          onSelected: (_) => onChanged(x.id),
        ),
      ActionChip(
        avatar: const Icon(Icons.create_new_folder_outlined, size: 18),
        label: Text(tr('Yeni klasör')),
        onPressed: () async {
          final n = await createFolder(context, FolderKind.notes);
          if (n != null) onChanged(n.id);
        },
      ),
    ]);
  }
}

/// Notu okuma ekranı.
class NoteViewScreen extends StatelessWidget {
  final String noteId;
  const NoteViewScreen({super.key, required this.noteId});

  static Future<void> open(BuildContext context, BankNote n) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => NoteViewScreen(noteId: n.id)));

  /// Notun gövdesi: kullanıcının tercihine göre tek dosya (belgenin tamamı)
  /// ya da bölüm bölüm. Bölünmüş belgede "Tek dosya" bütün parçaları
  /// birleştirir; tek parça notta "Bölüm bölüm" başlıklara göre ayırır.
  List<Widget> _body(BuildContext context, BankNote n, Color c) {
    final parts = bank.docParts(n);
    final split = parts.length >= 2;
    final canSplit = split || noteSections(n.body).length >= 2;
    if (!canSplit) return [NoteBodySwitch(note: n, color: c)];
    final whole = bank.noteWhole;
    return [
      _ViewModeBar(whole: whole, parts: split ? parts.length : null),
      if (split && whole)
        NoteBodySwitch(key: ValueKey('whole|${n.docId}'), note: bank.wholeOf(parts), color: c)
      else
        NoteBodySwitch(key: ValueKey('${n.id}|$whole'), note: n, color: c, bySection: !whole && !split),
      if (split && !whole) _SectionNav(note: n),
    ];
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: bank,
        builder: (context, _) {
          final n = bank.noteById(noteId);
          if (n == null) return const Scaffold();
          final t = Theme.of(context);
          final c = noteColor(n.kind);
          return Scaffold(
            appBar: AppBar(actions: [
              IconButton(
                tooltip: tr('Favori'),
                icon: Icon(n.favorite ? Icons.star_rounded : Icons.star_outline_rounded, color: n.favorite ? NColors.amber : null),
                onPressed: () => bank.upsertNote(n.copyWith(favorite: !n.favorite)),
              ),
              IconButton(
                tooltip: tr('PDF olarak yazdır / paylaş'),
                icon: const Icon(Icons.picture_as_pdf_outlined),
                onPressed: () => openNotesPdf(context, [n], title: n.displayTitle),
              ),
              if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty)
                IconButton(
                  tooltip: tr('Sunum hazırla'),
                  icon: const Icon(Icons.slideshow_rounded, color: NColors.emerald),
                  onPressed: () => DeckSetupScreen.open(context, n),
                ),
              IconButton(tooltip: tr('Düzenle'), icon: const Icon(Icons.edit_outlined), onPressed: () => NoteEditorScreen.open(context, n)),
              PopupMenuButton<String>(
                tooltip: tr('Diğer'),
                onSelected: (v) async {
                  if (v == 'move') await moveToFolder(context, FolderKind.notes, {n.id});
                  if (v == 'extract' && context.mounted) await ExtractQuestionsScreen.openNote(context, n);
                  if (v == 'slides' && context.mounted) await DeckSetupScreen.open(context, n);
                  if (v == 'archive' && context.mounted) archiveNotesWithUndo(context, [n.id], archived: !n.archived);
                  if (v == 'delete' && context.mounted) {
                    final removed = bank.removeNotes([n.id]);
                    final m = ScaffoldMessenger.of(context);
                    Navigator.pop(context);
                    m
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(
                        behavior: SnackBarBehavior.floating,
                        content: Text(tr('{0} not silindi.', [1])),
                        duration: const Duration(seconds: 4),
                        persist: false,
                        action: SnackBarAction(label: tr('Geri al'), onPressed: () => bank.restoreNotes(removed)),
                      ));
                  }
                },
                itemBuilder: (_) => [
                  if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty)
                    PopupMenuItem(
                      value: 'extract',
                      child: ListTile(leading: const Icon(Icons.document_scanner_outlined), title: Text(tr('Bu belgedeki soruları ayıkla'))),
                    ),
                  if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty)
                    PopupMenuItem(
                      value: 'slides',
                      child: ListTile(leading: const Icon(Icons.slideshow_outlined), title: Text(tr('Bu belgeden sunum hazırla'))),
                    ),
                  PopupMenuItem(value: 'move', child: ListTile(leading: const Icon(Icons.drive_file_move_outline), title: Text(tr('Klasöre taşı')))),
                  PopupMenuItem(
                    value: 'archive',
                    child: ListTile(
                      leading: Icon(n.archived ? Icons.unarchive_outlined : Icons.inventory_2_outlined),
                      title: Text(n.archived ? tr('Arşivden çıkar') : tr('Arşive kaldır')),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: ListTile(
                      leading: const Icon(Icons.delete_outline_rounded, color: NColors.coral),
                      title: Text(tr('Sil'), style: const TextStyle(color: NColors.coral)),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 4),
            ]),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListView(padding: const EdgeInsets.fromLTRB(20, 4, 20, 40), children: [
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    Pill(n.type.label, color: originColor(n.type), icon: originIcon(n.type)),
                    if (bank.folderById(n.folderId) case final f?) Pill(bank.folderLabel(f), color: folderColor(f), icon: Icons.folder_rounded),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    Pill(n.kind.label, color: c, icon: noteIcon(n.kind)),
                    const SizedBox(width: 8),
                    if (n.subject.isNotEmpty) Flexible(child: Pill(n.subject, color: NColors.ink)),
                    if (n.grade.isNotEmpty) ...[const SizedBox(width: 8), Pill(n.grade, color: NColors.gray)],
                  ]),
                  const SizedBox(height: 12),
                  if (n.docSection case (final doc, _))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(doc, style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6), fontWeight: FontWeight.w600)),
                    ),
                  Text(n.shortTitle, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                  if (n.topicLabel.isNotEmpty && n.topicLabel != n.displayTitle)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(n.topicLabel, style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
                    ),
                  if (n.author.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(tr('Hazırlayan: {0}', [n.author.trim()]), style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  const SizedBox(height: 14),
                  if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty) ...[
                    _DeckCta(note: n),
                    const SizedBox(height: 14),
                  ],
                  NoteFlowCard(note: n),
                  const SizedBox(height: 18),
                  ..._body(context, n, c),
                  NoteAuthorAndRefs(note: n),
                  if (n.tags.isNotEmpty || n.source.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Wrap(spacing: 6, runSpacing: 6, children: [
                      for (final tag in n.tags) Pill('#$tag', color: NColors.gray),
                      if (n.source.isNotEmpty) Pill(n.source, color: NColors.gray, icon: Icons.bookmark_border_rounded),
                    ]),
                  ],
                ]),
              ),
            ),
          );
        },
      );
}

/// Notlardan çalışma föyü PDF'i.
Future<void> openNotesPdf(BuildContext context, List<BankNote> notes, {required String title, List<NotesSection>? sections}) {
  final store = StoreScope.of(context);
  return ReportPreviewScreen.open(
    context,
    title: title,
    fileName: '${safeFileName(title)}.pdf',
    build: () => notes.length == 1 && sections == null
        ? buildNoteDocumentPdf(note: notes.single, school: store.reportSchool, image: bank.imageBytes)
        : buildNotesPdf(
      title: title,
      subtitle: store.reportSchool.name,
      school: store.reportSchool,
      sections: sections ?? [NotesSection('', notes)],
      image: bank.imageBytes,
    ),
  );
}


/// Aynı belgeden bölünmüş notlarda önceki / sonraki bölüme geçiş.
class _SectionNav extends StatelessWidget {
  final BankNote note;
  const _SectionNav({required this.note});

  @override
  Widget build(BuildContext context) {
    final doc = note.docId;
    if (doc == null) return const SizedBox.shrink();
    final parts = bank.notes.where((x) => x.docId == doc && !x.archived).toList();
    if (parts.length < 2) return const SizedBox.shrink();
    final i = parts.indexWhere((x) => x.id == note.id);
    if (i < 0) return const SizedBox.shrink();
    void go(BankNote x) => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => NoteViewScreen(noteId: x.id)));
    Widget btn(BankNote x, bool next) => Expanded(
          child: OutlinedButton(
            onPressed: () => go(x),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
            child: Row(children: [
              if (!next) const Icon(Icons.chevron_left_rounded),
              Expanded(
                child: Column(crossAxisAlignment: next ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
                  Text(next ? tr('Sonraki bölüm') : tr('Önceki bölüm'), style: const TextStyle(fontSize: 12)),
                  Text(x.shortTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ),
              if (next) const Icon(Icons.chevron_right_rounded),
            ]),
          ),
        );
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(tr('Bölüm {0} / {1}', [i + 1, parts.length]),
            textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6), fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Row(children: [
          if (i > 0) btn(parts[i - 1], false) else const Spacer(),
          const SizedBox(width: 10),
          if (i + 1 < parts.length) btn(parts[i + 1], true) else const Spacer(),
        ]),
      ]),
    );
  }
}


/// "Tek dosya / Bölüm bölüm" seçimi (tercih hatırlanır).
class _ViewModeBar extends StatelessWidget {
  final bool whole;

  /// Belge ayrı notlara bölünmüşse parça sayısı.
  final int? parts;
  const _ViewModeBar({required this.whole, this.parts});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Wrap(spacing: 12, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
        SegmentedButton<bool>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(value: true, icon: const Icon(Icons.description_outlined), label: Text(tr('Tek dosya'))),
            ButtonSegment(value: false, icon: const Icon(Icons.view_agenda_outlined), label: Text(tr('Bölüm bölüm'))),
          ],
          selected: {whole},
          onSelectionChanged: (v) => bank.setNoteWhole(v.first),
        ),
        Text(
          whole
              ? (parts != null ? tr('Belgenin {0} bölümü tek dosyada', [parts]) : tr('Belgenin tamamı'))
              : tr('Her seferinde bir bölüm'),
          style: TextStyle(color: muted, fontSize: 12.5, fontWeight: FontWeight.w600),
        ),
      ]),
    );
  }
}

/// Not ekranında öne çıkan "Sunum hazırla" kartı.
class _DeckCta extends StatelessWidget {
  final BankNote note;
  const _DeckCta({required this.note});

  @override
  Widget build(BuildContext context) {
    final units = bank.noteUnits(note).length;
    const fg = Colors.white;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [NColors.nightEmerald, Color(0xFF045C42)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        boxShadow: [BoxShadow(color: NColors.emerald.withValues(alpha: 0.28), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => DeckSetupScreen.open(context, note),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: fg.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.slideshow_rounded, color: fg, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Bu nottan ders sunumu hazırla'), style: const TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 16)),
                  const SizedBox(height: 3),
                  Text(
                    units >= 2
                        ? tr('Belgenin tamamından ya da seçtiğiniz bölümlerden ({0} bölüm); akademik dil, 20 şablon.', [units])
                        : tr('Akademik ve profesyonel dil, 20 şablon, PDF ve PowerPoint.'),
                    style: TextStyle(color: fg.withValues(alpha: 0.92), fontSize: 12.5),
                  ),
                ]),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward_rounded, color: fg),
            ]),
          ),
        ),
      ),
    );
  }
}
