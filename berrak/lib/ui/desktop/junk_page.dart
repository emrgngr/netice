import 'package:material_ui/material_ui.dart';

import '../../ads/ad_slot.dart';
import '../../ads/ads.dart';
import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/junk.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

const _icons = {
  'temp': Icons.hourglass_bottom_rounded, 'chrome': Icons.public_rounded, 'edge': Icons.public_rounded,
  'brave': Icons.public_rounded, 'firefox': Icons.public_rounded, 'safari': Icons.public_rounded,
  'errors': Icons.bug_report_rounded, 'graphics': Icons.sports_esports_rounded, 'logs': Icons.notes_rounded,
  'bin': Icons.delete_rounded,
};

class JunkPage extends StatelessWidget {
  final AppState s;
  final ValueChanged<int> go;
  const JunkPage(this.s, this.go, {super.key});

  Future<void> _clean(BuildContext context) async {
    final bin = s.junkSelected.contains('bin');
    final ok = await confirm(context,
        title: '${bytes(s.junkSize)} temizlensin mi?',
        lines: [
          'Şifreleriniz, tarayıcı geçmişiniz, açık oturumlarınız ve kişisel dosyalarınız silinmez.',
          'Siteler ilk açılışta biraz yavaş yüklenebilir.',
          if (bin) 'Geri dönüşüm kutusu da seçili. Oradaki dosyalar geri gelmez.',
        ],
        ok: 'Temizle', danger: bin);
    if (!ok) return;
    final r = await s.cleanJunk();
    if (!context.mounted) return;
    toast(context, r.removed == 0
        ? 'Hiçbir dosya silinemedi. Dosyalar şu anda kullanımda olabilir.'
        : '${bytes(r.freed)} yer açıldı.${r.skipped > 0 ? ' ${count(r.skipped)} dosya kullanımda olduğu için atlandı.' : ''}');
  }

  @override
  Widget build(BuildContext context) {
    final j = s.junk;
    return PageBody(
      bar: j == null || j.isEmpty
          ? null
          : ActionBar2(
              title: '${bytes(s.junkSize)} seçili',
              sub: 'Toplam ${bytes(s.junkTotal)} bulundu',
              actions: [
                FilledButton.icon(
                    onPressed: s.junkBusy || s.junkSize == 0 ? null : () => _clean(context),
                    icon: const Icon(Icons.auto_awesome, size: 20),
                    label: Text(s.junkBusy ? 'Çalışıyor…' : 'Temizle')),
              ]),
      children: [
        Heading('Önbellek temizliği', 'Programların gerektiğinde yeniden oluşturduğu dosyalar. Geri dönüşüm kutusunu isterseniz siz seçersiniz.',
            trailing: j == null
                ? null
                : OutlinedButton.icon(
                    onPressed: s.junkBusy ? null : s.scanJunk,
                    icon: const Icon(Icons.refresh_rounded, size: 19), label: const Text('Yeniden tara'))),
        if (s.junkBusy) const Padding(padding: EdgeInsets.only(bottom: 18), child: LinearProgressIndicator()),
        if (j == null && !s.junkBusy)
          EmptyNote('kahraman', Icons.search_rounded, 'Önce bir bakalım',
              'Tarama birkaç saniye sürer ve hiçbir şeyi silmez.',
              action: FilledButton.icon(
                  onPressed: s.scanJunk, icon: const Icon(Icons.search_rounded), label: const Text('Taramayı başlat'))),
        if (j != null && j.isEmpty) ...[
          const EmptyNote('geri', Icons.check_circle_rounded, 'Tertemiz', 'Temizlenecek önbellek dosyası yok.'),
          const AdSlot.card(AdPage.junk),
        ],
        if (j != null && j.isNotEmpty)
          CardGrid(minWidth: 330, maxColumns: 3, children: [for (final x in j) _card(context, x)]),
      ],
    );
  }

  Widget _card(BuildContext context, JunkResult x) {
    final c = C.of(context);
    final on = s.junkSelected.contains(x.kind.id);
    return Panel(
      selected: on,
      onTap: x.appOpen || s.junkBusy ? null : () => s.toggleJunk(x.kind.id),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          IconDisc(_icons[x.kind.id] ?? Icons.folder_rounded),
          const Spacer(),
          Checkbox(
              value: on, semanticLabel: x.kind.title,
              onChanged: x.appOpen || s.junkBusy ? null : (_) => s.toggleJunk(x.kind.id)),
        ]),
        const SizedBox(height: 14),
        Text(bytes(x.size), style: ts(25, c.ink, FontWeight.w800, 1.2)),
        Text(x.kind.title, style: ts(16, c.ink, FontWeight.w700)),
        const SizedBox(height: 6),
        Text(x.kind.what, style: ts(13.5, c.sub)),
        const Spacer(),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 6, children: [
          Pill('${count(x.count)} dosya', color: c.sub, bg: c.bg),
          if (x.appOpen)
            Pill('Önce ${x.kind.appName} programını kapatın', icon: Icons.info_rounded, color: c.goldInk, bg: c.goldSoft),
          if (x.kind.recycleBin) Pill('Geri getirilemez', icon: Icons.warning_rounded, color: c.bad, bg: c.badSoft),
        ]),
      ]),
    );
  }
}
