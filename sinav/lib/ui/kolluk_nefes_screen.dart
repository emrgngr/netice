import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';

import '../l10n/l10n.dart';
import 'theme.dart';
import 'widgets.dart';

class NefesTeknik {
  final String id, ad, aciklama;

  /// Aşamalar: (ad, saniye). Ad 'al', 'tut', 'ver'.
  final List<(String, int)> asamalar;
  const NefesTeknik(this.id, this.ad, this.aciklama, this.asamalar);

  int get tur => asamalar.fold(0, (a, x) => a + x.$2);
}

const nefesTeknikleri = [
  NefesTeknik('kutu', 'Kutu nefesi (4-4-4-4)',
      'Gerilimli bir olaydan önce ya da sonra nefesi düzenler, dikkati toplar.', [('al', 4), ('tut', 4), ('ver', 4), ('tut', 4)]),
  NefesTeknik('uzun_ver', 'Uzun veriş (4-6)', 'Nefesi verişi uzatmak sakinleşmeye yardım eder; nöbet arası için kısa ve kolay.',
      [('al', 4), ('ver', 6)]),
  NefesTeknik('uyku', 'Uyku öncesi (4-7-8)', 'Gece nöbetinden sonra uykuya geçişi kolaylaştırmak için.', [('al', 4), ('tut', 7), ('ver', 8)]),
];

/// Görev sonrası toparlanma: rehberli nefes ve kısa öz bakım notları.
class KollukNefesScreen extends StatefulWidget {
  const KollukNefesScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KollukNefesScreen()));

  @override
  State<KollukNefesScreen> createState() => _KollukNefesScreenState();
}

class _KollukNefesScreenState extends State<KollukNefesScreen> with SingleTickerProviderStateMixin {
  NefesTeknik _t = nefesTeknikleri.first;
  int _dakika = 2;
  late final Ticker _ticker = createTicker(_tik);
  Duration _gecen = Duration.zero;
  bool _calisiyor = false;

  void _tik(Duration d) {
    setState(() => _gecen = d);
    if (d.inSeconds >= _dakika * 60) _durdur();
  }

  void _baslat() {
    setState(() {
      _gecen = Duration.zero;
      _calisiyor = true;
    });
    _ticker.start();
  }

  void _durdur() {
    _ticker.stop();
    setState(() => _calisiyor = false);
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  /// Şu anki aşama ve aşama içi ilerleme (0–1); dairenin boyu buna göre değişir.
  (String, double, int, String) _durum() {
    final ms = _gecen.inMilliseconds % (_t.tur * 1000);
    var bas = 0;
    for (final (i, (ad, sn)) in _t.asamalar.indexed) {
      if (ms < bas + sn * 1000) {
        final p = (ms - bas) / (sn * 1000);
        final onceki = _t.asamalar[(i - 1 + _t.asamalar.length) % _t.asamalar.length].$1;
        return (ad, p, sn - ((ms - bas) ~/ 1000), onceki);
      }
      bas += sn * 1000;
    }
    return ('al', 0, _t.asamalar.first.$2, 'ver');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    // Al: büyür, ver: küçülür, tut: olduğu gibi kalır.
    final (asama, p, kalan, onceki) = _durum();
    final olcek = !_calisiyor
        ? .62
        : switch (asama) {
            'al' => .55 + .45 * p,
            'ver' => 1 - .45 * p,
            _ => onceki == 'al' ? 1.0 : .55,
          };
    final yazi = switch (asama) { 'al' => tr('Nefes al'), 'ver' => tr('Nefes ver'), _ => tr('Tut') };
    final toplamKalan = _dakika * 60 - _gecen.inSeconds;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Görev sonrası toparlanma'), maxLines: 2)),
      body: PageBody(max: 820, children: [
        SCard(
          gradient: heroGradient(c),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('İki dakikada sakinleş'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
            const SizedBox(height: 6),
            Text(
              tr('Zor bir olaydan, uzun bir nöbetten ya da sınavdan önce. Daireyi izle: büyürken nefes al, küçülürken ver.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in nefesTeknikleri)
            ChoiceChip(
              key: ValueKey('nefes-${t.id}'),
              label: Text(tr(t.ad)),
              selected: t == _t,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: t == _t ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: t == _t ? Colors.white : c.ink),
              onSelected: _calisiyor ? null : (_) => setState(() => _t = t),
            ),
        ]),
        const SizedBox(height: 6),
        Text(tr(_t.aciklama), style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 16),
        SizedBox(
          height: 280,
          child: Center(
            child: Stack(alignment: Alignment.center, children: [
              Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.line, width: 2)),
              ),
              Container(
                key: const ValueKey('nefes-daire'),
                width: 260 * olcek,
                height: 260 * olcek,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [c.hero1, c.hero2]),
                  boxShadow: [BoxShadow(color: c.hero1.withValues(alpha: .35), blurRadius: 30)],
                ),
                alignment: Alignment.center,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(_calisiyor ? yazi : tr('Hazır'),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                  if (_calisiyor)
                    Text('$kalan', style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w900, fontSize: 30)),
                ]),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        if (_calisiyor)
          Center(
            child: Text(tr('Kalan: {0}:{1}', [toplamKalan ~/ 60, (toplamKalan % 60).toString().padLeft(2, '0')]),
                style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          )
        else
          Center(
            child: SegmentedButton<int>(
              segments: [for (final d in [1, 2, 5]) ButtonSegment(value: d, label: Text(tr('{0} dk', [d])))],
              selected: {_dakika},
              onSelectionChanged: (s) => setState(() => _dakika = s.first),
            ),
          ),
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const ValueKey('nefes-basla'),
          onPressed: _calisiyor ? _durdur : _baslat,
          icon: Icon(_calisiyor ? Icons.stop_rounded : Icons.play_arrow_rounded),
          label: Text(_calisiyor ? tr('Bitir') : tr('Başla')),
        ),
        const SizedBox(height: 18),
        Text(tr('Görevden sonra'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16)),
        const SizedBox(height: 8),
        for (final m in [
          tr('Su iç, bir şeyler ye; açlık ve susuzluk gerginliği artırır.'),
          tr('Olayı güvendiğin bir ekip arkadaşınla kısaca konuş; içinde biriktirme.'),
          tr('Uyumadan önce ekrandan uzak dur, birkaç dakika nefes egzersizi yap.'),
          tr('Uyku, iştah ya da ruh hâlindeki değişiklik günlerce sürerse kurumunun psikososyal destek birimine ya da bir uzmana başvur. Yardım istemek güçlü olmaktır.'),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.check_rounded, size: 20, color: c.accInk),
              const SizedBox(width: 8),
              Expanded(child: Text(m, style: TextStyle(color: c.ink, height: 1.4))),
            ]),
          ),
      ]),
    );
  }
}
