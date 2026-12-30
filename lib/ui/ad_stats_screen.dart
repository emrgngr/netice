import 'package:material_ui/material_ui.dart';

import '../core/ad_admin.dart';
import '../core/ad_periods.dart';
import '../core/ads.dart';
import 'ad_admin_screen.dart';
import 'theme.dart';
import 'widgets.dart';

String _n(int v) {
  final s = v.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}

String _pct(double r) => '%${(r * 100).toStringAsFixed(r >= 0.1 ? 1 : 2).replaceAll('.', ',')}';

/// Reklam istatistikleri: kimliksiz sayaçtan görülme, tıklama, tıklama oranı
/// ve A/B testi sonucu. (Yönetici ekranı; metinler Türkçedir.)
class AdStatsScreen extends StatefulWidget {
  /// Testler ve önizleme için hazır veri.
  final Map<String, AdStats>? initial;

  /// Reklam yönetimi ekranının sekmesi olarak (başlık çubuğu olmadan).
  final bool embedded;
  const AdStatsScreen({super.key, this.initial, this.embedded = false});

  @override
  State<AdStatsScreen> createState() => _AdStatsScreenState();
}

class _AdStatsScreenState extends State<AdStatsScreen> {
  final _admin = AdAdmin.instance;
  AdPeriod _period = AdPeriod.day;

  /// Çubuktan seçilen geçmiş dönem; boşsa içinde bulunulan dönem.
  String? _picked;
  Map<String, AdStats>? _stats;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _stats = widget.initial;
    if (_stats == null) _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    // Üç yıl bir kerede gelir, dönemler cihazda toplanır; A/B testi son 30 güne bakar.
    final (long, recent) = await (_admin.fetchStats(1100), _admin.fetchStats(30)).wait;
    final (all, err) = long;
    final ab = recent.$1 ?? const <String, AdStats>{};
    final stats = all == null
        ? null
        : {
            for (final e in all.entries)
              e.key: AdStats(
                a: ab[e.key]?.a ?? const AdCounts(),
                b: ab[e.key]?.b ?? const AdCounts(),
                daily: e.value.daily,
              ),
          };
    if (!mounted) return;
    setState(() {
      _loading = false;
      _stats = stats ?? _stats;
      _error = err;
    });
  }

  void _keep(Ad ad, {required bool b}) {
    _admin.upsert(b ? ad.copyWith(media: ad.mediaB, mediaB: '') : ad.copyWith(mediaB: ''));
    toast(context, 'Kaydedildi. Kullanıcılara gitmesi için "Değişiklikleri yayınla"ya basın.');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final stats = _stats ?? const {};
    final ads = _admin.drafts.where((a) => !a.draft).toList();
    final known = {for (final a in ads) a.id};
    final daily = <String, AdCounts>{};
    for (final st in stats.values) {
      for (final e in st.daily.entries) {
        daily[e.key] = (daily[e.key] ?? const AdCounts()) + e.value;
      }
    }
    final now = _period.series(const {}, count: 1).single.$1;
    final key = _picked ?? now;
    final rows = [for (final a in ads) (a, stats[a.id] ?? const AdStats())]
      ..sort((x, y) => _period.sum(y.$2.daily, key).views.compareTo(_period.sum(x.$2.daily, key).views));
    final gone = stats.entries
        .where((e) => !known.contains(e.key))
        .fold(const AdCounts(), (s, e) => s + _period.sum(e.value.daily, key));
    void pick(String k) => setState(() => _picked = k == now ? null : k);

    final body = RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          if (_loading) const LinearProgressIndicator(),
          if (_error != null)
            Card(
              color: NColors.amber.withValues(alpha: 0.18),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: NColors.amber),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_error!)),
                  ],
                ),
              ),
            ),
          for (final pair in const [
            [AdPeriod.day, AdPeriod.week],
            [AdPeriod.month, AdPeriod.year],
          ]) ...[
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final p in pair) ...[
                    if (p != pair.first) const SizedBox(width: 8),
                    Expanded(
                      child: _PeriodTile(
                        period: p,
                        daily: daily,
                        selected: p == _period,
                        onTap: () => setState(() {
                          _period = p;
                          _picked = null;
                        }),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          _PeriodChart(period: _period, daily: daily, selected: key, onPick: pick),
          const SizedBox(height: 8),
          Text(
            'Sayılar kimliksizdir: her reklamın günlük toplamı tutulur, kimin gördüğü bilinmez. '
            'Pro kullanıcılar reklam görmediği için sayılmaz. Yeni sayılar birkaç dakika gecikmeyle gelir. '
            'Hafta pazartesi başlar.',
            style: TextStyle(color: muted, fontSize: 12),
          ),
          SectionTitle('Reklamlar'),
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(_period.name(key), style: TextStyle(color: muted, fontSize: 13)),
          ),
          if (rows.isEmpty) Text('Yayında reklam yok.', style: TextStyle(color: muted)),
          for (final (a, s) in rows) _AdCard(ad: a, stats: s, period: _period, selected: key, onKeep: _keep),
          if (gone.views > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Silinmiş reklamlar: ${_n(gone.views)} görülme, ${_n(gone.clicks)} tıklama',
                style: TextStyle(color: muted, fontSize: 12.5),
              ),
            ),
        ],
      ),
    );
    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(
        title: FitText('Reklam istatistikleri', maxLines: 2),
        actions: [
          IconButton(tooltip: 'Yenile', onPressed: _loading ? null : _load, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      body: body,
    );
  }
}

/// Bir dönemin (bugün, bu hafta, bu ay, bu yıl) toplamı; dokununca o dönem açılır.
class _PeriodTile extends StatelessWidget {
  final AdPeriod period;
  final Map<String, AdCounts> daily;
  final bool selected;
  final VoidCallback onTap;
  const _PeriodTile({required this.period, required this.daily, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final fg = selected ? Colors.white : on;
    final soft = selected ? Colors.white.withValues(alpha: 0.85) : on.withValues(alpha: 0.65);
    final [(_, before), (_, now)] = period.series(daily, count: 2);
    return Semantics(
      button: true,
      selected: selected,
      child: Card(
        margin: EdgeInsets.zero,
        color: selected ? NColors.nightEmerald : null,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  period.label,
                  style: TextStyle(color: fg, fontWeight: FontWeight.w800),
                ),
                Text(period.current, style: TextStyle(color: soft, fontSize: 12)),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _n(now.views),
                    style: TextStyle(color: fg, fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                ),
                Text('görülme', style: TextStyle(color: fg, fontSize: 12.5)),
                Text(
                  '${_n(now.clicks)} tıklama · ${_pct(now.rate)}',
                  style: TextStyle(color: fg, fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  '${period.previous} ${_n(before.views)} görülme, ${_n(before.clicks)} tıklama',
                  style: TextStyle(color: soft, fontSize: 11.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Seçili dönemin sayıları ve dönem dönem görülme çubukları.
class _PeriodChart extends StatelessWidget {
  final AdPeriod period;
  final Map<String, AdCounts> daily;
  final String selected;
  final ValueChanged<String> onPick;
  const _PeriodChart({required this.period, required this.daily, required this.selected, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65);
    final small = TextStyle(color: muted, fontSize: 11.5);
    final series = period.series(daily);
    final c = period.sum(daily, selected);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${period.label} görülme (tüm reklamlar)', style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(
              '${period.name(selected)}: ${_n(c.views)} görülme, ${_n(c.clicks)} tıklama, ${_pct(c.rate)}',
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 110,
              child: _Bars(series: series, selected: selected, onPick: onPick),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(child: Text(period.name(series.first.$1), style: small)),
                Expanded(
                  child: Text(period.name(series.last.$1), style: small, textAlign: TextAlign.end),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('Çubuğa dokununca o dönemin sayıları açılır.', style: small),
          ],
        ),
      ),
    );
  }
}

class _AdCard extends StatelessWidget {
  final Ad ad;
  final AdStats stats;
  final AdPeriod period;
  final String selected;
  final void Function(Ad ad, {required bool b}) onKeep;
  const _AdCard({
    required this.ad,
    required this.stats,
    required this.period,
    required this.selected,
    required this.onKeep,
  });

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final t = period.sum(stats.daily, selected);
    final ab = ad.hasAB || stats.b.views > 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(width: 72, height: 40.5, child: AdThumb(ad: ad)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    ad.name.isEmpty ? 'Adsız reklam' : ad.name,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _metric('Görülme', _n(t.views), muted),
                _metric('Tıklama', _n(t.clicks), muted),
                _metric('Oran', _pct(t.rate), muted),
              ],
            ),
            if (stats.daily.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text('${period.label} görülme', style: TextStyle(color: muted, fontSize: 11.5)),
              const SizedBox(height: 4),
              SizedBox(
                height: 44,
                child: _Bars(series: period.series(stats.daily), selected: selected),
              ),
            ],
            if (ab) ...[
              const Divider(height: 22),
              const Text('A/B testi (son 30 gün)', style: TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              _abRow('A', stats.a, muted),
              _abRow('B', stats.b, muted),
              const SizedBox(height: 6),
              _verdict(context, muted),
            ],
          ],
        ),
      ),
    );
  }

  Widget _metric(String label, String value, Color muted) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: muted, fontSize: 11.5)),
        Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
      ],
    ),
  );

  Widget _abRow(String name, AdCounts c, Color muted) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        SizedBox(
          width: 22,
          child: Text(name, style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
        Expanded(
          child: Text(
            '${_n(c.views)} görülme · ${_n(c.clicks)} tıklama',
            style: TextStyle(color: muted, fontSize: 12.5),
          ),
        ),
        Text(_pct(c.rate), style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    ),
  );

  Widget _verdict(BuildContext context, Color muted) {
    final v = abVerdict(stats.a, stats.b);
    final green = FilledButton.styleFrom(backgroundColor: NColors.nightEmerald, foregroundColor: Colors.white);
    return switch (v) {
      AbVerdict.needMoreData => Text(
        'Karar için iki görsel de en az 100 kez görülmeli '
        '(şimdi A ${_n(stats.a.views)}, B ${_n(stats.b.views)}).',
        style: TextStyle(color: muted, fontSize: 12.5),
      ),
      AbVerdict.noDifference => Text(
        'İki görsel arasında belirgin fark yok. Teste devam edebilirsiniz.',
        style: TextStyle(color: muted, fontSize: 12.5),
      ),
      AbVerdict.aWins || AbVerdict.bWins => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.emoji_events_rounded, color: NColors.amber, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${v == AbVerdict.bWins ? 'B' : 'A'} görseli daha çok tıklanıyor (%95 güvenle).',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          if (ad.hasAB) ...[
            const SizedBox(height: 6),
            FilledButton.icon(
              style: green,
              onPressed: () => onKeep(ad, b: v == AbVerdict.bWins),
              icon: const Icon(Icons.check_rounded),
              label: Text('${v == AbVerdict.bWins ? 'B' : 'A'} görselini kalıcı yap'),
            ),
          ],
        ],
      ),
    };
  }
}

/// Dönem dönem görülme çubukları; seçili dönem koyu çizilir.
class _Bars extends StatelessWidget {
  final List<(String, AdCounts)> series;
  final String selected;
  final ValueChanged<String>? onPick;
  const _Bars({required this.series, required this.selected, this.onPick});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bars = CustomPaint(
      size: Size.infinite,
      painter: _BarsPainter(
        [for (final (_, c) in series) c.views],
        selected: series.indexWhere((e) => e.$1 == selected),
        bar: NColors.navy(dark),
        base: Theme.of(context).colorScheme.outlineVariant,
      ),
    );
    if (onPick == null) return bars;
    return LayoutBuilder(
      builder: (context, box) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (d) =>
            onPick!(series[(d.localPosition.dx * series.length / box.maxWidth).floor().clamp(0, series.length - 1)].$1),
        child: bars,
      ),
    );
  }
}

class _BarsPainter extends CustomPainter {
  final List<int> values;
  final int selected;
  final Color bar;
  final Color base;
  _BarsPainter(this.values, {required this.selected, required this.bar, required this.base});

  @override
  void paint(Canvas canvas, Size size) {
    final top = values.fold(0, (a, b) => a > b ? a : b);
    const gap = 2.0;
    final w = (size.width - gap * (values.length - 1)) / values.length;
    final strong = Paint()..color = bar;
    final soft = Paint()..color = bar.withValues(alpha: 0.45);
    for (var i = 0; i < values.length; i++) {
      if (top == 0 || values[i] == 0) continue;
      final h = (size.height - 1) * values[i] / top;
      final x = i * (w + gap);
      final r = (w / 2).clamp(0.0, 4.0);
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, size.height - 1 - h, w, h),
          topLeft: Radius.circular(r),
          topRight: Radius.circular(r),
        ),
        i == selected ? strong : soft,
      );
    }
    canvas.drawLine(Offset(0, size.height - 0.5), Offset(size.width, size.height - 0.5), Paint()..color = base);
  }

  @override
  bool shouldRepaint(_BarsPainter old) => old.values != values || old.selected != selected || old.bar != bar;
}
