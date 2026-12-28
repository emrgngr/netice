import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'official_exam_screen.dart' show openOfficialLink;
import 'section_icons.dart';

/// "Netice ailesi": öğretmen uygulamasından Netice Sınav ve Netice Kolluk'a
/// geçiş. Sayfalarında bütün mağaza bağlantıları vardır.
List<(IconData, Color, String, String, String)> neticeAilesi() => [
      (Icons.school_rounded, const Color(0xFF047857), 'Netice Sınav', tr('Öğrenciler için: konu anlatımı, soru bankası ve denemeler'), 'https://www.neticeoptik.com/sinav'),
      (Icons.local_police_rounded, const Color(0xFF1E3A8A), 'Netice Kolluk', tr('Kolluk personeli ve adayları için: mevzuat, tutanak ve sınav'), 'https://www.neticeoptik.com/netice-kolluk.html'),
    ];

class NeticeAilesiKartlari extends StatelessWidget {
  final EdgeInsets padding;
  const NeticeAilesiKartlari({super.key, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: padding,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
          child: Text(tr('Netice ailesi'), style: TextStyle(fontWeight: FontWeight.w800, color: cs.onSurface)),
        ),
        for (final (simge, renk, ad, metin, adres) in neticeAilesi())
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: ValueKey('aile-$ad'),
              onTap: () => openOfficialLink(context, adres),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(children: [
                  GlossyIcon(simge, Color.lerp(renk, Colors.white, .25)!, renk, size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(ad, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5)),
                      const SizedBox(height: 2),
                      Text(metin, style: TextStyle(color: cs.onSurface.withValues(alpha: .72), fontSize: 13, height: 1.35)),
                    ]),
                  ),
                  Icon(Icons.open_in_new_rounded, size: 18, color: cs.onSurface.withValues(alpha: .6)),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}
