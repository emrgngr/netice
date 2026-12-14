import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'progress.dart';

/// Süreli testlerde süre uyarı melodileri.
///
/// Sesler özgündür (tool/sesler/sure_sesleri.py ile sentezlenir), her tema için
/// beş ipucu vardır: uyari (ara uyarı), dakika (son dakika), tik / tiksn (son
/// saniyeler, son 3 saniye daha tiz) ve bitti (süre doldu). Telefon sessizdeyse
/// iPhone'da ses çıkmaz (respectSilence); titreşim ayrı bir ayardır.
class TimeAlerts {
  /// Tema kimliği → görünen ad. Sıra ayarlar ekranındaki sıradır.
  static List<(String, String, String)> get themes => [
        ('kristal', tr('Kristal'), '💎'),
        ('piyano', tr('Piyano'), '🎹'),
        ('marimba', tr('Marimba'), '🪘'),
        ('zil', tr('Okul zili'), '🔔'),
        ('arp', tr('Arp'), '🪕'),
        ('yumusak', tr('Yumuşak flüt'), '🎶'),
        ('dijital', tr('Dijital saat'), '⌚'),
        ('canak', tr('Meditasyon çanağı'), '🥣'),
      ];

  static const themeIds = ['kristal', 'piyano', 'marimba', 'zil', 'arp', 'yumusak', 'dijital', 'canak'];

  /// Seçilebilen ara uyarılar (kalan saniye). "Yarı süre" ayrı bir ayardır.
  static const marks = [3600, 2700, 1800, 1200, 900, 600, 300, 180, 120, 60, 30];

  /// Ses dosyası: assets/sounds/`sure_<tema>_<ipucu>.mp3`
  static String asset(String theme, String cue) => 'sounds/sure_${themeIds.contains(theme) ? theme : 'kristal'}_$cue.mp3';

  /// Kalan süre için kısa yazı (ör. "5 dakika kaldı").
  static String label(int left) {
    if (left >= 60 && left % 60 == 0) {
      final m = left ~/ 60;
      if (m >= 60 && m % 60 == 0) return tr('{0} saat kaldı', [m ~/ 60]);
      return m == 1 ? tr('Son 1 dakika') : tr('{0} dakika kaldı', [m]);
    }
    return tr('{0} saniye kaldı', [left]);
  }

  static String markName(int s) => s >= 60 ? tr('{0} dk', [s ~/ 60]) : tr('{0} sn', [s]);

  /// Kullanıcının ayarlarıyla tek bir uyarı (odak zamanlayıcısı, oyunlar).
  static void cue(Progress p, String cue) {
    if (!p.timeAlertOn) return;
    if (p.timeAlertSound) play(p.timeAlertTheme, cue, volume: p.timeAlertVolume);
    if (p.timeAlertVibrate && cue != 'tik' && cue != 'tiksn') HapticFeedback.heavyImpact();
  }

  /// Son saniye tıkı (ayar açıksa ve kalan süre eşiğin altındaysa).
  static void tickIf(Progress p, int left) {
    if (!p.timeAlertOn || !p.timeAlertSound || !p.timeAlertTicks || left <= 0 || left > p.timeAlertTickFrom) return;
    play(p.timeAlertTheme, left <= 3 ? 'tiksn' : 'tik', volume: p.timeAlertVolume * .8);
  }

  /// Bir sesi çalar; çalınamazsa sessizce geçer.
  static Future<void> play(String theme, String cue, {double volume = .9}) async {
    try {
      final a = AudioPlayer();
      a.onPlayerComplete.first.then((_) => a.dispose()).catchError((_) {});
      try {
        await a.setAudioContext(AudioContextConfig(respectSilence: true, focus: AudioContextConfigFocus.mixWithOthers).build());
      } catch (_) {}
      await a.setReleaseMode(ReleaseMode.release);
      await a.setVolume(volume.clamp(0, 1).toDouble());
      await a.play(AssetSource(asset(theme, cue)));
    } catch (_) {}
  }
}

/// Bir süreli oturumun uyarı izleyicisi: her saniye [tick] çağrılır, süre
/// dolunca [end]. Uyarı çalınınca ekranda gösterilecek kısa yazı döner.
class TimeAlertWatcher {
  final Progress p;
  final int limit;
  final Set<int> _fired = {};

  /// Bu oturumda sesi kapatmak için (süre düğmesindeki hızlı ayar).
  bool muted = false;

  TimeAlertWatcher(this.p, this.limit);

  bool get _on => p.timeAlertOn && !muted;

  void _cue(String cue, {bool strong = false}) {
    if (p.timeAlertSound) TimeAlerts.play(p.timeAlertTheme, cue, volume: p.timeAlertVolume);
    if (p.timeAlertVibrate) {
      strong ? HapticFeedback.heavyImpact() : HapticFeedback.mediumImpact();
    }
  }

  /// [left]: kalan saniye. Ara uyarı çaldıysa gösterilecek yazı döner.
  String? tick(int left) {
    if (!_on || left <= 0) return null;
    if (p.timeAlertTicks && left <= p.timeAlertTickFrom) {
      // Son saniyeler: kısa tık (titreşimsiz; son 3 saniye daha tiz).
      if (p.timeAlertSound) TimeAlerts.play(p.timeAlertTheme, left <= 3 ? 'tiksn' : 'tik', volume: p.timeAlertVolume * .8);
    }
    final half = limit ~/ 2;
    if (p.timeAlertHalf && limit >= 120 && limit - left == half && _fired.add(-1)) {
      _cue('uyari');
      return tr('Sürenin yarısı doldu');
    }
    // Ara uyarılar: toplam süreden kısa olanlar (5 dakikalık testte "10 dk" çalmaz).
    if (left < limit && p.timeAlertMarks.contains(left) && _fired.add(left)) {
      _cue(left <= 60 ? 'dakika' : 'uyari', strong: left <= 60);
      return TimeAlerts.label(left);
    }
    return null;
  }

  /// Süre doldu.
  void end() {
    if (!_on || !p.timeAlertEnd || !_fired.add(0)) return;
    _cue('bitti', strong: true);
  }
}
