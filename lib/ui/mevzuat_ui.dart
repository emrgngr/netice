import 'package:material_ui/material_ui.dart';

import '../core/mevzuat_degisiklik.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'official_exam_screen.dart' show openOfficialLink;
import 'theme.dart';

String _tarih(DateTime t) => '${'${t.day}'.padLeft(2, '0')}.${'${t.month}'.padLeft(2, '0')}.${t.year}';

/// Ana sayfadaki bilgi kartı: okulu ilgilendiren mevzuat değişince çıkar.
/// Başlığa dokununca değişikliğin sayfası açılır. Yalnız Türkçe kullanımda.
class MevzuatKarti extends StatelessWidget {
  final EdgeInsets padding;
  const MevzuatKarti({super.key, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: MevzuatService.instance,
        builder: (context, _) {
          final store = StoreScope.of(context);
          final yeni = L10n.code == 'tr' ? MevzuatService.instance.okunmamis(store.mevzuatGorulen) : const <MevzuatDegisikligi>[];
          if (yeni.isEmpty) return const SizedBox.shrink();
          const white = NColors.onGreen;
          final bg = NColors.buttonBg(Theme.of(context).brightness == Brightness.dark);
          return Padding(
            padding: padding,
            child: Container(
              key: const ValueKey('mevzuat-karti'),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [bg, Color.lerp(bg, Colors.black, 0.22)!]),
              ),
              padding: const EdgeInsets.fromLTRB(18, 16, 8, 16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: white.withValues(alpha: 0.18), shape: BoxShape.circle),
                  child: const Icon(Icons.gavel_rounded, color: white, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Mevzuat değişti', style: TextStyle(color: white, fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text('Okulunuzu ve öğrencilerinizi ilgilendiren kural değişikliği. Okumak için başlığa dokunun.',
                        style: TextStyle(color: white.withValues(alpha: 0.92), fontSize: 13, height: 1.35)),
                    for (final d in yeni.take(3))
                      InkWell(
                        key: ValueKey('mevzuat-${d.id}'),
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {
                          store.mevzuatGoruldu([d.id]);
                          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => MevzuatDegisiklikScreen(d: d)));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          child: Row(children: [
                            const Icon(Icons.arrow_circle_right_rounded, color: white, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(d.baslik,
                                  style: const TextStyle(color: white, fontWeight: FontWeight.w700, height: 1.3, decoration: TextDecoration.underline, decorationColor: white)),
                            ),
                          ]),
                        ),
                      ),
                  ]),
                ),
                IconButton(
                  tooltip: tr('Kapat'),
                  color: white,
                  onPressed: () => store.mevzuatGoruldu([for (final d in yeni) d.id]),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ]),
            ),
          );
        },
      );
}

/// Değişikliğin sayfası: madde madde "Önce / Şimdi" ve resmî metin bağlantısı.
class MevzuatDegisiklikScreen extends StatelessWidget {
  final MevzuatDegisikligi d;
  const MevzuatDegisiklikScreen({super.key, required this.d});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;
    Widget kutu(String ad, String metin, bool yeni) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: yeni ? cs.primary.withValues(alpha: 0.10) : cs.onSurface.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ad, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: cs.onSurface.withValues(alpha: 0.72))),
            const SizedBox(height: 4),
            Text(metin, style: TextStyle(height: 1.45, fontWeight: yeni ? FontWeight.w600 : FontWeight.w400)),
          ]),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Mevzuat değişikliği')),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text([if (d.kanun.isNotEmpty) d.kanun, d.yururluk != null ? 'Yürürlük: ${_tarih(d.yururluk!)}' : 'Resmî metinde görüldü: ${_tarih(d.tarih)}'].join(' · '), style: TextStyle(fontWeight: FontWeight.w700, color: cs.onSurface.withValues(alpha: 0.7))),
              const SizedBox(height: 6),
              Text(d.baslik, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, height: 1.25)),
              const SizedBox(height: 10),
              Text(d.ozet, style: const TextStyle(height: 1.5)),
              for (final m in d.maddeler)
                Card(
                  margin: const EdgeInsets.only(top: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (m.konu.isNotEmpty) Text(m.konu, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      Text(m.ad, style: TextStyle(color: cs.onSurface.withValues(alpha: 0.7), fontSize: 13)),
                      if (m.eski.isNotEmpty) kutu('Önce', m.eski, false),
                      kutu('Şimdi', m.yeni, true),
                    ]),
                  ),
                ),
              if (d.kaynak.isNotEmpty) ...[
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () => openOfficialLink(context, d.kaynak),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: const Text('Resmî metni aç'),
                ),
              ],
              const SizedBox(height: 14),
              Text('Bilgilendirme amaçlıdır; işlem yapmadan önce resmî metni okuyun.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12.5, color: cs.onSurface.withValues(alpha: 0.65))),
            ]),
          ),
        ),
      ]),
    );
  }
}
