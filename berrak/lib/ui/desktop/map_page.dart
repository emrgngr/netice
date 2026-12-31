import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/native.dart';
import '../../core/system_tools.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

/// Haritadaki bir alan: alt klasör ya da klasörün kalan dosyaları.
class MapPart {
  final String name;
  final int size;
  final Folder? folder;
  const MapPart(this.name, this.size, [this.folder]);
}

List<MapPart> mapParts(Folder f) {
  final kept = f.sub.take(24).toList();
  final rest = f.size - f.own - kept.fold<int>(0, (a, b) => a + b.size);
  return [
    for (final s in kept) MapPart(s.name, s.size, s),
    if (f.own > 0) MapPart('Bu klasördeki dosyalar', f.own),
    if (rest > 0) MapPart('Diğer klasörler', rest),
  ]..sort((a, b) => b.size.compareTo(a.size));
}

/// Alanları boyutla orantılı, kareye yakın dikdörtgenlere böler.
List<Rect> squarify(List<int> sizes, Rect r) {
  final total = sizes.fold(0, (a, b) => a + b);
  if (total == 0 || r.isEmpty) return [for (final _ in sizes) Rect.zero];
  final k = r.width * r.height / total;
  final out = <Rect>[];
  var i = 0;
  while (i < sizes.length) {
    final side = math.min(r.width, r.height);
    if (side <= 0) {
      out.add(Rect.zero);
      i++;
      continue;
    }
    double worst(double sum, double lo, double hi) => math.max(side * side * hi / (sum * sum), sum * sum / (side * side * lo));
    var sum = math.max(1e-9, sizes[i] * k), lo = sum, hi = sum, n = 1;
    while (i + n < sizes.length) {
      final a = math.max(1e-9, sizes[i + n] * k);
      if (worst(sum + a, math.min(lo, a), math.max(hi, a)) > worst(sum, lo, hi)) break;
      sum += a;
      lo = math.min(lo, a);
      hi = math.max(hi, a);
      n++;
    }
    final thick = sum / side;
    var at = 0.0;
    for (var j = 0; j < n; j++) {
      final len = math.max(1e-9, sizes[i + j] * k) / thick;
      out.add(r.width >= r.height
          ? Rect.fromLTWH(r.left, r.top + at, thick, len)
          : Rect.fromLTWH(r.left + at, r.top, len, thick));
      at += len;
    }
    r = r.width >= r.height
        ? Rect.fromLTRB(math.min(r.right, r.left + thick), r.top, r.right, r.bottom)
        : Rect.fromLTRB(r.left, math.min(r.bottom, r.top + thick), r.right, r.bottom);
    i += n;
  }
  return out;
}

class MapPage extends StatefulWidget {
  final AppState s;
  const MapPage(this.s, {super.key});
  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final trail = <Folder>[];
  AppState get s => widget.s;

  static const _colors = [
    Color(0xFF047857), Color(0xFF2F5FA8), Color(0xFF8A5A00), Color(0xFF0E7490), Color(0xFF9D3C5E), Color(0xFF4D7C0F),
    Color(0xFF6D4AA8), Color(0xFF9A3F12), Color(0xFF0F766E), Color(0xFF475569),
  ];

  Future<void> _go(String root) async {
    trail.clear();
    await s.scanMap(root);
  }

  Future<void> _pick() async {
    // Yalnız bilgisayarda kullanılır; orada düz yol gerekir.
    // ignore: deprecated_member_use
    final d = await FilePicker.getDirectoryPath(dialogTitle: 'Haritası çıkarılacak klasörü seçin');
    if (d != null && mounted) await _go(d);
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final root = s.map;
    if (trail.isEmpty || trail.first != root) {
      trail
        ..clear()
        ..addAll([?root]);
    }
    final f = trail.isEmpty ? null : trail.last;
    final parts = f == null ? const <MapPart>[] : mapParts(f);
    return PageBody(children: [
      const Heading('Disk haritası', 'Yeri neyin doldurduğunu tek bakışta gösterir. Büyük kutu, büyük klasör. Yalnız bakar, hiçbir şeyi silmez.'),
      Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Neresinin haritası çıksın?', style: ts(16, c.ink, FontWeight.w800)),
          const SizedBox(height: 12),
          Wrap(spacing: 9, runSpacing: 9, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Choice('Kullanıcı klasörüm', root?.path == s.places.home, s.mapBusy ? null : () => _go(s.places.home)),
            for (final d in s.disks)
              Choice(d.root == '/' ? 'Bütün disk' : 'Disk ${d.root}', root?.path == d.root, s.mapBusy ? null : () => _go(d.root)),
            OutlinedButton.icon(onPressed: s.mapBusy ? null : _pick, icon: const Icon(Icons.folder_open_rounded, size: 19), label: const Text('Klasör seç')),
          ]),
          if (s.mapBusy) ...[
            const SizedBox(height: 18),
            const LinearProgressIndicator(),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Text(s.mapNote, style: ts(14, c.sub, FontWeight.w600))),
              OutlinedButton(onPressed: s.cancelMap, child: const Text('Durdur')),
            ]),
          ],
        ]),
      ),
      if (f == null && !s.mapBusy) ...[
        const SizedBox(height: 16),
        const EmptyNote('harita', Icons.dashboard_rounded, 'Haritanız burada çıkacak', 'Yukarıdan bir yer seçin. Kullanıcı klasörünüzle başlamak iyi olur.'),
      ],
      if (f != null && !s.mapBusy) ...[
        const SizedBox(height: 18),
        Wrap(spacing: 4, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
          for (final (i, x) in trail.indexed) ...[
            if (i > 0) Icon(Icons.chevron_right_rounded, color: c.sub, size: 20),
            TextButton(
                onPressed: i == trail.length - 1 ? null : () => setState(() => trail.removeRange(i + 1, trail.length)),
                child: Text(x.path == s.places.home ? 'Kullanıcı klasörüm' : x.name, style: ts(15, i == trail.length - 1 ? c.ink : c.em, FontWeight.w800))),
          ],
          Pill('${bytes(f.size)} · ${count(f.files)} dosya'),
          const SizedBox(width: 8),
          OutlinedButton.icon(
              onPressed: () => Native.openFile(f.path), icon: const Icon(Icons.open_in_new_rounded, size: 18), label: const Text('Klasörü aç')),
        ]),
        const SizedBox(height: 12),
        if (parts.isEmpty)
          const EmptyNote('geri', Icons.folder_open_rounded, 'Bu klasör boş', 'Burada yer kaplayan bir dosya yok.')
        else ...[
          SizedBox(
            height: 400,
            child: LayoutBuilder(builder: (_, b) {
              final rects = squarify([for (final x in parts) x.size], Offset.zero & b.biggest);
              return Stack(children: [
                for (final (i, x) in parts.indexed)
                  if (rects[i].width > 3 && rects[i].height > 3) Positioned.fromRect(rect: rects[i].deflate(2), child: _tile(x, _colors[i % _colors.length], rects[i].size)),
              ]);
            }),
          ),
          const SizedBox(height: 18),
          CardGrid(minWidth: 340, maxColumns: 3, gap: 12, children: [
            for (final (i, x) in parts.take(12).indexed)
              Panel(
                padding: const EdgeInsets.all(15),
                onTap: x.folder == null ? null : () => setState(() => trail.add(x.folder!)),
                child: Row(children: [
                  Container(width: 14, height: 38, decoration: BoxDecoration(color: _colors[i % _colors.length], borderRadius: BorderRadius.circular(6))),
                  const SizedBox(width: 13),
                  Expanded(child: Text(x.name, style: ts(14.5, c.ink, FontWeight.w700, 1.3))),
                  const SizedBox(width: 10),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(bytes(x.size), style: ts(14.5, c.ink, FontWeight.w800, 1.3)),
                    Text('%${(x.size / f.size * 100).round()}', style: ts(12.5, c.sub, FontWeight.w600)),
                  ]),
                ]),
              ),
          ]),
        ],
      ],
    ]);
  }

  Widget _tile(MapPart x, Color color, Size z) => Tooltip(
        message: '${p.basename(x.name)}: ${bytes(x.size)}',
        child: Material(
          color: color, borderRadius: BorderRadius.circular(math.min(14, z.shortestSide / 5)), clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: x.folder == null ? null : () => setState(() => trail.add(x.folder!)),
            child: z.width < 92 || z.height < 58
                ? const SizedBox.expand()
                : Padding(
                    padding: const EdgeInsets.all(12),
                    child: ClipRect(
                      child: OverflowBox(
                        alignment: Alignment.topLeft, maxHeight: double.infinity,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(x.name, style: ts(z.width > 220 ? 16 : 13, Colors.white, FontWeight.w800, 1.2)),
                          Text(bytes(x.size), style: ts(13, Colors.white, FontWeight.w600)),
                        ]),
                      ),
                    ),
                  ),
          ),
        ),
      );
}
