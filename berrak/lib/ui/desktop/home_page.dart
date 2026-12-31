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
  final ValueChanged<int> go;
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
                GoldButton(s.junkBusy ? 'Bakılıyor…' : 'Taramayı başlat', Icons.search_rounded,
                    s.junkBusy ? null : () {
                  go(1);
                  s.scanJunk();
                }),
              ]),
            ),
            if (big) const Art('kahraman', Icons.laptop_windows_rounded, size: 220),
          ]);
        }),
      ),
      const SectionTitle('Ne yapmak istersiniz?'),
      CardGrid(minWidth: 235, children: [
        _card(context, 'onbellek', Icons.auto_awesome, 'Önbelleği temizle',
            'Tarayıcı kopyaları ve geçici dosyalar. Kendiliğinden yeniden oluşur, silmek güvenlidir.',
            s.junk == null ? null : '${bytes(s.junkTotal)} bulundu', () => go(1)),
        _card(context, 'dosya', Icons.folder_copy_rounded, 'Dosyalarıma bak',
            'Birbirinin aynı dosyalar, büyük dosyalar, unutulan indirilenler ve boş klasörler.',
            f == null ? null : '${bytes(waste)} fazla kopya', () => go(2)),
        _card(context, 'geri', Icons.settings_backup_restore_rounded, 'Geri getir',
            'Yanlışlıkla kaldırdığınız dosyayı tek tuşla eski yerine koyun.',
            s.box.items.isEmpty ? 'Kutu boş' : '${count(s.box.items.length)} dosya bekliyor', () => go(3)),
        _card(context, 'rapor', Icons.description_rounded, 'Rapor al',
            'Ne temizlendi, ne kadar yer açıldı? Kurumunuz için imzalı PDF.',
            month == 0 ? null : 'Bu ay ${bytes(month)} açıldı', () => go(4)),
      ]),
      const AdSlot.card(AdPage.home),
      if (s.disks.length > 1) ...[
        const SectionTitle('Diskler'),
        CardGrid(minWidth: 235, children: [for (final x in s.disks) _disk(c, x)]),
      ],
      if (s.places.windows) ...[
        const SectionTitle('Windows ayarları'),
        CardGrid(minWidth: 300, maxColumns: 3, children: [
          _tool(c, Icons.rocket_launch_rounded, 'Başlangıç uygulamaları',
              'Bilgisayar yavaş açılıyorsa, kendiliğinden başlayan programları buradan kapatın.', 'startupapps'),
          _tool(c, Icons.apps_rounded, 'Yüklü uygulamalar', 'Kullanmadığınız programları kaldırın.', 'appsfeatures'),
          _tool(c, Icons.system_update_alt_rounded, 'Windows güncelleme artıkları',
              'Bunları yalnız Windows güvenle siler. Depolama sayfasında "Geçici dosyalar"ı açın.', 'storagesense'),
        ]),
      ],
    ]);
  }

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
