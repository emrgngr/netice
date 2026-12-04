import 'dart:async';

import 'package:material_ui/material_ui.dart';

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
  int minutes = 25;
  int left = 25 * 60;
  bool running = false;
  bool onBreak = false;
  int creditedSeconds = 0;
  Timer? timer;

  @override
  void dispose() {
    timer?.cancel();
    _credit();
    super.dispose();
  }

  /// Çalışılan tam dakikaları kaydeder.
  void _credit() {
    final m = creditedSeconds ~/ 60;
    if (m > 0) {
      ProgressScope.read(context).addFocus(m);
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
        title: Text(tr('Odak modu'), style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(children: [
                Text(onBreak ? 'MOLA' : tr('ÇALIŞMA'), style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800, letterSpacing: 2)),
                const Spacer(),
                Ring(
                  value: 1 - left / total,
                  size: 260,
                  stroke: 16,
                  color: onBreak ? const Color(0xFF34D399) : c.acc2,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(fmtDuration(left), style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()])),
                    Text(tr('Bugün {0} dk odak', [p.today.focusMinutes]), style: TextStyle(color: Colors.white.withValues(alpha: .7), fontWeight: FontWeight.w600)),
                  ]),
                ),
                const Spacer(),
                Wrap(spacing: 10, children: [
                  for (final m in const [25, 50, 90])
                    ChoiceChip(
                      label: Text('$m dk'),
                      selected: minutes == m,
                      showCheckmark: false,
                      selectedColor: c.btn,
                      backgroundColor: Colors.white.withValues(alpha: .1),
                      side: BorderSide.none,
                      labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
                      onSelected: running ? null : (_) => _set(m),
                    ),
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
