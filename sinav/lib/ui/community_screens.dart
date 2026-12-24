import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/community.dart';
import '../core/content.dart';
import '../core/progress.dart';
import '../l10n/l10n.dart';
import 'focus_screen.dart';
import 'guide_screens.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

/// Toplulukta görünen takma adı sorar (yoksa). Ad, soyad gerekmez.
Future<bool> ensureNick(BuildContext context) async {
  final p = ProgressScope.read(context);
  if (p.nickname.trim().length >= 2) return true;
  final ctl = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(tr('Takma adın')),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Ligde, gruplarda ve yorumlarda bu ad görünür. Gerçek adını yazmak zorunda değilsin.'), style: TextStyle(color: ctx.c.sub, height: 1.4)),
        const SizedBox(height: 12),
        TextField(controller: ctl, autofocus: true, maxLength: 20, decoration: InputDecoration(hintText: tr('Örn. KpssKartalı'), hintMaxLines: 8)),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
        FilledButton(onPressed: () => Navigator.pop(ctx, ctl.text.trim().length >= 2), child: Text(tr('Kaydet'))),
      ],
    ),
  );
  if (ok == true) p.setNickname(ctl.text.trim());
  return ok == true;
}

/// Hata ya da yükleniyor kartı.
class _State extends StatelessWidget {
  final bool loading;
  final CommunityError? error;
  final VoidCallback onRetry;
  const _State({required this.loading, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    if (loading) return const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()));
    if (error == null) return const SizedBox.shrink();
    return SCard(
      color: c.accSoft,
      child: Row(children: [
        Icon(error!.code == 'offline' ? Icons.wifi_off_rounded : Icons.cloud_off_rounded, color: c.accInk),
        const SizedBox(width: 10),
        Expanded(child: Text(error!.message, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, height: 1.4))),
        TextButton(onPressed: onRetry, child: Text(tr('Tekrar dene'))),
      ]),
    );
  }
}

/// Yükle-göster kalıbı: [load] sunucudan getirir.
mixin _Loads<T extends StatefulWidget> on State<T> {
  bool loading = true;
  CommunityError? error;

  Future<void> load();

  Future<void> run(Future<void> Function() f) async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      await f();
    } on CommunityError catch (e) {
      if (mounted) setState(() => error = e);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (!await ensureNick(context)) {
        if (mounted) Navigator.of(context).maybePop();
        return;
      }
      load();
    });
  }
}

String _endsIn(num endsMs) {
  final left = DateTime.fromMillisecondsSinceEpoch(endsMs.toInt()).difference(DateTime.now());
  if (left.inDays >= 1) return tr('{0} gün {1} saat kaldı', [left.inDays, left.inHours % 24]);
  if (left.inHours >= 1) return tr('{0} saat kaldı', [left.inHours]);
  return tr('{0} dakika kaldı', [math.max(0, left.inMinutes)]);
}

// =============================================================================
// Topluluk merkezi

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final items = <(IconData, String, String, Widget)>[
      (Icons.emoji_events_outlined, tr('Haftalık lig'), tr('30 kişilik ligde yarış, üst lige çık'), const LeagueScreen()),
      (Icons.public_rounded, tr('Türkiye geneli deneme'), tr('Herkes aynı soruları çözer, gerçek sıralama'), const NationalMockScreen()),
      (Icons.groups_2_outlined, tr('Birlikte çalış'), tr('Odak modunu aç, kimlerin çalıştığını gör'), const FocusScreen()),
      (Icons.school_outlined, tr('Sınıf ve kurs grupları'), tr('Kodla katıl; öğretmen panosu ve ödev'), const GroupsScreen()),
      (Icons.apartment_rounded, tr('Kurum ligi'), tr('Dershaneler ve sınıflar arası deneme ligi'), const InstitutionsScreen()),
      (Icons.auto_stories_outlined, tr('Başarı hikâyeleri'), tr('Kazananlar nasıl çalıştı?'), const StoriesScreen()),
      (Icons.map_outlined, tr('Kadro ve tercih rehberi'), tr('Tercih adımları, il il tercih listem'), const PreferenceGuideScreen()),
      (Icons.slow_motion_video_rounded, tr('Kısa anlatımlar'), tr('60 saniyede "Sınavda çıkar" kartları'), const ShortLessonsScreen()),
    ];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Topluluk'), maxLines: 2)),
      body: PageBody(max: 980, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'students',
          child: Row(children: [
            const Icon(Icons.diversity_3_rounded, color: Colors.white, size: 34),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.nickname.isEmpty ? tr('Takma adla katıl') : p.nickname,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                const SizedBox(height: 4),
                Text(tr('Hesap yok, e-posta yok. Yalnız takma adın ve haftalık puanın ({0}) paylaşılır.', [p.weekXp]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .8), height: 1.35)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, box) {
          final cols = box.maxWidth > 700 ? 3 : 2;
          final w = (box.maxWidth - (cols - 1) * 10) / cols;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final it in items)
              SizedBox(
                width: w,
                child: SCard(
                  onTap: () => _push(context, it.$4),
                  padding: const EdgeInsets.all(14),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 132),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(13)),
                        child: Icon(it.$1, color: c.accInk),
                      ),
                      const SizedBox(height: 10),
                      FitText(it.$2, maxLines: 2, minScale: 0.75, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15, height: 1.2)),
                      const SizedBox(height: 2),
                      Text(it.$3, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
                    ]),
                  ),
                ),
              ),
          ]);
        }),
        const SizedBox(height: 14),
        Text(tr('Kaba ya da kişisel bilgi içeren yazılar süzülür; üç kişinin bildirdiği yorum gizlenir.'),
            textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12)),
      ]),
    );
  }
}

// =============================================================================
// Haftalık lig

class LeagueScreen extends StatefulWidget {
  const LeagueScreen({super.key});
  @override
  State<LeagueScreen> createState() => _LeagueScreenState();
}

class _LeagueScreenState extends State<LeagueScreen> with _Loads {
  Map<String, dynamic>? data;

  @override
  Future<void> load() => run(() async {
        final d = await Community.league(ProgressScope.read(context));
        if (mounted) setState(() => data = d);
      });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final d = data;
    final tier = (d?['tier'] as num?)?.toInt() ?? 0;
    final players = [for (final x in (d?['players'] as List?) ?? const []) x as Map];
    final up = (d?['up'] as num?)?.toInt() ?? 0;
    final down = (d?['down'] as num?)?.toInt() ?? 0;
    final tc = Color(leagueTierColors[tier]);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Haftalık lig'), maxLines: 2)),
      body: RefreshIndicator(
        onRefresh: load,
        child: PageBody(children: [
          SCard(
            gradient: LinearGradient(colors: [tc, Color.lerp(tc, Colors.black, .35)!], begin: Alignment.topLeft, end: Alignment.bottomRight),
            child: Row(children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: .18), shape: BoxShape.circle),
                child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 36),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('{0} ligi', [tr(leagueTiers[tier])]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 22)),
                  const SizedBox(height: 2),
                  Text(p.exam.name, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w600)),
                  if (d?['ends'] != null) Text(_endsIn(d!['ends'] as num), style: TextStyle(color: Colors.white.withValues(alpha: .85))),
                ]),
              ),
              Column(children: [
                Text('${p.weekXp}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 26)),
                Text(tr('puan'), style: TextStyle(color: Colors.white.withValues(alpha: .8))),
              ]),
            ]),
          ),
          const SizedBox(height: 8),
          Row(children: [
            for (var i = 0; i < leagueTiers.length; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(children: [
                    Container(height: 6, decoration: BoxDecoration(color: Color(leagueTierColors[i]).withValues(alpha: i <= tier ? 1 : .25), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(height: 4),
                    Text(tr(leagueTiers[i]), style: TextStyle(fontSize: 11, color: i == tier ? c.ink : c.mute, fontWeight: i == tier ? FontWeight.w800 : FontWeight.w500)),
                  ]),
                ),
              ),
          ]),
          const SizedBox(height: 10),
          _State(loading: loading, error: error, onRetry: load),
          if (!loading && error == null) ...[
            for (var i = 0; i < players.length; i++) _row(c, i, players[i], up, down, players.length),
            const SizedBox(height: 8),
            SCard(
              color: c.emSoft,
              child: Text(
                tr('Puan nasıl kazanılır: doğru cevap 10, yanlış 2, odak dakikası 2, okunan konu 15, hap bilgi 1. Hafta pazartesi başlar; ilk {0} üst lige çıkar, son {0} bir alt lige iner.', [5]),
                style: TextStyle(color: c.ink, height: 1.45),
              ),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _row(SinavColors c, int i, Map x, int up, int down, int n) {
    final me = x['me'] == true;
    final zoneUp = i < up;
    final zoneDown = down > 0 && n >= 10 && i >= n - down;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: SCard(
        color: me ? c.accSoft : (zoneUp ? c.emSoft : null),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(children: [
          SizedBox(width: 30, child: Text('${i + 1}', style: TextStyle(fontWeight: FontWeight.w800, color: zoneUp ? c.em : (zoneDown ? c.bad : c.sub)))),
          if (zoneUp) Icon(Icons.arrow_upward_rounded, size: 16, color: c.em) else if (zoneDown) Icon(Icons.arrow_downward_rounded, size: 16, color: c.bad) else const SizedBox(width: 16),
          const SizedBox(width: 8),
          Expanded(child: Text('${x['nick']}${me ? ' · ${tr('sen')}' : ''}', style: TextStyle(fontWeight: me ? FontWeight.w800 : FontWeight.w600, color: c.ink))),
          Text('${x['xp']}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        ]),
      ),
    );
  }
}

// =============================================================================
// Türkiye geneli deneme

class NationalMockScreen extends StatefulWidget {
  const NationalMockScreen({super.key});
  @override
  State<NationalMockScreen> createState() => _NationalMockScreenState();
}

class _NationalMockScreenState extends State<NationalMockScreen> with _Loads {
  Map<String, dynamic>? stats;
  Map<String, dynamic>? mine;

  String get _key => '${Community.isoWeek(DateTime.now())}:${ProgressScope.read(context).activeExam}';

  @override
  Future<void> load() => run(() async {
        final p = ProgressScope.read(context);
        final s = await Community.mockStats(p);
        Map<String, dynamic>? m;
        if (s['done'] == true || p.mockWeeks.contains(_key)) {
          // Kendi sonucum: aynı sonucu yeniden göndermek sıralamayı getirir (ilk sonuç geçerlidir).
          final title = _title();
          final r = p.results.where((x) => x.title == title && x.examId == p.activeExam).lastOrNull;
          if (r != null) m = await Community.mockSubmit(p, r);
        }
        if (mounted) {
          setState(() {
            stats = m ?? s;
            mine = m;
          });
        }
      });

  String _title() => tr('Türkiye geneli deneme {0}', [Community.isoWeek(DateTime.now())]);

  void _start() {
    final p = ProgressScope.read(context);
    final qs = Community.weeklyMock(p.activeExam);
    if (qs.isEmpty) return;
    final key = _key;
    _push(
      context,
      QuizScreen(
        title: _title(),
        examId: p.activeExam,
        questions: qs,
        mode: QuizMode.exam,
        timeLimit: (qs.length * 75),
        onResult: (r) async {
          p.markMock(key);
          try {
            await Community.mockSubmit(p, r);
          } catch (_) {}
          if (mounted) load();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final qs = Community.weeklyMock(p.activeExam);
    final s = stats;
    final done = mine != null || p.mockWeeks.contains(_key);
    final hist = [for (final x in (s?['histogram'] as List?) ?? List.filled(10, 0)) (x as num).toInt()];
    final total = (s?['total'] as num?)?.toInt() ?? qs.length;
    final myNet = (mine?['net'] as num?)?.toDouble();
    final myBucket = myNet == null || total == 0 ? -1 : (myNet * 10 / total).floor().clamp(0, 9);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Türkiye geneli deneme'), maxLines: 2)),
      body: PageBody(children: [
        SCard(
          gradient: heroGradient(c),
          art: 'results',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            HeroArtRow(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Bu haftanın denemesi'), style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(p.exam.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(tr('{0} soru · {1} dakika · herkes aynı soruları çözer', [qs.length, (qs.length * 75 / 60).round()]),
                  style: TextStyle(color: Colors.white.withValues(alpha: .85))),
              ]),
            ),
            if (s?['ends'] != null) Text(_endsIn(s!['ends'] as num), style: TextStyle(color: Colors.white.withValues(alpha: .85))),
            const SizedBox(height: 14),
            if (!done)
              FilledButton.icon(
                onPressed: qs.isEmpty ? null : _start,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(tr('Denemeye başla')),
              )
            else
              Pill(tr('Bu haftaki denemeyi çözdün'), bg: Colors.white.withValues(alpha: .18), fg: Colors.white, icon: Icons.check_rounded),
          ]),
        ),
        const SizedBox(height: 12),
        _State(loading: loading, error: error, onRetry: load),
        if (!loading && s != null) ...[
          if (mine != null)
            Row(children: [
              Expanded(child: _Big(tr('Sıran'), '${mine!['rank']}', c.accInk)),
              const SizedBox(width: 10),
              Expanded(child: _Big(tr('Net'), fmtNet((mine!['net'] as num).toDouble()), c.em)),
              const SizedBox(width: 10),
              Expanded(child: _Big(tr('Yüzdelik'), '%${mine!['percentile']}', c.ink)),
            ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _Big(tr('Katılan'), '${s['count'] ?? 0}', c.ink)),
            const SizedBox(width: 10),
            Expanded(child: _Big(tr('Ortalama net'), fmtNet((s['avg'] as num? ?? 0).toDouble()), c.ink)),
            const SizedBox(width: 10),
            Expanded(child: _Big(tr('En yüksek'), fmtNet((s['best'] as num? ?? 0).toDouble()), c.ink)),
          ]),
          SectionTitle(tr('Net dağılımı')),
          SCard(
            child: SizedBox(
              height: 140,
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                for (var i = 0; i < 10; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                        Flexible(
                          child: FractionallySizedBox(
                            heightFactor: hist.every((x) => x == 0) ? .02 : math.max(.02, hist[i] / hist.reduce(math.max)),
                            child: Container(decoration: BoxDecoration(color: i == myBucket ? c.acc : c.em.withValues(alpha: .55), borderRadius: BorderRadius.circular(4))),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('%${i * 10}', style: TextStyle(fontSize: 9.5, color: c.mute)),
                      ]),
                    ),
                  ),
              ]),
            ),
          ),
          const SizedBox(height: 10),
          Text(tr('Sıralama her hafta pazartesi sıfırlanır. Aynı nette daha kısa sürede bitiren önde sayılır. Sınıf grubundaysan sonucun kurum ligine de eklenir.'),
              style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4)),
        ],
      ]),
    );
  }
}

class _Big extends StatelessWidget {
  final String label, value;
  final Color color;
  const _Big(this.label, this.value, this.color);
  @override
  Widget build(BuildContext context) => SCard(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(children: [
          FittedBox(child: Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color))),
          Text(label, textAlign: TextAlign.center, style: TextStyle(color: context.c.sub, fontSize: 12, fontWeight: FontWeight.w600)),
        ]),
      );
}

// =============================================================================
// Gruplar ve öğretmen panosu

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  Future<void> _join(BuildContext context) async {
    if (!await ensureNick(context)) return;
    if (!context.mounted) return;
    final code = TextEditingController();
    var share = true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(tr('Gruba katıl')),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: code,
              autofocus: true,
              maxLength: 6,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(labelText: tr('Grup kodu'), hintText: 'AB12CD', hintMaxLines: 8),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: share,
              onChanged: (v) => set(() => share = v),
              title: Text(tr('Öğretmenim haftalık özetimi görsün')),
              subtitle: Text(tr('Çalışma süresi, çözülen soru, zayıf konular')),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Katıl'))),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      final g = await Community.joinGroup(ProgressScope.read(context), code.text, share: share);
      if (context.mounted) _push(context, GroupScreen(group: g));
    } on CommunityError catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _create(BuildContext context) async {
    if (!await ensureNick(context)) return;
    if (!context.mounted) return;
    final name = TextEditingController();
    var join = false;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(tr('Grup kur')),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(tr('Öğretmen, dershane ya da arkadaş grubu için. Kodu öğrencilerine verirsin; haftalık sıralamayı ve (izin verenlerin) çalışmasını görürsün.'),
                style: TextStyle(color: ctx.c.sub, height: 1.4)),
            const SizedBox(height: 10),
            TextField(controller: name, autofocus: true, maxLength: 40, decoration: InputDecoration(labelText: tr('Grup adı'), hintText: tr('Örn. 12-A KPSS Kursu'), hintMaxLines: 8)),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: join,
              onChanged: (v) => set(() => join = v),
              title: Text(tr('Ben de üye olarak sıralamaya gireyim')),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, name.text.trim().length >= 2), child: Text(tr('Kur'))),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      final g = await Community.createGroup(ProgressScope.read(context), name.text.trim(), join: join);
      if (context.mounted) _push(context, GroupScreen(group: g));
    } on CommunityError catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sınıf ve kurs grupları'), maxLines: 2)),
      body: PageBody(children: [
        Row(children: [
          Expanded(child: FilledButton.icon(onPressed: () => _join(context), icon: const Icon(Icons.login_rounded), label: Text(tr('Gruba katıl')))),
          const SizedBox(width: 10),
          Expanded(child: OutlinedButton.icon(onPressed: () => _create(context), icon: const Icon(Icons.add_rounded), label: Text(tr('Grup kur')))),
        ]),
        const SizedBox(height: 12),
        if (p.groups.isEmpty)
          EmptyState(
            icon: Icons.school_outlined,
            title: tr('Henüz grubun yok'),
            text: tr('Öğretmeninden ya da dershanenden aldığın 6 haneli kodla katıl. Öğretmensen grup kurup kodu öğrencilerine ver.'),
          )
        else
          for (final g in p.groups)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                onTap: () => _push(context, GroupScreen(group: g)),
                child: Row(children: [
                  CircleAvatar(backgroundColor: c.accSoft, child: Icon(g.owner ? Icons.co_present_outlined : Icons.groups_outlined, color: c.accInk)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(g.name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text('${g.code} · ${Content.exam(g.exam).name}', style: TextStyle(color: c.sub, fontSize: 12.5)),
                    ]),
                  ),
                  if (g.owner) Pill(tr('Öğretmen'), bg: c.em, fg: Colors.white),
                  Icon(Icons.chevron_right_rounded, color: c.mute),
                ]),
              ),
            ),
      ]),
    );
  }
}

class GroupScreen extends StatefulWidget {
  final CommunityGroup group;
  const GroupScreen({super.key, required this.group});
  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> with _Loads {
  Map<String, dynamic>? data;

  @override
  Future<void> load() => run(() async {
        final p = ProgressScope.read(context);
        try {
          await Community.syncGroups(p);
        } catch (_) {}
        final d = await Community.group(p, widget.group);
        if (mounted) setState(() => data = d);
      });

  Future<void> _task() async {
    final ctl = TextEditingController(text: '${data?['task'] ?? ''}');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Haftalık ödev')),
        content: TextField(controller: ctl, maxLines: 4, maxLength: 400, decoration: InputDecoration(hintText: tr('Örn. Bu hafta Paragraf konusundan 200 soru ve Türkiye geneli deneme'), hintMaxLines: 8)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await run(() => Community.setTask(ProgressScope.read(context), widget.group, ctl.text.trim()));
    load();
  }

  Future<void> _leave() async {
    final p = ProgressScope.read(context);
    try {
      await Community.leaveGroup(p, widget.group);
    } catch (_) {}
    if (mounted) Navigator.of(context).pop();
  }

  void _share() {
    final g = widget.group;
    SharePlus.instance.share(ShareParams(
        text: tr('Netice Sınav uygulamasında "{0}" grubuna katıl. Grup kodu: {1}\nUygulamada Topluluk › Sınıf ve kurs grupları › Gruba katıl.', [g.name, g.code])));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final g = widget.group;
    final d = data;
    final owner = d?['owner'] == true;
    final members = [for (final x in (d?['members'] as List?) ?? const []) x as Map];
    final task = '${d?['task'] ?? ''}';
    return Scaffold(
      appBar: AppBar(title: FitText(g.name, maxLines: 2), actions: [
        if (!g.owner || members.any((m) => m['me'] == true))
          IconButton(tooltip: tr('Gruptan çık'), onPressed: _leave, icon: const Icon(Icons.logout_rounded)),
      ]),
      body: RefreshIndicator(
        onRefresh: load,
        child: PageBody(children: [
          SCard(
            gradient: heroGradient(c),
            art: 'students',
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Grup kodu'), style: TextStyle(color: Colors.white.withValues(alpha: .8))),
                  SelectableText(g.code, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: 4)),
                  Text(Content.exam(g.exam).name, style: TextStyle(color: Colors.white.withValues(alpha: .8))),
                ]),
              ),
              IconButton(
                tooltip: tr('Kopyala'),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: g.code));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Kod kopyalandı'))));
                },
                icon: const Icon(Icons.copy_rounded, color: Colors.white),
              ),
              IconButton(tooltip: tr('Paylaş'), onPressed: _share, icon: const Icon(Icons.ios_share_rounded, color: Colors.white)),
            ]),
          ),
          const SizedBox(height: 10),
          if (task.isNotEmpty || owner)
            SCard(
              color: c.emSoft,
              onTap: owner ? _task : null,
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.assignment_outlined, color: c.em),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Haftalık ödev'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                    const SizedBox(height: 4),
                    Text(task.isEmpty ? tr('Ödev vermek için dokun.') : task, style: TextStyle(color: c.ink, height: 1.4)),
                  ]),
                ),
                if (owner) Icon(Icons.edit_outlined, color: c.em, size: 18),
              ]),
            ),
          _State(loading: loading, error: error, onRetry: load),
          if (d != null && !loading) ...[
            if (d['mockAvg'] != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(tr('Bu hafta Türkiye geneli denemeyi {0} kişi çözdü · ortalama {1} net', [d['mockCount'], fmtNet((d['mockAvg'] as num).toDouble())]),
                    style: TextStyle(color: c.sub, fontWeight: FontWeight.w600)),
              ),
            SectionTitle(owner ? tr('Öğretmen panosu') : tr('Bu haftanın sıralaması')),
            if (members.isEmpty)
              EmptyState(icon: Icons.group_add_outlined, title: tr('Henüz üye yok'), text: tr('Kodu öğrencilerinle paylaş.'))
            else
              for (var i = 0; i < members.length; i++) _member(c, i, members[i], owner),
          ],
        ]),
      ),
    );
  }

  Widget _member(SinavColors c, int i, Map m, bool owner) {
    final st = m['stats'] as Map?;
    final head = Row(children: [
      SizedBox(width: 28, child: Text('${i + 1}', style: TextStyle(fontWeight: FontWeight.w800, color: i < 3 ? c.em : c.sub))),
      Expanded(child: Text('${m['nick']}${m['me'] == true ? ' · ${tr('sen')}' : ''}', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
      if (m['net'] != null) Padding(padding: const EdgeInsets.only(right: 10), child: Text(tr('{0} net', [fmtNet((m['net'] as num).toDouble())]), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700))),
      Text('${m['xp']}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
    ]);
    if (!owner) {
      return Padding(padding: const EdgeInsets.only(bottom: 6), child: SCard(color: m['me'] == true ? c.accSoft : null, padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), child: head));
    }
    final days = [for (final x in (st?['days'] as List?) ?? const []) (x as num).toInt()];
    final answered = (st?['answered'] as num?)?.toInt() ?? 0;
    final correct = (st?['correct'] as num?)?.toInt() ?? 0;
    final weak = [for (final w in (st?['weak'] as List?) ?? const []) '$w'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: SCard(
        padding: EdgeInsets.zero,
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 14),
            title: head,
            childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (m['private'] == true)
                Text(tr('Bu öğrenci ayrıntılarını paylaşmamayı seçti.'), style: TextStyle(color: c.sub))
              else ...[
                Wrap(spacing: 8, runSpacing: 6, children: [
                  Pill(tr('{0} dk odak', [st?['minutes'] ?? 0]), icon: Icons.timer_outlined),
                  Pill(tr('{0} soru', [answered]), icon: Icons.quiz_outlined),
                  Pill(answered == 0 ? tr('%{0} doğru', [0]) : tr('%{0} doğru', [(100 * correct / answered).round()]), icon: Icons.check_rounded),
                  Pill(tr('{0} gün seri', [st?['streak'] ?? 0]), icon: Icons.local_fire_department_outlined),
                ]),
                if (days.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 60,
                    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      for (var k = 0; k < days.length; k++)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                              Container(height: 4 + 30.0 * days[k] / math.max(1, days.reduce(math.max)), decoration: BoxDecoration(color: c.em, borderRadius: BorderRadius.circular(3))),
                              const SizedBox(height: 2),
                              Text([tr('Pt'), tr('Sa'), tr('Ça'), tr('Pe'), tr('Cu'), tr('Ct'), tr('Pz')][k], style: TextStyle(fontSize: 9.5, color: c.mute)),
                            ]),
                          ),
                        ),
                    ]),
                  ),
                ],
                if (weak.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(tr('Zayıf konular: {0}', [weak.join(', ')]), style: TextStyle(color: c.bad, fontWeight: FontWeight.w600)),
                ],
              ],
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () async {
                    await run(() => Community.kick(ProgressScope.read(context), widget.group, '${m['nick']}'));
                    load();
                  },
                  icon: const Icon(Icons.person_remove_outlined, size: 18),
                  label: Text(tr('Gruptan çıkar')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Kurum ligi

class InstitutionsScreen extends StatefulWidget {
  const InstitutionsScreen({super.key});
  @override
  State<InstitutionsScreen> createState() => _InstitutionsScreenState();
}

class _InstitutionsScreenState extends State<InstitutionsScreen> with _Loads {
  Map<String, dynamic>? data;

  @override
  Future<void> load() => run(() async {
        final d = await Community.institutions(ProgressScope.read(context));
        if (mounted) setState(() => data = d);
      });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final list = [for (final x in (data?['groups'] as List?) ?? const []) x as Map];
    final mine = {for (final g in p.groups) g.name};
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Kurum ligi'), maxLines: 2)),
      body: RefreshIndicator(
        onRefresh: load,
        child: PageBody(children: [
          Text(tr('Sınıflar, kurslar ve dershaneler bu haftanın Türkiye geneli denemesindeki ortalama netlerine göre sıralanır. En az 3 üyesi çözen gruplar listeye girer.'),
              style: TextStyle(color: c.sub, height: 1.4)),
          const SizedBox(height: 10),
          _State(loading: loading, error: error, onRetry: load),
          if (!loading && error == null && list.isEmpty)
            EmptyState(icon: Icons.apartment_rounded, title: tr('Bu hafta henüz sıralama yok'), text: tr('Grubundaki öğrenciler Türkiye geneli denemeyi çözünce burada görünür.')),
          for (var i = 0; i < list.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: SCard(
                color: mine.contains(list[i]['name']) ? c.accSoft : null,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(children: [
                  SizedBox(
                    width: 34,
                    child: i < 3
                        ? Icon(Icons.workspace_premium_rounded, color: Color([0xFFE0A526, 0xFF9AA4B5, 0xFFB7794A][i]))
                        : Text('${i + 1}', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub)),
                  ),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${list[i]['name']}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text(tr('{0} öğrenci', [list[i]['members']]), style: TextStyle(color: c.sub, fontSize: 12.5)),
                    ]),
                  ),
                  Text(tr('{0} net', [fmtNet((list[i]['avg'] as num).toDouble())]), style: TextStyle(fontWeight: FontWeight.w800, color: c.em)),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}

// =============================================================================
// Soru altı tartışma ve başarı hikâyeleri

/// Bir sorunun altındaki "Bu soruyu nasıl çözdün?" tartışması.
class CommentsScreen extends StatefulWidget {
  final String q;
  final String title;
  final String hint;
  final String? questionText;
  const CommentsScreen({super.key, required this.q, required this.title, required this.hint, this.questionText});

  static void openQuestion(BuildContext context, String qid, String text) => _push(
        context,
        CommentsScreen(q: qid, title: tr('Tartışma'), hint: tr('Bu soruyu nasıl çözdün? Kısa bir ipucu yaz.'), questionText: text),
      );

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> with _Loads {
  List<Map<String, dynamic>> items = [];
  final ctl = TextEditingController();
  bool sending = false;

  @override
  void dispose() {
    ctl.dispose();
    super.dispose();
  }

  @override
  Future<void> load() => run(() async {
        final l = await Community.comments(ProgressScope.read(context), widget.q);
        if (mounted) setState(() => items = l);
      });

  Future<void> _send() async {
    final text = ctl.text.trim();
    if (text.length < 3 || sending) return;
    setState(() => sending = true);
    try {
      final r = await Community.addComment(ProgressScope.read(context), widget.q, text);
      ctl.clear();
      if (mounted) setState(() => items = [...items, r]);
    } on CommunityError catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  Future<void> _act(Map<String, dynamic> it, String what) async {
    final p = ProgressScope.read(context);
    final id = (it['id'] as num).toInt();
    try {
      if (what == 'like') {
        await Community.like(p, id);
        setState(() {
          it['liked'] = true;
          it['likes'] = (it['likes'] as num) + 1;
        });
      } else if (what == 'report') {
        await Community.report(p, id);
        setState(() => items.remove(it));
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bildirdin, teşekkürler.'))));
      } else {
        await Community.deleteComment(p, id);
        setState(() => items.remove(it));
      }
    } on CommunityError catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(widget.title, maxLines: 2)),
      body: Column(children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: load,
            child: PageBody(children: [
              if (widget.questionText != null) SCard(child: Text(widget.questionText!, style: TextStyle(color: c.ink, height: 1.4))),
              const SizedBox(height: 8),
              _State(loading: loading, error: error, onRetry: load),
              if (!loading && error == null && items.isEmpty)
                EmptyState(icon: Icons.forum_outlined, title: tr('İlk sen yaz'), text: widget.hint),
              for (final it in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SCard(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        CircleAvatar(radius: 14, backgroundColor: c.accSoft, child: Text('${it['nick']}'.characters.first.toUpperCase(), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800))),
                        const SizedBox(width: 8),
                        Expanded(child: Text('${it['nick']}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                        if (it['mine'] == true)
                          IconButton(tooltip: tr('Sil'), onPressed: () => _act(it, 'delete'), icon: Icon(Icons.delete_outline_rounded, color: c.mute, size: 20))
                        else
                          IconButton(tooltip: tr('Bildir'), onPressed: () => _act(it, 'report'), icon: Icon(Icons.flag_outlined, color: c.mute, size: 20)),
                      ]),
                      const SizedBox(height: 4),
                      Text('${it['text']}', style: TextStyle(color: c.ink, height: 1.45)),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton.icon(
                          onPressed: it['liked'] == true || it['mine'] == true ? null : () => _act(it, 'like'),
                          icon: Icon(it['liked'] == true ? Icons.thumb_up_alt_rounded : Icons.thumb_up_alt_outlined, size: 18),
                          label: Text('${it['likes']}'),
                        ),
                      ),
                    ]),
                  ),
                ),
            ]),
          ),
        ),
        SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
            decoration: BoxDecoration(color: c.card, border: Border(top: BorderSide(color: c.line))),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: ctl,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: widget.q.startsWith('hikaye:') ? 1200 : 500,
                  decoration: InputDecoration(hintText: widget.hint, hintMaxLines: 8, counterText: '', border: InputBorder.none),
                ),
              ),
              IconButton.filled(onPressed: sending ? null : _send, icon: const Icon(Icons.send_rounded)),
            ]),
          ),
        ),
      ]),
    );
  }
}

/// Başarı hikâyeleri: sınavı kazananlar nasıl çalıştığını anlatır.
class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    return CommentsScreen(
      q: Community.storiesKey(p.activeExam),
      title: tr('Başarı hikâyeleri · {0}', [p.exam.name]),
      hint: tr('Nasıl çalıştın, günde kaç saat, hangi yöntem işe yaradı?'),
    );
  }
}

/// Soru altında "Tartışma" düğmesi.
class DiscussButton extends StatelessWidget {
  final String qid;
  final String text;
  const DiscussButton({super.key, required this.qid, required this.text});
  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => CommentsScreen.openQuestion(context, qid, text),
        icon: const Icon(Icons.forum_outlined, size: 18),
        label: Text(tr('Tartışma')),
      );
}
