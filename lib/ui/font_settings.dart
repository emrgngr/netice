import 'package:material_ui/material_ui.dart';

import '../core/fonts.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'school_screen.dart';
import 'theme.dart';
import 'widgets.dart';

/// Ayarlar > Görünüm: uygulamanın yazı tipi ve yazı boyutu, belgelerin yazı tipi.
/// Seçimler kaydedilir; uygulama her açılışta seçilen yazıyla açılır.
class FontSettingsCard extends StatelessWidget {
  const FontSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final scale = store.uiTextScale;
    final i = AppTextSize.values.indexOf(scale);
    final docFont = AppFont.of(store.school.fontFamily);
    final uiFont = AppFont.of(store.uiFont);
    Widget head(IconData icon, String title, String sub) => Row(children: [
          IconBadge(icon, color: NColors.emerald),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(sub, style: TextStyle(fontSize: 13, color: muted)),
            ]),
          ),
        ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Card(
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            head(Icons.font_download_outlined, tr('Yazı tipi'), tr('Seçtiğiniz yazı kaydedilir; uygulama hep bu yazıyla açılır')),
            const SizedBox(height: 14),
            FontPicker(selected: store.uiFont, onSelected: store.setUiFont),
            const SizedBox(height: 18),
            head(Icons.format_size_rounded, tr('Yazı boyutu'), tr('Bütün ekranlardaki yazıları büyütür ya da küçültür')),
            const SizedBox(height: 10),
            Row(children: [
              IconButton.filledTonal(
                tooltip: tr('Küçült'),
                onPressed: i <= 0 ? null : () => store.setUiTextScale(AppTextSize.values[i - 1]),
                icon: const Icon(Icons.text_decrease_rounded),
              ),
              Expanded(
                child: Column(children: [
                  Text(AppTextSize.label(scale), textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    for (var k = 0; k < AppTextSize.values.length; k++)
                      GestureDetector(
                        onTap: () => store.setUiTextScale(AppTextSize.values[k]),
                        child: Container(
                          width: 10.0 + k * 2,
                          height: 10.0 + k * 2,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: k <= i ? NColors.emerald : t.colorScheme.outlineVariant,
                          ),
                        ),
                      ),
                  ]),
                ]),
              ),
              IconButton.filledTonal(
                tooltip: tr('Büyüt'),
                onPressed: i >= AppTextSize.values.length - 1 ? null : () => store.setUiTextScale(AppTextSize.values[i + 1]),
                icon: const Icon(Icons.text_increase_rounded),
              ),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Önizleme'), style: TextStyle(fontSize: 12, color: muted, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(tr('Matematik sınavı · 9-A'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                Text(tr('Ayşe Yılmaz 20 sorunun 17\'sini doğru yaptı. Başarı: %85'), style: const TextStyle(fontSize: 14)),
              ]),
            ),
          ]),
        ),
      ),
      const SizedBox(height: 10),
      Card(
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            head(Icons.description_outlined, tr('Belgelerin yazı tipi'),
                tr('Kitapçık, rapor, karne, not listesi ve Word belgeleri bu yazıyla basılır')),
            const SizedBox(height: 14),
            FontPicker(
              selected: store.school.fontFamily,
              onSelected: (k) => store.setSchool(store.school.copyWith(fontFamily: k)),
            ),
            if (docFont.key != uiFont.key) ...[
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => store.setSchool(store.school.copyWith(fontFamily: uiFont.key)),
                  icon: const Icon(Icons.sync_alt_rounded),
                  label: Text(tr('Uygulamadaki yazıyı ({0}) belgelerde de kullan', [uiFont.shortName])),
                ),
              ),
            ],
            const Divider(height: 20),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.format_size_rounded),
              title: Text(tr('Başlık ve imza puntosu, kalın, eğik, altı çizili')),
              subtitle: Text(tr('Kurum bilgileri > Yazı stili. Kitapçığın soru puntosu kitapçık oluştururken seçilir.')),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SchoolScreen())),
            ),
          ]),
        ),
      ),
    ]);
  }
}

/// Yazı tiplerini kendi yazılarıyla gösteren seçim kartları.
class FontPicker extends StatelessWidget {
  const FontPicker({super.key, required this.selected, required this.onSelected, this.extra});

  final String selected;
  final ValueChanged<String> onSelected;

  /// İsteğe bağlı ilk seçenek (ör. kitapçıkta "Kurum yazı tipi"): (anahtar, ad).
  final (String, String)? extra;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    Widget tile(String key, String name, String? family, String hint) {
      final on = key == selected;
      // Yeşil zeminde yazı daima beyaz.
      final ink = on ? Colors.white : t.colorScheme.onSurface;
      return Semantics(
        selected: on,
        button: true,
        child: Material(
          color: on ? (dark ? const Color(0xFF0E9F6E) : NColors.emerald) : t.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: on ? Colors.transparent : t.colorScheme.outlineVariant, width: 1.2),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onSelected(key),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text('Aa Şğ',
                          maxLines: 1,
                          style: TextStyle(fontFamily: family, fontSize: 22, fontWeight: FontWeight.w700, color: ink, height: 1.1)),
                    ),
                  ),
                  if (on) const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                ]),
                const SizedBox(height: 4),
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontFamily: family, fontWeight: FontWeight.w700, color: ink)),
                Text(hint,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11.5, height: 1.25, color: on ? Colors.white : ink.withValues(alpha: 0.65))),
              ]),
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth >= 720 ? 4 : (c.maxWidth >= 430 ? 3 : 2);
      final w = (c.maxWidth - (cols - 1) * 10) / cols;
      return Wrap(spacing: 10, runSpacing: 10, children: [
        if (extra != null)
          SizedBox(width: w, child: tile(extra!.$1, extra!.$2, null, tr('Kurum bilgilerinde seçilen yazı'))),
        for (final f in AppFont.all) SizedBox(width: w, child: tile(f.key, f.shortName, f.family, f.hint)),
      ]);
    });
  }
}

/// Punto seçici: − / + düğmeleri (0,5 pt adım) ve ortada değer.
class PointStepper extends StatelessWidget {
  const PointStepper({super.key, required this.label, required this.value, required this.min, required this.max, required this.onChanged});

  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final v = value;
    return Row(children: [
      Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
      IconButton(
          tooltip: tr('Küçült'),
          onPressed: v <= min ? null : () => onChanged((v - 0.5).clamp(min, max)),
          icon: const Icon(Icons.remove_circle_outline)),
      SizedBox(
          width: 64,
          child: Text(tr('{0} pt', [v % 1 == 0 ? v.toInt() : fmt1(v)]),
              textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800))),
      IconButton(
          tooltip: tr('Büyüt'),
          onPressed: v >= max ? null : () => onChanged((v + 0.5).clamp(min, max)),
          icon: const Icon(Icons.add_circle_outline)),
    ]);
  }
}
