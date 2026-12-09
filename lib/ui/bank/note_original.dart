import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bank/bank_models.dart';
import '../../bank/note_outline.dart';
import '../../core/doc_text.dart';
import '../../l10n/l10n.dart';
import '../../reports/office_pdf.dart';
import 'bank_widgets.dart';
import 'folders.dart';
import '../report_preview_screen.dart';
import '../theme.dart';
import '../widgets.dart';

/// Notun gövdesi: "Orijinal" (dosyanın kendisi, sayfa sayfa) ile "Metin"
/// (okunan yazı) arasında geçiş ve "Bölümler" listesi. Bölüme dokununca
/// metinde o başlığa, orijinal belgede o başlığın sayfasına gidilir.
/// Belgeden bölünerek alınmış notta orijinal görünüm yalnız o bölümün
/// sayfalarıyla açılır ("Belgenin tamamı" ile hepsi gösterilir).
class NoteBodySwitch extends StatefulWidget {
  final BankNote note;

  /// Metin görünümünün rengi (not türünün rengi).
  final Color color;

  /// Bölüm bölüm okuma: aynı anda yalnız bir bölüm gösterilir; bölümler
  /// arasında seçici ve önceki/sonraki düğmeleriyle geçilir.
  final bool bySection;
  const NoteBodySwitch({super.key, required this.note, required this.color, this.bySection = false});

  /// Önizleme araçları için: PDF sayfalarını platformsuz verir.
  static Stream<Uint8List> Function(Uint8List pdf)? debugPages;

  /// Word/Excel notunun PDF hâlini önceden hazırlar.
  static Future<Uint8List?> prepare(BankNote n) => _NoteBodySwitchState.prepare(n);

  /// Notun sayfa metinlerini önceden çıkarır (bölüm sayfaları hemen bulunsun).
  static Future<void> preparePages(BankNote n) async {
    final pdf = await prepare(n);
    if (pdf == null || !_NoteBodySwitchState._isPdf(pdf)) return;
    final texts = await (_NoteBodySwitchState._pageTexts[n.docId!] ??= compute(pdfPageTexts, pdf));
    _NoteBodySwitchState._pageTexts[n.docId!] = SynchronousFuture(texts);
  }

  @override
  State<NoteBodySwitch> createState() => _NoteBodySwitchState();
}

/// Notun belgedeki yeri: kapladığı sayfalar ve başlıkların sayfaları.
class _DocMap {
  final int pageCount;

  /// Notun sayfaları (0'dan); belgenin tamamıysa null.
  final (int, int)? range;

  /// Başlık sırasına göre sayfa (bulunamayan null).
  final List<int?> headingPages;
  const _DocMap(this.pageCount, this.range, this.headingPages);
}

class _NoteBodySwitchState extends State<NoteBodySwitch> {
  bool _original = true;
  bool _whole = false;
  final _jump = ValueNotifier<int?>(null);
  List<GlobalKey> _headingKeys = const [];
  List<GlobalKey> _imageKeys = const [];
  String _outlineOf = '';
  List<NoteHeading> _outline = const [];
  List<NoteSection> _sections = const [];
  int _sec = 0;
  final _top = GlobalKey();
  Future<_DocMap?>? _map;
  String _mapOf = '';

  @override
  void dispose() {
    _jump.dispose();
    super.dispose();
  }

  List<NoteHeading> get outline {
    final b = widget.note.body;
    if (b != _outlineOf) {
      _outlineOf = b;
      _outline = noteOutline(b);
      _sections = noteSections(b, _outline);
      if (_sec >= _sections.length) _sec = 0;
      _headingKeys = [for (final _ in _outline) GlobalKey()];
    }
    if (_imageKeys.length != widget.note.imageIds.length) _imageKeys = [for (final _ in widget.note.imageIds) GlobalKey()];
    return _outline;
  }

  /// Sayfa metinleri (belge başına bir kez çıkarılır).
  static final _pageTexts = <String, Future<List<String>>>{};

  Future<_DocMap?> _docMap(BankNote n) {
    final key = '${n.docId}|${n.body.length}|${n.body.hashCode}';
    if (_map != null && key == _mapOf) return _map!;
    _mapOf = key;
    final heads = [for (final h in outline) h.title];
    return _map = () async {
      try {
        final pdf = await prepare(n);
        if (pdf == null || !_isPdf(pdf)) return null;
        final texts = await (_pageTexts[n.docId!] ??= compute(pdfPageTexts, pdf));
        if (texts.isEmpty) return null;
        final idx = PageIndex(texts);
        var range = n.body.trim().isEmpty ? null : idx.rangeOf(n.body);
        if (range != null && range.$1 == 0 && range.$2 >= texts.length - 1) range = null;
        final hp = <int?>[];
        var from = range?.$1 ?? 0;
        for (final h in heads) {
          final p = idx.pageOf(h, from: from);
          hp.add(p);
          if (p != null) from = p;
        }
        return _DocMap(texts.length, range, hp);
      } catch (_) {
        return null;
      }
    }();
  }

  void _goText(int i) {
    final c = _headingKeys[i].currentContext;
    if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 350), alignment: 0.05);
  }

  void _goImage(int i) {
    final c = _imageKeys[i].currentContext;
    if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 350), alignment: 0.05);
  }

  /// Bölüme git: orijinal görünümde başlığın sayfası, metinde başlığın kendisi.
  Future<void> _goHeading(int i, bool original) async {
    if (!original) {
      _goText(i);
      return;
    }
    final m = await _map;
    final p = m == null || i >= m.headingPages.length ? null : m.headingPages[i];
    if (!mounted) return;
    if (p == null) {
      // Sayfası bulunamadı: metin görünümünde başlığa git.
      setState(() => _original = false);
      WidgetsBinding.instance.addPostFrameCallback((_) => _goText(i));
      return;
    }
    final r = m!.range;
    if (r != null && !_whole && (p < r.$1 || p > r.$2)) setState(() => _whole = true);
    _jump.value = null;
    _jump.value = p;
  }

  /// Bölüm bölüm okumada seçili bölüme geç ve başına kaydır.
  void _pickSection(int i) {
    setState(() => _sec = i);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _top.currentContext;
      if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 300), alignment: 0);
    });
  }

  /// Bölümün belgedeki sayfaları (bölüm başlığının sayfasından sonraki
  /// bölümün başladığı sayfaya kadar). Bulunamazsa null.
  (int, int)? _sectionPages(_DocMap? m, int i) {
    if (m == null) return null;
    final hp = m.headingPages;
    final s = _sections[i];
    final a = i == 0 ? (m.range?.$1 ?? 0) : (s.heading < hp.length ? hp[s.heading] : null);
    if (a == null) return null;
    int? b;
    if (i + 1 < _sections.length) {
      final h = _sections[i + 1].heading;
      b = h < hp.length ? hp[h] : null;
    } else {
      b = m.range?.$2 ?? m.pageCount - 1;
    }
    if (b == null || b < a) b = a;
    return (a, b);
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.note;
    final heads = outline;
    final bytes = bank.documentBytes(n.docId);
    if (widget.bySection && _sections.length >= 2) return _buildSection(n, bytes);
    final text = _NoteText(note: n, color: widget.color, outline: heads, headingKeys: _headingKeys, imageKeys: _imageKeys);
    if (bytes == null) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (heads.length >= 2)
          _SectionsPanel(headings: heads, onTap: _goText)
        else if (n.imageIds.length >= 2)
          _SectionsPanel.images(count: n.imageIds.length, onTap: _goImage),
        text,
      ]);
    }
    final isPdf = _isPdf(bytes);
    final hasText = n.body.trim().isNotEmpty || n.imageIds.isNotEmpty;
    final original = _original || !hasText;
    final map = _docMap(n);
    return FutureBuilder<_DocMap?>(
      future: map,
      builder: (context, snap) {
        final m = snap.data;
        final range = _whole ? null : m?.range;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasText)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: true, icon: Icon(originIcon(n.type)), label: Text(tr('Orijinal belge'))),
                      ButtonSegment(value: false, icon: const Icon(Icons.notes_rounded), label: Text(tr('Metin'))),
                    ],
                    selected: {original},
                    onSelectionChanged: (v) => setState(() => _original = v.first),
                  ),
                ),
              ),
            if (m?.range case final r? when original)
              _RangeBar(range: r, pageCount: m!.pageCount, whole: _whole, onToggle: () => setState(() => _whole = !_whole)),
            if (heads.length >= 2)
              _SectionsPanel(
                headings: heads,
                pages: original ? m?.headingPages : null,
                onTap: (i) => _goHeading(i, original),
              )
            else if (!original && n.imageIds.length >= 2)
              _SectionsPanel.images(count: n.imageIds.length, onTap: _goImage),
            if (!original)
              text
            else if (isPdf)
              _PdfPages(
                key: ValueKey('${n.docId}|${range?.$1}|${range?.$2}'),
                bytes: bytes,
                title: n.displayTitle,
                fileName: _pdfName(n),
                range: range,
                jump: _jump,
              )
            else if (_ready.containsKey(n.docId))
              _officeView(n, _ready[n.docId], range)
            else
              FutureBuilder<Uint8List?>(
                key: ValueKey(n.docId),
                future: _NoteBodySwitchState.prepare(n),
                builder: (context, snap) {
                  if (snap.connectionState != ConnectionState.done) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 10),
                        Text(tr('Sayfalar hazırlanıyor…')),
                      ]),
                    );
                  }
                  return _officeView(n, snap.data, range);
                },
              ),
          ],
        );
      },
    );
  }

  /// Bölüm bölüm görünüm: seçici + yalnız seçili bölüm (metin ya da sayfaları).
  Widget _buildSection(BankNote n, Uint8List? bytes) {
    final sec = _sections[_sec];
    final part = n.copyWith(body: sec.body, imageIds: const []);
    final partOutline = noteOutline(sec.body);
    final text = _NoteText(
      note: part,
      color: widget.color,
      outline: partOutline,
      headingKeys: [for (final _ in partOutline) GlobalKey()],
      imageKeys: const [],
    );
    final picker = _SectionPicker(
      key: _top,
      titles: [for (final s in _sections) s.title],
      index: _sec,
      onPick: _pickSection,
    );
    final nav = _SectionSteps(titles: [for (final s in _sections) s.title], index: _sec, onPick: _pickSection);
    if (bytes == null) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [picker, text, nav]);
    }
    final hasText = n.body.trim().isNotEmpty;
    final original = _original || !hasText;
    return FutureBuilder<_DocMap?>(
      future: _docMap(n),
      builder: (context, snap) {
        final range = _sectionPages(snap.data, _sec);
        final waiting = snap.connectionState != ConnectionState.done;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (hasText)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: true, icon: Icon(originIcon(n.type)), label: Text(tr('Orijinal belge'))),
                    ButtonSegment(value: false, icon: const Icon(Icons.notes_rounded), label: Text(tr('Metin'))),
                  ],
                  selected: {original},
                  onSelectionChanged: (v) => setState(() => _original = v.first),
                ),
              ),
            ),
          picker,
          if (!original)
            text
          else if (waiting)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(children: [const CircularProgressIndicator(), const SizedBox(height: 10), Text(tr('Sayfalar hazırlanıyor…'))]),
            )
          else if (range == null) ...[
            // Bölümün sayfası bulunamadı: bölümün metni gösterilir.
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(tr('Bu bölümün sayfaları belgede bulunamadı; bölümün metni gösteriliyor.'),
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65), fontSize: 12.5)),
            ),
            text,
          ] else ...[
            _RangeBar(range: range, pageCount: snap.data!.pageCount, whole: false, onToggle: null),
            _PdfPages(
              key: ValueKey('${n.docId}|${range.$1}|${range.$2}'),
              bytes: _isPdf(bytes) ? bytes : (_ready[n.docId] ?? bytes),
              title: n.displayTitle,
              fileName: _pdfName(n),
              range: range,
            ),
          ],
          nav,
        ]);
      },
    );
  }

  /// Word/Excel dosyalarının PDF hâli (oturum boyunca bir kez çevrilir).
  static final _converted = <String, Future<Uint8List?>>{};

  /// Word/Excel notunun sayfalarını önceden hazırlar; PDF hâlini döndürür.
  static Future<Uint8List?> prepare(BankNote n) {
    final bytes = bank.documentBytes(n.docId);
    if (bytes == null || _isPdf(bytes)) return Future.value(bytes);
    final id = n.docId!;
    return _converted[id] ??= officeToPdf(bytes, _docName(n)).then((v) => _ready[id] = v);
  }

  static final _ready = <String, Uint8List?>{};

  static String _docName(BankNote n) {
    final f = bank.documentFile(n.docId);
    if (f != null) return f.uri.pathSegments.last;
    return n.source;
  }

  Widget _officeView(BankNote n, Uint8List? pdf, (int, int)? range) {
    if (pdf == null) return _OtherDocument(note: n);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _PdfPages(key: ValueKey('${n.docId}|${range?.$1}|${range?.$2}'), bytes: pdf, title: n.displayTitle, fileName: _pdfName(n), range: range, jump: _jump),
      const SizedBox(height: 6),
      _OtherDocument(note: n),
    ]);
  }

  static bool _isPdf(Uint8List b) => b.length > 4 && b[0] == 0x25 && b[1] == 0x50 && b[2] == 0x44 && b[3] == 0x46;

  static String _pdfName(BankNote n) {
    final s = n.source.trim();
    if (s.isEmpty) return '${safeFileName(n.displayTitle)}.pdf';
    return s.toLowerCase().endsWith('.pdf') ? s : '${s.replaceAll(RegExp(r'\.[^.]+$'), '')}.pdf';
  }
}

/// Notun okunan metni; başlıklar ayrı satırda, bölüme gidilebilsin diye
/// her başlığın bir anahtarı var.
class _NoteText extends StatelessWidget {
  final BankNote note;
  final Color color;
  final List<NoteHeading> outline;
  final List<GlobalKey> headingKeys;
  final List<GlobalKey> imageKeys;
  const _NoteText({required this.note, required this.color, required this.outline, required this.headingKeys, required this.imageKeys});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final n = note;
    final style = t.textTheme.bodyLarge?.copyWith(height: 1.55);
    final parts = <Widget>[];
    if (outline.isEmpty) {
      parts.add(SelectableText(n.body, style: style));
    } else {
      final first = n.body.substring(0, outline.first.offset).trim();
      if (first.isNotEmpty) parts.add(SelectableText(first, style: style));
      for (final (i, h) in outline.indexed) {
        final end = i + 1 < outline.length ? outline[i + 1].offset : n.body.length;
        final rest = n.body.substring((h.offset + h.title.length).clamp(0, end), end).trim();
        parts.add(Padding(
          key: headingKeys[i],
          padding: EdgeInsets.only(top: parts.isEmpty ? 0 : (h.sub ? 10 : 16), bottom: 4),
          child: SelectableText(
            h.title,
            style: (h.sub ? t.textTheme.titleSmall : t.textTheme.titleMedium)?.copyWith(fontWeight: FontWeight.w800, height: 1.35),
          ),
        ));
        if (rest.isNotEmpty) parts.add(SelectableText(rest, style: style));
      }
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (n.body.isNotEmpty)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(16),
            border: BorderDirectional(start: BorderSide(color: color, width: 4)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: parts),
        ),
      for (final (i, id) in n.imageIds.indexed)
        Padding(
          key: i < imageKeys.length ? imageKeys[i] : null,
          padding: const EdgeInsets.only(top: 14),
          child: ClipRRect(borderRadius: BorderRadius.circular(12), child: ColoredBox(color: Colors.white, child: BankImage(id))),
        ),
    ]);
  }
}

/// "Bölümler" listesi: dokununca o bölüme gidilir.
class _SectionsPanel extends StatelessWidget {
  final List<String> titles;
  final List<bool> subs;
  final List<int?>? pages;
  final ValueChanged<int> onTap;
  final bool images;

  _SectionsPanel({required List<NoteHeading> headings, this.pages, required this.onTap})
      : titles = [for (final h in headings) h.title],
        subs = [for (final h in headings) h.sub],
        images = false;

  _SectionsPanel.images({required int count, required this.onTap})
      : titles = [for (var i = 0; i < count; i++) tr('Görsel {0}', [i + 1])],
        subs = List.filled(count, false),
        pages = null,
        images = true;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: t.colorScheme.outlineVariant.withValues(alpha: 0.6))),
        child: ExpansionTile(
          initiallyExpanded: true,
          leading: Icon(images ? Icons.photo_library_outlined : Icons.toc_rounded, color: NColors.emerald),
          title: Text(images ? tr('Görseller · {0}', [titles.length]) : tr('Bölümler · {0}', [titles.length]),
              style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Text(tr('Dokunduğunuz bölüm açılır.'), style: TextStyle(color: muted, fontSize: 12.5)),
          shape: const Border(),
          collapsedShape: const Border(),
          childrenPadding: const EdgeInsets.only(bottom: 8),
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: titles.length,
                itemBuilder: (context, i) {
                  final p = pages != null && i < pages!.length ? pages![i] : null;
                  return ListTile(
                    dense: true,
                    visualDensity: VisualDensity.compact,
                    contentPadding: EdgeInsetsDirectional.only(start: subs[i] ? 40 : 16, end: 12),
                    title: Text(titles[i],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: subs[i] ? FontWeight.w500 : FontWeight.w700, fontSize: subs[i] ? 13.5 : 14.5)),
                    trailing: p == null
                        ? const Icon(Icons.chevron_right_rounded, size: 20)
                        : Text(tr('s. {0}', [p + 1]), style: TextStyle(color: muted, fontSize: 12.5, fontWeight: FontWeight.w600)),
                    onTap: () => onTap(i),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Belgeden bölünerek alınan notta: bu bölümün sayfaları / belgenin tamamı.
class _RangeBar extends StatelessWidget {
  final (int, int) range;
  final int pageCount;
  final bool whole;

  /// Verilmezse "Belgenin tamamı" düğmesi gösterilmez.
  final VoidCallback? onToggle;
  const _RangeBar({required this.range, required this.pageCount, required this.whole, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final (a, b) = range;
    final pages = a == b ? tr('Sayfa {0}', [a + 1]) : tr('Sayfa {0}–{1}', [a + 1, b + 1]);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: EdgeInsetsDirectional.fromSTEB(14, 8, 8, onToggle == null ? 10 : 8),
        decoration: BoxDecoration(color: NColors.emerald.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          const Icon(Icons.bookmark_rounded, color: NColors.emerald, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              whole ? tr('Belgenin tamamı · {0} sayfa', [pageCount]) : tr('Bu bölüm: {0} / {1}', [pages, pageCount]),
              style: t.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          if (onToggle != null) TextButton(onPressed: onToggle, child: Text(whole ? tr('Yalnız bu bölüm') : tr('Belgenin tamamı'))),
        ]),
      ),
    );
  }
}

/// PDF'in sayfaları, belgenin kendi görünümüyle. Dokununca tam ekran
/// (yakınlaştırma, yazdırma, paylaşma) açılır. [range] verilirse yalnız o
/// sayfalar gösterilir; [jump] değişince o sayfaya kaydırılır.
class _PdfPages extends StatefulWidget {
  final Uint8List bytes;
  final String title;
  final String fileName;
  final (int, int)? range;
  final ValueNotifier<int?>? jump;
  const _PdfPages({super.key, required this.bytes, required this.title, required this.fileName, this.range, this.jump});

  @override
  State<_PdfPages> createState() => _PdfPagesState();
}

class _PdfPagesState extends State<_PdfPages> {
  static const _maxPages = 80;

  /// (belgedeki sayfa no, görsel)
  final _pages = <(int, Uint8List)>[];
  final _keys = <int, GlobalKey>{};
  bool _done = false;
  bool _failed = false;
  bool _more = false;
  int? _pending;

  @override
  void initState() {
    super.initState();
    widget.jump?.addListener(_onJump);
    _pending = widget.jump?.value;
    _render();
  }

  @override
  void dispose() {
    widget.jump?.removeListener(_onJump);
    super.dispose();
  }

  void _onJump() {
    final p = widget.jump?.value;
    if (p == null) return;
    _pending = p;
    _tryJump();
  }

  void _tryJump() {
    final p = _pending;
    if (p == null) return;
    final c = _keys[p]?.currentContext;
    if (c == null) return;
    _pending = null;
    Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 350), alignment: 0.02);
  }

  Future<void> _render() async {
    try {
      final r = widget.range;
      final wanted = r == null ? null : [for (var i = r.$1; i <= r.$2; i++) i];
      final Stream<(int, Uint8List)> pages;
      if (NoteBodySwitch.debugPages case final dbg?) {
        var i = 0;
        pages = dbg(widget.bytes).map((png) => (i++, png)).where((e) => wanted == null || wanted.contains(e.$1));
      } else {
        var i = 0;
        pages = Printing.raster(widget.bytes, pages: wanted, dpi: 120).asyncMap((r) async => (wanted == null ? i++ : wanted[i++], await r.toPng()));
      }
      await for (final pg in pages) {
        if (!mounted) return;
        if (_pages.length >= _maxPages) {
          _more = true;
          break;
        }
        _keys[pg.$1] = GlobalKey();
        setState(() => _pages.add(pg));
        if (_pending == pg.$1) WidgetsBinding.instance.addPostFrameCallback((_) => _tryJump());
      }
    } catch (_) {
      _failed = true;
    }
    if (mounted) setState(() => _done = true);
  }

  void _full() => ReportPreviewScreen.open(context, title: widget.title, fileName: widget.fileName, build: () async => widget.bytes);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(onPressed: _full, icon: const Icon(Icons.open_in_full_rounded, size: 18), label: Text(tr('Tam ekran, yakınlaştır, yazdır'))),
        ),
        for (final (no, p) in _pages)
          Padding(
            key: _keys[no],
            padding: const EdgeInsets.only(bottom: 14),
            child: Semantics(
              label: tr('Sayfa {0}', [no + 1]),
              button: true,
              child: GestureDetector(
                onTap: _full,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [BoxShadow(color: NColors.ink.withValues(alpha: 0.16), blurRadius: 14, offset: const Offset(0, 5))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.memory(p, fit: BoxFit.fitWidth, gaplessPlayback: true),
                  ),
                ),
              ),
            ),
          ),
        if (!_done)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 10),
                Text(tr('Sayfalar hazırlanıyor…'), style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
              ],
            ),
          ),
        if (_done && (_failed || _pages.isEmpty))
          Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(tr('Sayfalar burada gösterilemedi. Tam ekran düğmesiyle açabilirsiniz.'))),
        if (_more)
          OutlinedButton.icon(
            onPressed: _full,
            icon: const Icon(Icons.menu_book_rounded),
            label: Text(tr('İlk {0} sayfa gösterildi. Tamamı için tam ekranı açın.', [_maxPages])),
          ),
      ],
    );
  }
}

/// Word, Excel gibi dosyalar: kendi programında açılır.
class _OtherDocument extends StatelessWidget {
  final BankNote note;
  const _OtherDocument({required this.note});

  Future<void> _open(BuildContext context) async {
    final f = bank.documentFile(note.docId);
    if (f == null) return toast(context, tr('Orijinal belge açılamadı.'));
    try {
      if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        if (await launchUrl(Uri.file(f.path))) return;
      } else {
        final box = context.findRenderObject() as RenderBox?;
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(f.path)],
            fileNameOverrides: [if (note.source.isNotEmpty) note.source],
            sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
          ),
        );
        return;
      }
    } catch (_) {}
    if (context.mounted) toast(context, tr('Orijinal belge açılamadı.'));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = originColor(note.type);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Icon(originIcon(note.type), color: c, size: 34),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(note.source.isEmpty ? tr('Orijinal belge') : note.source, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(tr('Belgenin kendisini, kendi programında açabilirsiniz.'), style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.65))),
              ],
            ),
          ),
          const SizedBox(width: 10),
          FilledButton.icon(onPressed: () => _open(context), icon: const Icon(Icons.open_in_new_rounded), label: Text(tr('Aç'))),
        ],
      ),
    );
  }
}

/// Notun özgün belgesinin ilk sayfaları görsel olarak (en çok [max]).
/// Yazısı okunamayan belgelerden yapay zekâyla soru üretmek için.
Future<List<Uint8List>> notePageImages(BankNote n, {int max = 6}) async {
  try {
    final pdf = await NoteBodySwitch.prepare(n);
    if (pdf == null || !_NoteBodySwitchState._isPdf(pdf)) return const [];
    final out = <Uint8List>[];
    await for (final r in Printing.raster(pdf, dpi: 110)) {
      out.add(await r.toPng());
      if (out.length >= max) break;
    }
    return out;
  } catch (_) {
    return const [];
  }
}

/// Bölüm bölüm okumada üstteki seçici: hangi bölümde olunduğu, dokununca
/// bölüm listesi, yanında önceki / sonraki.
class _SectionPicker extends StatelessWidget {
  final List<String> titles;
  final int index;
  final ValueChanged<int> onPick;
  const _SectionPicker({super.key, required this.titles, required this.index, required this.onPick});

  Future<void> _list(BuildContext context) async {
    final i = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(tr('Bölümler · {0}', [titles.length]), style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
            ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: titles.length,
                itemBuilder: (ctx, k) => ListTile(
                  selected: k == index,
                  selectedTileColor: NColors.emerald.withValues(alpha: 0.10),
                  leading: CircleAvatar(
                    radius: 15,
                    backgroundColor: k == index ? NColors.nightEmerald : Theme.of(ctx).colorScheme.surfaceContainerHighest,
                    child: Text('${k + 1}',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: k == index ? Colors.white : Theme.of(ctx).colorScheme.onSurface)),
                  ),
                  title: Text(titles[k], maxLines: 2, overflow: TextOverflow.ellipsis),
                  onTap: () => Navigator.pop(ctx, k),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
    if (i != null) onPick(i);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: t.colorScheme.outlineVariant.withValues(alpha: 0.6))),
        child: Row(children: [
          IconButton(
            tooltip: tr('Önceki bölüm'),
            onPressed: index > 0 ? () => onPick(index - 1) : null,
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _list(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                child: Row(children: [
                  const Icon(Icons.toc_rounded, color: NColors.emerald),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('Bölüm {0} / {1}', [index + 1, titles.length]), style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)),
                      Text(titles[index], maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
                    ]),
                  ),
                  const Icon(Icons.expand_more_rounded),
                ]),
              ),
            ),
          ),
          IconButton(
            tooltip: tr('Sonraki bölüm'),
            onPressed: index + 1 < titles.length ? () => onPick(index + 1) : null,
            icon: const Icon(Icons.chevron_right_rounded),
          ),
        ]),
      ),
    );
  }
}

/// Bölümün sonunda önceki / sonraki bölüm düğmeleri.
class _SectionSteps extends StatelessWidget {
  final List<String> titles;
  final int index;
  final ValueChanged<int> onPick;
  const _SectionSteps({required this.titles, required this.index, required this.onPick});

  @override
  Widget build(BuildContext context) {
    Widget btn(int i, bool next) => Expanded(
          child: OutlinedButton(
            onPressed: () => onPick(i),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
            child: Row(children: [
              if (!next) const Icon(Icons.chevron_left_rounded),
              Expanded(
                child: Column(crossAxisAlignment: next ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
                  Text(next ? tr('Sonraki bölüm') : tr('Önceki bölüm'), style: const TextStyle(fontSize: 12)),
                  Text(titles[i], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ),
              if (next) const Icon(Icons.chevron_right_rounded),
            ]),
          ),
        );
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Row(children: [
        if (index > 0) btn(index - 1, false) else const Spacer(),
        const SizedBox(width: 10),
        if (index + 1 < titles.length) btn(index + 1, true) else const Spacer(),
      ]),
    );
  }
}
