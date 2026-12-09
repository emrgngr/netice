// Çalışma föyü ekranı: föye girecek notlar/bölümler, yazı boyutu, görseller
// ve "Notlarım" çizgileri seçilir; önizleme sayfa sayfa çizilir. Çok uzun
// notlarda (kanun metni vb.) föy kendiliğinden oluşturulmaz: önce bölüm
// seçilir, telefonun belleği yetmeyip uygulama kapanmasın.

import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../../bank/bank_models.dart';
import '../../bank/worksheet_parts.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../../reports/notes_pdf.dart';
import '../theme.dart';
import '../zoom_view.dart';
import 'bank_widgets.dart';

/// Bu sayfa sayısına kadar föy açılınca hemen oluşturulur.
const worksheetAutoPages = 80;

/// Tek föyün en çok sayfa sayısı (yaklaşık); üstünde bölüm seçmek gerekir.
const worksheetMaxPages = 300;

class WorksheetScreen extends StatefulWidget {
  final String title;
  final List<BankNote> notes;
  final List<NotesSection>? sections;
  const WorksheetScreen({super.key, required this.title, required this.notes, this.sections});

  static Future<void> open(BuildContext context, List<BankNote> notes, {required String title, List<NotesSection>? sections}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => WorksheetScreen(title: title, notes: notes, sections: sections)));

  @override
  State<WorksheetScreen> createState() => _WorksheetScreenState();
}

class _WorksheetScreenState extends State<WorksheetScreen> {
  double _scale = 1;
  bool _images = true;
  int _lines = 0;
  bool _forceLong = false;

  /// Föydeki bütün notlar (bölümlerdekiler dahil), tekrarsız.
  late final List<BankNote> _all;
  late final Map<String, List<WorksheetPart>> _parts;

  /// Not kimliği → seçili bölümler (bölümsüz notta {0} = föyde).
  late final Map<String, Set<int>> _sel;

  @override
  void initState() {
    super.initState();
    final seen = <String>{};
    _all = [
      for (final n in [...widget.notes, for (final s in widget.sections ?? const <NotesSection>[]) ...s.notes])
        if (seen.add(n.id)) n,
    ];
    _parts = {for (final n in _all) n.id: worksheetPartsOf(n)};
    _sel = {for (final n in _all) n.id: {for (var i = 0; i < (_parts[n.id]!.isEmpty ? 1 : _parts[n.id]!.length); i++) i}};
  }

  bool get _anyImages => _all.any((n) => n.imageIds.isNotEmpty);
  bool get _anyParts => _parts.values.any((p) => p.isNotEmpty);

  /// Seçime göre föye girecek not (null: föyde değil).
  BankNote? _apply(BankNote n) {
    final sel = _sel[n.id] ?? const <int>{};
    if (sel.isEmpty) return null;
    return noteWithParts(n, _parts[n.id] ?? const [], sel);
  }

  List<BankNote> get _chosen => [for (final n in _all) ?_apply(n)];

  int get _pages => estimateWorksheetPages(_chosen, scale: _scale, images: _images, noteLines: _lines);

  String get _signature =>
      [_scale, _images, _lines, for (final n in _all) '${n.id}:${(_sel[n.id]!.toList()..sort()).join(',')}'].join('|');

  int get _selectedParts => _sel.values.fold(0, (a, s) => a + s.length);
  int get _totalParts => _all.fold(0, (a, n) => a + (_parts[n.id]!.isEmpty ? 1 : _parts[n.id]!.length));

  Future<Uint8List> _build() async {
    final store = StoreScope.of(context);
    final opts = WorksheetOptions(scale: _scale, images: _images, noteLines: _lines);
    final secs = widget.sections;
    if (secs == null) {
      final notes = _chosen;
      if (notes.length == 1) {
        return buildNoteDocumentPdf(note: notes.single, school: store.reportSchool, image: bank.imageBytes, options: opts);
      }
      return buildNotesPdf(
        title: widget.title,
        subtitle: store.reportSchool.name,
        school: store.reportSchool,
        sections: [NotesSection('', notes)],
        image: bank.imageBytes,
        options: opts,
      );
    }
    final out = <NotesSection>[];
    for (final s in secs) {
      final notes = [for (final n in s.notes) ?_apply(n)];
      // Bütün notları çıkarılan bölüm föye girmez (boş bölüm uyarısı yanlış olur).
      if (s.notes.isNotEmpty && notes.isEmpty) continue;
      out.add(NotesSection(s.title, notes, subtitle: s.subtitle));
    }
    return buildNotesPdf(
      title: widget.title,
      subtitle: store.reportSchool.name,
      school: store.reportSchool,
      sections: out,
      image: bank.imageBytes,
      options: opts,
    );
  }

  void _set(VoidCallback f) => setState(() {
        f();
        _forceLong = false;
      });

  Future<void> _pickParts() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        void change(VoidCallback f) {
          setSheet(f);
          _set(() {});
        }

        final t = Theme.of(ctx);
        final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          minChildSize: 0.4,
          maxChildSize: 0.95,
          builder: (ctx, scroll) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 12, 4),
              child: Row(children: [
                Expanded(child: Text(tr('Föye girecek bölümler'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                TextButton(
                  onPressed: () => change(() {
                    for (final n in _all) {
                      final c = _parts[n.id]!.isEmpty ? 1 : _parts[n.id]!.length;
                      _sel[n.id] = {for (var i = 0; i < c; i++) i};
                    }
                  }),
                  child: Text(tr('Tümü')),
                ),
                TextButton(
                  onPressed: () => change(() {
                    for (final n in _all) {
                      _sel[n.id] = {};
                    }
                  }),
                  child: Text(tr('Hiçbiri')),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(tr('Seçilenler: yaklaşık {0} sayfa', [_pages]), style: TextStyle(color: muted, fontWeight: FontWeight.w600)),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(controller: scroll, padding: const EdgeInsets.only(bottom: 24), children: [
                for (final n in _all) ..._noteTiles(n, change, muted),
              ]),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.check_rounded),
                  label: Text(tr('Tamam')),
                ),
              ),
            ),
          ]),
        );
      }),
    );
  }

  List<Widget> _noteTiles(BankNote n, void Function(VoidCallback) change, Color muted) {
    final parts = _parts[n.id]!;
    final sel = _sel[n.id]!;
    if (parts.isEmpty) {
      return [
        CheckboxListTile(
          value: sel.isNotEmpty,
          onChanged: (v) => change(() => _sel[n.id] = v == true ? {0} : {}),
          title: Text(n.displayTitle, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text(tr('≈ {0} sayfa', [estimateWorksheetPages([n], scale: _scale, images: _images)])),
        ),
      ];
    }
    final all = sel.length == parts.length;
    return [
      CheckboxListTile(
        value: all ? true : (sel.isEmpty ? false : null),
        tristate: true,
        onChanged: (_) => change(() => _sel[n.id] = all ? {} : {for (var i = 0; i < parts.length; i++) i}),
        title: Text(n.displayTitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text(tr('{0} / {1} bölüm seçili', [sel.length, parts.length])),
      ),
      for (var i = 0; i < parts.length; i++)
        Padding(
          padding: EdgeInsetsDirectional.only(start: parts[i].sub ? 36 : 18),
          child: CheckboxListTile(
            dense: true,
            value: sel.contains(i),
            onChanged: (v) => change(() => v == true ? sel.add(i) : sel.remove(i)),
            title: Text(parts[i].title.isEmpty ? tr('Bölüm {0}', [i + 1]) : parts[i].title, maxLines: 2, overflow: TextOverflow.ellipsis),
            subtitle: Text(tr('≈ {0} sayfa', [((parts[i].length * _scale * _scale) / 4500).ceil().clamp(1, 1 << 30)]),
                style: TextStyle(color: muted)),
          ),
        ),
      const Divider(height: 8),
    ];
  }

  Widget _bar(BuildContext context) {
    final t = Theme.of(context);
    final pages = _pages;
    return Material(
      color: t.colorScheme.surfaceContainerLow,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Row(children: [
          if (_anyParts || _all.length > 1) ...[
            ActionChip(
              avatar: const Icon(Icons.checklist_rounded, size: 18),
              label: Text(tr('Bölümler {0}/{1}', [_selectedParts, _totalParts])),
              onPressed: _pickParts,
            ),
            const SizedBox(width: 8),
          ],
          SegmentedButton<double>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: 0.85, label: Text(tr('Küçük yazı'))),
              ButtonSegment(value: 1, label: Text(tr('Normal'))),
              ButtonSegment(value: 1.2, label: Text(tr('Büyük yazı'))),
            ],
            selected: {_scale},
            onSelectionChanged: (s) => _set(() => _scale = s.first),
          ),
          const SizedBox(width: 8),
          if (_anyImages) ...[
            FilterChip(
              label: Text(tr('Görseller')),
              selected: _images,
              onSelected: (v) => _set(() => _images = v),
            ),
            const SizedBox(width: 8),
          ],
          PopupMenuButton<int>(
            tooltip: tr('Notlarım alanı'),
            initialValue: _lines,
            onSelected: (v) => _set(() => _lines = v),
            itemBuilder: (_) => [
              PopupMenuItem(value: 0, child: Text(tr('Not alanı yok'))),
              PopupMenuItem(value: 4, child: Text(tr('Her notun altına 4 satır'))),
              PopupMenuItem(value: 8, child: Text(tr('Her notun altına 8 satır'))),
              PopupMenuItem(value: 16, child: Text(tr('Her notun altına 16 satır'))),
            ],
            child: Chip(
              avatar: const Icon(Icons.edit_note_rounded, size: 18),
              label: Text(_lines == 0 ? tr('Not alanı yok') : tr('Not alanı: {0} satır', [_lines])),
            ),
          ),
          const SizedBox(width: 12),
          Text(tr('≈ {0} sayfa', [pages]),
              style: TextStyle(fontWeight: FontWeight.w700, color: t.colorScheme.onSurface.withValues(alpha: 0.7))),
        ]),
      ),
    );
  }

  Widget _longPrompt(BuildContext context, int pages) {
    final t = Theme.of(context);
    final tooBig = pages > worksheetMaxPages;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Icon(Icons.menu_book_rounded, size: 44, color: t.colorScheme.primary),
                const SizedBox(height: 12),
                Text(tr('Bu föy çok uzun: yaklaşık {0} sayfa', [pages]),
                    textAlign: TextAlign.center, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(
                  tooBig
                      ? tr('Tek föy en çok {0} sayfa olabilir. Föye girecek bölümleri (ör. kanunun belirli maddelerini) seçin; kalanını ayrı föy olarak hazırlayabilirsiniz.', [worksheetMaxPages])
                      : tr('Çok uzun belgeler hazırlanırken cihaz yavaşlayabilir. Yalnız çalışacağınız bölümleri seçmeniz önerilir.'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                if (_anyParts || _all.length > 1)
                  FilledButton.icon(onPressed: _pickParts, icon: const Icon(Icons.checklist_rounded), label: Text(tr('Bölümleri seç'))),
                if (!tooBig) ...[
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => setState(() => _forceLong = true),
                    child: Text(tr('Yine de tamamını hazırla')),
                  ),
                ],
                if (_scale > 0.85) ...[
                  const SizedBox(height: 8),
                  TextButton(onPressed: () => _set(() => _scale = 0.85), child: Text(tr('Küçük yazıyla dene'))),
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final pages = _pages;
    final empty = _chosen.isEmpty && (widget.sections == null || widget.sections!.every((s) => s.notes.isNotEmpty));
    final Widget body;
    if (empty) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(tr('Föye girecek bölüm seçilmedi.'), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: _pickParts, icon: const Icon(Icons.checklist_rounded), label: Text(tr('Bölümleri seç'))),
          ]),
        ),
      );
    } else if (pages > worksheetMaxPages || (pages > worksheetAutoPages && !_forceLong)) {
      body = _longPrompt(context, pages);
    } else {
      body = ZoomPdfPreview(
        key: ValueKey(_signature),
        makePdf: (PdfPageFormat _) => _build(),
        pdfFileName: '${safeFileName(widget.title)}.pdf',
        maxPageWidth: 820,
        scrollViewDecoration: BoxDecoration(color: t.scaffoldBackgroundColor),
        pageDecoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [BoxShadow(color: NColors.ink.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 6))],
        ),
        actionBarTheme: const PdfActionBarTheme(backgroundColor: NColors.ink, iconColor: Colors.white),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(children: [
        _bar(context),
        Expanded(child: body),
      ]),
    );
  }
}
