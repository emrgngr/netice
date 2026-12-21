import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import 'package:qr/qr.dart';
import 'package:share_plus/share_plus.dart';

import '../core/flavor.dart';
import '../core/content.dart';
import '../core/duel.dart';
import 'live_race_screen.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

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
        title: answering ? tr('Düello · meydan okumaya cevap') : tr('Düello · 10 soru'),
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
      setState(() => error = tr('Kod geçersiz. Harfleri ve rakamları kontrol et.'));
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
    final who = p.nickname.isEmpty ? tr('Bir arkadaşın') : p.nickname;
    final text = reply
        ? tr('{0} düellona cevap verdi: {1}/{2} doğru, {3}. Netice Sınav\'da kodu gir: {4}\n{5}', [who, d.correct, Duel.size, fmtDuration(d.seconds), d.code, d.link])
        : tr('{0} seni Netice Sınav düellosuna çağırıyor! {1}, 10 soru. Kod: {2}\n{3}', [who, Content.exam(d.examId).name, d.code, d.link]);
    SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final canPlay = Content.questionsOf(p.activeExam).isNotEmpty;
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.duel),
      appBar: AppBar(title: FitText(tr('Düello'), maxLines: 2)),
      body: PageBody(max: 620, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'duel',
          radius: 26,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('⚔️  10 soruluk düello'), style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(tr('Aynı 10 soruyu sen ve arkadaşın çözersiniz. Çok doğru yapan kazanır; eşitlikte hızlı olan.'),
                style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _MiniStat(tr('Oynanan'), '${p.duelsPlayed}')),
              Expanded(child: _MiniStat(tr('Kazanılan'), '${p.duelsWon}')),
            ]),
          ]),
        ),
        if (mine != null) ...[
          const SizedBox(height: 16),
          _ResultCard(mine: mine!, theirs: theirs, onShare: () => _share(mine!, reply: theirs != null)),
        ],
        SectionTitle(tr('Meydan oku')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('{0} sorularıyla yeni bir düello başlat. Önce sen çöz, sonra kodu arkadaşına gönder.', [p.exam.name]),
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
              label: Text(canPlay ? tr('Yeni düello') : tr('Bu sınavın içeriği yakında')),
            ),
          ]),
        ),
        if (AppFlavor.canliYarismaKurabilir) ...[
        const SizedBox(height: 12),
        SCard(
          onTap: () => LiveRaceSetupScreen.open(context),
          child: Row(children: [
            Icon(Icons.sports_esports_rounded, color: c.accInk, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Aynı ortamdaysanız: Canlı yarışma'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                Text(tr('Kalabalık grupla aynı anda yarışın; karekodu okutan katılır.'), style: TextStyle(color: c.sub, fontSize: 13)),
              ]),
            ),
            Icon(Icons.chevron_right_rounded, color: c.mute),
          ]),
        ),
        ],
        SectionTitle(tr('Koda katıl')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextField(
              controller: codeCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                hintText: tr('ABCD-EFGH-JK ya da bağlantı'), hintMaxLines: 8,
                errorText: error,
                filled: true,
                fillColor: c.bg,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onSubmitted: (_) => _join(),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(onPressed: _join, icon: const Icon(Icons.login_rounded), label: Text(tr('Düelloya katıl'))),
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
      head = tr('Sen {0}/{1} yaptın. Şimdi arkadaşına gönder!', [mine.correct, Duel.size]);
    } else if (mine.correct > theirs!.correct || (mine.correct == theirs!.correct && mine.seconds < theirs!.seconds)) {
      head = tr('Kazandın! 🏆');
    } else if (mine.correct == theirs!.correct && mine.seconds == theirs!.seconds) {
      head = tr('Berabere!');
    } else {
      head = tr('Bu sefer arkadaşın kazandı. Rövanş?');
    }
    return SCard(
      color: c.emSoft,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(head, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _Side(tr('Sen'), mine.correct, mine.seconds)),
          if (theirs != null) Expanded(child: _Side(tr('Arkadaşın'), theirs!.correct, theirs!.seconds)),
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
        Text(theirs == null ? tr('Arkadaşın bu kodu Düello › Koda katıl bölümüne yazar.') : tr('Sonucunu arkadaşına göndermek için paylaş.'),
            textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 13)),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: onShare, icon: const Icon(Icons.ios_share_rounded), label: Text(tr('Kodu paylaş'))),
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
