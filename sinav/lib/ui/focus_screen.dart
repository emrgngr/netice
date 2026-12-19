import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/community.dart';
import '../core/progress.dart';
import '../core/time_alerts.dart';
import 'community_screens.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Odak modu (Pomodoro): 25/50/90 dakika çalışma + mola. Biten süre günlük
/// çalışmaya ve seriye eklenir.
class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  Widget _togetherCard(Progress p) {
    final people = [for (final x in (roomData?['people'] as List?) ?? const []) x as Map];
    final rooms = <(String, String)>[('genel-${p.activeExam}', tr('Herkes')), for (final g in p.groups) (g.code.toLowerCase(), g.name)];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: .08), borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.groups_2_outlined, color: Colors.white),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              !together
                  ? tr('Birlikte çalış')
                  : roomData == null
                      ? tr('Odaya bağlanılıyor...')
                      : tr('Şu an {0} kişi seninle çalışıyor', [roomData!['count']]),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
            ),
          ),
          Switch(value: together, activeThumbColor: Colors.white, activeTrackColor: const Color(0xFF059669), onChanged: _together),
        ]),
        if (together) ...[
          if (rooms.length > 1)
            Wrap(spacing: 6, children: [
              for (final r in rooms)
                _DarkChip(label: r.$2, selected: room == r.$1, onTap: () => _setRoom(r.$1)),
            ]),
          if (people.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              people.take(8).map((x) => '${x['nick']}${x['me'] == true ? ' (${tr('sen')})' : ''}').join(' · ') + (people.length > 8 ? ' +${people.length - 8}' : ''),
              style: TextStyle(color: Colors.white.withValues(alpha: .75), fontSize: 12.5),
            ),
          ],
        ] else
          Text(tr('Aç: odak modundaki diğer öğrencileri gör, sessiz kitaplık gibi.'), style: TextStyle(color: Colors.white.withValues(alpha: .65), fontSize: 12.5)),
      ]),
    );
  }

  int minutes = 25;
  int left = 25 * 60;
  bool running = false;
  bool onBreak = false;
  int creditedSeconds = 0;
  Timer? timer;

  /// Birlikte çalış (çalışma odası): açıkken her dakika "çalışıyorum" sinyali gider.
  bool together = false;
  String room = '';
  Map<String, dynamic>? roomData;
  Timer? ping;

  /// dispose sırasında bağlamdan okunamaz; önceden saklanır.
  Progress? _progress;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _progress = ProgressScope.read(context);
  }

  @override
  void dispose() {
    timer?.cancel();
    ping?.cancel();
    if (together && room.isNotEmpty && _progress != null) _leave(_progress!, room);
    _credit();
    super.dispose();
  }

  static void _leave(Progress p, String room) => Community.room(p, room, leave: true).then((_) {}, onError: (_) {});

  Future<void> _ping() async {
    if (!together || !mounted) return;
    final p = ProgressScope.read(context);
    try {
      final d = await Community.room(p, room, minutes: (left / 60).ceil().clamp(1, 180));
      if (mounted) setState(() => roomData = d);
    } catch (_) {}
  }

  Future<void> _together(bool on) async {
    final p = ProgressScope.read(context);
    if (on && !await ensureNick(context)) return;
    if (!mounted) return;
    if (!on && room.isNotEmpty) _leave(p, room);
    setState(() {
      together = on;
      roomData = null;
      if (room.isEmpty) room = 'genel-${p.activeExam}';
    });
    ping?.cancel();
    if (on) {
      _ping();
      ping = Timer.periodic(const Duration(seconds: 60), (_) => _ping());
    }
  }

  void _setRoom(String r) {
    final p = ProgressScope.read(context);
    if (together && room.isNotEmpty && room != r) _leave(p, room);
    setState(() {
      room = r;
      roomData = null;
    });
    _ping();
  }

  /// Çalışılan tam dakikaları kaydeder.
  void _credit() {
    final m = creditedSeconds ~/ 60;
    if (m > 0) {
      (_progress ?? ProgressScope.read(context)).addFocus(m);
      creditedSeconds -= m * 60;
    }
  }

  void _toggle() {
    if (running) {
      timer?.cancel();
      setState(() => running = false);
      _credit();
      return;
    }
    setState(() => running = true);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        left--;
        if (!onBreak) creditedSeconds++;
      });
      if (left <= 0) {
        timer?.cancel();
        // Çalışma bitti → "süre doldu" melodisi; mola bitti → ara uyarı.
        TimeAlerts.cue(ProgressScope.read(context), onBreak ? 'uyari' : 'bitti');
        _credit();
        setState(() {
          running = false;
          onBreak = !onBreak;
          left = onBreak ? (minutes >= 50 ? 10 : 5) * 60 : minutes * 60;
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(onBreak ? tr('Harika! Şimdi kısa bir mola.') : tr('Mola bitti, yeni oturuma hazırsın.'))));
      }
    });
  }

  void _set(int m) {
    if (running) return;
    setState(() {
      minutes = m;
      onBreak = false;
      left = m * 60;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final total = (onBreak ? (minutes >= 50 ? 10 : 5) : minutes) * 60;
    return Scaffold(
      backgroundColor: c.hero2,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: FitText(tr('Odak modu'), style: TextStyle(color: Colors.white), maxLines: 2),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(children: [
                Text(onBreak ? tr('MOLA') : tr('ÇALIŞMA'), style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800, letterSpacing: 2)),
                const Spacer(),
                // Küçük ekranda halka küçülür, alttaki düğmeler taşmaz.
                Flexible(flex: 8, child: FittedBox(fit: BoxFit.scaleDown, child: Ring(
                  value: 1 - left / total,
                  size: 260,
                  stroke: 16,
                  color: onBreak ? const Color(0xFF34D399) : c.acc2,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(fmtDuration(left), style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()])),
                    Text(tr('Bugün {0} dk odak', [p.today.focusMinutes]), style: TextStyle(color: Colors.white.withValues(alpha: .7), fontWeight: FontWeight.w600)),
                  ]),
                ))),
                const Spacer(),
                Wrap(spacing: 10, children: [
                  for (final m in const [25, 50, 90])
                    _DarkChip(label: tr('{0} dk', [m]), selected: minutes == m, onTap: running ? null : () => _set(m)),
                ]),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _toggle,
                    icon: Icon(running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                    label: Text(running ? tr('Duraklat') : (left == total ? tr('Başla') : tr('Sürdür'))),
                  ),
                ),
                const SizedBox(height: 12),
                _togetherCard(p),
                const SizedBox(height: 10),
                Text(tr('İpucu: telefonu ters çevir, bildirimleri sustur. Süre seriye ve günlük çalışmana eklenir.'),
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .65), fontSize: 13)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Koyu zemin üzerindeki seçim düğmesi: seçili yeşil, diğerleri yarı saydam beyaz;
/// yazı her durumda beyaz (ChoiceChip gündüz temasında beyaz zemin çiziyordu).
class _DarkChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const _DarkChip({required this.label, required this.selected, this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: selected ? const Color(0xFF059669) : Colors.white.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Text(label, style: TextStyle(color: Colors.white.withValues(alpha: onTap == null && !selected ? .5 : 1), fontWeight: FontWeight.w700)),
          ),
        ),
      );
}
