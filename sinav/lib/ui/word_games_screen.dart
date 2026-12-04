import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';

import '../core/vocab.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Kelime okunuşu (cihazın sesiyle, internetsiz).
class Speaker {
  Speaker._();
  static final FlutterTts _tts = FlutterTts();
  static String _lang = '';

  /// [lang] okunuş dili (kelimeler en-US, konu anlatımı tr-TR). [wait] true ise
  /// okuma bitince tamamlanır (kısa anlatımlarda sonraki karta geçmek için).
  static Future<void> say(String text, double rate, {String lang = 'en-US', bool wait = false}) async {
    try {
      if (_lang != lang) {
        await _tts.setLanguage(lang);
        _lang = lang;
      }
      await _tts.awaitSpeakCompletion(wait);
      await _tts.setSpeechRate((0.45 * rate).clamp(0.1, 1.0));
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  static Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}

/// Kelime oyunları (YDS, YÖKDİL, YKS Yabancı Dil Testi): kelime listesi ve
/// okunuş, eşleştirme, 60 saniye hızlı seçim, harf karıştırma.
class WordGamesScreen extends StatelessWidget {
  const WordGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    void push(Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
    final known = p.wordsKnown.length;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Kelime oyunları'))),
      body: PageBody(children: [
        SCard(
          gradient: heroGradient(c),
          radius: 24,
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Ring(
              value: known / Vocab.words.length,
              size: 80,
              stroke: 9,
              color: c.acc2,
              child: Text('$known', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('{0} akademik kelime', [Vocab.words.length]), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(tr('Bildiğin: {0} · Hızlı seçim rekoru: {1}', [known, p.wordBest]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        _GameTile(icon: Icons.record_voice_over_outlined, title: tr('Kelime listesi ve okunuş'), text: tr('Anlamına bak, okunuşunu dinle, bildiklerini işaretle.'), onTap: () => push(const _WordList())),
        _GameTile(icon: Icons.join_inner_rounded, title: tr('Eşleştir'), text: tr('5 kelimeyi Türkçe anlamlarıyla eşleştir.'), onTap: () => push(const _MatchGame())),
        _GameTile(icon: Icons.bolt_rounded, title: tr('60 saniye hızlı seçim'), text: tr('Süre bitmeden en çok kelimeyi bil.'), onTap: () => push(const _SpeedGame())),
        _GameTile(icon: Icons.abc_rounded, title: tr('Harf karıştır'), text: tr('Anlamı verilen kelimeyi harflerden kur.'), onTap: () => push(const _Scramble())),
      ]),
    );
  }
}

class _GameTile extends StatelessWidget {
  final IconData icon;
  final String title, text;
  final VoidCallback onTap;
  const _GameTile({required this.icon, required this.title, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        onTap: onTap,
        child: Row(children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: c.accInk),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
              const SizedBox(height: 2),
              Text(text, style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: c.mute),
        ]),
      ),
    );
  }
}

class _WordList extends StatefulWidget {
  const _WordList();
  @override
  State<_WordList> createState() => _WordListState();
}

class _WordListState extends State<_WordList> {
  String q = '';

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final list = Vocab.words.where((w) => q.isEmpty || w.en.contains(q.toLowerCase()) || w.tr.toLowerCase().contains(q.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: Text(tr('Kelime listesi'))),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            onChanged: (v) => setState(() => q = v.trim()),
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Kelime ara'), border: const OutlineInputBorder()),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            itemCount: list.length,
            separatorBuilder: (_, _) => const SizedBox(height: 6),
            itemBuilder: (_, k) {
              final w = list[k];
              final known = p.wordsKnown.contains(w.en);
              return SCard(
                padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${w.en}  ·  ${w.type}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
                      Text(w.tr, style: TextStyle(color: c.sub)),
                    ]),
                  ),
                  IconButton(tooltip: tr('Okunuşunu dinle'), onPressed: () => Speaker.say(w.en, p.ttsRate), icon: Icon(Icons.volume_up_rounded, color: c.accInk)),
                  IconButton(
                    tooltip: known ? tr('Biliyorum') : tr('Biliyorum olarak işaretle'),
                    onPressed: () => p.wordResult(w.en, !known),
                    icon: Icon(known ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: known ? c.em : c.mute),
                  ),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }
}

/// 5 kelime ile 5 anlamı eşleştir.
class _MatchGame extends StatefulWidget {
  const _MatchGame();
  @override
  State<_MatchGame> createState() => _MatchGameState();
}

class _MatchGameState extends State<_MatchGame> {
  final rnd = math.Random();
  late List<Word> set;
  late List<Word> right;
  String? pickL;
  final Set<String> done = {};
  int miss = 0, rounds = 0;

  @override
  void initState() {
    super.initState();
    _new();
  }

  void _new() {
    set = ([...Vocab.words]..shuffle(rnd)).take(5).toList();
    right = [...set]..shuffle(rnd);
    done.clear();
    pickL = null;
  }

  void _tapRight(Word w) {
    if (pickL == null || done.contains(w.en)) return;
    final p = ProgressScope.read(context);
    if (pickL == w.en) {
      setState(() {
        done.add(w.en);
        pickL = null;
      });
      p.wordResult(w.en, true);
      if (done.length == set.length) {
        rounds++;
        Future.delayed(const Duration(milliseconds: 500), () => mounted ? setState(_new) : null);
      }
    } else {
      setState(() {
        miss++;
        pickL = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget cell(String text, {required bool sel, required bool ok, required VoidCallback onTap}) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Material(
            color: ok ? c.emSoft : (sel ? c.accSoft : c.card),
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: ok ? null : onTap,
              child: Container(
                height: 62,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: ok ? c.em : (sel ? c.acc : c.line), width: 1.5)),
                child: Text(text, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w700, color: ok ? c.em : c.ink, fontSize: 14)),
              ),
            ),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: Text(tr('Eşleştir')), actions: [Center(child: Pill(tr('{0} tur · {1} hata', [rounds, miss]))), const SizedBox(width: 12)]),
      body: PageBody(children: [
        Text(tr('Soldan bir kelime, sağdan anlamını seç.'), style: TextStyle(color: c.sub)),
        const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(children: [
              for (final w in set)
                cell(w.en, sel: pickL == w.en, ok: done.contains(w.en), onTap: () {
                  setState(() => pickL = w.en);
                  Speaker.say(w.en, ProgressScope.read(context).ttsRate);
                }),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(children: [
              for (final w in right) cell(w.tr, sel: false, ok: done.contains(w.en), onTap: () => _tapRight(w)),
            ]),
          ),
        ]),
      ]),
    );
  }
}

/// 60 saniye: İngilizce kelime, 4 Türkçe anlam.
class _SpeedGame extends StatefulWidget {
  const _SpeedGame();
  @override
  State<_SpeedGame> createState() => _SpeedGameState();
}

class _SpeedGameState extends State<_SpeedGame> {
  final rnd = math.Random();
  Timer? timer;
  int left = 60, score = 0, wrong = 0;
  late Word w;
  late List<Word> opts;
  bool over = false;
  int? flash; // seçilen şık (kısa renk)

  @override
  void initState() {
    super.initState();
    _next();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => left--);
      if (left <= 0) _end();
    });
  }

  void _end() {
    timer?.cancel();
    ProgressScope.read(context).wordScore(score);
    setState(() => over = true);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _next() {
    w = Vocab.words[rnd.nextInt(Vocab.words.length)];
    final others = ([...Vocab.words]..remove(w)..shuffle(rnd)).take(3);
    opts = [w, ...others]..shuffle(rnd);
    flash = null;
  }

  void _pick(int k) {
    if (over || flash != null) return;
    final ok = opts[k] == w;
    ProgressScope.read(context).wordResult(w.en, ok);
    setState(() {
      flash = k;
      if (ok) {
        score++;
      } else {
        wrong++;
      }
    });
    Future.delayed(const Duration(milliseconds: 280), () => mounted && !over ? setState(_next) : null);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(tr('60 saniye hızlı seçim')), actions: [Center(child: Pill('$left sn', icon: Icons.timer_outlined)), const SizedBox(width: 12)]),
      body: PageBody(children: [
        if (over) ...[
          const SizedBox(height: 30),
          Center(child: Text('$score', style: TextStyle(fontSize: 72, fontWeight: FontWeight.w800, color: c.em))),
          Center(child: Text(tr('doğru · {0} yanlış', [wrong]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700))),
          const SizedBox(height: 8),
          Center(child: Text(score >= p.wordBest ? tr('Yeni rekor! 🎉') : tr('Rekorun: {0}', [p.wordBest]), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800))),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const _SpeedGame())),
            child: Text(tr('Tekrar oyna')),
          ),
        ] else ...[
          Bar(value: left / 60),
          const SizedBox(height: 26),
          Center(child: Text(w.en, style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: c.ink))),
          Center(
            child: TextButton.icon(
              onPressed: () => Speaker.say(w.en, p.ttsRate),
              icon: const Icon(Icons.volume_up_rounded),
              label: Text(tr('Dinle')),
            ),
          ),
          const SizedBox(height: 16),
          for (var k = 0; k < opts.length; k++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: flash == k ? (opts[k] == w ? c.emSoft : c.bad.withValues(alpha: .12)) : c.card,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _pick(k),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: c.line, width: 1.5)),
                    child: Text(opts[k].tr, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink, fontSize: 16)),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Center(child: Text(tr('Puan: {0}', [score]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700))),
        ],
      ]),
    );
  }
}

/// Harf karıştır: Türkçe anlamı verilen kelimeyi harflerden kur.
class _Scramble extends StatefulWidget {
  const _Scramble();
  @override
  State<_Scramble> createState() => _ScrambleState();
}

class _ScrambleState extends State<_Scramble> {
  final rnd = math.Random();
  late Word w;
  late List<String> letters;
  final List<int> used = [];
  int solved = 0;
  bool? result;

  @override
  void initState() {
    super.initState();
    _new();
  }

  void _new() {
    final pool = Vocab.words.where((x) => x.en.length <= 9).toList();
    w = pool[rnd.nextInt(pool.length)];
    letters = w.en.split('')..shuffle(rnd);
    if (letters.join() == w.en && w.en.length > 1) letters = letters.reversed.toList();
    used.clear();
    result = null;
  }

  String get typed => used.map((i) => letters[i]).join();

  void _tap(int i) {
    if (used.contains(i) || result != null) return;
    setState(() => used.add(i));
    if (used.length == letters.length) {
      final ok = typed == w.en;
      ProgressScope.read(context).wordResult(w.en, ok);
      if (ok) {
        solved++;
        Speaker.say(w.en, ProgressScope.read(context).ttsRate);
      }
      setState(() => result = ok);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Harf karıştır')), actions: [Center(child: Pill(tr('{0} kelime', [solved]))), const SizedBox(width: 12)]),
      body: PageBody(children: [
        const SizedBox(height: 10),
        Center(child: Text(w.tr, textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: c.ink))),
        const SizedBox(height: 6),
        Center(child: Text(tr('{0} harf', [w.en.length]), style: TextStyle(color: c.sub))),
        const SizedBox(height: 22),
        Center(
          child: Text(
            typed.isEmpty ? '_ ' * w.en.length : typed,
            style: TextStyle(fontSize: 30, letterSpacing: 4, fontWeight: FontWeight.w800, color: result == null ? c.accInk : (result! ? c.em : c.bad)),
          ),
        ),
        if (result == false) Center(child: Text(tr('Doğrusu: {0}', [w.en]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700))),
        const SizedBox(height: 22),
        Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
          for (var i = 0; i < letters.length; i++)
            Material(
              color: used.contains(i) ? c.line : c.btn,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _tap(i),
                child: SizedBox(
                  width: 48,
                  height: 52,
                  child: Center(child: Text(letters[i], style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800))),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 22),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: used.isEmpty || result != null ? null : () => setState(() => used.removeLast()),
              child: Text(tr('Geri al')),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: FilledButton(onPressed: () => setState(_new), child: Text(result == null ? tr('Geç') : tr('Sonraki')))),
        ]),
      ]),
    );
  }
}
