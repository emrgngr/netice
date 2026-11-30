import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'theme.dart';

/// Listelerde ortak çoklu seçim ve toplu silme.
///
/// Kullanım her sayfada aynıdır:
/// * Telefonda öğeye uzun basmak ya da "Seç" düğmesi seçim modunu açar;
///   seçim modunda dokunmak seçer/bırakır.
/// * Bilgisayarda Ctrl (Mac'te ⌘) ile tıklamak seçime ekler, Shift ile
///   tıklamak aradaki her şeyi seçer. Ctrl+A tümünü seçer, Delete seçilenleri
///   siler, Esc seçimi kapatır ([SelectionKeys]).
/// * Üstte [SelectionBar]: seçili sayısı, "Tümünü seç", "Sil", kapat.
/// * Silmeden önce [confirmDelete] bağlı verileri açıkça yazar; silindikten
///   sonra [showUndo] birkaç saniye "Geri al" sunar.
class MultiSelect<K> extends ChangeNotifier {
  final _picked = <K>{};
  bool _active = false;
  K? _anchor;

  /// En son kullanılan seçim: aynı sayfada iki liste varsa klavye kısayolları
  /// yalnız buna gider.
  static MultiSelect? lastUsed;

  /// Açık seçim modu sayısı: sayfa düğmeleri (Okut, Ekle) seçim şeridiyle
  /// çakışmasın diye seçim sürerken gizlenir.
  static final selecting = ValueNotifier<int>(0);
  static final _open = <MultiSelect>{};

  @override
  void notifyListeners() {
    _active ? _open.add(this) : _open.remove(this);
    selecting.value = _open.length;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _open.remove(this);
    selecting.value = _open.length;
    super.dispose();
  }

  bool get active => _active;
  int get count => _picked.length;
  bool get isEmpty => _picked.isEmpty;
  Set<K> get picked => {..._picked};
  bool has(K k) => _picked.contains(k);

  /// Seçim modunu açar; [first] verilirse onu seçer.
  void start([K? first]) {
    lastUsed = this;
    _active = true;
    if (first != null) {
      _picked.add(first);
      _anchor = first;
    }
    notifyListeners();
  }

  void toggle(K k) {
    lastUsed = this;
    if (!_picked.remove(k)) _picked.add(k);
    _anchor = k;
    _active = _picked.isNotEmpty || _active;
    notifyListeners();
  }

  /// Çapadan [to]'ya kadar ([order] sırasıyla) hepsini seçer (Shift + tıklama).
  void range(List<K> order, K to) {
    final a = _anchor == null ? -1 : order.indexOf(_anchor as K);
    final b = order.indexOf(to);
    if (a < 0 || b < 0) return toggle(to);
    final (lo, hi) = a < b ? (a, b) : (b, a);
    lastUsed = this;
    _picked.addAll(order.sublist(lo, hi + 1));
    _active = true;
    notifyListeners();
  }

  bool allOf(Iterable<K> all) => all.isNotEmpty && all.every(_picked.contains);

  /// Hepsi seçiliyse seçimi kaldırır, değilse hepsini seçer.
  void toggleAll(Iterable<K> all) {
    lastUsed = this;
    if (allOf(all)) {
      _picked.removeAll(all);
    } else {
      _picked.addAll(all);
      _active = true;
    }
    notifyListeners();
  }

  void selectAll(Iterable<K> all) {
    lastUsed = this;
    _active = true;
    _picked.addAll(all);
    notifyListeners();
  }

  /// Seçim modunu kapatır.
  void end() {
    if (identical(lastUsed, this)) lastUsed = null;
    _active = false;
    _picked.clear();
    _anchor = null;
    notifyListeners();
  }

  /// Artık listede olmayanları (başka yerden silinen) seçimden çıkarır.
  void prune(Iterable<K> existing) {
    final keep = existing.toSet();
    _picked.removeWhere((k) => !keep.contains(k));
  }

  /// Öğeye dokunma: seçim modunda seç/bırak; Ctrl/⌘ seçime ekler; Shift
  /// aralık seçer; aksi hâlde [open] çalışır.
  void tap(K k, List<K> order, VoidCallback open) {
    final kb = HardwareKeyboard.instance;
    if (kb.isShiftPressed && (_active || _anchor != null)) return range(order, k);
    if (kb.isControlPressed || kb.isMetaPressed) return toggle(k);
    if (_active) return toggle(k);
    open();
  }

  /// Uzun basma: seçim modunu açar ve öğeyi seçer (ya da bırakır).
  void longPress(K k) {
    HapticFeedback.selectionClick();
    if (_active) return toggle(k);
    start(k);
  }
}

/// [MultiSelect] kullanan bir sayfanın durumuna kısa yol: değişince yeniden çizer.
mixin SelectableState<W extends StatefulWidget, K> on State<W> {
  late final MultiSelect<K> sel = MultiSelect<K>()..addListener(_onSel);

  void _onSel() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    if (identical(MultiSelect.lastUsed, sel)) MultiSelect.lastUsed = null;
    sel.removeListener(_onSel);
    sel.dispose();
    super.dispose();
  }
}

/// Seçim sürerken [child]'ı (yüzen düğme vb.) gizler.
class HideWhileSelecting extends StatelessWidget {
  final Widget? child;
  const HideWhileSelecting({super.key, this.child});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
        valueListenable: MultiSelect.selecting,
        builder: (context, n, _) => n > 0 || child == null ? const SizedBox.shrink() : child!,
      );
}

/// Seçili kartın kenarı: yeşil, kalın.
ShapeBorder? selectedShape(bool picked, {double? radius}) => picked
    ? RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? NDesign.current.radius),
        side: const BorderSide(color: NColors.emerald, width: 2),
      )
    : null;

/// Seçim modunda öğenin yanındaki yuvarlak onay işareti. Seçiliyse yeşil
/// zemin üstünde beyaz tik; seçili değilse boş halka.
class SelectCheck extends StatelessWidget {
  final bool picked;
  final double size;
  const SelectCheck(this.picked, {super.key, this.size = 26});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: picked ? NColors.buttonBg(dark) : Colors.transparent,
        border: Border.all(color: picked ? NColors.buttonBg(dark) : t.colorScheme.onSurface.withValues(alpha: 0.45), width: 2),
      ),
      alignment: Alignment.center,
      child: picked ? Icon(Icons.check_rounded, size: size * 0.66, color: NColors.onGreen) : null,
    );
  }
}

/// Listenin üstündeki "Seç" düğmesi: seçim modunu açar.
class SelectButton extends StatelessWidget {
  final MultiSelect sel;
  final String? label;
  const SelectButton(this.sel, {super.key, this.label});

  @override
  Widget build(BuildContext context) =>
      TextButton.icon(onPressed: sel.start, icon: const Icon(Icons.checklist_rounded, size: 18), label: Text(label ?? tr('Seç')));
}

/// Seçim modundaki üst şerit: kapat, "N seçildi", Tümünü seç, ek düğmeler, Sil.
class SelectionBar<K> extends StatelessWidget {
  final MultiSelect<K> sel;

  /// Şu an listede görünen öğeler (Tümünü seç bunları seçer).
  final List<K> all;
  final VoidCallback onDelete;

  /// "3 sınav seçildi" gibi metin; verilmezse "3 seçildi".
  final String Function(int n)? label;

  /// Sil'den önce gösterilecek ek düğmeler (paylaş, taşı…).
  final List<Widget> actions;
  final EdgeInsetsGeometry margin;
  const SelectionBar({
    super.key,
    required this.sel,
    required this.all,
    required this.onDelete,
    this.label,
    this.actions = const [],
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final n = sel.count;
    final everything = sel.allOf(all);
    return Padding(
      padding: margin,
      child: Material(
        color: NColors.emerald.withValues(alpha: dark ? 0.18 : 0.10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: NColors.emerald.withValues(alpha: 0.45)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 8, 4),
          child: LayoutBuilder(
            builder: (context, c) {
              final narrow = c.maxWidth < 440;
              return Row(
                children: [
                  IconButton(tooltip: tr('Seçimi kapat (Esc)'), onPressed: sel.end, icon: const Icon(Icons.close_rounded)),
                  Expanded(
                    child: Text(
                      label?.call(n) ?? tr('{0} seçildi', [n]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  if (narrow)
                    IconButton(
                      tooltip: everything ? tr('Seçimi kaldır') : tr('Tümünü seç'),
                      onPressed: all.isEmpty ? null : () => sel.toggleAll(all),
                      icon: Icon(everything ? Icons.deselect_rounded : Icons.select_all_rounded),
                    )
                  else
                    TextButton.icon(
                      onPressed: all.isEmpty ? null : () => sel.toggleAll(all),
                      icon: Icon(everything ? Icons.deselect_rounded : Icons.select_all_rounded, size: 18),
                      label: Text(everything ? tr('Seçimi kaldır') : tr('Tümünü seç')),
                    ),
                  ...actions,
                  const SizedBox(width: 4),
                  if (narrow)
                    IconButton.filled(
                      tooltip: tr('Seçilenleri sil (Delete)'),
                      style: IconButton.styleFrom(backgroundColor: NColors.coral, foregroundColor: Colors.white),
                      onPressed: n == 0 ? null : onDelete,
                      icon: const Icon(Icons.delete_outline_rounded),
                    )
                  else
                    FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: NColors.coral, foregroundColor: Colors.white),
                      onPressed: n == 0 ? null : onDelete,
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: Text(tr('Sil')),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Bilgisayar klavyesi: Ctrl/⌘+A tümünü seçer, Delete (Mac'te ⌫ da) seçilenleri
/// siler, Esc seçimi kapatır. Yazı kutusundayken ve üstte başka sayfa ya da
/// pencere açıkken çalışmaz.
///
/// [bar] verilirse seçim modunda sayfanın altında yüzen şerit olarak durur;
/// liste kaydırılsa da "Sil" ve "Tümünü seç" hep elinizin altındadır.
class SelectionKeys<K> extends StatefulWidget {
  final MultiSelect<K> sel;
  final List<K> Function() all;
  final VoidCallback onDelete;
  final Widget? bar;
  final Widget child;
  const SelectionKeys({super.key, required this.sel, required this.all, required this.onDelete, this.bar, required this.child});

  @override
  State<SelectionKeys<K>> createState() => _SelectionKeysState<K>();
}

class _SelectionKeysState<K> extends State<SelectionKeys<K>> {
  static final _live = <_SelectionKeysState>[];

  @override
  void initState() {
    super.initState();
    _live.add(this);
    HardwareKeyboard.instance.addHandler(_key);
  }

  @override
  void dispose() {
    _live.remove(this);
    HardwareKeyboard.instance.removeHandler(_key);
    super.dispose();
  }

  bool get _onTop => mounted && (ModalRoute.of(context)?.isCurrent ?? true);

  /// Aynı sayfada birden çok liste varsa tuşlar en son kullanılana gider;
  /// hiçbiri kullanılmadıysa yalnız tek liste varken çalışır.
  bool get _owner {
    final here = [
      for (final s in _live)
        if (s._onTop) s,
    ];
    final last = here.where((s) => identical(s.widget.sel, MultiSelect.lastUsed)).firstOrNull;
    return identical(last ?? (here.length == 1 ? here.first : null), this);
  }

  static bool get _typing {
    final c = FocusManager.instance.primaryFocus?.context;
    return c != null && (c.widget is EditableText || c.findAncestorWidgetOfExactType<EditableText>() != null);
  }

  bool _key(KeyEvent e) {
    if (e is! KeyDownEvent || !mounted) return false;
    if (!_onTop || _typing || !_owner) return false;
    final kb = HardwareKeyboard.instance;
    final k = e.logicalKey;
    final sel = widget.sel;
    if (k == LogicalKeyboardKey.keyA && (kb.isControlPressed || kb.isMetaPressed)) {
      final all = widget.all();
      if (all.isEmpty) return false;
      sel.selectAll(all);
      return true;
    }
    if (!sel.active) return false;
    if (k == LogicalKeyboardKey.escape) {
      sel.end();
      return true;
    }
    if ((k == LogicalKeyboardKey.delete || (k == LogicalKeyboardKey.backspace && kb.isMetaPressed)) && !sel.isEmpty) {
      widget.onDelete();
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final bar = widget.bar;
    if (bar == null) return widget.child;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        widget.child,
        if (widget.sel.active)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Material(
                    color: dark ? NColors.darkSurface : Colors.white,
                    elevation: 10,
                    shadowColor: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(18),
                    child: bar,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Silme onayı. [preview] silinecek öğelerin adları (ilk birkaçı gösterilir),
/// [warnings] birlikte silinecek ya da etkilenecek bağlı veriler.
Future<bool> confirmDelete(
  BuildContext context, {
  required String title,
  String? message,
  List<String> preview = const [],
  List<String> warnings = const [],
  List<String> keeps = const [],
  bool undo = true,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final t = Theme.of(ctx);
      final dark = t.brightness == Brightness.dark;
      final muted = t.colorScheme.onSurface.withValues(alpha: 0.7);
      Widget line(IconData icon, Color c, String s) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: c),
            const SizedBox(width: 8),
            Expanded(child: Text(s, style: const TextStyle(height: 1.35))),
          ],
        ),
      );
      return AlertDialog(
        icon: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: NColors.coral.withValues(alpha: dark ? 0.22 : 0.12),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.delete_outline_rounded, color: NColors.coral, size: 28),
        ),
        title: Text(title, textAlign: TextAlign.center),
        content: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (message != null) Text(message, style: const TextStyle(height: 1.4)),
                if (preview.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final p in preview.take(5)) line(Icons.remove_rounded, muted, p.length > 90 ? '${p.substring(0, 88)}…' : p),
                  if (preview.length > 5)
                    Padding(
                      padding: const EdgeInsets.only(top: 6, left: 26),
                      child: Text(tr('… ve {0} tane daha', [preview.length - 5]), style: TextStyle(color: muted)),
                    ),
                ],
                if (warnings.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    decoration: BoxDecoration(
                      color: NColors.coral.withValues(alpha: dark ? 0.16 : 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: NColors.coral.withValues(alpha: 0.35)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            tr('Birlikte silinecekler'),
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: NColors.readable(NColors.coral, dark: dark),
                            ),
                          ),
                        ),
                        for (final w in warnings) line(Icons.warning_amber_rounded, NColors.readable(NColors.coral, dark: dark), w),
                      ],
                    ),
                  ),
                ],
                if (keeps.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  for (final k in keeps) line(Icons.check_circle_outline_rounded, NColors.readable(NColors.emerald, dark: dark), k),
                ],
                const SizedBox(height: 14),
                Text(
                  undo ? tr('Yanlışlıkla silerseniz hemen ardından çıkan "Geri al" ile geri getirebilirsiniz.') : tr('Bu işlem geri alınamaz.'),
                  style: t.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton.icon(
            autofocus: true,
            style: FilledButton.styleFrom(backgroundColor: NColors.coral, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.delete_outline_rounded),
            label: Text(tr('Sil')),
          ),
        ],
      );
    },
  );
  return ok == true;
}

/// Silindi bildirimi ve "Geri al". [undo] dokunulursa çalışır; [done] geri
/// alma süresi geçince (kalıcı temizlik için) çalışır.
void showUndo(BuildContext context, String message, {required VoidCallback undo, VoidCallback? done}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger
      .showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(message),
          duration: const Duration(seconds: 6),
          persist: false,
          action: SnackBarAction(label: tr('Geri al'), onPressed: undo),
        ),
      )
      .closed
      .then((reason) {
        if (reason != SnackBarClosedReason.action) done?.call();
      });
}
