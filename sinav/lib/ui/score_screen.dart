import 'package:material_ui/material_ui.dart';

import '../core/scores.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

String _fmt(double v) => v.toStringAsFixed(v >= 100 ? 2 : 2).replaceAll('.', ',');

/// Puan hesaplama ve sınav sonrası cevap kontrolü (tahmini puan).
class ScoreScreen extends StatefulWidget {
  /// 0: puan hesapla, 1: cevap kontrolü.
  final int tab;
  const ScoreScreen({super.key, this.tab = 0});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {
  late ScoreCalc calc;
  late ScoreType type;
  final Map<String, List<TextEditingController>> dy = {};
  final diploma = TextEditingController();
  final keyCtrl = TextEditingController();
  final mineCtrl = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (dy.isEmpty) _setCalc(Scores.forExam(ProgressScope.read(context).activeExam));
  }

  void _setCalc(ScoreCalc c) {
    calc = c;
    type = c.types.first;
    for (final l in dy.values) {
      for (final x in l) {
        x.dispose();
      }
    }
    dy
      ..clear()
      ..addAll({for (final s in c.sections) s.id: [TextEditingController(), TextEditingController()]});
  }

  @override
  void dispose() {
    for (final l in dy.values) {
      for (final x in l) {
        x.dispose();
      }
    }
    diploma.dispose();
    keyCtrl.dispose();
    mineCtrl.dispose();
    super.dispose();
  }

  int _v(TextEditingController t, int max) => (int.tryParse(t.text.trim()) ?? 0).clamp(0, max);

  Map<String, double> get _nets => {
        for (final s in calc.sections) s.id: calc.net(_v(dy[s.id]![0], s.questions), _v(dy[s.id]![1], s.questions)),
      };

  /// Son denemeden doldur: ders adları bölüm adlarıyla eşleşirse.
  void _fillFromLast() {
    final p = ProgressScope.read(context);
    final r = p.results.where((x) => x.examId == p.activeExam).toList();
    if (r.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bu sınav için henüz deneme çözmedin.'))));
      return;
    }
    final last = r.last;
    var filled = 0;
    for (final s in calc.sections) {
      for (final e in last.bySubject.entries) {
        if (e.key.toLowerCase() == s.name.toLowerCase() || (calc.sections.length == 1)) {
          dy[s.id]![0].text = '${e.value[0]}';
          dy[s.id]![1].text = '${e.value[1]}';
          filled++;
          break;
        }
      }
    }
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} bölüm son denemenden dolduruldu.', [filled]))));
  }

  Widget _calcPicker(SinavColors c) => DropdownButtonFormField<String>(
        initialValue: calc.id,
        isExpanded: true,
        decoration: InputDecoration(labelText: tr('Sınav'), border: const OutlineInputBorder()),
        items: [for (final x in Scores.all) DropdownMenuItem(value: x.id, child: Text(tr(x.name), overflow: TextOverflow.ellipsis))],
        onChanged: (v) => setState(() => _setCalc(Scores.all.firstWhere((x) => x.id == v))),
      );

  Widget _types(SinavColors c) => Wrap(spacing: 8, runSpacing: 8, children: [
        for (final t in calc.types)
          ChoiceChip(
            label: Text(tr(t.name)),
            selected: t.id == type.id,
            selectedColor: c.btn,
            labelStyle: TextStyle(color: t.id == type.id ? Colors.white : c.ink, fontWeight: FontWeight.w700),
            onSelected: (_) => setState(() => type = t),
          ),
      ]);

  Widget _result(SinavColors c, Map<String, double> nets) {
    final p = ProgressScope.of(context);
    final score = calc.score(type, nets, diplomaNote: double.tryParse(diploma.text.replaceAll(',', '.')));
    final total = nets.values.fold<double>(0, (a, b) => a + b);
    final lvl = calc.level?.call(score);
    final target = p.targetScores[p.activeExam];
    return SCard(
      gradient: heroGradient(c),
      art: 'results',
      radius: 24,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr(type.name).toUpperCase(), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w800, letterSpacing: 1, fontSize: 12.5)),
        const SizedBox(height: 6),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(_fmt(score), style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800, height: 1)),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(tr('tahmini puan'), style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
            ),
          ),
          if (lvl != null) Flexible(child: Pill(tr(lvl), bg: Colors.white.withValues(alpha: .18), fg: Colors.white)),
        ]),
        const SizedBox(height: 8),
        Text(tr('Toplam {0} net', [fmtNet(total)]), style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w700)),
        if (target != null) ...[
          const SizedBox(height: 6),
          Text(score >= target ? tr('Hedef puanını ({0}) geçtin 🎯', [target]) : tr('Hedef puanına ({0}) {1} puan kaldı', [target, _fmt(target - score)]),
              style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800)),
        ],
        const SizedBox(height: 10),
        Text(
          tr('Puan, geçmiş yılların ortalamalarına göre yaklaşık hesaplanır. Kesin puanını sınavı yapan kurum açıklar.'),
          style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 12, height: 1.35),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            onPressed: () => _setTarget(score),
            icon: const Icon(Icons.flag_outlined, size: 18),
            label: Text(target == null ? tr('Hedef puan koy') : tr('Hedef puanı değiştir')),
          ),
        ),
      ]),
    );
  }

  Future<void> _setTarget(double now) async {
    final p = ProgressScope.read(context);
    final ctrl = TextEditingController(text: '${p.targetScores[p.activeExam] ?? (now.ceil() + 5)}');
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Hedef puan')),
        content: TextField(controller: ctrl, keyboardType: TextInputType.number, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, ''), child: Text(tr('Kaldır'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (v == null) return;
    p.setTargetScore(p.activeExam, int.tryParse(v.trim()));
  }

  Widget _calcTab(SinavColors c) {
    final nets = _nets;
    return PageBody(children: [
      _calcPicker(c),
      const SizedBox(height: 12),
      _types(c),
      const SizedBox(height: 14),
      _result(c, nets),
      SectionTitle(tr('Doğru ve yanlış sayıların'), action: tr('Son denemeden'), onAction: _fillFromLast),
      for (final s in calc.sections)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SCard(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr(s.name), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  Text(tr('{0} soru · {1} net', [s.questions, fmtNet(nets[s.id]!)]), style: TextStyle(color: c.sub, fontSize: 12.5)),
                ]),
              ),
              SizedBox(width: 78, child: _num(dy[s.id]![0], tr('Doğru'))),
              const SizedBox(width: 8),
              SizedBox(width: 78, child: _num(dy[s.id]![1], tr('Yanlış'))),
            ]),
          ),
        ),
      if (calc.diploma) ...[
        const SizedBox(height: 6),
        TextField(
          controller: diploma,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: tr('Diploma notu (50–100, isteğe bağlı)'), border: const OutlineInputBorder()),
        ),
      ],
      const SizedBox(height: 8),
      Text(
        calc.penalty == 0 ? tr('Bu sınavda yanlışlar doğruları götürmez.') : tr('{0} yanlış 1 doğruyu götürür.', [calc.penalty]),
        style: TextStyle(color: c.mute, fontSize: 12.5),
      ),
    ]);
  }

  Widget _num(TextEditingController t, String label) => TextField(
        controller: t,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText: label, labelStyle: const TextStyle(fontSize: 12.5), isDense: true, border: const OutlineInputBorder()),
      );

  Widget _checkTab(SinavColors c) {
    final ok = keyCtrl.text.trim().isNotEmpty && mineCtrl.text.trim().isNotEmpty;
    final res = ok ? AnswerCheck.run(calc, keyCtrl.text, mineCtrl.text) : null;
    final nets = res == null
        ? <String, double>{}
        : {for (var k = 0; k < calc.sections.length; k++) calc.sections[k].id: calc.net(res.correct[k], res.wrong[k])};
    final mono = TextStyle(fontFamily: 'monospace', fontSize: 16, letterSpacing: 2, color: c.ink);
    return PageBody(children: [
      Text(
        tr('Sınavdan sonra cevap anahtarı yayımlanınca kendi cevaplarını gir; doğru, yanlış, net ve tahmini puanını hemen gör.'),
        style: TextStyle(color: c.sub, height: 1.4),
      ),
      const SizedBox(height: 12),
      _calcPicker(c),
      const SizedBox(height: 12),
      _types(c),
      const SizedBox(height: 12),
      TextField(
        controller: keyCtrl,
        style: mono,
        maxLines: 3,
        minLines: 2,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText: tr('Cevap anahtarı ({0} harf)', [calc.totalQuestions]), border: const OutlineInputBorder()),
      ),
      const SizedBox(height: 10),
      TextField(
        controller: mineCtrl,
        style: mono,
        maxLines: 3,
        minLines: 2,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText: tr('Benim cevaplarım'), border: const OutlineInputBorder()),
      ),
      const SizedBox(height: 6),
      Text(
        tr('Harfleri sırayla yaz (ör. ABDCE...). Boş bıraktığın soru için tire (-) koy. Bölümler sınavdaki sırayla bölünür; iptal edilen sorular için anahtara tire koy.'),
        style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4),
      ),
      if (res != null) ...[
        const SizedBox(height: 14),
        _result(c, nets),
        const SizedBox(height: 10),
        for (var k = 0; k < calc.sections.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(children: [
                Expanded(child: Text(tr(calc.sections[k].name), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
                Text('${res.correct[k]} D · ${res.wrong[k]} Y · ${res.empty[k]} B', style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
                const SizedBox(width: 12),
                Text(tr('{0} net', [fmtNet(nets[calc.sections[k].id]!)]), style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk)),
              ]),
            ),
          ),
      ],
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return DefaultTabController(
      length: 2,
      initialIndex: widget.tab,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tr('Puan hesaplama')),
          bottom: TabBar(
            labelColor: c.accInk,
            indicatorColor: c.acc,
            unselectedLabelColor: c.sub,
            tabs: [Tab(text: tr('Puan hesapla')), Tab(text: tr('Cevap kontrolü'))],
          ),
        ),
        body: TabBarView(children: [_calcTab(c), _checkTab(c)]),
      ),
    );
  }
}
