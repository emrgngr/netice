import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../../reports/office_pdf.dart';
import 'bank_widgets.dart';
import 'folders.dart';
import '../report_preview_screen.dart';
import '../theme.dart';
import '../widgets.dart';

/// Belgeden alınan notta "Orijinal" (dosyanın kendisi, sayfa sayfa) ile
/// "Metin" (okunan yazı) arasında geçiş. Özgün dosyası olmayan notlarda
/// yalnız [text] gösterilir.
class NoteBodySwitch extends StatefulWidget {
  final BankNote note;
  final Widget text;
  const NoteBodySwitch({super.key, required this.note, required this.text});

  /// Önizleme araçları için: PDF sayfalarını platformsuz verir.
  static Stream<Uint8List> Function(Uint8List pdf)? debugPages;

  /// Word/Excel notunun PDF hâlini önceden hazırlar.
  static Future<Uint8List?> prepare(BankNote n) => _NoteBodySwitchState.prepare(n);

  @override
  State<NoteBodySwitch> createState() => _NoteBodySwitchState();
}

class _NoteBodySwitchState extends State<NoteBodySwitch> {
  bool _original = true;

  @override
  Widget build(BuildContext context) {
    final n = widget.note;
    final bytes = bank.documentBytes(n.docId);
    if (bytes == null) return widget.text;
    final isPdf = _isPdf(bytes);
    final hasText = n.body.trim().isNotEmpty || n.imageIds.isNotEmpty;
    final original = _original || !hasText;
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
        if (!original)
          widget.text
        else if (isPdf)
          _PdfPages(key: ValueKey(n.docId), bytes: bytes, title: n.displayTitle, fileName: _pdfName(n))
        else if (_ready.containsKey(n.docId))
          _officeView(n, _ready[n.docId])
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
              return _officeView(n, snap.data);
            },
          ),
      ],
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

  Widget _officeView(BankNote n, Uint8List? pdf) {
    if (pdf == null) return _OtherDocument(note: n);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _PdfPages(bytes: pdf, title: n.displayTitle, fileName: _pdfName(n)),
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

/// PDF'in sayfaları, belgenin kendi görünümüyle. Dokununca tam ekran
/// (yakınlaştırma, yazdırma, paylaşma) açılır.
class _PdfPages extends StatefulWidget {
  final Uint8List bytes;
  final String title;
  final String fileName;
  const _PdfPages({super.key, required this.bytes, required this.title, required this.fileName});

  @override
  State<_PdfPages> createState() => _PdfPagesState();
}

class _PdfPagesState extends State<_PdfPages> {
  static const _maxPages = 80;
  final _pages = <Uint8List>[];
  bool _done = false;
  bool _failed = false;
  bool _more = false;

  @override
  void initState() {
    super.initState();
    _render();
  }

  Future<void> _render() async {
    try {
      final pages = NoteBodySwitch.debugPages?.call(widget.bytes) ?? Printing.raster(widget.bytes, dpi: 120).asyncMap((r) => r.toPng());
      await for (final png in pages) {
        if (!mounted) return;
        if (_pages.length >= _maxPages) {
          _more = true;
          break;
        }
        if (!mounted) return;
        setState(() => _pages.add(png));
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
        for (final (i, p) in _pages.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Semantics(
              label: tr('Sayfa {0}', [i + 1]),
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
