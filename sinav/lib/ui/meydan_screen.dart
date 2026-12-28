part of 'community_screens.dart';

/// Meydan'ın konuları. Netice Sınav ile Netice Kolluk'un alanı ayrıdır; her
/// dilin de kendi meydanı vardır.
List<(String, IconData, String, String)> meydanKonulari() => AppFlavor.kolluk
    ? [
        ('genel', Icons.forum_outlined, tr('Sohbet'), tr('Meslekten ve hayattan konuş')),
        ('mevzuat', Icons.gavel_rounded, tr('Mevzuat'), tr('Anlamadığın maddeyi sor, bildiğini anlat')),
        ('sinav', Icons.military_tech_outlined, tr('Sınav ve terfi'), tr('Hazırlık, başvuru, çalışma planı')),
        ('oneri', Icons.lightbulb_outline_rounded, tr('Fikir ve öneri'), tr('Uygulamada ne olsun istersin?')),
      ]
    : [
        ('genel', Icons.forum_outlined, tr('Sohbet'), tr('Tanış, motive ol, deneyimini paylaş')),
        ('soru', Icons.help_outline_rounded, tr('Soru sor'), tr('Takıldığın konuyu yaz, bilen anlatsın')),
        ('calisma', Icons.schedule_rounded, tr('Çalışma yöntemi'), tr('Plan, kaynak ve tekrar önerileri')),
        ('oneri', Icons.lightbulb_outline_rounded, tr('Fikir ve öneri'), tr('Uygulamada ne olsun istersin?')),
      ];

String meydanAnahtari(String konu) => 'meydan:${AppFlavor.kolluk ? 'kolluk' : 'sinav'}-${L10n.code.toLowerCase()}:$konu';

/// "Şimdi", "12 dk", "3 sa", "2 gün" ya da tarih.
String gecenSure(num ms) {
  final t = DateTime.fromMillisecondsSinceEpoch(ms.toInt());
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return tr('Şimdi');
  if (d.inHours < 1) return tr('{0} dk önce', [d.inMinutes]);
  if (d.inDays < 1) return tr('{0} sa önce', [d.inHours]);
  if (d.inDays < 7) return tr('{0} gün önce', [d.inDays]);
  return fmtDate(t);
}

/// İlk yazıdan önce kurallar bir kez onaylanır.
Future<bool> _kurallariOnayla(BuildContext context, {bool oku = false}) async {
  final p = ProgressScope.read(context);
  if (p.meydanKural && !oku) return true;
  final kurallar = <(IconData, String)>[
    (Icons.handshake_outlined, tr('Saygılı ol; hakaret, küfür, nefret söylemi ve taciz yasak.')),
    (Icons.privacy_tip_outlined, tr('Ad, telefon, adres, T.C. kimlik numarası gibi kişisel bilgi yazma; ne kendinin ne başkasının.')),
    if (AppFlavor.kolluk)
      (Icons.shield_outlined, tr('Görev sırrı yazma: soruşturma, kişi, plaka, operasyon, nöbet ve birlik bilgisi paylaşılmaz.'))
    else
      (Icons.block_rounded, tr('Sınav sorusu sızdırma, kopya ve hak ihlali içeren paylaşım yasak.')),
    (Icons.campaign_outlined, tr('Reklam ve bağlantı paylaşılmaz; bağlantılar kendiliğinden silinir.')),
    (Icons.flag_outlined, tr('Uygunsuz yazıyı bildir. Üç kişinin bildirdiği yazı gizlenir. İstediğin kişiyi engelleyebilirsin.')),
    (Icons.mail_outline_rounded, tr('Şikâyet için: {0}', ['info@neticeoptik.com'])),
  ];
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(tr('Meydan kuralları')),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final (simge, metin) in kurallar)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(simge, color: ctx.c.accInk, size: 22),
                const SizedBox(width: 10),
                Expanded(child: Text(metin, style: TextStyle(color: ctx.c.ink, height: 1.4))),
              ]),
            ),
        ]),
      ),
      actions: [
        if (!p.meydanKural) TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
        FilledButton(key: const ValueKey('meydan-kural'), onPressed: () => Navigator.pop(ctx, true), child: Text(p.meydanKural ? tr('Tamam') : tr('Kabul ediyorum'))),
      ],
    ),
  );
  if (ok == true) p.meydanKuralOnay();
  return ok == true;
}

/// Bir yazıyla ilgili işlemler: beğen, bildir, engelle, sil. Listeden çıkması
/// gerekiyorsa true döner.
Future<bool> _yaziIslemi(BuildContext context, Map<String, dynamic> it, String ne) async {
  final p = ProgressScope.read(context);
  final m = ScaffoldMessenger.of(context);
  final id = (it['id'] as num).toInt();
  try {
    switch (ne) {
      case 'like':
        await Community.like(p, id);
        it['liked'] = true;
        it['likes'] = (it['likes'] as num) + 1;
        return false;
      case 'report':
        await Community.report(p, id);
        m.showSnackBar(SnackBar(content: Text(tr('Bildirdin, teşekkürler.'))));
        return true;
      case 'block':
        p.engelle('${it['who']}', '${it['nick']}');
        m.showSnackBar(SnackBar(content: Text(tr('{0} engellendi; yazıları sana görünmeyecek.', [it['nick']]))));
        return true;
      default:
        await Community.deleteComment(p, id);
        return true;
    }
  } on CommunityError catch (e) {
    m.showSnackBar(SnackBar(content: Text(e.message)));
    return false;
  }
}

/// Gönderi, cevap ve soru altı yorumu aynı kartla gösterilir.
class YaziKarti extends StatelessWidget {
  final Map<String, dynamic> it;
  final void Function(String ne) onIslem;
  final VoidCallback? onCevap;
  const YaziKarti({super.key, required this.it, required this.onIslem, this.onCevap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final benim = it['mine'] == true;
    final begendim = it['liked'] == true;
    final cevap = (it['replies'] as num?)?.toInt() ?? 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        onTap: onCevap,
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 6),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: benim ? c.btn : c.accSoft,
              child: Text('${it['nick']}'.characters.first.toUpperCase(), style: TextStyle(color: benim ? Colors.white : c.accInk, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(benim ? '${it['nick']} · ${tr('sen')}' : '${it['nick']}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                if (it['created'] is num) Text(gecenSure(it['created'] as num), style: TextStyle(color: c.mute, fontSize: 12)),
              ]),
            ),
            PopupMenuButton<String>(
              tooltip: tr('Seçenekler'),
              icon: Icon(Icons.more_horiz_rounded, color: c.mute),
              onSelected: onIslem,
              itemBuilder: (_) => [
                if (benim)
                  PopupMenuItem(value: 'delete', child: _secenek(c, Icons.delete_outline_rounded, tr('Sil')))
                else ...[
                  PopupMenuItem(value: 'report', child: _secenek(c, Icons.flag_outlined, tr('Bildir'))),
                  if (it['who'] != null) PopupMenuItem(value: 'block', child: _secenek(c, Icons.block_rounded, tr('Bu kişiyi engelle'))),
                ],
              ],
            ),
          ]),
          const SizedBox(height: 8),
          Padding(padding: const EdgeInsets.only(right: 6), child: Text('${it['text']}', style: TextStyle(color: c.ink, height: 1.5, fontSize: 15))),
          Wrap(spacing: 4, children: [
            TextButton.icon(
              onPressed: begendim || benim ? null : () => onIslem('like'),
              icon: Icon(begendim ? Icons.favorite_rounded : Icons.favorite_border_rounded, size: 19, color: begendim ? c.bad : null),
              label: Text('${it['likes']}', semanticsLabel: tr('{0} beğeni', [it['likes']])),
            ),
            if (onCevap != null)
              TextButton.icon(onPressed: onCevap, icon: const Icon(Icons.mode_comment_outlined, size: 19), label: Text(cevap == 0 ? tr('Cevapla') : tr('{0} cevap', [cevap]))),
          ]),
        ]),
      ),
    );
  }

  Widget _secenek(SinavColors c, IconData i, String ad) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(i, size: 20, color: c.sub),
        const SizedBox(width: 10),
        Flexible(child: Text(ad)),
      ]);
}

/// Alttaki yazı kutusu.
class _YaziKutusu extends StatefulWidget {
  final String hint;
  final int max;
  final Future<bool> Function(String metin) onGonder;
  const _YaziKutusu({required this.hint, required this.max, required this.onGonder});

  @override
  State<_YaziKutusu> createState() => _YaziKutusuState();
}

class _YaziKutusuState extends State<_YaziKutusu> {
  final ctl = TextEditingController();
  bool mesgul = false;

  @override
  void dispose() {
    ctl.dispose();
    super.dispose();
  }

  Future<void> _gonder() async {
    final t = ctl.text.trim();
    if (mesgul) return;
    if (t.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(const CommunityError('too_short').message)));
      return;
    }
    setState(() => mesgul = true);
    try {
      if (await widget.onGonder(t)) ctl.clear();
    } on CommunityError catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => mesgul = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        decoration: BoxDecoration(color: c.card, border: Border(top: BorderSide(color: c.line))),
        child: Row(children: [
          Expanded(
            child: TextField(
              key: const ValueKey('yazi-kutusu'),
              controller: ctl,
              minLines: 1,
              maxLines: 5,
              maxLength: widget.max,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: widget.hint, hintMaxLines: 8, counterText: '', border: InputBorder.none),
            ),
          ),
          IconButton.filled(
            key: const ValueKey('yazi-gonder'),
            tooltip: tr('Gönder'),
            onPressed: mesgul ? null : _gonder,
            icon: const Icon(Icons.send_rounded),
          ),
        ]),
      ),
    );
  }
}

/// Meydan: kullanıcıların fikir, soru ve yorum paylaştığı alan.
class MeydanScreen extends StatefulWidget {
  final String? konu;
  const MeydanScreen({super.key, this.konu});

  static void open(BuildContext context, [String? konu]) => _push(context, MeydanScreen(konu: konu));

  @override
  State<MeydanScreen> createState() => _MeydanScreenState();
}

class _MeydanScreenState extends State<MeydanScreen> with _Loads {
  late String konu = widget.konu ?? 'genel';
  List<Map<String, dynamic>> liste = [];
  bool devamVar = false, devamYukleniyor = false;

  @override
  Future<void> load() => run(() async {
        final k = konu;
        final l = await Community.comments(ProgressScope.read(context), meydanAnahtari(k));
        if (mounted && k == konu) {
          setState(() {
            liste = l;
            devamVar = l.length >= 60;
          });
        }
      });

  Future<void> _devam() async {
    setState(() => devamYukleniyor = true);
    try {
      final k = konu;
      final l = await Community.comments(ProgressScope.read(context), meydanAnahtari(k), once: (liste.last['id'] as num).toInt());
      if (mounted && k == konu) {
        setState(() {
          liste = [...liste, ...l];
          devamVar = l.length >= 60;
        });
      }
    } on CommunityError catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => devamYukleniyor = false);
    }
  }

  void _sec(String k) {
    if (k == konu) return;
    setState(() {
      konu = k;
      liste = [];
      devamVar = false;
    });
    load();
  }

  Future<bool> _gonder(String metin) async {
    if (!await _kurallariOnayla(context) || !mounted) return false;
    final k = konu;
    final r = await Community.addComment(ProgressScope.read(context), meydanAnahtari(k), metin);
    if (mounted && k == konu) setState(() => liste = [r, ...liste]);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final konular = meydanKonulari();
    final secili = konular.firstWhere((k) => k.$1 == konu, orElse: () => konular.first);
    final gorunen = [for (final it in liste) if (!p.engelliler.containsKey(it['who'])) it];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Meydan'), maxLines: 2), actions: [
        PopupMenuButton<String>(
          tooltip: tr('Seçenekler'),
          onSelected: (v) => v == 'kural' ? _kurallariOnayla(context, oku: true) : _push(context, const EngellilerScreen()),
          itemBuilder: (_) => [
            PopupMenuItem(value: 'kural', child: Text(tr('Meydan kuralları'))),
            PopupMenuItem(value: 'engel', child: Text(tr('Engellediğim kişiler'))),
          ],
        ),
      ]),
      body: Column(children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: load,
            child: PageBody(children: [
              SCard(
                gradient: heroGradient(c),
                art: 'meydan',
                child: HeroArtRow(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Fikrini söyle, soru sor, cevap ver'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19, height: 1.25)),
                    const SizedBox(height: 6),
                    Text(
                      AppFlavor.kolluk
                          ? tr('Yalnız takma adın görünür. Görev sırrı ve kişisel bilgi yazma.')
                          : tr('Yalnız takma adın görünür: {0}', [p.nickname.isEmpty ? '-' : p.nickname]),
                      style: TextStyle(color: Colors.white.withValues(alpha: .86), height: 1.4),
                    ),
                  ]),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final k in konular)
                  ChoiceChip(
                    key: ValueKey('meydan-${k.$1}'),
                    avatar: Icon(k.$2, size: 18, color: k.$1 == konu ? Colors.white : c.accInk),
                    label: Text(k.$3),
                    selected: k.$1 == konu,
                    showCheckmark: false,
                    selectedColor: c.btn,
                    backgroundColor: c.card,
                    side: BorderSide(color: k.$1 == konu ? c.btn : c.line),
                    labelStyle: TextStyle(fontWeight: FontWeight.w700, color: k.$1 == konu ? Colors.white : c.ink),
                    onSelected: (_) => _sec(k.$1),
                  ),
              ]),
              Padding(padding: const EdgeInsets.fromLTRB(4, 10, 4, 10), child: Text(secili.$4, style: TextStyle(color: c.sub, height: 1.4))),
              _State(loading: loading && liste.isEmpty, error: error, onRetry: load),
              if (!loading && error == null && gorunen.isEmpty) EmptyState(icon: Icons.forum_outlined, title: tr('İlk sen yaz'), text: secili.$4),
              for (final it in gorunen)
                YaziKarti(
                  key: ValueKey('yazi-${it['id']}'),
                  it: it,
                  onIslem: (ne) async {
                    final cik = await _yaziIslemi(context, it, ne);
                    if (mounted) setState(() => cik ? liste.remove(it) : null);
                  },
                  onCevap: () async {
                    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => MeydanGonderiScreen(gonderi: it)));
                    if (mounted) setState(() => it['silindi'] == true ? liste.remove(it) : null);
                  },
                ),
              if (devamVar)
                OutlinedButton(
                  onPressed: devamYukleniyor ? null : _devam,
                  child: Text(tr('Daha eski yazılar')),
                ),
            ]),
          ),
        ),
        _YaziKutusu(hint: tr('Bir şey yaz: {0}', [secili.$3]), max: 1200, onGonder: _gonder),
      ]),
    );
  }
}

/// Ana sayfadaki Meydan kartı.
class MeydanKarti extends StatelessWidget {
  const MeydanKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      key: const ValueKey('meydan-karti'),
      onTap: () => MeydanScreen.open(context),
      child: Row(children: [
        ExcludeSemantics(
          child: CizimImage(
            'meydan',
            size: 60,
            yoksa: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(15)),
              child: const Icon(Icons.forum_rounded, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Meydan'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 17)),
            const SizedBox(height: 2),
            Text(AppFlavor.kolluk ? tr('Meslektaşlarınla fikir paylaş, soru sor') : tr('Fikir paylaş, soru sor, cevap ver'), style: TextStyle(color: c.sub, height: 1.35)),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: c.mute),
      ]),
    );
  }
}

/// Bir gönderi ve cevapları.
class MeydanGonderiScreen extends StatefulWidget {
  final Map<String, dynamic> gonderi;
  const MeydanGonderiScreen({super.key, required this.gonderi});

  @override
  State<MeydanGonderiScreen> createState() => _MeydanGonderiScreenState();
}

class _MeydanGonderiScreenState extends State<MeydanGonderiScreen> with _Loads {
  List<Map<String, dynamic>> cevaplar = [];
  String get _anahtar => 'cevap:${widget.gonderi['id']}';

  @override
  Future<void> load() => run(() async {
        final l = await Community.comments(ProgressScope.read(context), _anahtar);
        if (mounted) setState(() => cevaplar = l);
      });

  Future<bool> _gonder(String metin) async {
    if (!await _kurallariOnayla(context) || !mounted) return false;
    final r = await Community.addComment(ProgressScope.read(context), _anahtar, metin);
    widget.gonderi['replies'] = ((widget.gonderi['replies'] as num?) ?? 0) + 1;
    if (mounted) setState(() => cevaplar = [...cevaplar, r]);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final gorunen = [for (final it in cevaplar) if (!p.engelliler.containsKey(it['who'])) it];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Cevaplar'), maxLines: 2)),
      body: Column(children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: load,
            child: PageBody(children: [
              YaziKarti(
                it: widget.gonderi,
                onIslem: (ne) async {
                  final cik = await _yaziIslemi(context, widget.gonderi, ne);
                  if (!context.mounted) return;
                  if (cik) {
                    widget.gonderi['silindi'] = true;
                    Navigator.of(context).pop();
                  } else {
                    setState(() {});
                  }
                },
              ),
              SectionTitle(tr('{0} cevap', [gorunen.length])),
              _State(loading: loading && cevaplar.isEmpty, error: error, onRetry: load),
              if (!loading && error == null && gorunen.isEmpty) EmptyState(icon: Icons.forum_outlined, title: tr('İlk cevabı sen yaz'), text: tr('Bildiğini paylaş, birine yardım et.')),
              for (final it in gorunen)
                YaziKarti(
                  key: ValueKey('yazi-${it['id']}'),
                  it: it,
                  onIslem: (ne) async {
                    final cik = await _yaziIslemi(context, it, ne);
                    if (!mounted) return;
                    if (cik) widget.gonderi['replies'] = math.max(0, ((widget.gonderi['replies'] as num?)?.toInt() ?? 1) - 1);
                    setState(() => cik ? cevaplar.remove(it) : null);
                  },
                ),
            ]),
          ),
        ),
        _YaziKutusu(hint: tr('Cevabını yaz'), max: 500, onGonder: _gonder),
      ]),
    );
  }
}

/// Engellenen kişiler; buradan engel kaldırılır. Liste yalnız bu cihazdadır.
class EngellilerScreen extends StatelessWidget {
  const EngellilerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Engellediğim kişiler'), maxLines: 2)),
      body: PageBody(children: [
        if (p.engelliler.isEmpty) EmptyState(icon: Icons.forum_outlined, title: tr('Engellediğin kimse yok'), text: tr('Bir yazının yanındaki üç noktadan kişiyi engelleyebilirsin.')),
        for (final e in p.engelliler.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SCard(
              child: Row(children: [
                Expanded(child: Text(e.value, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800))),
                const SizedBox(width: 8),
                TextButton(onPressed: () => p.engelKaldir(e.key), child: Text(tr('Engeli kaldır'))),
              ]),
            ),
          ),
      ]),
    );
  }
}
