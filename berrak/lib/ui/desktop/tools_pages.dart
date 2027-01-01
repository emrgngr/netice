import 'package:material_ui/material_ui.dart';

import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/native.dart';
import '../../core/system_tools.dart';
import '../phone/phone_tools.dart' show span;
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

Widget _refresh(bool busy, VoidCallback f) => OutlinedButton.icon(
    onPressed: busy ? null : f, icon: const Icon(Icons.refresh_rounded, size: 19), label: const Text('Yenile'));

/// Açılışta kendiliğinden başlayan programlar.
class StartupPage extends StatefulWidget {
  final AppState s;
  const StartupPage(this.s, {super.key});
  @override
  State<StartupPage> createState() => _StartupPageState();
}

class _StartupPageState extends State<StartupPage> {
  AppState get s => widget.s;
  String wait = '';

  @override
  void initState() {
    super.initState();
    if (s.startup == null && s.places.windows) WidgetsBinding.instance.addPostFrameCallback((_) => s.loadStartup());
  }

  Future<void> _set(StartupItem i, bool on) async {
    if (Native.packaged) {
      await Native.windowsSettings('startupapps');
      if (mounted) toast(context, 'Windows ayarı açıldı. ${i.name} düğmesini orada ${on ? 'açın' : 'kapatın'}, sonra Yenile\'ye basın.');
      return;
    }
    setState(() => wait = '${i.place}/${i.name}');
    final ok = await s.setStartup(i, on);
    if (!mounted) return;
    setState(() => wait = '');
    toast(context, !ok
        ? 'Değiştirilemedi. Görev Yöneticisi\'nden deneyebilirsiniz.'
        : on
            ? '${i.name} bilgisayar açılınca yeniden başlayacak.'
            : '${i.name} artık kendiliğinden başlamayacak. Programın kendisi duruyor.');
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final l = s.startup;
    return PageBody(children: [
      Heading('Başlangıç programları', 'Bilgisayar açılınca kendiliğinden başlayanlar. Azaldıkça açılış hızlanır.',
          trailing: s.places.windows ? _refresh(s.toolBusy, s.loadStartup) : null),
      if (!s.places.windows)
        EmptyNote('baslangic', Icons.rocket_launch_rounded, 'Mac bunu kendi ayarında tutar',
            'Oturum açma öğelerini Mac\'in kendi sayfasından açıp kapatabilirsiniz.',
            action: FilledButton(
                onPressed: () => Native.openFile('x-apple.systempreferences:com.apple.LoginItems-Settings.extension'),
                child: const Text('Mac ayarını aç')))
      else if (l == null)
        s.toolError.isEmpty
            ? const LinearProgressIndicator()
            : EmptyNote('baslangic', Icons.rocket_launch_rounded, 'Liste alınamadı', s.toolError,
                action: FilledButton(onPressed: s.loadStartup, child: const Text('Yeniden dene')))
      else if (l.isEmpty)
        const EmptyNote('geri', Icons.check_circle_rounded, 'Kendiliğinden başlayan program yok', 'Bilgisayarınız en hafif hâliyle açılıyor.')
      else ...[
        Panel(
          color: c.emSoft, padding: const EdgeInsets.all(18),
          child: Row(children: [
            const Art('baslangic', Icons.rocket_launch_rounded, size: 74),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                  '${count(l.where((i) => i.on).length)} program açılışta başlıyor. Antivirüs, ses ve dokunmatik yüzey programlarını açık bırakın. '
                  'Müzik, sohbet ve oyun programlarını kapatmanız genelde sorun çıkarmaz. Kapattığınızı buradan geri açabilirsiniz.',
                  style: ts(14.5, c.ink, FontWeight.w600)),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        CardGrid(minWidth: 380, maxColumns: 2, gap: 12, children: [
          for (final i in l)
            Panel(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                IconDisc(Icons.rocket_launch_rounded, size: 44, color: i.on ? c.em : c.sub, bg: i.on ? c.emSoft : c.bg),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(i.name, style: ts(15, c.ink, FontWeight.w800, 1.3)),
                    if (i.publisher.isNotEmpty) Text(i.publisher, style: ts(13, c.sub)),
                    if (i.locked) ...[
                      const SizedBox(height: 6),
                      Pill('Yönetici ister, Windows ayarından değişir', icon: Icons.lock_rounded, color: c.goldInk, bg: c.goldSoft),
                    ],
                  ]),
                ),
                const SizedBox(width: 10),
                if (i.locked)
                  IconButton(
                      tooltip: 'Windows ayarını aç', onPressed: () => Native.windowsSettings('startupapps'),
                      icon: Icon(Icons.open_in_new_rounded, color: c.em))
                else
                  Semantics(
                    label: i.name,
                    child: Switch(
                        value: i.on, activeTrackColor: c.btn, activeThumbColor: Colors.white,
                        onChanged: wait.isEmpty ? (v) => _set(i, v) : null),
                  ),
              ]),
            ),
        ]),
      ],
    ]);
  }
}

/// Yüklü programlar ve kaldırma.
class ProgramsPage extends StatefulWidget {
  final AppState s;
  const ProgramsPage(this.s, {super.key});
  @override
  State<ProgramsPage> createState() => _ProgramsPageState();
}

class _ProgramsPageState extends State<ProgramsPage> {
  AppState get s => widget.s;
  String find = '';
  int order = 0;

  @override
  void initState() {
    super.initState();
    if (s.programs == null) WidgetsBinding.instance.addPostFrameCallback((_) => s.loadPrograms());
  }

  Future<void> _remove(Program x) async {
    if (!s.places.windows) {
      await s.tools.uninstall(x);
      return;
    }
    if (Native.packaged) {
      await Native.windowsSettings('appsfeatures');
      if (mounted) toast(context, 'Yüklü uygulamalar sayfası açıldı. ${x.name} satırından kaldırın, sonra Yenile\'ye basın.');
      return;
    }
    if (!await confirm(context, title: '${x.name} kaldırılsın mı?',
        lines: [
          'Programın kendi kaldırma penceresi açılacak. Son onayı orada verirsiniz.',
          'Kaldırmadan önce programdaki belgelerinizi kaydettiğinizden emin olun.',
        ],
        ok: 'Kaldırmayı başlat')) {
      return;
    }
    final ok = await s.uninstall(x);
    if (!mounted) return;
    toast(context, ok
        ? 'Kaldırma penceresi açıldı. Bitince Yenile düğmesine basın.'
        : 'Kaldırma penceresi açılamadı. Windows\'un Yüklü uygulamalar sayfasından deneyin.');
    if (!ok) await Native.windowsSettings('appsfeatures');
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final all = s.programs;
    final q = find.toLowerCase();
    final l = [for (final x in all ?? const <Program>[]) if ('${x.name} ${x.publisher}'.toLowerCase().contains(q)) x];
    final old = DateTime(1990);
    if (order == 1) l.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    if (order == 2) l.sort((a, b) => (b.installed ?? old).compareTo(a.installed ?? old));
    return PageBody(children: [
      Heading('Programlar', all == null ? 'Yüklü programlar okunuyor.' : '${count(all.length)} program yüklü. Kullanmadıklarınızı kaldırıp yer açın.',
          trailing: _refresh(s.toolBusy, s.loadPrograms)),
      if (all == null)
        s.toolError.isEmpty
            ? const LinearProgressIndicator()
            : EmptyNote('uygulama', Icons.apps_rounded, 'Liste alınamadı', s.toolError,
                action: FilledButton(onPressed: s.loadPrograms, child: const Text('Yeniden dene')))
      else ...[
        Wrap(spacing: 9, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
          SizedBox(
            width: 320,
            child: TextField(
              onChanged: (v) => setState(() => find = v), style: ts(15, c.ink, FontWeight.w600),
              decoration: InputDecoration(
                  isDense: true, hintText: 'Program ya da yayıncı ara', hintStyle: ts(15, c.sub), fillColor: c.card,
                  prefixIcon: Icon(Icons.search_rounded, color: c.sub)),
            ),
          ),
          for (final (i, t) in const ['En büyük', 'Ada göre', 'Son kurulan'].indexed)
            Choice(t, order == i, () => setState(() => order = i)),
        ]),
        const SizedBox(height: 18),
        if (l.isEmpty)
          const EmptyNote('uygulama', Icons.search_off_rounded, 'Sonuç yok', 'Bu adla bir program bulunamadı.')
        else
          CardGrid(minWidth: 380, maxColumns: 2, gap: 12, children: [
            for (final x in l.take(200))
              Panel(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  const IconDisc(Icons.apps_rounded, size: 44),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(x.name, style: ts(15, c.ink, FontWeight.w800, 1.3)),
                      Text(
                          [if (x.publisher.isNotEmpty) x.publisher, if (x.installed != null) day(x.installed!)].join(' · '),
                          style: ts(13, c.sub)),
                      const SizedBox(height: 6),
                      Pill(x.size == 0 ? 'Boyut bildirilmemiş' : bytes(x.size)),
                    ]),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                      onPressed: () => _remove(x), child: Text(s.places.windows ? 'Kaldır' : 'Finder\'da göster')),
                ]),
              ),
          ]),
      ],
    ]);
  }
}

/// Bilgisayarın ölçülen durumu.
class StatusPage2 extends StatefulWidget {
  final AppState s;
  final ValueChanged<int> go;
  const StatusPage2(this.s, this.go, {super.key});
  @override
  State<StatusPage2> createState() => _StatusPage2State();
}

class _StatusPage2State extends State<StatusPage2> {
  AppState get s => widget.s;

  @override
  void initState() {
    super.initState();
    if (s.status == null) WidgetsBinding.instance.addPostFrameCallback((_) => s.loadStatus());
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final x = s.status;
    Widget tile(IconData i, String v, String t, String sub, [double? bar]) => Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            IconDisc(i),
            const SizedBox(height: 14),
            Text(v, style: ts(24, c.ink, FontWeight.w800, 1.2)),
            Text(t, style: ts(15, c.ink, FontWeight.w700)),
            const SizedBox(height: 4),
            Text(sub, style: ts(13.5, c.sub)),
            const Spacer(),
            if (bar != null) ...[
              const SizedBox(height: 14),
              ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: bar.clamp(0, 1), minHeight: 9, color: bar > .9 ? c.bad : c.em, backgroundColor: c.emSoft)),
            ],
          ]),
        );
    return PageBody(children: [
      Heading('Bilgisayar durumu', x == null ? 'Ölçülüyor.' : '${x.system} · ${x.cpu}', trailing: _refresh(s.toolBusy, s.loadStatus)),
      if (x == null)
        s.toolError.isEmpty
            ? const LinearProgressIndicator()
            : EmptyNote('durum', Icons.monitor_heart_rounded, 'Bilgi alınamadı', s.toolError,
                action: FilledButton(onPressed: s.loadStatus, child: const Text('Yeniden dene')))
      else ...[
        for (final t in s.advice)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Panel(
              color: c.goldSoft, padding: const EdgeInsets.all(18),
              onTap: t.page == null ? null : () => widget.go(t.page!),
              child: Row(children: [
                Icon(Icons.lightbulb_rounded, color: c.goldInk, size: 27),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.title, style: ts(15.5, c.ink, FontWeight.w800, 1.3)),
                    const SizedBox(height: 2),
                    Text(t.text, style: ts(14, c.ink)),
                  ]),
                ),
                if (t.page != null) Icon(Icons.arrow_forward_rounded, color: c.goldInk),
              ]),
            ),
          ),
        const SizedBox(height: 4),
        CardGrid(minWidth: 235, children: [
          tile(Icons.memory_rounded, '%${((1 - x.ramFree / x.ram) * 100).round()}', 'Bellek kullanımı',
              '${bytes(x.ramFree)} boş, ${bytes(x.ram)} toplam', 1 - x.ramFree / x.ram),
          for (final d in s.disks.take(2))
            tile(Icons.sd_storage_rounded, bytes(d.free), d.root == '/' ? 'Boş disk' : 'Boş yer, disk ${d.root}', '${bytes(d.total)} toplam', d.ratio),
          tile(Icons.timer_rounded, span(x.up), 'Açık kalma süresi', 'Son yeniden başlatmadan beri'),
          if (x.battery != null) tile(Icons.battery_5_bar_rounded, '%${x.battery}', 'Pil', 'Şu anki doluluk', x.battery! / 100),
        ]),
        if (x.top.isNotEmpty) ...[
          const SectionTitle('Belleği en çok kullananlar'),
          CardGrid(minWidth: 340, maxColumns: 2, gap: 12, children: [
            for (final t in x.top)
              Panel(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(t.name, style: ts(14.5, c.ink, FontWeight.w700, 1.3))),
                    Text(bytes(t.memory), style: ts(14.5, c.ink, FontWeight.w800, 1.3)),
                  ]),
                  const SizedBox(height: 10),
                  ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                          value: t.memory / x.top.first.memory, minHeight: 7, color: c.em, backgroundColor: c.emSoft)),
                ]),
              ),
          ]),
          const SizedBox(height: 14),
          Text('Berrak programları kendisi kapatmaz. İşiniz biten programı kendi penceresinden kapatın ki belgeleriniz kaybolmasın.', style: ts(13.5, c.sub)),
        ],
      ],
    ]);
  }
}
