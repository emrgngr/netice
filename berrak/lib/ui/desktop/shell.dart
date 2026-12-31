import 'package:material_ui/material_ui.dart';

import '../../core/app_info.dart';
import '../../core/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'box_page.dart';
import 'files_page.dart';
import 'home_page.dart';
import 'junk_page.dart';
import 'report_page.dart';
import 'settings_page.dart';

const pages = [
  ('Ana sayfa', Icons.home_rounded),
  ('Önbellek temizliği', Icons.auto_awesome),
  ('Dosyalarım', Icons.folder_copy_rounded),
  ('Geri getirme kutusu', Icons.settings_backup_restore_rounded),
  ('Raporlar', Icons.description_rounded),
  ('Ayarlar', Icons.tune_rounded),
];

class DesktopShell extends StatefulWidget {
  final AppState state;
  final int initial;
  const DesktopShell({super.key, required this.state, this.initial = 0});
  @override
  State<DesktopShell> createState() => _DesktopShellState();
}

class _DesktopShellState extends State<DesktopShell> {
  late int page = widget.initial;
  void go(int i) => setState(() => page = i);

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final wide = MediaQuery.sizeOf(context).width >= 1020;
    return Scaffold(
      body: SafeArea(
        child: Row(children: [
          _Menu(page: page, wide: wide, boxCount: s.box.items.length, onGo: go),
          Expanded(
            child: ListenableBuilder(
              listenable: s,
              builder: (_, _) => switch (page) {
                0 => HomePage(s, go),
                1 => JunkPage(s, go),
                2 => FilesPage(s, go),
                3 => BoxPage(s),
                4 => ReportPage(s),
                _ => SettingsPage(s),
              },
            ),
          ),
        ]),
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  final int page, boxCount;
  final bool wide;
  final ValueChanged<int> onGo;
  const _Menu({required this.page, required this.wide, required this.boxCount, required this.onGo});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Container(
      width: wide ? 262 : 84,
      decoration: BoxDecoration(color: c.card, border: Border(right: BorderSide(color: c.line))),
      padding: const EdgeInsets.fromLTRB(14, 22, 14, 18),
      child: Column(children: [
        Row(mainAxisAlignment: wide ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
          Image.asset('assets/brand/simge.png', width: 46, cacheWidth: 140),
          if (wide) ...[
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Netice', style: ts(22, c.ink, FontWeight.w800, 1.1)),
              Text(appWord, style: ts(11.5, c.em, FontWeight.w800, 1.5).copyWith(letterSpacing: 4)),
            ]),
          ],
        ]),
        const SizedBox(height: 26),
        Expanded(
          child: ListView(children: [
            for (var i = 0; i < pages.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Tooltip(
                  message: wide ? '' : pages[i].$1,
                  child: Material(
                    color: page == i ? c.btn : Colors.transparent, borderRadius: BorderRadius.circular(18),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => onGo(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                        child: Row(children: [
                          Expanded(
                            flex: wide ? 0 : 1,
                            child: Icon(pages[i].$2, size: 23, color: page == i ? Colors.white : c.sub),
                          ),
                          if (wide) ...[
                            const SizedBox(width: 13),
                            Expanded(
                                child: Text(pages[i].$1,
                                    style: ts(15, page == i ? Colors.white : c.ink, FontWeight.w700, 1.2))),
                            if (i == 3 && boxCount > 0)
                              Text('$boxCount',
                                  style: ts(13, page == i ? Colors.white : c.em, FontWeight.w800)),
                          ],
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        if (wide)
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: c.emSoft, borderRadius: BorderRadius.circular(20)),
            child: Row(children: [
              Icon(Icons.verified_user_rounded, color: c.em, size: 22),
              const SizedBox(width: 11),
              Expanded(
                  child: Text('Dosyalarınız bu bilgisayardan çıkmaz. Siz onaylamadan hiçbir şey silinmez.',
                      style: ts(12.5, c.ink, FontWeight.w600))),
            ]),
          ),
      ]),
    );
  }
}

/// Sayfa gövdesi: ortalanmış, kaydırılan içerik ve isteğe bağlı alt çubuk.
class PageBody extends StatelessWidget {
  final List<Widget> children;
  final Widget? bar;
  const PageBody({super.key, required this.children, this.bar});
  @override
  Widget build(BuildContext context) => Column(children: [
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(30, 30, 30, 34), children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1240),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
              ),
            ),
          ]),
        ),
        ?bar,
      ]);
}
