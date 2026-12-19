// Ayarlar > Belgelerdeki mağaza rozetleri: belgelerin (rapor, karne,
// kitapçık, optik form, Word) altındaki resmî App Store, Google Play,
// Microsoft Store ve Mac App Store rozetleri ile indirme karekodu.
import 'package:material_ui/material_ui.dart';

import '../core/doc_badges.dart';
import '../core/legal.dart';
import '../core/pro.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'ad_slot.dart' show AdQr, AdBannerBar;
import 'download_links.dart' show StoreBadge;
import 'pro_screen.dart';
import 'theme.dart';
import 'widgets.dart';
import '../core/ads.dart';

/// Ayarlar listesindeki giriş kartı.
class DocBadgesEntryCard extends StatelessWidget {
  const DocBadgesEntryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final p = store.docBadgesEffective;
    final n = p.visibleStores.length;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        key: const Key('belge_rozetleri'),
        leading: const IconBadge(Icons.storefront_rounded, color: NColors.emerald),
        title: Text(tr('Belgelerdeki mağaza rozetleri'), style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(p.enabled
            ? (p.qr ? tr('Açık · {0} mağaza · karekod', [n]) : tr('Açık · {0} mağaza', [n]))
            : tr('Kapalı')),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DocBadgesScreen())),
      ),
    );
  }
}

class DocBadgesScreen extends StatelessWidget {
  const DocBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final p = store.docBadges;
    final eff = store.docBadgesEffective;
    final free = !store.adFree;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    void set(DocBadgePrefs v) => store.setDocBadges(v);

    Future<void> needPro() async {
      await requirePro(context, ProFeature.noAds);
      if (context.mounted && !StoreScope.of(context).adFree) {
        toast(context, tr('Rozetler Pro abonelikle kapatılabilir. Ücretsiz sürümde açık kalır.'));
      }
    }

    Widget chips<T>(String title, List<(T, String)> items, T value, void Function(T) on, {String? note}) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            if (note != null) Text(note, style: TextStyle(fontSize: 12.5, color: muted)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (v, label) in items)
                ChoiceChip(label: Text(label), selected: value == v, onSelected: (_) => on(v)),
            ]),
          ]),
        );

    Widget lockedSwitch({required Key key, required IconData icon, required String title, required String subtitle, required bool value, required void Function(bool) onChanged}) =>
        SwitchListTile(
          key: key,
          secondary: IconBadge(icon, color: NColors.emerald),
          value: free ? true : value,
          onChanged: (v) => free && !v ? needPro() : onChanged(v),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitle),
        );

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.docBadges),
      appBar: AppBar(title: FitText(tr('Belgelerdeki mağaza rozetleri'), maxLines: 2)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 40), children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
          child: Text(
            tr('Netice\'nin hazırladığı raporların, karnelerin, kitapçıkların ve optik formların altına resmî mağaza rozetleri ve indirme karekodu konur. Belgeyi gören meslektaşlarınız rozete dokunarak ya da karekodu okutarak Netice\'yi indirebilir.'),
            style: TextStyle(color: muted, height: 1.4),
          ),
        ),
        _Preview(prefs: eff),
        const SizedBox(height: 12),
        if (free)
          Card(
            color: NColors.emerald,
            child: ListTile(
              leading: const Icon(Icons.workspace_premium_rounded, color: Colors.white),
              // Yeşil zeminde yazı beyaz.
              title: Text(tr('Ücretsiz sürümde rozetler açık kalır'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              subtitle: Text(tr('Pro ile kapatabilirsiniz. Görünümü ve mağazaları şimdi de seçebilirsiniz.'),
                  style: const TextStyle(color: Colors.white)),
              onTap: needPro,
            ),
          ),
        SectionTitle(tr('Nerede görünsün')),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            lockedSwitch(
              key: const Key('rozet_acik'),
              icon: Icons.storefront_rounded,
              title: tr('Belgelerde mağaza rozetleri'),
              subtitle: tr('Kapatılırsa hiçbir belgede rozet ve karekod olmaz'),
              value: p.enabled,
              onChanged: (v) => set(p.copyWith(enabled: v)),
            ),
            if (eff.enabled) ...[
              const Divider(height: 1),
              lockedSwitch(
                key: const Key('rozet_belgeler'),
                icon: Icons.description_outlined,
                title: tr('Raporlar, karneler ve kitapçıklar'),
                subtitle: tr('Sınav raporu, karne, başarı belgesi, soru kitapçığı ve diğer PDF\'ler (sonuç etiketleri hariç)'),
                value: p.documents,
                onChanged: (v) => set(p.copyWith(documents: v)),
              ),
              const Divider(height: 1),
              lockedSwitch(
                key: const Key('rozet_formlar'),
                icon: Icons.grid_on_rounded,
                title: tr('Optik formlar ve cevap anahtarı'),
                subtitle: tr('Alt köşe kareleri arasına, okuma alanının dışına; yalnız yayındaki mağazalar'),
                value: p.forms,
                onChanged: (v) => set(p.copyWith(forms: v)),
              ),
              const Divider(height: 1),
              lockedSwitch(
                key: const Key('rozet_word'),
                icon: Icons.article_outlined,
                title: tr('Word belgeleri'),
                subtitle: tr('Word\'e aktarılan rapor ve kitapçıkların alt bilgisinde'),
                value: p.word,
                onChanged: (v) => set(p.copyWith(word: v)),
              ),
            ],
          ]),
        ),
        if (eff.enabled) ...[
          SectionTitle(tr('Mağazalar')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              for (final s in storeLinks)
                CheckboxListTile(
                  key: Key('rozet_${s.id}'),
                  value: p.stores.contains(s.id),
                  onChanged: (v) {
                    final next = {...p.stores};
                    v == true ? next.add(s.id) : next.remove(s.id);
                    set(p.copyWith(stores: next));
                  },
                  title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(s.live ? tr('Yayında') : tr('Yakında')),
                  secondary: SizedBox(width: 96, child: FittedBox(fit: BoxFit.scaleDown, child: StoreBadge(kind: s.id, name: s.name, height: 30))),
                ),
              const Divider(height: 1),
              chips<String>(
                tr('Henüz yayında olmayan mağazalar'),
                [('soon', tr('"Yakında" yazısıyla göster')), ('hide', tr('Gizle'))],
                p.upcoming,
                (v) => set(p.copyWith(upcoming: v)),
                note: tr('Yakında olan rozet indirme sayfamıza gider.'),
              ),
            ]),
          ),
          SectionTitle(tr('Görünüm')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SwitchListTile(
                key: const Key('rozet_karekod'),
                secondary: const IconBadge(Icons.qr_code_2_rounded, color: NColors.emerald),
                value: p.qr,
                onChanged: (v) => set(p.copyWith(qr: v)),
                title: Text(tr('İndirme karekodu'), style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(tr('Okutan kişi cihazına uygun mağazaya gider ({0})', [downloadPageUrl.replaceFirst(RegExp(r'^https?://(www\.)?'), '')])),
              ),
              const Divider(height: 1),
              SwitchListTile(
                key: const Key('rozet_slogan'),
                secondary: const IconBadge(Icons.short_text_rounded, color: NColors.emerald),
                value: p.slogan,
                onChanged: (v) => set(p.copyWith(slogan: v)),
                title: Text(tr('"Netice ile hazırlandı" yazısı'), style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(tr('Rozetlerin üstünde kısa tanıtım satırı')),
              ),
              const Divider(height: 1),
              chips<String>(tr('Şerit'), [('line', tr('Sade çizgi')), ('box', tr('Açık kutu')), ('band', tr('Yeşil bant'))], p.style,
                  (v) => set(p.copyWith(style: v))),
              const Divider(height: 1),
              chips<String>(
                tr('Rozet boyu'),
                [
                  ('mini', tr('Küçük (6 mm)')),
                  ('small', tr('Orta (8 mm)')),
                  ('normal', tr('Normal (10 mm)')),
                  ('large', tr('Büyük (12 mm)')),
                  ('xlarge', tr('Çok büyük (14 mm)')),
                ],
                p.size,
                (v) => set(p.copyWith(size: v)),
                note: tr('Küçük ve orta boyda yazı, karekod ve rozetler tek satırda durur. Apple basılı belgede 10 mm ve üstünü önerir. Sığmayan rozet alt satıra geçer.'),
              ),
              const Divider(height: 1),
              chips<String>(tr('Hiza'), [('start', tr('Solda')), ('center', tr('Ortada')), ('end', tr('Sağda'))], p.align,
                  (v) => set(p.copyWith(align: v))),
              const Divider(height: 1),
              chips<String>(
                tr('Çok sayfalı belgelerde'),
                [('every', tr('Her sayfada')), ('first', tr('Yalnız ilk sayfada')), ('last', tr('Yalnız son sayfada'))],
                p.pages,
                (v) => set(p.copyWith(pages: v)),
              ),
            ]),
          ),
        ],
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
          child: Text(
            tr('Rozetler mağazaların resmî dosyalarıdır ve belgenin dilinde basılır; renkleri ve oranları değiştirilmez. App Store rozeti, Apple\'ın kuralı gereği her zaman ilk sıradadır.'),
            style: TextStyle(color: muted, fontSize: 12.5, height: 1.4),
          ),
        ),
        if (!free && !p.enabled)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: OutlinedButton.icon(
              onPressed: () => set(const DocBadgePrefs()),
              icon: const Icon(Icons.restart_alt_rounded),
              label: Text(tr('Varsayılana dön')),
            ),
          ),
      ]),
    );
  }
}

/// Şeridin uygulama içi kabaca önizlemesi (belgede aynı sırayla basılır).
class _Preview extends StatelessWidget {
  final DocBadgePrefs prefs;
  const _Preview({required this.prefs});

  @override
  Widget build(BuildContext context) {
    final p = prefs;
    final band = p.style == 'band';
    final ink = band ? Colors.white : NColors.ink;
    final soon = [for (final s in p.visibleStores) if (!s.live) s.name];
    final align = switch (p.align) { 'start' => WrapAlignment.start, 'center' => WrapAlignment.center, _ => WrapAlignment.end };
    final h = 22.0 * p.heightMm / 10;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        // Önizleme kâğıt gibi her temada beyaz.
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: !p.enabled
          ? Text(tr('Belgelerde rozet yok.'), style: const TextStyle(color: Colors.black54))
          : Container(
              padding: p.style == 'line' ? const EdgeInsets.only(top: 8) : const EdgeInsets.all(8),
              decoration: switch (p.style) {
                'box' => BoxDecoration(color: const Color(0xFFF6F8FA), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE5E7EB))),
                'band' => BoxDecoration(color: NColors.emerald, borderRadius: BorderRadius.circular(8)),
                _ => const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
              },
              child: Row(children: [
                if (p.qr) ...[
                  Container(width: h * 1.3, height: h * 1.3, color: Colors.white, padding: const EdgeInsets.all(2), child: AdQr(downloadPageUrl)),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Column(crossAxisAlignment: switch (p.align) { 'start' => CrossAxisAlignment.start, 'center' => CrossAxisAlignment.center, _ => CrossAxisAlignment.end }, children: [
                    if (p.slogan)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text.rich(
                          TextSpan(style: TextStyle(fontSize: 10, color: band ? Colors.white : Colors.black54), children: [
                            TextSpan(text: tr('Netice ile hazırlandı'), style: TextStyle(fontWeight: FontWeight.w800, color: ink)),
                            TextSpan(text: '  ·  ${tr('Ücretsiz indirin')}'),
                            if (soon.isNotEmpty) TextSpan(text: '  ·  ${tr('Yakında: {0}', [soon.join(', ')])}', style: TextStyle(fontWeight: FontWeight.w700, color: ink)),
                          ]),
                          maxLines: 2,
                          textAlign: switch (p.align) { 'start' => TextAlign.start, 'center' => TextAlign.center, _ => TextAlign.end },
                        ),
                      ),
                    Wrap(alignment: align, spacing: h / 4, runSpacing: h / 4, children: [
                      for (final s in p.visibleStores) StoreBadge(kind: s.id, name: s.name, height: h),
                    ]),
                  ]),
                ),
              ]),
            ),
    );
  }
}
