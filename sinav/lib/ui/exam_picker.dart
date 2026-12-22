import 'package:material_ui/material_ui.dart';

import '../core/sinav_mevzuat.dart';
import 'sinav_bilgi_screen.dart';
import '../core/content.dart';
import '../core/models.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Sınav seçimi, sınav tarihi ve hedef ayarları.
class ExamPicker {
  ExamPicker._();

  /// [focus]: açılınca gösterilecek bölüm ('ulusal', 'uluslararasi', 'diger')
  /// ya da grup ([ExamGroup.key]).
  static Future<void> open(BuildContext context, {String? focus}) => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.c.bg,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        constraints: const BoxConstraints(maxWidth: 920),
        builder: (_) => _PickerSheet(focus: focus),
      );

  static Future<void> pickDate(BuildContext context, String examId) async {
    final p = ProgressScope.read(context);
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: p.examDate(examId),
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 3, 12, 31),
      helpText: tr('{0} tarihi', [Content.exam(examId).name]),
      cancelText: tr('Vazgeç'),
      confirmText: tr('Kaydet'),
    );
    if (d != null) p.setExamDate(examId, d);
  }

  static Future<void> pickTarget(BuildContext context, String examId) async {
    final p = ProgressScope.read(context);
    var v = (p.targets[examId] ?? 70).toDouble();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) {
          final c = ctx.c;
          return AlertDialog(
            backgroundColor: c.card,
            title: Text(tr('Hedef başarı'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
            content: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('%${v.round()}', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: c.em)),
              Slider(value: v, min: 10, max: 100, divisions: 18, activeColor: c.btn, onChanged: (x) => set(() => v = x)),
              Text(tr('Denemelerdeki net yüzden ne kadarı olsun? Uygulama her denemede hedefe ne kadar yaklaştığını gösterir.'),
                  textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kaydet'))),
            ],
          );
        },
      ),
    );
    if (ok == true) p.setTarget(examId, v.round());
  }
}

class _PickerSheet extends StatefulWidget {
  final String? focus;
  const _PickerSheet({this.focus});

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  final _keys = <String, GlobalKey>{};
  GlobalKey _key(String k) => _keys.putIfAbsent(k, () => GlobalKey());

  @override
  void initState() {
    super.initState();
    final f = widget.focus;
    if (f != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _keys[f]?.currentContext;
        if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final sections = Content.sectionsFor(L10n.code);
    Widget tile(Exam e) => SCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          color: e.id == p.activeExam ? c.accSoft : null,
          onTap: () {
            p.setActiveExam(e.id);
            Navigator.pop(context);
          },
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  Text(e.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  if (e.id == p.activeExam) Pill(tr('Ana sınav'), bg: c.btn, fg: Colors.white),
                ]),
                const SizedBox(height: 2),
                Text(examLine(e), style: TextStyle(fontSize: 12.5, color: c.sub)),
                if (!e.hasContent) ...[const SizedBox(height: 6), Pill(tr('İçerik yakında'), bg: c.line, fg: c.sub)],
              ]),
            ),
            if (sinavMevzuati(e.id) != null)
              IconButton(
                tooltip: tr('Sınav bilgi kartı'),
                onPressed: () => SinavBilgiScreen.open(context, e.id),
                icon: Icon(Icons.info_outline_rounded, color: c.accInk),
              ),
            if (p.exams.contains(e.id))
              IconButton(
                tooltip: tr('Takvim'),
                onPressed: () => ExamPicker.pickDate(context, e.id),
                icon: Icon(Icons.edit_calendar_outlined, color: c.sub),
              ),
            Checkbox(
              value: p.exams.contains(e.id),
              activeColor: c.btn,
              checkColor: Colors.white,
              onChanged: (_) {
                if (!p.toggleExam(e.id)) _lastExam(context, e.name);
              },
            ),
          ]),
        );
    Widget grid(ExamGroup g) => TileGrid(phone: 1, wide: 2, gap: 8, minTile: 280, children: [for (final e in g.exams) tile(e)]);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .85,
      maxChildSize: .95,
      builder: (context, ctrl) => SingleChildScrollView(
        controller: ctrl,
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 30),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: c.line, borderRadius: BorderRadius.circular(4)))),
          const SizedBox(height: 16),
          Text(tr('Sınavlarım'), style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: c.ink)),
          const SizedBox(height: 4),
          Text(tr('Kutucukla sınav ekle ya da çıkar. Karta dokunduğun sınav ana sınavın olur ve ana ekranda öne gelir. En az bir sınav seçili kalmalı.'), style: TextStyle(color: c.sub)),
          const SizedBox(height: 12),
          // Bölümler arası hızlı geçiş.
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final s in sections)
              if (s.groups.isNotEmpty)
                ActionChip(
                  avatar: Icon(sectionIcon(s.key), size: 18, color: c.accInk),
                  label: Text(tr(s.title)),
                  labelStyle: TextStyle(fontWeight: FontWeight.w700, color: c.accInk),
                  backgroundColor: c.accSoft,
                  side: BorderSide.none,
                  onPressed: () {
                    final ctx = _keys[s.key]?.currentContext;
                    if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
                  },
                ),
          ]),
          for (final s in sections)
            if (s.groups.isNotEmpty) ...[
              SectionHeader(key: _key(s.key), section: s),
              if (s.key == 'diger')
                for (final g in s.groups)
                  Padding(
                    key: _key(g.key),
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SCard(
                      padding: EdgeInsets.zero,
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          initiallyExpanded: widget.focus == g.key || g.exams.any((e) => p.exams.contains(e.id)),
                          shape: const Border(),
                          collapsedShape: const Border(),
                          iconColor: c.ink,
                          collapsedIconColor: c.sub,
                          title: Text(groupTitle(g, inOthers: true), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                          subtitle: Text(g.exams.map((e) => e.name).take(4).join(' · '), style: TextStyle(fontSize: 12.5, color: c.sub)),
                          childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                          children: [grid(g)],
                        ),
                      ),
                    ),
                  )
              else
                for (final g in s.groups) ...[
                  SectionTitle(key: _key(g.key), groupTitle(g)),
                  grid(g),
                ],
            ],
        ]),
      ),
    );
  }
}

/// Sınav kartındaki alt satır: açıklama, soru bankası, deneme uzunluğu, süre.
/// "50 soru" tek bir denemenin uzunluğudur; havuzun kendisi ayrıca gösterilir.
String examLine(Exam e) {
  final bank = Content.questionCount(e.id);
  final mock = tr('deneme: {0} soru · {1} dk', [e.questionCount, e.minutes]);
  if (bank == 0) return '${tr(e.detail)} · $mock';
  return '${tr(e.detail)} · ${tr('{0} soruluk banka', [fmtInt(bank)])} · $mock';
}

IconData sectionIcon(String key) => switch (key) {
      'ulusal' => Icons.flag_rounded,
      'uluslararasi' => Icons.public_rounded,
      _ => Icons.travel_explore_rounded,
    };

/// Grup başlığı: Türkiye grupları "Kamu", ülkeler bayrakla "🇩🇪 Almanya".
/// Diğer ülkeler bölümünde Türkiye grupları "🇹🇷 Türkiye · Kamu" olur.
String groupTitle(ExamGroup g, {bool inOthers = false}) {
  final r = g.region;
  if (r == null) return tr(g.title);
  final flag = Content.regionFlags[r] ?? '';
  if (r == 'tr') return inOthers ? '$flag ${tr('Türkiye')} · ${tr(g.title)}' : tr(g.title);
  return '$flag ${tr(g.title)}';
}

/// Bölüm başlığı (Ulusal sınavlar, Uluslararası sınavlar...).
class SectionHeader extends StatelessWidget {
  final ExamSection section;
  const SectionHeader({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final lang = L10n.code;
    final sub = switch (section.key) {
      'ulusal' => (Content.regionsOfLang[lang] ?? const <String>[]).map((r) => '${Content.regionFlags[r] ?? ''} ${tr(Content.regionNames[r] ?? r)}').join('  '),
      'uluslararasi' => tr('Seçtiğin dille ilgili sınavlar en başta'),
      _ => tr('Ülkeye dokun, sınavları aç'),
    };
    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Icon(sectionIcon(section.key), color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr(section.title), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Colors.white)),
              if (sub.isNotEmpty) Text(sub, style: TextStyle(fontSize: 12.5, color: Colors.white.withValues(alpha: .9))),
            ]),
          ),
          Text('${section.groups.fold<int>(0, (n, g) => n + g.exams.length)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
        ]),
      ),
    );
  }
}

/// Son kalan sınav kaldırılmak istenince ne yapılacağını açıkça söyler.
void _lastExam(BuildContext context, String name) {
  final c = context.c;
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: c.card,
      title: Text(tr('En az bir sınav gerekli'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
      content: Text(tr('{0} şu an tek sınavın, bu yüzden kaldırılamıyor. Önce listeden başka bir sınavın kutucuğunu işaretle, sonra bunun işaretini kaldırabilirsin.', [name]),
          style: TextStyle(color: c.sub)),
      actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Tamam')))],
    ),
  );
}
