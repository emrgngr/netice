import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'podcast.dart';
import '../l10n/l10n.dart';

/// Kütüphaneye eklenen ders notu.
class LibraryNote {
  final String id;
  final String title;
  final String body;

  /// Notun geldiği dosyanın adı (elle yazılan notta boş).
  final String file;
  final DateTime created;
  const LibraryNote({required this.id, required this.title, required this.body, this.file = '', required this.created});

  int get words => body.trim().isEmpty ? 0 : body.trim().split(RegExp(r'\s+')).length;

  LibraryNote copyWith({String? title, String? body}) =>
      LibraryNote(id: id, title: title ?? this.title, body: body ?? this.body, file: file, created: created);

  Map<String, dynamic> toJson() => {'id': id, 'baslik': title, 'metin': body, if (file.isNotEmpty) 'dosya': file, 'tarih': created.toIso8601String()};
  factory LibraryNote.fromJson(Map<String, dynamic> j) => LibraryNote(
        id: '${j['id']}',
        title: '${j['baslik'] ?? ''}',
        body: '${j['metin'] ?? ''}',
        file: '${j['dosya'] ?? ''}',
        created: DateTime.tryParse('${j['tarih']}') ?? DateTime.now(),
      );
}

/// Notlar, derlenen podcastler ve kalınan yerler. Cihazda kutuphane.json.
class Library extends ChangeNotifier {
  Library._();
  static final instance = Library._();

  final List<LibraryNote> notes = [];
  final List<PodcastEpisode> episodes = [];

  /// Bölüm → [bölüm no, satır no] (kalınan yer).
  final Map<String, List<int>> positions = {};

  /// Dinleme hızı (0.75–2.0) ve iki sesli anlatım.
  double speed = 1.0;
  bool twoVoices = true;

  /// Podcast metnini yapay zekâ yazsın mı (son seçim hatırlanır).
  bool podcastAi = true;

  /// Seçilen sesler (cihazın ses adları; boşsa en iyi ses otomatik seçilir).
  String voiceA = '', voiceB = '';

  bool _loaded = false;
  Timer? _save;

  /// Testlerde dosyaya yazma.
  bool debugNoSave = false;

  Future<File> _file() async {
    final d = await getApplicationSupportDirectory();
    return File('${d.path}${Platform.pathSeparator}kutuphane.json');
  }

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final f = await _file();
      if (!await f.exists()) return;
      final j = jsonDecode(await f.readAsString());
      if (j is! Map) return;
      notes
        ..clear()
        ..addAll([
          for (final n in (j['notlar'] as List? ?? const []))
            if (n is Map) LibraryNote.fromJson(n.cast<String, dynamic>()),
        ]);
      episodes
        ..clear()
        ..addAll([
          for (final e in (j['podcastler'] as List? ?? const []))
            if (e is Map) PodcastEpisode.fromJson(e.cast<String, dynamic>()),
        ]);
      positions.clear();
      for (final e in ((j['konumlar'] as Map?) ?? const {}).entries) {
        if (e.value is List) positions['${e.key}'] = [for (final v in e.value as List) (v as num).toInt()];
      }
      speed = ((j['hiz'] as num?)?.toDouble() ?? 1.0).clamp(.75, 2.0);
      twoVoices = j['ikiSes'] != false;
      podcastAi = j['podYz'] != false;
      voiceA = '${j['sesA'] ?? ''}';
      voiceB = '${j['sesB'] ?? ''}';
      notifyListeners();
    } catch (_) {}
  }

  void _changed() {
    notifyListeners();
    if (debugNoSave) return;
    _save?.cancel();
    _save = Timer(const Duration(milliseconds: 600), () async {
      try {
        await (await _file()).writeAsString(jsonEncode({
          'notlar': [for (final n in notes) n.toJson()],
          'podcastler': [for (final e in episodes) e.toJson()],
          'konumlar': positions,
          'hiz': speed,
          'ikiSes': twoVoices,
          'podYz': podcastAi,
          'sesA': voiceA,
          'sesB': voiceB,
        }));
      } catch (_) {}
    });
  }

  static String newId(String prefix) =>
      '$prefix${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${math.Random().nextInt(1 << 16).toRadixString(36)}';

  LibraryNote addNote(String title, String body, {String file = ''}) {
    final n = LibraryNote(id: newId('n'), title: title.trim().isEmpty ? tr('Adsız not') : title.trim(), body: body.trim(), file: file, created: DateTime.now());
    notes.insert(0, n);
    _changed();
    return n;
  }

  void updateNote(LibraryNote n) {
    final i = notes.indexWhere((x) => x.id == n.id);
    if (i >= 0) notes[i] = n;
    _changed();
  }

  void removeNote(String id) {
    notes.removeWhere((n) => n.id == id);
    _changed();
  }

  LibraryNote? note(String id) => notes.where((n) => n.id == id).firstOrNull;

  /// Aynı kimlikli bölüm varsa yenisiyle değişir, en üste gelir.
  void saveEpisode(PodcastEpisode e) {
    episodes.removeWhere((x) => x.id == e.id);
    episodes.insert(0, e);
    _changed();
  }

  void removeEpisode(String id) {
    episodes.removeWhere((e) => e.id == id);
    positions.remove(id);
    _changed();
  }

  PodcastEpisode? episode(String id) => episodes.where((e) => e.id == id).firstOrNull;

  void setPosition(String id, int chapter, int line) {
    positions[id] = [chapter, line];
    _changed();
  }

  void setSpeed(double v) {
    speed = v.clamp(.75, 2.0);
    _changed();
  }

  void setTwoVoices(bool v) {
    twoVoices = v;
    _changed();
  }

  void setPodcastAi(bool v) {
    podcastAi = v;
    _changed();
  }

  void setVoices({String? a, String? b}) {
    if (a != null) voiceA = a;
    if (b != null) voiceB = b;
    _changed();
  }
}
