import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'camera_scan_screen.dart' show scanRoute;
import 'theme.dart';
import 'widgets.dart';
import 'sheet.dart';

/// Tüm sınıfların formlarını tek oturumda karışık okutma.
///
/// Bir sınav birden çok sınıfa (ortak sınav, ör. Fizik 9-A … 9-I) verildiyse
/// "Okut" tuşu önce nasıl okutulacağını sorar: tüm sınıflar toplu, seçilen
/// sınıflar ya da yalnız açık sınıf (eskisi gibi). Ayarlar > Okuma'dan bu
/// soru kapatılıp hep aynı yol seçilebilir.
Future<void> startExamScan(BuildContext context, Exam exam, {bool fromExam = false}) async {
  final store = StoreScope.of(context);
  final group = store.classGroupOf(exam);
  if (group.length < 2) {
    await Navigator.of(context).push(scanRoute(exam.id, fromExam: fromExam));
    return;
  }
  List<Exam>? pick;
  switch (store.bulkScanMode) {
    case 'all':
      pick = group;
    case 'single':
      pick = [exam];
    default:
      pick = await showScanModeSheet(context, exam);
  }
  if (pick == null || pick.isEmpty || !context.mounted) return;
  final start = pick.any((e) => e.id == exam.id) ? exam : pick.first;
  await Navigator.of(context).push(scanRoute(
    start.id,
    fromExam: fromExam && start.id == exam.id,
    classIds: pick.length > 1 ? [for (final e in pick) e.id] : null,
    trustCode: store.bulkTrustCode,
  ));
}

/// Okutma biçimi penceresi. Dönen: okutulacak sınıfların sınavları
/// (tek eleman = sınıf sınıf okuma); vazgeçilirse null.
Future<List<Exam>?> showScanModeSheet(BuildContext context, Exam exam) {
  return showSheet<List<Exam>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ScanModeSheet(exam: exam),
  );
}

class _ScanModeSheet extends StatefulWidget {
  final Exam exam;
  const _ScanModeSheet({required this.exam});

  @override
  State<_ScanModeSheet> createState() => _ScanModeSheetState();
}

class _ScanModeSheetState extends State<_ScanModeSheet> {
  bool _remember = false;
  bool _choosing = false;
  late Set<String> _picked;

  @override
  void initState() {
    super.initState();
    _picked = {};
  }

  void _done(List<Exam> list, String mode) {
    final store = StoreScope.of(context);
    if (_remember && mode != 'some') store.setBulkScanMode(mode);
    Navigator.pop(context, list);
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final group = store.classGroupOf(widget.exam);
    if (_picked.isEmpty && !_choosing) _picked = {for (final e in group) e.id};
    final total = group.fold<int>(0, (n, e) => n + store.studentsOf(e.className).length);
    final read = group.fold<int>(0, (n, e) => n + store.sheetsOf(e.id).length);
    final muted = t.colorScheme.onSurfaceVariant;
    final wide = MediaQuery.sizeOf(context).width >= 720;

    final hero = _ModeCard(
      key: const Key('toplu_tum'),
      gradient: dark ? nightEmeraldGradient : emeraldGradient,
      icon: Icons.dynamic_feed_rounded,
      badge: tr('Önerilen'),
      title: tr('Tüm sınıfları toplu okut'),
      subtitle: tr('{0} sınıfın kâğıtları karışık sırayla okutulur. Her kâğıt formdaki öğrenci numarası, sınıf/şube, kimlik no ya da ad soyaddan doğru sınıfa kendiliğinden yerleşir.',
          [group.length]),
      footer: Wrap(spacing: 6, runSpacing: 6, children: [
        for (final e in group)
          _ClassChip(e.className, '${store.sheetsOf(e.id).where((s) => s.studentId != null).length}/${store.studentsOf(e.className).length}', onGreen: true),
      ]),
      onTap: () => _done(group, 'all'),
    );
    final some = _ModeCard(
      key: const Key('toplu_sec'),
      icon: Icons.checklist_rounded,
      accent: const Color(0xFF6C7FD8),
      title: tr('Sınıfları seçerek okut'),
      subtitle: tr('Yalnız seçtiğiniz sınıfların kâğıtları birlikte okutulur.'),
      footer: !_choosing
          ? null
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final e in group)
                  FilterChip(
                    label: Text(e.className),
                    selected: _picked.contains(e.id),
                    onSelected: (v) => setState(() => v ? _picked.add(e.id) : _picked.remove(e.id)),
                  ),
              ]),
              const SizedBox(height: 8),
              Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, runSpacing: 6, children: [
                TextButton(
                  onPressed: () => setState(() => _picked.length == group.length
                      ? _picked.clear()
                      : _picked.addAll(group.map((e) => e.id))),
                  child: Text(_picked.length == group.length ? tr('Hiçbirini seçme') : tr('Tümünü seç')),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: NColors.buttonBg(dark),
                    foregroundColor: NColors.buttonFg(dark),
                  ),
                  onPressed: _picked.isEmpty
                      ? null
                      : () => _done([for (final e in group) if (_picked.contains(e.id)) e], 'some'),
                  icon: const Icon(Icons.document_scanner_outlined),
                  label: Text(tr('Seçilenleri okut ({0})', [_picked.length])),
                ),
              ]),
            ]),
      onTap: () => setState(() => _choosing = !_choosing),
    );
    final single = _ModeCard(
      key: const Key('toplu_tek'),
      icon: Icons.class_outlined,
      accent: NColors.amber,
      title: tr('Yalnız {0} sınıfını okut', [widget.exam.className]),
      subtitle: tr('Sınıf sınıf okuma: yalnız bu sınıfın kâğıtları okutulur.'),
      onTap: () => _done([widget.exam], 'single'),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Nasıl okutmak istersiniz?'),
                  style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.3)),
              const SizedBox(height: 4),
              Text(
                tr('{0} · {1} sınıf · {2} öğrenci · {3} kâğıt okundu', [widget.exam.name, group.length, total, read]),
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 16),
              hero,
              const SizedBox(height: 12),
              if (wide)
                IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(child: some),
                    const SizedBox(width: 12),
                    Expanded(child: single),
                  ]),
                )
              else ...[
                some,
                const SizedBox(height: 12),
                single,
              ],
              const SizedBox(height: 12),
              _OptionsCard(
                remember: _remember,
                onRemember: (v) => setState(() => _remember = v),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Toplu okuma seçenekleri: sınav kodu sınıfı belirlesin mi, seçim hatırlansın mı.
class _OptionsCard extends StatelessWidget {
  final bool remember;
  final ValueChanged<bool> onRemember;
  const _OptionsCard({required this.remember, required this.onRemember});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        SwitchListTile(
          secondary: const IconBadge(Icons.qr_code_2_rounded, color: Color(0xFF6C7FD8)),
          value: store.bulkTrustCode,
          onChanged: store.setBulkTrustCode,
          title: Text(tr('Formlar her sınıf için ayrı yazdırıldı'), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(tr('Açıksa formun köşesindeki sınav kodu sınıfı belirler (aynı numara birden çok sınıfta olsa da). Tek formu fotokopiyle çoğalttıysanız kapalı bırakın.')),
        ),
        const Divider(height: 1),
        SwitchListTile(
          secondary: const IconBadge(Icons.bookmark_added_outlined),
          value: remember,
          onChanged: onRemember,
          title: Text(tr('Seçimimi hatırla, bir daha sorma'), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(tr('Ayarlar > Okuma bölümünden istediğiniz zaman değiştirebilirsiniz.')),
        ),
      ]),
    );
  }
}

/// Okutma biçimi kartı: büyük köşeler, simge, başlık, açıklama, yuvarlak ok.
/// [gradient] verilirse kart renkli zeminde beyaz yazıyla öne çıkar.
class _ModeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? badge;
  final Widget? footer;
  final Gradient? gradient;
  final Color accent;
  final VoidCallback onTap;
  const _ModeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge,
    this.footer,
    this.gradient,
    this.accent = NColors.emerald,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final filled = gradient != null;
    final fg = filled ? Colors.white : t.colorScheme.onSurface;
    final sub = filled ? Colors.white.withValues(alpha: 0.9) : t.colorScheme.onSurfaceVariant;
    final iconColor = NColors.readable(accent, dark: dark);
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          color: filled ? null : t.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: filled ? null : Border.all(color: t.colorScheme.outlineVariant),
          boxShadow: filled
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.25 : 0.06),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: filled ? Colors.white.withValues(alpha: 0.18) : accent.withValues(alpha: dark ? 0.22 : 0.14),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(icon, color: filled ? Colors.white : iconColor, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    if (badge != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(badge!,
                            style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
                      ),
                    Text(title, style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 17, height: 1.2)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: TextStyle(color: sub, height: 1.4)),
                  ]),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled ? Colors.white.withValues(alpha: 0.22) : accent.withValues(alpha: dark ? 0.22 : 0.12),
                  ),
                  child: Icon(Icons.arrow_forward_rounded, size: 18, color: filled ? Colors.white : iconColor),
                ),
              ]),
              if (footer != null) ...[const SizedBox(height: 14), footer!],
            ]),
          ),
        ),
      ),
    );
  }
}

/// Sınıf adı ve okunan/toplam rozeti.
class _ClassChip extends StatelessWidget {
  final String name;
  final String count;
  final bool onGreen;
  const _ClassChip(this.name, this.count, {this.onGreen = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: onGreen ? Colors.white.withValues(alpha: 0.18) : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Text.rich(
          TextSpan(children: [
            TextSpan(text: name, style: const TextStyle(fontWeight: FontWeight.w800)),
            TextSpan(text: '  $count', style: const TextStyle(fontFeatures: tabular)),
          ]),
          style: TextStyle(color: onGreen ? Colors.white : null, fontSize: 12.5),
        ),
      );
}

/// Toplu okuma ekranlarında sınıf rozeti: zümrüt zemin, beyaz yazı.
class ClassBadge extends StatelessWidget {
  final String name;
  final bool unknown;
  const ClassBadge(this.name, {super.key, this.unknown = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(
          color: unknown ? NColors.coral : NColors.deepEmerald,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Text(name,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800, fontFeatures: tabular)),
      );
}

/// Toplu okumada sınıf sınıf ilerleme: her sınıf için küçük kart (okunan /
/// öğrenci, ilerleme çubuğu); sınıfı bulunamayan kâğıt varsa kırmızı kart.
/// Koyu okuma ekranı zemini için tasarlandı (yazılar beyaz).
class ClassProgressStrip extends StatelessWidget {
  final List<Exam> exams;
  final String? selected;
  final ValueChanged<String?>? onSelect;
  /// Kartları yan yana kaydırmak yerine alt alta sar (pencere içinde).
  final bool wrap;
  const ClassProgressStrip({super.key, required this.exams, this.selected, this.onSelect, this.wrap = false});

  /// Seçim değeri: sınıfı bulunamayanlar.
  static const unplacedKey = '__unplaced__';

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final unplaced = store.unplacedIn(exams).length;
    final cards = <Widget>[
      for (final e in exams)
        _ProgressCard(
          key: Key('sinif_${e.className}'),
          name: e.className,
          read: store.sheetsOf(e.id).where((s) => s.studentId != null).length,
          total: store.studentsOf(e.className).length,
          selected: selected == e.id,
          onTap: onSelect == null ? null : () => onSelect!(selected == e.id ? null : e.id),
        ),
      if (unplaced > 0)
        _ProgressCard(
          key: const Key('sinif_bulunamayan'),
          name: tr('Sınıfı bulunamadı'),
          read: unplaced,
          total: 0,
          warn: true,
          selected: selected == unplacedKey,
          onTap: onSelect == null ? null : () => onSelect!(selected == unplacedKey ? null : unplacedKey),
        ),
    ];
    if (wrap) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Align(alignment: AlignmentDirectional.centerStart, child: Wrap(spacing: 8, runSpacing: 8, children: cards)),
      );
    }
    return SizedBox(
      height: 78,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cards.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => cards[i],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final String name;
  final int read, total;
  final bool warn, selected;
  final VoidCallback? onTap;
  const _ProgressCard({
    super.key,
    required this.name,
    required this.read,
    required this.total,
    this.warn = false,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final complete = !warn && total > 0 && read >= total;
    final bg = warn
        ? NColors.coral.withValues(alpha: 0.22)
        : complete
            ? NColors.deepEmerald
            : NColors.darkSurface;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          width: warn ? 176 : 112,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? Colors.white : (warn ? NColors.coral : Colors.white.withValues(alpha: 0.08)),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Row(children: [
              if (warn) const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.help_outline_rounded, size: 15, color: Colors.white)),
              if (complete) const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.check_circle_rounded, size: 15, color: Colors.white)),
              Expanded(
                child: Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13.5)),
              ),
            ]),
            const SizedBox(height: 2),
            Text(warn ? tr('{0} kâğıt', [read]) : (total > 0 ? '$read / $total' : '$read'),
                style: const TextStyle(color: Colors.white, fontFeatures: tabular, fontSize: 12.5)),
            if (!warn && total > 0) ...[
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (read / total).clamp(0, 1).toDouble(),
                  minHeight: 5,
                  color: complete ? Colors.white : NColors.emerald,
                  backgroundColor: Colors.white.withValues(alpha: 0.14),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}

/// Sınıfı bulunamayan kâğıdın nedeni (toplu okuma).
String unplacedReason(AppStore store, Sheet s, List<Exam> group) {
  final read = s.readNumber;
  final classes = store.classesWithNumber(group, read);
  if (classes.length > 1) {
    final n = int.tryParse(read ?? '');
    final who = [
      for (final e in group)
        for (final st in store.studentsOf(e.className))
          if (int.tryParse(st.number) == n) '${e.className} (${st.fullName})',
    ];
    return tr('{0} numarası öğrenci listesinde {1} sınıfta kayıtlı: {2}. Aynı öğrenci iki kez eklenmiş olabilir; öğrencinin asıl sınıfını seçin ve listedeki fazla kaydı silin.',
        [read, who.length, who.join(', ')]);
  }
  if (read == null) return tr('Öğrenci numarası alanı boş ya da okunamadı');
  if (read.contains('?')) return tr('Öğrenci numarasının bazı haneleri okunamadı: {0}', [read.replaceAll('?', '•')]);
  if (classes.length == 1) {
    return tr('{0} numarası {1} listesinde var ama kâğıt yerleştirilemedi; sınıfı seçin', [read, classes.first]);
  }
  return tr('{0} numarası hiçbir sınıf listesinde yok', [read]);
}

/// Sınıfı bulunamayan (ya da öğrencisi bulunamayan) kâğıdı başka bir sınıfın
/// öğrencisine verir: sınıf seçilir, kâğıdı gelmemiş öğrencilerden biri seçilir.
Future<void> showPlaceSheet(BuildContext context, Sheet sheet, List<Exam> group) => showSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PlaceSheet(sheet: sheet, group: group),
    );

class _PlaceSheet extends StatefulWidget {
  final Sheet sheet;
  final List<Exam> group;
  const _PlaceSheet({required this.sheet, required this.group});

  @override
  State<_PlaceSheet> createState() => _PlaceSheetState();
}

class _PlaceSheetState extends State<_PlaceSheet> {
  String? _examId;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final sheet = widget.sheet;
    final read = sheet.readNumber;
    // Öneriler: her sınıfta okunan numaraya/ada en yakın, kâğıdı gelmemiş öğrenciler.
    final all = <(Exam, Student, int)>[
      for (final e in widget.group)
        for (final (i, s) in store.suggestStudents(sheet.copyWith(examId: e.id), limit: 3).indexed)
          (e, s, read == null ? i : (AppStore.numberDistance(read, s.number) ?? 9)),
    ]..sort((a, b) => a.$3.compareTo(b.$3));
    // En yakın uyanlar: tam uyan varsa yalnız onlar, yoksa en yakın birkaç öğrenci.
    final best = all.isEmpty ? 0 : all.first.$3;
    final suggested = [for (final x in all) if (x.$3 == best || (best > 0 && x.$3 <= best + 1)) (x.$1, x.$2)].take(5).toList();
    final hinted = store.classesWithNumber(widget.group, read);
    _examId ??= widget.group
            .where((e) => hinted.contains(e.className))
            .firstOrNull
            ?.id ??
        (suggested.isEmpty ? widget.group.first.id : suggested.first.$1.id);
    final exam = widget.group.firstWhere((e) => e.id == _examId, orElse: () => widget.group.first);
    final taken = store.sheetsOf(exam.id).map((s) => s.studentId).toSet();
    final q = AppStore.normalizeName(_query);
    final list = [
      for (final s in store.studentsOf(exam.className))
        if (!taken.contains(s.id) &&
            (q.isEmpty || AppStore.normalizeName(s.fullName).contains(q) || s.number.contains(_query.trim())))
          s
    ];
    void give(Student s) {
      final cur = store.sheets.where((x) => identical(x, sheet)).firstOrNull ??
          store.sheets.where((x) => identical(x.answers, sheet.answers)).firstOrNull;
      if (cur != null) store.assignSheet(cur, s.id);
      Navigator.pop(context);
      toast(context, tr('Kâğıt {0} sınıfına, {1} adına kaydedildi.', [s.className, s.fullName]));
    }

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                child: Text(tr('Kâğıt kimin?'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Text(
                  [
                    read == null ? tr('Bu kâğıttaki öğrenci numarası okunamadı.') : tr('Kâğıtta okunan numara: {0}', [read.replaceAll('?', '•')]),
                    if (sheet.readName != null) tr('Kâğıtta okunan ad: {0}', [sheet.readName!.replaceAll('?', '•')]),
                  ].join('\n'),
                  style: TextStyle(color: t.colorScheme.onSurfaceVariant),
                ),
              ),
              Expanded(
                child: ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
                  if (suggested.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 4, 4, 6),
                      child: Text(tr('Önerilen'),
                          style: t.textTheme.labelLarge?.copyWith(
                              color: NColors.readable(NColors.emerald, dark: t.brightness == Brightness.dark),
                              fontWeight: FontWeight.w800)),
                    ),
                    for (final (e, s) in suggested)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const Icon(Icons.auto_fix_high_rounded, color: NColors.emerald),
                          title: Text(s.fullName, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text('${e.className} · ${s.number}'),
                          trailing: ClassBadge(e.className),
                          onTap: () => give(s),
                        ),
                      ),
                    const SizedBox(height: 8),
                  ],
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
                    child: Text(tr('Sınıf seçin'), style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final e in widget.group)
                      ChoiceChip(
                        label: Text(e.className),
                        selected: e.id == exam.id,
                        onSelected: (_) => setState(() => _examId = e.id),
                      ),
                  ]),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      isDense: true,
                      prefixIcon: const Icon(Icons.search_rounded),
                      hintText: tr('Ad ya da numara ara…'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final s in list)
                    Card(
                      margin: const EdgeInsets.only(bottom: 6),
                      child: ListTile(
                        title: Text(s.fullName),
                        subtitle: Text(s.number),
                        onTap: () => give(s),
                      ),
                    ),
                  if (list.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(tr('Bu sınıfta kâğıdı okunmamış öğrenci kalmadı.'),
                          textAlign: TextAlign.center, style: TextStyle(color: t.colorScheme.onSurfaceVariant)),
                    ),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Telefonda kamera okurken sınıf sınıf ilerleme ve sınıfı bulunamayan
/// kâğıtlar penceresi.
Future<void> showBulkProgressSheet(BuildContext context, List<Exam> group) => showSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: NColors.darkBg,
      builder: (ctx) {
        final store = StoreScope.of(ctx);
        final lost = store.unplacedIn(group);
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Sınıf sınıf okunan kâğıtlar'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
              const SizedBox(height: 12),
              ClassProgressStrip(exams: group, wrap: true),
              if (lost.isNotEmpty) ...[
                const SizedBox(height: 18),
                Text(tr('Sınıfı bulunamayan kâğıtlar'),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 8),
                for (final s in lost)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: NColors.coral,
                        child: Icon(Icons.close_rounded, color: Colors.white),
                      ),
                      title: Text(unplacedReason(store, s, group), style: const TextStyle(fontWeight: FontWeight.w700)),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () async {
                        Navigator.pop(ctx);
                        await showPlaceSheet(context, s, group);
                      },
                    ),
                  ),
              ],
            ]),
          ),
        );
      },
    );
