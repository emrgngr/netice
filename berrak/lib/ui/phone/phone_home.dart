import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../ads/ad_slot.dart';
import '../../ads/ads.dart';
import '../../core/app_info.dart';
import '../../core/format.dart';
import '../../core/history.dart';
import '../../core/native.dart';
import '../../core/phone_library.dart';
import '../theme.dart';
import '../widgets.dart';
import 'phone_guide.dart';
import 'phone_lists.dart';
import 'phone_shrink.dart';
import 'phone_swipe.dart';
import 'phone_tools.dart';

class PhoneHome extends StatefulWidget {
  final Store store;
  final PhoneLibrary? library;
  const PhoneHome({super.key, required this.store, this.library});
  @override
  State<PhoneHome> createState() => _PhoneHomeState();
}

class _PhoneHomeState extends State<PhoneHome> {
  late final lib = widget.library ?? RealPhoneLibrary();
  DiskInfo? disk;
  PhoneScan? scan;
  Access? access;
  int done = 0, total = 0;
  bool busy = false, _stop = false, _picking = false;

  @override
  void initState() {
    super.initState();
    _disk();
  }

  @override
  void dispose() {
    _stop = true;
    super.dispose();
  }

  Future<void> _disk() async {
    final d = await lib.disk();
    if (mounted) setState(() => disk = d);
  }

  Future<void> _scan() async {
    setState(() {
      busy = true;
      _stop = false;
      done = total = 0;
    });
    try {
      access = await lib.ask();
      if (access == Access.none) return;
      final r = await lib.scan((d, t) {
        if (mounted) {
          setState(() {
            done = d;
            total = t;
          });
        }
      }, () => _stop);
      if (mounted) scan = r;
    } catch (e) {
      if (mounted) toast(context, 'Tarama yarıda kaldı: $e');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  /// Silme yapabilen bir sayfayı açar; dönünce sonuçları ve geçmişi günceller.
  Future<void> _open(String title, Widget page) async {
    final gone = await Navigator.push<Map<String, int>>(context, MaterialPageRoute(builder: (_) => page));
    if (gone == null || gone.isEmpty || !mounted) return;
    setState(() => scan = scan?.without(gone.keys.toSet()));
    widget.store.add(HistoryItem(DateTime.now(), 'temizlik', title, gone.values.fold(0, (a, b) => a + b), gone.length));
    await _disk();
  }

  void _show(Widget page) => Navigator.push<void>(context, MaterialPageRoute(builder: (_) => page));

  Future<void> _docs() async {
    if (_picking) return;
    _picking = true;
    try {
      final l = await lib.pickDocs();
      if (l.isEmpty || !mounted) return;
      final gone = await Navigator.push<Map<String, int>>(
          context, MaterialPageRoute(builder: (_) => DocsPage(l, lib)));
      if (gone == null || gone.isEmpty || !mounted) return;
      widget.store.add(HistoryItem(DateTime.now(), 'temizlik', 'Belgeler',
          gone.values.fold(0, (a, b) => a + b), gone.length));
      await _disk();
    } catch (e) {
      if (mounted) toast(context, 'Dosya penceresi açılamadı: $e');
    } finally {
      _picking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final s = scan;
    final month = widget.store.freedSince(DateTime(DateTime.now().year, DateTime.now().month));
    return Scaffold(
      bottomNavigationBar: const SafeArea(top: false, child: AdSlot.banner(AdPage.home)),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: c.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.fromLTRB(18, 14, 18, 28), children: [
            Row(children: [
              Image.asset('assets/brand/simge.png', width: 44, cacheWidth: 140),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Netice', style: ts(21, c.ink, FontWeight.w800, 1.1)),
                  Text(appWord, style: ts(11, c.em, FontWeight.w800, 1.5).copyWith(letterSpacing: 4)),
                ]),
              ),
              IconButton(
                tooltip: 'Gece ve gündüz görünümü',
                onPressed: () => _settings(context),
                icon: Icon(Icons.tune_rounded, color: c.sub),
              ),
            ]),
            const SizedBox(height: 18),
            Hero2(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  if (disk != null) ...[DiskRing(disk!.ratio, size: 112), const SizedBox(width: 18)],
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(disk == null ? 'Telefonunuza bakalım' : '${bytes(disk!.free)} boş yer',
                          style: ts(22, Colors.white, FontWeight.w800, 1.2)),
                      const SizedBox(height: 5),
                      Text(disk == null ? 'Tarama hiçbir şeyi silmez.' : 'Toplam ${bytes(disk!.total)}. Tarama hiçbir şeyi silmez.',
                          style: ts(14, const Color(0xFFD5EBE2))),
                    ]),
                  ),
                ]),
                const SizedBox(height: 20),
                if (busy) ...[
                  ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                          value: total == 0 ? null : done / total, minHeight: 8,
                          color: const Color(0xFFE9C46A), backgroundColor: const Color(0x33FFFFFF))),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(
                        child: Text(total == 0 ? 'Başlıyor…' : '${count(done)} / ${count(total)} bakıldı',
                            style: ts(14, Colors.white, FontWeight.w600))),
                    TextButton(
                        onPressed: () => _stop = true,
                        child: const Text('Durdur', style: TextStyle(color: Colors.white))),
                  ]),
                ] else
                  GoldButton(s == null ? 'Fotoğraf ve videoları tara' : 'Yeniden tara', Icons.search_rounded, _scan),
              ]),
            ),
            const SizedBox(height: 16),
            if (access == Access.none)
              EmptyNote('guvenlik', Icons.lock_rounded, 'Fotoğraflara izin gerekiyor',
                  'İzin vermeden tarama yapılamaz. Fotoğraflarınız telefondan çıkmaz.',
                  action: FilledButton(onPressed: lib.openSettings, child: const Text('İzin ayarını aç'))),
            if (access == Access.limited)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Panel(
                  color: c.goldSoft, onTap: lib.openSettings, padding: const EdgeInsets.all(16),
                  child: Row(children: [
                    Icon(Icons.info_rounded, color: c.goldInk),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text('Yalnız seçtiğiniz fotoğraflara bakıldı. Hepsi için izin ayarını açın.',
                            style: ts(14, c.ink, FontWeight.w600))),
                  ]),
                ),
              ),
            if (s != null) _map(c, s),
            if (s != null) ..._tips(c, s),
            _head(c, 'Fotoğraf ve videolar'),
            _swipe(c, s),
            const SizedBox(height: 12),
            CardGrid(minWidth: 150, maxColumns: 3, gap: 12, children: [
              _shots(c, 'ayni', Icons.copy_rounded, 'Aynı fotoğraflar', 'Birebir kopyalar', s, s?.same.expand((g) => g.skip(1)),
                  s == null ? '' : '${count(s.same.length)} grup', () => SimilarPage(s!.same, lib, exact: true)),
              _shots(c, 'foto', Icons.photo_library_rounded, 'Benzer fotoğraflar', 'Seri çekimler', s, s?.similar.expand((g) => g.skip(1)),
                  s == null ? '' : '${count(s.similar.length)} grup', () => SimilarPage(s!.similar, lib)),
              _shots(c, 'bulanik', Icons.blur_on_rounded, 'Bulanık fotoğraflar', 'Net çıkmamış olanlar', s, s?.blurry,
                  s == null ? '' : '${count(s.blurry.length)} fotoğraf',
                  () => ShotListPage('Bulanık fotoğraflar', 'Kararı siz verin', s!.blurry, lib,
                      note: 'Berrak yanılabilir. Büyük görmek için fotoğrafa basılı tutun.')),
              _shots(c, 'film', Icons.movie_rounded, 'Büyük videolar', '30 MB\'tan büyükler', s, s?.videos,
                  s == null ? '' : '${count(s.videos.length)} video',
                  () => ShotListPage('Büyük videolar', 'En büyükler üstte', s!.videos, lib)),
              _card(c, 'kucult', Icons.compress_rounded, 'Videoları küçült',
                  s == null ? 'Silmeden yer açın' : '${count(ShrinkTo.hd.worth(s.all).length)} video küçülebilir',
                  s == null ? null : _gain(s), busy ? null : s == null ? _scan : _gain(s) == 0 ? null : () => _shrink(s)),
              _shots(c, 'ekran', Icons.screenshot_rounded, 'Ekran görüntüleri', 'Unutulanlar', s, s?.screenshots,
                  s == null ? '' : '${count(s.screenshots.length)} görüntü',
                  () => ShotListPage('Ekran görüntüleri', 'En eskiler üstte', s!.screenshots, lib)),
              _shots(c, 'video', Icons.videocam_rounded, 'Ekran kayıtları', 'Ekranı çektiğiniz videolar', s, s?.records,
                  s == null ? '' : '${count(s.records.length)} kayıt',
                  () => ShotListPage('Ekran kayıtları', 'En büyükler üstte', s!.records, lib)),
              if (_android)
                _shots(c, 'sohbet', Icons.forum_rounded, 'WhatsApp medyası', 'Gelen fotoğraf ve videolar', s, s?.chat,
                    s == null ? '' : '${count(s.chat.length)} öğe',
                    () => ShotListPage('WhatsApp medyası', 'En büyükler üstte', s!.chat, lib,
                        note: 'Silinen fotoğraf ve videolar WhatsApp sohbetinde de açılmaz.')),
            ]),
            _head(c, 'Dosya ve uygulamalar'),
            CardGrid(minWidth: 150, maxColumns: 3, gap: 12, children: [
              _card(c, 'dosya', Icons.folder_open_rounded, 'Belgeler',
                  'PDF, Word, ses, arşiv. Seçin, en büyükler üstte dizilsin.', null, _docs),
              if (_android) ...[
                _card(c, 'uygulama', Icons.apps_rounded, 'Uygulamalar', 'Yer kaplayanları ve açmadıklarınızı bulun, kaldırın.', null,
                    () async {
                  final gone = await Navigator.push<Map<String, int>>(context, MaterialPageRoute(builder: (_) => AppsPage(lib)));
                  if (gone == null || gone.isEmpty || !mounted) return;
                  widget.store.add(HistoryItem(DateTime.now(), 'temizlik', 'Kaldırılan uygulamalar',
                      gone.values.fold(0, (a, b) => a + b), gone.length));
                  await _disk();
                }),
                _card(c, 'onbellek', Icons.cached_rounded, 'Önbellekler',
                    'Bunları yalnız Android silebilir. Depolama ayarını açar.', null, lib.openStorage),
              ],
            ]),
            _head(c, 'Telefonunuz'),
            CardGrid(minWidth: 150, maxColumns: 3, gap: 12, children: [
              _card(c, 'oneri', Icons.lightbulb_rounded, 'Bir daha dolmasın', 'Çerez, sohbet ve kamera ayarları için kısa yollar.', null,
                  () => _show(const GuidePage())),
              _card(c, 'durum', Icons.monitor_heart_rounded, 'Telefon durumu', 'Pil, sıcaklık, bellek ve öneriler.', null,
                  () => _show(StatusPage(lib, disk))),
              _card(c, 'rapor', Icons.history_rounded, 'Geçmiş', month > 0 ? 'Bu ay ${bytes(month)} yer açtınız.' : 'Ne zaman, ne kadar yer açtınız?', null,
                  () => _show(PhoneHistoryPage(widget.store))),
            ]),
            const AdSlot.card(AdPage.home, padding: EdgeInsets.only(top: 16)),
            const SizedBox(height: 16),
            Panel(
              color: c.emSoft, padding: const EdgeInsets.all(18),
              child: Row(children: [
                const Art('guvenlik', Icons.verified_user_rounded, size: 62),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                      '${month > 0 ? 'Bu ay ${bytes(month)} temizlediniz. ' : ''}'
                      'Dosyalarınız telefondan çıkmaz. Siz seçip onaylamadan hiçbir şey silinmez.',
                      style: ts(14, c.ink, FontWeight.w600)),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  int _gain(PhoneScan s) => ShrinkTo.hd.worth(s.all).fold(0, (a, v) => a + v.size - ShrinkTo.hd.estimate(v.seconds));

  Future<void> _shrink(PhoneScan s) => _open('Küçültülen videolar', ShrinkPage(s.all.where((x) => x.video).toList(), lib));

  /// Taramada bulunanlardan en çok yer açacak dört iş, büyükten küçüğe.
  List<Widget> _tips(C c, PhoneScan s) {
    int sum(Iterable<Shot> l) => l.fold(0, (a, b) => a + b.size);
    final l = [
      (Icons.movie_rounded, 'Büyük videolara bakın', '${count(s.videos.length)} video en çok yeri kaplıyor.', sum(s.videos),
          () => _open('Büyük videolar', ShotListPage('Büyük videolar', 'En büyükler üstte', s.videos, lib))),
      (Icons.compress_rounded, 'Videoları küçültün', 'Silmeye kıyamadıklarınız için. Görüntü biraz yumuşar.', _gain(s), () => _shrink(s)),
      (Icons.copy_rounded, 'Aynı fotoğrafların fazlasını silin', 'Birebir kopyalar, birer tanesi kalır.', sum(s.same.expand((g) => g.skip(1))),
          () => _open('Aynı fotoğraflar', SimilarPage(s.same, lib, exact: true))),
      (Icons.photo_library_rounded, 'Seri çekimlerden birini seçin', '${count(s.similar.length)} grupta birbirine benzeyen kareler var.',
          sum(s.similar.expand((g) => g.skip(1))), () => _open('Benzer fotoğraflar', SimilarPage(s.similar, lib))),
      if (_android)
        (Icons.forum_rounded, 'WhatsApp medyasını ayıklayın', 'Gruplardan gelen ve unutulan fotoğraf ve videolar.', sum(s.chat),
            () => _open('WhatsApp medyası', ShotListPage('WhatsApp medyası', 'En büyükler üstte', s.chat, lib,
                note: 'Silinen fotoğraf ve videolar WhatsApp sohbetinde de açılmaz.'))),
      (Icons.screenshot_rounded, 'Eski ekran görüntülerini silin', '${count(s.screenshots.length)} ekran görüntüsü birikmiş.', sum(s.screenshots),
          () => _open('Ekran görüntüleri', ShotListPage('Ekran görüntüleri', 'En eskiler üstte', s.screenshots, lib))),
    ].where((t) => t.$4 >= 20 << 20).toList()
      ..sort((a, b) => b.$4.compareTo(a.$4));
    if (l.isEmpty) return const [];
    return [
      _head(c, 'Yer açma önerileri'),
      for (final (i, t) in l.take(4).indexed)
        Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
          child: Panel(
            padding: const EdgeInsets.all(15), onTap: busy ? null : t.$5,
            child: Row(children: [
              IconDisc(t.$1, size: 46),
              const SizedBox(width: 13),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.$2, style: ts(15, c.ink, FontWeight.w800, 1.3)),
                  const SizedBox(height: 2),
                  Text(t.$3, style: ts(13, c.sub, FontWeight.w500, 1.35)),
                  const SizedBox(height: 8),
                  Pill('En çok ${bytes(t.$4)}'),
                ]),
              ),
              Icon(Icons.arrow_forward_rounded, color: c.em, size: 20),
            ]),
          ),
        ),
    ];
  }

  bool get _android => Platform.isAndroid || widget.library != null;

  Widget _head(C c, String t) =>
      Padding(padding: const EdgeInsets.fromLTRB(2, 24, 2, 12), child: Text(t, style: ts(18, c.ink, FontWeight.w800)));

  /// Tarama yapılmadıysa karta dokunmak taramayı başlatır.
  Widget _shots(C c, String art, IconData icon, String title, String text, PhoneScan? s, Iterable<Shot>? list, String found,
          Widget Function() page) =>
      _card(c, art, icon, title, s == null ? text : found, list?.fold<int>(0, (a, b) => a + b.size),
          busy ? null : s == null ? _scan : list!.isEmpty ? null : () => _open(title, page()));

  Widget _swipe(C c, PhoneScan? s) => Panel(
        padding: const EdgeInsets.all(16),
        onTap: busy
            ? null
            : s == null
                ? _scan
                : s.all.isEmpty
                    ? null
                    : () => _open('Kaydırarak ayıklananlar', SwipeStart(s.all, lib)),
        child: Row(children: [
          const Art('kaydir', Icons.swipe_rounded, size: 88),
          const SizedBox(width: 15),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Kaydırarak ayıkla', style: ts(17, c.ink, FontWeight.w800, 1.25)),
              const SizedBox(height: 4),
              Text('Fotoğraflarınıza tek tek bakın: sağa kaydırın kalsın, sola kaydırın silinsin.', style: ts(13.5, c.sub, FontWeight.w500, 1.35)),
            ]),
          ),
          Icon(Icons.arrow_forward_rounded, color: c.em),
        ]),
      );

  /// Depolamayı neyin doldurduğu.
  Widget _map(C c, PhoneScan s) {
    final d = disk;
    if (d == null) return const SizedBox();
    final other = d.used - s.photoBytes - s.videoBytes;
    final parts = [
      ('Fotoğraflar', s.photoBytes, const Color(0xFF10B981)),
      ('Videolar', s.videoBytes, const Color(0xFFE0A93B)),
      ('Uygulama ve diğer', other < 0 ? 0 : other, const Color(0xFF3B6FB6)),
      ('Boş', d.free, c.dark ? const Color(0xFF35564A) : const Color(0xFFD9D3C2)),
    ];
    return Panel(
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(s.hint == 0 ? 'Gözden geçirilecek bir şey yok' : '${bytes(s.hint)} gözden geçirilebilir', style: ts(19, c.ink, FontWeight.w800, 1.25)),
        const SizedBox(height: 3),
        Text('${count(s.photos)} fotoğrafa bakıldı. Neyin gideceğine siz karar verirsiniz.', style: ts(13.5, c.sub)),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: SizedBox(
            height: 18,
            child: Row(children: [
              for (final (i, p) in parts.indexed)
                if (p.$2 > 0)
                  Expanded(
                      flex: (p.$2 / d.total * 1000).round().clamp(8, 1000),
                      child: Container(margin: EdgeInsets.only(left: i == 0 ? 0 : 2), color: p.$3)),
            ]),
          ),
        ),
        const SizedBox(height: 13),
        Wrap(spacing: 18, runSpacing: 9, children: [
          for (final p in parts)
            Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 11, height: 11, decoration: BoxDecoration(color: p.$3, borderRadius: BorderRadius.circular(4))),
              const SizedBox(width: 7),
              Text('${p.$1} ', style: ts(13, c.sub, FontWeight.w600)),
              Text(bytes(p.$2), style: ts(13, c.ink, FontWeight.w800)),
            ]),
        ]),
      ]),
    );
  }

  Widget _card(C c, String art, IconData icon, String title, String text, int? size, VoidCallback? onTap) => Panel(
        onTap: onTap, padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Art(art, icon, size: 76),
          const SizedBox(height: 10),
          Text(title, style: ts(15.5, c.ink, FontWeight.w800, 1.25)),
          const SizedBox(height: 3),
          Text(text, style: ts(13, c.sub, FontWeight.w500, 1.3)),
          const Spacer(),
          if (size != null) ...[
            const SizedBox(height: 10),
            Pill(size == 0 ? 'Temiz' : bytes(size)),
          ],
        ]),
      );

  void _settings(BuildContext context) => showModalBottomSheet<void>(
        context: context, backgroundColor: C.of(context).card, showDragHandle: true,
        builder: (x) => StatefulBuilder(builder: (x, set) {
          final c = C.of(context);
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Görünüm', style: ts(18, c.ink, FontWeight.w800)),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final e in const {'auto': 'Telefonla aynı', 'gunduz': 'Gündüz', 'gece': 'Gece'}.entries)
                    Choice(e.value, widget.store.prefs.theme == e.key, () {
                      widget.store.prefs.theme = e.key;
                      widget.store.savePrefs();
                      themeChanged.value++;
                      Navigator.pop(x);
                    }),
                ]),
                const SizedBox(height: 18),
                Text('Açılış animasyonu', style: ts(15, c.ink, FontWeight.w800)),
                const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final e in const {true: 'Göster', false: 'Gösterme'}.entries)
                    Choice(e.value, widget.store.prefs.splash == e.key, () {
                      widget.store.prefs.splash = e.key;
                      widget.store.savePrefs();
                      set(() {});
                    }),
                ]),
                if (widget.store.prefs.splash) ...[
                  const SizedBox(height: 18),
                  Text('Açılış melodisi', style: ts(15, c.ink, FontWeight.w800)),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final e in const {true: 'Çal', false: 'Çalma'}.entries)
                      Choice(e.value, widget.store.prefs.melody == e.key, () {
                        widget.store.prefs.melody = e.key;
                        widget.store.savePrefs();
                        set(() {});
                      }),
                  ]),
                ],
                const SizedBox(height: 18),
                Text(privacyNote, style: ts(13, c.sub)),
                const SizedBox(height: 10),
                Text('$appName $appVersion · $appSite', style: ts(12.5, c.sub)),
              ]),
            ),
          );
        }),
      );
}

/// Telefonda görünüm değişince uygulama yeniden çizilir.
final themeChanged = ValueNotifier(0);
