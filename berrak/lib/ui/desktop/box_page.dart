import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../ads/ad_slot.dart';
import '../../ads/ads.dart';
import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/restore_box.dart';
import '../theme.dart';
import '../widgets.dart';
import 'files_page.dart';
import 'shell.dart';

class BoxPage extends StatefulWidget {
  final AppState s;
  const BoxPage(this.s, {super.key});
  @override
  State<BoxPage> createState() => _BoxPageState();
}

class _BoxPageState extends State<BoxPage> {
  final selected = <String>{};
  int shown = 60;
  AppState get s => widget.s;
  List<BoxItem> get chosen => s.box.items.where((i) => selected.contains(i.id)).toList();

  void _restore() {
    final all = chosen;
    final n = s.restore(all);
    setState(selected.clear);
    toast(context, n == all.length
        ? '${count(n)} dosya eski yerine kondu.'
        : '${count(n)} dosya eski yerine kondu, ${count(all.length - n)} dosya konamadı. Eski diski takılı mı, denetleyin.');
  }

  Future<void> _purge(List<BoxItem> items) async {
    final size = items.fold(0, (a, b) => a + b.size);
    if (!await confirm(context, title: '${count(items.length)} dosya kalıcı silinsin mi?',
        lines: ['${bytes(size)} yer açılır. Bu dosyalar bir daha geri gelmez.'], ok: 'Kalıcı sil', danger: true)) {
      return;
    }
    final r = await s.purge(items);
    if (!mounted) return;
    setState(selected.clear);
    toast(context, '${bytes(r.size)} yer açıldı.');
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final items = s.box.items;
    final keep = s.prefs.keepDays;
    return PageBody(
      bar: selected.isEmpty
          ? const AdSlot.banner(AdPage.box)
          : ActionBar2(
              title: '${count(selected.length)} dosya seçili', sub: bytes(chosen.fold(0, (a, b) => a + b.size)),
              actions: [
                OutlinedButton(onPressed: () => _purge(chosen), child: Text('Kalıcı sil', style: TextStyle(color: c.bad))),
                FilledButton.icon(onPressed: _restore, icon: const Icon(Icons.undo_rounded, size: 20),
                    label: const Text('Eski yerine koy')),
              ]),
      children: [
        Heading(
            'Geri getirme kutusu',
            keep > 0
                ? 'Kaldırdığınız dosyalar $keep gün burada bekler, sonra kalıcı silinir.'
                : 'Kaldırdığınız dosyalar siz boşaltana kadar burada bekler.',
            trailing: items.isEmpty
                ? null
                : OutlinedButton.icon(
                    onPressed: () => _purge([...items]), icon: Icon(Icons.delete_forever_rounded, size: 20, color: c.bad),
                    label: Text('Kutuyu boşalt (${bytes(s.box.total)})', style: TextStyle(color: c.bad)))),
        if (items.isEmpty)
          const EmptyNote('kutu', Icons.inventory_2_rounded, 'Kutu boş',
              'Dosyalarım bölümünden kaldırdığınız dosyalar önce buraya gelir. Yanlış bir şey kaldırırsanız buradan geri alırsınız.')
        else ...[
          CardGrid(minWidth: 380, maxColumns: 3, children: [
            for (final i in items.take(shown))
              Panel(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 16), selected: selected.contains(i.id),
                onTap: () => setState(() => selected.contains(i.id) ? selected.remove(i.id) : selected.add(i.id)),
                child: Row(children: [
                  IconDisc(fileIcon(i.name), size: 46),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(i.name, style: ts(14.5, c.ink, FontWeight.w700, 1.3)),
                      const SizedBox(height: 3),
                      Text('Eski yeri: ${p.dirname(i.original)}', style: ts(12.5, c.sub, FontWeight.w500, 1.3)),
                      const SizedBox(height: 7),
                      Wrap(spacing: 7, runSpacing: 5, children: [
                        Pill(bytes(i.size)),
                        if (keep > 0) Pill(_left(i, keep), color: c.goldInk, bg: c.goldSoft),
                      ]),
                    ]),
                  ),
                  Checkbox(
                      value: selected.contains(i.id), semanticLabel: i.name,
                      onChanged: (_) => setState(() => selected.contains(i.id) ? selected.remove(i.id) : selected.add(i.id))),
                ]),
              ),
          ]),
          if (items.length > shown)
            Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Center(child: OutlinedButton(onPressed: () => setState(() => shown += 60), child: const Text('Daha fazla göster')))),
        ],
      ],
    );
  }

  static String _left(BoxItem i, int keep) {
    final d = keep - DateTime.now().difference(i.at).inDays;
    return d <= 0 ? 'Bugün silinecek' : '$d gün kaldı';
  }
}
