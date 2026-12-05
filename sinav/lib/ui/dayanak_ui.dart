import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/dayanak.dart';
import '../core/models.dart';
import 'theme.dart';
import '../l10n/l10n.dart';

/// Açıklamanın altında "Dayanak: ..." satırı (kitap simgesiyle). Dayanak bir
/// kanunu anıyorsa dokununca mevzuat.gov.tr'deki resmî metin açılır.
class SourceLine extends StatelessWidget {
  final Question q;
  const SourceLine({super.key, required this.q});

  @override
  Widget build(BuildContext context) {
    final src = sourceOf(q);
    if (src == null) return const SizedBox.shrink();
    final c = context.c;
    final url = dayanakUrl(src);
    final color = url == null ? c.sub : c.accInk;
    final line = Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 1), child: Icon(Icons.menu_book_outlined, size: 16, color: color)),
      const SizedBox(width: 6),
      Expanded(
        child: Text.rich(
          TextSpan(children: [
            TextSpan(text: tr('Dayanak: '), style: const TextStyle(fontWeight: FontWeight.w800)),
            TextSpan(text: src, style: TextStyle(decoration: url == null ? null : TextDecoration.underline, decorationColor: color)),
          ]),
          style: TextStyle(fontSize: 12.5, height: 1.4, color: color),
        ),
      ),
      if (url != null) ...[
        const SizedBox(width: 4),
        Icon(Icons.open_in_new_rounded, size: 14, color: color),
      ],
    ]);
    if (url == null) return Semantics(label: tr('Dayanak'), child: line);
    return Tooltip(
      message: tr('Resmî metni aç (mevzuat.gov.tr)'),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => launchUrl(url, mode: LaunchMode.externalApplication),
        child: Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: line),
      ),
    );
  }
}
