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
import 'phone_lists.dart';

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

  Future<void> _open(Widget page) async {
    final gone = await Navigator.push<Map<String, int>>(context, MaterialPageRoute(builder: (_) => page));
    if (gone == null || gone.isEmpty || !mounted) return;
    final s = scan!;
    bool keep(Shot x) => !gone.containsKey(x.id);
    setState(() => scan = PhoneScan(s.photos - gone.length, [
          for (final g in s.similar)
            if (g.where(keep).length > 1) g.where(keep).toList()
        ], s.screenshots.where(keep).toList(), s.videos.where(keep).toList()));
    widget.store.add(HistoryItem(DateTime.now(), 'temizlik', 'Fotoğraf ve videolar',
        gone.values.fold(0, (a, b) => a + b), gone.length));
    await _disk();
  }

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
    int sum(Iterable<Shot> l) => l.fold(0, (a, b) => a + b.size);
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
            CardGrid(minWidth: 150, maxColumns: 3, gap: 12, children: [
              _card(c, 'foto', Icons.photo_library_rounded, 'Benzer fotoğraflar',
                  s == null ? 'Seri çekimler ve kopyalar' : '${count(s.similar.length)} grup',
                  s == null ? null : sum(s.similar.expand((g) => g.skip(1))),
                  s == null || s.similar.isEmpty ? null : () => _open(SimilarPage(s.similar, lib))),
              _card(c, 'film', Icons.movie_rounded, 'Büyük videolar',
                  s == null ? '30 MB\'tan büyükler' : '${count(s.videos.length)} video', s == null ? null : sum(s.videos),
                  s == null || s.videos.isEmpty
                      ? null
                      : () => _open(ShotListPage('Büyük videolar', 'En büyükler üstte', s.videos, lib))),
              _card(c, 'ekran', Icons.screenshot_rounded, 'Ekran görüntüleri',
                  s == null ? 'Unutulanlar' : '${count(s.screenshots.length)} görüntü',
                  s == null ? null : sum(s.screenshots),
                  s == null || s.screenshots.isEmpty
                      ? null
                      : () => _open(ShotListPage('Ekran görüntüleri', 'En eskiler üstte', s.screenshots, lib))),
              _card(c, 'dosya', Icons.folder_open_rounded, 'Belgeler',
                  'PDF, Word, ses, arşiv. Seçin, en büyükler üstte dizilsin.', null, _docs),
              if (Platform.isAndroid || widget.library != null)
                _card(c, 'cihaz', Icons.storage_rounded, 'Uygulama önbellekleri',
                    'Bunları yalnız Android silebilir. Depolama ayarını açar.', null, lib.openStorage),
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
