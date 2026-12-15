import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../bank/bank_models.dart';
import '../bank/bank_store.dart';
import '../bank/online_items.dart';
import '../core/online_exam.dart';
import '../core/online_exam_server.dart';
import '../core/pro.dart' show ProFeature;
import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import 'ad_slot.dart' show AdQr;
import 'bank/booklet_wizard_screen.dart';
import 'pro_screen.dart' show ProBadge, requirePro;
import 'service_cards.dart' show RoundedPanel;
import 'illustrations.dart';
import 'theme.dart';
import 'widgets.dart';

/// Arkadaşlarınla yarış: öğrenci kendi ders notlarından üretilen sorularla
/// bir yarışma açar; arkadaşları aynı Wi-Fi'dan (ya da telefonun erişim
/// noktasından) karekodla, takma adla girer (en çok 300 kişi). Her cevaptan
/// sonra doğrusu, çözümü ve notun ilgili bölümü gösterilir; canlı sıralama
/// tablosu herkese açıktır. "Tek başıma çalış" aynı soruları sunucusuz,
/// yalnız bu cihazda çözdürür.
class RaceScreen extends StatefulWidget {
  /// Yarışmaya alınabilecek sorular (boş = bankanın tamamı).
  final List<String> questionIds;

  /// Önerilen yarışma adı (ör. notun başlığı).
  final String title;

  /// Yalnız önizleme görüntüleri için: sunucu açmadan hazır oturum ve adres.
  @visibleForTesting
  final OnlineExamSession? debugSession;
  @visibleForTesting
  final String? debugUrl;

  const RaceScreen({super.key, this.questionIds = const [], this.title = '', this.debugSession, this.debugUrl});

  static Future<void> open(BuildContext context, {List<String> questionIds = const [], String title = ''}) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => RaceScreen(questionIds: questionIds, title: title),
    ),
  );

  @override
  State<RaceScreen> createState() => _RaceScreenState();
}

/// Soru türü süzgeci.
enum _Kind { choice, fill, open }

_Kind _kindOf(BankQuestion q) => switch (q.type) {
  QuestionType.fill => _Kind.fill,
  QuestionType.open => _Kind.open,
  _ => _Kind.choice,
};

class _RaceScreenState extends State<RaceScreen> {
  late final TextEditingController _name;
  OnlineExamSettings _settings = OnlineExamSettings.race;

  /// Yarışmanın soruları Kütüphane › Kitapçıklar'a cevap anahtarı ve
  /// kaynaklarıyla kaydedilsin mi (sonradan yazdırmak, yeniden kullanmak için)?
  bool _archive = true;
  String? _bookletId;
  List<String> _usedIds = const [];
  final _levels = {...Difficulty.values};
  final _kinds = {..._Kind.values};
  Set<String> _notes = {};
  int _count = 10;
  bool _shuffle = true;

  OnlineExamSession? _session;
  OnlineExamServer? _server;
  bool _solo = false;
  bool _starting = false;
  String? _error;
  Timer? _tick;

  BankStore get _bank => BankStore.instance;

  /// Sorunun kaynağı: ders notu, soru klasörü (ör. yüklenen soru bankası
  /// belgesi), belge adı ya da diğer sorular. Kurulumda süzgeç olarak çıkar.
  String _sourceKey(BankQuestion q) {
    if (q.noteId != null && q.noteId!.isNotEmpty) return 'n:${q.noteId}';
    if (_bank.folderById(q.folderId) != null) return 'f:${q.folderId}';
    // Belgeden ayıklanan sorularda kaynak "Belge adı · soru 12" biçimindedir.
    final doc = q.source.split(' · ').first.trim();
    if (doc.isNotEmpty) return 's:$doc';
    return '';
  }

  (IconData, String) _sourceLabel(String key) {
    if (key.startsWith('n:')) return (Icons.sticky_note_2_outlined, _bank.noteById(key.substring(2))?.displayTitle ?? tr('Silinmiş not'));
    if (key.startsWith('f:')) {
      final f = _bank.folderById(key.substring(2));
      return (Icons.folder_outlined, f == null ? tr('Klasör') : _bank.folderLabel(f));
    }
    if (key.startsWith('s:')) return (Icons.description_outlined, key.substring(2));
    return (Icons.quiz_outlined, tr('Diğer sorular'));
  }

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.title.trim().isEmpty ? tr('Yarışma') : widget.title.trim());
    _notes = {for (final q in _all) _sourceKey(q)};
    _session = widget.debugSession;
    _session?.addListener(_changed);
  }

  @override
  void dispose() {
    _tick?.cancel();
    _server?.stop();
    _session?.dispose();
    _name.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  List<BankQuestion> get _all {
    final ids = widget.questionIds;
    if (ids.isEmpty) return _bank.questions;
    return [for (final id in ids) ?_bank.questionById(id)];
  }

  /// Süzgeçlerden geçen sorular (henüz sayıya göre kesilmemiş).
  List<BankQuestion> get _pool => [
    for (final q in _all)
      if (_levels.contains(q.difficulty) && _kinds.contains(_kindOf(q)) && _notes.contains(_sourceKey(q))) q,
  ];

  /// Yarışmaya girecek sorular: kolay–orta–zor dengeli, karışık ya da sırayla.
  List<BankQuestion> _pick() {
    final pool = _pool;
    if (_count <= 0 || pool.length <= _count) return _shuffle ? (pool.toList()..shuffle()) : pool;
    // Her zorluktan payına düşeni al (dengeli), kalanları rastgele tamamla.
    final byLevel = <Difficulty, List<BankQuestion>>{};
    for (final q in pool) {
      byLevel.putIfAbsent(q.difficulty, () => []).add(q);
    }
    for (final l in byLevel.values) {
      if (_shuffle) l.shuffle();
    }
    final out = <BankQuestion>[];
    var i = 0;
    while (out.length < _count) {
      var added = false;
      for (final l in byLevel.values) {
        if (i < l.length && out.length < _count) {
          out.add(l[i]);
          added = true;
        }
      }
      if (!added) break;
      i++;
    }
    if (!_shuffle) out.sort((a, b) => pool.indexOf(a).compareTo(pool.indexOf(b)));
    if (_shuffle) out.shuffle();
    return out;
  }

  /// Ücretsiz sürümde yarışmaya en çok [OnlineExamSettings.racePlayersFree]
  /// kişi katılır; yıllık Pro ile [OnlineExamSettings.playerLimit] kişiye
  /// kadar. Katılanlar hiçbir şey ödemez, sınır yalnız yarışmayı kuranda.
  bool get _free => !(context.getInheritedWidgetOfExactType<StoreScope>()?.notifier?.isPro ?? false);
  OnlineExamSettings get _effective => _free && _settings.maxPlayers > OnlineExamSettings.racePlayersFree
      ? _settings.copyWith(maxPlayers: OnlineExamSettings.racePlayersFree)
      : _settings;

  /// Soruları kitapçık olarak arşivler (bir kez); kitapçığın kimliğini döner.
  String _saveBooklet(String name) {
    final have = _bookletId == null ? null : _bank.bookletById(_bookletId!);
    if (have != null) return have.id;
    // Aynı sorularla daha önce kurulan yarışmanın kitapçığı varsa yenisi eklenmez
    // (aynı notla tekrar tekrar çalışınca Kitapçıklar aynı kopyalarla dolmasın).
    final ids = _usedIds.toSet();
    final same = _bank.booklets
        .where((b) => b.id.startsWith('yarisma_') && b.options.title == name && b.questionIds.length == ids.length && ids.containsAll(b.questionIds))
        .firstOrNull;
    if (same != null) return _bookletId = same.id;
    final now = DateTime.now();
    final b = Booklet(
      id: 'yarisma_${now.microsecondsSinceEpoch}',
      name: tr('Yarışma: {0}', [name]),
      questionIds: _usedIds,
      options: BookletOptions(
        title: name,
        subtitle: tr('Yarışma soruları · {0}', [L10n.date(now)]),
        officialHeader: false,
        studentBox: false,
        answerKeyPage: true,
        solutionsBooklet: true,
        keySource: KeySource.quote,
      ),
      created: now,
      updated: now,
    );
    _bank.upsertBooklet(b);
    return _bookletId = b.id;
  }

  /// Soruları cevapları, çözümleri ve kaynaklarıyla yazdırma (kitapçık sihirbazı).
  Future<void> _printWithAnswers(OnlineExamSession s) async {
    if (_usedIds.isEmpty) return;
    final id = _saveBooklet(s.exam.name);
    await BookletWizardScreen.open(context, booklet: _bank.bookletById(id));
  }

  Widget _archiveActions(OnlineExamSession s) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46)),
        onPressed: _usedIds.isEmpty ? null : () => _printWithAnswers(s),
        icon: const Icon(Icons.print_outlined),
        label: Text(tr('Soruları cevaplarıyla yazdır')),
      ),
      if (_bookletId != null)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            tr("Sorular Kütüphane › Kitapçıklar'a cevap anahtarı ve kaynaklarıyla kaydedildi."),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65)),
          ),
        ),
    ],
  );

  Future<void> _open({required bool solo}) async {
    final qs = _pick();
    if (qs.isEmpty) return;
    setState(() {
      _starting = true;
      _error = null;
    });
    final raceName = _name.text.trim().isEmpty ? tr('Yarışma') : _name.text.trim();
    final (exam, items) = buildStudyRace(qs, _bank, name: raceName);
    _usedIds = [for (final q in qs) q.id];
    _bookletId = null;
    if (_archive) _saveBooklet(raceName);
    final session = OnlineExamSession(
      exam: exam,
      students: const [],
      items: items,
      race: true,
      settings: solo ? _settings.copyWith(leaderboard: false, maxPlayers: 2) : _effective,
    );
    OnlineExamServer? server;
    if (!solo) {
      server = OnlineExamServer(session, image: _bank.imageBytes);
      try {
        await server.start();
      } catch (e) {
        session.dispose();
        if (mounted) {
          setState(() {
            _starting = false;
            _error = tr('Yarışma açılamadı: {0}', [errorText(e)]);
          });
        }
        return;
      }
    }
    if (!mounted) {
      await server?.stop();
      return;
    }
    session.addListener(_changed);
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      session.tick();
      if (mounted) setState(() {});
    });
    setState(() {
      _session = session;
      _server = server;
      _solo = solo;
      _starting = false;
    });
    if (solo) {
      session.start();
      final r = session.join(code: session.roomCode, number: '', device: 'host', name: tr('Ben'));
      await _play(session, r.data['token'] as String);
    }
  }

  Future<void> _play(OnlineExamSession s, String token) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => RacePlayScreen(session: s, token: token),
    ),
  );

  /// Kurucu da yarışa katılır (aynı cihazda, tarayıcısız).
  Future<void> _hostPlay(OnlineExamSession s) async {
    final mine = s.seats.values.where((x) => x.device == 'host').firstOrNull;
    if (mine != null) return _play(s, mine.token!);
    final c = TextEditingController();
    var av = RaceAvatar.of('', '${DateTime.now().microsecondsSinceEpoch}');
    final nick = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(tr('Sen de yarış')),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                  controller: c,
                  autofocus: true,
                  maxLength: 20,
                  decoration: InputDecoration(labelText: tr('Takma adın'), helperText: tr('Katılanlar sıralamada bu adı görür.')),
                  onSubmitted: (v) => Navigator.pop(ctx, v),
                ),
                const SizedBox(height: 8),
                RaceAvatarPicker(value: av, onChanged: (v) => set(() => av = v)),
              ]),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(tr('Katıl'))),
          ],
        ),
      ),
    );
    c.dispose();
    if (nick == null || !mounted) return;
    final r = s.join(code: s.roomCode, number: '', device: 'host', name: nick, avatar: '${av.$1}-${av.$2}');
    if (!r.ok) {
      toast(context, switch (r.error) {
        'nickTaken' => tr('Bu ad kullanılıyor, başka bir ad seç.'),
        'full' => tr('Yarışma dolu.'),
        _ => tr('Adın en az 2 harf olmalı.'),
      });
      return;
    }
    await _play(s, r.data['token'] as String);
  }

  Future<void> _end() async {
    final s = _session!;
    final open = s.joinedSeats.where((x) => !x.submitted).length;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Yarışma bitirilsin mi?')),
        content: Text(
          open == 0 ? tr('Herkes bitirdi.') : tr('{0} kişi henüz bitirmedi; o ana kadarki cevaplarıyla sıralamaya girer.', [open]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Bitir'))),
        ],
      ),
    );
    if (go != true) return;
    s.endAll();
    _tick?.cancel();
    // Sunucu birkaç dakika daha açık kalır ki herkes sonucunu ve sıralamayı görsün.
    Future.delayed(const Duration(minutes: 3), () => _server?.stop());
    if (mounted) setState(() {});
  }

  Future<void> _share(OnlineExamSession s) async {
    final list = s.leaderboard();
    final graded = s.items.where((q) => q.graded).length;
    final text = [
      '🏆 ${s.exam.name}',
      for (final (i, r) in list.indexed) '${i + 1}. ${r.name} · ${r.correct}/$graded · ${_clock(r.time.inSeconds)}',
      '',
      tr('Netice ile kâğıtsız hazırlandı.'),
    ].join('\n');
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(text: text, sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = _session;
    final running = s != null && !s.ended && !_solo;
    return PopScope(
      canPop: !running || s.joinedSeats.isEmpty,
      onPopInvokedWithResult: (did, _) async {
        if (did) return;
        final go = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(tr('Yarışma sürüyor')),
            content: Text(tr('Çıkarsanız yarışma kapanır ve katılanların bağlantısı kesilir.')),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kapat ve çık'))),
            ],
          ),
        );
        if (go == true && context.mounted) {
          s?.endAll();
          await _server?.stop();
          if (context.mounted) Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_solo ? tr('Tek başıma çalış') : tr('Yarışma')),
              if (s != null) Text(s.exam.name, style: Theme.of(context).textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        body: s == null ? _setup() : (_solo ? _soloDone(s) : _live(s)),
      ),
    );
  }

  // ———————————————————————————— Kurulum

  Widget _setup() {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.68);
    final all = _all;
    final pool = _pool;
    final st = _settings;
    context.dependOnInheritedWidgetOfExactType<StoreScope>();
    final free = _free;
    final sources = <String, int>{};
    for (final q in all) {
      final k = _sourceKey(q);
      sources[k] = (sources[k] ?? 0) + 1;
    }
    final graded = pool.where((q) => q.type != QuestionType.open).length;
    final withSource = pool.where((q) => q.hasSourceInfo).length;
    Widget chips<T>(List<(T, String)> options, T value, void Function(T) set) => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in options) ChoiceChip(label: Text(o.$2), selected: o.$1 == value, onSelected: (_) => setState(() => set(o.$1))),
      ],
    );
    Widget block(IconData icon, String title, String? hint, Widget child) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: RoundedPanel(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: NColors.readable(NColors.emerald, dark: dark)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(title, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              if (hint != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 34),
                  child: Text(hint, style: TextStyle(color: muted)),
                ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
    if (all.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events_outlined, size: 56, color: muted),
              const SizedBox(height: 12),
              Text(tr('Önce soru gerekiyor'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                tr(
                  'Ders notunu Kütüphane › Notlar\'a ekleyin, "Bu nottan soru üret" ile kolay, orta ve zor sorular üretin; sonra buradan öğrencilerinizle ya da arkadaşlarınızla yarışın.',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(color: muted),
              ),
            ],
          ),
        ),
      );
    }
    final picked = _count <= 0 ? pool.length : (_count < pool.length ? _count : pool.length);
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 900;
        final left = <Widget>[
          HeroPanel(art: IllustrationKind.duel, 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('Yarışma başlat'),
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                Text(
                  tr('Öğrencilerinle ya da arkadaşlarınla; ders notlarından, soru bankandan ya da kitapçıklarından'),
                  style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  tr(
                    'Öğrencilerin ya da arkadaşların hiçbir uygulama kurmadan, karekodu okutup takma adıyla girer. Her cevaptan sonra doğrusu, varsa çözümü ve kaynağı görünür; sıralama canlı güncellenir. Aynı Wi-Fi ya da telefonunun erişim noktası yeter, internet gerekmez.',
                  ),
                  style: const TextStyle(color: Colors.white, height: 1.4),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _pill(Icons.help_outline, tr('{0} soru', [picked])),
                    _pill(Icons.menu_book_outlined, tr('{0} soruda kaynak', [withSource])),
                    _pill(Icons.groups_2_outlined, tr('En çok {0} kişi', [_effective.maxPlayers])),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          block(
            Icons.edit_outlined,
            tr('Yarışmanın adı'),
            null,
            TextField(
              controller: _name,
              maxLength: 60,
              decoration: const InputDecoration(border: OutlineInputBorder(), counterText: ''),
            ),
          ),
          if (sources.length > 1)
            block(
              Icons.source_outlined,
              tr('Sorular nereden gelsin?'),
              tr('Ders notları, soru klasörleri ve yüklediğiniz soru belgeleri.'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final e in sources.entries)
                    FilterChip(
                      avatar: Icon(_sourceLabel(e.key).$1, size: 18),
                      label: Text('${_sourceLabel(e.key).$2} (${e.value})'),
                      selected: _notes.contains(e.key),
                      onSelected: (v) => setState(() => v ? _notes.add(e.key) : _notes.remove(e.key)),
                    ),
                ],
              ),
            ),
          block(
            Icons.signal_cellular_alt_rounded,
            tr('Zorluk ve soru türü'),
            tr('Seçilen zorluklardan dengeli dağıtılır.'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final d in Difficulty.values)
                      FilterChip(
                        label: Text('${d.label} (${all.where((q) => q.difficulty == d).length})'),
                        selected: _levels.contains(d),
                        onSelected: (v) => setState(() => v ? _levels.add(d) : _levels.remove(d)),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final k in _Kind.values)
                      FilterChip(
                        label: Text(
                          '${switch (k) {
                            _Kind.choice => tr('Çoktan seçmeli, D/Y, eşleştirme'),
                            _Kind.fill => tr('Boşluk doldurma'),
                            _Kind.open => tr('Klasik'),
                          }} (${all.where((q) => _kindOf(q) == k).length})',
                        ),
                        selected: _kinds.contains(k),
                        onSelected: (v) => setState(() => v ? _kinds.add(k) : _kinds.remove(k)),
                      ),
                  ],
                ),
                if (_kinds.contains(_Kind.open) && pool.any((q) => q.type == QuestionType.open))
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      tr('Klasik sorularda cevap yazılır, örnek cevapla karşılaştırılır; puana katılmaz.'),
                      style: TextStyle(color: muted),
                    ),
                  ),
              ],
            ),
          ),
          block(
            Icons.format_list_numbered_rounded,
            tr('Kaç soru?'),
            tr('Uygun {0} soru var.', [pool.length]),
            chips<int>(
              [
                for (final n in const [5, 10, 15, 20, 25, 30, 40, 50, 75, 100])
                  if (n < pool.length) (n, '$n'),
                (0, tr('Hepsi ({0})', [pool.length])),
              ],
              _count >= pool.length ? 0 : _count,
              (v) => _count = v,
            ),
          ),
        ];
        final right = <Widget>[
          block(
            Icons.lightbulb_outline_rounded,
            tr('Doğru cevap ne zaman görünsün?'),
            null,
            RadioGroup<OnlineFeedback>(
              groupValue: st.feedback,
              onChanged: (v) => setState(() => _settings = st.copyWith(feedback: v)),
              child: Column(
                children: [
                  for (final o in [
                    (
                      OnlineFeedback.instant,
                      tr('Her cevaptan hemen sonra'),
                      tr('Doğrusu, çözümü ve kaynağı anında görünür; cevap değiştirilemez. Çalışmak için en iyisi.'),
                    ),
                    (
                      OnlineFeedback.atEnd,
                      tr('Yarışma bitince'),
                      tr('Herkes bitirince soru soru doğrular ve kaynaklar görünür. Deneme sınavı gibi.'),
                    ),
                  ])
                    RadioListTile<OnlineFeedback>(contentPadding: EdgeInsets.zero, value: o.$1, title: Text(o.$2), subtitle: Text(o.$3)),
                ],
              ),
            ),
          ),
          block(
            Icons.tune_rounded,
            tr('Yarışma ayarları'),
            null,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: st.leaderboard,
                  onChanged: (v) => setState(() => _settings = st.copyWith(leaderboard: v)),
                  title: Text(tr('Canlı sıralama tablosu')),
                  subtitle: Text(tr('Herkes kendi sırasını ve ilk 10\'u görür.')),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _shuffle,
                  onChanged: (v) => setState(() {
                    _shuffle = v;
                    _settings = st.copyWith(shuffleQuestions: v, shuffleChoices: v);
                  }),
                  title: Text(tr('Soruları ve şıkları karıştır')),
                  subtitle: Text(tr('Herkes farklı sırayla görür, kopya zorlaşır.')),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: st.allowBack,
                  onChanged: (v) => setState(() => _settings = st.copyWith(allowBack: v)),
                  title: Text(tr('Önceki sorulara dönebilsin')),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _archive,
                  onChanged: (v) => setState(() => _archive = v),
                  title: Text(tr('Soruları kütüphaneye kaydet')),
                  subtitle: Text(
                    tr("Kütüphane › Kitapçıklar'a cevap anahtarı, çözümler ve kaynaklarıyla arşivlenir; istediğiniz zaman yazdırırsınız."),
                  ),
                ),
                const SizedBox(height: 8),
                Text(tr('Süre'), style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                chips<int>(
                  [
                    (0, tr('Süresiz')),
                    for (final m in const [3, 5, 10, 15, 20, 30, 40, 45, 60, 90, 120]) (m, tr('{0} dk', [m])),
                  ],
                  st.minutes,
                  (v) => _settings = st.copyWith(minutes: v),
                ),
                const SizedBox(height: 14),
                Text(tr('En çok kaç kişi katılsın?'), style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final n in const [5, 10, 20, 30, 40, 50, 100, 200, 300])
                      ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('$n'),
                            if (free && n > OnlineExamSettings.racePlayersFree) ...[const SizedBox(width: 6), const ProBadge()],
                          ],
                        ),
                        selected: n == _effective.maxPlayers,
                        onSelected: (_) async {
                          if (free && n > OnlineExamSettings.racePlayersFree) {
                            if (!await requirePro(context, ProFeature.studyRace) || !mounted) return;
                          }
                          setState(() => _settings = _settings.copyWith(maxPlayers: n));
                        },
                      ),
                  ],
                ),
                if (free) ...[
                  const SizedBox(height: 8),
                  Text(
                    tr(
                      'Ücretsiz sürümde {0} kişiye kadar. Yıllık Pro ile {1} kişiye kadar yarışabilirsiniz; katılanlar hiçbir şey ödemez.',
                      [OnlineExamSettings.racePlayersFree, OnlineExamSettings.playerLimit],
                    ),
                    style: TextStyle(fontSize: 12.5, color: muted, height: 1.35),
                  ),
                ],
              ],
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                _error!,
                style: TextStyle(color: NColors.readable(NColors.coral, dark: dark)),
              ),
            ),
          if (pool.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                tr('Seçimlere uyan soru yok. Zorluk ya da tür süzgecini genişletin.'),
                style: TextStyle(color: NColors.readable(NColors.coral, dark: dark)),
              ),
            ),
          if (pool.isNotEmpty && graded == 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                tr('Seçilen soruların hepsi klasik; sıralama için en az bir puanlanan soru ekleyin.'),
                style: TextStyle(color: muted),
              ),
            ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              backgroundColor: NColors.buttonBg(dark),
              foregroundColor: Colors.white,
            ),
            onPressed: _starting || pool.isEmpty ? null : () => _open(solo: false),
            icon: _starting
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.wifi_tethering),
            label: Text(tr('Yarışmayı aç, katılımcıları davet et'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
            onPressed: _starting || pool.isEmpty ? null : () => _open(solo: true),
            icon: const Icon(Icons.person_outline_rounded),
            label: Text(tr('Tek başıma çalış')),
          ),
          const SizedBox(height: 8),
          Text(
            tr('Katılanlar bu cihazla aynı Wi-Fi ağında ya da senin telefonunun erişim noktasına (hotspot) bağlı olmalı.'),
            textAlign: TextAlign.center,
            style: TextStyle(color: muted),
          ),
        ];
        if (!wide) return ListView(padding: const EdgeInsets.all(16), children: [...left, ...right]);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _pill(IconData icon, String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(20)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.white),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );

  // ———————————————————————————— Canlı yarışma

  static String _clock(int s) {
    final h = s ~/ 3600, m = (s % 3600) ~/ 60, x = s % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return h > 0 ? '$h:${two(m)}:${two(x)}' : '${two(m)}:${two(x)}';
  }

  List<String> get _urls => widget.debugUrl != null ? [widget.debugUrl!] : (_server?.urls ?? const []);
  String? get _qrUrl => widget.debugUrl != null ? '${widget.debugUrl}/?k=${_session?.roomCode}' : _server?.qrUrl;

  Widget _joinCard(OnlineExamSession s) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final url = _qrUrl;
    return RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Text(tr('Yarışmaya katıl'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            if (url != null)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: SizedBox.square(dimension: 200, child: AdQr(url)),
              )
            else
              Text(
                tr('Wi-Fi ağı bulunamadı. Bu cihazı bir Wi-Fi ağına bağlayın ya da telefonunuzun erişim noktasını (hotspot) açın.'),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 14),
            Text(tr('Oda kodu'), style: TextStyle(fontSize: 14, color: t.colorScheme.onSurface.withValues(alpha: 0.7))),
            SelectableText(
              '${s.roomCode.substring(0, 3)} ${s.roomCode.substring(3)}',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                letterSpacing: 6,
                color: NColors.readable(NColors.emerald, dark: dark),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 8),
            for (final u in _urls) SelectableText(u, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              tr('Karekodu okut ya da adresi tarayıcıya yaz; sonra takma adını gir.'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: t.colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _live(OnlineExamSession s) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final list = s.leaderboard();
    final graded = s.items.where((q) => q.graded).length;
    final mine = s.seats.values.where((x) => x.device == 'host').firstOrNull;
    final controls = RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              s.ended
                  ? tr('Yarışma bitti')
                  : s.started
                  ? tr('Yarışma sürüyor · {0} / {1} kişi bitirdi', [s.submittedCount, s.joinedSeats.length])
                  : tr('{0} kişi katıldı, başlatman bekleniyor', [s.joinedSeats.length]),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            if (!s.started)
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: NColors.buttonBg(dark),
                  foregroundColor: Colors.white,
                ),
                onPressed: s.joinedSeats.isEmpty && mine == null ? null : () => s.start(),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(tr('Yarışmayı başlat')),
              ),
            if (!s.ended) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                onPressed: () => _hostPlay(s),
                icon: const Icon(Icons.sports_esports_outlined),
                label: Text(mine == null ? tr('Ben de yarışayım') : tr('Sorularıma dön')),
              ),
            ],
            if (s.started && !s.ended) ...[
              const SizedBox(height: 8),
              TextButton.icon(onPressed: _end, icon: const Icon(Icons.flag_outlined), label: Text(tr('Yarışmayı bitir'))),
            ],
            if (s.ended) ...[
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                onPressed: () => _share(s),
                icon: const Icon(Icons.ios_share_rounded),
                label: Text(tr('Sıralamayı paylaş')),
              ),
              if (mine != null) ...[
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => _play(s, mine.token!),
                  icon: const Icon(Icons.fact_check_outlined),
                  label: Text(tr('Cevaplarımı ve kaynakları gör')),
                ),
              ],
            ],
            const SizedBox(height: 8),
            _archiveActions(s),
          ],
        ),
      ),
    );
    final board = RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.emoji_events_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(tr('Sıralama'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ),
                Text(tr('{0} kişi', [list.length])),
              ],
            ),
            const SizedBox(height: 10),
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(tr('Henüz kimse katılmadı.'), textAlign: TextAlign.center),
              ),
            for (final (i, r) in list.indexed)
              RaceRow(rank: i + 1, score: r, graded: graded, total: s.items.length, me: identical(r.seat, mine), now: s.now()),
          ],
        ),
      ),
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 900) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (!s.ended) ...[_joinCard(s), const SizedBox(height: 16)],
              controls,
              const SizedBox(height: 16),
              board,
            ],
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 380,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!s.ended) ...[_joinCard(s), const SizedBox(height: 16)],
                    controls,
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(child: board),
            ],
          ),
        );
      },
    );
  }

  Widget _soloDone(OnlineExamSession s) {
    final mine = s.seats.values.where((x) => x.device == 'host').firstOrNull;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.school_outlined, size: 56),
            const SizedBox(height: 12),
            Text(
              s.exam.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            if (mine != null)
              FilledButton.icon(
                onPressed: () => _play(s, mine.token!),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(mine.submitted ? tr('Cevaplarımı ve kaynakları gör') : tr('Kaldığım yerden devam et')),
              ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () {
                _tick?.cancel();
                s.removeListener(_changed);
                s.dispose();
                setState(() {
                  _session = null;
                  _solo = false;
                });
              },
              icon: const Icon(Icons.refresh_rounded),
              label: Text(tr('Yeni sorularla tekrar')),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: _archiveActions(s)),
          ],
        ),
      ),
    );
  }
}

/// Sıralama tablosunda bir satır.
/// Yarışmacının avatarı: renkli daire içinde simge.
class RaceAvatarBadge extends StatelessWidget {
  final (int, int) avatar;
  final double size;
  final bool selected;
  const RaceAvatarBadge({super.key, required this.avatar, this.size = 34, this.selected = false});

  static const emojiFonts = ['Noto Color Emoji', 'Apple Color Emoji', 'Segoe UI Emoji'];

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: Color(RaceAvatar.colors[avatar.$2]),
      shape: BoxShape.circle,
      border: selected ? Border.all(color: Theme.of(context).colorScheme.onSurface, width: 3) : null,
    ),
    child: Text(
      RaceAvatar.emojis[avatar.$1],
      textScaler: TextScaler.noScaling,
      style: TextStyle(fontSize: size * 0.56, height: 1.1, fontFamilyFallback: emojiFonts),
    ),
  );
}

/// Avatar seçici: 96 simge ve 16 renk, "Rastgele" düğmesi.
class RaceAvatarPicker extends StatelessWidget {
  final (int, int) value;
  final ValueChanged<(int, int)> onChanged;
  const RaceAvatarPicker({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          RaceAvatarBadge(avatar: value, size: 56),
          const SizedBox(width: 12),
          Expanded(child: Text(tr('Avatarın'), style: const TextStyle(fontWeight: FontWeight.w800))),
          TextButton.icon(
            onPressed: () {
              final r = math.Random();
              onChanged((r.nextInt(RaceAvatar.emojis.length), r.nextInt(RaceAvatar.colors.length)));
            },
            icon: const Icon(Icons.casino_outlined),
            label: Text(tr('Rastgele')),
          ),
        ]),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: GridView.count(
            crossAxisCount: 8,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            children: [
              for (var i = 0; i < RaceAvatar.emojis.length; i++)
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => onChanged((i, value.$2)),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == value.$1 ? NColors.emerald.withValues(alpha: 0.18) : null,
                      border: i == value.$1 ? Border.all(color: NColors.emerald, width: 2) : null,
                    ),
                    child: Text(
                      RaceAvatar.emojis[i],
                      textScaler: TextScaler.noScaling,
                      style: const TextStyle(fontSize: 20, fontFamilyFallback: RaceAvatarBadge.emojiFonts),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(tr('Rengi'), style: TextStyle(color: t.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (var c = 0; c < RaceAvatar.colors.length; c++)
            Semantics(
              button: true,
              selected: c == value.$2,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => onChanged((value.$1, c)),
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Color(RaceAvatar.colors[c]),
                    shape: BoxShape.circle,
                    border: c == value.$2 ? Border.all(color: t.colorScheme.onSurface, width: 3) : null,
                  ),
                ),
              ),
            ),
        ]),
      ],
    );
  }
}

class RaceRow extends StatelessWidget {
  final int rank;
  final RaceScore score;
  final int graded;
  final int total;
  final bool me;
  final DateTime now;
  const RaceRow({
    super.key,
    required this.rank,
    required this.score,
    required this.graded,
    required this.total,
    this.me = false,
    required this.now,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final medal = switch (rank) {
      1 => const Color(0xFFB8860B),
      2 => const Color(0xFF6B7587),
      3 => const Color(0xFF9A5B2E),
      _ => NColors.ink,
    };
    final seat = score.seat;
    final online = seat.device == 'host' || seat.onlineAt(now);
    final answered = seat.answered;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: t.colorScheme.surfaceContainerHighest.withValues(alpha: dark ? 0.35 : 0.55),
        borderRadius: BorderRadius.circular(12),
        border: me ? Border.all(color: NColors.emerald, width: 2) : null,
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: dark && rank > 3 ? const Color(0xFF26324A) : medal, shape: BoxShape.circle),
            child: Text(
              '$rank',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 8),
          RaceAvatarBadge(avatar: seat.avatarOf, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        score.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    if (me)
                      Text(
                        '  · ${tr('sen')}',
                        style: TextStyle(
                          color: NColors.readable(NColors.emerald, dark: dark),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : answered / total,
                    minHeight: 6,
                    backgroundColor: t.colorScheme.outlineVariant.withValues(alpha: 0.4),
                    color: NColors.emerald,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${score.correct} / $graded',
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, fontFeatures: [FontFeature.tabularFigures()]),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (seat.submitted)
                    Icon(Icons.flag_rounded, size: 14, color: NColors.readable(NColors.emerald, dark: dark))
                  else
                    Icon(Icons.circle, size: 9, color: online ? NColors.emerald : NColors.coral),
                  const SizedBox(width: 4),
                  Text(
                    _RaceScreenState._clock(score.time.inSeconds),
                    style: TextStyle(
                      fontSize: 12,
                      color: t.colorScheme.onSurface.withValues(alpha: 0.65),
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Yarışmayı bu cihazda çözmek: kurucu ve "Tek başıma çalış" için.
/// Öğrencinin tarayıcıda gördüğünün aynısı (soru, şıklar, anında doğru
/// cevap, çözüm, nottaki kaynak, sıralama).
class RacePlayScreen extends StatefulWidget {
  final OnlineExamSession session;
  final String token;
  const RacePlayScreen({super.key, required this.session, required this.token});

  @override
  State<RacePlayScreen> createState() => _RacePlayScreenState();
}

class _RacePlayScreenState extends State<RacePlayScreen> {
  int _cur = 0;
  DateTime _qStart = DateTime.now();
  final _typed = TextEditingController();
  final _multi = <int>{};
  int _typedFor = -1;

  OnlineExamSession get s => widget.session;

  @override
  void initState() {
    super.initState();
    s.addListener(_changed);
  }

  @override
  void dispose() {
    s.removeListener(_changed);
    _typed.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  int _spent() {
    final now = DateTime.now();
    final ms = now.difference(_qStart).inMilliseconds;
    _qStart = now;
    return ms;
  }

  void _go(int i, int n) {
    if (i < 0 || i >= n) return;
    final ms = _spent();
    s.event(widget.token, 'time', ms: ms, shown: _cur);
    setState(() {
      _cur = i;
      _multi.clear();
    });
  }

  Future<void> _finish(Map<String, Object?> paper) async {
    final qs = (paper['questions'] as List).cast<Map>();
    final blank = qs.where((q) => (q['marked'] as List).isEmpty && ((q['typed'] as String?) ?? '').trim().isEmpty).length;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Bitirilsin mi?')),
        content: Text(blank == 0 ? tr('Bütün soruları cevapladın.') : tr('{0} soru boş.', [blank])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Bitir'))),
        ],
      ),
    );
    if (go == true) {
      s.event(widget.token, 'time', ms: _spent(), shown: _cur);
      s.submit(widget.token);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = s.paper(widget.token);
    final p = r.data;
    final t = Theme.of(context);
    Widget body;
    if (!r.ok) {
      body = Center(child: Text(tr('Yarışmaya ulaşılamadı.')));
    } else if (p['submitted'] == true || s.ended) {
      body = _result(p);
    } else if (p['started'] != true) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.hourglass_top_rounded, size: 48),
              const SizedBox(height: 12),
              Text(tr('Yarışma henüz başlamadı. Önceki ekrandan "Yarışmayı başlat" deyince sorular açılır.'), textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    } else {
      body = _question(p);
    }
    final rem = p['remaining'] as int?;
    return Scaffold(
      appBar: AppBar(
        title: Text(s.exam.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          if (rem != null && p['submitted'] != true)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  _RaceScreenState._clock(rem),
                  style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, fontFeatures: const [FontFeature.tabularFigures()]),
                ),
              ),
            ),
        ],
      ),
      body: body,
    );
  }

  Widget _question(Map<String, Object?> p) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final qs = (p['questions'] as List).cast<Map>();
    if (qs.isEmpty) return const SizedBox();
    if (_cur >= qs.length) _cur = qs.length - 1;
    final q = qs[_cur];
    final fb = q['fb'] as Map?;
    final instant = p['feedback'] == OnlineFeedback.instant.name;
    final open = q['open'] == true;
    final tf = q['tf'] == true;
    final multi = q['multi'] == true;
    final marked = (q['marked'] as List).cast<int>().toSet();
    final choices = ((q['choices'] as List?) ?? const []).cast<String>();
    final choiceImages = ((q['choiceImages'] as List?) ?? const []).cast<String?>();
    final count = q['count'] as int;
    final locked = fb != null;
    final allowBack = p['allowBack'] == true;
    if (_typedFor != _cur) {
      _typed.text = (q['typed'] as String?) ?? '';
      _typedFor = _cur;
    }
    if (multi && _multi.isEmpty && marked.isNotEmpty) _multi.addAll(marked);
    final right = ((fb?['right'] as List?) ?? const []).cast<int>().toSet();
    final answered = qs.where((x) => (x['marked'] as List).isNotEmpty || ((x['typed'] as String?) ?? '').trim().isNotEmpty).length;

    void choose(int c) {
      if (locked) return;
      if (multi) {
        setState(() => _multi.contains(c) ? _multi.remove(c) : _multi.add(c));
        s.answer(widget.token, _cur, _multi.toList(), ms: _spent());
      } else {
        s.answer(widget.token, _cur, instant || !marked.contains(c) ? [c] : const [], ms: _spent());
      }
    }

    Widget choice(int c) {
      final on = multi ? _multi.contains(c) : marked.contains(c);
      final isRight = right.contains(c);
      final Color border;
      final Color? fill;
      if (locked && isRight) {
        border = NColors.emerald;
        fill = NColors.emerald.withValues(alpha: 0.14);
      } else if (locked && on) {
        border = NColors.coral;
        fill = NColors.coral.withValues(alpha: 0.12);
      } else if (on) {
        border = NColors.emerald;
        fill = NColors.emerald.withValues(alpha: 0.10);
      } else {
        border = t.colorScheme.outlineVariant;
        fill = null;
      }
      final letter = 'ABCDEFGH'[c];
      final label = tf ? (c == 0 ? tr('Doğru') : tr('Yanlış')) : (c < choices.length ? choices[c] : '');
      final img = c < choiceImages.length ? choiceImages[c] : null;
      final badge = locked && isRight ? NColors.emerald : (locked && on ? NColors.coral : (on ? NColors.emerald : null));
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Material(
          color: fill ?? t.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: border, width: 2),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: locked ? null : () => choose(c),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: badge,
                      border: badge == null ? Border.all(color: t.colorScheme.outlineVariant, width: 2) : null,
                    ),
                    child: Text(
                      letter,
                      style: TextStyle(fontWeight: FontWeight.w800, color: badge == null ? null : Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (label.isNotEmpty) Text(label, style: const TextStyle(fontSize: 16)),
                        if (img != null) _image(img, maxHeight: 160),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final board = p['board'] as Map?;
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 1000;
        final main = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RoundedPanel(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          decoration: BoxDecoration(
                            color: dark ? const Color(0xFF26324A) : NColors.ink,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${q['n']} / ${qs.length}',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (q['level'] != null) _level(q['level'] as String),
                        const Spacer(),
                        if ((q['section'] as String?)?.isNotEmpty ?? false)
                          Flexible(
                            child: Text(
                              q['section'] as String,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: NColors.readable(NColors.emerald, dark: dark),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (q['passage'] != null || q['passageImage'] != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (q['passage'] != null) Text(q['passage'] as String),
                            if (q['passageImage'] != null) _image(q['passageImage'] as String),
                          ],
                        ),
                      ),
                    if (q['text'] != null) Text(q['text'] as String, style: const TextStyle(fontSize: 17, height: 1.45)),
                    if (q['items'] != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final (i, it) in (q['items'] as List).cast<String>().indexed)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text('${const ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'][i % 10]}. $it'),
                              ),
                          ],
                        ),
                      ),
                    if (q['image'] != null) _image(q['image'] as String),
                    const SizedBox(height: 14),
                    if (open) ...[
                      TextField(
                        controller: _typed,
                        enabled: !locked,
                        minLines: 2,
                        maxLines: 8,
                        decoration: InputDecoration(border: const OutlineInputBorder(), hintText: tr('Cevabını buraya yaz')),
                        onChanged: instant ? null : (v) => s.answer(widget.token, _cur, const [], text: v, ms: _spent()),
                      ),
                      if (instant && !locked)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: FilledButton(
                            onPressed: () {
                              if (_typed.text.trim().isEmpty) return;
                              s.answer(widget.token, _cur, const [], text: _typed.text.trim(), ms: _spent());
                            },
                            child: Text(tr('Cevabı gönder')),
                          ),
                        ),
                    ] else ...[
                      if (multi && !locked)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(tr('Birden çok şık seçebilirsin.'), style: t.textTheme.bodySmall),
                        ),
                      for (var i = 0; i < count; i++) choice(i),
                      if (multi && instant && !locked && _multi.isNotEmpty)
                        FilledButton(
                          onPressed: () => s.answer(widget.token, _cur, _multi.toList(), check: true, ms: _spent()),
                          child: Text(tr('Cevabı kontrol et')),
                        ),
                    ],
                    if (fb != null) RaceFeedback(fb: fb.cast<String, Object?>(), letters: tf ? null : 'ABCDEFGH', image: _image),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        if (allowBack)
                          Expanded(
                            child: OutlinedButton(onPressed: _cur == 0 ? null : () => _go(_cur - 1, qs.length), child: Text(tr('Önceki'))),
                          ),
                        if (allowBack) const SizedBox(width: 10),
                        Expanded(
                          child: _cur >= qs.length - 1
                              ? FilledButton(
                                  style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: Colors.white),
                                  onPressed: () => _finish(p),
                                  child: Text(tr('Bitir')),
                                )
                              : FilledButton(onPressed: () => _go(_cur + 1, qs.length), child: Text(tr('Sonraki'))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(tr('{0} / {1} cevaplandı', [answered, qs.length]), textAlign: TextAlign.center),
          ],
        );
        final side = board == null ? null : RaceBoard(board: board.cast<String, Object?>());
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide && side != null ? 1200 : 760),
              child: wide && side != null
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: main),
                        const SizedBox(width: 16),
                        Expanded(flex: 2, child: side),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        main,
                        if (side != null) ...[const SizedBox(height: 16), side],
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _level(String level) {
    final d = Difficulty.values.where((x) => x.name == level).firstOrNull;
    if (d == null) return const SizedBox();
    final c = switch (d) {
      Difficulty.easy => NColors.emerald,
      Difficulty.medium => NColors.amber,
      Difficulty.hard => NColors.coral,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(8)),
      child: Text(
        d.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: NColors.readable(c, dark: Theme.of(context).brightness == Brightness.dark),
        ),
      ),
    );
  }

  Widget _image(String id, {double? maxHeight}) {
    final bytes = BankStore.instance.imageBytes(id);
    if (bytes == null) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight ?? 360),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.memory(bytes, fit: BoxFit.contain),
        ),
      ),
    );
  }

  Widget _result(Map<String, Object?> p) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final res = (p['result'] as Map?)?.cast<String, Object?>() ?? _fallbackResult();
    final qs = (p['questions'] as List).cast<Map>();
    final review = ((res['review'] as List?) ?? const []).cast<Map>();
    final rank = res['rank'] as int? ?? 0;
    final total = res['total'] as int? ?? 0;
    final board = p['board'] as Map?;
    Widget stat(String v, String l, Color? c) => Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              v,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: c == null ? null : NColors.readable(c, dark: dark),
              ),
            ),
            Text(l),
          ],
        ),
      ),
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RoundedPanel(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        total > 1 && rank <= 3 ? Icons.emoji_events_rounded : Icons.school_rounded,
                        size: 56,
                        color: total > 1 && rank == 1 ? const Color(0xFFB8860B) : NColors.readable(NColors.emerald, dark: dark),
                      ),
                      Text(tr('Bitirdin!'), style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                      if (total > 1) ...[
                        const SizedBox(height: 6),
                        Text(
                          tr('{0}. oldun · {1} kişi arasında', [rank, total]),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: NColors.readable(NColors.emerald, dark: dark),
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          stat('${res['correct'] ?? 0}', tr('Doğru'), NColors.emerald),
                          stat('${res['wrong'] ?? 0}', tr('Yanlış'), NColors.coral),
                          stat('${res['blank'] ?? 0}', tr('Boş'), null),
                          stat('%${res['percent'] ?? 0}', tr('Başarı'), null),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('${tr('Süre')}: ${_RaceScreenState._clock((res['seconds'] as int?) ?? 0)}'),
                    ],
                  ),
                ),
              ),
              if (board != null) ...[const SizedBox(height: 16), RaceBoard(board: board.cast<String, Object?>(), full: true)],
              if (review.isNotEmpty) ...[
                const SizedBox(height: 16),
                RoundedPanel(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(tr('Soru soru cevaplar ve kaynaklar'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        for (final rv in review) ...[
                          const Divider(height: 28),
                          () {
                            final n = rv['n'] as int;
                            final q = n - 1 < qs.length ? qs[n - 1] : const {};
                            final tf = q['tf'] == true;
                            final mine = q['open'] == true
                                ? ((q['typed'] as String?) ?? '')
                                : ((q['marked'] as List?) ?? const [])
                                      .cast<int>()
                                      .map((c) => tf ? (c == 0 ? tr('Doğru') : tr('Yanlış')) : 'ABCDEFGH'[c])
                                      .join(', ');
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text('$n. ${(q['text'] as String?) ?? ''}', style: const TextStyle(fontWeight: FontWeight.w600)),
                                RaceFeedback(fb: rv.cast<String, Object?>(), letters: tf ? null : 'ABCDEFGH', mine: mine, image: _image),
                              ],
                            );
                          }(),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Map<String, Object?> _fallbackResult() {
    final seat = s.seatByToken(widget.token);
    if (seat == null) return const {};
    final sc = s.scoreOf(seat);
    final list = s.leaderboard();
    return {
      'correct': sc.correct,
      'wrong': sc.wrong,
      'blank': sc.blank,
      'percent': sc.percent,
      'seconds': sc.time.inSeconds,
      'rank': list.indexWhere((r) => identical(r.seat, seat)) + 1,
      'total': list.length,
      'review': [
        for (var v = 0; v < seat.order.length; v++) {'n': v + 1, ...s.reveal(seat, seat.order[v])},
      ],
    };
  }
}

/// Doğru cevap, çözüm ve ders notundaki kaynak kutusu.
class RaceFeedback extends StatelessWidget {
  final Map<String, Object?> fb;

  /// Şık harfleri (null = Doğru/Yanlış sorusu).
  final String? letters;

  /// Sonuç ekranında öğrencinin kendi cevabı.
  final String? mine;
  final Widget Function(String id, {double? maxHeight}) image;

  const RaceFeedback({super.key, required this.fb, this.letters, this.mine, required this.image});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final ok = fb['ok'] as bool?;
    final right = ((fb['right'] as List?) ?? const []).cast<int>();
    String name(int c) => letters == null ? (c == 0 ? tr('Doğru') : tr('Yanlış')) : letters![c];
    final blank = mine != null && mine!.trim().isEmpty;
    final Color bg = ok == true ? NColors.deepEmerald : (ok == false ? NColors.coral : (dark ? const Color(0xFF26324A) : NColors.ink));
    final verdict = ok == true
        ? tr('Doğru!')
        : ok == false
        ? '${blank ? tr('Boş bırakıldı') : tr('Yanlış')}${right.isEmpty ? '' : ' · ${tr('Doğru cevap: {0}', [right.map(name).join(', ')])}'}'
        : '${tr('Örnek cevapla karşılaştır')} · ${tr('Puana katılmaz')}';
    Widget box(String title, Widget child, {bool src = false}) => Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: src ? const BorderDirectional(start: BorderSide(color: NColors.emerald, width: 4)) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
              color: t.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
    final source = (fb['source'] as String?) ?? '';
    final quote = (fb['quote'] as String?) ?? '';
    final excerpt = (fb['excerpt'] as String?) ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 14),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(
                ok == true ? Icons.check_circle_rounded : (ok == false ? Icons.cancel_rounded : Icons.edit_note_rounded),
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  verdict,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
        if (mine != null && mine!.trim().isNotEmpty) box(tr('Senin cevabın'), Text(mine!)),
        if (fb['answer'] != null) box(tr('Doğru cevap'), Text(fb['answer'] as String)),
        if (fb['solution'] != null || fb['solutionImage'] != null)
          box(
            tr('Çözüm'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (fb['solution'] != null) Text(fb['solution'] as String),
                if (fb['solutionImage'] != null) image(fb['solutionImage'] as String),
              ],
            ),
          ),
        if (source.isNotEmpty || quote.isNotEmpty)
          box(
            tr('Ders notundaki kaynak'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (source.isNotEmpty) Text(source, style: const TextStyle(fontWeight: FontWeight.w700)),
                if (quote.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text('“$quote”', style: const TextStyle(fontStyle: FontStyle.italic)),
                  ),
                if (excerpt.isNotEmpty)
                  Theme(
                    data: t.copyWith(dividerColor: Colors.transparent),
                    child: Material(
                      type: MaterialType.transparency,
                      child: ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        childrenPadding: const EdgeInsets.only(bottom: 6),
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        title: Text(
                          tr('Notta devamını oku'),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: NColors.readable(NColors.emerald, dark: dark),
                          ),
                        ),
                        children: [Text(excerpt)],
                      ),
                    ),
                  ),
              ],
            ),
            src: true,
          ),
      ],
    );
  }
}

/// Öğrencinin gördüğü sıralama tablosu (ilk 10 ve kendi sırası).
class RaceBoard extends StatelessWidget {
  final Map<String, Object?> board;
  final bool full;
  const RaceBoard({super.key, required this.board, this.full = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final top = ((board['top'] as List?) ?? const []).cast<Map>();
    if (top.isEmpty) return const SizedBox();
    final graded = board['graded'] as int? ?? 0;
    final rows = top.take(full ? 10 : 5).toList();
    final mine =
        (board['mine'] as Map?) ?? ((board['rank'] as int? ?? 0) > rows.length ? top.elementAtOrNull((board['rank'] as int) - 1) : null);
    Widget row(Map r) {
      final rank = r['rank'] as int;
      final me = r['me'] == true;
      final medal = switch (rank) {
        1 => const Color(0xFFB8860B),
        2 => const Color(0xFF6B7587),
        3 => const Color(0xFF9A5B2E),
        _ => dark ? const Color(0xFF26324A) : NColors.ink,
      };
      return Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: t.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(10),
          border: me ? Border.all(color: NColors.emerald, width: 2) : null,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: medal,
              child: Text(
                '$rank',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${r['name']}${r['done'] == true ? ' · ${tr('bitirdi')}' : ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              '${r['correct']} / $graded',
              style: const TextStyle(fontWeight: FontWeight.w900, fontFeatures: [FontFeature.tabularFigures()]),
            ),
          ],
        ),
      );
    }

    return RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.emoji_events_outlined),
                const SizedBox(width: 8),
                Text(tr('Sıralama'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 10),
              child: Text(
                tr('{0}. sıradasın · {1} kişi', [board['rank'], board['total']]),
                style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.65)),
              ),
            ),
            for (final r in rows) row(r),
            if (mine != null && (mine['rank'] as int) > rows.length) row(mine),
          ],
        ),
      ),
    );
  }
}
