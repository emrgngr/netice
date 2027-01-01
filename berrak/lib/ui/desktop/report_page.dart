import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../ads/ad_slot.dart';
import '../../ads/ads.dart';
import '../../core/app_state.dart';
import '../../core/format.dart';
import '../../core/native.dart';
import '../../core/report.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

class ReportPage extends StatefulWidget {
  final AppState s;
  const ReportPage(this.s, {super.key});
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  int days = 30;
  AppState get s => widget.s;

  DateTime get from {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day - days + 1);
  }

  Future<void> _save() async {
    final items = s.store.history.where((h) => !h.at.isBefore(from)).toList();
    try {
      final pdf = await buildReport(s.prefs, items, from, s.disks);
      final to = await FilePicker.saveFile(
          fileName: 'Temizlik raporu ${day(DateTime.now())}.pdf', bytes: pdf, mimeType: 'application/pdf');
      if (to == null || !mounted) return;
      toast(context, 'Rapor kaydedildi.');
      if (to.isScheme('file')) await Native.openFile(to.toFilePath());
    } catch (e) {
      if (mounted) toast(context, 'Rapor kaydedilemedi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final items = s.store.history.where((h) => !h.at.isBefore(from)).toList();
    int sum(bool Function(String) k) => items.where((i) => k(i.kind)).fold(0, (a, b) => a + b.size);
    return PageBody(children: [
      Heading('Raporlar', 'Yapılan her işlem burada kayıtlıdır.',
          trailing: FilledButton.icon(
              onPressed: _save, icon: const Icon(Icons.picture_as_pdf_rounded, size: 20), label: const Text('PDF rapor al'))),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in const {1: 'Bugün', 7: 'Son 7 gün', 30: 'Son 30 gün', 365: 'Son 1 yıl'}.entries)
          Choice(e.value, days == e.key, () => setState(() => days = e.key)),
      ]),
      const SizedBox(height: 16),
      CardGrid(minWidth: 220, maxColumns: 3, children: [
        _stat(c, 'Açılan yer', bytes(sum((k) => k == 'temizlik' || k == 'bosalt'))),
        _stat(c, 'Kutuya taşınan', bytes(sum((k) => k == 'kutuya'))),
        _stat(c, 'Yapılan işlem', count(items.length)),
      ]),
      const SizedBox(height: 16),
      if (items.isEmpty)
        const EmptyNote('rapor', Icons.description_rounded, 'Bu dönemde işlem yok', 'Temizlik yaptıkça kayıtlar burada birikir.')
      else
        CardGrid(minWidth: 330, maxColumns: 3, children: [
          for (final i in items.take(120))
            Panel(
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(dayTime(i.at), style: ts(12.5, c.sub, FontWeight.w600)),
                const SizedBox(height: 3),
                Text(i.title, style: ts(15.5, c.ink, FontWeight.w800)),
                const SizedBox(height: 8),
                Wrap(spacing: 7, runSpacing: 6, children: [
                  Pill(kindNames[i.kind] ?? i.kind),
                  Pill(i.kind == 'klasor' ? '${count(i.count)} klasör' : i.kind == 'cerez' ? '${count(i.count)} çerez' : '${count(i.count)} dosya, ${bytes(i.size)}',
                      color: c.sub, bg: c.bg),
                ]),
              ]),
            ),
        ]),
      const AdSlot.card(AdPage.report),
    ]);
  }

  Widget _stat(C c, String k, String v) => Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(v, style: ts(27, c.em, FontWeight.w800, 1.2)),
          Text(k, style: ts(14, c.sub, FontWeight.w600)),
        ]),
      );
}
