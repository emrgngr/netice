/// Soru sayısı seçici: test başlamadan önce kullanıcı kaç soru çözeceğini seçer
/// (hazır sayılar, "Tümü" ya da elle sayı). Netice Sınav ve Netice Kolluk'taki
/// bütün testler bunu kullanır.
library;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'theme.dart';
import 'widgets.dart';

/// Alt sayfayı açar; seçilen sayıyı döner (vazgeçilirse null).
/// [dakikaSoruBasi] verilirse süre de gösterilir (soru sayısıyla orantılı).
Future<int?> soruSayisiSor(BuildContext context, {required String title, required int enFazla, int varsayilan = 20, double? dakikaSoruBasi}) {
  if (enFazla <= 0) return Future.value(null);
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SoruSayisiSec(title: title, enFazla: enFazla, varsayilan: varsayilan.clamp(1, enFazla), dakikaSoruBasi: dakikaSoruBasi),
  );
}

class SoruSayisiSec extends StatefulWidget {
  final String title;
  final int enFazla, varsayilan;
  final double? dakikaSoruBasi;
  const SoruSayisiSec({super.key, required this.title, required this.enFazla, required this.varsayilan, this.dakikaSoruBasi});

  @override
  State<SoruSayisiSec> createState() => SoruSayisiSecState();
}

class SoruSayisiSecState extends State<SoruSayisiSec> {
  late int _n = widget.varsayilan;
  late final _ctl = TextEditingController(text: '$_n');

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  void _ayarla(int v) {
    setState(() => _n = v.clamp(1, widget.enFazla));
    _ctl.text = '$_n';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final hazir = [for (final v in const [5, 10, 20, 30, 40, 50, 75, 100, 150, 200]) if (v < widget.enFazla) v];
    final dk = widget.dakikaSoruBasi;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(widget.title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: c.ink)),
        const SizedBox(height: 4),
        Text(tr('Kaç soru çözmek istersin? Bu bölümde {0} soru var.', [fmtInt(widget.enFazla)]), style: TextStyle(color: c.sub)),
        const SizedBox(height: 14),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final v in hazir)
            ChoiceChip(
              key: ValueKey('soru-sayisi-$v'),
              label: Text('$v'),
              selected: _n == v,
              onSelected: (_) => _ayarla(v),
            ),
          ChoiceChip(
            key: const ValueKey('soru-sayisi-tumu'),
            label: Text(tr('Tümü ({0})', [fmtInt(widget.enFazla)])),
            selected: _n == widget.enFazla,
            onSelected: (_) => _ayarla(widget.enFazla),
          ),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          IconButton.outlined(tooltip: tr('Azalt'), onPressed: _n > 1 ? () => _ayarla(_n - 1) : null, icon: const Icon(Icons.remove_rounded)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              key: const ValueKey('soru-sayisi-elle'),
              controller: _ctl,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(labelText: tr('Soru sayısı'), helperText: tr('1 ile {0} arası', [fmtInt(widget.enFazla)])),
              onChanged: (v) {
                final x = int.tryParse(v.trim());
                if (x != null) setState(() => _n = x.clamp(1, widget.enFazla));
              },
            ),
          ),
          const SizedBox(width: 10),
          IconButton.outlined(tooltip: tr('Artır'), onPressed: _n < widget.enFazla ? () => _ayarla(_n + 1) : null, icon: const Icon(Icons.add_rounded)),
        ]),
        if (dk != null) ...[
          const SizedBox(height: 8),
          Text(tr('Süre: {0} dakika', [(_n * dk).round().clamp(1, 24 * 60)]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const ValueKey('soru-sayisi-basla'),
          style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(48)),
          onPressed: () => Navigator.of(context).pop(_n),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(tr('{0} soruyla başla', [fmtInt(_n)])),
        ),
      ]),
    );
  }
}

