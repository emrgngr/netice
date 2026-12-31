import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/phone_library.dart';
import '../theme.dart';
import '../widgets.dart';

/// Telefon sayfalarının ortak üst çubuğu.
AppBar phoneBar(BuildContext context, String title, String sub, VoidCallback back, [List<Widget> actions = const []]) {
  final c = C.of(context);
  return AppBar(
    backgroundColor: c.bg, surfaceTintColor: Colors.transparent, foregroundColor: c.ink, toolbarHeight: 70,
    leading: IconButton(tooltip: 'Geri', onPressed: back, icon: const Icon(Icons.arrow_back_rounded)),
    title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: ts(19, c.ink, FontWeight.w800, 1.2)),
      Text(sub, style: ts(13, c.sub)),
    ]),
    actions: actions,
  );
}

/// Seçim ve silme; iki liste sayfasının ortak tabanı.
/// Sayfa kapanınca silinenleri (kimlik → boyut) ana sayfaya verir.
mixin _Picking<T extends StatefulWidget> on State<T> {
  PhoneLibrary get lib;
  final selected = <String, int>{}, gone = <String, int>{};
  bool deleting = false;

  void toggle(Shot s) => setState(() => selected.containsKey(s.id) ? selected.remove(s.id) : selected[s.id] = s.size);

  Future<void> removeSelected() async {
    final n = selected.length;
    if (!lib.recoverable &&
        !await confirm(context, title: '${count(n)} öğe kalıcı silinsin mi?',
            lines: ['Bu telefonun Android sürümünde çöp kutusu yok. Silinenler geri gelmez.'],
            ok: 'Kalıcı sil', danger: true)) {
      return;
    }
    if (!mounted) return;
    setState(() => deleting = true);
    try {
      final r = await lib.remove(selected.keys.toList());
      if (!mounted) return;
      var size = 0;
      for (final id in r) {
        final s = selected.remove(id);
        if (s == null) continue;
        size += s;
        gone[id] = s;
      }
      if (r.isNotEmpty) {
        toast(context, lib.recoverable
            ? '${count(r.length)} öğe telefonun çöp kutusuna taşındı (${bytes(size)}). Yer, çöp kutusu boşalınca açılır. 30 gün geri alabilirsiniz.'
            : '${count(r.length)} öğe silindi, ${bytes(size)} yer açıldı.');
      }
    } catch (e) {
      if (mounted) toast(context, 'Silinemedi: $e');
    } finally {
      if (mounted) setState(() => deleting = false);
    }
  }

  Widget frame(String title, String sub, List<Widget> actions, Widget body) {
    final size = selected.values.fold(0, (a, b) => a + b);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) Navigator.of(context).pop(gone);
      },
      child: Scaffold(
        appBar: phoneBar(context, title, sub, () => Navigator.of(context).pop(gone), actions),
        body: SafeArea(top: false, bottom: selected.isEmpty, child: body),
        bottomNavigationBar: selected.isEmpty
            ? null
            : SafeArea(
                top: false,
                child: ActionBar2(title: '${bytes(size)} seçili', sub: '${count(selected.length)} öğe', actions: [
                  OutlinedButton(
                      onPressed: deleting ? null : () => setState(selected.clear), child: const Text('Seçimi kaldır')),
                  FilledButton.icon(
                      onPressed: deleting ? null : removeSelected, icon: const Icon(Icons.delete_rounded, size: 20),
                      label: const Text('Sil')),
                ])),
      ),
    );
  }
}

/// Basılı tutunca fotoğraf büyük açılır; iki parmakla yakınlaşır.
void _large(BuildContext context, Shot s) => showDialog<void>(
      context: context, barrierColor: const Color(0xEE000000),
      builder: (x) => Dialog.fullscreen(
        backgroundColor: Colors.transparent,
        child: SafeArea(
          child: Column(children: [
            Row(children: [
              const SizedBox(width: 18),
              Expanded(
                  child: Text('${day(s.at)} · ${s.width}×${s.height} · ${bytes(s.size)}',
                      style: ts(14, Colors.white, FontWeight.w700))),
              IconButton(
                  tooltip: 'Kapat', onPressed: () => Navigator.pop(x),
                  icon: const Icon(Icons.close_rounded, color: Colors.white)),
            ]),
            Expanded(
              child: FutureBuilder(
                future: s.thumb(1400),
                builder: (_, d) => d.data == null
                    ? const Center(child: CircularProgressIndicator(color: Colors.white))
                    : InteractiveViewer(maxScale: 6, child: Center(child: Image.memory(d.data!, fit: BoxFit.contain))),
              ),
            ),
          ]),
        ),
      ),
    );

class _Thumb extends StatefulWidget {
  final Shot shot;
  final bool on, best;
  final VoidCallback? onTap;
  const _Thumb(this.shot, {super.key, required this.on, this.best = false, this.onTap});
  @override
  State<_Thumb> createState() => _ThumbState();
}

class _ThumbState extends State<_Thumb> {
  late final Future<Uint8List?> data = widget.shot.thumb(300);

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final s = widget.shot;
    return Semantics(
      button: true, selected: widget.on, label: '${day(s.at)}, ${bytes(s.size)}',
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: () => _large(context, s),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(fit: StackFit.expand, children: [
            FutureBuilder(
              future: data,
              builder: (_, x) => x.data == null
                  ? ColoredBox(color: c.emSoft, child: Icon(Icons.image_rounded, color: c.em))
                  : Image.memory(x.data!, fit: BoxFit.cover, gaplessPlayback: true),
            ),
            if (widget.on)
              DecoratedBox(
                  decoration: BoxDecoration(
                      color: const Color(0x55047857), border: Border.all(color: const Color(0xFF10B981), width: 4),
                      borderRadius: BorderRadius.circular(16))),
            Positioned(
              top: 7, right: 7,
              child: Icon(widget.on ? Icons.check_circle_rounded : Icons.circle_outlined, size: 25,
                  color: Colors.white, shadows: const [Shadow(blurRadius: 5)]),
            ),
            Positioned(
              left: 6, bottom: 6, right: 6,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: widget.best ? const Color(0xFF047857) : const Color(0xB3000000),
                      borderRadius: BorderRadius.circular(10)),
                  child: Text(
                      widget.best ? 'Kalsın önerisi' : '${bytes(s.size)}${s.seconds > 0 ? ' · ${s.seconds ~/ 60}:${(s.seconds % 60).toString().padLeft(2, '0')}' : ''}',
                      style: ts(11.5, Colors.white, FontWeight.w700, 1.2)),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Telefonun dosya penceresinden seçilen belgeler, büyükten küçüğe.
class DocsPage extends StatefulWidget {
  final List<Doc> docs;
  final PhoneLibrary lib;
  const DocsPage(this.docs, this.lib, {super.key});
  @override
  State<DocsPage> createState() => _DocsPageState();
}

class _DocsPageState extends State<DocsPage> with _Picking {
  @override
  PhoneLibrary get lib => widget.lib;
  late var docs = mergeDocs(const [], widget.docs);
  bool picking = false;

  @override
  void initState() {
    super.initState();
    _select(docs);
  }

  void _select(Iterable<Doc> l) => selected.addAll({for (final d in l) if (d.canDelete) d.id: d.size});

  Future<void> _add() async {
    setState(() => picking = true);
    try {
      final l = await lib.pickDocs();
      if (!mounted) return;
      final known = {for (final d in docs) d.id};
      setState(() {
        _select(l.where((d) => !known.contains(d.id)));
        docs = mergeDocs(docs, l);
      });
    } catch (e) {
      if (mounted) toast(context, 'Dosya penceresi açılamadı: $e');
    } finally {
      if (mounted) setState(() => picking = false);
    }
  }

  @override
  Future<void> removeSelected() async {
    final n = selected.length, total = selected.values.fold(0, (a, b) => a + b);
    final names = [for (final d in docs) if (selected.containsKey(d.id)) d.name];
    if (!await confirm(context, title: '${count(n)} dosya kalıcı silinsin mi?',
        lines: [
          '${names.take(3).join('\n')}${n > 3 ? '\nve ${count(n - 3)} dosya daha' : ''}',
          'Toplam ${bytes(total)}. Bu dosyalar çöp kutusuna gitmez, geri getirilemez.',
          if (Platform.isIOS) 'iCloud gibi bir bulut klasöründeki dosya, bulutta ve diğer cihazlarınızda da silinir.',
        ],
        ok: 'Kalıcı sil', danger: true)) {
      return;
    }
    if (!mounted) return;
    setState(() => deleting = true);
    try {
      final r = await lib.removeDocs(selected.keys.toList());
      if (!mounted) return;
      var size = 0;
      for (final id in r) {
        final s = selected.remove(id);
        if (s == null) continue;
        size += s;
        gone[id] = s;
      }
      docs = docs.where((d) => !gone.containsKey(d.id)).toList();
      final left = n - r.length;
      toast(context, [
        if (r.isNotEmpty) '${count(r.length)} dosya silindi, ${bytes(size)} yer açıldı.',
        if (left > 0) '${count(left)} dosyanın silinmesine telefon izin vermedi. Onu telefonun Dosyalar uygulamasından silebilirsiniz.',
      ].join(' '));
    } catch (e) {
      if (mounted) toast(context, 'Silinemedi: $e');
    } finally {
      if (mounted) setState(() => deleting = false);
    }
  }

  static (IconData, Color) _look(String ext) => switch (ext) {
        'pdf' => (Icons.picture_as_pdf_rounded, const Color(0xFFC62828)),
        'doc' || 'docx' || 'odt' || 'rtf' || 'txt' => (Icons.description_rounded, const Color(0xFF1565C0)),
        'xls' || 'xlsx' || 'ods' || 'csv' => (Icons.table_chart_rounded, const Color(0xFF047857)),
        'ppt' || 'pptx' || 'odp' => (Icons.slideshow_rounded, const Color(0xFFB45309)),
        'zip' || 'rar' || '7z' || 'gz' || 'tar' => (Icons.folder_zip_rounded, const Color(0xFF6D4C41)),
        'mp3' || 'm4a' || 'wav' || 'ogg' || 'flac' || 'opus' => (Icons.audio_file_rounded, const Color(0xFF6A1B9A)),
        'mp4' || 'mov' || 'mkv' || 'avi' || 'webm' => (Icons.video_file_rounded, const Color(0xFF283593)),
        'jpg' || 'jpeg' || 'png' || 'heic' || 'webp' || 'gif' => (Icons.image_rounded, const Color(0xFF00838F)),
        'apk' => (Icons.android_rounded, const Color(0xFF2E7D32)),
        _ => (Icons.insert_drive_file_rounded, const Color(0xFF546E7A)),
      };

  Widget _row(C c, Doc d) {
    final on = selected.containsKey(d.id);
    final (icon, color) = _look(d.ext);
    return Semantics(
      selected: on,
      child: Panel(
        selected: on, padding: const EdgeInsets.all(14),
        onTap: deleting || !d.canDelete
            ? null
            : () => setState(() => on ? selected.remove(d.id) : selected[d.id] = d.size),
        child: Row(children: [
          IconDisc(icon, size: 50, color: Colors.white, bg: color),
          const SizedBox(width: 13),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(d.name, style: ts(14.5, c.ink, FontWeight.w700, 1.3)),
              const SizedBox(height: 4),
              Text('${bytes(d.size)}${d.at == null ? '' : ' · ${day(d.at!)}'}', style: ts(13, c.sub, FontWeight.w600)),
              if (!d.canDelete) ...[
                const SizedBox(height: 4),
                Text('Telefon bu dosyanın buradan silinmesine izin vermiyor.', style: ts(12.5, c.goldInk, FontWeight.w600)),
              ],
            ]),
          ),
          const SizedBox(width: 8),
          if (d.canDelete)
            Icon(on ? Icons.check_circle_rounded : Icons.circle_outlined, color: on ? c.em : c.sub, size: 26)
          else
            Icon(Icons.lock_rounded, color: c.sub, size: 22),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final can = docs.where((d) => d.canDelete).length;
    final all = can > 0 && selected.length == can;
    final more = OutlinedButton.icon(
        onPressed: picking || deleting ? null : _add, icon: const Icon(Icons.add_rounded, size: 20),
        label: const Text('Başka dosya ekle'));
    return frame(
      'Belgeler', '${count(docs.length)} dosya, en büyükler üstte',
      [
        TextButton(
            onPressed: can == 0 || deleting
                ? null
                : () => setState(() {
                      selected.clear();
                      if (!all) _select(docs);
                    }),
            child: Text(all ? 'Hiçbiri' : 'Hepsi')),
        const SizedBox(width: 6),
      ],
      docs.isEmpty
          ? ListView(padding: const EdgeInsets.all(18), children: [
              EmptyNote('geri', Icons.check_circle_rounded, 'Tertemiz', 'Seçtiğiniz dosyalar silindi.', action: more)
            ])
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: docs.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, i) => i < docs.length ? _row(c, docs[i]) : Center(child: more),
            ),
    );
  }
}

class SimilarPage extends StatefulWidget {
  final List<List<Shot>> groups;
  final PhoneLibrary lib;

  /// Birebir kopyalar mı (benzer değil)?
  final bool exact;
  const SimilarPage(this.groups, this.lib, {super.key, this.exact = false});
  @override
  State<SimilarPage> createState() => _SimilarPageState();
}

class _SimilarPageState extends State<SimilarPage> with _Picking {
  @override
  PhoneLibrary get lib => widget.lib;

  void _tap(List<Shot> g, Shot s) {
    // Gruptan en az bir fotoğraf her zaman kalır.
    if (!selected.containsKey(s.id) && g.where((x) => !selected.containsKey(x.id)).length == 1) {
      return toast(context, 'Bu gruptan en az bir fotoğraf kalmalı.');
    }
    toggle(s);
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final groups = [
      for (final g in widget.groups)
        if (g.where((s) => !gone.containsKey(s.id)).length > 1) g.where((s) => !gone.containsKey(s.id)).toList()
    ];
    return frame(
      widget.exact ? 'Aynı fotoğraflar' : 'Benzer fotoğraflar', '${count(groups.length)} grup', const [],
      ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        itemCount: groups.length + 1,
        itemBuilder: (_, i) {
          if (i == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Panel(
                color: c.emSoft, padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(widget.exact
                      ? 'Görüntüsü ve dosya boyutu aynı olan kopyalar. İlk çekilen kalsın diye önerilir, fazlaları seçip silebilirsiniz.'
                      : 'Her grupta en yüksek çözünürlüklü fotoğraf önce gelir. Benzer, aynı demek değildir: büyük görmek için fotoğrafa basılı tutun.',
                      style: ts(14, c.ink, FontWeight.w600)),
                  const SizedBox(height: 12),
                  FilledButton(
                      onPressed: () => setState(() {
                            selected.clear();
                            for (final g in groups) {
                              for (final s in g.skip(1)) {
                                selected[s.id] = s.size;
                              }
                            }
                          }),
                      child: const Text('Öneriler dışındakileri seç')),
                ]),
              ),
            );
          }
          final g = groups[i - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Panel(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${day(g.first.at)} · ${g.length} fotoğraf', style: ts(14.5, c.ink, FontWeight.w800)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: MediaQuery.sizeOf(context).width > 600 ? 5 : 3, mainAxisSpacing: 8, crossAxisSpacing: 8,
                  shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (final s in g)
                      _Thumb(s, key: ValueKey(s.id), on: selected.containsKey(s.id), best: s == g.first, onTap: () => _tap(g, s)),
                  ],
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

class ShotListPage extends StatefulWidget {
  final String title, sub;
  final List<Shot> shots;
  final PhoneLibrary lib;

  /// Açılışta hepsi seçili gelsin mi (kaydırarak ayıklamadan sonra)?
  final bool picked;
  final String? note;
  const ShotListPage(this.title, this.sub, this.shots, this.lib, {super.key, this.picked = false, this.note});
  @override
  State<ShotListPage> createState() => _ShotListPageState();
}

class _ShotListPageState extends State<ShotListPage> with _Picking {
  @override
  PhoneLibrary get lib => widget.lib;
  int order = 0;

  @override
  void initState() {
    super.initState();
    if (widget.picked) selected.addAll({for (final s in widget.shots) s.id: s.size});
  }

  @override
  Widget build(BuildContext context) {
    final list = widget.shots.where((s) => !gone.containsKey(s.id)).toList();
    if (order == 1) list.sort((a, b) => b.size.compareTo(a.size));
    if (order == 2) list.sort((a, b) => b.at.compareTo(a.at));
    if (order == 3) list.sort((a, b) => a.at.compareTo(b.at));
    final all = list.isNotEmpty && selected.length == list.length;
    return frame(
      widget.title, widget.sub,
      [
        TextButton(
            onPressed: list.isEmpty
                ? null
                : () => setState(() {
                      selected.clear();
                      if (!all) selected.addAll({for (final s in list) s.id: s.size});
                    }),
            child: Text(all ? 'Hiçbiri' : 'Hepsi')),
        const SizedBox(width: 6),
      ],
      list.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(18),
              child: EmptyNote('geri', Icons.check_circle_rounded, 'Tertemiz', 'Burada silinecek bir şey kalmadı.'))
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (widget.note != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                  child: Panel(
                      color: C.of(context).emSoft, padding: const EdgeInsets.all(14),
                      child: Text(widget.note!, style: ts(14, C.of(context).ink, FontWeight.w600))),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
                child: Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final (i, t) in const ['Önerilen', 'En büyük', 'En yeni', 'En eski'].indexed)
                    Choice(t, order == i, () => setState(() => order = i)),
                ]),
              ),
              Expanded(child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 150, mainAxisSpacing: 9, crossAxisSpacing: 9),
              itemCount: list.length,
              itemBuilder: (_, i) => _Thumb(list[i],
                  key: ValueKey(list[i].id), on: selected.containsKey(list[i].id), onTap: () => toggle(list[i])),
            ))]),
    );
  }
}
