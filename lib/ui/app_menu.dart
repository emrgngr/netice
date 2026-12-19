/// Hamburger menü: uygulamadaki her özellik, gruplar hâlinde, tek yerde.
///
/// Liste aramayla aynıdır ([menuGroups] → featureEntries): aramaya eklenen
/// her özellik menüde de kendiliğinden görünür. Günlük iş alt sekmelerde ve
/// pano kısayollarında kalır; menü "her şey nerede?" sorusunun cevabıdır.
library;

import 'package:material_ui/material_ui.dart';

import '../core/search.dart';
import '../main.dart' show StoreScope;
import '../l10n/l10n.dart';
import 'search_ui.dart';
import 'section_icons.dart' show GlossyIcon;
import 'other_sites.dart';
import 'social_links.dart';
import 'theme.dart';
import 'widgets.dart';

/// Ana sayfanın sol üstündeki hamburger düğmesi (telefon).
class MenuButton extends StatelessWidget {
  final SearchTab? onTab;
  const MenuButton({super.key, this.onTab});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final d = NDesign.current;
    return Tooltip(
      message: tr('Tüm menü'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: (dark ? Colors.black : NColors.ink).withValues(alpha: dark ? 0.3 : 0.07), blurRadius: 18, offset: const Offset(0, 6)),
          ],
        ),
        child: Material(
          color: dark ? d.surfaceDark : d.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: dark ? Colors.white12 : NColors.ink.withValues(alpha: 0.08)),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => AppMenuDrawer.open(context, onTab: onTab),
            child: SizedBox.square(
              dimension: 54,
              child: Icon(Icons.menu_rounded, size: 26, color: dark ? NColors.nightInk : NColors.ink),
            ),
          ),
        ),
      ),
    );
  }
}

class AppMenuDrawer extends StatefulWidget {
  /// Menüyü açan sayfa: seçilen özellik buradan açılır.
  final BuildContext origin;
  final SearchTab? onTab;
  const AppMenuDrawer({super.key, required this.origin, this.onTab});

  /// Soldan kayarak açılır; telefonda ekranın çoğunu, bilgisayarda 420 px kaplar.
  static Future<void> open(BuildContext context, {SearchTab? onTab}) => showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: tr('Kapat'),
    barrierColor: NColors.ink.withValues(alpha: 0.45),
    transitionDuration: const Duration(milliseconds: 230),
    pageBuilder: (_, _, _) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: AppMenuDrawer(origin: context, onTab: onTab),
    ),
    transitionBuilder: (ctx, a, _, child) {
      final rtl = Directionality.of(ctx) == TextDirection.rtl;
      return SlideTransition(
        position: Tween(begin: Offset(rtl ? 1 : -1, 0), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      );
    },
  );

  /// Testler ve önizleme için başlangıç sorgusu.
  static String? debugQuery;

  @override
  State<AppMenuDrawer> createState() => _AppMenuDrawerState();
}

class _AppMenuDrawerState extends State<AppMenuDrawer> {
  late final _q = TextEditingController(text: AppMenuDrawer.debugQuery ?? '');
  late final _groups = menuGroups();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _go(SearchEntry e) async {
    Navigator.pop(context);
    final o = widget.origin;
    if (o.mounted) await openSearchEntry(o, e, onTab: widget.onTab);
  }

  Future<void> _search() async {
    Navigator.pop(context);
    final o = widget.origin;
    if (o.mounted) await openSearch(o, onTab: widget.onTab, query: _q.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final d = NDesign.current;
    final size = MediaQuery.sizeOf(context);
    final width = size.width < 480 ? size.width * 0.9 : 420.0;
    final ink = dark ? NColors.nightInk : NColors.ink;
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.62 : 0.55);
    final words = searchWords(_q.text);
    // Grup adı da aranır: "ayarlar" yazınca Ayarlar grubunun tamamı gelir.
    bool hit(MenuGroupId g, SearchEntry e) =>
        words.isEmpty || e.score(words) != null || SearchEntry(SearchKind.feature, g.title).score(words) != null;
    final shown = [
      for (final (g, items) in _groups) (g, [for (final e in items) if (hit(g, e)) e]),
    ].where((x) => x.$2.isNotEmpty).toList();
    final total = _groups.fold<int>(0, (n, g) => n + g.$2.length);

    return Material(
      color: dark ? d.bgDark : d.bg,
      elevation: 12,
      borderRadius: const BorderRadiusDirectional.horizontal(end: Radius.circular(28)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: width,
        height: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Üst panel: koyu gradyan, yazılar beyaz.
            Container(
              decoration: BoxDecoration(gradient: NDesign.heroGradient(dark)),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 8, 18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(children: [
                      const AppLogo(size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(tr('Tüm menü'),
                              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3)),
                          Text(tr('{0} özellik, tek yerde', [total]),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 12.5)),
                        ]),
                      ),
                      IconButton(
                        tooltip: tr('Kapat'),
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: Colors.white),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 12),
                      child: TextField(
                        controller: _q,
                        onChanged: (_) => setState(() {}),
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) {
                          if (shown.length == 1 && shown.first.$2.length == 1) {
                            _go(shown.first.$2.first);
                          } else if (_q.text.trim().isNotEmpty) {
                            _search();
                          }
                        },
                        style: const TextStyle(color: NColors.ink, fontSize: 15),
                        cursorColor: NColors.ink,
                        decoration: InputDecoration(
                          hintText: tr('Menüde ara'),
                          hintStyle: const TextStyle(color: Color(0xFF6B7391)),
                          prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF6B7391)),
                          suffixIcon: _q.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: tr('Temizle'),
                                  onPressed: () => setState(_q.clear),
                                  icon: const Icon(Icons.close_rounded, color: Color(0xFF6B7391), size: 20),
                                ),
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
            Expanded(
              child: SafeArea(
                top: false,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 20),
                  children: [
                    if (_q.text.trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: _Panel(
                          dark: dark,
                          children: [
                            _Row(
                              icon: const GlossyIcon(Icons.manage_search_rounded, Color(0xFF34D399), Color(0xFF047857), size: 34),
                              title: tr('"{0}" için her yerde ara', [_q.text.trim()]),
                              subtitle: tr('Öğrenciler, sınavlar, sorular, notlar ve yardım'),
                              ink: ink,
                              muted: muted,
                              onTap: _search,
                            ),
                          ],
                        ),
                      ),
                    for (final (g, items) in shown) ...[
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(10, 16, 10, 8),
                        child: Row(children: [
                          Icon(g.icon, size: 16, color: muted),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(g.title.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: muted, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                          ),
                        ]),
                      ),
                      _Panel(dark: dark, children: [
                        for (final e in items)
                          _Row(
                            icon: featureIcon(e, size: 34),
                            title: e.title,
                            subtitle: e.subtitle,
                            ink: ink,
                            muted: muted,
                            onTap: () => _go(e),
                          ),
                      ]),
                    ],
                    if (shown.isEmpty && _q.text.trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 20, 12, 0),
                        child: Text(tr('Menüde bulunamadı. Yukarıdaki satırla her yerde arayın.'), style: TextStyle(color: muted)),
                      ),
                    // Diğer sitelerimiz (Çook Tatlı Hayat, SepetMix); Pro'da yok.
                    if (_q.text.trim().isEmpty) OtherSitesMenu(hidden: StoreScope.of(context).adFree),
                    const SizedBox(height: 16),
                    const SocialLinks(showTitle: false, size: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bir grubun satırlarını taşıyan yuvarlak panel.
class _Panel extends StatelessWidget {
  final bool dark;
  final List<Widget> children;
  const _Panel({required this.dark, required this.children});

  @override
  Widget build(BuildContext context) {
    final d = NDesign.current;
    return Container(
      decoration: BoxDecoration(
        color: dark ? d.surfaceDark : d.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: dark ? d.outlineDark : d.outline),
        boxShadow: [
          if (!dark && d.shadow > 0) BoxShadow(color: NDesign.current.shadowTint.withValues(alpha: 0.06), blurRadius: 18, offset: const Offset(0, 6)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, indent: 62, color: dark ? d.outlineDark : d.outline),
            children[i],
          ],
        ]),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  final Color ink;
  final Color muted;
  final VoidCallback onTap;
  const _Row({required this.icon, required this.title, required this.subtitle, required this.ink, required this.muted, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 10, 10),
      child: Row(children: [
        icon,
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: ink, fontSize: 14.5, fontWeight: FontWeight.w700)),
            if (subtitle.isNotEmpty)
              Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: muted, fontSize: 12.5)),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: muted, size: 20),
      ]),
    ),
  );
}
