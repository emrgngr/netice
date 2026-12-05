/// Resmî sınav takvimi (ÖSYM): sınav ve başvuru tarihleri her gün
/// osym.gov.tr'den okunur ("ÖSYM sınav takvimi" iş akışı) ve reklamlar
/// dalındaki surum/sinav_takvimi.json'a yazılır. Uygulama bu dosyayı okur;
/// kullanıcı kendi tarihini girmemişse geri sayım ve başvuru hatırlatıcısı
/// resmî tarihi kullanır. Takvim değişince ana sayfada bilgi kartı çıkar.
/// Son okunan dosya cihazda saklanır, internet olmasa da tarihler kalır.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class OfficialDate {
  final String name; // ÖSYM'deki sınav adı (ör. 2027-KPSS Lisans)
  final DateTime date;
  final DateTime? applyStart, applyEnd, late, result;
  const OfficialDate({required this.name, required this.date, this.applyStart, this.applyEnd, this.late, this.result});

  static DateTime? _d(Object? v) => v is String && v.isNotEmpty ? DateTime.tryParse(v) : null;

  static OfficialDate? fromJson(Map j) {
    final d = _d(j['tarih']);
    if (d == null) return null;
    final b = j['basvuru'] is List ? j['basvuru'] as List : const [];
    return OfficialDate(
      name: '${j['ad'] ?? ''}',
      date: d,
      applyStart: b.isNotEmpty ? _d(b[0]) : null,
      applyEnd: b.length > 1 ? _d(b[1]) : null,
      late: _d(j['gec']),
      result: _d(j['sonuc']),
    );
  }
}

class OfficialCalendar extends ChangeNotifier {
  OfficialCalendar._();
  static final instance = OfficialCalendar._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/sinav_takvimi.json';
  static const sourceName = 'ÖSYM';
  static const sourceUrl = 'https://www.osym.gov.tr/TR,8797/takvim.html';

  final Map<String, OfficialDate> dates = {};
  DateTime? checkedAt, changedAt;
  int version = 0;
  List<String> changed = const [];

  /// Kartı kapatılan takvim sürümü.
  int dismissedVersion = 0;

  OfficialDate? of(String examId) => dates[examId];

  /// Testler ve önizleme için.
  @visibleForTesting
  void debugSet(Map<String, OfficialDate> d, {int version = 1, List<String> changed = const [], DateTime? checked}) {
    dates
      ..clear()
      ..addAll(d);
    this.version = version;
    this.changed = changed;
    checkedAt = checked ?? DateTime.now();
    dismissedVersion = 0;
    notifyListeners();
  }

  /// Bilgi kartında gösterilecek değişen sınavlar ([mine] kullanıcının sınavları).
  List<String> changedFor(Iterable<String> mine) =>
      version > dismissedVersion ? [for (final e in changed) if (mine.contains(e) && dates.containsKey(e)) e] : const [];

  void dismiss() {
    dismissedVersion = version;
    _save(null);
    notifyListeners();
  }

  void _apply(Map j) {
    dates.clear();
    final s = j['sinavlar'];
    if (s is Map) {
      s.forEach((k, v) {
        if (v is Map) {
          final d = OfficialDate.fromJson(v);
          if (d != null) dates['$k'] = d;
        }
      });
    }
    checkedAt = DateTime.tryParse('${j['son_kontrol'] ?? ''}')?.toLocal();
    changedAt = DateTime.tryParse('${j['son_degisim'] ?? ''}')?.toLocal();
    version = (j['surum'] as num?)?.toInt() ?? 0;
    changed = [for (final x in (j['degisenler'] as List? ?? const [])) '$x'];
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}sinav_takvimi.json');
  }

  Map? _raw;

  Future<void> _save(Map? raw) async {
    if (raw != null) _raw = raw;
    try {
      await (await _file()).writeAsString(jsonEncode({'veri': _raw, 'kapatilan': dismissedVersion}));
    } catch (_) {}
  }

  bool _loading = false;

  /// Açılışta: önce cihazdaki kopya, sonra internetten güncel dosya.
  Future<void> load() async {
    if (_loading) return;
    _loading = true;
    try {
      final f = await _file();
      if (await f.exists()) {
        final j = jsonDecode(await f.readAsString());
        if (j is Map) {
          dismissedVersion = (j['kapatilan'] as num?)?.toInt() ?? 0;
          if (j['veri'] is Map) {
            _raw = j['veri'] as Map;
            _apply(_raw!);
          }
        }
        notifyListeners();
      }
    } catch (_) {}
    try {
      final r = await http.get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200) {
        final j = jsonDecode(utf8.decode(r.bodyBytes));
        if (j is Map) {
          // İlk kurulumda eski değişiklikler kart olarak gösterilmez.
          final first = _raw == null;
          _apply(j);
          if (first) dismissedVersion = version;
          await _save(j);
          notifyListeners();
        }
      }
    } catch (_) {
      // İnternet yok: cihazdaki kopya kullanılır.
    }
    _loading = false;
  }
}
