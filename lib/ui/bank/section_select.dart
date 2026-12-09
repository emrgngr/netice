import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../theme.dart';

/// Belge bölümlerini seçme (kanun, uzun ders notu…): tek tek işaretleme,
/// toplu seçim (tümü / hiçbiri / tersine çevir), "baştan buraya kadar",
/// iki bölüm arasını seçme ve basılı tutarak son işaretlenenden buraya
/// kadar seçme. Sunum, çalışma föyü, soru üretme gibi her yerde kullanılır.
class SectionSelector extends StatefulWidget {
  final List<String> titles;

  /// Her bölümün altında soluk yazı (ör. "3.200 karakter"); isteğe bağlı.
  final List<String>? details;
  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  /// Liste bu yüksekliği aşınca kendi içinde kayar.
  final double maxListHeight;
  const SectionSelector({
    super.key,
    required this.titles,
    this.details,
    required this.selected,
    required this.onChanged,
    this.maxListHeight = 360,
  });

  @override
  State<SectionSelector> createState() => _SectionSelectorState();
}

class _SectionSelectorState extends State<SectionSelector> {
  late int _from = 0;
  late int _to = widget.titles.length - 1;

  /// Son dokunulan bölüm (basılı tutunca buradan itibaren seçilir).
  int? _anchor;

  int get _n => widget.titles.length;

  void _set(Set<int> s) => widget.onChanged({...s}..removeWhere((i) => i < 0 || i >= _n));

  void _toggle(int i) {
    final s = {...widget.selected};
    s.contains(i) ? s.remove(i) : s.add(i);
    _anchor = i;
    _set(s);
  }

  void _range(int a, int b, {bool add = false}) {
    final lo = a < b ? a : b, hi = a < b ? b : a;
    _set({if (add) ...widget.selected, for (var i = lo; i <= hi; i++) i});
  }

  String _label(int i) => '${i + 1}. ${widget.titles[i]}';

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    final sel = widget.selected;
    if (_to >= _n) _to = _n - 1;
    if (_from >= _n) _from = 0;

    DropdownButton<int> drop(int value, ValueChanged<int> on) => DropdownButton<int>(
          value: value,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          borderRadius: BorderRadius.circular(14),
          items: [
            for (var i = 0; i < _n; i++)
              DropdownMenuItem(value: i, child: Text(_label(i), maxLines: 1, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (v) => v == null ? null : on(v),
        );

    Widget box(Widget child) => Container(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 6, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: t.colorScheme.outlineVariant),
          ),
          child: child,
        );

    final rangeRow = LayoutBuilder(builder: (context, c) {
      final from = Expanded(child: box(drop(_from, (v) => setState(() => _from = v))));
      final to = Expanded(child: box(drop(_to, (v) => setState(() => _to = v))));
      final apply = FilledButton.tonalIcon(
        onPressed: () => _range(_from, _to),
        icon: const Icon(Icons.linear_scale_rounded, size: 18),
        label: Text(tr('Aralığı seç')),
      );
      if (c.maxWidth >= 560) {
        return Row(children: [
          from,
          Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text('—', style: TextStyle(color: muted))),
          to,
          const SizedBox(width: 10),
          apply,
        ]);
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [from]),
        const SizedBox(height: 6),
        Row(children: [to]),
        const SizedBox(height: 8),
        apply,
      ]);
    });

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: t.colorScheme.outlineVariant.withValues(alpha: 0.7)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Icon(Icons.checklist_rounded, color: NColors.emerald),
            const SizedBox(width: 8),
            Expanded(
              child: Text(tr('{0} / {1} bölüm seçili', [sel.length, _n]), style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
          const SizedBox(height: 8),
          Wrap(spacing: 6, runSpacing: 6, children: [
            ActionChip(
              visualDensity: VisualDensity.compact,
              avatar: const Icon(Icons.select_all_rounded, size: 18),
              label: Text(tr('Tümünü seç')),
              onPressed: () => _range(0, _n - 1),
            ),
            ActionChip(
              visualDensity: VisualDensity.compact,
              avatar: const Icon(Icons.deselect_rounded, size: 18),
              label: Text(tr('Hiçbirini seçme')),
              onPressed: () => _set({}),
            ),
            ActionChip(
              visualDensity: VisualDensity.compact,
              avatar: const Icon(Icons.flip_rounded, size: 18),
              label: Text(tr('Tersine çevir')),
              onPressed: () => _set({for (var i = 0; i < _n; i++) if (!sel.contains(i)) i}),
            ),
          ]),
          const SizedBox(height: 12),
          Text(tr('İki bölüm arasını seç'), style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          rangeRow,
          const SizedBox(height: 10),
          Text(
            tr('Bir bölümün yanındaki düğme baştan o bölüme kadar seçer. Basılı tutarsanız son işaretlediğiniz bölümden oraya kadar seçilir.'),
            style: TextStyle(color: muted, fontSize: 12.5),
          ),
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: widget.maxListHeight),
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _n,
              itemBuilder: (context, i) {
                final on = sel.contains(i);
                final d = widget.details != null && i < widget.details!.length ? widget.details![i] : null;
                return Material(
                  color: on ? NColors.emerald.withValues(alpha: 0.08) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _toggle(i),
                    onLongPress: () {
                      final a = _anchor;
                      if (a == null) return _range(0, i);
                      _anchor = i;
                      _range(a, i, add: true);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(children: [
                        Checkbox(value: on, onChanged: (_) => _toggle(i)),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(_label(i),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: on ? FontWeight.w700 : FontWeight.w500, fontSize: 14)),
                            if (d != null && d.isNotEmpty) Text(d, style: TextStyle(color: muted, fontSize: 11.5)),
                          ]),
                        ),
                        IconButton(
                          tooltip: tr('Baştan buraya kadar seç'),
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.vertical_align_bottom_rounded, size: 20),
                          onPressed: () => _range(0, i),
                        ),
                      ]),
                    ),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}

/// Bölüm seçiciyi açar (telefonda alttan tam boy sayfa, bilgisayarda
/// pencere); seçilenleri döndürür (vazgeçilirse null).
Future<Set<int>?> pickSections(
  BuildContext context, {
  required List<String> titles,
  List<String>? details,
  Set<int> initial = const {},
  String? title,
  String? confirm,
}) {
  var sel = {...initial};
  final wide = MediaQuery.sizeOf(context).width >= 700;
  Widget body(BuildContext ctx, StateSetter setState, double listH) => SectionSelector(
        titles: titles,
        details: details,
        selected: sel,
        maxListHeight: listH,
        onChanged: (s) => setState(() => sel = s),
      );
  Widget ok(BuildContext ctx) => FilledButton(
        onPressed: sel.isEmpty ? null : () => Navigator.pop(ctx, sel),
        child: Text(confirm ?? tr('{0} bölümü kullan', [sel.length])),
      );
  if (wide) {
    return showDialog<Set<int>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(title ?? tr('Bölümleri seçin')),
          contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          content: SizedBox(width: 640, child: SingleChildScrollView(child: body(ctx, setState, MediaQuery.sizeOf(ctx).height * 0.4))),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))), ok(ctx)],
        ),
      ),
    );
  }
  return showModalBottomSheet<Set<int>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => SizedBox(
        height: MediaQuery.sizeOf(ctx).height * 0.9,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: Text(title ?? tr('Bölümleri seçin'), style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: body(ctx, setState, MediaQuery.sizeOf(ctx).height * 0.5),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(children: [
                Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç')))),
                const SizedBox(width: 10),
                Expanded(flex: 2, child: ok(ctx)),
              ]),
            ),
          ),
        ]),
      ),
    ),
  );
}
