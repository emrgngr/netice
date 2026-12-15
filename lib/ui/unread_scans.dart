import 'dart:io';


import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../core/store.dart' show AppStore, ScanStatus, layoutFor, mixedSpecFor;
import '../main.dart';
import '../omr/form_layout.dart';
import '../omr/omr_reader.dart';
import '../omr/scan_diagnosis.dart';
import '../omr/sheet_reader.dart';
import 'bulk_scan_ui.dart' show startExamScan;
import 'theme.dart';
import 'widgets.dart';
import 'zoom_view.dart';
import '../l10n/l10n.dart';
import 'review_screen.dart' show ReviewList;
import 'sheet.dart';
import 'form_image_page.dart';
import '../core/common_exam.dart' show examForClass;

/// Okunamayan kâğıtlar, kontrol bekleyen kâğıtlar ve kâğıdı okutulmayan
/// öğrenciler: sınıf sınıf ya da ders ders, yatay (kartlar) ya da dikey
/// (liste) görünüm; sınıf ve ders süzgeci.
class UnreadScansScreen extends StatefulWidget {
  /// Yalnız bu sınavın sınıfları/dersi (null = hepsi).
  final String? examId;

  /// Açılışta gösterilen: [showAll], [showUnread], [showMissing], [showReview].
  final int show;
  const UnreadScansScreen({super.key, this.examId, this.show = showAll});

  static const showAll = 0, showUnread = 1, showMissing = 2, showReview = 3;

  static Future<void> open(BuildContext context, {String? examId, int show = showAll}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => UnreadScansScreen(examId: examId, show: show)));

  @override
  State<UnreadScansScreen> createState() => _UnreadScansScreenState();
}

/// Okunamayan kâğıt ve okutulmayan öğrenci sayısı (menü rozetleri için).
(int, int) unreadCounts(AppStore store) {
  var missing = 0;
  for (final e in store.exams) {
    if (store.sheetsOf(e.id).isEmpty) continue;
    missing += store.missingStudents(e).length;
  }
  final live = {for (final e in store.exams) e.id};
  return (store.unreadScans.where((u) => live.contains(u.examId)).length, missing);
}

/// Kontrol bekleyen kâğıt sayısı (bütün sınavlar).
int reviewCount(AppStore store) =>
    store.exams.fold<int>(0, (n, e) => n + store.sheetsOf(e.id).where((s) => s.needsReview).length);

/// Sınavın kontrol bekleyen kâğıtları.
List<Sheet> reviewOf(AppStore store, Exam e) => [for (final s in store.sheetsOf(e.id)) if (s.needsReview) s];

/// Ders anahtarı: ortak sınav ya da aynı ad tek derste toplanır.
String subjectKeyOf(Exam e) => e.commonId ?? e.name.trim().toLowerCase();

/// Okunamayan kâğıdın asıl nedeni (eski kayıtlarda hata metninden).
ScanCause causeOf(UnreadScan u) => ScanCause.from(u.cause, u.reason);

/// Nedenin simgesi.
IconData causeIcon(ScanCause c) => switch (c) {
      ScanCause.blank => Icons.crop_portrait_rounded,
      ScanCause.lowRes => Icons.photo_size_select_small_rounded,
      ScanCause.tooDark => Icons.dark_mode_outlined,
      ScanCause.faint => Icons.opacity_rounded,
      ScanCause.glare => Icons.wb_sunny_outlined,
      ScanCause.blurry => Icons.blur_on_rounded,
      ScanCause.cornersMissing => Icons.crop_free_rounded,
      ScanCause.cornersUnclear => Icons.fit_screen_rounded,
      ScanCause.noPaper => Icons.layers_clear_outlined,
      ScanCause.answerBox => Icons.crop_square_rounded,
      ScanCause.fileError => Icons.broken_image_outlined,
      ScanCause.other => Icons.help_outline_rounded,
    };

/// Nedenin açıklaması ve çözüm önerileri (madde madde).
class CauseHelp extends StatelessWidget {
  final ScanCause cause;
  const CauseHelp({super.key, required this.cause});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(tr(cause.why), style: t.textTheme.bodySmall),
      const SizedBox(height: 6),
      for (final f in cause.fixes)
        Padding(
          padding: const EdgeInsets.only(bottom: 3),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.check_circle_outline_rounded, size: 16, color: NColors.readable(NColors.emerald, dark: t.brightness == Brightness.dark)),
            const SizedBox(width: 6),
            Expanded(child: Text(tr(f), style: t.textTheme.bodySmall)),
          ]),
        ),
    ]);
  }
}

/// Neden özetinde bir satır: simge, neden, kaç kâğıt ve ilk yapılacak iş.
class _CauseRow extends StatelessWidget {
  final ScanCause cause;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  const _CauseRow({required this.cause, required this.count, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final coral = NColors.readable(NColors.coral, dark: dark);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: selected ? NColors.coral.withValues(alpha: 0.14) : t.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: selected ? coral : t.colorScheme.outlineVariant, width: selected ? 1.6 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(causeIcon(cause), size: 22, color: coral),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr(cause.title), style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  FixLine(text: cause.fixes.first),
                ]),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: NColors.coral, borderRadius: BorderRadius.circular(12)),
                child: Text(tr('{0} kâğıt', [count]),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// "Ne yapmalı" satırı: yeşil tik ve çözüm önerisi.
class FixLine extends StatelessWidget {
  final String text;
  final int? maxLines;
  const FixLine({super.key, required this.text, this.maxLines});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.only(top: 1),
        child: Icon(Icons.lightbulb_outline_rounded, size: 15, color: NColors.readable(NColors.emerald, dark: t.brightness == Brightness.dark)),
      ),
      const SizedBox(width: 4),
      Expanded(
        child: Text.rich(
          TextSpan(children: [
            TextSpan(text: '${tr('Ne yapmalı:')} ', style: const TextStyle(fontWeight: FontWeight.w700)),
            TextSpan(text: tr(text)),
          ]),
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
          style: t.textTheme.bodySmall,
        ),
      ),
    ]);
  }
}

class _UnreadScansScreenState extends State<UnreadScansScreen> {
  bool _byClass = true;

  /// Yalnız bu nedenle okunamayanlar (null = hepsi).
  ScanCause? _cause;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _rematch();
      _fixRed();
    });
  }

  /// Öğrencisi bulunamayan kâğıtlar güncel eşleştirme kurallarıyla yeniden
  /// denenir (bir rakamı yanlış okunmuş numara, okunan ad…).
  void _rematch() {
    if (!mounted) return;
    final n = StoreScope.of(context).rematchAll();
    if (n > 0 && mounted) toast(context, tr('{0} kâğıt, numarası tek rakam farkla uyan öğrenciye verildi. Sonuçlarda "lütfen kontrol edin" notuyla görünür.', [n]));
  }

  /// Eski sürümlerin kırmızı kaydettiği görüntüleri griye çevirir.
  Future<void> _fixRed() async {
    final store = StoreScope.of(context);
    for (final u in [...store.unreadScans]) {
      final f = store.unreadImageFile(u);
      if (f == null) continue;
      final fixed = await compute(fixRedJpeg, await f.readAsBytes());
      if (fixed != null && mounted) await store.replaceUnreadImage(u, fixed);
      if (!mounted) return;
    }
  }

  /// Tümünü yeniden okuma sürüyorsa (okunan, toplam).
  (int, int)? _rereading;

  /// Listedeki okunamayan kâğıtların hepsini yeniden okur (yan ya da ters
  /// taranmışlar dört yönde denenir). Program güncellendikten sonra eski
  /// kâğıtlar yeniden taranmadan okunabilir.
  Future<void> _rereadAll(List<UnreadScan> scans) async {
    final store = StoreScope.of(context);
    var ok = 0;
    setState(() => _rereading = (0, scans.length));
    for (final (i, u) in scans.indexed) {
      if (!mounted) return;
      final (info, _) = await retryUnread(store, u);
      if (info != null) ok++;
      if (mounted) setState(() => _rereading = (i + 1, scans.length));
    }
    if (!mounted) return;
    setState(() => _rereading = null);
    toast(context, tr('{0} kâğıttan {1} tanesi okundu; {2} tanesi hâlâ okunamıyor.', [scans.length, ok, scans.length - ok]));
  }

  /// 0 hepsi, 1 yalnız okunamayan kâğıtlar, 2 yalnız okutulmayan öğrenciler,
  /// 3 yalnız kontrol bekleyen kâğıtlar.
  late int _show = widget.show;
  bool? _grid;

  /// Yalnız bu sınıf / bu ders (null = hepsi).
  String? _classF, _subjectF;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final grid = _grid ?? MediaQuery.sizeOf(context).width >= 700;
    final focus = widget.examId == null ? null : store.examById(widget.examId!);
    // Okuma başlamış sınavlar (hiç kâğıt okunmamış sınavda herkes "okutulmadı" sayılmaz).
    final candidates = [
      for (final e in store.exams)
        if (focus == null || e.id == focus.id || (focus.commonId != null && e.commonId == focus.commonId))
          if (store.unreadOf(e).isNotEmpty ||
              reviewOf(store, e).isNotEmpty ||
              (store.sheetsOf(e.id).isNotEmpty && store.missingStudents(e).isNotEmpty))
            e,
    ];
    String cls(Exam e) => e.className.isEmpty ? '–' : e.className;
    // Süzgeç seçenekleri (yalnız sorunu olan sınıflar ve dersler).
    final classOpts = {for (final e in candidates) cls(e)}.toList()..sort(AppStore.compareClassNames);
    final subjectOpts = <String, String>{for (final e in candidates) subjectKeyOf(e): e.name};
    if (!classOpts.contains(_classF)) _classF = null;
    if (!subjectOpts.containsKey(_subjectF)) _subjectF = null;
    final exams = [
      for (final e in candidates)
        if ((_classF == null || cls(e) == _classF) && (_subjectF == null || subjectKeyOf(e) == _subjectF)) e,
    ];
    // Gruplar: sınıf → dersler ya da ders → sınıflar.
    final groups = <String, List<Exam>>{};
    for (final e in exams) {
      final key = _byClass ? cls(e) : subjectKeyOf(e);
      groups.putIfAbsent(key, () => []).add(e);
    }
    final keys = groups.keys.toList();
    if (_byClass) {
      keys.sort(AppStore.compareClassNames);
    } else {
      keys.sort((a, b) => groups[a]!.first.name.toLowerCase().compareTo(groups[b]!.first.name.toLowerCase()));
    }
    for (final g in groups.values) {
      g.sort((a, b) => _byClass ? a.name.compareTo(b.name) : naturalCompare(a.className, b.className));
    }
    final unread = exams.fold<int>(0, (n, e) => n + store.unreadOf(e).length);
    final missing = exams.fold<int>(0, (n, e) => n + (store.sheetsOf(e.id).isEmpty ? 0 : store.missingStudents(e).length));
    final review = exams.fold<int>(0, (n, e) => n + reviewOf(store, e).length);
    final allUnread = _show == UnreadScansScreen.showMissing || _show == UnreadScansScreen.showReview
        ? const <UnreadScan>[]
        : [for (final e in exams) ...store.unreadOf(e)];
    // Nedenlere göre özet (en sık önce).
    final byCause = <ScanCause, int>{};
    for (final u in allUnread) {
      byCause.update(causeOf(u), (n) => n + 1, ifAbsent: () => 1);
    }
    final causes = byCause.keys.toList()..sort((a, b) => byCause[b]!.compareTo(byCause[a]!));
    final cause = byCause.containsKey(_cause) ? _cause : null;

    return Scaffold(
      appBar: AppBar(
          title: Text(_show == UnreadScansScreen.showReview ? tr('Kontrol bekleyen kâğıtlar') : tr('Okunamayan kâğıtlar'))),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        Text(
          tr('Okunamayan kâğıtlar burada görüntüsüyle saklanır: yeniden okutabilir ya da cevaplarını elle girebilirsiniz. Kontrol bekleyen kâğıtlar ve kâğıdı okutulmayan öğrenciler de sınıf ve derse göre listelenir.'),
          style: t.textTheme.bodySmall,
        ),
        // Aynı numara birden çok sınıfta kayıtlıysa o numaralı kâğıtlar hiçbir
        // sınıfa yerleştirilemez: öğretmen listeyi düzeltsin diye açıkça söylenir.
        if (store.duplicateNumbers() case final dups when dups.isNotEmpty)
          Card(
            margin: const EdgeInsets.only(top: 10),
            color: NColors.coral.withValues(alpha: 0.10),
            child: ListTile(
              leading: Icon(Icons.warning_amber_rounded, color: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark)),
              title: Text(tr('Öğrenci listesinde aynı numara birden çok sınıfta kayıtlı'), style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text([
                for (final e in dups.entries) '${e.key}: ${e.value.map((x) => '${x.className} (${x.fullName})').join(', ')}',
                tr('Bu numaralı kâğıtlar hangi sınıfa ait olduğu bilinmediği için yerleştirilemez. Öğrencinin asıl sınıfını Öğrenciler bölümünde bırakıp fazla kaydı silin; kâğıdı da asıl sınıfına taşıyın.'),
              ].join('\n')),
            ),
          ),
        const SizedBox(height: 10),
        Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
          SegmentedButton<bool>(
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            segments: [
              ButtonSegment(value: true, icon: const Icon(Icons.groups_rounded, size: 18), label: Text(tr('Sınıfa göre'))),
              ButtonSegment(value: false, icon: const Icon(Icons.menu_book_rounded, size: 18), label: Text(tr('Derse göre'))),
            ],
            selected: {_byClass},
            onSelectionChanged: (v) => setState(() => _byClass = v.first),
          ),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            segments: [
              ButtonSegment(value: true, icon: const Icon(Icons.grid_view_rounded, size: 18), label: Text(tr('Yatay')), tooltip: tr('Yan yana kartlar')),
              ButtonSegment(value: false, icon: const Icon(Icons.view_agenda_outlined, size: 18), label: Text(tr('Dikey')), tooltip: tr('Alt alta liste')),
            ],
            selected: {grid},
            onSelectionChanged: (v) => setState(() => _grid = v.first),
          ),
        ]),
        const SizedBox(height: 10),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final (i, icon, label) in [
            (UnreadScansScreen.showAll, Icons.all_inclusive_rounded, tr('Tümü')),
            (UnreadScansScreen.showUnread, Icons.report_gmailerrorred_rounded, tr('Okunamayan kâğıtlar ({0})', [unread])),
            (UnreadScansScreen.showReview, Icons.fact_check_rounded, tr('Kontrol bekleyen kâğıtlar ({0})', [review])),
            (UnreadScansScreen.showMissing, Icons.person_search_rounded, tr('Okutulmayan öğrenciler ({0})', [missing])),
          ])
            ChoiceChip(
                avatar: Icon(icon, size: 18),
                label: Text(label),
                selected: _show == i,
                showCheckmark: false,
                onSelected: (_) => setState(() => _show = i)),
        ]),
        if (classOpts.length > 1 || subjectOpts.length > 1) ...[
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 8, children: [
            if (classOpts.length > 1)
              FilterMenu(
                icon: Icons.groups_rounded,
                label: tr('Sınıf'),
                value: _classF,
                all: tr('Tüm sınıflar'),
                options: {for (final c in classOpts) c: c},
                onChanged: (v) => setState(() => _classF = v),
              ),
            if (subjectOpts.length > 1)
              FilterMenu(
                icon: Icons.menu_book_rounded,
                label: tr('Ders'),
                value: _subjectF,
                all: tr('Tüm dersler'),
                options: subjectOpts,
                onChanged: (v) => setState(() => _subjectF = v),
              ),
          ]),
        ],
        if (allUnread.isNotEmpty) ...[
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            color: NColors.coral.withValues(alpha: 0.07),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Neden okunamadı?'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(tr('Her nedenin yanında ne yapmanız gerektiği yazar. Bir nedene dokunursanız yalnız o nedenle okunamayan kâğıtlar listelenir.'),
                    style: t.textTheme.bodySmall),
                const SizedBox(height: 8),
                for (final c in causes)
                  _CauseRow(
                    cause: c,
                    count: byCause[c]!,
                    selected: cause == c,
                    onTap: () => setState(() => _cause = cause == c ? null : c),
                  ),
                if (cause != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => setState(() => _cause = null),
                      icon: const Icon(Icons.all_inclusive_rounded, size: 18),
                      label: Text(tr('Tüm nedenler ({0})', [allUnread.length])),
                    ),
                  ),
                if (cause != null || causes.length == 1) ...[
                  const SizedBox(height: 6),
                  CauseHelp(cause: cause ?? causes.first),
                ],
              ]),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: _rereading != null
                  ? null
                  : () => _rereadAll([for (final u in allUnread) if (cause == null || causeOf(u) == cause) u]),
              icon: _rereading != null
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.refresh_rounded),
              label: Text(_rereading != null
                  ? tr('Yeniden okunuyor… {0} / {1}', [_rereading!.$1, _rereading!.$2])
                  : tr('Tümünü yeniden oku ({0})', [cause == null ? allUnread.length : byCause[cause]])),
            ),
          ),
        ],
        const SizedBox(height: 14),
        if (keys.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Column(children: [
              const Icon(Icons.check_circle_outline, size: 56, color: NColors.emerald),
              const SizedBox(height: 8),
              Text(tr('Okunamayan kâğıt, kontrol bekleyen kâğıt ya da okutulmayan öğrenci yok.'), textAlign: TextAlign.center),
            ]),
          ),
        for (final (i, k) in keys.indexed)
          _Group(
            title: _byClass ? k : groups[k]!.first.name,
            exams: groups[k]!,
            byClass: _byClass,
            grid: grid,
            show: _show,
            cause: cause,
            initiallyExpanded: i == 0 || keys.length <= 3 || focus != null,
          ),
      ]),
    );
  }
}

/// Sınıf / ders süzgeci: "Sınıf: Tüm sınıflar ▾".
/// Yuvarlak "Etiket: değer" süzgeç düğmesi. [all] verilirse en üstte "hepsi" seçeneği olur
/// (seçilince null döner); verilmezse (ör. sıralama) yalnız [options] listelenir.
class FilterMenu extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? all;
  final String? value;
  final Map<String, String> options; // anahtar → görünen ad
  final ValueChanged<String?> onChanged;
  /// Vurgulu kenarlık (seçim varsayılandan farklıyken). Verilmezse: değer seçiliyse.
  final bool? active;
  /// Etiket gizlenip yalnız değer gösterilsin (dar ekran).
  final bool compact;
  const FilterMenu(
      {super.key,
      required this.icon,
      required this.label,
      this.all,
      required this.value,
      required this.options,
      required this.onChanged,
      this.active,
      this.compact = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final on = active ?? (all != null && value != null);
    final shown = value == null ? (all ?? '') : options[value] ?? value!;
    return PopupMenuButton<String>(
      tooltip: label,
      onSelected: (v) => onChanged(v.isEmpty ? null : v),
      itemBuilder: (_) => [
        if (all != null) ...[
          CheckedPopupMenuItem(value: '', checked: value == null, child: Text(all!)),
          const PopupMenuDivider(),
        ],
        for (final e in options.entries) CheckedPopupMenuItem(value: e.key, checked: value == e.key, child: Text(e.value)),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: on ? t.colorScheme.primary.withValues(alpha: 0.08) : null,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: on ? t.colorScheme.primary : t.colorScheme.outlineVariant, width: on ? 1.6 : 1),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 18, color: on ? t.colorScheme.primary : null),
          const SizedBox(width: 6),
          Flexible(
            child: Text(compact ? shown : '$label: $shown',
                maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          const Icon(Icons.arrow_drop_down_rounded),
        ]),
      ),
    );
  }
}

/// Doğal sıralama: "9-B" < "10-A".
int naturalCompare(String a, String b) {
  final re = RegExp(r'\d+|\D+');
  final x = re.allMatches(a).map((m) => m[0]!).toList(), y = re.allMatches(b).map((m) => m[0]!).toList();
  for (var i = 0; i < x.length && i < y.length; i++) {
    final na = int.tryParse(x[i]), nb = int.tryParse(y[i]);
    final c = na != null && nb != null ? na.compareTo(nb) : x[i].toLowerCase().compareTo(y[i].toLowerCase());
    if (c != 0) return c;
  }
  return x.length.compareTo(y.length);
}

class _Group extends StatelessWidget {
  final String title;
  final List<Exam> exams;
  final bool byClass, grid, initiallyExpanded;
  final int show;
  final ScanCause? cause;
  const _Group(
      {required this.title,
      required this.exams,
      required this.byClass,
      required this.grid,
      required this.show,
      this.cause,
      required this.initiallyExpanded});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    var u = 0, m = 0, r = 0;
    for (final e in exams) {
      if (show != UnreadScansScreen.showMissing && show != UnreadScansScreen.showReview) u += store.unreadOf(e).length;
      if (show == UnreadScansScreen.showAll || show == UnreadScansScreen.showReview) r += reviewOf(store, e).length;
      if ((show == UnreadScansScreen.showAll || show == UnreadScansScreen.showMissing) && store.sheetsOf(e.id).isNotEmpty) {
        m += store.missingStudents(e).length;
      }
    }
    if (u + m + r == 0) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        leading: CircleAvatar(
          backgroundColor: (byClass ? const Color(0xFF6D28D9) : const Color(0xFF1D4ED8)).withValues(alpha: 0.14),
          child: Icon(byClass ? Icons.groups_rounded : Icons.menu_book_rounded,
              color: NColors.readable(byClass ? const Color(0xFF6D28D9) : const Color(0xFF1D4ED8), dark: t.brightness == Brightness.dark)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text([
          byClass ? tr('{0} ders', [exams.length]) : tr('{0} sınıf', [exams.length]),
          if (u > 0) tr('{0} okunamayan kâğıt', [u]),
          if (r > 0) tr('{0} kâğıt kontrol bekliyor', [r]),
          if (m > 0) tr('{0} öğrencinin kâğıdı okutulmadı', [m]),
        ].join(' · ')),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final e in exams) _ExamBlock(exam: e, byClass: byClass, grid: grid, show: show, cause: cause)],
      ),
    );
  }
}

class _ExamBlock extends StatelessWidget {
  final Exam exam;
  final bool byClass, grid;
  final int show;
  final ScanCause? cause;
  const _ExamBlock({required this.exam, required this.byClass, required this.grid, required this.show, this.cause});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final scans = show == UnreadScansScreen.showMissing || show == UnreadScansScreen.showReview
        ? const <UnreadScan>[]
        : [for (final u in store.unreadOf(exam).reversed) if (cause == null || causeOf(u) == cause) u];
    final review = show == UnreadScansScreen.showAll || show == UnreadScansScreen.showReview ? reviewOf(store, exam) : const <Sheet>[];
    final missing = (show != UnreadScansScreen.showAll && show != UnreadScansScreen.showMissing) || store.sheetsOf(exam.id).isEmpty
        ? const <Student>[]
        : store.missingStudents(exam);
    if (scans.isEmpty && missing.isEmpty && review.isEmpty) return const SizedBox.shrink();
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.colorScheme.outlineVariant),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text(byClass ? exam.name : (exam.className.isEmpty ? '–' : exam.className),
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          ),
          Text('${dmy(exam.date)} · ${tr('{0} soru', [exam.questionCount])}', style: TextStyle(color: muted, fontSize: 12)),
        ]),
        if (scans.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(tr('Okunamayan kâğıtlar ({0})', [scans.length]),
              style: t.textTheme.labelLarge?.copyWith(color: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark), fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          if (grid)
            Wrap(spacing: 10, runSpacing: 10, children: [for (final u in scans) UnreadThumb(scan: u, exam: exam)])
          else
            for (final u in scans) UnreadTile(scan: u, exam: exam),
        ],
        if (review.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: Text(tr('Kontrol bekleyen kâğıtlar ({0})', [review.length]),
                  style: t.textTheme.labelLarge
                      ?.copyWith(color: NColors.readable(NColors.amber, dark: t.brightness == Brightness.dark), fontWeight: FontWeight.w800)),
            ),
            TextButton.icon(
              onPressed: () => openReviewOf(context, exam, review.first),
              icon: const Icon(Icons.fact_check_rounded, size: 18),
              label: Text(tr('Sırayla kontrol et')),
            ),
          ]),
          const SizedBox(height: 6),
          if (grid)
            Wrap(spacing: 10, runSpacing: 10, children: [for (final s in review) ReviewThumb(sheet: s, exam: exam)])
          else
            for (final s in review) ReviewTile(sheet: s, exam: exam),
        ],
        if (missing.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(tr('Kâğıdı okutulmayan öğrenciler ({0})', [missing.length]),
              style: t.textTheme.labelLarge?.copyWith(color: NColors.readable(NColors.amber, dark: t.brightness == Brightness.dark), fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          if (grid)
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in missing)
                ActionChip(
                  avatar: const Icon(Icons.person_search_rounded, size: 18),
                  label: Text('${s.number} · ${s.fullName}'),
                  onPressed: () => showMissingStudent(context, exam, s),
                ),
            ])
          else
            for (final s in missing)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.person_search_rounded),
                title: Text(s.fullName),
                subtitle: Text('${s.number} · ${s.className}'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => showMissingStudent(context, exam, s),
              ),
        ],
      ]),
    );
  }
}

/// Kâğıt görüntülerinin baytları (küçük dosyalar; son okunanlar bellekte tutulur).
final _bytesCache = <String, (int, Uint8List)>{};
Uint8List fileBytes(File f) {
  final stamp = f.lastModifiedSync().millisecondsSinceEpoch;
  final hit = _bytesCache[f.path];
  if (hit != null && hit.$1 == stamp) return hit.$2;
  final b = f.readAsBytesSync();
  if (_bytesCache.length > 60) _bytesCache.remove(_bytesCache.keys.first);
  _bytesCache[f.path] = (stamp, b);
  return b;
}

/// Okunamayan kâğıdın görüntüsü (yoksa simge).
class UnreadImage extends StatelessWidget {
  final UnreadScan scan;
  final BoxFit fit;
  const UnreadImage({super.key, required this.scan, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    final f = StoreScope.of(context).unreadImageFile(scan);
    if (f == null) {
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined),
      );
    }
    return Image.memory(fileBytes(f), fit: fit, cacheWidth: fit == BoxFit.cover ? 360 : null, gaplessPlayback: true);
  }
}

/// Yatay görünümde okunamayan kâğıt kartı.
class UnreadThumb extends StatelessWidget {
  final UnreadScan scan;
  final Exam exam;
  final String? studentId;
  const UnreadThumb({super.key, required this.scan, required this.exam, this.studentId});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return SizedBox(
      width: 170,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => UnreadScanScreen.open(context, scan, studentId: studentId),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SizedBox(
              height: 140,
              child: Stack(fit: StackFit.expand, children: [
                _FullFormTap(onTap: () => openUnreadForm(context, scan, exam, studentId: studentId), child: UnreadImage(scan: scan)),
                const Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(radius: 12, backgroundColor: NColors.coral, child: Icon(Icons.close_rounded, size: 16, color: Colors.white)),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(scan.source, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                Row(children: [
                  Icon(causeIcon(causeOf(scan)), size: 14, color: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(tr(causeOf(scan).title),
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: t.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                ]),
                const SizedBox(height: 4),
                FixLine(text: causeOf(scan).fixes.first, maxLines: 4),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Dikey görünümde okunamayan kâğıt satırı.
class UnreadTile extends StatelessWidget {
  final UnreadScan scan;
  final Exam exam;
  final String? studentId;
  const UnreadTile({super.key, required this.scan, required this.exam, this.studentId});

  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
              width: 44,
              height: 58,
              child: _FullFormTap(onTap: () => openUnreadForm(context, scan, exam, studentId: studentId), small: true, child: UnreadImage(scan: scan))),
        ),
        title: Text(scan.source, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: tr(causeOf(scan).title), style: const TextStyle(fontWeight: FontWeight.w800)),
              TextSpan(text: ' · ${L10n.date(scan.time)} ${_hm(scan.time)}'),
            ]),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          FixLine(text: causeOf(scan).fixes.first, maxLines: 3),
        ]),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => UnreadScanScreen.open(context, scan, studentId: studentId),
      );
}

/// Küçük resme dokununca formun tamamı tam ekran açılır (köşede büyüteç).
class _FullFormTap extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final bool small;
  const _FullFormTap({required this.child, required this.onTap, this.small = false});

  @override
  Widget build(BuildContext context) => Tooltip(
        message: tr('Formun tamamını tam ekran gör'),
        child: InkWell(
          onTap: onTap,
          child: Stack(fit: small ? StackFit.loose : StackFit.expand, children: [
            child,
            PositionedDirectional(
              start: small ? 2 : 6,
              bottom: small ? 2 : 6,
              child: CircleAvatar(
                radius: small ? 9 : 14,
                backgroundColor: Colors.black54,
                child: Icon(Icons.zoom_in_rounded, size: small ? 12 : 18, color: Colors.white),
              ),
            ),
          ]),
        ),
      );
}

/// Okunamayan kâğıdın formu tam ekran; altta "Aç ve düzelt".
Future<void> openUnreadForm(BuildContext context, UnreadScan scan, Exam exam, {String? studentId}) => openFormImage(
      context,
      file: StoreScope.of(context).unreadImageFile(scan),
      title: tr('Okunamayan kâğıt'),
      subtitle: [exam.name, if (exam.className.isNotEmpty) exam.className, tr(causeOf(scan).title)].join(' · '),
      actionLabel: tr('Aç: yeniden oku ya da elle gir'),
      actionIcon: Icons.edit_note_rounded,
      onAction: () {
        Navigator.pop(context);
        UnreadScanScreen.open(context, scan, studentId: studentId);
      },
    );

/// Kontrol bekleyen kâğıdın formu tam ekran; altta "Kontrol et".
Future<void> openReviewForm(BuildContext context, Exam exam, Sheet sheet) {
  final store = StoreScope.of(context);
  return openFormImage(
    context,
    file: store.sheetImageFile(sheet),
    title: reviewTitle(store, sheet),
    subtitle: [exam.name, if (exam.className.isNotEmpty) exam.className, ...reviewReasons(sheet)].join(' · '),
    actionLabel: tr('Bu kâğıdı kontrol et'),
    actionIcon: Icons.fact_check_rounded,
    onAction: () {
      Navigator.pop(context);
      openReviewOf(context, exam, sheet);
    },
  );
}

String _hm(DateTime t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

// ———————————————————————————— Okunamayan kâğıdın nedeni (ayrıntı)

class _ReportJob {
  final Uint8List bytes;
  final String? cause;
  final String reason;
  _ReportJob(this.bytes, this.cause, this.reason);
}

ScanReport? _reportJob(_ReportJob j) {
  try {
    final g = GrayImage.decode(j.bytes);
    if (g == null) return null;
    final primary = j.cause == null ? null : ScanCause.from(j.cause, j.reason);
    return ScanDiagnosis.report(g, primary: primary, reason: j.reason);
  } catch (_) {
    return null;
  }
}

/// Raporlar görüntü değişmedikçe yeniden hesaplanmaz.
final _reports = <String, Future<ScanReport?>>{};
final _ready = <String, ScanReport?>{};
String _reportKey(UnreadScan u) => '${u.id}|${u.imageId}';

Future<ScanReport?> reportOf(AppStore store, UnreadScan u) {
  final f = store.unreadImageFile(u);
  if (f == null) return Future.value(null);
  final key = _reportKey(u);
  return _reports.putIfAbsent(key, () async {
    final bytes = await f.readAsBytes();
    final r = await compute(_reportJob, _ReportJob(bytes, u.cause ?? causeOf(u).name, u.reason));
    return _ready[key] = r;
  });
}

/// Okunamayan kâğıdın nedeni: açıklama, ölçümle kanıtı, köşe karelerinin
/// durumu, görüntüdeki öteki kusurlar ve ne yapılacağı.
class UnreadCauseDetail extends StatelessWidget {
  final UnreadScan scan;
  const UnreadCauseDetail({super.key, required this.scan});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final key = _reportKey(scan);
    if (_ready.containsKey(key)) return _body(context, _ready[key], false);
    return FutureBuilder<ScanReport?>(
      future: reportOf(store, scan),
      builder: (context, snap) => _body(context, snap.data, snap.connectionState != ConnectionState.done),
    );
  }

  Widget _body(BuildContext context, ScanReport? r, bool loading) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final coral = NColors.readable(NColors.coral, dark: dark);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.7);
    final cause = causeOf(scan);
    final ev = r?.evidenceOf(cause);
    final corners = r?.corners;
    final showCorners = corners != null &&
        (cause == ScanCause.cornersMissing || cause == ScanCause.cornersUnclear || cause == ScanCause.other);
    final raw = scan.reason.trim();
    Widget heading(String text) => Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Text(text, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Card(
        margin: EdgeInsets.zero,
        color: NColors.coral.withValues(alpha: 0.10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: coral.withValues(alpha: 0.5))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              CircleAvatar(radius: 18, backgroundColor: NColors.coral, child: Icon(causeIcon(cause), color: Colors.white, size: 20)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Neden okunamadı?'), style: t.textTheme.labelMedium?.copyWith(color: coral, fontWeight: FontWeight.w800)),
                  Text(tr(cause.title), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ]),
              ),
            ]),
            const SizedBox(height: 8),
            Text(tr(cause.why), style: t.textTheme.bodyMedium),
            if (ev != null) ...[
              const SizedBox(height: 8),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.straighten_rounded, size: 16, color: coral),
                const SizedBox(width: 6),
                Expanded(
                  child: Text.rich(TextSpan(children: [
                    TextSpan(text: '${tr('Ölçülen:')} ', style: const TextStyle(fontWeight: FontWeight.w800)),
                    TextSpan(text: tr(ev.$1, ev.$2)),
                  ]), style: t.textTheme.bodySmall),
                ),
              ]),
            ],
            // Bölge yalnız formun bir yeri bulunamadığında anlamlı; görüntü
            // kusurlarında (bulanık, karanlık…) yanıltıcı olur.
            if (scan.region != null &&
                const {ScanCause.cornersMissing, ScanCause.cornersUnclear, ScanCause.answerBox, ScanCause.other}.contains(cause)) ...[
              const SizedBox(height: 6),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.crop_rounded, size: 16, color: coral),
                const SizedBox(width: 6),
                Expanded(child: Text(tr('Okunamayan bölge: {0}', [scan.region]), style: t.textTheme.bodySmall)),
              ]),
            ],
            if (loading) ...[
              const SizedBox(height: 8),
              Row(children: [
                const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2)),
                const SizedBox(width: 8),
                Text(tr('Görüntü inceleniyor…'), style: t.textTheme.bodySmall?.copyWith(color: muted)),
              ]),
            ],
          ]),
        ),
      ),
      if (showCorners) ...[
        heading(tr('Köşe kareleri')),
        CornerMap(seen: corners),
      ],
      if (r != null && r.also.isNotEmpty) ...[
        heading(tr('Görüntüde ayrıca fark edilenler')),
        for (final c in r.also)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(causeIcon(c), size: 18, color: coral),
              const SizedBox(width: 8),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr(c.title), style: const TextStyle(fontWeight: FontWeight.w700)),
                  if (r.evidenceOf(c) case final e?) Text(tr(e.$1, e.$2), style: t.textTheme.bodySmall?.copyWith(color: muted)),
                  FixLine(text: c.fixes.first),
                ]),
              ),
            ]),
          ),
      ],
      heading(tr('Nasıl düzelir?')),
      for (final (i, f) in cause.fixes.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: NColors.emerald,
              child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(tr(f), style: t.textTheme.bodyMedium)),
          ]),
        ),
      const SizedBox(height: 6),
      Text(
        [
          scan.source,
          '${L10n.date(scan.time)} ${_hm(scan.time)}',
        ].join('\n'),
        style: t.textTheme.bodySmall?.copyWith(color: muted),
      ),
      if (cause == ScanCause.other && raw.isNotEmpty) ...[
        heading(tr('Okuyucunun notu')),
        Text(tr(raw), style: t.textTheme.bodyMedium),
      ],
    ]);
  }
}

/// Formun dört köşe karesinin durumu: küçük bir kâğıt çizimi ve köşe köşe
/// "bulundu / bulunamadı".
class CornerMap extends StatelessWidget {
  /// Sol üst, sağ üst, sağ alt, sol alt.
  final List<bool> seen;
  const CornerMap({super.key, required this.seen});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final ok = NColors.readable(NColors.emerald, dark: dark);
    final bad = NColors.readable(NColors.coral, dark: dark);
    Widget mark(bool s) => Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(color: s ? NColors.emerald : NColors.coral, borderRadius: BorderRadius.circular(4)),
          child: Icon(s ? Icons.check_rounded : Icons.close_rounded, size: 14, color: Colors.white),
        );
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: 74,
        height: 98,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: dark ? const Color(0xFF2A3140) : Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: t.colorScheme.outline),
        ),
        child: Stack(children: [
          Align(alignment: Alignment.topLeft, child: mark(seen[0])),
          Align(alignment: Alignment.topRight, child: mark(seen[1])),
          Align(alignment: Alignment.bottomRight, child: mark(seen[2])),
          Align(alignment: Alignment.bottomLeft, child: mark(seen[3])),
          Center(
            child: Icon(Icons.article_outlined, size: 26, color: t.colorScheme.onSurface.withValues(alpha: 0.35)),
          ),
        ]),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final i in [0, 1, 3, 2])
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: '${tr(cornerNames[i])}: ', style: const TextStyle(fontWeight: FontWeight.w700)),
                  TextSpan(
                    text: seen[i] ? tr('bulundu') : tr('bulunamadı'),
                    style: TextStyle(color: seen[i] ? ok : bad, fontWeight: FontWeight.w800),
                  ),
                ]),
                style: t.textTheme.bodySmall,
              ),
            ),
          if (seen.every((s) => s))
            Text(tr('Dört köşe de görünüyor; kâğıt eğri ya da çerçeveye tam girmemiş olabilir.'), style: t.textTheme.bodySmall)
          else if (seen.every((s) => !s))
            Text(tr('Hiçbir köşe karesi bulunamadı: sayfa optik form olmayabilir ya da görüntü çok bozuk.'), style: t.textTheme.bodySmall)
          else
            Text(tr('Kırmızı köşe kesik, katlanmış ya da üstü kapalı. O köşe görünecek şekilde yeniden tarayın.'), style: t.textTheme.bodySmall),
        ]),
      ),
    ]);
  }
}

// ———————————————————————————— Okunamayan kâğıdın ayrıntısı

class UnreadScanScreen extends StatefulWidget {
  final UnreadScan scan;

  /// Elle girişte önceden seçilecek öğrenci (okutulmayan öğrenciden gelindiyse).
  final String? studentId;
  const UnreadScanScreen({super.key, required this.scan, this.studentId});

  static Future<void> open(BuildContext context, UnreadScan scan, {String? studentId}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => UnreadScanScreen(scan: scan, studentId: studentId)));

  @override
  State<UnreadScanScreen> createState() => _UnreadScanScreenState();
}

class _RetryJob {
  final Uint8List bytes;
  final MixedSpec spec;

  /// Görüntü önce saat yönünde bu kadar çeyrek tur döndürülür (kalıcı).
  final int turns;
  _RetryJob(this.bytes, this.spec, [this.turns = 0]);
}

/// Yeniden okumanın sonucu: okunduysa sonuç, düzleştirilmiş görüntü ve başka
/// sınavın kimliği; okunamadıysa hata metni. Görüntü döndürüldüyse yeni hâli.
class _RetryOut {
  final (OmrResult, Uint8List?, String?)? read;
  final String? error;
  final Uint8List? rotated;
  _RetryOut({this.read, this.error, this.rotated});
}

/// Saklanan görüntüyü yeniden okur. Kâğıt yan ya da ters taranmışsa diye
/// dört yön de denenir (kullanıcı elle döndürdüyse önce o yön).
_RetryOut _retryJob(_RetryJob j) {
  Uint8List? rotated;
  try {
    final decoded = img.decodeImage(j.bytes);
    if (decoded == null) return _RetryOut(error: 'Görüntü açılamadı.');
    // Eski sürümlerin kırmızı kaydettiği görüntü griye çevrilir ve öyle saklanır.
    final red = redOnlyToGray(decoded);
    var g = red ?? GrayImage.fromImage(img.bakeOrientation(decoded));
    if (j.turns % 4 != 0) g = g.rotate(j.turns);
    if (red != null || j.turns % 4 != 0) rotated = grayJpeg(g, quality: 85);
    Object? first;
    for (var k = 0; k < 4; k++) {
      final view = g.rotate(k);
      try {
        final (r, used, other) = readSheetMixed(view, j.spec);
        Uint8List? jpeg;
        try {
          jpeg = sheetJpeg(view, r, used);
        } catch (_) {}
        return _RetryOut(read: (r, jpeg, other), rotated: rotated);
      } catch (e) {
        first ??= e;
      }
    }
    final e = first;
    return _RetryOut(error: e is OmrException ? e.message : '$e', rotated: rotated);
  } catch (e) {
    return _RetryOut(error: e is OmrException ? e.message : '$e', rotated: rotated);
  }
}

/// Okunamayan kâğıdı yeniden okur; okunursa sınava ekler ve listeden çıkarır.
/// [turns]: görüntü önce kalıcı olarak döndürülür. Dönüş: okunduysa kâğıt
/// için kısa bilgi, okunamadıysa null ve hata metni.
Future<(String?, String?)> retryUnread(AppStore store, UnreadScan scan, {int turns = 0}) async {
  final exam = store.examById(scan.examId);
  final f = store.unreadImageFile(scan);
  if (exam == null || f == null) return (null, 'Görüntü açılamadı.');
  final out = await compute(_retryJob, _RetryJob(await f.readAsBytes(), mixedSpecFor(store, exam), turns));
  var live = scan;
  if (out.rotated != null) live = await store.replaceUnreadImage(scan, out.rotated!) ?? scan;
  final read = out.read;
  if (read == null) return (null, out.error ?? '');
  final (r, jpeg, otherId) = read;
  final target = (otherId == null ? null : store.examById(otherId)) ?? exam;
  final sheet = store.addScan(target, r);
  String info;
  if (store.lastScanStatus == ScanStatus.duplicate) {
    info = tr('Bu kâğıt zaten okunmuştu; tekrar eklenmedi.');
  } else {
    if (jpeg != null) await store.attachSheetImage(sheet, jpeg);
    final st = store.studentById[sheet.studentId];
    info = st == null ? tr('Kâğıt okundu; öğrencisi "Kontrol" listesinde seçilecek.') : tr('Kâğıt okundu: {0}', [st.fullName]);
  }
  store.removeUnreadScan(live);
  return (info, null);
}

class _UnreadScanScreenState extends State<UnreadScanScreen> {
  bool _busy = false;

  /// [turns]: önce görüntüyü saat yönünde bu kadar çeyrek tur döndür.
  Future<void> _retry({int turns = 0}) async {
    final store = StoreScope.of(context);
    final scan = store.unreadScans.where((u) => u.id == widget.scan.id).firstOrNull;
    if (scan == null) return;
    setState(() => _busy = true);
    final (info, error) = await retryUnread(store, scan, turns: turns);
    if (!mounted) return;
    setState(() => _busy = false);
    if (info == null) {
      toast(context, tr('Yine okunamadı: {0}', [tr(error ?? '')]));
      return;
    }
    toast(context, info);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Kâğıt silinsin mi?')),
        content: Text(tr('Okunamayan kâğıdın görüntüsü silinir. Bu işlem geri alınamaz.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sil'))),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    StoreScope.of(context).removeUnreadScan(widget.scan);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final exam = store.examById(widget.scan.examId);
    final live = store.unreadScans.where((u) => u.id == widget.scan.id).firstOrNull;
    if (exam == null || live == null) {
      return Scaffold(appBar: AppBar(), body: Center(child: Text(tr('Bu kâğıt artık listede yok.'))));
    }
    final s = live;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final canRotate = !_busy && store.unreadImageFile(s) != null;
    final image = Stack(children: [
      Positioned.fill(
        child: ZoomableImageView(
          child: Center(child: Padding(padding: const EdgeInsets.all(12), child: UnreadImage(scan: s, fit: BoxFit.contain))),
        ),
      ),
      // Yan ya da ters taranmış kâğıt: döndürülür ve hemen yeniden okunur.
      Positioned(
        top: 8,
        right: 8,
        child: Card(
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(
              tooltip: tr('Sola döndür ve oku'),
              onPressed: canRotate ? () => _retry(turns: 3) : null,
              icon: const Icon(Icons.rotate_left_rounded),
            ),
            IconButton(
              tooltip: tr('Sağa döndür ve oku'),
              onPressed: canRotate ? () => _retry(turns: 1) : null,
              icon: const Icon(Icons.rotate_right_rounded),
            ),
            IconButton(
              tooltip: tr('Formun tamamını tam ekran gör'),
              onPressed: store.unreadImageFile(s) == null
                  ? null
                  : () => openFormImage(context,
                      file: store.unreadImageFile(s),
                      title: tr('Okunamayan kâğıt'),
                      subtitle: '${exam.name} · ${s.source}'),
              icon: const Icon(Icons.fullscreen_rounded),
            ),
          ]),
        ),
      ),
    ]);
    final info = ListView(padding: const EdgeInsets.all(16), children: [
      UnreadCauseDetail(scan: s),
      const SizedBox(height: 4),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.description_outlined),
        title: Text(exam.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text([
          if (exam.className.isNotEmpty) exam.className,
          dmy(exam.date),
          tr('{0} soru', [exam.questionCount]),
          if (exam.bookletCount > 1) tr('{0} kitapçık', [exam.bookletCount]),
        ].join(' · ')),
      ),
      const SizedBox(height: 8),
      Text(tr('Ne yapabilirsiniz?'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(
        tr('Kâğıt yan ya da ters görünüyorsa görüntünün üstündeki döndürme düğmelerine basın: kâğıt döndürülüp yeniden okunur. Eğri, bulanık ya da köşeleri kesik tarandıysa yeniden tarayıp okutun; görüntü yeterince netse cevapları aşağıdan elle girebilirsiniz.'),
        style: t.textTheme.bodySmall,
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: NColors.buttonBg(t.brightness == Brightness.dark),
          foregroundColor: NColors.buttonFg(t.brightness == Brightness.dark),
          minimumSize: const Size.fromHeight(48),
        ),
        onPressed: () => ManualEntryScreen.open(context, exam, from: s, studentId: widget.studentId),
        icon: const Icon(Icons.edit_note_rounded),
        label: Text(tr('Cevapları elle gir')),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: _busy || store.unreadImageFile(s) == null ? null : () => _retry(),
        icon: _busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.refresh_rounded),
        label: Text(tr('Yeniden oku')),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: () => startExamScan(context, exam),
        icon: const Icon(Icons.document_scanner_outlined),
        label: Text(tr('Yeniden tarayıp okut')),
      ),
      const SizedBox(height: 8),
      TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark)),
        onPressed: _delete,
        icon: const Icon(Icons.delete_outline_rounded),
        label: Text(tr('Sil')),
      ),
    ]);
    return Scaffold(
      appBar: AppBar(title: Text(tr('Okunamayan kâğıt'))),
      body: wide
          ? Row(children: [Expanded(flex: 3, child: image), SizedBox(width: 380, child: info)])
          : Column(children: [SizedBox(height: MediaQuery.sizeOf(context).height * 0.42, child: image), Expanded(child: info)]),
    );
  }
}

// ———————————————————————————— Okutulmayan öğrenci

/// Kâğıdı okutulmayan öğrencinin ayrıntısı: bilgileri, bu sınavın okunamayan
/// ve öğrencisi bulunamayan kâğıtları (köprü), elle giriş ve okutma.
Future<void> showMissingStudent(BuildContext context, Exam exam, Student s) => showSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => _MissingStudentSheet(exam: exam, student: s),
    );

class _MissingStudentSheet extends StatelessWidget {
  final Exam exam;
  final Student student;
  const _MissingStudentSheet({required this.exam, required this.student});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final group = store.classGroupOf(exam);
    final scans = [for (final e in group.isEmpty ? [exam] : group) ...store.unreadOf(e)];
    final unmatched = [
      for (final e in group.isEmpty ? [exam] : group)
        for (final sh in store.sheetsOf(e.id))
          if (sh.studentId == null) sh,
    ];
    // Numarası bu öğrenciye en yakın kâğıt en üstte.
    final ranked = [
      for (final sh in unmatched)
        (sh, store.ownersElsewhere(sh).isNotEmpty || sh.readNumber == null ? null : AppStore.numberDistance(sh.readNumber!, student.number)),
    ]..sort((a, b) => (a.$2 ?? 99).compareTo(b.$2 ?? 99));
    final has = store.sheetsOf(exam.id).any((x) => x.studentId == student.id);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    Widget row(IconData i, String k, String v) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(children: [
            Icon(i, size: 18, color: muted),
            const SizedBox(width: 10),
            SizedBox(width: 120, child: Text(k, style: TextStyle(color: muted))),
            Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w700))),
          ]),
        );
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
        child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), children: [
          Text(student.fullName, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(has ? tr('Bu öğrencinin kâğıdı okundu.') : tr('Bu öğrencinin kâğıdı okutulmadı.'),
              style: TextStyle(color: NColors.readable(has ? NColors.emerald : NColors.amber, dark: dark), fontWeight: FontWeight.w700)),
          if (!has) ...[
            const SizedBox(height: 4),
            Text(
                tr('"Okutulmadı", bu sınavda bu öğrenciye bağlanmış bir kâğıt olmadığı anlamına gelir. Ya kâğıdı hiç taranmadı ya da tarandı ama formdaki numara okunamadığı veya listedekiyle tutmadığı için aşağıdaki kâğıtlardan biri olarak bekliyor.'),
                style: t.textTheme.bodySmall),
          ],
          const SizedBox(height: 10),
          row(Icons.badge_outlined, tr('Öğrenci no'), student.number.isEmpty ? '–' : student.number),
          row(Icons.groups_outlined, tr('Sınıf / şube'), student.className.isEmpty ? '–' : student.className),
          row(Icons.description_outlined, tr('Sınav'), '${exam.name} · ${dmy(exam.date)}'),
          row(Icons.menu_book_outlined, tr('Kitapçık'),
              exam.bookletCount > 1 ? tr('Kâğıt okunmadığı için bilinmiyor ({0})', [List.generate(exam.bookletCount, Exam.bookletLetter).join(', ')]) : 'A'),
          const SizedBox(height: 14),
          if (scans.isNotEmpty) ...[
            Text(tr('Okunamayan kâğıtlar ({0})', [scans.length]),
                style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: NColors.readable(NColors.coral, dark: dark))),
            Text(tr('Öğrencinin kâğıdı bunlardan biri olabilir. Açıp bakın; cevapları elle girebilir ya da yeniden okutabilirsiniz.'),
                style: t.textTheme.bodySmall),
            const SizedBox(height: 8),
            SizedBox(
              height: 210,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: scans.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (_, i) => UnreadThumb(scan: scans[i], exam: exam, studentId: student.id),
              ),
            ),
            const SizedBox(height: 14),
          ],
          if (unmatched.isNotEmpty) ...[
            Text(tr('Öğrencisi bulunamayan kâğıtlar ({0})', [unmatched.length]),
                style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: NColors.readable(NColors.amber, dark: dark))),
            Text(
                tr('Bu kâğıtların cevapları okundu ama formdaki öğrenci numarası listedeki hiçbir numarayla tam tutmadı (öğrenci bir rakamı yanlış kodlamış ya da bir rakam silik okunmuş olabilir). Numarası bu öğrenciye en yakın olan en üstte. Formun tamamını görmek için kâğıda dokunun; form bu öğrenciye aitse "Form bu öğrenciye aittir" düğmesine basın.'),
                style: t.textTheme.bodySmall),
            const SizedBox(height: 8),
            for (final (sh, d) in ranked)
              _UnmatchedCard(
                sheet: sh,
                exam: store.examById(sh.examId) ?? exam,
                student: student,
                distance: d,
                best: d != null && d <= 1 && identical(sh, ranked.first.$1) && (ranked.length == 1 || ranked[1].$2 != d),
                onAssign: () {
                  store.assignSheet(sh, student.id);
                  Navigator.pop(context);
                  toast(context, tr('Kâğıt {0} adlı öğrenciye verildi.', [student.fullName]));
                },
              ),
            const SizedBox(height: 8),
          ],
          if (scans.isEmpty && unmatched.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                tr('Bu sınavda okunamayan ya da öğrencisi bulunamayan kâğıt yok. Öğrenci sınava girmediyse sorun yok; kâğıt atlandıysa okutun.'),
                style: t.textTheme.bodySmall,
              ),
            ),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                onPressed: () {
                  Navigator.pop(context);
                  startExamScan(context, exam);
                },
                icon: const Icon(Icons.document_scanner_outlined),
                label: Text(tr('Kâğıdı okut')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                    backgroundColor: NColors.buttonBg(dark), foregroundColor: NColors.buttonFg(dark), minimumSize: const Size.fromHeight(46)),
                onPressed: () {
                  Navigator.pop(context);
                  ManualEntryScreen.open(context, exam, studentId: student.id);
                },
                icon: const Icon(Icons.edit_note_rounded),
                label: Text(tr('Cevapları elle gir')),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _SheetThumb extends StatelessWidget {
  final Sheet sheet;
  const _SheetThumb({required this.sheet});

  @override
  Widget build(BuildContext context) {
    final f = StoreScope.of(context).sheetImageFile(sheet);
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 36,
        height: 50,
        child: f == null ? const Icon(Icons.description_outlined) : Image.memory(fileBytes(f), fit: BoxFit.cover, cacheWidth: 120),
      ),
    );
  }
}

/// Öğrencisi bulunamayan kâğıt: büyük önizleme (dokununca formun tamamı tam
/// ekran), okunan numara, bu öğrencinin numarasına ne kadar yakın olduğu.
class _UnmatchedCard extends StatelessWidget {
  final Sheet sheet;
  final Exam exam;
  final Student student;
  final int? distance;
  final bool best;
  final VoidCallback onAssign;
  const _UnmatchedCard(
      {required this.sheet, required this.exam, required this.student, required this.distance, required this.best, required this.onAssign});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final f = store.sheetImageFile(sheet);
    final read = sheet.readNumber;
    final owners = store.ownersElsewhere(sheet);
    final owner = owners.length == 1 ? owners.first : null;
    final title = read == null ? tr('Numara okunamadı') : tr('Okunan no: {0}', [read.replaceAll('?', '•')]);
    final hint = switch (distance) {
      _ when owners.length > 1 => tr('Bu numara öğrenci listesinde {0} sınıfta kayıtlı: {1}. Aynı öğrenci iki kez eklenmiş olabilir; asıl sınıfına taşıyın ve listedeki fazla kaydı silin.',
          [owners.length, owners.map((o) => '${o.className} (${o.fullName})').join(', ')]),
      _ when owner != null => tr('Bu kâğıt {0} sınıfındaki {1} adlı öğrencinin; {2} sınıfının sınavına okutulmuş',
          [owner.className, owner.fullName, exam.className.isEmpty ? '–' : exam.className]),
      null => read == null ? tr('Formda numara okunamadı') : tr('Numara bu öğrencininkiyle karşılaştırılamadı'),
      0 => tr('Okunan rakamlar bu öğrencinin numarasına uyuyor'),
      1 => tr('Bu öğrencinin numarasından yalnız 1 rakam farklı'),
      final d => tr('Bu öğrencinin numarasından {0} rakam farklı', [d]),
    };
    final hintColor = owners.isNotEmpty
        ? NColors.readable(NColors.coral, dark: dark)
        : distance != null && distance! <= 1
            ? NColors.readable(NColors.emerald, dark: dark)
            : t.colorScheme.onSurface.withValues(alpha: 0.62);
    // Kâğıdı asıl sahibinin sınıfının (aynı) sınavına taşır; o sınıf için bu
    // sınav yoksa aynı cevap anahtarıyla açılır.
    void moveToOwner(Student o) {
      final had = store.exams.where((e) => e.className == o.className && (e.id == exam.id || (exam.commonId != null && e.commonId == exam.commonId))).firstOrNull;
      if (had != null && store.sheetsOf(had.id).any((x) => x.studentId == o.id)) {
        toast(context, tr('{0} adlı öğrencinin bu sınavda zaten bir kâğıdı var. Kâğıdı Kontrol bekleyen kâğıtlardan açıp karar verin.', [o.fullName]));
        return;
      }
      final target = examForClass(store, exam, o.className);
      final live = store.sheets.where((x) => identical(x, sheet)).firstOrNull ?? sheet;
      store.assignSheet(live, o.id);
      Navigator.pop(context);
      toast(context, tr('Kâğıt {0} sınıfının "{1}" sınavına taşındı ve {2} adlı öğrenciye verildi.', [o.className, target.name, o.fullName]));
    }

    void open() => openFormImage(
          context,
          file: f,
          title: title,
          subtitle: [exam.name, if (exam.className.isNotEmpty) exam.className, if (exam.bookletCount > 1) tr('Kitapçık {0}', [Exam.bookletLetter(sheet.booklet)])].join(' · '),
          actionLabel: tr('Bu kâğıt {0} adlı öğrencinin', [student.fullName]),
          onAction: () {
            Navigator.pop(context);
            onAssign();
          },
        );
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: best
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14), side: BorderSide(color: NColors.readable(NColors.emerald, dark: dark), width: 2))
          : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 96,
                height: 134,
                color: t.colorScheme.surfaceContainerHighest,
                child: Stack(fit: StackFit.expand, children: [
                  f == null
                      ? const Icon(Icons.description_outlined, size: 36)
                      : ColoredBox(color: Colors.white, child: Image.memory(fileBytes(f), fit: BoxFit.contain, cacheWidth: 300)),
                  const Positioned(
                    right: 4,
                    bottom: 4,
                    child: CircleAvatar(radius: 13, backgroundColor: Colors.black54, child: Icon(Icons.zoom_in_rounded, size: 17, color: Colors.white)),
                  ),
                ]),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (best)
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: NColors.emerald, borderRadius: BorderRadius.circular(20)),
                    child: Text(tr('En olası'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
                  ),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                Text(
                  [
                    if (sheet.readName != null) sheet.readName!.replaceAll('?', '•'),
                    if (exam.className.isNotEmpty) exam.className,
                    if (exam.bookletCount > 1) tr('Kitapçık {0}', [Exam.bookletLetter(sheet.booklet)]),
                  ].join(' · '),
                  style: t.textTheme.bodySmall,
                ),
                const SizedBox(height: 4),
                Text(hint, style: t.textTheme.bodySmall?.copyWith(color: hintColor, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 6, children: [
                  OutlinedButton.icon(
                    onPressed: open,
                    icon: const Icon(Icons.fullscreen_rounded, size: 18),
                    label: Text(tr('Formu tam gör')),
                  ),
                  for (final o in owners)
                    FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: NColors.buttonFg(dark)),
                      onPressed: () => moveToOwner(o),
                      icon: const Icon(Icons.drive_file_move_outline, size: 18),
                      label: Text(tr('{0} sınıfına taşı', [o.className])),
                    ),
                  if (owners.isEmpty)
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: NColors.buttonFg(dark)),
                      onPressed: onAssign,
                      child: Text(tr('Form bu öğrenciye aittir')),
                    ),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

// ———————————————————————————— Elle cevap girme

/// Okunamayan kâğıdın (ya da kâğıdı hiç okutulmayan öğrencinin) cevaplarını
/// öğretmen elle girer. Cevaplar kâğıtta yazılı sırayla (öğrencinin kitapçığı) girilir.
class ManualEntryScreen extends StatefulWidget {
  final Exam exam;
  final UnreadScan? from;
  final String? studentId;
  const ManualEntryScreen({super.key, required this.exam, this.from, this.studentId});

  static Future<void> open(BuildContext context, Exam exam, {UnreadScan? from, String? studentId}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => ManualEntryScreen(exam: exam, from: from, studentId: studentId)));

  @override
  State<ManualEntryScreen> createState() => _ManualEntryScreenState();
}

class _ManualEntryScreenState extends State<ManualEntryScreen> {
  String? _student;
  /// Kitapçıklı sınavda öğretmen seçmeden boş kalır (sessizce A sayılmaz).
  late int? _booklet = widget.exam.bookletCount > 1 ? null : 0;
  late final List<Set<int>> _marks = List.generate(widget.exam.questionCount, (_) => <int>{});

  @override
  void initState() {
    super.initState();
    _student = widget.studentId;
  }

  void _save() {
    final store = StoreScope.of(context);
    final id = _student;
    if (id == null) {
      toast(context, tr('Önce öğrenciyi seçin.'));
      return;
    }
    final booklet = _booklet;
    if (booklet == null) {
      toast(context, tr('Önce kâğıtta işaretli kitapçık türünü seçin.'));
      return;
    }
    final answers = [
      for (final m in _marks) Answer(m.isEmpty ? MarkState.blank : (m.length > 1 ? MarkState.multiple : MarkState.filled), {...m}, confirmed: true),
    ];
    final had = store.sheetsOf(widget.exam.id).any((s) => s.studentId == id);
    store.addManualSheet(widget.exam, id, answers, booklet: booklet, from: widget.from);
    final st = store.studentById[id];
    toast(context, had ? tr('{0} için önceki kâğıdın yerine kaydedildi.', [st?.fullName]) : tr('{0} için cevaplar kaydedildi.', [st?.fullName]));
    Navigator.of(context).pop();
    // Okunamayan kâğıt ekranından gelindiyse o ekran da kapanır.
    if (widget.from != null && Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final exam = widget.exam;
    final group = store.classGroupOf(exam);
    final exams = group.length > 1 ? group : [exam];
    final missing = [for (final e in exams) ...store.missingStudents(e)];
    final all = [for (final e in exams) ...store.studentsOf(e.className)];
    final picked = store.studentById[_student];
    final filled = _marks.where((m) => m.isNotEmpty).length;
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final form = ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 100), children: [
      Text(tr('Öğrenci'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      DropdownButtonFormField<String>(
        initialValue: _student,
        isExpanded: true,
        decoration: InputDecoration(isDense: true, hintText: tr('Öğrenci seçin')),
        items: [
          for (final s in missing) DropdownMenuItem(value: s.id, child: Text('${s.number} · ${s.fullName} · ${s.className}', overflow: TextOverflow.ellipsis)),
          for (final s in all)
            if (!missing.contains(s))
              DropdownMenuItem(
                value: s.id,
                child: Text('${s.number} · ${s.fullName} · ${s.className} (${tr('okundu')})',
                    overflow: TextOverflow.ellipsis, style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
              ),
        ],
        onChanged: (v) => setState(() => _student = v),
      ),
      if (picked != null && !missing.contains(picked))
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(tr('Bu öğrencinin kâğıdı zaten okunmuştu; kaydedince önceki kâğıdın yerine geçer.'),
              style: TextStyle(color: NColors.readable(NColors.amber, dark: dark), fontSize: 12)),
        ),
      if (exam.bookletCount > 1) ...[
        const SizedBox(height: 14),
        Text(tr('Kitapçık türü'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, children: [
          for (var b = 0; b < exam.bookletCount; b++)
            ChoiceChip(
              label: Text(tr('{0} kitapçığı', [Exam.bookletLetter(b)])),
              selected: _booklet == b,
              showCheckmark: false,
              onSelected: (_) => setState(() => _booklet = b),
            ),
        ]),
        Text(tr('Cevapları kâğıtta yazıldığı sırayla girin; kitapçığa göre sıralama otomatik yapılır.'), style: t.textTheme.bodySmall),
      ],
      const SizedBox(height: 14),
      Row(children: [
        Expanded(child: Text(tr('Cevaplar'), style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
        Text(tr('{0} / {1} işaretli', [filled, exam.questionCount]), style: t.textTheme.bodySmall),
      ]),
      const SizedBox(height: 6),
      for (var q = 0; q < exam.questionCount; q++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(children: [
            SizedBox(width: 34, child: Text('${q + 1}', style: const TextStyle(fontWeight: FontWeight.w800, fontFeatures: tabular))),
            for (var c = 0; c < exam.choiceCount; c++)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: InkResponse(
                  radius: 22,
                  onTap: () => setState(() {
                    final m = _marks[q];
                    if (m.contains(c)) {
                      m.remove(c);
                    } else {
                      m
                        ..clear()
                        ..add(c);
                    }
                  }),
                  onLongPress: () => setState(() => _marks[q].contains(c) ? _marks[q].remove(c) : _marks[q].add(c)),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _marks[q].contains(c) ? NColors.buttonBg(dark) : null,
                      border: Border.all(color: _marks[q].contains(c) ? NColors.buttonBg(dark) : t.colorScheme.outline),
                    ),
                    child: Text(letter(c),
                        style: TextStyle(fontWeight: FontWeight.w800, color: _marks[q].contains(c) ? NColors.buttonFg(dark) : null)),
                  ),
                ),
              ),
          ]),
        ),
      const SizedBox(height: 6),
      Text(tr('Boş bırakılan soru "boş" sayılır. Çift işaret için şıkka basılı tutun.'), style: t.textTheme.bodySmall),
    ]);

    final img = widget.from == null
        ? null
        : ZoomableImageView(
            child: Center(child: Padding(padding: const EdgeInsets.all(8), child: UnreadImage(scan: widget.from!, fit: BoxFit.contain))),
          );
    return Scaffold(
      appBar: AppBar(title: Text(tr('Cevapları elle gir'))),
      body: img == null
          ? Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 620), child: form))
          : wide
              ? Row(children: [Expanded(child: img), SizedBox(width: 460, child: form)])
              : Column(children: [SizedBox(height: MediaQuery.sizeOf(context).height * 0.34, child: img), Expanded(child: form)]),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: NColors.buttonBg(dark),
        foregroundColor: NColors.buttonFg(dark),
        onPressed: _save,
        icon: const Icon(Icons.check_rounded),
        label: Text(tr('Kaydet')),
      ),
    );
  }
}

// ———————————————————————————— Kontrol ekranında kâğıt önizlemesi

/// Kontrol bekleyen sorunun kâğıttaki satırı: kâğıt görüntüsünden o soru
/// büyütülerek gösterilir, soru çerçevelenir. Dokununca kâğıdın tamamı açılır.
class SheetQuestionPreview extends StatelessWidget {
  final Exam exam;
  final Sheet sheet;

  /// A sırasındaki soru (cevap listesindeki sıra).
  final int question;
  const SheetQuestionPreview({super.key, required this.exam, required this.sheet, required this.question});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final f = store.sheetImageFile(sheet);
    if (f == null) return const SizedBox.shrink();
    final t = Theme.of(context);
    // Şablon ve çocuk formunda kâğıdın tamamı gösterilir.
    final plain = exam.templateId != null || exam.kidForm;
    Rect? crop;
    Rect? box;
    if (!plain) {
      final l = layoutFor(exam, mini: sheet.mini, classic: sheet.classicForm);
      final row = exam.printedIndex(sheet.booklet, question);
      final a = l.answerBubble(row, 0), b = l.answerBubble(row, exam.choiceCount - 1);
      final r = l.bubbleR;
      const pw = FormLayout.pageWidth, ph = FormLayout.pageHeight;
      box = Rect.fromLTRB((a.x - r * 4.2) / pw, (a.y - r * 1.7) / ph, (b.x + r * 1.7) / pw, (b.y + r * 1.7) / ph);
      final cx = box.center.dx, cy = box.center.dy;
      const cw = 0.42;
      final ch = cw * 0.42 * pw / ph;
      crop = Rect.fromCenter(center: Offset(cx.clamp(cw / 2, 1 - cw / 2), cy.clamp(ch / 2, 1 - ch / 2)), width: cw, height: ch);
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: Text(tr('Kâğıdın tamamı'))),
            body: ZoomableImageView(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AspectRatio(
                    aspectRatio: FormLayout.pageWidth / FormLayout.pageHeight,
                    child: Stack(fit: StackFit.expand, children: [
                      Image.memory(fileBytes(f), fit: plain ? BoxFit.contain : BoxFit.fill),
                      if (box != null) CustomPaint(painter: _BoxPainter(box)),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        )),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (crop == null)
            SizedBox(height: 260, child: Image.memory(fileBytes(f), fit: BoxFit.contain))
          else
            LayoutBuilder(builder: (context, c) {
              final w = c.maxWidth;
              final h = w * crop!.height * FormLayout.pageHeight / (crop.width * FormLayout.pageWidth);
              final fullW = w / crop.width, fullH = h / crop.height;
              return SizedBox(
                width: w,
                height: h,
                child: ClipRect(
                  child: OverflowBox(
                    minWidth: fullW,
                    maxWidth: fullW,
                    minHeight: fullH,
                    maxHeight: fullH,
                    alignment: Alignment(
                      crop.width >= 1 ? 0 : -1 + 2 * crop.left / (1 - crop.width),
                      crop.height >= 1 ? 0 : -1 + 2 * crop.top / (1 - crop.height),
                    ),
                    child: Stack(fit: StackFit.expand, children: [
                      Image.memory(fileBytes(f), fit: BoxFit.fill),
                      CustomPaint(painter: _BoxPainter(box!)),
                    ]),
                  ),
                ),
              );
            }),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
            child: Row(children: [
              Icon(Icons.zoom_in_rounded, size: 18, color: t.colorScheme.onSurfaceVariant),
              const SizedBox(width: 6),
              Expanded(child: Text(tr('Kâğıttaki görüntü. Kâğıdın tamamı için dokunun.'), style: t.textTheme.bodySmall)),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _BoxPainter extends CustomPainter {
  final Rect box;
  _BoxPainter(this.box);

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTRB(box.left * size.width, box.top * size.height, box.right * size.width, box.bottom * size.height);
    canvas.drawRRect(
      RRect.fromRectAndRadius(r, Radius.circular(r.height * 0.3)),
      Paint()
        ..color = NColors.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = (size.width / 200).clamp(1.5, 4.0),
    );
  }

  @override
  bool shouldRepaint(_BoxPainter old) => old.box != box;
}

// ———————————————————————————— Kontrol bekleyen kâğıtlar

/// Kâğıdın neden kontrol beklediği (kısa, madde madde).
List<String> reviewReasons(Sheet s) {
  final marks = s.answers.where((a) => a.needsReview).length;
  return [
    if (s.studentId == null && s.unplaced) tr('Sınıfı bulunamadı'),
    if (s.studentId == null && !s.unplaced) tr('Öğrenci tespit edilemedi'),
    if (s.bookletIssue != null) tr('Kitapçık türü belirsiz'),
    if (marks > 0) tr('{0} soruda belirsiz işaret', [marks]),
  ];
}

/// Kâğıdın sahibi (bulunamadıysa okunan numara/ad).
String reviewTitle(AppStore store, Sheet s) {
  final st = s.studentId == null ? null : store.studentById[s.studentId];
  if (st != null) return '${st.number} · ${st.fullName}';
  final read = [s.readNumber, s.readName].where((x) => x != null && x.trim().isNotEmpty).join(' · ');
  return read.isEmpty ? tr('Kimliği okunamayan kâğıt') : read;
}

/// Kontrol ekranını bu kâğıttan başlatır.
Future<void> openReviewOf(BuildContext context, Exam exam, Sheet sheet) => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text('${exam.className} · ${exam.name}')),
        body: SafeArea(top: false, child: ReviewList(exam: exam, first: sheet)),
      ),
    ));

/// Yatay görünümde kontrol bekleyen kâğıt kartı.
class ReviewThumb extends StatelessWidget {
  final Sheet sheet;
  final Exam exam;
  const ReviewThumb({super.key, required this.sheet, required this.exam});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final f = store.sheetImageFile(sheet);
    final amber = NColors.readable(NColors.amber, dark: t.brightness == Brightness.dark);
    return SizedBox(
      width: 150,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openReviewOf(context, exam, sheet),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SizedBox(
              height: 140,
              child: Stack(fit: StackFit.expand, children: [
                f == null
                    ? ColoredBox(color: t.colorScheme.surfaceContainerHighest, child: const Icon(Icons.description_outlined, size: 40))
                    : _FullFormTap(
                        onTap: () => openReviewForm(context, exam, sheet),
                        child: Image.memory(fileBytes(f), fit: BoxFit.cover, cacheWidth: 300),
                      ),
                const Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(radius: 12, backgroundColor: NColors.amber, child: Icon(Icons.priority_high_rounded, size: 16, color: Colors.white)),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(reviewTitle(store, sheet),
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                Text(reviewReasons(sheet).join(' · '),
                    maxLines: 2, overflow: TextOverflow.ellipsis, style: t.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: amber)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Dikey görünümde kontrol bekleyen kâğıt satırı.
class ReviewTile extends StatelessWidget {
  final Sheet sheet;
  final Exam exam;
  const ReviewTile({super.key, required this.sheet, required this.exam});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: _FullFormTap(onTap: () => openReviewForm(context, exam, sheet), small: true, child: _SheetThumb(sheet: sheet)),
      title: Text(reviewTitle(store, sheet), maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(reviewReasons(sheet).join(' · '), maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => openReviewOf(context, exam, sheet),
    );
  }
}
