import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

/// Açılış melodisi (assets/sounds/acilis.mp3, tool/acilis_melodi.py üretir).
/// Çalınamazsa açılış sessiz sürer; hiçbir hata açılışı durdurmaz.
class SplashMelody {
  AudioPlayer? _player;
  bool _stopped = false;

  /// Dosyayı önceden yükler; hazır olunca true.
  Future<bool> prepare() async {
    try {
      final p = _player = AudioPlayer();
      p.onPlayerComplete.listen((_) => _drop(), onError: (_) {});
      // Çalan müziği susturmaz, üstüne kısa süre eşlik eder.
      await p.setAudioContext(AudioContextConfig(focus: AudioContextConfigFocus.mixWithOthers).build());
      await p.setReleaseMode(ReleaseMode.stop);
      await p.setVolume(.8);
      await p.setSource(AssetSource('sounds/acilis.mp3'));
      return !_stopped;
    } catch (_) {
      _drop();
      return false;
    }
  }

  Future<void> play() async {
    try {
      if (!_stopped) await _player?.resume();
    } catch (_) {
      _drop();
    }
  }

  /// Açılış elle geçilince melodi yumuşakça kısılır.
  Future<void> fadeOut() async {
    if (_stopped) return;
    _stopped = true;
    try {
      for (var v = .6; v > 0; v -= .1) {
        await _player?.setVolume(v);
        await Future<void>.delayed(const Duration(milliseconds: 35));
      }
    } catch (_) {}
    _drop();
  }

  void _drop() {
    _stopped = true;
    final p = _player;
    _player = null;
    p?.dispose().catchError((_) {});
  }
}
