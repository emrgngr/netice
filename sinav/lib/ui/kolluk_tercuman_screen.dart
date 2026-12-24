import 'package:material_ui/material_ui.dart';

import '../core/kolluk_tercuman.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'word_games_screen.dart' show Speaker;

/// Saha tercümanı: hazır cümleleri karşı tarafın dilinde gösterir ve sesli
/// okur; "Karşı taraf cevaplasın" sekmesinde yabancı kişi kendi dilinde
/// dokunur, görevli Türkçesini görür. İnternet gerekmez.
class KollukTercumanScreen extends StatefulWidget {
  final int sekme;
  const KollukTercumanScreen({super.key, this.sekme = 0});

  static Future<void> open(BuildContext context, {int sekme = 0}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukTercumanScreen(sekme: sekme)));

  /// Son seçilen dil (oturum boyunca hatırlanır).
  static String dil = 'en';

  static String bolumAdi(String b) => switch (b) {
        'tanisma' => tr('Tanışma ve durdurma'),
        'kimlik' => tr('Kimlik ve belgeler'),
        'haklar' => tr('Haklar (bilgilendirme)'),
        'saglik' => tr('Sağlık ve güvenlik'),
        'trafik' => tr('Trafik'),
        'olay' => tr('Olay yeri'),
        _ => b,
      };

  @override
  State<KollukTercumanScreen> createState() => _KollukTercumanScreenState();
}

class _KollukTercumanScreenState extends State<KollukTercumanScreen> {
  TercumanDil get _dil => tercumanDil(KollukTercumanScreen.dil);

  void _oku(String metin) => Speaker.say(metin, ProgressScope.read(context).ttsRate, lang: _dil.ses);

  Widget _dilSecici(SinavColors c) => SizedBox(
        height: 44,
        child: ListView(scrollDirection: Axis.horizontal, children: [
          for (final d in tercumanDilleri)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                key: ValueKey('tercuman-dil-${d.kod}'),
                label: Text('${d.yerelAd} · ${tr(d.trAd)}'),
                selected: d.kod == _dil.kod,
                showCheckmark: false,
                selectedColor: c.btn,
                backgroundColor: c.card,
                side: BorderSide(color: d.kod == _dil.kod ? c.btn : c.line),
                labelStyle: TextStyle(fontWeight: FontWeight.w700, color: d.kod == _dil.kod ? Colors.white : c.ink),
                onSelected: (_) => setState(() => KollukTercumanScreen.dil = d.kod),
              ),
            ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return DefaultTabController(
      length: 2,
      initialIndex: widget.sekme,
      child: Scaffold(
        appBar: AppBar(
          title: FitText(tr('Saha tercümanı'), maxLines: 2),
          bottom: TabBar(tabs: [
            Tab(icon: const Icon(Icons.record_voice_over_outlined), text: tr('Ben söyleyeyim')),
            Tab(icon: const Icon(Icons.touch_app_outlined), text: tr('Karşı taraf cevaplasın')),
          ]),
        ),
        body: TabBarView(children: [
          PageBody(max: 900, children: [
            SCard(
              gradient: heroGradient(c),
              art: 'kolluk',
              child: HeroArtRow(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Dil engeli sahada sorun olmasın'),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
                const SizedBox(height: 6),
                Text(
                  tr('{0} hazır cümle, {1} dil. Cümleye dokun, büyük yazıyla göster ya da sesli okut. İnternet gerekmez.',
                      [tercumanCumleleri.length, tercumanDilleri.length]),
                  style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
                ),
              ])),
            ),
            const SizedBox(height: 12),
            _dilSecici(c),
            for (final b in tercumanBolumleri) ...[
              const SizedBox(height: 14),
              Text(KollukTercumanScreen.bolumAdi(b), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16)),
              for (final s in tercumanCumleleri.where((x) => x.bolum == b))
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: SCard(
                    key: ValueKey('tercuman-${s.id}'),
                    padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => _GosterSayfasi(cumle: s, dil: _dil), fullscreenDialog: true)),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(s.tr, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
                          const SizedBox(height: 4),
                          Directionality(
                            textDirection: _dil.sagdanSola ? TextDirection.rtl : TextDirection.ltr,
                            child: SizedBox(
                              width: double.infinity,
                              child: Text(s.dilde(_dil.kod), style: TextStyle(color: c.accInk, fontSize: 15, height: 1.35)),
                            ),
                          ),
                        ]),
                      ),
                      IconButton(
                        tooltip: tr('Sesli oku'),
                        onPressed: () => _oku(s.dilde(_dil.kod)),
                        icon: Icon(Icons.volume_up_rounded, color: c.accInk),
                      ),
                    ]),
                  ),
                ),
            ],
            const SizedBox(height: 16),
            Text(
              tr('Kısa iletişim cümleleridir; hukuki bildirimin yerini tutmaz. İfade ve sorguda resmî tercüman bulundurulur (CMK m. 202). Sesli okuma için cihazda o dilin sesi yüklü olmalıdır.'),
              style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
            ),
          ]),
          _CevapSekmesi(dil: _dil, dilSecici: _dilSecici(c)),
        ]),
      ),
    );
  }
}

/// Tam ekran gösterim: telefonu karşı tarafa çevirmek için büyük yazı.
class _GosterSayfasi extends StatelessWidget {
  final TercumanCumle cumle;
  final TercumanDil dil;
  const _GosterSayfasi({required this.cumle, required this.dil});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      backgroundColor: c.hero2,
      appBar: AppBar(
        backgroundColor: c.hero2,
        foregroundColor: Colors.white,
        title: FitText(dil.yerelAd, style: const TextStyle(color: Colors.white), maxLines: 2),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Spacer(),
            Directionality(
              textDirection: dil.sagdanSola ? TextDirection.rtl : TextDirection.ltr,
              child: Text(
                cumle.dilde(dil.kod),
                key: const ValueKey('tercuman-buyuk'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, height: 1.3),
              ),
            ),
            const SizedBox(height: 24),
            Text(cumle.tr,
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 16)),
            const Spacer(),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF6DC8C),
                foregroundColor: const Color(0xFF2B1F05),
                minimumSize: const Size.fromHeight(56),
              ),
              onPressed: () => Speaker.say(cumle.dilde(dil.kod), ProgressScope.read(context).ttsRate, lang: dil.ses),
              icon: const Icon(Icons.volume_up_rounded),
              label: Text(tr('Sesli oku'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Karşı tarafın kendi dilinde dokunacağı cevaplar; seçilenin Türkçesi üstte büyük görünür.
class _CevapSekmesi extends StatefulWidget {
  final TercumanDil dil;
  final Widget dilSecici;
  const _CevapSekmesi({required this.dil, required this.dilSecici});

  @override
  State<_CevapSekmesi> createState() => _CevapSekmesiState();
}

class _CevapSekmesiState extends State<_CevapSekmesi> {
  TercumanCumle? _secili;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final d = widget.dil;
    return PageBody(max: 900, children: [
      widget.dilSecici,
      const SizedBox(height: 12),
      SCard(
        key: const ValueKey('tercuman-cevap-ust'),
        gradient: heroGradient(c),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Görevliye görünen'), style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(
            _secili?.tr ?? tr('Telefonu karşı tarafa uzatın; kendi dilinde bir cevaba dokunsun.'),
            style: TextStyle(color: Colors.white, fontSize: _secili == null ? 16 : 26, fontWeight: FontWeight.w800, height: 1.3),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      Directionality(
        textDirection: d.sagdanSola ? TextDirection.rtl : TextDirection.ltr,
        child: LayoutBuilder(builder: (context, box) {
          final sutun = box.maxWidth > 600 ? 3 : 2;
          final w = (box.maxWidth - (sutun - 1) * 10) / sutun;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final s in tercumanCevaplari)
              SizedBox(
                width: w,
                child: SCard(
                  key: ValueKey('tercuman-${s.id}'),
                  color: _secili == s ? c.btn : null,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                  onTap: () => setState(() => _secili = s),
                  child: Text(
                    s.dilde(d.kod),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _secili == s ? Colors.white : c.ink,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
          ]);
        }),
      ),
    ]);
  }
}
