import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/calendar.dart';
import '../core/content.dart';
import '../core/official_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Sınav takvimi: sınav tarihleri, başvuru dönemi ve hatırlatıcılar. Hatırlatıcı
/// takvim dosyası (.ics) olarak telefonun/bilgisayarın takvimine eklenir; hesap
/// ve internet gerekmez.
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  static Future<void> _share(BuildContext context, String name, List<CalEvent> events) async {
    final f = await Calendar.write(name, events);
    if (!context.mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(ShareParams(
      files: [XFile(f.path, mimeType: 'text/calendar')],
      text: tr('Takvimine eklemek için dosyayı aç.'),
      sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
    ));
  }

  /// Etkinlikleri .ics olarak paylaşır (takvim uygulaması hatırlatıcıyla ekler).
  static Future<void> share(BuildContext context, String name, List<CalEvent> events) => _share(context, name, events);

  static Future<DateTime?> _pick(BuildContext context, DateTime? init) => showDatePicker(
        context: context,
        initialDate: init ?? DateTime.now(),
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
      );

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final hour = p.bestHour;
    final remindAt = hour ?? 20;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sınav takvimi'), maxLines: 2)),
      body: PageBody(max: 1080, children: [
        Text(
          tr('Sınav ve başvuru tarihlerini gir; hatırlatıcıları tek dokunuşla telefonunun ya da bilgisayarının takvimine ekle. Kesin tarihleri sınavı yapan kurumun takviminden kontrol et.'),
          style: TextStyle(color: c.sub, height: 1.4),
        ),
        SectionTitle(tr('Akıllı çalışma hatırlatıcısı')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.alarm_rounded, color: c.accInk),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  hour == null ? tr('Her gün {0}:00', [remindAt.toString().padLeft(2, '0')]) : tr('En verimli saatin: {0}:00', [hour.toString().padLeft(2, '0')]),
                  style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16),
                ),
              ),
            ]),
            const SizedBox(height: 6),
            Text(
              hour == null
                  ? tr('Birkaç gün çalıştıktan sonra en çok çalıştığın saati öğrenip hatırlatıcıyı o saate göre önerir.')
                  : tr('En çok bu saatte çalışıyorsun. Günde tek hatırlatıcı, tam bu saatte.'),
              style: TextStyle(color: c.sub, height: 1.4),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: () {
                final now = DateTime.now();
                _share(context, 'netice_sinav_hatirlatici', [
                  CalEvent(
                    uid: 'gunluk-${p.activeExam}',
                    title: tr('Netice Sınav: bugünkü 5 dakikan'),
                    description: tr('Günlük paket: 1 hap bilgi, 3 soru, 1 tekrar. Serini koru!'),
                    start: DateTime(now.year, now.month, now.day, remindAt),
                    durationMinutes: 15,
                    daily: true,
                  ),
                ]);
              },
              icon: const Icon(Icons.event_repeat_rounded),
              label: Text(tr('Günlük hatırlatıcıyı takvime ekle')),
            ),
          ]),
        ),
        SectionTitle(tr('Sınavlarım')),
        TileGrid(phone: 1, wide: 2, minTile: 340, children: [for (final id in p.exams) _ExamCalCard(examId: id)]),
        const SizedBox(height: 10),
      ]),
    );
  }
}

class _ExamCalCard extends StatelessWidget {
  final String examId;
  const _ExamCalCard({required this.examId});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final e = Content.exam(examId);
    final date = p.examDate(examId);
    final est = p.examDateEstimated(examId);
    final a = p.applyDatesOf(examId);
    final official = p.examDateOfficial(examId);
    final od = OfficialCalendar.instance.of(examId);
    final cal = OfficialCalendar.instance;
    final cont = od == null ? cal.continuousOf(examId) : null;
    final aStart = a == null || a[0].isEmpty ? null : DateTime.tryParse(a[0]);
    final aEnd = a == null || a.length < 2 || a[1].isEmpty ? null : DateTime.tryParse(a[1]);
    final weeks = applyWeeksBefore(examId);
    final left = p.applyDaysLeft(examId);
    return Padding(
      padding: EdgeInsets.zero,
      child: SCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(e.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16))),
            Pill(tr('{0} gün', [p.daysLeft(examId)]), bg: c.accSoft, fg: c.accInk),
          ]),
          const SizedBox(height: 10),
          _Row(
            icon: Icons.event_rounded,
            title: tr('Sınav günü'),
            value: est
                ? (cont != null ? tr('Yıl boyunca sık yapılır · randevu tarihini girmek için dokun') : tr('{0} (tahmini)', [fmtDate(date)]))
                : official
                    ? (od!.draft
                        ? tr('{0} · {1} taslak takvimi', [fmtDate(date), od.source])
                        : tr('{0} · {1} resmî takvimi', [fmtDate(date), od.source]))
                    : fmtDate(date),
            onTap: () async {
              final d = await CalendarScreen._pick(context, date);
              if (d != null) p.setExamDate(examId, d);
            },
          ),
          _Row(
            icon: Icons.how_to_reg_outlined,
            title: tr('Başvuru dönemi'),
            value: aStart == null && aEnd == null
                ? (weeks == 0 ? tr('Bu sınava ayrıca başvuru yapılmaz') : tr('Genellikle sınavdan {0} hafta önce · girmek için dokun', [weeks]))
                : '${aStart == null ? '…' : fmtDate(aStart)} – ${aEnd == null ? '…' : fmtDate(aEnd)}',
            onTap: () async {
              final s = await CalendarScreen._pick(context, aStart ?? date.subtract(Duration(days: weeks * 7)));
              if (s == null || !context.mounted) return;
              final en = await CalendarScreen._pick(context, aEnd ?? s.add(const Duration(days: 10)));
              p.setApplyDates(examId, s, en);
            },
          ),
          if (od != null)
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 6),
              child: InkWell(
                onTap: () => launchUrl(Uri.parse(od.url), mode: LaunchMode.externalApplication),
                child: Row(children: [
                  Icon(od.draft ? Icons.pending_outlined : Icons.verified_rounded, size: 16, color: od.draft ? c.warn : c.good),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      [
                        tr('Kaynak: {0}', [od.source]),
                        if (od.draft) tr('taslak, değişebilir'),
                        if (cal.checkedAt != null) tr('son kontrol {0}', [fmtDate(cal.checkedAt!)]),
                        if (od.result != null) tr('sonuç {0}', [fmtDate(od.result!)]),
                      ].join(' · '),
                      style: TextStyle(color: c.sub, fontSize: 12.5),
                    ),
                  ),
                  if (!official && od.date != date)
                    TextButton(
                      onPressed: () => p.clearExamDate(examId),
                      child: Text(tr('Resmî tarihi kullan')),
                    ),
                ]),
              ),
            ),
          if (cont != null)
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 6),
              child: InkWell(
                onTap: () => launchUrl(Uri.parse(cont.url), mode: LaunchMode.externalApplication),
                child: Row(children: [
                  Icon(Icons.open_in_new_rounded, size: 16, color: c.accInk),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(tr('Resmî sayfada oturum seç: {0}', [cont.source]),
                        style: TextStyle(color: c.accInk, fontSize: 12.5, fontWeight: FontWeight.w700)),
                  ),
                ]),
              ),
            ),
          if (left != null) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: c.warn.withValues(alpha: .14), borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(Icons.warning_amber_rounded, color: c.warn),
                const SizedBox(width: 8),
                Expanded(child: Text(tr('Başvurunun bitmesine {0} gün kaldı.', [left]), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
              ]),
            ),
          ],
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            OutlinedButton.icon(
              onPressed: () => CalendarScreen._share(context, 'sinav_$examId', [
                CalEvent(
                  uid: 'sinav-$examId',
                  title: tr('{0} sınavı', [e.name]),
                  description: tr('Kimlik, giriş belgesi, kurşun kalem. Netice Sınav ile başarılar!'),
                  start: date,
                  allDay: true,
                  alarms: const [60 * 24 * 7, 60 * 24, 60 * 6],
                ),
                if (aEnd != null)
                  CalEvent(
                    uid: 'basvuru-$examId',
                    title: tr('{0} başvurusunun son günü', [e.name]),
                    description: tr('Başvurunu ve ücret ödemesini bugüne bırakma.'),
                    start: aEnd,
                    allDay: true,
                    alarms: const [60 * 24 * 3, 60 * 24, 0],
                  ),
                if (aStart != null)
                  CalEvent(
                    uid: 'basvuru-bas-$examId',
                    title: tr('{0} başvuruları başladı', [e.name]),
                    start: aStart,
                    allDay: true,
                    alarms: const [0],
                  ),
              ]),
              icon: const Icon(Icons.event_available_rounded),
              label: Text(tr('Takvime ekle')),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String title, value;
  final VoidCallback onTap;
  const _Row({required this.icon, required this.title, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Icon(icon, color: c.sub, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
              Text(value, style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
          Icon(Icons.edit_calendar_outlined, color: c.mute, size: 20),
        ]),
      ),
    );
  }
}
