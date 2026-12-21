import 'package:material_ui/material_ui.dart';

import '../core/font_downloads.dart';
import '../core/fonts.dart';
import '../core/progress.dart';
import '../l10n/l10n.dart';
import 'font_library_screen.dart' show openFontLibrary;
import 'scope.dart';
import 'theme.dart';
import 'tools_screen.dart' show ReadingSettingsScreen;


/// Yazı boyutu: − / kaydırıcı / + ve yüzde; %80–%200, %5 adım. Tüm uygulamaya uygulanır.
class YaziBoyutuAyari extends StatelessWidget {
  const YaziBoyutuAyari({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    void ayarla(double v) => p.setTextScale((v * 20).round() / 20);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        IconButton(
          key: const ValueKey('yazi-kucult'),
          tooltip: tr('Küçült'),
          onPressed: p.textScale <= Progress.minTextScale ? null : () => ayarla(p.textScale - .05),
          icon: Icon(Icons.text_decrease_rounded, color: c.accInk),
        ),
        Expanded(
          child: Slider(
            value: p.textScale,
            min: Progress.minTextScale,
            max: Progress.maxTextScale,
            divisions: ((Progress.maxTextScale - Progress.minTextScale) * 20).round(),
            activeColor: c.btn,
            label: '%${(p.textScale * 100).round()}',
            onChanged: ayarla,
          ),
        ),
        IconButton(
          key: const ValueKey('yazi-buyut'),
          tooltip: tr('Büyüt'),
          onPressed: p.textScale >= Progress.maxTextScale ? null : () => ayarla(p.textScale + .05),
          icon: Icon(Icons.text_increase_rounded, color: c.accInk),
        ),
        SizedBox(
          width: 58,
          child: Text('%${(p.textScale * 100).round()}', textAlign: TextAlign.end, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        ),
      ]),
      Wrap(spacing: 8, runSpacing: 6, children: [
        for (final (v, ad) in const [(.9, 'Küçük'), (1.0, 'Normal'), (1.15, 'Büyük'), (1.3, 'Çok büyük'), (1.6, 'En büyük')])
          ChoiceChip(
            label: Text(tr(ad)),
            selected: (p.textScale - v).abs() < .01,
            onSelected: (_) => ayarla(v),
          ),
      ]),
    ]);
  }
}


/// Okuma ekranlarında (mevzuat, konu anlatımı) "Aa" düğmesi: punto ve yazı
/// tipini sayfadan çıkmadan değiştirir.
class YaziAyariDugmesi extends StatelessWidget {
  const YaziAyariDugmesi({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
        key: const ValueKey('yazi-ayari'),
        tooltip: tr('Yazı tipi ve punto'),
        icon: const Icon(Icons.format_size_rounded),
        onPressed: () => yaziAyariAc(context),
      );
}

Future<void> yaziAyariAc(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          child: Builder(builder: (ctx) {
            final p = ProgressScope.of(ctx);
            final c = ctx.c;
            return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Yazı boyutu (punto)'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
              const SizedBox(height: 6),
              const YaziBoyutuAyari(),
              const SizedBox(height: 14),
              Text(tr('Yazı tipi'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
              const SizedBox(height: 6),
              SizedBox(
                height: 44,
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  // Seçili yazı tipi başta görünsün (kütüphaneden seçilen dahil).
                  for (final f in [AppFonts.of(p.font), ...AppFonts.bundled.where((f) => f.key != AppFonts.of(p.font).key)])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(f.name, style: TextStyle(fontFamily: FontDownloads.isRegistered(f) ? f.family : null)),
                        selected: p.font == f.key,
                        onSelected: (_) => p.setFont(f.key),
                      ),
                    ),
                  ActionChip(
                    key: const ValueKey('yazi-kutuphane'),
                    avatar: const Icon(Icons.font_download_outlined, size: 18),
                    label: Text(tr('Daha fazla: kütüphane')),
                    onPressed: () => openFontLibrary(ctx, p.font, p.setFont),
                  ),
                ]),
              ),
              const SizedBox(height: 10),
              Text(
                tr('Polis, kolluk görevlisini görünce durdu; gözaltı süresi yirmi dört saattir.'),
                style: TextStyle(fontSize: 15.5, height: p.lineHeight, color: c.ink),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReadingSettingsScreen()));
                  },
                  icon: const Icon(Icons.tune_rounded),
                  label: Text(tr('Tüm okuma ayarları')),
                ),
              ),
            ]);
          }),
        ),
      ),
    );
