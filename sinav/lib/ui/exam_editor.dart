import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../core/search.dart';
import '../l10n/l10n.dart';
import 'exam_picker.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// "Sınavlarımı düzenle": seçili sınavları tek ekranda yönetir.
/// - Üstte seçili sınavlar: tutamaktan sürükleyerek sırala, ✕ ile kaldır
///   (hemen "Geri al" çıkar), yıldızla ana sınav yap, takvim düğmesiyle tarih gir.
/// - Altta arama kutusu: yazdıkça tüm sınavlar süzülür, "Ekle" ile tek dokunuşta eklenir.
/// - Arama boşken dile göre önerilen sınavlar ve tüm listeye geçiş.
class ExamEditor {
  ExamEditor._();

  /// [search] true ise arama kutusu açılır açılmaz odaklanır ("Sınav ekle").
  static Future<void> open(BuildContext context, {bool search = false}) => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.c.bg,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        constraints: const BoxConstraints(maxWidth: 760),
        builder: (_) => _EditorSheet(search: search),
      );
}

/// Arama: sınav adı, açıklaması, grubu ve ülkesi; büyük/küçük harf ve aksan fark etmez.
List<Exam> searchExams(String q) {
  final words = foldSearch(q).split(' ').where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return const [];
  final hits = <(Exam, int)>[];
  for (final e in Content.exams) {
    final name = foldSearch(e.name);
    final hay = '$name ${foldSearch(e.id.replaceAll('_', ' '))} ${foldSearch(tr(e.detail))} ${foldSearch(e.detail)} '
        '${foldSearch(tr(e.group))} ${foldSearch(tr(Content.regionNames[e.region] ?? ''))}';
    if (!words.every(hay.contains)) continue;
    var score = 0;
    if (name.startsWith(words.first)) score += 4;
    if (words.every(name.contains)) score += 3;
    if (e.langs.contains(L10n.code)) score += 1;
    hits.add((e, score));
  }
  hits.sort((a, b) => b.$2 - a.$2);
  return [for (final h in hits) h.$1];
}

/// Arama boşken gösterilen öneriler: önce arayüz dilinin ulusal sınavları,
/// sonra bu dille ilgili uluslararası sınavlar (seçili olanlar hariç).
List<Exam> suggestedExams(List<String> selected, {int max = 12}) {
  final out = <Exam>[];
  for (final s in Content.sectionsFor(L10n.code)) {
    if (s.key == 'diger') continue;
    for (final g in s.groups) {
      for (final e in g.exams) {
        if (s.key == 'uluslararasi' && !e.langs.contains(L10n.code)) continue;
        if (!selected.contains(e.id) && !out.contains(e)) out.add(e);
      }
    }
  }
  // Önce soru bankası en büyük (en çok çalışılan) sınavlar.
  final bank = {for (final e in out) e.id: e.hasContent ? Content.questionCount(e.id) : -1};
  out.sort((a, b) => bank[b.id]! - bank[a.id]!);
  return out.take(max).toList();
}

class _EditorSheet extends StatefulWidget {
  final bool search;
  const _EditorSheet({required this.search});

  @override
  State<_EditorSheet> createState() => _EditorSheetState();
}

class _EditorSheetState extends State<_EditorSheet> {
  final _q = TextEditingController();
  final _focus = FocusNode();
  final _searchKey = GlobalKey();

  /// Son kaldırılan sınav: "Geri al" için (kimlik, eski sıra, ana sınav mıydı).
  (String, int, bool)? _undo;

  @override
  void initState() {
    super.initState();
    _q.addListener(() => setState(() {}));
    if (widget.search) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _searchKey.currentContext;
        if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 300));
        _focus.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _q.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _remove(Progress p, String id) {
    final at = p.exams.indexOf(id);
    final wasActive = p.activeExam == id;
    if (!p.removeExam(id)) {
      _lastOne(context);
      return;
    }
    setState(() => _undo = (id, at, wasActive));
  }

  void _restore(Progress p) {
    final u = _undo;
    if (u == null) return;
    p.addExam(u.$1, at: u.$2);
    if (u.$3) p.setActiveExam(u.$1);
    setState(() => _undo = null);
  }

  void _add(Progress p, String id) {
    p.addExam(id);
    if (_undo?.$1 == id) _undo = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final q = _q.text.trim();
    final results = q.isEmpty ? const <Exam>[] : searchExams(q);
    final suggest = q.isEmpty ? suggestedExams(p.exams) : const <Exam>[];
    final one = p.exams.length == 1;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .9,
      maxChildSize: .95,
      minChildSize: .4,
      builder: (context, ctrl) => CustomScrollView(
        controller: ctrl,
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
            sliver: SliverList.list(children: [
              Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: c.line, borderRadius: BorderRadius.circular(4)))),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(child: Text(tr('Sınavlarımı düzenle'), style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: c.ink))),
                IconButton(tooltip: tr('Kapat'), onPressed: () => Navigator.pop(context), icon: Icon(Icons.close_rounded, color: c.sub)),
              ]),
              const SizedBox(height: 2),
              Text(tr('Tutamaktan sürükleyerek sırala, kırmızı düğmeyle kaldır, yıldızla ana sınavını seç. Aşağıdaki kutuya yazarak yeni sınav ekle.'),
                  style: TextStyle(color: c.sub, fontSize: 13.5)),
              const SizedBox(height: 14),
              Row(children: [
                Text(tr('Seçili sınavlar'), style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: c.ink)),
                const SizedBox(width: 8),
                Pill('${p.exams.length}', bg: c.btn, fg: Colors.white),
              ]),
              const SizedBox(height: 10),
              if (_undo != null) ...[
                _UndoBar(name: Content.exam(_undo!.$1).name, onUndo: () => _restore(p), onClose: () => setState(() => _undo = null)),
                const SizedBox(height: 8),
              ],
            ]),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            sliver: SliverReorderableList(
              itemCount: p.exams.length,
              onReorderItem: p.moveExam,
              proxyDecorator: (child, _, _) => Material(color: Colors.transparent, elevation: 6, borderRadius: BorderRadius.circular(18), child: child),
              itemBuilder: (context, i) {
                final id = p.exams[i];
                return Padding(
                  key: ValueKey('sec_$id'),
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _SelectedRow(
                    index: i,
                    exam: Content.exam(id),
                    active: id == p.activeExam,
                    daysLeft: p.daysLeft(id),
                    canRemove: !one,
                    onStar: () => p.setActiveExam(id),
                    onDate: () => ExamPicker.pickDate(context, id),
                    onRemove: () => _remove(p, id),
                  ),
                );
              },
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 30),
            sliver: SliverList.list(children: [
              Text(tr('Sınav ekle'), key: _searchKey, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 10),
              TextField(
                controller: _q,
                focusNode: _focus,
                textInputAction: TextInputAction.search,
                style: TextStyle(color: c.ink),
                decoration: InputDecoration(
                  hintText: tr('Sınav ara: KPSS, YKS, IELTS, ehliyet…'),
                  hintStyle: TextStyle(color: c.mute),
                  prefixIcon: Icon(Icons.search_rounded, color: c.sub),
                  suffixIcon: q.isEmpty ? null : IconButton(tooltip: tr('Temizle'), onPressed: _q.clear, icon: Icon(Icons.close_rounded, color: c.sub)),
                  filled: true,
                  fillColor: c.card,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c.line)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c.line)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c.btn, width: 2)),
                ),
              ),
              const SizedBox(height: 12),
              if (q.isNotEmpty && results.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(tr('"{0}" ile eşleşen sınav bulunamadı. Tüm sınav listesine göz atabilirsin.', [q]), style: TextStyle(color: c.sub)),
                ),
              if (q.isNotEmpty)
                for (final e in results.take(40))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ResultRow(
                      exam: e,
                      selected: p.exams.contains(e.id),
                      onAdd: () => _add(p, e.id),
                      onRemove: () => _remove(p, e.id),
                    ),
                  ),
              if (q.isEmpty && suggest.isNotEmpty) ...[
                Text(tr('Önerilen sınavlar · dokun, ekle'), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: c.sub)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final e in suggest)
                    ActionChip(
                      avatar: Icon(Icons.add_rounded, size: 18, color: c.accInk),
                      label: Text(e.name),
                      labelStyle: TextStyle(fontWeight: FontWeight.w700, color: c.accInk),
                      backgroundColor: c.accSoft,
                      side: BorderSide.none,
                      onPressed: () => _add(p, e.id),
                    ),
                ]),
              ],
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ExamPicker.open(context);
                },
                icon: Icon(Icons.list_alt_rounded, color: c.accInk),
                label: Text(tr('Tüm sınav listesine göz at'), style: TextStyle(fontWeight: FontWeight.w700, color: c.accInk)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: c.line),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: c.btn,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(tr('Tamam'), style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

/// Seçili sınav satırı: tutamak, ad, kalan gün, yıldız, takvim, kaldır.
class _SelectedRow extends StatelessWidget {
  final int index;
  final Exam exam;
  final bool active;
  final int daysLeft;
  final bool canRemove;
  final VoidCallback onStar, onDate, onRemove;
  const _SelectedRow({
    required this.index,
    required this.exam,
    required this.active,
    required this.daysLeft,
    required this.canRemove,
    required this.onStar,
    required this.onDate,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      decoration: BoxDecoration(
        color: active ? c.accSoft : c.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: active ? c.btn : c.line, width: active ? 1.6 : 1),
      ),
      padding: const EdgeInsets.fromLTRB(2, 6, 4, 6),
      child: Row(children: [
        ReorderableDragStartListener(
          index: index,
          child: Tooltip(
            message: tr('Sürükleyerek sırala'),
            child: MouseRegion(
              cursor: SystemMouseCursors.grab,
              child: Padding(padding: const EdgeInsets.all(10), child: Icon(Icons.drag_indicator_rounded, color: c.mute)),
            ),
          ),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(exam.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              if (active) Pill(tr('Ana sınav'), bg: c.btn, fg: Colors.white),
            ]),
            const SizedBox(height: 2),
            Text(
              exam.hasContent ? tr('{0} gün kaldı', [daysLeft]) : '${tr('{0} gün kaldı', [daysLeft])} · ${tr('İçerik yakında')}',
              style: TextStyle(fontSize: 12.5, color: c.sub),
            ),
          ]),
        ),
        IconButton(
          tooltip: active ? tr('Ana sınav') : tr('Ana sınav yap'),
          onPressed: active ? null : onStar,
          icon: Icon(active ? Icons.star_rounded : Icons.star_outline_rounded, color: active ? c.warn : c.sub),
        ),
        IconButton(tooltip: tr('Takvim'), onPressed: onDate, icon: Icon(Icons.edit_calendar_outlined, color: c.sub)),
        IconButton(
          tooltip: canRemove ? tr('Kaldır') : tr('En az bir sınav gerekli'),
          onPressed: onRemove,
          icon: Icon(Icons.remove_circle_outline_rounded, color: canRemove ? c.bad : c.mute),
        ),
      ]),
    );
  }
}

/// Arama sonucu: seçili değilse yeşil "Ekle", seçiliyse "Eklendi" (dokununca kaldırır).
class _ResultRow extends StatelessWidget {
  final Exam exam;
  final bool selected;
  final VoidCallback onAdd, onRemove;
  const _ResultRow({required this.exam, required this.selected, required this.onAdd, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final region = exam.region == 'tr' || exam.international ? '' : '${Content.regionFlags[exam.region] ?? ''} ';
    return SCard(
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
      onTap: selected ? onRemove : onAdd,
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('$region${exam.name}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 2),
            Text(examLine(exam), maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12.5, color: c.sub)),
          ]),
        ),
        const SizedBox(width: 10),
        selected
            ? OutlinedButton.icon(
                onPressed: onRemove,
                icon: Icon(Icons.check_rounded, size: 18, color: c.accInk),
                label: Text(tr('Eklendi'), style: TextStyle(fontWeight: FontWeight.w700, color: c.accInk)),
                style: OutlinedButton.styleFrom(side: BorderSide(color: c.btn), shape: const StadiumBorder()),
              )
            : FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded, size: 18, color: Colors.white),
                label: Text(tr('Ekle'), style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
                style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, shape: const StadiumBorder()),
              ),
      ]),
    );
  }
}

/// "X kaldırıldı · Geri al" şeridi (alt sayfanın içinde; SnackBar sayfanın arkasında kalırdı).
class _UndoBar extends StatelessWidget {
  final String name;
  final VoidCallback onUndo, onClose;
  const _UndoBar({required this.name, required this.onUndo, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
      decoration: BoxDecoration(color: c.ink, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Icon(Icons.delete_outline_rounded, size: 18, color: c.bg),
        const SizedBox(width: 8),
        Expanded(child: Text(tr('{0} kaldırıldı', [name]), style: TextStyle(color: c.bg, fontWeight: FontWeight.w700))),
        TextButton(onPressed: onUndo, child: Text(tr('Geri al'), style: TextStyle(color: c.bg, fontWeight: FontWeight.w800, decoration: TextDecoration.underline, decorationColor: c.bg))),
        IconButton(tooltip: tr('Kapat'), onPressed: onClose, icon: Icon(Icons.close_rounded, size: 18, color: c.bg)),
      ]),
    );
  }
}

/// Son kalan sınav kaldırılmak istenince ne yapılacağını söyler.
void _lastOne(BuildContext context) {
  final c = context.c;
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: c.card,
      title: Text(tr('En az bir sınav gerekli'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
      content: Text(tr('Tek sınavın bu. Önce aşağıdaki kutudan başka bir sınav ekle, sonra bunu kaldırabilirsin.'), style: TextStyle(color: c.sub)),
      actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Tamam')))],
    ),
  );
}
