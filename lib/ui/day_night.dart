import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// "Otomatik" görünüm: gündüz saatlerinde açık, gece saatlerinde koyu tema.
/// (Cihazın kendi koyu tema ayarına uymak ayrı bir seçenektir: "Sistem".)
class DayNight {
  /// Varsayılan saatler: 07:00'de gündüz, 19:00'da gece başlar.
  static const int defaultDayStart = 7;
  static const int defaultNightStart = 19;

  /// [now] gündüz saatlerine düşüyor mu? Gece başlangıcı gündüzden önceyse
  /// (ör. gündüz 20, gece 6) aralık gece yarısını aşar.
  static bool isDay(DateTime now, int dayStart, int nightStart) {
    final h = now.hour;
    if (dayStart == nightStart) return true;
    if (dayStart < nightStart) return h >= dayStart && h < nightStart;
    return h >= dayStart || h < nightStart;
  }

  /// Kayıtlı görünüm ayarından MaterialApp'in tema kipini çıkarır.
  /// 'auto' saate göre, 'system' cihaza göre, 'light'/'dark' sabit.
  static ThemeMode resolve(String mode, {required int dayStart, required int nightStart, DateTime? now}) {
    return switch (mode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => isDay(now ?? DateTime.now(), dayStart, nightStart) ? ThemeMode.light : ThemeMode.dark,
    };
  }

  /// "07:00" biçimi.
  static String hour(int h) => '${h.toString().padLeft(2, '0')}:00';
}

/// Saat gündüzden geceye (ya da tersi) geçtiğinde altındaki ağacı yeniden
/// çizer. Her dakika ve uygulama ön plana döndüğünde saate bakılır.
class DayNightTicker extends StatefulWidget {
  final bool enabled;
  final int dayStart;
  final int nightStart;
  final Widget Function(BuildContext context) builder;
  const DayNightTicker({super.key, required this.enabled, required this.dayStart, required this.nightStart, required this.builder});

  @override
  State<DayNightTicker> createState() => _DayNightTickerState();
}

class _DayNightTickerState extends State<DayNightTicker> with WidgetsBindingObserver {
  Timer? _timer;
  late bool _day = _now();

  bool _now() => DayNight.isDay(DateTime.now(), widget.dayStart, widget.nightStart);

  void _check() {
    final d = _now();
    if (d != _day && mounted) setState(() => _day = d);
  }

  void _sync() {
    _timer?.cancel();
    _timer = widget.enabled ? Timer.periodic(const Duration(minutes: 1), (_) => _check()) : null;
    _day = _now();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _sync();
  }

  @override
  void didUpdateWidget(DayNightTicker old) {
    super.didUpdateWidget(old);
    if (old.enabled != widget.enabled || old.dayStart != widget.dayStart || old.nightStart != widget.nightStart) _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && widget.enabled) _check();
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
