import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Sınav seçimi, sınav tarihi ve hedef ayarları.
class ExamPicker {
  ExamPicker._();

  static Future<void> open(BuildContext context) => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.c.bg,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        builder: (_) => const _PickerSheet(),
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

class _PickerSheet extends StatelessWidget {
  const _PickerSheet();

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .85,
      maxChildSize: .95,
      builder: (context, ctrl) => ListView(
        controller: ctrl,
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 30),
        children: [
          Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: c.line, borderRadius: BorderRadius.circular(4)))),
          const SizedBox(height: 16),
          Text(tr('Sınavlarım'), style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: c.ink)),
          const SizedBox(height: 4),
          Text(tr('Birden çok sınav seçebilirsin. Dokunduğun sınav ana ekranda öne gelir.'), style: TextStyle(color: c.sub)),
          for (final g in Content.groups) ...[
            SectionTitle(g),
            for (final e in Content.exams.where((e) => e.group == g))
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  color: e.id == p.activeExam ? c.accSoft : null,
                  onTap: () {
                    p.setActiveExam(e.id);
                    Navigator.pop(context);
                  },
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(e.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                        const SizedBox(height: 2),
                        Text(e.prep ? tr('{0} · deneme: {1} soru · {2} dk', [e.detail, e.questionCount, e.minutes]) : tr('{0} · {1} soru · {2} dk', [e.detail, e.questionCount, e.minutes]), style: TextStyle(fontSize: 12.5, color: c.sub)),
                        if (!e.hasContent) ...[const SizedBox(height: 6), Pill(tr('İçerik yakında'), bg: c.line, fg: c.sub)],
                      ]),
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
                      onChanged: (_) => p.toggleExam(e.id),
                    ),
                  ]),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
