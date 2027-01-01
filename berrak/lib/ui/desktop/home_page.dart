import 'package:material_ui/material_ui.dart';

import '../../ads/ad_slot.dart';
import '../../ads/ads.dart';
import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/native.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

class HomePage extends StatelessWidget {
  final AppState s;
  final void Function(int page, [int tab]) go;
  const HomePage(this.s, this.go, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final d = s.disks.isEmpty ? null : s.disks.first;
    final now = DateTime.now();
    final month = s.store.freedSince(DateTime(now.year, now.month));
    final f = s.files;
    final waste = f?.duplicates.fold(0, (a, b) => a + b.waste) ?? 0;
    return PageBody(bar: const AdSlot.banner(AdPage.home), children: [
      Hero2(
        child: LayoutBuilder(builder: (_, b) {
          final big = b.maxWidth > 760;
          return Row(children: [
            if (d != null) ...[DiskRing(d.ratio, size: big ? 172 : 132), SizedBox(width: big ? 34 : 22)],
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(d == null ? 'Bilgisayarınıza bakalım' : _headline(d),
                    style: ts(big ? 31 : 25, Colors.white, FontWeight.w800, 1.2)),
                const SizedBox(height: 8),
                Text(
                    d == null
                        ? 'Tarama hiçbir şeyi silmez, yalnız neyin yer kapladığını gösterir.'
                        : '${d.root} diskinde ${bytes(d.free)} boş yer var, toplam ${bytes(d.total)}. '
                            'Tarama hiçbir şeyi silmez, yalnız neyin yer kapladığını gösterir.',
                    style: ts(15.5, const Color(0xFFD5EBE2))),
                const SizedBox(height: 22),
                Wrap(spacing: 16, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  GoldButton(s.checkBusy ? 'Bakılıyor…' : s.checked == null ? 'Genel bakımı başlat' : 'Yeniden bak', Icons.search_rounded,
                      s.checkBusy || s.filesBusy || s.junkBusy ? null : s.checkup),
                  if (s.checkBusy) ...[
                    const SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 3, color: Color(0xFFE9C46A))),
                    Text(s.filesBusy && s.note.isNotEmpty ? s.note : 'Son bilgiler toplanıyor', style: ts(14, Colors.white, FontWeight.w600)),
                  ],
                ]),
              ]),
            ),
            if (big) const Art('kahraman', Icons.laptop_windows_rounded, size: 220),
          ]);
        }),
      ),
      if (s.checked != null && !s.checkBusy) ...[
        const SectionTitle('Bakım sonucu'),
        CardGrid(minWidth: 235, children: [
          _result(c, Icons.auto_awesome, bytes(s.junkTotal), 'Önbellek', s.junkTotal > 500 << 20 ? 'Temizlenebilir' : null, () => go(pJunk)),
          _result(c, Icons.copy_rounded, bytes(waste), 'Fazla kopya', waste > 100 << 20 ? 'Bakılmalı' : null, () => go(pFiles)),
          _result(c, Icons.folder_zip_rounded, bytes(f?.large.fold(0, (a, b) => a! + b.size) ?? 0), 'Büyük dosyalar',
              (f?.large.length ?? 0) > 0 ? '${count(f!.large.length)} dosya' : null, () => go(pFiles)),
          if (s.startup != null && s.places.windows)
            _result(c, Icons.rocket_launch_rounded, '${s.startup!.where((i) => i.on).length} program', 'Açılışta başlıyor',
                s.startup!.where((i) => i.on).length > 8 ? 'Azaltılabilir' : null, () => go(pStartup)),
          if (s.status != null)
            _result(c, Icons.monitor_heart_rounded, s.advice.isEmpty ? 'İyi' : '${s.advice.length} öneri', 'Bilgisayar durumu',
                s.advice.isEmpty ? null : 'Bakılmalı', () => go(pStatus)),
        ]),
      ],
      if (s.checked != null && !s.checkBusy) _tips(c),
      const SectionTitle('Ne yapmak istersiniz?'),
      CardGrid(minWidth: 235, children: [
        _card(context, 'onbellek', Icons.auto_awesome, 'Önbelleği temizle',
            'Tarayıcı kopyaları ve geçici dosyalar. Kendiliğinden yeniden oluşur, silmek güvenlidir.',
            s.junk == null ? null : '${bytes(s.junkTotal)} bulundu', () => go(pJunk)),
        _card(context, 'cerez', Icons.cookie_rounded, 'Çerezleri ayıkla',
            'Sizi izleyen reklam çerezlerini silin, kullandığınız sitelerde oturumunuz açık kalsın.',
            s.cookies == null ? null : '${count(s.cookies!.sites.length)} site', () => go(pCookies)),
        _card(context, 'dosya', Icons.folder_copy_rounded, 'Dosyalarıma bak',
            'Aynı dosyalar, büyük dosyalar, unutulan indirilenler, çöp belgeler ve boş klasörler.',
            f == null ? null : '${bytes(waste)} fazla kopya', () => go(pFiles)),
        _card(context, 'harita', Icons.dashboard_rounded, 'Disk haritası',
            'Yeri hangi klasörün doldurduğunu renkli haritada görün.', s.map == null ? null : '${bytes(s.map!.size)} haritada', () => go(pMap)),
        _card(context, 'uygulama', Icons.apps_rounded, 'Program kaldır',
            'Kullanmadığınız programları boyutuna göre bulun, kaldırın.', s.programs == null ? null : '${count(s.programs!.length)} program', () => go(pPrograms)),
        _card(context, 'baslangic', Icons.rocket_launch_rounded, 'Açılışı hızlandır',
            'Bilgisayarla birlikte başlayan programları tek tuşla kapatın.', null, () => go(pStartup)),
        _card(context, 'durum', Icons.monitor_heart_rounded, 'Durumu gör',
            'Bellek, disk, açık kalma süresi ve ölçüme dayanan öneriler.', null, () => go(pStatus)),
        _card(context, 'geri', Icons.settings_backup_restore_rounded, 'Geri getir',
            'Yanlışlıkla kaldırdığınız dosyayı tek tuşla eski yerine koyun.',
            s.box.items.isEmpty ? 'Kutu boş' : '${count(s.box.items.length)} dosya bekliyor', () => go(pBox)),
        _card(context, 'rapor', Icons.description_rounded, 'Rapor al',
            'Ne temizlendi, ne kadar yer açıldı? Kurumunuz için imzalı PDF.',
            month == 0 ? null : 'Bu ay ${bytes(month)} açıldı', () => go(pReport)),
      ]),
      const AdSlot.card(AdPage.home),
      if (s.disks.length > 1) ...[
        const SectionTitle('Diskler'),
        CardGrid(minWidth: 235, children: [for (final x in s.disks) _disk(c, x)]),
      ],
      if (s.places.windows) ...[
        const SectionTitle('Windows ayarları'),
        CardGrid(minWidth: 300, maxColumns: 3, children: [
          _tool(c, Icons.storefront_rounded, 'Mağaza uygulamaları', 'Microsoft Store\'dan kurulanları Windows\'un kendi sayfasından kaldırın.', 'appsfeatures'),
          _tool(c, Icons.system_update_alt_rounded, 'Windows güncelleme artıkları',
              'Bunları yalnız Windows güvenle siler. Depolama sayfasında "Geçici dosyalar"ı açın.', 'storagesense'),
        ]),
      ],
    ]);
  }

  /// Bulunanlara göre yer açma önerileri, en çok kazandıran üstte.
  Widget _tips(C c) {
    final l = s.spaceTips;
    if (l.isEmpty) return const SizedBox();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SectionTitle('Yer açma önerileri'),
      Panel(
        color: c.emSoft, padding: const EdgeInsets.all(20),
        child: Row(children: [
          const Art('oneri', Icons.lightbulb_rounded, size: 78),
          const SizedBox(width: 18),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Gözden geçirebileceğiniz ${bytes(s.spaceTotal)} var', style: ts(19, c.ink, FontWeight.w800, 1.25)),
              const SizedBox(height: 4),
              Text('Hepsini kaldırmanız gerekmez. En çok yer kaplayandan başlayın, neyin gideceğine siz karar verin.', style: ts(14, c.ink)),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      CardGrid(minWidth: 330, maxColumns: 3, gap: 14, children: [
        for (final t in l)
          Panel(
            padding: const EdgeInsets.all(18),
            onTap: () => t.page == null ? Native.windowsSettings(t.settings!) : go(t.page!, t.tab),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              IconDisc(_tipIcons[t.id] ?? Icons.lightbulb_rounded, size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.title, style: ts(15.5, c.ink, FontWeight.w800, 1.3)),
                  const SizedBox(height: 4),
                  Text(t.text, style: ts(13.5, c.sub)),
                  if (t.size > 0) ...[const SizedBox(height: 9), Pill('En çok ${bytes(t.size)}')],
                ]),
              ),
              Icon(t.page == null ? Icons.open_in_new_rounded : Icons.arrow_forward_rounded, size: 19, color: c.em),
            ]),
          ),
      ]),
    ]);
  }

  static const _tipIcons = {
    'onbellek': Icons.auto_awesome, 'kutu': Icons.delete_rounded, 'geri': Icons.settings_backup_restore_rounded,
    'ayni': Icons.copy_rounded, 'buyuk': Icons.folder_zip_rounded, 'eski': Icons.download_rounded,
    'cop': Icons.delete_sweep_rounded, 'program': Icons.apps_rounded, 'windows': Icons.system_update_alt_rounded,
  };

  static String _headline(DiskInfo d) => d.ratio > .9
      ? 'Diskiniz dolmak üzere'
      : d.ratio > .75
          ? 'Diskinizde yer azalıyor'
          : 'Diskinizde yer var';

  Widget _card(BuildContext context, String art, IconData icon, String title, String text, String? badge,
      VoidCallback onTap) {
    final c = C.of(context);
    return Panel(
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Art(art, icon),
          const Spacer(),
          Icon(Icons.arrow_forward_rounded, color: c.em),
        ]),
        const SizedBox(height: 14),
        Text(title, style: ts(18, c.ink, FontWeight.w800, 1.25)),
        const SizedBox(height: 6),
        Text(text, style: ts(14, c.sub)),
        const Spacer(),
        if (badge != null) ...[const SizedBox(height: 14), Pill(badge)],
      ]),
    );
  }

  Widget _result(C c, IconData icon, String value, String title, String? note, VoidCallback onTap) => Panel(
        onTap: onTap, padding: const EdgeInsets.all(18),
        child: Row(children: [
          IconDisc(note == null ? Icons.check_rounded : icon, color: note == null ? null : c.goldInk, bg: note == null ? null : c.goldSoft),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(value, style: ts(20, c.ink, FontWeight.w800, 1.2)),
              Text(title, style: ts(14, c.sub, FontWeight.w600)),
              const SizedBox(height: 7),
              Pill(note ?? 'İyi', color: note == null ? null : c.goldInk, bg: note == null ? null : c.goldSoft),
            ]),
          ),
        ]),
      );

  Widget _disk(C c, DiskInfo d) => Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text('Disk ${d.root}', style: ts(16, c.ink, FontWeight.w800))),
            Text('%${(d.ratio * 100).round()} dolu', style: ts(13.5, d.ratio > .9 ? c.bad : c.sub, FontWeight.w700)),
          ]),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
                value: d.ratio, minHeight: 10, backgroundColor: c.emSoft, color: d.ratio > .9 ? c.bad : c.em),
          ),
          const SizedBox(height: 10),
          Text('${bytes(d.free)} boş, ${bytes(d.total)} toplam', style: ts(13.5, c.sub)),
        ]),
      );

  Widget _tool(C c, IconData icon, String title, String text, String page) => Panel(
        onTap: () => Native.windowsSettings(page),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          IconDisc(icon, color: c.goldInk, bg: c.goldSoft),
          const SizedBox(width: 15),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: ts(15.5, c.ink, FontWeight.w800, 1.3)),
              const SizedBox(height: 4),
              Text(text, style: ts(13.5, c.sub)),
            ]),
          ),
          Icon(Icons.open_in_new_rounded, size: 18, color: c.sub),
        ]),
      );
}
