/// Tutanak çıktısı: Word (.docx, düzenlenebilir), PDF (yazdırmaya hazır) ve
/// düz metin. Her biçimde Paylaş ve Kaydet; Word bilgisayarda doğrudan
/// açılır, PDF önizlenir ve yazdırılır.
library;

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/pdf_kota.dart';
import '../core/pro_sinir.dart';
import '../core/tutanak_belge.dart';
import '../l10n/l10n.dart';
import 'pdf_export_sheet.dart' show PdfOnizlemeScreen;
import 'pro_deger_ui.dart';
import 'pro_kilit.dart';
import 'pro_screen.dart';
import 'theme.dart';

const docxMime = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';

bool get _masaustu => !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

/// "Çıktı al ve paylaş" penceresi.
Future<void> tutanakCiktiAl(BuildContext context, TutanakBelge belge, String metin) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _CiktiSheet(belge: belge, metin: metin),
    );

class _CiktiSheet extends StatefulWidget {
  final TutanakBelge belge;
  final String metin;
  const _CiktiSheet({required this.belge, required this.metin});

  @override
  State<_CiktiSheet> createState() => _CiktiSheetState();
}

class _CiktiSheetState extends State<_CiktiSheet> {
  Uint8List? _docx, _pdf;
  bool _busy = false;

  String get _ad => widget.belge.dosyaAdi;

  void _toast(String s) => ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(s)));

  /// Ücretsiz sürümde belge hakkı (PDF hakkıyla ortak); aynı belge bir kez sayılır.
  Future<bool> _hak() async {
    // Sınırlar açıkken tutanağın ayrı, aylık hakkı vardır (aynı tutanağın Word'ü ve PDF'i tek sayılır).
    if (ProSinir.instance.etkin) {
      if (_docx != null || _pdf != null) return true;
      return proHakVar(context, Kota.tutanak);
    }
    final k = PdfKota.instance;
    await k.load();
    if (k.izinVar) return true;
    if (!mounted) return false;
    await showDialog<void>(
      context: context,
      builder: (d) => AlertDialog(
        icon: const ProRozet(size: 13),
        title: Text(tr('Belge hakkın doldu')),
        content: Text(tr('Ücretsiz sürümde tutanakların Word ve PDF çıktısı PDF hakkından düşer. Pro\'da sınırsız; metni kopyalamak ve paylaşmak her zaman ücretsiz.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: Text(tr('Kapat'))),
          FilledButton(
            onPressed: () {
              Navigator.pop(d);
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen()));
            },
            child: Text(tr('Pro\'yu gör')),
          ),
        ],
      ),
    );
    return false;
  }

  Future<void> _haktanDus(bool ilk) async {
    if (!ProSinir.instance.etkin) return PdfKota.instance.kullan();
    if (ilk) ProSinir.instance.kullan(Kota.tutanak);
  }

  Future<Uint8List?> _word() async {
    if (_docx != null) return _docx;
    if (!await _hak()) return null;
    final ilk = _pdf == null;
    _docx = widget.belge.docx();
    await _haktanDus(ilk);
    return _docx;
  }

  Future<Uint8List?> _pdfAl() async {
    if (_pdf != null) return _pdf;
    if (!await _hak()) return null;
    setState(() => _busy = true);
    try {
      final ilk = _docx == null;
      _pdf = await widget.belge.pdf();
      await _haktanDus(ilk);
      return _pdf;
    } catch (e) {
      debugPrint('Tutanak PDF: $e');
      _toast(tr('PDF oluşturulamadı.'));
      return null;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Rect? _origin(BuildContext b) {
    final box = b.findRenderObject() as RenderBox?;
    return box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  }

  Future<File> _gecici(String uzanti, Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$_ad.$uzanti');
    await f.writeAsBytes(bytes, flush: true);
    return f;
  }

  Future<void> _wordPaylas(BuildContext b) async {
    final bytes = await _word();
    if (bytes == null) return;
    final f = await _gecici('docx', bytes);
    if (!b.mounted) return;
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: docxMime, name: '$_ad.docx')], subject: widget.belge.baslik, sharePositionOrigin: _origin(b)));
  }

  Future<void> _kaydet(Uint8List? bytes, String uzanti, String mime) async {
    if (bytes == null) return;
    try {
      final path = await FilePicker.saveFile(fileName: '$_ad.$uzanti', bytes: bytes, mimeType: mime);
      if (path != null) {
        _toast(tr('Kaydedildi.'));
      }
    } catch (_) {
      _toast(tr('Kaydedilemedi.'));
    }
  }

  /// Bilgisayarda Word (ya da varsayılan belge programı) ile açar; dosya
  /// Belgeler > Netice Kolluk Tutanaklar klasöründe kalır.
  Future<void> _wordAc() async {
    final bytes = await _word();
    if (bytes == null) return;
    final dir = Directory('${(await getApplicationDocumentsDirectory()).path}${Platform.pathSeparator}Netice Kolluk Tutanaklar');
    await dir.create(recursive: true);
    final t = DateTime.now();
    String iki(int x) => x.toString().padLeft(2, '0');
    final f = File('${dir.path}${Platform.pathSeparator}${_ad}_${t.year}${iki(t.month)}${iki(t.day)}_${iki(t.hour)}${iki(t.minute)}${iki(t.second)}.docx');
    await f.writeAsBytes(bytes, flush: true);
    if (!await launchUrl(Uri.file(f.path))) _toast(tr('Dosya kaydedildi: {0}', [f.path]));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget dugme(Key k, IconData i, String t, Future<void> Function(BuildContext) on, {bool ana = false}) => Builder(
          builder: (b) => ana
              ? FilledButton.icon(
                  key: k,
                  style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                  onPressed: _busy ? null : () => on(b),
                  icon: Icon(i, size: 18),
                  label: Text(t, style: const TextStyle(fontWeight: FontWeight.w800)))
              : OutlinedButton.icon(key: k, onPressed: _busy ? null : () => on(b), icon: Icon(i, size: 18), label: Text(t, style: const TextStyle(fontWeight: FontWeight.w700))),
        );
    Widget bolum(IconData i, String baslik, String alt, List<Widget> d) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(i, color: c.accInk),
              const SizedBox(width: 8),
              Expanded(child: Text(baslik, style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16))),
            ]),
            Padding(padding: const EdgeInsets.only(top: 2, bottom: 8, left: 32), child: Text(alt, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35))),
            Padding(padding: const EdgeInsets.only(left: 32), child: Wrap(spacing: 8, runSpacing: 8, children: d)),
          ]),
        );
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Çıktı al ve paylaş'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 20)),
          Text(widget.belge.baslik, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          const ProKalanSatiri(Kota.tutanak),
          const SizedBox(height: 16),
          bolum(Icons.edit_document, tr('Word (.docx): düzenlenebilir'), tr('Word, LibreOffice ya da telefondaki ofis uygulamasında açıp üzerinde değişiklik yapabilirsin. Times New Roman 12, A4, resmî form düzeni.'), [
            dugme(const ValueKey('cikti-word-paylas'), Icons.ios_share_rounded, tr('Paylaş'), _wordPaylas, ana: true),
            if (_masaustu) dugme(const ValueKey('cikti-word-ac'), Icons.open_in_new_rounded, tr('Word\'de aç'), (_) => _wordAc()),
            dugme(const ValueKey('cikti-word-kaydet'), Icons.download_rounded, tr('Kaydet'), (_) async => _kaydet(await _word(), 'docx', docxMime)),
          ]),
          bolum(Icons.picture_as_pdf_outlined, tr('PDF: yazdırmaya hazır'), tr('Aynı düzen, değiştirilemez. Önizle, yazdır, paylaş ya da kaydet.'), [
            dugme(const ValueKey('cikti-pdf-paylas'), Icons.ios_share_rounded, tr('Paylaş'), (b) async {
              final bytes = await _pdfAl();
              if (bytes != null && b.mounted) await Printing.sharePdf(bytes: bytes, filename: '$_ad.pdf', subject: widget.belge.baslik, bounds: _origin(b));
            }, ana: true),
            dugme(const ValueKey('cikti-pdf-yazdir'), Icons.print_outlined, tr('Yazdır'), (_) async {
              final bytes = await _pdfAl();
              if (bytes != null) await Printing.layoutPdf(onLayout: (_) async => bytes, name: '$_ad.pdf');
            }),
            dugme(const ValueKey('cikti-pdf-onizle'), Icons.visibility_outlined, tr('Önizle'), (_) async {
              final bytes = await _pdfAl();
              if (bytes != null && context.mounted) {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => PdfOnizlemeScreen(title: widget.belge.baslik, fileName: '$_ad.pdf', bytes: bytes)));
              }
            }),
            dugme(const ValueKey('cikti-pdf-kaydet'), Icons.download_rounded, tr('Kaydet'), (_) async => _kaydet(await _pdfAl(), 'pdf', 'application/pdf')),
          ]),
          bolum(Icons.notes_rounded, tr('Düz metin'), tr('Birimindeki sisteme ya da mesaja yapıştırmak için. Ücretsiz.'), [
            dugme(const ValueKey('cikti-metin-kopyala'), Icons.copy_rounded, tr('Kopyala'), (_) async {
              await Clipboard.setData(ClipboardData(text: widget.metin));
              _toast(tr('Kopyalandı'));
            }),
            dugme(const ValueKey('cikti-metin-paylas'), Icons.share_outlined, tr('Paylaş'), (b) => SharePlus.instance.share(ShareParams(text: widget.metin, subject: widget.belge.baslik, sharePositionOrigin: _origin(b)))),
          ]),
          if (_busy) const LinearProgressIndicator(),
          Text(tr('Çıktı taslak niteliğindedir; imza ve resmî işlem öncesi kontrol et. Bilgiler yalnız cihazında hazırlanır.'), style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
        ]),
      ),
    );
  }
}
