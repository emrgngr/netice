import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/history.dart';
import '../../core/native.dart';
import '../../core/phone_library.dart';
import '../theme.dart';
import '../widgets.dart';
import 'phone_lists.dart';

/// "3 gün 4 saat", "25 dakika"
String span(Duration d) => d.inDays > 0
    ? '${d.inDays} gün${d.inHours % 24 > 0 ? ' ${d.inHours % 24} saat' : ''}'
    : d.inHours > 0
        ? '${d.inHours} saat'
        : '${d.inMinutes} dakika';

String ago(DateTime t, [DateTime? now]) {
  final d = (now ?? DateTime.now()).difference(t).inDays;
  return d <= 0 ? 'bugün' : d == 1 ? 'dün' : d < 30 ? '$d gün önce' : d < 365 ? '${d ~/ 30} ay önce' : '${d ~/ 365} yıl önce';
}

/// Yüklü uygulamalar; her biri Android'in kendi penceresiyle kaldırılır.
class AppsPage extends StatefulWidget {
  final PhoneLibrary lib;
  const AppsPage(this.lib, {super.key});
  @override
  State<AppsPage> createState() => _AppsPageState();
}

class _AppsPageState extends State<AppsPage> with WidgetsBindingObserver {
  PhoneApps? data;
  String error = '', find = '';
  int order = 0;
  bool busy = false;
  final selected = <String>{};
  final gone = <String, int>{};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Kullanıcı ayardan izin verip dönünce boyutlar yenilenir.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !busy) _load();
  }

  Future<void> _load() async {
    try {
      final d = await widget.lib.apps();
      if (!mounted) return;
      setState(() {
        data = d;
        error = '';
        selected.retainAll({for (final a in d.list) a.id});
      });
    } catch (e) {
      if (mounted) setState(() => error = '$e');
    }
  }

  Future<void> _try(Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      if (mounted) toast(context, 'Bu ayar sayfası telefonunuzda açılamadı.');
    }
  }

  Future<void> _remove() async {
    final l = [for (final a in data!.list) if (selected.contains(a.id)) a];
    setState(() => busy = true);
    var n = 0, size = 0;
    try {
      for (final a in l) {
        if (!await widget.lib.uninstall(a.id)) continue;
        n++;
        size += a.size;
        gone[a.id] = a.size;
      }
      if (mounted) toast(context, n == 0 ? 'Hiçbir uygulama kaldırılmadı.' : '${count(n)} uygulama kaldırıldı, yaklaşık ${bytes(size)} yer açıldı.');
    } catch (_) {
      if (mounted) toast(context, 'Kaldırma penceresi açılamadı.');
    } finally {
      busy = false;
      selected.clear();
      if (mounted) await _load();
    }
  }

  void _back() => Navigator.of(context).pop(gone);

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final d = data;
    final q = find.toLowerCase();
    final list = [for (final a in d?.list ?? const <PhoneApp>[]) if (a.name.toLowerCase().contains(q)) a];
    final never = DateTime(2000);
    if (order == 1) list.sort((a, b) => (a.used ?? never).compareTo(b.used ?? never));
    if (order == 2) list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final size = (d?.list ?? const <PhoneApp>[]).where((a) => selected.contains(a.id)).fold(0, (a, b) => a + b.size);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) _back();
      },
      child: Scaffold(
        appBar: phoneBar(context, 'Uygulamalar', d == null ? 'Bakılıyor' : '${count(d.list.length)} uygulama yüklü', _back),
        bottomNavigationBar: selected.isEmpty
            ? null
            : SafeArea(
                top: false,
                child: ActionBar2(
                    title: '${count(selected.length)} uygulama seçili', sub: 'Yaklaşık ${bytes(size)}. Android her biri için onay ister.',
                    actions: [
                      OutlinedButton(onPressed: busy ? null : () => setState(selected.clear), child: const Text('Seçimi kaldır')),
                      FilledButton.icon(
                          onPressed: busy ? null : _remove, icon: const Icon(Icons.delete_rounded, size: 20), label: const Text('Kaldır')),
                    ])),
        body: SafeArea(
          top: false, bottom: selected.isEmpty,
          child: d == null
              ? Center(
                  child: error.isEmpty
                      ? const CircularProgressIndicator()
                      : Padding(
                          padding: const EdgeInsets.all(18),
                          child: EmptyNote('uygulama', Icons.apps_rounded, 'Liste alınamadı', 'Telefon uygulama listesini vermedi. Birazdan yeniden deneyin.',
                              action: FilledButton(onPressed: _load, child: const Text('Yeniden dene')))))
              : ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
                  if (!d.access)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Panel(
                        color: c.goldSoft, padding: const EdgeInsets.all(16),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Uzun süredir açmadıklarınızı da görün', style: ts(15.5, c.ink, FontWeight.w800, 1.3)),
                          const SizedBox(height: 5),
                          Text('Uygulamaların gerçek boyutu ve son açılış günü için "Kullanım erişimi" listesinden Netice Berrak\'ı açın. Bu bilgi telefondan çıkmaz. Açmasanız da uygulama kaldırabilirsiniz.',
                              style: ts(13.5, c.ink)),
                          const SizedBox(height: 12),
                          FilledButton(onPressed: () => _try(widget.lib.openUsageAccess), child: const Text('İzin sayfasını aç')),
                        ]),
                      ),
                    ),
                  TextField(
                    onChanged: (v) => setState(() => find = v), style: ts(15, c.ink, FontWeight.w600),
                    decoration: InputDecoration(
                        hintText: 'Uygulama ara', hintStyle: ts(15, c.sub), fillColor: c.card,
                        prefixIcon: Icon(Icons.search_rounded, color: c.sub)),
                  ),
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    Choice('En büyük', order == 0, () => setState(() => order = 0)),
                    if (d.access) Choice('Uzun süredir açılmayan', order == 1, () => setState(() => order = 1)),
                    Choice('Ada göre', order == 2, () => setState(() => order = 2)),
                  ]),
                  const SizedBox(height: 14),
                  if (list.isEmpty)
                    Padding(padding: const EdgeInsets.all(24), child: Text('Bu adla bir uygulama yok.', textAlign: TextAlign.center, style: ts(15, c.sub))),
                  for (final a in list) Padding(padding: const EdgeInsets.only(bottom: 10), child: _row(c, d, a)),
                ]),
        ),
      ),
    );
  }

  Widget _row(C c, PhoneApps d, PhoneApp a) {
    final on = selected.contains(a.id);
    return Panel(
      selected: on, padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
      onTap: busy ? null : () => setState(() => on ? selected.remove(a.id) : selected.add(a.id)),
      child: Row(children: [
        if (a.icon == null) IconDisc(Icons.apps_rounded, size: 46) else Image.memory(a.icon!, width: 46, height: 46, gaplessPlayback: true),
        const SizedBox(width: 13),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a.name, style: ts(15, c.ink, FontWeight.w700, 1.3)),
            const SizedBox(height: 3),
            Text(
                '${bytes(a.size)}${!d.access ? '' : a.used == null ? ' · açılış kaydı yok' : ' · son açılış ${ago(a.used!)}'}',
                style: ts(13, c.sub, FontWeight.w600)),
          ]),
        ),
        Icon(on ? Icons.check_circle_rounded : Icons.circle_outlined, color: on ? c.em : c.sub, size: 25),
        IconButton(
            tooltip: 'Uygulama ayarı: önbelleği sil', onPressed: () => _try(() => widget.lib.appDetails(a.id)),
            icon: Icon(Icons.tune_rounded, color: c.sub, size: 21)),
      ]),
    );
  }
}

/// Ölçülen durum ve yalnız gerçekten işe yarayan öneriler.
class StatusPage extends StatelessWidget {
  final PhoneLibrary lib;
  final DiskInfo? disk;
  const StatusPage(this.lib, this.disk, {super.key});

  static List<(IconData, String, String)> advice(PhoneStatus s, DiskInfo? d) => [
        if (d != null && d.ratio > .9)
          (Icons.sd_storage_rounded, 'Depolama dolmak üzere', 'Telefon yavaşlayabilir, güncelleme alamayabilir. Büyük videolardan başlayın.'),
        if ((s.heat ?? 0) >= 40)
          (Icons.device_thermostat_rounded, 'Pil sıcak', 'Kılıfı çıkarın, güneşten uzak tutun, şarjdayken oyun oynamayın.'),
        if (s.up.inDays >= 7)
          (Icons.restart_alt_rounded, 'Yeniden başlatmak iyi gelir', 'Telefon ${s.up.inDays} gündür açık. Yeniden başlatmak takılmaların çoğunu giderir.'),
        if (s.battery != null && s.battery! <= 20 && !s.charging)
          (Icons.battery_alert_rounded, 'Pil azaldı', 'Pil ömrü için yüzde 20\'nin altına sık düşürmeyin.'),
      ];

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Scaffold(
      appBar: phoneBar(context, 'Telefon durumu', 'Ölçülen değerler', () => Navigator.of(context).pop()),
      body: SafeArea(
        top: false,
        child: FutureBuilder(
          future: lib.status(),
          builder: (_, x) {
            if (x.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
            final s = x.data;
            if (s == null) {
              return const Padding(
                  padding: EdgeInsets.all(18),
                  child: EmptyNote('durum', Icons.monitor_heart_rounded, 'Bilgi alınamadı', 'Telefon durum bilgisini vermedi.'));
            }
            final tips = advice(s, disk);
            Widget tile(IconData i, String t, String v, String sub, [double? bar]) => Panel(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    IconDisc(i, size: 42),
                    const SizedBox(height: 12),
                    Text(v, style: ts(20, c.ink, FontWeight.w800, 1.2)),
                    Text(t, style: ts(13.5, c.ink, FontWeight.w700)),
                    const SizedBox(height: 3),
                    Text(sub, style: ts(12.5, c.sub)),
                    const Spacer(),
                    if (bar != null) ...[
                      const SizedBox(height: 10),
                      ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(value: bar.clamp(0, 1), minHeight: 8, color: bar > .9 ? c.bad : c.em, backgroundColor: c.emSoft)),
                    ],
                  ]),
                );
            final ram = s.ram, free = s.ramFree;
            return ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
              Hero2(
                child: Row(children: [
                  const Art('durum', Icons.monitor_heart_rounded, size: 96),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tips.isEmpty ? 'Telefonunuz iyi durumda' : '${tips.length} öneri var', style: ts(21, Colors.white, FontWeight.w800, 1.2)),
                      const SizedBox(height: 5),
                      Text('${s.model} · ${s.system}', style: ts(14, const Color(0xFFD5EBE2))),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: 14),
              for (final t in tips)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Panel(
                    color: c.goldSoft, padding: const EdgeInsets.all(16),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(t.$1, color: c.goldInk, size: 26),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t.$2, style: ts(15, c.ink, FontWeight.w800, 1.3)),
                          const SizedBox(height: 3),
                          Text(t.$3, style: ts(13.5, c.ink)),
                        ]),
                      ),
                    ]),
                  ),
                ),
              const SizedBox(height: 4),
              CardGrid(minWidth: 150, maxColumns: 3, gap: 12, children: [
                if (disk != null)
                  tile(Icons.sd_storage_rounded, 'Boş depolama', bytes(disk!.free), 'Toplam ${bytes(disk!.total)}', disk!.ratio),
                if (s.battery != null)
                  tile(Icons.battery_5_bar_rounded, 'Pil', '%${s.battery}', s.charging ? 'Şarj oluyor' : 'Pille çalışıyor', s.battery! / 100),
                if (s.heat != null)
                  tile(Icons.device_thermostat_rounded, 'Pil sıcaklığı', '${s.heat!.toStringAsFixed(1).replaceAll('.', ',')} °C',
                      s.heat! >= 40 ? 'Sıcak' : 'Olağan'),
                if (ram != null)
                  tile(Icons.memory_rounded, free == null ? 'Bellek' : 'Boş bellek', bytes(free ?? ram),
                      free == null ? 'Telefonun belleği' : 'Toplam ${bytes(ram)}', free == null ? null : 1 - free / ram),
                tile(Icons.timer_rounded, 'Açık kalma süresi', span(s.up), 'Son yeniden başlatmadan beri'),
              ]),
              const SizedBox(height: 14),
              Panel(
                color: c.emSoft, padding: const EdgeInsets.all(16),
                child: Text('"Belleği hızlandır" düğmesi bilerek yok. Telefon belleği kendisi yönetir. Uygulamaları zorla kapatmak onları yeniden açtırır, pili daha çok harcar.',
                    style: ts(13.5, c.ink, FontWeight.w600)),
              ),
            ]);
          },
        ),
      ),
    );
  }
}

/// Telefonda yapılan işlerin kaydı.
class PhoneHistoryPage extends StatelessWidget {
  final Store store;
  const PhoneHistoryPage(this.store, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final now = DateTime.now();
    final h = store.history;
    Widget sum(String t, int v) => Panel(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(bytes(v), style: ts(21, c.em, FontWeight.w800, 1.2)),
            Text(t, style: ts(13.5, c.sub, FontWeight.w600)),
          ]),
        );
    return Scaffold(
      appBar: phoneBar(context, 'Geçmiş', 'Bugüne kadar yapılan temizlik', () => Navigator.of(context).pop()),
      body: SafeArea(
        top: false,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
          if (h.isEmpty)
            const EmptyNote('rapor', Icons.history_rounded, 'Henüz kayıt yok', 'İlk temizliğinizden sonra burada ne kadar yer açtığınızı görürsünüz.')
          else ...[
            CardGrid(minWidth: 140, maxColumns: 2, gap: 12, children: [
              sum('Bu ay', store.freedSince(DateTime(now.year, now.month))),
              sum('Toplam', store.freedSince(DateTime(2000))),
            ]),
            const SizedBox(height: 14),
            for (final x in h.take(200))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Panel(
                  padding: const EdgeInsets.all(15),
                  child: Row(children: [
                    const IconDisc(Icons.auto_awesome, size: 42),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(x.title, style: ts(15, c.ink, FontWeight.w700, 1.3)),
                        Text('${dayTime(x.at)} · ${count(x.count)} öğe', style: ts(13, c.sub)),
                      ]),
                    ),
                    Pill(bytes(x.size)),
                  ]),
                ),
              ),
          ],
        ]),
      ),
    );
  }
}
