import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// Yapılan her işin kaydı; rapor buradan çıkar.
class HistoryItem {
  final DateTime at;

  /// temizlik | kutuya | geri | bosalt | klasor | cerez
  final String kind;
  final String title;
  final int size, count, skipped;
  const HistoryItem(this.at, this.kind, this.title, this.size, this.count, [this.skipped = 0]);

  /// Diskte gerçekten yer açan işler (kutuya taşımak yer açmaz).
  bool get frees => kind == 'temizlik' || kind == 'bosalt';

  Map<String, Object> toJson() =>
      {'at': at.toIso8601String(), 'kind': kind, 'title': title, 'size': size, 'count': count, 'skipped': skipped};
  static HistoryItem fromJson(Map<String, dynamic> j) => HistoryItem(DateTime.parse(j['at'] as String),
      j['kind'] as String, j['title'] as String, j['size'] as int, j['count'] as int, j['skipped'] as int? ?? 0);
}

class Prefs {
  String theme = 'auto'; // auto | gunduz | gece
  String org = '', device = '', person = '';
  bool splash = true; // açılış animasyonu
  bool melody = true; // açılış melodisi
  int keepDays = 30; // 0: kendiliğinden silme
  int largeMb = 100, oldDays = 90;
  String schedule = ''; // zamanlanmış bakım: hafta | ay | boş

  List<String> extraFolders = [];

  Map<String, Object> toJson() => {
        'theme': theme, 'splash': splash, 'melody': melody, 'org': org, 'device': device, 'person': person, 'keepDays': keepDays,
        'schedule': schedule, 'largeMb': largeMb, 'oldDays': oldDays, 'extraFolders': extraFolders,
      };
  void read(Map<String, dynamic> j) {
    theme = j['theme'] as String? ?? theme;
    splash = j['splash'] as bool? ?? true;
    melody = j['melody'] as bool? ?? true;
    org = j['org'] as String? ?? '';
    device = j['device'] as String? ?? '';
    person = j['person'] as String? ?? '';
    keepDays = j['keepDays'] as int? ?? keepDays;
    schedule = j['schedule'] as String? ?? '';
    largeMb = j['largeMb'] as int? ?? largeMb;
    oldDays = j['oldDays'] as int? ?? oldDays;
    extraFolders = [...?(j['extraFolders'] as List<dynamic>?)?.cast<String>()];
  }
}

class Store {
  final String dir;
  final prefs = Prefs();
  final List<HistoryItem> history = [];

  Store(this.dir) {
    final a = _json('ayarlar.json'), h = _json('gecmis.json');
    if (a is Map<String, dynamic>) prefs.read(a);
    if (h is List) history.addAll(h.map((e) => HistoryItem.fromJson(e as Map<String, dynamic>)));
  }

  Object? _json(String name) {
    try {
      return jsonDecode(File(p.join(dir, name)).readAsStringSync());
    } catch (_) {
      return null;
    }
  }

  void _write(String name, Object v) {
    Directory(dir).createSync(recursive: true);
    final t = File(p.join(dir, '$name.tmp'))..writeAsStringSync(jsonEncode(v), flush: true);
    t.renameSync(p.join(dir, name));
  }

  void savePrefs() => _write('ayarlar.json', prefs.toJson());

  void add(HistoryItem i) {
    history.insert(0, i);
    if (history.length > 1000) history.removeLast();
    _write('gecmis.json', [for (final h in history) h.toJson()]);
  }

  int freedSince(DateTime d) =>
      history.where((h) => h.frees && h.at.isAfter(d)).fold(0, (a, b) => a + b.size);
}
