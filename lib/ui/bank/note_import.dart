import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../bank/bank_store.dart';
import '../../bank/note_split.dart';
import '../../core/doc_text.dart';
import '../../core/spreadsheet.dart';
import '../../l10n/l10n.dart';
import '../theme.dart';
import '../widgets.dart';
import 'bank_widgets.dart';
import 'folders.dart';
import 'note_screens.dart';
import 'section_select.dart';

/// Belge türüne göre seçilebilecek uzantılar.
List<String> documentExtensions(NoteOrigin? only) => switch (only) {
      NoteOrigin.pdf => ['pdf'],
      NoteOrigin.word => ['docx'],
      NoteOrigin.excel => [...spreadsheetExtensions],
      _ => ['pdf', 'docx', ...spreadsheetExtensions, 'txt', 'md'],
    };

/// Bir dosyadan çıkan not taslağı.
class NoteDraft {
  final String file;
  final NoteOrigin origin;
  final TextEditingController title;
  final String body;

  /// Saklanan özgün dosya (notta "Orijinal" görünüm).
  final String? docId;
  bool on;
  NoteDraft(this.file, this.origin, String title, this.body, {this.docId})
      : title = TextEditingController(text: title),
        on = body.trim().isNotEmpty || docId != null;
}

String _fileTitle(String name) => name.replaceAll(RegExp(r'\.[^.]+$'), '').replaceAll('_', ' ').trim();

/// PDF / Word / Excel / metin belgelerinden not. Birden çok dosya seçilebilir;
/// tek ve kısa belge doğrudan düzenleyicide açılır, diğerleri gözden geçirme
/// ekranında klasöre ve bölümlere ayrılarak eklenir.
Future<void> noteFromDocument(BuildContext context, {NoteKind kind = NoteKind.summary, NoteOrigin? only}) async {
  try {
    final files = await FilePicker.pickFiles(
      dialogTitle: tr('Ders notu belgeleri (birden çok seçebilirsiniz)'),
      type: FileType.custom,
      allowedExtensions: documentExtensions(only),
    );
    if (files.isEmpty || !context.mounted) return;
    final read = await withBusy(
      context,
      message: files.length == 1 ? tr('Belge okunuyor…') : tr('{0} belge okunuyor…', [files.length]),
      () async {
        final out = <(String, String, String?)>[];
        for (final f in files) {
          final bytes = await f.readAsBytes();
          final name = f.name.toLowerCase();
          var text = name.endsWith('.txt') || name.endsWith('.md')
              ? utf8.decode(bytes, allowMalformed: true)
              : await compute((List<Object> a) => documentText(a[0] as Uint8List, a[1] as String), [bytes, name]);
          text = text.replaceAll(RegExp(r'\n{3,}'), '\n\n').trim();
          // Özgün dosya da saklanır: kullanıcı notu belgenin kendi
          // görünümüyle (sayfa sayfa) de okuyabilsin.
          final keep = !(name.endsWith('.txt') || name.endsWith('.md'));
          out.add((f.name, text, keep ? await bank.saveDocument(bytes, f.name) : null));
        }
        return out;
      },
    );
    if (!context.mounted) return;
    if (read.every((r) => r.$2.isEmpty && !r.$1.toLowerCase().endsWith('.pdf'))) {
      toast(context, tr('Belgeden yazı okunamadı (taranmış PDF olabilir). "PDF\'ten kes" ile sayfaları görsel olarak ekleyin.'));
      return;
    }
    if (read.length == 1 && read.first.$2.length <= noteSplitLimit) {
      final (name, text, docId) = read.first;
      await NoteEditorScreen.open(context,
          bank.newNote(kind: kind).copyWith(title: _fileTitle(name), body: text, source: name, origin: NoteOrigin.ofFile(name), docId: docId));
      return;
    }
    final drafts = <NoteDraft>[];
    for (final (name, text, docId) in read) {
      if (text.isEmpty && docId == null) continue;
      final parts = splitNoteText(text);
      final base = _fileTitle(name);
      var last = '';
      for (var i = 0; i < parts.length; i++) {
        final p = parts[i];
        // Başlık: bölümün başlığı; yoksa ilk satırlardaki başlık; o da yoksa
        // önceki bölümün devamı.
        var head = p.title.isNotEmpty ? p.title : partHeading(p.body);
        if (head.isEmpty && last.isNotEmpty) head = tr('{0} (devam)', [last]);
        if (p.title.isNotEmpty || partHeading(p.body).isNotEmpty) last = head;
        final t = parts.length == 1 ? base : (head.isEmpty ? tr('{0} · Bölüm {1}', [base, i + 1]) : '$base · $head');
        drafts.add(NoteDraft(name, NoteOrigin.ofFile(name), t, p.body, docId: docId));
      }
    }
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => DocImportScreen(drafts: drafts, kind: kind)));
  } catch (e) {
    if (context.mounted) toast(context, tr('Okunamadı: {0}', [errorText(e)]));
  }
}

/// Belgelerden çıkan notları gözden geçirip klasöre ekleme ekranı.
class DocImportScreen extends StatefulWidget {
  final List<NoteDraft> drafts;
  final NoteKind kind;
  const DocImportScreen({super.key, required this.drafts, this.kind = NoteKind.summary});

  @override
  State<DocImportScreen> createState() => _DocImportScreenState();
}

/// Klasör seçimi: mevcut klasör, yeni klasör, her dosyaya ayrı klasör, yok.
const _perFile = '#dosya';
const _none = '#yok';
const _newFolder = '#yeni';

class _DocImportScreenState extends State<DocImportScreen> {
  late final _subject = TextEditingController(text: bank.lastSubject);
  late final _grade = TextEditingController(text: bank.lastGrade);
  late final _topic = TextEditingController();
  final _folderName = TextEditingController();
  late final _files = widget.drafts.map((d) => d.file).toSet().toList();
  late String _folder = bank.folderById(bank.openNoteFolder) != null ? bank.openNoteFolder! : (_files.length > 1 ? _perFile : _none);
  late NoteKind _kind = widget.kind;

  /// Bölüm bölüm ayrı notlar mı, her belge tek not mu (tercih hatırlanır).
  bool _split = bank.splitDocs;

  /// Her belgenin tamamı tek not olarak (belge başına bir taslak).
  late final List<NoteDraft> _wholes = [
    for (final f in _files)
      () {
        final ds = widget.drafts.where((d) => d.file == f).toList();
        final body = ds.map((d) => d.body.trim()).where((b) => b.isNotEmpty).join('\n\n');
        return NoteDraft(f, ds.first.origin, _fileTitle(f), body, docId: ds.first.docId);
      }(),
  ];

  /// Ekranda gösterilen ve eklenecek taslaklar.
  List<NoteDraft> get _shown => _split ? widget.drafts : _wholes;

  /// Bölümler belgede birden çok parçaya ayrıldı mı (yoksa seçim gereksiz).
  bool get _anySplit => widget.drafts.length > _files.length;

  Future<void> _pickRange() async {
    final ds = widget.drafts;
    final sel = await pickSections(
      context,
      titles: [for (final d in ds) d.title.text],
      details: [for (final d in ds) tr('{0} karakter', [d.body.length])],
      initial: {for (final (i, d) in ds.indexed) if (d.on) i},
      confirm: tr('Seçimi uygula'),
    );
    if (sel == null || !mounted) return;
    setState(() {
      for (final (i, d) in ds.indexed) {
        d.on = sel.contains(i) && (d.body.trim().isNotEmpty || d.docId != null);
      }
    });
  }

  @override
  void dispose() {
    for (final c in [_subject, _grade, _topic, _folderName, ...widget.drafts.map((d) => d.title), ..._wholes.map((d) => d.title)]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final chosen = _shown.where((d) => d.on).toList();
    bank.setSplitDocs(_split);
    bank.setNoteWhole(!_split);
    if (chosen.isEmpty) return toast(context, tr('Eklenecek bölüm seçin.'));
    if (_folder == _newFolder && _folderName.text.trim().isEmpty) return toast(context, tr('Yeni klasörün adını yazın.'));
    final perFile = <String, String>{};
    String? folderFor(NoteDraft d) => switch (_folder) {
          _none => null,
          _newFolder => bank.addFolder(_folderName.text, FolderKind.notes).id,
          _perFile => perFile[d.file] ??= bank.addFolder(_fileTitle(d.file), FolderKind.notes).id,
          final id => id,
        };
    final now = DateTime.now();
    final notes = [
      for (final d in chosen)
        BankNote(
          id: BankStore.newId('n'),
          kind: _kind,
          subject: _subject.text.trim(),
          grade: _grade.text.trim(),
          topic: _topic.text.trim(),
          title: d.title.text.trim(),
          body: d.body,
          source: d.file,
          origin: d.origin,
          docId: d.docId,
          folderId: folderFor(d),
          created: now,
          updated: now,
        ),
    ];
    bank.addNotes(notes);
    final f = _folder == _perFile ? null : bank.folderById(notes.first.folderId);
    Navigator.pop(context);
    toast(
        context,
        f != null
            ? tr('{0} not "{1}" klasörüne eklendi.', [chosen.length, f.name])
            : _folder == _perFile
                ? tr('{0} not {1} klasöre eklendi.', [chosen.length, perFile.length])
                : tr('{0} not eklendi.', [chosen.length]));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final folders = bank.foldersOf(FolderKind.notes);
    final shown = _shown;
    final on = shown.where((d) => d.on).length;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Belgeleri kütüphaneye ekle'))),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: on == 0 ? null : _save,
            icon: const Icon(Icons.library_add_rounded),
            label: Text(tr('{0} notu ekle', [on])),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
            if (_anySplit) ...[
              SectionTitle(tr('Nasıl eklensin?')),
              _ModeChoice(split: _split, onChanged: (v) => setState(() => _split = v)),
              const SizedBox(height: 8),
            ],
            Text(
              !_split
                  ? tr('Her belge tek not olarak eklenir. Notu açınca "Tek dosya" ya da "Bölüm bölüm" okuyabilir, sunumu tamamı ya da seçtiğiniz bölümler için hazırlayabilirsiniz.')
                  : _files.length > 1
                  ? tr('{0} belge okundu. Uzun belgeler okunması kolay bölümlere ayrıldı; istemediğiniz bölümün işaretini kaldırın.', [_files.length])
                  : tr('Belge uzun olduğu için okunması kolay bölümlere ayrıldı; istemediğiniz bölümün işaretini kaldırın.'),
              style: TextStyle(color: muted),
            ),
            SectionTitle(tr('Hangi klasöre?')),
            Wrap(spacing: 8, runSpacing: 8, children: [
              if (_files.length > 1)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: const Icon(Icons.create_new_folder_outlined, size: 18),
                  label: Text(tr('Her belgeye ayrı klasör')),
                  selected: _folder == _perFile,
                  onSelected: (_) => setState(() => _folder = _perFile),
                ),
              ChoiceChip(
                showCheckmark: false,
                avatar: const Icon(Icons.add_rounded, size: 18),
                label: Text(tr('Yeni klasör')),
                selected: _folder == _newFolder,
                onSelected: (_) => setState(() => _folder = _newFolder),
              ),
              for (final f in folders)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: Icon(Icons.folder_rounded, size: 18, color: folderColor(f)),
                  label: Text(bank.folderLabel(f)),
                  selected: _folder == f.id,
                  onSelected: (_) => setState(() => _folder = f.id),
                ),
              ChoiceChip(
                showCheckmark: false,
                avatar: const Icon(Icons.folder_off_outlined, size: 18),
                label: Text(tr('Klasörsüz')),
                selected: _folder == _none,
                onSelected: (_) => setState(() => _folder = _none),
              ),
            ]),
            if (_folder == _perFile)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(tr('Klasör adları: {0}', [_files.map(_fileTitle).join(', ')]),
                    maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: muted, fontSize: 12.5)),
              ),
            if (_folder == _newFolder)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: TextField(
                  controller: _folderName,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: tr('Klasör adı'), prefixIcon: const Icon(Icons.folder_rounded)),
                ),
              ),
            SectionTitle(tr('Hangi konuya ait?')),
            SegmentedButton<NoteKind>(
              segments: [for (final k in NoteKind.values) ButtonSegment(value: k, label: Text(k.label), icon: Icon(noteIcon(k)))],
              selected: {_kind},
              onSelectionChanged: (s) => setState(() => _kind = s.first),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(builder: (context, c) {
              final a = SuggestField(controller: _subject, label: tr('Ders'), icon: Icons.menu_book_outlined, options: () => bank.subjects);
              final b = SuggestField(controller: _grade, label: tr('Sınıf / düzey'), icon: Icons.stairs_outlined, options: () => bank.grades);
              return c.maxWidth >= 560
                  ? Row(children: [Expanded(child: a), const SizedBox(width: 10), Expanded(child: b)])
                  : Column(children: [a, const SizedBox(height: 10), b]);
            }),
            const SizedBox(height: 10),
            SuggestField(
                controller: _topic, label: tr('Konu / ünite (isteğe bağlı)'), icon: Icons.topic_outlined, options: () => bank.topicsOf(_subject.text.trim())),
            SectionTitle(
              _split ? tr('Bölümler · {0}/{1}', [on, shown.length]) : tr('Belgeler · {0}/{1}', [on, shown.length]),
              trailing: TextButton(
                onPressed: () => setState(() {
                  final all = shown.every((d) => d.on || d.body.trim().isEmpty);
                  for (final d in shown) {
                    d.on = !all && d.body.trim().isNotEmpty;
                  }
                }),
                child: Text(shown.every((d) => d.on || d.body.trim().isEmpty) ? tr('Hiçbirini seçme') : tr('Tümünü seç')),
              ),
            ),
            if (_split && shown.length >= 3)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    onPressed: _pickRange,
                    icon: const Icon(Icons.checklist_rounded),
                    label: Text(tr('Toplu seç: aralık, buraya kadar…')),
                  ),
                ),
              ),
            for (final (i, d) in shown.indexed) ...[
              if (_split && (i == 0 || shown[i - 1].file != d.file))
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 10, 4, 6),
                  child: Row(children: [
                    Icon(originIcon(d.origin), size: 18, color: originColor(d.origin)),
                    const SizedBox(width: 6),
                    Expanded(child: Text(d.file, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800))),
                  ]),
                ),
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(4, 6, 12, 8),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Checkbox(value: d.on, onChanged: d.body.trim().isEmpty ? null : (v) => setState(() => d.on = v ?? false)),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        TextField(
                          controller: d.title,
                          enabled: d.body.trim().isNotEmpty,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                          decoration: InputDecoration(isDense: true, labelText: tr('Başlık')),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          d.body.trim().isEmpty
                              ? tr('Yazı okunamadı (taranmış PDF olabilir). "PDF\'ten kes" ile sayfaları görsel olarak ekleyin.')
                              : d.body.substring(0, d.body.length.clamp(0, 220)).replaceAll('\n', ' '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: d.body.trim().isEmpty ? NColors.coral : muted, fontSize: 12.5),
                        ),
                        const SizedBox(height: 2),
                        Text(tr('{0} karakter', [d.body.length]), style: TextStyle(color: muted, fontSize: 11.5)),
                      ]),
                    ),
                  ]),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}

/// "Tek not (tamamı)" / "Bölüm bölüm ayrı notlar" seçimi, iki kart.
class _ModeChoice extends StatelessWidget {
  final bool split;
  final ValueChanged<bool> onChanged;
  const _ModeChoice({required this.split, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    Widget card(bool value, IconData icon, String title, String sub) {
      final on = split == value;
      return Expanded(
        child: Card(
          margin: const EdgeInsets.all(4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: on ? NColors.emerald : t.colorScheme.outlineVariant, width: on ? 2 : 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => onChanged(value),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(icon, color: on ? NColors.emerald : muted),
                  const Spacer(),
                  if (on) const Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 20),
                ]),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(sub, style: TextStyle(fontSize: 12.5, color: muted)),
              ]),
            ),
          ),
        ),
      );
    }

    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        card(false, Icons.description_outlined, tr('Tek not (tamamı)'), tr('Belge tek not olur; içinde bölümler listesiyle gezinirsiniz.')),
        card(true, Icons.view_agenda_outlined, tr('Bölüm bölüm'), tr('Her bölüm ayrı not olur; istemediğiniz bölümü eklemezsiniz.')),
      ]),
    );
  }
}
