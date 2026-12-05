import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/dayanak.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../core/updates.dart';
import 'dayanak_ui.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// "Hata bildir": sebep seçilir, isteğe bağlı not yazılır, e-posta
/// (info@neticeoptik.com) hazırlanır. Bildirim cihazda "Bildirdiklerim"
/// listesine de eklenir; bildirilen soru gizlenmez.
class ReportSheet {
  ReportSheet._();

  static const email = 'info@neticeoptik.com';

  /// Sebepler: anahtar (e-postaya Türkçe yazılır) → ekranda görünen metin.
  static Map<String, String> get reasons => {
        'Cevap yanlış': tr('Cevap yanlış'),
        'Soru hatalı/eksik': tr('Soru hatalı/eksik'),
        'Açıklama yanlış': tr('Açıklama yanlış'),
        'Mevzuat değişti': tr('Mevzuat değişti'),
        'Diğer': tr('Diğer'),
      };

  /// E-posta gövdesi (ekibin okuması için Türkçe).
  static String mailBody(Question q, String reason, String note) {
    final t = Content.topicOfQuestion(q.id);
    final s = t == null ? null : Content.subjectOfTopic(t.id);
    return [
      'Soru kodu: ${q.id}',
      'Ders / konu: ${s?.name ?? '-'} / ${t?.title ?? '-'}',
      'Sebep: $reason',
      if (note.trim().isNotEmpty) 'Not: ${note.trim()}',
      'Dayanak: ${sourceOf(q) ?? '-'}',
      'Uygulama sürümü: $appVersion',
      '',
      'Soru: ${q.text}',
      for (var i = 0; i < q.options.length; i++) '${String.fromCharCode(65 + i)}) ${q.options[i]}',
      'Uygulamadaki cevap: ${String.fromCharCode(65 + q.answer)}',
    ].join('\n');
  }

  static Uri mailUri(Question q, String reason, String note) => Uri(
        scheme: 'mailto',
        path: email,
        query: 'subject=${Uri.encodeComponent('Soru hata bildirimi ${q.id}')}&body=${Uri.encodeComponent(mailBody(q, reason, note))}',
      );

  static Future<void> open(BuildContext context, Question q) async {
    final p = ProgressScope.read(context);
    final c = context.c;
    String? reason;
    final note = TextEditingController();
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: c.bg,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 18, 20, 20 + MediaQuery.viewInsetsOf(ctx).bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('Hata bildir'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('Bildirimin e-postayla bize ulaşır; soruyu inceleyip düzeltir ya da kaldırırız.'), style: TextStyle(color: c.sub)),
            const SizedBox(height: 12),
            RadioGroup<String>(
              groupValue: reason,
              onChanged: (v) => set(() => reason = v),
              child: Column(children: [
                for (final r in reasons.entries)
                  RadioListTile<String>(
                    value: r.key,
                    activeColor: c.btn,
                    contentPadding: EdgeInsets.zero,
                    title: Text(r.value, style: TextStyle(color: c.ink, fontSize: 14.5)),
                  ),
              ]),
            ),
            TextField(
              controller: note,
              maxLines: 3,
              style: TextStyle(color: c.ink),
              decoration: InputDecoration(
                hintText: tr('Kısa açıklama (isteğe bağlı)'),
                hintStyle: TextStyle(color: c.mute),
                filled: true,
                fillColor: c.card,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
              onPressed: reason == null ? null : () => Navigator.pop(ctx, true),
              icon: const Icon(Icons.mail_outline_rounded),
              label: Text(tr('E-postayla gönder')),
            ),
          ]),
        ),
      ),
    );
    if (sent != true || reason == null || !context.mounted) return;
    p.report(q.id, reason: reason!, note: note.text.trim());
    try {
      await launchUrl(mailUri(q, reason!, note.text));
    } catch (_) {}
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Teşekkürler! Bildirimin hazırlandı.'))));
    }
  }
}

/// Soru altındaki "Hata bildir" düğmesi.
class ReportButton extends StatelessWidget {
  final Question q;
  const ReportButton({super.key, required this.q});

  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => ReportSheet.open(context, q),
        icon: const Icon(Icons.flag_outlined, size: 18),
        label: Text(tr('Hata bildir')),
      );
}

/// "Bildirdiklerim": cihazda tutulan hata bildirimleri.
class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final list = p.reports.reversed.toList();
    return Scaffold(
      appBar: AppBar(title: Text(tr('Bildirdiklerim'))),
      body: PageBody(children: [
        Text(tr('Hata bildirdiğin sorular burada listelenir. Liste yalnız bu cihazda durur; bildirdiğin sorular gizlenmez.'),
            style: TextStyle(color: c.sub, height: 1.45)),
        const SizedBox(height: 12),
        if (list.isEmpty)
          EmptyState(icon: Icons.flag_outlined, title: tr('Henüz bildirim yok'), text: tr('Bir soruda hata görürsen soru altındaki "Hata bildir" düğmesini kullan.'))
        else
          for (final r in list)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _ReportTile(r: r),
            ),
      ]),
    );
  }
}

class _ReportTile extends StatelessWidget {
  final QuestionReport r;
  const _ReportTile({required this.r});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final q = Content.question(r.qid);
    final t = Content.topicOfQuestion(r.qid);
    return SCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 6, 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text('${t?.title ?? r.qid} · ${fmtDate(r.date)}',
                style: TextStyle(fontSize: 12, color: c.accInk, fontWeight: FontWeight.w800)),
          ),
          IconButton(
            tooltip: tr('Listeden çıkar'),
            visualDensity: VisualDensity.compact,
            onPressed: () => ProgressScope.read(context).removeReport(r),
            icon: Icon(Icons.close_rounded, color: c.mute, size: 20),
          ),
        ]),
        Text(q?.text ?? tr('Bu soru artık uygulamada yok.'), maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink, height: 1.35)),
        const SizedBox(height: 6),
        Text(tr('Sebep: {0}', [ReportSheet.reasons[r.reason] ?? r.reason]), style: TextStyle(color: c.sub, fontSize: 13, fontWeight: FontWeight.w600)),
        if (r.note.isNotEmpty) Text(r.note, style: TextStyle(color: c.sub, fontSize: 13)),
        if (q != null) Padding(padding: const EdgeInsets.only(top: 6, right: 8), child: SourceLine(q: q)),
      ]),
    );
  }
}
