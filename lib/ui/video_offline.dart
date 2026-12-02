import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'theme.dart';
import 'video_guide_screen.dart';
import 'widgets.dart';

/// Kılavuz videolarını internetsiz izlemek için bu cihaza indirme.
///
/// Videolar [VideoGuide.cacheFile] klasöründe durur; oynatıcı önce oraya bakar.
/// İnternet hiç olmayan kurumlar (askerî okul, kapalı ağ) için dilin video paketi
/// (`rehber_paket_<dil>.zip`) başka bir cihazda indirilip "Dosyadan yükle" ile alınır.
class VideoOffline {
  /// Bir dilin bütün videoları: genel rehber, bölüm videoları ve tanıtım videosu.
  /// Bilgisayarda: bilgisayar tanıtımı, yatay tanıtım ve Akademi'nin 14 bölümü
  /// (tek parça Akademi videosu bölümlerin aynısı olduğundan toplu indirilmez).
  static List<String?> all({bool? wide}) => (wide ?? VideoGuide.desktop)
      ? [null, VideoGuide.promo, for (var n = 1; n <= VideoGuide.akademiChapters; n++) VideoGuide.akademiPart(n)]
      : [null, ...VideoGuide.sections, VideoGuide.akademiPart(VideoGuide.raceChapter), VideoGuide.promo];

  /// Paket bağlantısı: telefonda rehber.yml'nin rehber_paket zip'i, bilgisayarda
  /// bilgisayar-paket.yml'nin Akademi bölümlerini ve yatay videoları içeren zip'i.
  static String packageUrl(String lang, {bool? wide}) => (wide ?? VideoGuide.desktop)
      ? '${VideoGuide.akademiUrl}/bilgisayar_paket_${VideoGuide.akademiLang(lang)}.zip'
      : '${VideoGuide.baseUrl}/rehber_paket_$lang.zip';

  /// Bir dilin bütün videolarının yaklaşık boyutu (MB).
  static int sizeMb({bool? wide}) => (wide ?? VideoGuide.desktop) ? 240 : 60;

  static Future<int> cachedCount(String lang) async {
    var n = 0;
    for (final s in all()) {
      if (await VideoGuide.cached(lang, s) != null) n++;
    }
    return n;
  }

  static bool _busy = false;

  /// Eksik videoları indirir; [onProgress] (bitti, toplam). İndirilemeyen sayısını döndürür.
  static Future<int> downloadAll(String lang, {void Function(int done, int total)? onProgress}) async {
    if (_busy) return 0;
    _busy = true;
    var failed = 0;
    try {
      final list = all();
      for (var i = 0; i < list.length; i++) {
        onProgress?.call(i, list.length);
        // Kullanıcı bir video izliyorsa onun indirmesi öne geçer.
        if (onProgress == null) {
          while (VideoGuide.watching > 0) {
            await Future<void>.delayed(const Duration(seconds: 2));
          }
        }
        try {
          await VideoGuide.fetch(lang, list[i]);
        } catch (_) {
          failed++;
        }
      }
      onProgress?.call(list.length, list.length);
    } finally {
      _busy = false;
    }
    return failed;
  }

  /// Bilgisayarda (genelde kotasız bağlantı) Yardım açılınca eksik videolar
  /// arka planda sessizce indirilir; internet yoksa hiçbir şey olmaz.
  static Future<void> autoOnDesktop() async {
    if (!(Platform.isWindows || Platform.isMacOS)) return;
    try {
      await downloadAll(VideoGuide.defaultLang());
    } catch (_) {}
  }

  static Future<void> deleteAll(String lang) async {
    for (final s in all()) {
      final f = await VideoGuide.cacheFile(lang, s);
      if (await f.exists()) await f.delete();
      final part = File('${f.path}.part');
      if (await part.exists()) await part.delete();
    }
  }

  /// Dosya seçtirip video paketini (zip) ya da mp4'leri alır; sonucu bildirir. Alınan sayısını döndürür.
  static Future<int> pickAndImport(BuildContext context) async {
    final files = await FilePicker.pickFiles(
        dialogTitle: tr('Dosyadan yükle'), type: FileType.custom, allowedExtensions: const ['zip', 'mp4']);
    final paths = [for (final f in files) if (f.path != null) f.path!];
    if (paths.isEmpty) return 0;
    try {
      final n = await importFiles(paths);
      if (context.mounted) toast(context, tr('{0} video yüklendi.', [n]));
      return n;
    } catch (_) {
      if (context.mounted) toast(context, tr('Kaydedilemedi.'));
      return 0;
    }
  }

  /// Seçilen zip paketlerindeki ya da tek tek seçilen mp4'leri önbelleğe alır.
  /// Yalnız Netice'nin video adlarıyla eşleşen dosyalar alınır. Alınan sayısını döndürür.
  static Future<int> importFiles(List<String> paths) async {
    final names = <String>{};
    for (final l in VideoGuide.languages) {
      for (final wide in [false, true]) {
        for (final s in [...all(wide: wide), VideoGuide.akademiFull]) {
          names.add(VideoGuide.urlFor(l, s, wide).split('/').last);
        }
      }
    }
    final dir = (await VideoGuide.cacheFile(VideoGuide.defaultLang())).parent;
    var n = 0;
    for (final p in paths) {
      final base = p.split(RegExp(r'[\\/]')).last;
      if (base.toLowerCase().endsWith('.zip')) {
        final input = InputFileStream(p);
        try {
          final zip = ZipDecoder().decodeStream(input);
          for (final f in zip.files) {
            final name = f.name.split('/').last;
            if (!f.isFile || !names.contains(name)) continue;
            final out = OutputFileStream('${dir.path}/$name');
            f.writeContent(out);
            await out.close();
            n++;
          }
        } finally {
          await input.close();
        }
      } else if (names.contains(base)) {
        await File(p).copy('${dir.path}/$base');
        n++;
      }
    }
    return n;
  }
}

/// Yardım ekranındaki "İnternetsiz izleme" kartı.
class VideoOfflineCard extends StatefulWidget {
  const VideoOfflineCard({super.key});

  @override
  State<VideoOfflineCard> createState() => _VideoOfflineCardState();
}

class _VideoOfflineCardState extends State<VideoOfflineCard> {
  final _lang = VideoGuide.defaultLang();
  int? _have;
  (int, int)? _progress;

  int get _total => VideoOffline.all().length;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final n = await VideoOffline.cachedCount(_lang);
    if (mounted) setState(() => _have = n);
  }

  Future<void> _download() async {
    setState(() => _progress = (0, _total));
    final failed = await VideoOffline.downloadAll(_lang, onProgress: (d, t) {
      if (mounted) setState(() => _progress = (d, t));
    });
    if (!mounted) return;
    setState(() => _progress = null);
    await _refresh();
    if (failed > 0 && mounted) toast(context, tr('Bazı videolar indirilemedi. İnternet bağlantınızı kontrol edin.'));
  }

  Future<void> _import() async {
    await VideoOffline.pickAndImport(context);
    await _refresh();
  }

  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: VideoOffline.packageUrl(_lang)));
    if (mounted) toast(context, tr('Bağlantı kopyalandı.'));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final have = _have ?? 0;
    final done = _have != null && have >= _total;
    final p = _progress;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: const Color(0xFF0E7490), borderRadius: BorderRadius.circular(14)),
              child: Icon(done ? Icons.offline_pin_rounded : Icons.download_for_offline_rounded, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('İnternetsiz izleme'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 2),
                Text(
                  p != null
                      ? tr('Videolar indiriliyor… {0} / {1}', [p.$1, p.$2])
                      : done
                          ? tr('Videolar bu cihazda; internet olmadan izleyebilirsiniz.')
                          : tr('Kılavuz videolarını bu cihaza indirin; sonra internet olmadan da izleyebilirsiniz (yaklaşık {0} MB).', [VideoOffline.sizeMb()]),
                  style: t.textTheme.bodySmall,
                ),
              ]),
            ),
          ]),
          if (p != null) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(value: p.$2 == 0 ? null : p.$1 / p.$2, color: NColors.emerald),
          ],
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (!done)
              FilledButton.icon(
                onPressed: p != null ? null : _download,
                icon: const Icon(Icons.download_rounded),
                label: Text(tr('Videoları indir')),
              ),
            OutlinedButton.icon(
              onPressed: p != null ? null : _import,
              icon: const Icon(Icons.folder_open_rounded),
              label: Text(tr('Dosyadan yükle')),
            ),
            if (have > 0 && p == null)
              TextButton.icon(
                onPressed: () async {
                  await VideoOffline.deleteAll(_lang);
                  await _refresh();
                },
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(tr('Videoları sil')),
              ),
          ]),
          const SizedBox(height: 12),
          _OfflineSteps(url: VideoOffline.packageUrl(_lang), onCopy: _copyLink),
        ]),
      ),
    );
  }
}

/// İnterneti olmayan cihaz için adım adım yol: paketi başka cihazda indir,
/// USB ile taşı, "Dosyadan yükle" ile seç.
class _OfflineSteps extends StatelessWidget {
  final String url;
  final VoidCallback onCopy;
  const _OfflineSteps({required this.url, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final file = url.split('/').last;
    Widget step(int n, Widget body) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: NColors.buttonBg(dark), shape: BoxShape.circle),
              child: Text('$n', style: TextStyle(color: NColors.buttonFg(dark), fontWeight: FontWeight.w800, fontSize: 12)),
            ),
            const SizedBox(width: 10),
            Expanded(child: body),
          ]),
        );
    final small = t.textTheme.bodySmall;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 2),
      decoration: BoxDecoration(
        color: const Color(0xFF0E7490).withValues(alpha: dark ? 0.16 : 0.07),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Bu cihazda internet yoksa'), style: const TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        step(
          1,
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('İnterneti olan başka bir bilgisayarda bu bağlantıdan video paketini ({0}) indirin:', [file]), style: small),
            const SizedBox(height: 4),
            SelectableText(url, style: small?.copyWith(fontWeight: FontWeight.w700)),
            TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
              onPressed: onCopy,
              icon: const Icon(Icons.link_rounded, size: 18),
              label: Text(tr('Paket bağlantısını kopyala')),
            ),
          ]),
        ),
        step(2, Text(tr('İnen {0} dosyasını USB belleğe kopyalayıp bu bilgisayara takın.', [file]), style: small)),
        step(3, Text(tr('Yukarıdaki "Dosyadan yükle" düğmesine basın ve USB bellekteki {0} dosyasını seçin. Videolar bu cihaza kaydedilir; artık internet olmadan izlenir.', [file]), style: small)),
      ]),
    );
  }
}
