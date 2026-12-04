import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import 'package:qr/qr.dart';
import 'package:share_plus/share_plus.dart';

import '../core/content.dart';
import '../core/duel.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// 10 soruluk düello: arkadaşına kodla ya da karekodla meydan oku.
/// Sunucu ve hesap gerekmez; iki taraf aynı soruları çözer, sonuç kodla
/// karşılaştırılır.
class DuelScreen extends StatefulWidget {
  const DuelScreen({super.key});

  @override
  State<DuelScreen> createState() => _DuelScreenState();
}

class _DuelScreenState extends State<DuelScreen> {
  Duel? mine; // benim oynadığım (sonuçlu) düello
  Duel? theirs; // gelen meydan okuma
  final codeCtrl = TextEditingController();
  String? error;

  @override
  void dispose() {
    codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _play(Duel d, {required bool answering}) async {
    final qs = d.questions();
    int? c, s;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => QuizScreen(
        title: answering ? 'Düello · meydan okumaya cevap' : 'Düello · 10 soru',
        examId: d.examId,
        questions: qs,
        mode: QuizMode.duel,
        onFinished: (cc, ss) {
          c = cc;
          s = ss;
        },
      ),
    ));
    if (c == null || !mounted) return;
    final res = d.withResult(c!, s!);
    setState(() => mine = res);
    if (answering) {
      final won = c! > d.correct || (c! == d.correct && s! < d.seconds);
      ProgressScope.read(context).duelFinished(won: won);
    } else {
      ProgressScope.read(context).duelFinished(won: false);
    }
  }

  void _join() {
    final d = Duel.parse(codeCtrl.text);
    if (d == null) {
      setState(() => error = 'Kod geçersiz. Harfleri ve rakamları kontrol et.');
      return;
    }
    setState(() {
      error = null;
      theirs = d;
      mine = null;
    });
    _play(d, answering: true);
  }

  void _share(Duel d, {required bool reply}) {
    final p = ProgressScope.read(context);
    final who = p.nickname.isEmpty ? 'Bir arkadaşın' : p.nickname;
    final text = reply
        ? '$who düellona cevap verdi: ${d.correct}/${Duel.size} doğru, ${fmtDuration(d.seconds)}. Netice Sınav\'da kodu gir: ${d.code}\n${d.link}'
        : '$who seni Netice Sınav düellosuna çağırıyor! ${Content.exam(d.examId).name}, 10 soru. Kod: ${d.code}\n${d.link}';
    SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final canPlay = Content.questionsOf(p.activeExam).isNotEmpty;
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.duel),
      appBar: AppBar(title: const Text('Düello')),
      body: PageBody(max: 620, children: [
        SCard(
          gradient: heroGradient(c),
          radius: 26,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('⚔️  10 soruluk düello', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('Aynı 10 soruyu sen ve arkadaşın çözersiniz. Çok doğru yapan kazanır; eşitlikte hızlı olan.',
                style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _MiniStat('Oynanan', '${p.duelsPlayed}')),
              Expanded(child: _MiniStat('Kazanılan', '${p.duelsWon}')),
            ]),
          ]),
        ),
        if (mine != null) ...[
          const SizedBox(height: 16),
          _ResultCard(mine: mine!, theirs: theirs, onShare: () => _share(mine!, reply: theirs != null)),
        ],
        const SectionTitle('Meydan oku'),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('${p.exam.name} sorularıyla yeni bir düello başlat. Önce sen çöz, sonra kodu arkadaşına gönder.',
                style: TextStyle(color: c.sub, height: 1.4)),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: canPlay
                  ? () {
                      setState(() => theirs = null);
                      _play(Duel.create(p.activeExam), answering: false);
                    }
                  : null,
              icon: const Icon(Icons.bolt_rounded),
              label: Text(canPlay ? 'Yeni düello' : 'Bu sınavın içeriği yakında'),
            ),
          ]),
        ),
        const SectionTitle('Koda katıl'),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextField(
              controller: codeCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                hintText: 'ABCD-EFGH-JK ya da bağlantı',
                errorText: error,
                filled: true,
                fillColor: c.bg,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onSubmitted: (_) => _join(),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(onPressed: _join, icon: const Icon(Icons.login_rounded), label: const Text('Düelloya katıl')),
          ]),
        ),
      ]),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label, value;
  const _MiniStat(this.label, this.value);

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: .7), fontWeight: FontWeight.w600)),
      ]);
}

class _ResultCard extends StatelessWidget {
  final Duel mine;
  final Duel? theirs;
  final VoidCallback onShare;
  const _ResultCard({required this.mine, required this.theirs, required this.onShare});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    String head;
    if (theirs == null) {
      head = 'Sen ${mine.correct}/${Duel.size} yaptın. Şimdi arkadaşına gönder!';
    } else if (mine.correct > theirs!.correct || (mine.correct == theirs!.correct && mine.seconds < theirs!.seconds)) {
      head = 'Kazandın! 🏆';
    } else if (mine.correct == theirs!.correct && mine.seconds == theirs!.seconds) {
      head = 'Berabere!';
    } else {
      head = 'Bu sefer arkadaşın kazandı. Rövanş?';
    }
    return SCard(
      color: c.emSoft,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(head, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _Side('Sen', mine.correct, mine.seconds)),
          if (theirs != null) Expanded(child: _Side('Arkadaşın', theirs!.correct, theirs!.seconds)),
        ]),
        const SizedBox(height: 16),
        Center(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: SizedBox.square(dimension: 150, child: CustomPaint(painter: _QrPainter(mine.link))),
          ),
        ),
        const SizedBox(height: 12),
        SelectableText(mine.code, textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: 2, color: c.ink)),
        const SizedBox(height: 4),
        Text(theirs == null ? 'Arkadaşın bu kodu Düello › Koda katıl bölümüne yazar.' : 'Sonucunu arkadaşına göndermek için paylaş.',
            textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 13)),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: onShare, icon: const Icon(Icons.ios_share_rounded), label: const Text('Kodu paylaş')),
      ]),
    );
  }
}

class _Side extends StatelessWidget {
  final String who;
  final int correct, seconds;
  const _Side(this.who, this.correct, this.seconds);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Column(children: [
      Text(who, style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      Text(correct < 0 ? '–' : '$correct/${Duel.size}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: c.em)),
      Text(fmtDuration(seconds), style: TextStyle(color: c.sub)),
    ]);
  }
}

class _QrPainter extends CustomPainter {
  final String data;
  _QrPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final img = QrImage(QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.M));
    final n = img.moduleCount;
    final cell = size.width / n;
    final paint = Paint()..color = const Color(0xFF0F1B3D);
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        if (img.isDark(y, x)) canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell + .5, cell + .5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter o) => o.data != data;
}
