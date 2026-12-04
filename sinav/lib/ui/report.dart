import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/models.dart';
import 'scope.dart';
import 'theme.dart';

/// "Hatalı soru bildir": sebep seçilir, e-posta hazırlanır. Doğru bulunan
/// bildirime teşekkür rozeti (ve kampanya döneminde 1 hafta Pro) verilir.
class ReportSheet {
  ReportSheet._();

  static const reasons = [
    'Doğru cevap yanlış işaretlenmiş',
    'Birden fazla doğru cevap var',
    'Soru metninde yazım ya da bilgi hatası',
    'Açıklama yanlış ya da eksik',
    'Güncel olmayan bilgi (mevzuat, tarih)',
    'Diğer',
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
            Text('Hatalı soru bildir', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 4),
            Text('Editörlerimiz inceler. Bildirimin doğruysa teşekkür rozeti kazanırsın.', style: TextStyle(color: c.sub)),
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
                hintText: 'Kısa açıklama (isteğe bağlı)',
                filled: true,
                fillColor: c.card,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: reason == null ? null : () => Navigator.pop(ctx, true),
              child: const Text('Gönder'),
            ),
          ]),
        ),
      ),
    );
    if (sent != true || !context.mounted) return;
    final t = Content.topicOfQuestion(q.id);
    final body = 'Soru kodu: ${q.id}\nKonu: ${t?.title ?? '-'}\nSebep: $reason\nAçıklama: ${note.text}\n\nSoru: ${q.text}';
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Teşekkürler! Bildirimin hazırlandı.')));
    }
  }
}
