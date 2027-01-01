import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/phone_library.dart';
import '../theme.dart';
import '../widgets.dart';
import 'phone_lists.dart';

/// Videoları silmeden küçültür. Yeni hâli galeriye eklenir; eskisi ancak
/// kullanıcı isterse, telefonun kendi onay penceresiyle silinir.
class ShrinkPage extends StatefulWidget {
  final List<Shot> videos;
  final PhoneLibrary lib;
  const ShrinkPage(this.videos, this.lib, {super.key});
  @override
  State<ShrinkPage> createState() => _ShrinkPageState();
}

class _ShrinkPageState extends State<ShrinkPage> {
  ShrinkTo to = ShrinkTo.hd;
  final selected = <String>{}, skipped = <String>{};

  /// Küçültülen, eskisi hâlâ duran videolar ve kazançları.
  final done = <String, int>{};
  final gone = <String, int>{};
  final problems = <String>[];
  Shot? now;
  double part = 0;
  int index = 0, total = 0;
  bool stop = false, deleting = false;

  List<Shot> get list => to.worth(widget.videos.where((s) => !done.containsKey(s.id) && !gone.containsKey(s.id) && !skipped.contains(s.id)));

  @override
  void dispose() {
    if (now != null) widget.lib.stopShrink();
    super.dispose();
  }

  Future<void> _run() async {
    final work = list.where((s) => selected.contains(s.id)).toList();
    final free = (await widget.lib.disk())?.free;
    if (!mounted) return;
    // Hepsinin yeni hâli ile galeriye eklenirken bir tanesinin geçici kopyası.
    final sizes = [for (final s in work) to.estimate(s.seconds)];
    final need = sizes.fold<int>(0, (a, b) => a + b) + sizes.fold<int>(0, (a, b) => b > a ? b : a);
    if (free != null && free < need + (200 << 20)) {
      return toast(context, 'Yeni videolar için ${bytes(need + (200 << 20))} boş yer gerekiyor. Daha az video seçin ya da önce biraz yer açın.');
    }
    setState(() {
      stop = false;
      total = work.length;
      problems.clear();
    });
    for (final (i, s) in work.indexed) {
      if (stop || !mounted) break;
      setState(() {
        index = i + 1;
        now = s;
        part = 0;
      });
      try {
        final size = await widget.lib.shrink(s, to, (v) {
          if (mounted) setState(() => part = v);
        });
        if (size > 0) {
          done[s.id] = s.size - size;
        } else if (!stop) {
          skipped.add(s.id);
          problems.add('${day(s.at)} tarihli video zaten küçük, olduğu gibi bırakıldı.');
        }
      } catch (_) {
        skipped.add(s.id);
        problems.add('${day(s.at)} tarihli video küçültülemedi, olduğu gibi duruyor.');
      }
      selected.remove(s.id);
    }
    if (mounted) setState(() => now = null);
  }

  Future<void> _removeOld() async {
    setState(() => deleting = true);
    try {
      for (final id in await widget.lib.remove(done.keys.toList())) {
        final v = done.remove(id);
        if (v != null) gone[id] = v;
      }
      if (mounted && done.isEmpty) {
        toast(context, widget.lib.recoverable
            ? 'Eski videolar telefonun çöp kutusunda. Kutu boşalınca ${bytes(gone.values.fold(0, (a, b) => a + b))} yer kazanırsınız.'
            : '${bytes(gone.values.fold(0, (a, b) => a + b))} yer açıldı.');
      }
    } catch (e) {
      if (mounted) toast(context, 'Silinemedi: $e');
    } finally {
      if (mounted) setState(() => deleting = false);
    }
  }

  Future<void> _back() async {
    if (now != null) {
      if (!await confirm(context, title: 'Küçültme dursun mu?', lines: ['Yarım kalan video silinir, özgün videolarınız olduğu gibi durur.'], ok: 'Durdur')) return;
      stop = true;
      await widget.lib.stopShrink();
    }
    if (mounted) Navigator.of(context).pop(gone);
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final l = list, picked = l.where((s) => selected.contains(s.id)).toList();
    final gain = picked.fold(0, (a, s) => a + s.size - to.estimate(s.seconds));
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) _back();
      },
      child: Scaffold(
        appBar: phoneBar(context, 'Videoları küçült', 'Silmeden yer açın', _back),
        bottomNavigationBar: now != null || picked.isEmpty
            ? null
            : SafeArea(
                top: false,
                child: ActionBar2(title: 'Yaklaşık ${bytes(gain)} kazanç', sub: '${count(picked.length)} video', actions: [
                  FilledButton.icon(onPressed: _run, icon: const Icon(Icons.compress_rounded, size: 20), label: const Text('Küçült')),
                ])),
        body: SafeArea(
          top: false, bottom: picked.isEmpty,
          child: now != null ? _progress(c) : ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
            if (done.isNotEmpty) _finished(c),
            for (final x in problems)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Panel(color: c.goldSoft, padding: const EdgeInsets.all(14), child: Text(x, style: ts(13.5, c.ink, FontWeight.w600))),
              ),
            Panel(
              color: c.emSoft, padding: const EdgeInsets.all(16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Art('kucult', Icons.compress_rounded, size: 70),
                const SizedBox(width: 14),
                Expanded(
                  child: Text('Videonun küçük bir kopyası galeriye eklenir. Önce izlersiniz, beğenirseniz eskisini silersiniz. '
                      'Görüntü biraz yumuşar, konum bilgisi yeni videoya geçmeyebilir.', style: ts(13.5, c.ink, FontWeight.w600)),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            CardGrid(minWidth: 140, maxColumns: 2, gap: 10, children: [
              for (final t in ShrinkTo.values)
                Panel(
                  selected: to == t, padding: const EdgeInsets.all(14),
                  onTap: () => setState(() {
                    to = t;
                    selected.clear();
                  }),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.label, style: ts(18, to == t ? c.em : c.ink, FontWeight.w800, 1.2)),
                    Text(t.note, style: ts(13, c.sub)),
                  ]),
                ),
            ]),
            const SizedBox(height: 14),
            if (l.isEmpty && done.isNotEmpty)
              const SizedBox()
            else if (l.isEmpty)
              const EmptyNote('kucult', Icons.compress_rounded, 'Küçültülecek video yok', 'Videolarınız bu seçenek için zaten yeterince küçük.')
            else ...[
              Row(children: [
                Expanded(child: Text('${count(l.length)} video küçültülebilir', style: ts(15, c.ink, FontWeight.w800))),
                TextButton(
                    onPressed: () => setState(() => picked.length == l.length ? selected.clear() : selected.addAll(l.map((s) => s.id))),
                    child: Text(picked.length == l.length ? 'Hiçbiri' : 'Hepsi')),
              ]),
              const SizedBox(height: 6),
              for (final s in l) Padding(padding: const EdgeInsets.only(bottom: 10), child: _row(c, s)),
            ],
          ]),
        ),
      ),
    );
  }

  Widget _row(C c, Shot s) {
    final on = selected.contains(s.id);
    return Semantics(
      selected: on,
      child: Panel(
        selected: on, padding: const EdgeInsets.all(12),
        onTap: () => setState(() => on ? selected.remove(s.id) : selected.add(s.id)),
        child: Row(children: [
          ClipRRect(borderRadius: BorderRadius.circular(14), child: SizedBox.square(dimension: 68, child: _Still(s, key: ValueKey(s.id)))),
          const SizedBox(width: 13),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${bytes(s.size)} yerine yaklaşık ${bytes(to.estimate(s.seconds))}', style: ts(14.5, c.ink, FontWeight.w800, 1.3)),
              const SizedBox(height: 3),
              Text('${day(s.at)} · ${s.seconds ~/ 60} dk ${s.seconds % 60} sn', style: ts(13, c.sub)),
            ]),
          ),
          Icon(on ? Icons.check_circle_rounded : Icons.circle_outlined, color: on ? c.em : c.sub, size: 26),
        ]),
      ),
    );
  }

  Widget _progress(C c) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            ClipRRect(borderRadius: BorderRadius.circular(26), child: SizedBox.square(dimension: 190, child: _Still(now!, key: ValueKey(now!.id)))),
            const SizedBox(height: 22),
            Text('$index / $total video küçültülüyor', textAlign: TextAlign.center, style: ts(20, c.ink, FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Ekran açık kalsın, başka uygulamaya geçmeyin. Uzun videolar birkaç dakika sürebilir.',
                textAlign: TextAlign.center, style: ts(14.5, c.sub)),
            const SizedBox(height: 20),
            ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: LinearProgressIndicator(value: part == 0 ? null : part, minHeight: 10, backgroundColor: c.emSoft, color: c.em)),
            const SizedBox(height: 8),
            Text('%${(part * 100).round()}', style: ts(15, c.em, FontWeight.w800)),
            const SizedBox(height: 18),
            OutlinedButton(
                onPressed: () {
                  stop = true;
                  widget.lib.stopShrink();
                },
                child: const Text('Durdur')),
          ]),
        ),
      );

  Widget _finished(C c) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Panel(
          selected: true, padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${count(done.length)} video küçültüldü', style: ts(18, c.ink, FontWeight.w800, 1.25)),
            const SizedBox(height: 5),
            Text('Yeni hâlleri galerinizde. Birkaçını izleyip beğendikten sonra eskilerini silerseniz ${bytes(done.values.fold(0, (a, b) => a + b))} kazanırsınız.',
                style: ts(14, c.sub)),
            const SizedBox(height: 14),
            Wrap(spacing: 10, runSpacing: 8, children: [
              FilledButton.icon(onPressed: deleting ? null : _removeOld, icon: const Icon(Icons.delete_rounded, size: 20), label: const Text('Eskilerini sil')),
              OutlinedButton(onPressed: deleting ? null : () => setState(done.clear), child: const Text('İkisi de kalsın')),
            ]),
          ]),
        ),
      );
}

class _Still extends StatefulWidget {
  final Shot shot;
  const _Still(this.shot, {super.key});
  @override
  State<_Still> createState() => _StillState();
}

class _StillState extends State<_Still> {
  late final Future<Uint8List?> data = widget.shot.thumb(300);
  @override
  Widget build(BuildContext context) => FutureBuilder(
      future: data,
      builder: (_, x) => x.data == null
          ? ColoredBox(color: C.of(context).emSoft, child: Icon(Icons.movie_rounded, color: C.of(context).em))
          : Image.memory(x.data!, fit: BoxFit.cover, gaplessPlayback: true));
}
