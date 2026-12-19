import 'package:material_ui/material_ui.dart';

import '../core/progress.dart';
import '../core/time_alerts.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Profil › Süre uyarıları: süreli deneme ve testlerde süre biterken ve
/// bitince çalan kısa melodiler.
class TimeAlertScreen extends StatelessWidget {
  const TimeAlertScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TimeAlertScreen()));

  /// Profil satırında görünen kısa özet.
  static String summary(Progress p) {
    if (!p.timeAlertOn) return tr('Kapalı');
    final t = TimeAlerts.themes.firstWhere((e) => e.$1 == p.timeAlertTheme, orElse: () => TimeAlerts.themes.first);
    final m = (p.timeAlertMarks.toList()..sort((a, b) => b.compareTo(a))).map(TimeAlerts.markName).join(', ');
    return '${t.$3} ${t.$2}${m.isEmpty ? '' : ' · $m'}';
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    Widget sw(String title, String sub, bool v, ValueChanged<bool> on, {IconData? icon}) => SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: v,
          activeThumbColor: Colors.white,
          activeTrackColor: c.btn,
          onChanged: on,
          secondary: icon == null ? null : Icon(icon, color: c.accInk),
          title: Text(title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
          subtitle: Text(sub, style: TextStyle(color: c.sub, fontSize: 12.5)),
        );
    final on = p.timeAlertOn;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Süre uyarıları'), maxLines: 2)),
      body: PageBody(max: 900, children: [
        SCard(
          radius: 24,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            sw(tr('Süre uyarıları'), tr('Süreli deneme ve testlerde süre biterken ve bitince kısa melodi'), on, (v) => p.setTimeAlerts(on: v),
                icon: Icons.alarm_rounded),
            if (on) ...[
              sw(tr('Ses'), tr('Telefon sessizdeyse iPhone\'da çalmaz'), p.timeAlertSound, (v) => p.setTimeAlerts(sound: v),
                  icon: Icons.volume_up_rounded),
              sw(tr('Titreşim'), tr('Sessiz çalışırken yalnız titreşimle uyarır'), p.timeAlertVibrate, (v) => p.setTimeAlerts(vibrate: v),
                  icon: Icons.vibration_rounded),
              if (p.timeAlertSound) ...[
                const SizedBox(height: 6),
                Row(children: [
                  Icon(Icons.volume_down_rounded, color: c.sub),
                  Expanded(
                    child: Slider(
                      value: p.timeAlertVolume,
                      min: .1,
                      max: 1,
                      divisions: 9,
                      activeColor: c.btn,
                      label: '%${(p.timeAlertVolume * 100).round()}',
                      onChanged: (v) => p.setTimeAlerts(volume: v),
                      onChangeEnd: (v) => TimeAlerts.play(p.timeAlertTheme, 'uyari', volume: v),
                    ),
                  ),
                  Icon(Icons.volume_up_rounded, color: c.sub),
                ]),
              ],
            ],
          ]),
        ),
        if (on && p.timeAlertSound) ...[
          SectionTitle(tr('Melodi')),
          TileGrid(phone: 2, wide: 4, minTile: 150, children: [
            for (final (id, name, emoji) in TimeAlerts.themes)
              ChoiceTile(
                selected: p.timeAlertTheme == id,
                onTap: () {
                  p.setTimeAlerts(theme: id);
                  TimeAlerts.play(id, 'uyari', volume: p.timeAlertVolume);
                },
                title: Row(children: [
                  Text(emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 6),
                  Flexible(child: Text(name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                ]),
                subtitle: Text(_themeText(id), style: TextStyle(color: c.sub, fontSize: 12.5)),
                action: IconButton(
                  tooltip: tr('Süre doldu sesini dinle'),
                  onPressed: () => TimeAlerts.play(id, 'bitti', volume: p.timeAlertVolume),
                  icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk),
                ),
              ),
          ]),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (cue, label) in [
              ('uyari', tr('Ara uyarı')),
              ('dakika', tr('Son dakika')),
              ('tik', tr('Son saniyeler')),
              ('bitti', tr('Süre doldu')),
            ])
              OutlinedButton.icon(
                onPressed: () => TimeAlerts.play(p.timeAlertTheme, cue, volume: p.timeAlertVolume),
                icon: const Icon(Icons.play_arrow_rounded, size: 18),
                label: Text(label),
              ),
          ]),
        ],
        if (on) ...[
          SectionTitle(tr('Ne zaman uyarsın?')),
          SCard(
            radius: 24,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Kalan süre'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 4),
              Text(tr('Toplam süreden kısa olanlar çalar: 5 dakikalık testte 10 dakika uyarısı çalmaz.'),
                  style: TextStyle(color: c.sub, fontSize: 12.5)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final m in TimeAlerts.marks)
                  FilterChip(
                    label: Text(TimeAlerts.markName(m)),
                    selected: p.timeAlertMarks.contains(m),
                    selectedColor: c.btn,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(color: p.timeAlertMarks.contains(m) ? Colors.white : c.ink, fontWeight: FontWeight.w700),
                    onSelected: (v) {
                      final s = {...p.timeAlertMarks};
                      v ? s.add(m) : s.remove(m);
                      p.setTimeAlerts(marks: s);
                    },
                  ),
              ]),
              const SizedBox(height: 8),
              sw(tr('Sürenin yarısı'), tr('Yarı süre dolunca bir kez uyarır (2 dakikadan uzun testlerde)'), p.timeAlertHalf,
                  (v) => p.setTimeAlerts(half: v)),
              sw(tr('Son saniyelerde tık sesi'), tr('Son saniyeleri sayar; son 3 saniye daha tiz'), p.timeAlertTicks,
                  (v) => p.setTimeAlerts(ticks: v)),
              if (p.timeAlertTicks)
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final s in [3, 5, 10, 15, 20, 30])
                    ChoiceChip(
                      label: Text(tr('Son {0} sn', [s])),
                      selected: p.timeAlertTickFrom == s,
                      selectedColor: c.btn,
                      labelStyle: TextStyle(color: p.timeAlertTickFrom == s ? Colors.white : c.ink, fontWeight: FontWeight.w700),
                      showCheckmark: false,
                      onSelected: (_) => p.setTimeAlerts(tickFrom: s),
                    ),
                ]),
              sw(tr('Süre doldu melodisi'), tr('Süre bitince test kapanırken çalar'), p.timeAlertEnd, (v) => p.setTimeAlerts(end: v)),
            ]),
          ),
          const SizedBox(height: 10),
          Text(
            tr('Denemeler, Benim sınavım, 5 dakikalık paket, Nöbet arası, mülakat provası, kelime oyunu ve odak zamanlayıcısında çalar. Deneme sırasında süreye dokunarak o test için sesi kapatabilirsin.'),
            style: TextStyle(color: c.sub, fontSize: 12.5),
          ),
        ],
      ]),
    );
  }

  static String _themeText(String id) => switch (id) {
        'kristal' => tr('Berrak cam tınısı, dikkat dağıtmaz'),
        'piyano' => tr('Sıcak piyano notaları'),
        'marimba' => tr('Tahta tınısı, kısa ve net'),
        'zil' => tr('Çan sesi, sınav salonu havası'),
        'arp' => tr('Telli çalgı, yumuşak çekiş'),
        'yumusak' => tr('Kütüphaneye uygun en sakin ses'),
        'dijital' => tr('Kol saati bip sesi'),
        _ => tr('Uzun, sakinleştirici tını'),
      };
}

/// Deneme sırasında süreye dokununca açılan kısa panel.
Future<void> showTimeAlertQuick(BuildContext context, TimeAlertWatcher w, VoidCallback changed) async {
  final c = context.c;
  await showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) {
        final p = ProgressScope.read(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Süre uyarıları'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 4),
              Text(TimeAlertScreen.summary(p), style: TextStyle(color: c.sub)),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: !w.muted && p.timeAlertOn,
                activeThumbColor: Colors.white,
                activeTrackColor: c.btn,
                title: Text(tr('Bu testte uyarılar açık'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
                onChanged: p.timeAlertOn
                    ? (v) {
                        set(() => w.muted = !v);
                        changed();
                      }
                    : null,
              ),
              const SizedBox(height: 4),
              FilledButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  TimeAlertScreen.open(context);
                },
                icon: const Icon(Icons.tune_rounded),
                label: Text(tr('Tüm ayarlar')),
              ),
            ]),
          ),
        );
      },
    ),
  );
}
