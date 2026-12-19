import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/badges.dart';
import 'exam_picker.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Sınav günü kontrol listesi. Sınav yaklaşınca ana ekranda öne çıkar.
class ExamDayScreen extends StatelessWidget {
  const ExamDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final exam = p.exam;
    final done = p.checklist[exam.id] ?? {};
    final days = p.daysLeft(exam.id);
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.examDay),
      appBar: AppBar(title: FitText(tr('Sınav günü'), maxLines: 2)),
      body: PageBody(max: 620, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'term',
          radius: 26,
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            Ring(
              value: done.length / ExamDay.items.length,
              size: 84,
              stroke: 9,
              color: c.acc2,
              child: Text('${done.length}/${ExamDay.items.length}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(exam.name, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(days == 0 ? tr('Sınav bugün, başarılar!') : tr('{0} gün kaldı', [days]),
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                InkWell(
                  onTap: () => ExamPicker.pickDate(context, exam.id),
                  child: Text('${fmtDate(p.examDate(exam.id))}${p.examDateEstimated(exam.id) ? ' (tahmini, değiştir)' : ''}',
                      style: TextStyle(color: Colors.white.withValues(alpha: .75), decoration: TextDecoration.underline, decorationColor: Colors.white54)),
                ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        for (final (id, text) in ExamDay.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              color: done.contains(id) ? c.emSoft : null,
              onTap: () => p.toggleCheck(exam.id, id),
              child: Row(children: [
                Checkbox(value: done.contains(id), activeColor: c.btn, checkColor: Colors.white, onChanged: (_) => p.toggleCheck(exam.id, id)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(text,
                      style: TextStyle(
                        color: c.ink,
                        fontWeight: FontWeight.w600,
                        decoration: done.contains(id) ? TextDecoration.lineThrough : null,
                        decorationColor: c.mute,
                      )),
                ),
              ]),
            ),
          ),
        const SizedBox(height: 8),
        Text(tr('Kurallar sınavdan sınava değişir. Son bilgiyi sınavı yapan kurumun (ÖSYM, MEB) sitesinden kontrol et.'),
            textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
      ]),
    );
  }
}
