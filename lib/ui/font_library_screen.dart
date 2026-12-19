import 'package:material_ui/material_ui.dart';
import 'widgets.dart' show FitText;

import '../core/font_downloads.dart';
import '../core/fonts.dart';
import '../l10n/l10n.dart';
import 'font_settings.dart' show fontGroups, fontMatches, prepareFont;
import 'theme.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Yazı tipi kütüphanesi: uygulamayla gelen yazı tipleri ve Google Fonts'taki
/// 1.700'ü aşkın açık lisanslı yazı tipi. Arama, grup ve dil süzgeci vardır;
/// internetten gelen bir yazı tipi seçilince bir kez indirilir.
class FontLibraryScreen extends StatefulWidget {
  const FontLibraryScreen({super.key, required this.selected});

  final String selected;

  /// Seçilen yazı tipinin anahtarını döndürür (vazgeçilirse null).
  static Future<String?> pick(BuildContext context, {required String selected}) =>
      Navigator.of(context).push<String>(MaterialPageRoute(builder: (_) => FontLibraryScreen(selected: selected)));

  @override
  State<FontLibraryScreen> createState() => _FontLibraryScreenState();
}

class _FontLibraryScreenState extends State<FontLibraryScreen> {
  final _search = TextEditingController();
  List<AppFont> _online = FontCatalog.loaded;
  Set<String> _downloaded = {};
  String? _group;
  bool _langOnly = true;
  String _source = 'all'; // all, device, downloaded

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await FontCatalog.load();
    final got = await FontDownloads.downloadedNames();
    // İndirilmiş olanlar önizlemede kendi yazısıyla görünsün.
    for (final f in list) {
      if (got.contains(FontDownloads.safeName(f.name))) await FontDownloads.register(f);
    }
    if (mounted) {
      setState(() {
        _online = list;
        _downloaded = got;
      });
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _isDownloaded(AppFont f) => f.online && _downloaded.contains(FontDownloads.safeName(f.name));

  Future<void> _choose(AppFont f) async {
    if (!await prepareFont(context, f)) return;
    if (mounted) Navigator.of(context).pop(f.key);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final green = dark ? const Color(0xFF0E9F6E) : NColors.emerald;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    final q = _search.text.trim().toLowerCase();
    final lang = L10n.code;
    final all = [...AppFont.bundled, ..._online];
    final list = [
      for (final f in all)
        if ((!_langOnly || f.supports(lang)) &&
            fontMatches(f, _group) &&
            (q.isEmpty || f.name.toLowerCase().contains(q)) &&
            switch (_source) {
              'device' => !f.online,
              'downloaded' => _isDownloaded(f),
              _ => true,
            })
          f,
    ];
    final langName = AppLanguage.all.firstWhere((l) => l.code == lang, orElse: () => AppLanguage.all.first).name;
    Widget chip(String label, bool on, VoidCallback tap) => Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: ChoiceChip(
            label: Text(label),
            selected: on,
            showCheckmark: false,
            selectedColor: green,
            labelStyle: TextStyle(fontWeight: FontWeight.w700, color: on ? Colors.white : t.colorScheme.onSurface),
            onSelected: (_) => tap(),
          ),
        );
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.fonts),
      appBar: AppBar(
        title: FitText(tr('Yazı tipi kütüphanesi'), maxLines: 2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: tr('Yazı tipi ara'), hintMaxLines: 8,
                isDense: true,
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: tr('Temizle'),
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => setState(() => _search.clear()),
                      ),
              ),
            ),
          ),
        ),
      ),
      body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(children: [
            for (final (g, label) in fontGroups()) chip(label, _group == g, () => setState(() => _group = g)),
          ]),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Row(children: [
            chip(tr('Her yerden'), _source == 'all', () => setState(() => _source = 'all')),
            chip(tr('Cihazda hazır'), _source == 'device', () => setState(() => _source = 'device')),
            chip(tr('İndirdiklerim'), _source == 'downloaded', () => setState(() => _source = 'downloaded')),
          ]),
        ),
        SwitchListTile(
          value: _langOnly,
          onChanged: (v) => setState(() => _langOnly = v),
          title: Text(tr('Yalnız {0} harflerini taşıyanlar', [langName])),
          subtitle: Text(tr('{0} yazı tipi', [list.length])),
        ),
        const Divider(height: 1),
        Expanded(
          child: list.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(tr('Aramaya uyan yazı tipi yok.'), textAlign: TextAlign.center, style: TextStyle(color: muted)),
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.only(bottom: 24 + MediaQuery.paddingOf(context).bottom),
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final f = list[i];
                    final on = f.key == widget.selected;
                    final ready = FontDownloads.isRegistered(f);
                    final status = !f.online
                        ? tr('Cihazda hazır')
                        : _isDownloaded(f)
                            ? tr('İndirildi')
                            : tr('İnternetten bir kez indirilir');
                    return ListTile(
                      selected: on,
                      onTap: () => _choose(f),
                      leading: SizedBox(
                        width: 64,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(fontSample(),
                              style: TextStyle(fontFamily: ready ? f.family : null, fontSize: 22, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      title: Text(f.name, style: TextStyle(fontFamily: ready ? f.family : null, fontSize: 17)),
                      subtitle: Text('${f.easy ? '${tr('Kolay okunur')} · ' : ''}${f.category.label} · $status',
                          style: TextStyle(color: muted, fontSize: 12.5)),
                      trailing: on
                          ? Icon(Icons.check_circle_rounded, color: green)
                          : (f.online && !_isDownloaded(f) ? Icon(Icons.cloud_download_outlined, color: muted) : null),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}
