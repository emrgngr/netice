import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/models.dart';
import 'scope.dart';
import 'theme.dart';
import '../l10n/l10n.dart';

/// "Hatalı soru bildir": sebep seçilir, e-posta hazırlanır. Doğru bulunan
/// bildirime teşekkür rozeti (ve kampanya döneminde 1 hafta Pro) verilir.
class ReportSheet {
  ReportSheet._();

  static List<String> get reasons => [
    tr('Doğru cevap yanlış işaretlenmiş'),
    tr('Birden fazla doğru cevap var'),
    tr('Soru metninde yazım ya da bilgi hatası'),
    tr('Açıklama yanlış ya da eksik'),
    tr('Güncel olmayan bilgi (mevzuat, tarih)'),
    tr('Diğer'),
  ];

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
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.fromLTRB(20, 18, 20, 20 + MediaQuery.viewInsetsOf(ctx).bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('Hatalı soru bildir'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('Editörlerimiz inceler. Bildirimin doğruysa teşekkür rozeti kazanırsın.'), style: TextStyle(color: c.sub)),
            const SizedBox(height: 12),
            RadioGroup<String>(
              groupValue: reason,
              onChanged: (v) => set(() => reason = v),
              child: Column(children: [
                for (final r in reasons)
                  RadioListTile<String>(
                    value: r,
                    activeColor: c.btn,
                    contentPadding: EdgeInsets.zero,
                    title: Text(r, style: TextStyle(color: c.ink, fontSize: 14.5)),
                  ),
              ]),
            ),
            TextField(
              controller: note,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: tr('Kısa açıklama (isteğe bağlı)'),
                filled: true,
                fillColor: c.card,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: reason == null ? null : () => Navigator.pop(ctx, true),
              child: Text(tr('Gönder')),
            ),
          ]),
        ),
      ),
    );
    if (sent != true || !context.mounted) return;
    final t = Content.topicOfQuestion(q.id);
    final body = tr('Soru kodu: {0}\nKonu: {1}\nSebep: {2}\nAçıklama: {3}\n\nSoru: {4}', [q.id, t?.title ?? '-', reason, note.text, q.text]);
    final uri = Uri(
      scheme: 'mailto',
      path: 'info@neticeoptik.com',
      query: 'subject=${Uri.encodeComponent('Netice Sınav hatalı soru: ${q.id}')}&body=${Uri.encodeComponent(body)}',
    );
    p.report(q.id);
    try {
      await launchUrl(uri);
    } catch (_) {}
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Teşekkürler! Bildirimin hazırlandı.'))));
    }
  }
}
