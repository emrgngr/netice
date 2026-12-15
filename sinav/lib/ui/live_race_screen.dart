import 'dart:async';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr/qr.dart';
import 'package:share_plus/share_plus.dart';

import '../core/content.dart';
import '../core/live_race.dart';
import '../core/live_race_server.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/time_alerts.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Şıkların renkleri (beyaz yazı okunur; yeşil zeminde de yazı beyaz).
const liveOptionColors = [Color(0xFF2563EB), Color(0xFFD97706), Color(0xFF7C3AED), Color(0xFFDB2777), Color(0xFF0E7490)];

/// Canlı yarışma kurma ekranı: soru kaynağı, soru sayısı, süre, kuranın da
/// yarışması, müzik.
class LiveRaceSetupScreen extends StatefulWidget {
  const LiveRaceSetupScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LiveRaceSetupScreen()));

  @override
  State<LiveRaceSetupScreen> createState() => _LiveRaceSetupScreenState();
}

class _LiveRaceSetupScreenState extends State<LiveRaceSetupScreen> {
  String? exam;
  String subject = ''; // '' = tüm dersler, 'wrong' = yanlış defterim
  int level = 0; // 0 karışık
  int count = 10;
  int seconds = 20;
  bool hostPlays = true;
  bool music = true;
  bool auto = true;
  String avatar = '⭐';
  late final nick = TextEditingController(text: ProgressScope.read(context).nickname);

  static const counts = [5, 10, 15, 20, 25, 30, 40, 50];
  static const times = [5, 10, 15, 20, 30, 45, 60, 90, 120];

  @override
  void dispose() {
    nick.dispose();
    super.dispose();
  }

  List<Question> _pool() {
    final p = ProgressScope.read(context);
    final ex = exam ?? p.activeExam;
    List<Question> qs;
    if (subject == 'wrong') {
      qs = [for (final id in p.wrongBook.keys) ?Content.question(id)];
    } else if (subject.isEmpty) {
      qs = Content.questionsOf(ex);
    } else {
      final s = Content.subjectsOf(ex).where((s) => s.id == subject);
      qs = [for (final x in s) for (final t in x.topics) ...t.questions];
    }
    qs = validQuestions(qs).where((q) => q.options.length >= 2 && q.options.length <= 5).toList();
    if (level > 0) {
      final f = qs.where((q) => q.level == level).toList();
      if (f.length >= math.min(count, 3)) qs = f;
    }
    return qs;
  }

  Future<void> _start() async {
    final pool = _pool()..shuffle();
    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bu seçimde soru yok. Başka bir ders seç.'))));
      return;
    }
    final p = ProgressScope.read(context);
    final ex = Content.exam(exam ?? p.activeExam);
    final race = LiveRace(
      questions: pool.take(count).toList(),
      seconds: seconds,
      title: subject == 'wrong' ? tr('Yanlış defterim') : ex.name,
    );
    if (hostPlays) race.addHost(nick.text.trim().isEmpty ? (p.nickname.isEmpty ? tr('Ben') : p.nickname) : nick.text.trim(), avatar);
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LiveRaceHostScreen(race: race, music: music, auto: auto),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final ex = exam ?? p.activeExam;
    final subjects = Content.subjectsOf(ex);
    final pool = _pool();
    Widget chip(String label, bool on, VoidCallback tap) => ChoiceChip(
          label: Text(label),
          selected: on,
          showCheckmark: false,
          selectedColor: c.btn,
          labelStyle: TextStyle(color: on ? Colors.white : c.ink, fontWeight: FontWeight.w700),
          onSelected: (_) => setState(tap),
        );
    return Scaffold(
      appBar: AppBar(title: Text(tr('Canlı yarışma'))),
      body: PageBody(max: 900, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'yarisma',
          radius: 26,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('🏁  Arkadaşlarınla canlı yarış'), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(
              tr('Sorular herkesin ekranına aynı anda gelir. Doğru ve hızlı cevap çok puan alır, her sorudan sonra sıralama görünür. Arkadaşların uygulamayı kurmadan, karekodu okutup tarayıcıdan katılır.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.4),
            ),
          ]),
        ),
        SectionTitle(tr('Sorular')),
        SCard(
          radius: 24,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (p.exams.length > 1) ...[
              Text(tr('Sınav'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final e in p.exams)
                  chip(Content.exam(e).name, ex == e, () {
                    exam = e;
                    subject = '';
                  }),
              ]),
              const SizedBox(height: 14),
            ],
            Text(tr('Ders'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              chip(tr('Tüm dersler (karışık)'), subject.isEmpty, () => subject = ''),
              for (final s in subjects)
                if (s.topics.any((t) => t.questions.isNotEmpty)) chip(s.name, subject == s.id, () => subject = s.id),
              if (p.wrongBook.isNotEmpty) chip(tr('Yanlış defterim ({0})', [p.wrongBook.length]), subject == 'wrong', () => subject = 'wrong'),
            ]),
            const SizedBox(height: 14),
            Text(tr('Zorluk'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (v, l) in [(0, tr('Karışık')), (1, tr('Kolay')), (2, tr('Orta')), (3, tr('Zor'))]) chip(l, level == v, () => level = v),
            ]),
            const SizedBox(height: 14),
            Text(tr('Soru sayısı'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [for (final n in counts) chip('$n', count == n, () => count = n)]),
            const SizedBox(height: 14),
            Text(tr('Soru başına süre'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in times) chip(s >= 60 ? tr('{0} dk', [s ~/ 60]) + (s % 60 == 0 ? '' : ' ${s % 60}${tr('sn')}') : tr('{0} sn', [s]), seconds == s, () => seconds = s),
            ]),
            const SizedBox(height: 10),
            Text(tr('{0} uygun soru var.', [pool.length]), style: TextStyle(color: c.sub, fontSize: 12.5)),
          ]),
        ),
        SectionTitle(tr('Yarışma')),
        SCard(
          radius: 24,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _Switch(tr('Ben de yarışayım'), tr('Soruları bu ekrandan sen de cevaplarsın'), hostPlays, (v) => setState(() => hostPlays = v)),
            if (hostPlays) ...[
              TextField(controller: nick, maxLength: 18, decoration: InputDecoration(labelText: tr('Takma adın'), counterText: '')),
              const SizedBox(height: 10),
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final a in ['⭐', ...LiveRace.avatars])
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => avatar = a),
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: avatar == a ? c.accSoft : c.bg2,
                        border: Border.all(color: avatar == a ? c.btn : c.line, width: avatar == a ? 2 : 1),
                      ),
                      child: Text(a, style: const TextStyle(fontSize: 22)),
                    ),
                  ),
              ]),
              const SizedBox(height: 8),
            ],
            _Switch(tr('Müzik ve efektler'), tr('Soru müziği, doğru/yanlış sesi, kürsü melodisi'), music, (v) => setState(() => music = v)),
            _Switch(tr('Otomatik ilerle'), tr('Cevap ve sıralama birkaç saniye görünür, sonra sonraki soru gelir'), auto, (v) => setState(() => auto = v)),
          ]),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
          onPressed: pool.isEmpty ? null : _start,
          icon: const Icon(Icons.wifi_tethering_rounded),
          label: Text(tr('Yarışma odasını aç'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 12),
        Text(
          tr('İnternet gerekmez: herkes aynı Wi-Fi ağına bağlanır. Wi-Fi yoksa telefonunun hotspot\'unu (kişisel erişim noktası) aç, arkadaşların ona bağlansın. Uzaktaki arkadaşın için Düello\'yu kullan.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
      ]),
    );
  }
}

class _Switch extends StatelessWidget {
  final String title, sub;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _Switch(this.title, this.sub, this.value, this.onChanged);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      value: value,
      activeThumbColor: Colors.white,
      activeTrackColor: c.btn,
      onChanged: onChanged,
      title: Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
      subtitle: Text(sub, style: TextStyle(color: c.sub, fontSize: 12.5)),
    );
  }
}

/// Yarışma odası: kuranın ekranı (lobi → soru → cevap → sıralama → kürsü).
class LiveRaceHostScreen extends StatefulWidget {
  final LiveRace race;
  final bool music;
  final bool auto;

  /// Ekran görüntüsü aracı için: sunucu açılmaz.
  final bool offline;

  const LiveRaceHostScreen({super.key, required this.race, this.music = true, this.auto = true, this.offline = false});

  @override
  State<LiveRaceHostScreen> createState() => _LiveRaceHostScreenState();
}

class _LiveRaceHostScreenState extends State<LiveRaceHostScreen> {
  LiveRace get race => widget.race;
  late final server = LiveRaceServer(race, onChange: _changed);
  String? error;
  Timer? _tick;
  Timer? _autoNext;
  AudioPlayer? _loop;
  int _lastSec = -1;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    if (!widget.offline) _open();
    _tick = Timer.periodic(const Duration(milliseconds: 250), (_) => _onTick());
  }

  Future<void> _open() async {
    try {
      await server.start();
      if (server.addresses.isEmpty) error = tr('Wi-Fi bulunamadı. Wi-Fi\'a bağlan ya da telefonunun hotspot\'unu aç.');
    } catch (_) {
      error = tr('Yarışma odası açılamadı. Uygulamayı kapatıp yeniden dene.');
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tick?.cancel();
    _autoNext?.cancel();
    _loop?.dispose();
    server.stop();
    super.dispose();
  }

  void _changed() {
    if (!mounted) return;
    if (race.phase == LivePhase.question && race.allAnswered) _reveal();
    setState(() {});
  }

  void _onTick() {
    if (!mounted) return;
    if (race.phase == LivePhase.question) {
      final left = race.leftMs();
      final sec = (left / 1000).ceil();
      if (sec != _lastSec) {
        _lastSec = sec;
        // Son 5 saniye: süre uyarısı temasının tık sesi.
        if (widget.music && sec > 0 && sec <= 5) {
          final p = ProgressScope.read(context);
          TimeAlerts.play(p.timeAlertTheme, sec <= 3 ? 'tiksn' : 'tik', volume: p.timeAlertVolume * .8);
        }
      }
      if (left <= 0) _reveal();
      setState(() {});
    }
  }

  Future<void> _sfx(String name) async {
    if (!widget.music) return;
    try {
      final a = AudioPlayer();
      a.onPlayerComplete.first.then((_) => a.dispose()).catchError((_) {});
      await a.setReleaseMode(ReleaseMode.release);
      await a.play(AssetSource('sounds/yarisma_$name.mp3'), volume: .9);
    } catch (_) {}
  }

  Future<void> _music(bool on) async {
    if (!widget.music) return;
    try {
      if (!on) {
        await _loop?.stop();
        return;
      }
      final a = _loop ??= AudioPlayer();
      await a.setReleaseMode(ReleaseMode.loop);
      await a.play(AssetSource('sounds/yarisma_dongu.mp3'), volume: .45);
    } catch (_) {}
  }

  void _start() {
    if (race.players.isEmpty) return;
    _sfx('basla');
    race.start();
    _lastSec = -1;
    _music(true);
    setState(() {});
  }

  void _reveal() {
    if (race.phase != LivePhase.question) return;
    race.reveal();
    _music(false);
    final h = race.hostPlayer;
    if (h != null) {
      final a = h.answers[race.index];
      _sfx(a != null && a.points > 0 ? 'dogru' : 'yanlis');
      HapticFeedback.mediumImpact();
    } else {
      _sfx('dogru');
    }
    _schedule(const Duration(seconds: 5), _board);
    setState(() {});
  }

  void _board() {
    if (race.phase != LivePhase.reveal) return;
    race.board();
    _schedule(const Duration(seconds: 5), _next);
    setState(() {});
  }

  void _next() {
    _autoNext?.cancel();
    if (race.phase == LivePhase.lobby) return _start();
    race.next();
    _lastSec = -1;
    if (race.phase == LivePhase.podium) {
      _podium();
    } else {
      _music(true);
    }
    setState(() {});
  }

  void _podium() {
    _music(false);
    _sfx('podyum');
    _saveHost();
  }

  void _finishNow() {
    _autoNext?.cancel();
    race.finishNow();
    _podium();
    setState(() {});
  }

  void _schedule(Duration d, VoidCallback f) {
    _autoNext?.cancel();
    if (widget.auto) _autoNext = Timer(d, f);
  }

  /// Kuran da yarıştıysa cevapları ilerlemesine ve yanlış defterine yazılır.
  void _saveHost() {
    final h = race.hostPlayer;
    if (h == null || _saved || widget.offline) return;
    _saved = true;
    final p = ProgressScope.read(context);
    for (final e in h.answers.entries) {
      p.answer(race.questions[e.key], e.value.points > 0);
    }
  }

  void _hostAnswer(int o) {
    final h = race.hostPlayer;
    if (h == null) return;
    if (race.answer(h, o) != null) {
      HapticFeedback.selectionClick();
      _changed();
    }
  }

  Future<bool> _confirmLeave() async {
    if (race.phase == LivePhase.lobby && race.players.where((p) => !p.host).isEmpty) return true;
    if (race.phase == LivePhase.podium) return true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Yarışmadan çık')),
        content: Text(tr('Oda kapanır, katılanların bağlantısı kesilir.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Devam et'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Çık'))),
        ],
      ),
    );
    return ok == true;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final body = switch (race.phase) {
      LivePhase.lobby => _lobby(c),
      LivePhase.question || LivePhase.reveal => _question(c),
      LivePhase.board => _board2(c),
      LivePhase.podium => _podiumView(c),
    };
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) async {
        if (did) return;
        if (await _confirmLeave() && context.mounted) Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(race.phase == LivePhase.lobby ? tr('Yarışma odası') : race.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          actions: [
            if (race.phase != LivePhase.lobby && race.phase != LivePhase.podium)
              TextButton(onPressed: _finishNow, child: Text(tr('Bitir'))),
          ],
        ),
        body: SafeArea(child: body),
      ),
    );
  }

  // ---------------------------------------------------------------- lobi

  Widget _lobby(SinavColors c) {
    final wide = MediaQuery.sizeOf(context).width >= 820;
    final qr = server.qrUrl ?? (widget.offline ? 'http://192.168.1.23:47860/?p=${race.pin}' : null);
    final addr = server.urls.isNotEmpty ? server.urls.first.replaceFirst('http://', '') : (widget.offline ? '192.168.1.23:47860' : '…');
    final join = SCard(
      radius: 26,
      child: Column(children: [
        Text(tr('Katılmak için karekodu telefon kamerasıyla okut'), textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 14),
        if (qr != null)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: SizedBox.square(dimension: wide ? 240 : 200, child: CustomPaint(painter: _QrPainter(qr))),
          )
        else if (error == null)
          const Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()),
        if (error != null) Padding(padding: const EdgeInsets.all(12), child: Text(error!, textAlign: TextAlign.center, style: TextStyle(color: c.bad, fontWeight: FontWeight.w700))),
        const SizedBox(height: 14),
        Text(tr('ya da tarayıcıya yaz'), style: TextStyle(color: c.sub, fontSize: 12.5)),
        SelectableText(addr, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 10),
        Text(tr('Oyun PIN\'i'), style: TextStyle(color: c.sub, fontSize: 12.5)),
        Text('${race.pin.substring(0, 3)} ${race.pin.substring(3)}',
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: 4, color: c.accInk)),
        const SizedBox(height: 8),
        if (qr != null)
          TextButton.icon(
            onPressed: () => SharePlus.instance.share(ShareParams(text: tr('Netice Sınav yarışmasına katıl! Aynı Wi-Fi\'dayken aç: {0}  PIN: {1}', [qr, race.pin]))),
            icon: const Icon(Icons.share_rounded),
            label: Text(tr('Bağlantıyı paylaş')),
          ),
      ]),
    );
    final others = race.players.length;
    final list = SCard(
      radius: 26,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.groups_rounded, color: c.accInk),
          const SizedBox(width: 8),
          Expanded(child: Text(tr('Katılanlar ({0})', [others]), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: c.ink))),
        ]),
        const SizedBox(height: 4),
        Text(tr('{0} soru · soru başına {1} sn', [race.questions.length, race.seconds]), style: TextStyle(color: c.sub, fontSize: 12.5)),
        const SizedBox(height: 12),
        if (race.players.isEmpty)
          Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: Text(tr('Arkadaşlarının katılması bekleniyor…'), style: TextStyle(color: c.sub)))
        else
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final p in race.players)
              Chip(
                avatar: Text(p.avatar),
                label: Text(p.host ? '${p.nick} (${tr('sen')})' : p.nick, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                onDeleted: p.host ? null : () => setState(() => race.kick(p.id)),
                deleteButtonTooltipMessage: tr('Çıkar'),
              ),
          ]),
        const SizedBox(height: 16),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: race.players.isEmpty ? null : _start,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(tr('Yarışmayı başlat'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 10),
        Text(
          tr('Herkes aynı Wi-Fi ağında olmalı. Wi-Fi yoksa telefonunun hotspot\'unu aç. Bu ekran açık kaldıkça oda açıktır.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
      ]),
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: join), const SizedBox(width: 16), Expanded(child: list)])
              : Column(children: [join, const SizedBox(height: 14), list]),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- soru

  Widget _question(SinavColors c) {
    final q = race.current!;
    final reveal = race.phase == LivePhase.reveal;
    final left = race.leftMs();
    final h = race.hostPlayer;
    final mine = h?.answers[race.index];
    final dist = reveal ? race.distribution() : const <int>[];
    final maxD = dist.isEmpty ? 1 : math.max(1, dist.reduce(math.max));
    final wide = MediaQuery.sizeOf(context).width >= 820;
    final header = Row(children: [
      Pill(tr('Soru {0}/{1}', [race.index + 1, race.questions.length]), icon: Icons.quiz_outlined),
      const Spacer(),
      Pill(tr('{0}/{1} cevapladı', [race.answeredCount, race.players.length]), icon: Icons.how_to_vote_outlined),
      const SizedBox(width: 8),
      SizedBox.square(
        dimension: 54,
        child: Stack(alignment: Alignment.center, children: [
          CircularProgressIndicator(
            value: reveal ? 0 : left / race.limitMs,
            strokeWidth: 6,
            color: left < 5000 ? c.bad : c.btn,
            backgroundColor: c.line,
          ),
          if (reveal)
            Icon(Icons.check_rounded, color: c.ink)
          else
            Text('${(left / 1000).ceil()}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: c.ink)),
        ]),
      ),
    ]);
    final opts = Column(children: [
      for (var k = 0; k < q.options.length; k++)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _OptionTile(
            index: k,
            text: q.options[k],
            state: !reveal
                ? (mine == null ? _OptState.open : (mine.choice == k ? _OptState.picked : _OptState.dim))
                : (k == q.answer ? _OptState.correct : (mine?.choice == k ? _OptState.wrongPick : _OptState.dim)),
            count: reveal ? dist[k] : null,
            ratio: reveal ? dist[k] / maxD : null,
            onTap: !reveal && h != null && mine == null ? () => _hostAnswer(k) : null,
          ),
        ),
    ]);
    final qcard = SCard(
      radius: 24,
      padding: const EdgeInsets.all(20),
      child: Text(q.text, style: TextStyle(fontSize: wide ? 24 : 19, fontWeight: FontWeight.w700, height: 1.45, color: c.ink)),
    );
    final after = <Widget>[
      if (reveal && h != null)
        _ResultBanner(points: mine?.points ?? 0, answered: mine != null, streak: h.streak),
      if (reveal && q.explanation.isNotEmpty)
        SCard(
          radius: 20,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.lightbulb_outline_rounded, color: c.accInk),
            const SizedBox(width: 10),
            Expanded(child: Text(q.explanation, style: TextStyle(color: c.ink, height: 1.45))),
          ]),
        ),
      if (reveal)
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          onPressed: _board,
          icon: const Icon(Icons.leaderboard_rounded),
          label: Text(tr('Sıralama')),
        )
      else if (h == null || mine != null)
        OutlinedButton(onPressed: _reveal, child: Text(tr('Süreyi bitir, cevabı göster'))),
    ];
    return ListView(padding: const EdgeInsets.all(16), children: [
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            header,
            const SizedBox(height: 12),
            if (wide)
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [qcard, for (final w in after) Padding(padding: const EdgeInsets.only(top: 12), child: w)])),
                const SizedBox(width: 16),
                Expanded(child: opts),
              ])
            else ...[
              qcard,
              const SizedBox(height: 12),
              opts,
              for (final w in after) Padding(padding: const EdgeInsets.only(top: 4, bottom: 8), child: w),
            ],
          ]),
        ),
      ),
    ]);
  }

  // ---------------------------------------------------------------- sıralama

  Widget _board2(SinavColors c) {
    final r = race.ranking();
    return ListView(padding: const EdgeInsets.all(16), children: [
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('Sıralama'), textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('Soru {0}/{1} sonrası', [race.index + 1, race.questions.length]), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
            const SizedBox(height: 14),
            for (var k = 0; k < math.min(r.length, 10); k++) _RankRow(rank: k + 1, player: r[k], highlight: r[k].host),
            if (r.length > 10 && race.hostPlayer != null && race.rankOf(race.hostPlayer!) > 10)
              _RankRow(rank: race.rankOf(race.hostPlayer!), player: race.hostPlayer!, highlight: true),
            const SizedBox(height: 14),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _next,
              icon: Icon(race.isLast ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded),
              label: Text(race.isLast ? tr('Kürsüyü göster') : tr('Sonraki soru')),
            ),
          ]),
        ),
      ),
    ]);
  }

  // ---------------------------------------------------------------- kürsü

  Widget _podiumView(SinavColors c) {
    final r = race.ranking();
    final h = race.hostPlayer;
    Widget step(int place, double height) {
      final p = place <= r.length ? r[place - 1] : null;
      final colors = [const Color(0xFFF59E0B), const Color(0xFF94A3B8), const Color(0xFFB45309)];
      return Expanded(
        child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
          if (p != null) ...[
            Text(p.avatar, style: const TextStyle(fontSize: 36)),
            Text(p.nick, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            Text('${p.score}', style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
          ],
          Container(
            height: height,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(color: colors[place - 1], borderRadius: const BorderRadius.vertical(top: Radius.circular(14))),
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 8),
            child: Text('$place', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
          ),
        ]),
      );
    }

    final wrongs = h == null ? const <int>[] : [for (var k = 0; k < race.questions.length; k++) if ((h.answers[k]?.points ?? 0) == 0) k];
    return ListView(padding: const EdgeInsets.all(16), children: [
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('🏆 Kazanan: {0}', [r.isEmpty ? '–' : r.first.nick]),
                textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: c.ink)),
            const SizedBox(height: 16),
            SizedBox(height: 250, child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [step(2, 110), step(1, 150), step(3, 80)])),
            const SizedBox(height: 16),
            SCard(
              radius: 22,
              child: Column(children: [
                for (var k = 0; k < r.length; k++) _RankRow(rank: k + 1, player: r[k], highlight: r[k].host, flat: true, total: race.questions.length),
              ]),
            ),
            if (h != null) ...[
              SectionTitle(tr('Yanlışlarını gözden geçir')),
              if (wrongs.isEmpty)
                SCard(child: Text(tr('Hepsi doğru, harika!'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)))
              else
                for (final k in wrongs) _ReviewCard(no: k + 1, q: race.questions[k], mine: h.answers[k]?.choice),
              if (wrongs.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(tr('Yanlış ve boş bıraktığın sorular yanlış defterine eklendi.'), style: TextStyle(color: c.sub, fontSize: 12.5)),
                ),
            ],
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => SharePlus.instance.share(ShareParams(text: _shareText(r))),
                  icon: const Icon(Icons.share_rounded),
                  label: Text(tr('Sonucu paylaş')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(tr('Yeni yarışma')),
                ),
              ),
            ]),
            const SizedBox(height: 10),
            Text(tr('Katılanlar kendi telefonlarında yanlışlarını ve çözümlerini görür.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 12.5)),
          ]),
        ),
      ),
    ]);
  }

  String _shareText(List<LivePlayer> r) {
    final b = StringBuffer(tr('Netice Sınav canlı yarışma · {0}', [race.title]))..writeln();
    for (var k = 0; k < math.min(r.length, 10); k++) {
      b.writeln('${k + 1}. ${r[k].avatar} ${r[k].nick} · ${r[k].score}');
    }
    b.write('https://www.neticeoptik.com/sinav');
    return b.toString();
  }
}

enum _OptState { open, picked, dim, correct, wrongPick }

class _OptionTile extends StatelessWidget {
  final int index;
  final String text;
  final _OptState state;
  final int? count;
  final double? ratio;
  final VoidCallback? onTap;
  const _OptionTile({required this.index, required this.text, required this.state, this.count, this.ratio, this.onTap});

  @override
  Widget build(BuildContext context) {
    final base = liveOptionColors[index % liveOptionColors.length];
    final correct = state == _OptState.correct;
    final color = correct ? const Color(0xFF059669) : base;
    final dim = state == _OptState.dim || (state == _OptState.wrongPick);
    return Opacity(
      opacity: dim ? (state == _OptState.wrongPick ? .75 : .4) : 1,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 64),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: correct
                  ? Border.all(color: const Color(0xFFA7F3D0), width: 3)
                  : state == _OptState.picked
                      ? Border.all(color: Colors.white, width: 3)
                      : state == _OptState.wrongPick
                          ? Border.all(color: const Color(0xFFFCA5A5), width: 3)
                          : null,
            ),
            child: Row(children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: .22), borderRadius: BorderRadius.circular(10)),
                child: Text('ABCDE'[index], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16.5, height: 1.3))),
              if (correct) const Icon(Icons.check_circle_rounded, color: Colors.white),
              if (state == _OptState.wrongPick) const Icon(Icons.cancel_rounded, color: Colors.white),
              if (count != null) ...[
                const SizedBox(width: 10),
                SizedBox(
                  width: 70,
                  child: Row(children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(value: ratio, minHeight: 8, color: Colors.white, backgroundColor: Colors.white.withValues(alpha: .25)),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text('$count', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                  ]),
                ),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

class _ResultBanner extends StatelessWidget {
  final int points;
  final bool answered;
  final int streak;
  const _ResultBanner({required this.points, required this.answered, required this.streak});

  @override
  Widget build(BuildContext context) {
    final ok = points > 0;
    final colors = ok ? const [Color(0xFF059669), Color(0xFF047857)] : (answered ? const [Color(0xFFB91C1C), Color(0xFF7F1D1D)] : const [Color(0xFF334155), Color(0xFF1E293B)]);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Text(ok ? '🎉' : (answered ? '😕' : '⏰'), style: const TextStyle(fontSize: 30)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ok ? tr('Doğru!') : (answered ? tr('Yanlış') : tr('Süre doldu')),
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
            if (ok && streak > 1) Text(tr('🔥 {0} doğru üst üste', [streak]), style: const TextStyle(color: Colors.white)),
          ]),
        ),
        Text('+$points', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
      ]),
    );
  }
}

class _RankRow extends StatelessWidget {
  final int rank;
  final LivePlayer player;
  final bool highlight;
  final bool flat;
  final int? total;
  const _RankRow({required this.rank, required this.player, this.highlight = false, this.flat = false, this.total});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final move = player.prevRank == 0 ? 0 : player.prevRank - rank;
    final row = Row(children: [
      SizedBox(width: 30, child: Text('$rank', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: c.sub))),
      Text(player.avatar, style: const TextStyle(fontSize: 24)),
      const SizedBox(width: 10),
      Expanded(
        child: Text(player.host ? '${player.nick} (${tr('sen')})' : player.nick,
            maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
      ),
      if (total != null) Text('✔ ${player.correct}/$total   ', style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      if (!flat && move != 0)
        Icon(move > 0 ? Icons.arrow_drop_up_rounded : Icons.arrow_drop_down_rounded, color: move > 0 ? c.good : c.bad, size: 28),
      if (!flat && player.streak > 1) Text('🔥${player.streak} ', style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      Text('${player.score}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: c.accInk)),
    ]);
    if (flat) return Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: row);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: highlight ? c.accSoft : c.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: highlight ? c.btn : c.line),
      ),
      child: row,
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final int no;
  final Question q;
  final int? mine;
  const _ReviewCard({required this.no, required this.q, required this.mine});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        radius: 20,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$no. ${q.text}', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink, height: 1.4)),
          const SizedBox(height: 8),
          for (var k = 0; k < q.options.length; k++)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: k == q.answer ? const Color(0xFF059669) : c.bg2,
                border: k == mine && k != q.answer ? Border.all(color: c.bad, width: 2) : null,
              ),
              child: Text(
                '${'ABCDE'[k]}) ${q.options[k]}${k == q.answer ? '  ✓' : ''}${k == mine && k != q.answer ? '  · ${tr('senin cevabın')}' : ''}',
                style: TextStyle(color: k == q.answer ? Colors.white : c.ink, fontWeight: k == q.answer ? FontWeight.w800 : FontWeight.w500),
              ),
            ),
          if (mine == null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(tr('Boş bıraktın'), style: TextStyle(color: c.sub))),
          if (q.explanation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(q.explanation, style: TextStyle(color: c.sub, height: 1.45)),
          ],
        ]),
      ),
    );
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
    final paint = Paint()..color = const Color(0xFF0B1C2C);
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        if (img.isDark(y, x)) canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell + .5, cell + .5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter o) => o.data != data;
}
