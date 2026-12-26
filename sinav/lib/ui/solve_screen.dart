import 'package:material_ui/material_ui.dart';

import '../core/ai.dart';
import '../core/content.dart';
import '../core/models.dart';
import '../core/pro.dart';
import '../core/progress.dart';
import '../core/solve.dart';
import '../l10n/l10n.dart';
import 'pro_screen.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'soru_sayisi.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

/// Netice Çözüm Yöntemi ekranı ("Çözüm yolu").
///
/// Öğrenci cevabı hemen görmez; önce soruyu anlar, kademeli ipucu alır ve
/// kendisi dener. Sonra adım adım çözüm, şık şık inceleme, konu hatırlatması,
/// benzer soru ve "Neden yanlış yaptım?" gelir. Telefonda tek sütun,
/// bilgisayarda iki sütun.
class SolveScreen extends StatefulWidget {
  final Question q;

  /// Öğrencinin işaretlediği şık (boş bıraktıysa ya da bilinmiyorsa null).
  final int? chosen;

  /// Yanlış defterinde öğrencinin işaretlediği şık bilinmez.
  final bool knownChoice;

  /// Cevap gizli başlasın mı? (soru henüz çözülmeden "Takıldım" denince ya da
  /// defterden "Yeniden çöz" ile açılınca)
  final bool hideAnswer;

  const SolveScreen({super.key, required this.q, this.chosen, this.knownChoice = true, this.hideAnswer = false});

  static Future<void> open(BuildContext context, Question q, int? chosen, {bool knownChoice = true, bool hideAnswer = false}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => SolveScreen(q: q, chosen: chosen, knownChoice: knownChoice, hideAnswer: hideAnswer)));

  @override
  State<SolveScreen> createState() => _SolveScreenState();
}

class _SolveScreenState extends State<SolveScreen> {
  late SolvePlan plan;
  late bool revealed = !widget.hideAnswer;
  int hintLevel = 0;
  int? tryChoice;
  final Set<int> triedWrong = {};
  bool selfSolved = false;
  int stepsShown = 1;

  /// Yapay zekâ anlatımları (biçime göre) ve gösterilen biçim.
  final Map<SolveMode, AiSolution> ai = {};
  final Set<SolveMode> fromBook = {};
  SolveMode shownMode = SolveMode.full;
  SolveMode? loading;
  AiError? error;
  AiAnswer? lastAnswer;

  final _keys = List.generate(7, (_) => GlobalKey());

  Question get q => widget.q;
  AiSolution? get sol => ai[shownMode];

  @override
  void initState() {
    super.initState();
    final book = SolutionBook.instance;
    book.load().then((_) {
      if (!mounted) return;
      for (final m in SolveMode.values) {
        final e = book.get(q.id, m.name);
        if (e != null) {
          ai[m] = AiSolution(e.data);
          fromBook.add(m);
        }
      }
      if (ai.isNotEmpty) {
        shownMode = ai.containsKey(SolveMode.full) ? SolveMode.full : ai.keys.first;
        setState(() {});
        return;
      }
      final p = ProgressScope.read(context);
      // Denemede kendiliğinden açılmaz: aylık yapay zekâ hakkı farkında olmadan bitmesin.
      final auto = p.solveAuto ?? SinavPro.instance.paid;
      if (auto && revealed) _ask(SolveMode.full);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    plan = SolvePlan.of(q, chosen: widget.chosen, solvedIds: ProgressScope.read(context).selfSolved);
  }

  Future<void> _ask(SolveMode m) async {
    if (m.proOnly && !SinavPro.instance.isPro) {
      _proSheet();
      return;
    }
    if (ai.containsKey(m)) {
      setState(() => shownMode = m);
      return;
    }
    setState(() {
      loading = m;
      error = null;
    });
    try {
      final (s, a) = await SolveAi.solve(ProgressScope.read(context), q, widget.knownChoice ? widget.chosen : null, m);
      if (!mounted) return;
      SolutionBook.instance.put(q.id, m, s.data);
      setState(() {
        ai[m] = s;
        shownMode = m;
        lastAnswer = a;
        if (revealed) stepsShown = 1;
      });
    } on AiError catch (e) {
      if (mounted) setState(() => error = e);
    } finally {
      if (mounted) setState(() => loading = null);
    }
  }

  void _hint() {
    if (hintLevel >= _hints.length) return;
    ProgressScope.read(context).useHint();
    setState(() {
      hintLevel++;
      if (tryChoice != null && _eliminated.contains(tryChoice)) tryChoice = null;
    });
  }

  void _try(int o) {
    if (selfSolved || _eliminated.contains(o) || triedWrong.contains(o)) return;
    setState(() => tryChoice = o);
    if (o == q.answer) {
      ProgressScope.read(context).markSelfSolved(q.id);
      setState(() {
        selfSolved = true;
        revealed = true;
      });
    } else {
      setState(() => triedWrong.add(o));
    }
  }

  void _reveal() => setState(() => revealed = true);

  /// İpuçları: yapay zekâ anlatımı geldiyse onun ipuçları (eleme basamakları korunur).
  List<SolveHint> get _hints {
    final off = plan.hints;
    final aiH = sol?.list('hints') ?? const [];
    if (aiH.length < 2) return off;
    return [
      for (var i = 0; i < off.length; i++)
        if (i < aiH.length) SolveHint(off[i].title, aiH[i], eliminate: off[i].eliminate) else off[i],
    ];
  }

  Set<int> get _eliminated => {for (final h in _hints.take(hintLevel)) ...h.eliminate};

  void _proSheet() {
    showModalBottomSheet(context: context, showDragHandle: true, isScrollControlled: true, builder: (_) => const _ProPitch(sheet: true));
  }

  void _jump(int i) {
    final ctx = _keys[i].currentContext;
    if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), alignment: .05);
  }

  void _methodInfo() {
    final c = context.c;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Netice Çözüm Yöntemi'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink)),
            const SizedBox(height: 6),
            Text(tr('Cevabı ezberlemek yerine yolu öğren. Her soruda aynı yedi adım, sınavda da aynı düzen.'), style: TextStyle(color: c.sub, height: 1.45)),
            const SizedBox(height: 14),
            for (final (i, (t, d)) in _phases.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  CircleAvatar(radius: 13, backgroundColor: c.em, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12))),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text(d, style: TextStyle(color: c.sub, height: 1.4)),
                    ]),
                  ),
                ]),
              ),
          ]),
        ),
      ),
    );
  }

  static List<(String, String)> get _phases => [
        (tr('Anla'), tr('Soru türünü, ne sorulduğunu ve kilit sözcükleri bul.')),
        (tr('İpucu al'), tr('Cevabı görmeden önce kademeli ipucu: yön, bilgi, eleme.')),
        (tr('Kendin dene'), tr('İpucuyla yeniden dene; kendin bulduğun cevap kalıcı olur.')),
        (tr('Adım adım çöz'), tr('Çözümü adım adım aç, her adımı anlayarak ilerle.')),
        (tr('Şıkları incele'), tr('Her şık neden doğru ya da yanlış; düştüğün tuzak ne?')),
        (tr('Konuyu hatırla'), tr('İlgili kural, hap bilgi ve sınav taktiği.')),
        (tr('Pekiştir'), tr('Benzer soruları çöz, hatanın türünü işaretle.')),
      ];

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final wide = MediaQuery.sizeOf(context).width >= 1000;
    final mistake = revealed && (widget.knownChoice ? widget.chosen != q.answer : true) ? _mistakeCard() : null;
    final pitch = SinavPro.instance.isPro ? null : const _ProPitch();
    final left = <Widget>[
      _section(0, _understand()),
      if (!revealed || hintLevel > 0) _section(1, _hintCard()),
      if (!revealed) _section(2, _tryCard()),
      if (selfSolved) _selfSolvedBanner(),
      _aiCard(),
      // Bilgisayarda sol sütun boş kalmasın: hata türü ve Pro tanıtımı solda.
      if (wide) ...[?mistake, ?pitch],
    ];
    final right = <Widget>[
      if (!revealed) _locked() else ...[
        _section(3, _stepsCard()),
        _section(4, _optionsCard()),
        _section(5, _rememberCard()),
        _section(6, _practiceCard()),
      ],
      if (!wide) ...[?mistake, ?pitch],
    ];
    return Scaffold(
      appBar: AppBar(
        title: FitText(tr('Çözüm yolu'), maxLines: 2),
        actions: [IconButton(tooltip: tr('Netice Çözüm Yöntemi'), onPressed: _methodInfo, icon: const Icon(Icons.info_outline_rounded))],
      ),
      body: Column(children: [
        _MethodStrip(done: _done, onTap: _jump),
        Expanded(
          child: wide
              ? SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1320),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(flex: 5, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left)),
                        const SizedBox(width: 18),
                        Expanded(flex: 6, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right)),
                      ]),
                    ),
                  ),
                )
              : PageBody(max: 760, children: [...left, ...right]),
        ),
      ]),
      backgroundColor: c.bg,
    );
  }

  /// Hangi adımlar tamam (şerit için).
  List<bool> get _done => [
        true,
        hintLevel > 0,
        selfSolved || triedWrong.isNotEmpty,
        revealed && (stepsShown >= _steps.length),
        revealed && sol != null,
        revealed,
        ProgressScope.of(context).mistakes.containsKey(q.id),
      ];

  Widget _section(int i, Widget child) => KeyedSubtree(key: _keys[i], child: Padding(padding: const EdgeInsets.only(bottom: 12), child: child));

  // ——————————————————————————————————— 1 Anla

  Widget _understand() {
    final c = context.c;
    final s = sol;
    final keys = {...plan.keyWords, ...?s?.list('key_words')}.where((k) => q.text.toLowerCase().contains(k.toLowerCase())).toList();
    return _Phase(
      n: 1,
      icon: Icons.search_rounded,
      title: tr('Anla: ne soruluyor?'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 6, runSpacing: 6, children: [
          Pill(s?.s('question_type').isNotEmpty == true ? s!.s('question_type') : plan.kind.label, icon: Icons.category_outlined),
          if (plan.topic != null) Pill(plan.topic!.title, bg: c.emSoft, fg: c.em, icon: Icons.menu_book_outlined),
          Pill(switch (q.level) { 1 => tr('Kolay'), 3 => tr('Zor'), _ => tr('Orta') }, bg: c.bg2, fg: c.sub),
        ]),
        const SizedBox(height: 12),
        _Highlighted(text: q.text, keys: keys),
        const SizedBox(height: 10),
        if (revealed)
          for (var i = 0; i < q.options.length; i++)
          _OptionLine(
            letter: SolvePlan.letter(i),
            text: q.options[i],
            state: revealed
                ? (i == q.answer ? _OptState.correct : (widget.knownChoice && i == widget.chosen ? _OptState.wrong : _OptState.plain))
                : _OptState.plain,
          ),
        if (revealed && widget.knownChoice) ...[
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, children: [
            Pill(tr('Doğru: {0}', [SolvePlan.letter(q.answer)]), bg: c.em, fg: Colors.white, icon: Icons.check_rounded),
            Pill(widget.chosen == null ? tr('Boş bıraktın') : tr('Senin: {0}', [SolvePlan.letter(widget.chosen!)]), bg: c.accSoft, fg: c.accInk),
          ]),
        ],
        const SizedBox(height: 12),
        _Label(Icons.help_outline_rounded, tr('Ne soruluyor?')),
        Text(
          s?.s('asked').isNotEmpty == true
              ? s!.s('asked')
              : plan.kind == QKind.negative
                  ? tr('Soru kökü olumsuz: doğru olanı değil, yanlış ya da olmayanı arıyorsun.')
                  : plan.kind.method.first,
          style: TextStyle(color: c.ink, height: 1.45),
        ),
        if (s != null && s.list('given').isNotEmpty) ...[
          const SizedBox(height: 10),
          _Label(Icons.list_alt_rounded, tr('Verilenler')),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final g in s.list('given')) Pill(g, bg: c.bg2, fg: c.ink)]),
        ],
        const SizedBox(height: 10),
        _Label(Icons.route_outlined, tr('Yöntem')),
        if (s != null && s.s('strategy').isNotEmpty)
          Text(s.s('strategy'), style: TextStyle(color: c.ink, height: 1.45))
        else
          _Numbered(plan.kind.method),
      ]),
    );
  }

  // ——————————————————————————————————— 2 İpucu

  Widget _hintCard() {
    final c = context.c;
    final hints = _hints;
    return _Phase(
      n: 2,
      icon: Icons.tips_and_updates_outlined,
      title: tr('İpucu al'),
      subtitle: tr('Cevabı söylemeden yol gösterir'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final h in hints.take(hintLevel))
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(h.title, style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk)),
              const SizedBox(height: 4),
              Text(h.text, style: TextStyle(color: c.ink, height: 1.45)),
            ]),
          ),
        if (hintLevel < hints.length && !revealed)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.tonalIcon(
              onPressed: _hint,
              icon: const Icon(Icons.lightbulb_outline_rounded),
              label: Text(hintLevel == 0 ? tr('İpucu al ({0}/{1})', [1, hints.length]) : tr('Bir ipucu daha ({0}/{1})', [hintLevel + 1, hints.length])),
            ),
          )
        else if (!revealed)
          Text(tr('Tüm ipuçlarını aldın. Şimdi dene ya da çözümü aç.'), style: TextStyle(color: c.sub)),
      ]),
    );
  }

  // ——————————————————————————————————— 3 Dene

  Widget _tryCard() {
    final c = context.c;
    final elim = _eliminated;
    return _Phase(
      n: 3,
      icon: Icons.touch_app_outlined,
      title: tr('Kendin dene'),
      subtitle: tr('Kendi bulduğun cevap kalıcı olur'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _TryOption(
              letter: SolvePlan.letter(i),
              text: q.options[i],
              out: elim.contains(i),
              wrong: triedWrong.contains(i),
              onTap: () => _try(i),
            ),
          ),
        if (triedWrong.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(tr('Olmadı. Bir ipucu daha al ya da yöntemi yeniden oku.'), style: TextStyle(color: c.bad, fontWeight: FontWeight.w700)),
          ),
        Wrap(spacing: 8, runSpacing: 8, children: [
          if (hintLevel < _hints.length) OutlinedButton.icon(onPressed: _hint, icon: const Icon(Icons.lightbulb_outline_rounded), label: Text(tr('İpucu al'))),
          TextButton.icon(onPressed: _reveal, icon: const Icon(Icons.visibility_outlined), label: Text(tr('Çözümü göster'))),
        ]),
      ]),
    );
  }

  Widget _selfSolvedBanner() {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: c.em, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              hintLevel == 0 ? tr('Harika! İpucusuz kendin buldun.') : tr('Harika! {0} ipucuyla kendin buldun. Şimdi yolu adım adım pekiştir.', [hintLevel]),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, height: 1.35),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _locked() {
    final c = context.c;
    return SCard(
      child: Column(children: [
        Icon(Icons.lock_outline_rounded, color: c.mute, size: 34),
        const SizedBox(height: 8),
        Text(tr('Çözüm, sen deneyene kadar kapalı'), textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 4),
        Text(tr('Önce ipucu al ve dene. Takılırsan çözümü hemen açabilirsin.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 10),
        FilledButton.icon(onPressed: _reveal, icon: const Icon(Icons.visibility_outlined), label: Text(tr('Çözümü göster'))),
      ]),
    );
  }

  // ——————————————————————————————————— Yapay zekâ öğretmen

  Widget _aiCard() {
    final c = context.c;
    final pro = SinavPro.instance.isPro;
    final p = ProgressScope.of(context);
    final auto = p.solveAuto ?? SinavPro.instance.paid;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(colors: [c.hero1, c.hero2], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.auto_awesome_rounded, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(tr('Yapay zekâ öğretmen'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16))),
            if (pro) const _ProBadge(),
          ]),
          const SizedBox(height: 4),
          Text(tr('Bu soruyu sana özel anlatır: adımlar, şık şık inceleme, tuzak, sınav taktiği ve yeni bir benzer soru.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.4)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final m in SolveMode.values)
              _ModeButton(
                mode: m,
                selected: shownMode == m && ai.containsKey(m),
                ready: ai.containsKey(m),
                locked: m.proOnly && !pro,
                busy: loading == m,
                onTap: loading != null ? null : () => _ask(m),
              ),
          ]),
          if (loading != null) ...[
            const SizedBox(height: 10),
            Row(children: [
              const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white)),
              const SizedBox(width: 10),
              Expanded(child: Text(tr('Öğretmen soruyu inceliyor...'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
            ]),
          ],
          if (error != null) ...[
            const SizedBox(height: 10),
            Text(error!.message, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, height: 1.4)),
          ],
          if (sol != null) ...[
            const SizedBox(height: 10),
            Text(
              fromBook.contains(shownMode)
                  ? tr('Çözüm defterinden açıldı; hak harcanmadı.')
                  : (lastAnswer?.data['cached'] == true
                      ? tr('Hazır çözüm; hak harcanmadı.')
                      : (lastAnswer != null && lastAnswer!.limit > 0 ? tr('Bu ay {0}/{1} hak kullanıldı.', [lastAnswer!.used, lastAnswer!.limit]) : '')),
              style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12),
            ),
          ],
          const SizedBox(height: 6),
          InkWell(
            onTap: () => p.setSolveAuto(!auto),
            child: Row(children: [
              Icon(auto ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 6),
              Expanded(child: Text(tr('Çözüm açılınca öğretmen anlatımı kendiliğinden gelsin'), style: const TextStyle(color: Colors.white, fontSize: 12.5))),
            ]),
          ),
        ]),
      ),
    );
  }

  // ——————————————————————————————————— 4 Adım adım

  List<(String, String)> get _steps {
    final s = sol;
    if (s != null && s.steps.isNotEmpty) return s.steps;
    return [for (final x in plan.steps) ('', x)];
  }

  Widget _stepsCard() {
    final c = context.c;
    final steps = _steps;
    final shown = stepsShown.clamp(1, steps.length);
    return _Phase(
      n: 4,
      icon: Icons.format_list_numbered_rounded,
      title: tr('Adım adım çözüm'),
      subtitle: sol == null ? tr('Kitapçık açıklamasından') : shownMode.label,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < shown; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Column(children: [
                CircleAvatar(radius: 13, backgroundColor: c.em, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800))),
                if (i < shown - 1) Container(width: 2, height: 26, color: c.em.withValues(alpha: .35)),
              ]),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (steps[i].$1.isNotEmpty) Text(steps[i].$1, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  SelectableText(steps[i].$2, style: TextStyle(color: c.ink, height: 1.5)),
                ]),
              ),
            ]),
          ),
        if (shown < steps.length)
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilledButton.icon(onPressed: () => setState(() => stepsShown = shown + 1), icon: const Icon(Icons.arrow_downward_rounded), label: Text(tr('Sonraki adım ({0}/{1})', [shown + 1, steps.length]))),
            TextButton(onPressed: () => setState(() => stepsShown = steps.length), child: Text(tr('Hepsini göster'))),
          ])
        else if (sol != null && sol!.s('check').isNotEmpty)
          _Tip(icon: Icons.fact_check_outlined, title: tr('Kontrol et'), text: sol!.s('check')),
        if (sol == null && shown >= steps.length)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(tr('Daha ayrıntılı anlatım için yukarıdaki yapay zekâ öğretmeni kullan.'), style: TextStyle(color: c.sub, fontSize: 12.5)),
          ),
      ]),
    );
  }

  // ——————————————————————————————————— 5 Şıklar

  Widget _optionsCard() {
    final c = context.c;
    final s = sol;
    final opts = s?.options ?? const [];
    final chosen = widget.knownChoice ? widget.chosen : null;
    return _Phase(
      n: 5,
      icon: Icons.rule_rounded,
      title: tr('Şıkları incele'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (opts.isNotEmpty)
          for (final (i, (l, ok, why)) in opts.indexed)
            if (i < q.options.length)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ok ? c.emSoft : (i == chosen ? c.bad.withValues(alpha: .10) : c.bg2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: ok ? c.em : (i == chosen ? c.bad : c.mute),
                    child: Text(l, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text.rich(TextSpan(children: [
                      TextSpan(text: '${q.options[i]}\n', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                      TextSpan(text: why, style: TextStyle(color: c.sub, height: 1.4)),
                    ])),
                  ),
                  Icon(ok ? Icons.check_circle_rounded : Icons.cancel_outlined, size: 18, color: ok ? c.em : c.mute),
                ]),
              )
        else ...[
          _OptionLine(letter: SolvePlan.letter(q.answer), text: q.options[q.answer], state: _OptState.correct),
          if (chosen != null && chosen != q.answer) _OptionLine(letter: SolvePlan.letter(chosen), text: q.options[chosen], state: _OptState.wrong),
          if (q.explanation.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: Text(q.explanation, style: TextStyle(color: c.sub, height: 1.45))),
          const SizedBox(height: 6),
          Text(tr('Her şıkkın tek tek incelemesi yapay zekâ öğretmen anlatımında.'), style: TextStyle(color: c.mute, fontSize: 12.5)),
        ],
        if (s != null && s.s('misconception').isNotEmpty)
          _Tip(icon: Icons.psychology_alt_outlined, title: chosen != null && chosen != q.answer ? tr('Neden {0} şıkkına kaydın?', [SolvePlan.letter(chosen)]) : tr('Sık yapılan yanlış'), text: s.s('misconception')),
        _Tip(icon: Icons.warning_amber_rounded, title: tr('Bu soru türünün tuzağı'), text: s?.s('trap').isNotEmpty == true ? s!.s('trap') : plan.kind.trap),
        if (s != null && s.s('note').isNotEmpty) _Tip(icon: Icons.info_outline_rounded, title: tr('Not'), text: s.s('note')),
      ]),
    );
  }

  // ——————————————————————————————————— 6 Hatırla

  Widget _rememberCard() {
    final s = sol;
    final topic = plan.topic;
    return _Phase(
      n: 6,
      icon: Icons.lightbulb_outline_rounded,
      title: tr('Konuyu hatırla'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (s != null && s.s('remember').isNotEmpty) _Tip(icon: Icons.bookmark_added_outlined, title: tr('Aklında tut'), text: s.s('remember'), strong: true),
        if (plan.related.isNotEmpty) ...[
          _Label(Icons.menu_book_outlined, tr('Konudan ilgili bilgiler')),
          _Bullets(plan.related),
        ] else if (topic != null && topic.mustKnow.isNotEmpty) ...[
          _Label(Icons.menu_book_outlined, tr('Bu konuda sınavda çıkanlar')),
          _Bullets(topic.mustKnow.take(4).toList()),
        ],
        if (s != null && s.s('exam_tip').isNotEmpty) _Tip(icon: Icons.timer_outlined, title: tr('Sınav taktiği'), text: s.s('exam_tip')),
        if (topic != null) ...[
          const SizedBox(height: 6),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: topic))),
              icon: const Icon(Icons.auto_stories_outlined),
              label: Text(tr('Konu anlatımını aç')),
            ),
          ),
        ],
      ]),
    );
  }

  // ——————————————————————————————————— 7 Pekiştir

  Widget _practiceCard() {
    final c = context.c;
    final s = sol;
    final aiQ = s?.similar;
    final topic = plan.topic;
    return _Phase(
      n: 7,
      icon: Icons.fitness_center_rounded,
      title: tr('Pekiştir: benzer sorular'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (aiQ != null) _MiniQuestion(label: tr('Öğretmenin yeni sorusu'), text: aiQ.$1, options: aiQ.$2, answer: aiQ.$3, explanation: aiQ.$4),
        for (final (i, x) in plan.similar.indexed)
          _MiniQuestion(
            label: tr('Benzer soru {0}', [i + 1]),
            text: x.text,
            options: x.options,
            answer: x.answer,
            explanation: x.explanation,
            onAnswered: (ok) => ProgressScope.read(context).answer(x, ok),
            onSolve: () => SolveScreen.open(context, x, null, knownChoice: false, hideAnswer: true),
          ),
        if (plan.similar.isEmpty && aiQ == null) Text(tr('Bu konuda başka soru yok.'), style: TextStyle(color: c.sub)),
        if (topic != null && topic.questions.length > 1)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.icon(
              onPressed: () async {
                final p = ProgressScope.read(context);
                final list = [...topic.questions]..shuffle();
                final nav = Navigator.of(context);
                final n = await soruSayisiSor(context, title: topic.title, enFazla: list.length, varsayilan: 10);
                if (n == null || !nav.mounted) return;
                nav.push(MaterialPageRoute(
                  builder: (_) => QuizScreen(title: topic.title, examId: p.activeExam, questions: list.take(n).toList(), mode: QuizMode.practice),
                ));
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(tr('Bu konudan test çöz')),
            ),
          ),
      ]),
    );
  }

  // ——————————————————————————————————— Neden yanlış yaptım?

  Widget _mistakeCard() {
    final c = context.c;
    final p = ProgressScope.of(context);
    final cur = MistakeKind.byId(p.mistakes[q.id]);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _Phase(
        n: 0,
        icon: Icons.manage_search_rounded,
        title: tr('Neden yanlış yaptım?'),
        subtitle: tr('Hatanın türünü seç; çalışma önerin ona göre değişir'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final m in MistakeKind.values)
              _Chip(
                label: m.label,
                selected: cur == m,
                onTap: () => p.setMistake(q.id, cur == m ? null : m.id),
              ),
          ]),
          if (cur != null) ...[
            const SizedBox(height: 10),
            _Tip(icon: Icons.directions_rounded, title: tr('Önerimiz'), text: cur.advice, strong: true),
          ],
          const SizedBox(height: 4),
          Text(tr('Hata türlerinin özeti Defter ekranında.'), style: TextStyle(color: c.mute, fontSize: 12)),
        ]),
      ),
    );
  }
}

// =============================================================================
// Parçalar
// =============================================================================

/// Üstte 7 adımlı yöntem şeridi.
class _MethodStrip extends StatelessWidget {
  final List<bool> done;
  final void Function(int) onTap;
  const _MethodStrip({required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final names = [tr('Anla'), tr('İpucu'), tr('Dene'), tr('Çöz'), tr('İncele'), tr('Hatırla'), tr('Pekiştir')];
    return Container(
      height: 54,
      decoration: BoxDecoration(color: c.bg2, border: Border(bottom: BorderSide(color: c.line))),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        itemCount: names.length,
        separatorBuilder: (_, _) => Icon(Icons.chevron_right_rounded, size: 18, color: c.mute),
        itemBuilder: (_, i) {
          final d = i < done.length && done[i];
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => onTap(i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: d ? c.em : c.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: d ? c.em : c.line)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('${i + 1}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: d ? Colors.white : c.accInk)),
                const SizedBox(width: 5),
                Text(names[i], style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: d ? Colors.white : c.ink)),
              ]),
            ),
          );
        },
      ),
    );
  }
}

/// Numaralı adım kartı.
class _Phase extends StatelessWidget {
  final int n;
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget child;
  const _Phase({required this.n, required this.icon, required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c.em, borderRadius: BorderRadius.circular(11)),
            child: n > 0 ? Text('$n', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)) : Icon(icon, color: Colors.white, size: 19),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15.5, color: c.ink)),
              if (subtitle != null) Text(subtitle!, style: TextStyle(color: c.sub, fontSize: 12.5)),
            ]),
          ),
          if (n > 0) Icon(icon, color: c.accInk, size: 20),
        ]),
        const SizedBox(height: 12),
        child,
      ]),
    );
  }
}

class _Label extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Label(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(children: [
        Icon(icon, size: 16, color: c.accInk),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk, fontSize: 13))),
      ]),
    );
  }
}

class _Numbered extends StatelessWidget {
  final List<String> items;
  const _Numbered(this.items);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final (i, t) in items.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: 22, child: Text('${i + 1}.', style: TextStyle(fontWeight: FontWeight.w800, color: c.em))),
            Expanded(child: Text(t, style: TextStyle(color: c.ink, height: 1.4))),
          ]),
        ),
    ]);
  }
}

class _Bullets extends StatelessWidget {
  final List<String> items;
  const _Bullets(this.items);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final t in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: 7, right: 8), child: Container(width: 6, height: 6, decoration: BoxDecoration(color: c.em, shape: BoxShape.circle))),
            Expanded(child: Text(t, style: TextStyle(color: c.ink, height: 1.45))),
          ]),
        ),
    ]);
  }
}

class _Tip extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final bool strong;
  const _Tip({required this.icon, required this.title, required this.text, this.strong = false});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: strong ? c.emSoft : c.bg2, borderRadius: BorderRadius.circular(14)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 20, color: strong ? c.em : c.accInk),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 2),
            SelectableText(text, style: TextStyle(color: c.ink, height: 1.45)),
          ]),
        ),
      ]),
    );
  }
}

/// Soru metni: kilit sözcükler vurgulu.
class _Highlighted extends StatelessWidget {
  final String text;
  final List<String> keys;
  const _Highlighted({required this.text, required this.keys});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final base = TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600, color: c.ink);
    if (keys.isEmpty) return SelectableText(text, style: base);
    final re = RegExp(keys.map(RegExp.escape).join('|'), caseSensitive: false);
    final spans = <TextSpan>[];
    var at = 0;
    for (final m in re.allMatches(text)) {
      if (m.start > at) spans.add(TextSpan(text: text.substring(at, m.start)));
      spans.add(TextSpan(
        text: m.group(0),
        style: TextStyle(fontWeight: FontWeight.w900, color: c.accInk, backgroundColor: c.accSoft, decoration: TextDecoration.underline, decorationColor: c.accInk),
      ));
      at = m.end;
    }
    if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
    return SelectableText.rich(TextSpan(style: base, children: spans));
  }
}

enum _OptState { plain, correct, wrong, out }

class _OptionLine extends StatelessWidget {
  final String letter, text;
  final _OptState state;
  const _OptionLine({required this.letter, required this.text, required this.state});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final color = switch (state) { _OptState.correct => c.em, _OptState.wrong => c.bad, _OptState.out => c.mute, _OptState.plain => c.sub };
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('$letter) ', style: TextStyle(fontWeight: FontWeight.w900, color: color)),
        Expanded(
          child: Text(text,
              style: TextStyle(
                color: state == _OptState.plain ? c.ink : color,
                fontWeight: state == _OptState.correct || state == _OptState.wrong ? FontWeight.w800 : FontWeight.w500,
                decoration: state == _OptState.out ? TextDecoration.lineThrough : null,
                height: 1.4,
              )),
        ),
        if (state == _OptState.correct) Icon(Icons.check_circle_rounded, size: 18, color: c.em),
        if (state == _OptState.wrong) Icon(Icons.cancel_rounded, size: 18, color: c.bad),
      ]),
    );
  }
}

class _TryOption extends StatelessWidget {
  final String letter, text;
  final bool out, wrong;
  final VoidCallback onTap;
  const _TryOption({required this.letter, required this.text, required this.out, required this.wrong, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final dim = out || wrong;
    return Opacity(
      opacity: out ? .4 : 1,
      child: Material(
        color: wrong ? c.bad.withValues(alpha: .10) : c.bg2,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: dim ? null : onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: wrong ? c.bad : c.line)),
            child: Row(children: [
              CircleAvatar(radius: 14, backgroundColor: wrong ? c.bad : c.card, child: Text(letter, style: TextStyle(fontWeight: FontWeight.w800, color: wrong ? Colors.white : c.accInk))),
              const SizedBox(width: 10),
              Expanded(child: Text(text, style: TextStyle(color: c.ink, height: 1.35, decoration: dim ? TextDecoration.lineThrough : null))),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Seçilebilir küçük düğme (koyu zeminde de okunur).
class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _Chip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: selected ? c.em : c.bg2, borderRadius: BorderRadius.circular(20), border: Border.all(color: selected ? c.em : c.line)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (selected) ...[const Icon(Icons.check_rounded, size: 16, color: Colors.white), const SizedBox(width: 4)],
          // Uzun çeviriler (ör. Rusça) dar ekranda taşmasın: satır kırılır.
          Flexible(child: Text(label, softWrap: true, style: TextStyle(fontWeight: FontWeight.w700, color: selected ? Colors.white : c.ink, fontSize: 13))),
        ]),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final SolveMode mode;
  final bool selected, ready, locked, busy;
  final VoidCallback? onTap;
  const _ModeButton({required this.mode, required this.selected, required this.ready, required this.locked, required this.busy, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Material(
      color: selected ? Colors.white : Colors.white.withValues(alpha: .16),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 150, maxWidth: 240),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withValues(alpha: .6))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(
                locked
                    ? Icons.workspace_premium_rounded
                    : ready
                        ? Icons.check_circle_rounded
                        : switch (mode) { SolveMode.full => Icons.school_outlined, SolveMode.simple => Icons.child_care_rounded, SolveMode.deep => Icons.psychology_rounded },
                size: 17,
                color: selected ? c.em : Colors.white,
              ),
              const SizedBox(width: 6),
              Flexible(child: Text(mode.label, style: TextStyle(fontWeight: FontWeight.w900, color: selected ? c.em : Colors.white))),
              if (locked) ...[const SizedBox(width: 6), const _ProBadge(small: true)],
            ]),
            const SizedBox(height: 2),
            Text(mode.detail, style: TextStyle(fontSize: 11.5, height: 1.3, color: selected ? c.sub : Colors.white.withValues(alpha: .88))),
          ]),
        ),
      ),
    );
  }
}

class _ProBadge extends StatelessWidget {
  final bool small;
  const _ProBadge({this.small = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: small ? 6 : 8, vertical: small ? 1 : 3),
        decoration: BoxDecoration(color: const Color(0xFFF5B301), borderRadius: BorderRadius.circular(8)),
        child: Text('PRO', style: TextStyle(fontWeight: FontWeight.w900, fontSize: small ? 9.5 : 11, color: const Color(0xFF3A2A00), letterSpacing: .6)),
      );
}

/// Pekiştirme için cevaplanabilir küçük soru.
class _MiniQuestion extends StatefulWidget {
  final String label, text, explanation;
  final List<String> options;
  final int answer;
  final void Function(bool ok)? onAnswered;
  final VoidCallback? onSolve;
  const _MiniQuestion({required this.label, required this.text, required this.options, required this.answer, required this.explanation, this.onAnswered, this.onSolve});

  @override
  State<_MiniQuestion> createState() => _MiniQuestionState();
}

class _MiniQuestionState extends State<_MiniQuestion> {
  int? picked;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final done = picked != null;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: c.line), borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(widget.label, style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk, fontSize: 12.5)),
        const SizedBox(height: 6),
        Text(widget.text, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, height: 1.45)),
        const SizedBox(height: 8),
        for (var i = 0; i < widget.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: done
                  ? null
                  : () {
                      setState(() => picked = i);
                      widget.onAnswered?.call(i == widget.answer);
                    },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: done && i == widget.answer ? c.emSoft : (done && i == picked ? c.bad.withValues(alpha: .10) : c.bg2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: done && i == widget.answer ? c.em : (done && i == picked ? c.bad : c.line)),
                ),
                child: Row(children: [
                  Text('${SolvePlan.letter(i)}) ', style: TextStyle(fontWeight: FontWeight.w900, color: c.accInk)),
                  Expanded(child: Text(widget.options[i], style: TextStyle(color: c.ink, height: 1.3))),
                  if (done && i == widget.answer) Icon(Icons.check_circle_rounded, color: c.em, size: 18),
                  if (done && i == picked && i != widget.answer) Icon(Icons.cancel_rounded, color: c.bad, size: 18),
                ]),
              ),
            ),
          ),
        if (done) ...[
          Text(picked == widget.answer ? tr('Doğru! Yöntemi uyguladın.') : tr('Doğru cevap: {0}', [SolvePlan.letter(widget.answer)]),
              style: TextStyle(fontWeight: FontWeight.w800, color: picked == widget.answer ? c.em : c.bad)),
          if (widget.explanation.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4), child: Text(widget.explanation, style: TextStyle(color: c.sub, height: 1.4))),
        ],
        if (widget.onSolve != null)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(onPressed: widget.onSolve, icon: const Icon(Icons.route_outlined, size: 18), label: Text(tr('Çözüm yolu'))),
          ),
      ]),
    );
  }
}

/// Pro tanıtımı: Çözüm yolunu Pro ile tam güçte kullan.
class _ProPitch extends StatelessWidget {
  final bool sheet;
  const _ProPitch({this.sheet = false});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final items = [
      (Icons.school_outlined, tr('Her yanlışına özel öğretmen'), tr('Ayda {0} yapay zekâ anlatımı (Pro + Yapay Zekâ\'da {1}); ücretsiz sürümde {2}.', [SinavPro.aiLimitPro, SinavPro.aiLimitProAi, SinavPro.aiLimitFree])),
      (Icons.psychology_rounded, tr('Derin çözüm'), tr('Daha güçlü yapay zekâ: kuralın nedeni, ikinci çözüm yolu ve sınavda kestirme.')),
      (Icons.auto_awesome_rounded, tr('Kendiliğinden anlatım'), tr('Çözüm yolu açılır açılmaz öğretmen anlatımı hazır.')),
      (Icons.bookmarks_outlined, tr('Sınırsıza yakın çözüm defteri'), tr('{0} anlatım cihazında saklanır; internetsiz ve hak harcamadan yeniden aç (ücretsiz sürümde son {1}).', [SolutionBook.proLimit, SolutionBook.freeLimit])),
      (Icons.block_rounded, tr('Reklamsız odak'), tr('Çözüm sırasında hiçbir reklam dikkatini dağıtmaz.')),
    ];
    final body = Container(
      margin: EdgeInsets.only(bottom: sheet ? 0 : 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF5B301), width: 1.4),
        color: c.card,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const _ProBadge(),
          const SizedBox(width: 8),
          Expanded(child: Text(tr('Takıldığın her soruda yanında bir öğretmen'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink))),
        ]),
        const SizedBox(height: 6),
        Text(tr('Netice Sınav Pro ile çözemediğin hiçbir soru cevapsız kalmaz: anlamadığın yeri basitçe, istersen derinlemesine yeniden anlatır.'),
            style: TextStyle(color: c.sub, height: 1.45)),
        const SizedBox(height: 10),
        for (final (icon, t, d) in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon, size: 20, color: c.em),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: '$t\n', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  TextSpan(text: d, style: TextStyle(color: c.sub, height: 1.4)),
                ])),
              ),
            ]),
          ),
        const SizedBox(height: 4),
        FilledButton.icon(
          onPressed: () {
            if (sheet) Navigator.of(context).pop();
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen()));
          },
          icon: const Icon(Icons.workspace_premium_rounded),
          label: Text(tr('Pro\'yu incele')),
        ),
      ]),
    );
    if (!sheet) return body;
    return SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: body));
  }
}

/// Soru altında "Çözüm yolu" düğmesi.
class SolveButton extends StatelessWidget {
  final Question q;
  final int? chosen;
  const SolveButton({super.key, required this.q, required this.chosen});

  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => SolveScreen.open(context, q, chosen),
        icon: const Icon(Icons.route_outlined, size: 18),
        label: Text(chosen == q.answer ? tr('Çözüm yolu') : tr('Adım adım çözüm yolu')),
      );
}

/// Çözüm defteri: yapay zekâ öğretmenin anlattığı sorular (cihazda, internetsiz açılır)
/// ve hata türlerinin özeti.
class SolutionBookScreen extends StatelessWidget {
  const SolutionBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final book = SolutionBook.instance;
    book.load();
    return ListenableBuilder(
      listenable: book,
      builder: (context, _) {
        final c = context.c;
        final p = ProgressScope.of(context);
        final seen = <String>{};
        final entries = [for (final e in book.items) if (seen.add(e.qid)) e];
        return Scaffold(
          appBar: AppBar(title: FitText(tr('Çözüm defteri'), maxLines: 2)),
          body: PageBody(max: 900, children: [
            MistakeSummary(progress: p),
            const SizedBox(height: 12),
            SolveStats(progress: p, saved: entries.length),
            const SizedBox(height: 4),
            Text(
              SinavPro.instance.isPro
                  ? tr('Pro: {0} anlatıma kadar saklanır.', [SolutionBook.proLimit])
                  : tr('Ücretsiz sürümde son {0} anlatım saklanır; Pro\'da {1}.', [SolutionBook.freeLimit, SolutionBook.proLimit]),
              style: TextStyle(color: c.mute, fontSize: 12),
            ),
            if (entries.isEmpty)
              EmptyState(
                icon: Icons.route_outlined,
                title: tr('Çözüm defterin boş'),
                text: tr('Bir soruda "Çözüm yolu"nu açıp yapay zekâ öğretmeni kullandığında anlatım buraya kaydedilir. Yeniden açmak internet ve hak gerektirmez.'),
              )
            else ...[
              SectionTitle(tr('Anlatılan sorular')),
              for (final e in entries)
                if (Content.question(e.qid) case final q?)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SCard(
                      onTap: () => SolveScreen.open(context, q, null, knownChoice: false),
                      padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                      child: Row(children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(Content.topicOfQuestion(q.id)?.title ?? '', style: TextStyle(fontSize: 12, color: c.accInk, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text(q.text, style: TextStyle(color: c.ink, height: 1.35)),
                            if (MistakeKind.byId(p.mistakes[q.id]) case final m?) ...[
                              const SizedBox(height: 6),
                              Pill(m.label, icon: Icons.manage_search_rounded),
                            ],
                          ]),
                        ),
                        IconButton(
                          tooltip: tr('Yeniden çöz (ipuçlarıyla)'),
                          onPressed: () => SolveScreen.open(context, q, null, knownChoice: false, hideAnswer: true),
                          icon: Icon(Icons.replay_circle_filled_outlined, color: c.em),
                        ),
                        IconButton(
                          tooltip: tr('Defterden sil'),
                          onPressed: () => book.remove(q.id),
                          icon: Icon(Icons.delete_outline_rounded, color: c.sub),
                        ),
                      ]),
                    ),
                  ),
            ],
          ]),
        );
      },
    );
  }
}

/// Hata türlerinin dağılımı ve en sık hataya göre öneri.
class MistakeSummary extends StatelessWidget {
  final Progress progress;
  const MistakeSummary({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final counts = <MistakeKind, int>{};
    for (final v in progress.mistakes.values) {
      final m = MistakeKind.byId(v);
      if (m != null) counts[m] = (counts[m] ?? 0) + 1;
    }
    final total = counts.values.fold(0, (a, b) => a + b);
    final sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return SCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(Icons.manage_search_rounded, color: c.accInk),
          const SizedBox(width: 8),
          Expanded(child: Text(tr('Hata türlerin'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink, fontSize: 15.5))),
          Text(tr('{0} soru', [total]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 10),
        if (total == 0)
          Text(tr('Çözüm yolunda "Neden yanlış yaptım?" sorusunu yanıtladıkça hangi tür hatayı en çok yaptığın burada görünür.'), style: TextStyle(color: c.sub, height: 1.4))
        else ...[
          for (final e in sorted)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(e.key.label, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700))),
                  Text('${e.value}', style: TextStyle(color: c.sub, fontWeight: FontWeight.w800)),
                ]),
                const SizedBox(height: 4),
                Bar(value: e.value / total, color: e == sorted.first ? c.acc : c.em),
              ]),
            ),
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: c.emSoft, borderRadius: BorderRadius.circular(14)),
            child: Text.rich(TextSpan(children: [
              TextSpan(text: tr('En sık: {0}. ', [sorted.first.key.label]), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              TextSpan(text: sorted.first.key.advice, style: TextStyle(color: c.ink, height: 1.45)),
            ])),
          ),
        ],
      ]),
    );
  }
}

/// İpucu ve kendi bulma sayıları.
class SolveStats extends StatelessWidget {
  final Progress progress;
  final int saved;
  const SolveStats({super.key, required this.progress, required this.saved});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget cell(IconData i, String v, String l) => Expanded(
          child: SCard(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            child: Column(children: [
              Icon(i, color: c.em),
              const SizedBox(height: 4),
              Text(v, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: c.ink)),
              Text(l, textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
        );
    return Row(children: [
      cell(Icons.emoji_events_outlined, '${progress.selfSolved.length}', tr('kendin buldun')),
      const SizedBox(width: 8),
      cell(Icons.lightbulb_outline_rounded, '${progress.hintsUsed}', tr('ipucu')),
      const SizedBox(width: 8),
      cell(Icons.bookmarks_outlined, '$saved', tr('anlatım')),
    ]);
  }
}
