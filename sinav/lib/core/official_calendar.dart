/// Resmî sınav takvimi. İki dosya okunur (ikisi de reklamlar dalında, her gün
/// "ÖSYM sınav takvimi" iş akışıyla güncellenir):
/// - surum/sinav_takvimi.json: ÖSYM sınavları, osym.gov.tr'den otomatik.
/// - surum/resmi_takvim.json: ÖSYM dışındaki sınavlar (MEB LGS, SAT, GCSE,
///   Suneung, UPSC...), kurumların resmî duyurularından; her sınavın kurumu ve
///   resmî sayfası yazar. Yıl boyunca sık yapılan sınavlar (IELTS, TOEFL,
///   ehliyet e-sınavı...) 'surekli' listesindedir: tahmini tarih yerine resmî
///   randevu sayfası gösterilir.
/// Kullanıcı kendi tarihini girmemişse geri sayım ve başvuru hatırlatıcısı
/// resmî tarihi kullanır. Takvim değişince ana sayfada bilgi kartı çıkar.
/// Son okunan dosyalar cihazda saklanır, internet olmasa da tarihler kalır.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class OfficialDate {
  final String name; // kurumdaki sınav adı (ör. 2027-KPSS Lisans)
  final DateTime date;
  final DateTime? applyStart, applyEnd, late, result;

  /// Tarihi ilan eden kurum (ÖSYM, MEB, College Board...) ve resmî sayfası.
  final String source;
  final String url;

  /// Kurum tarihi taslak olarak yayımladı (ör. ЕГЭ takvim taslağı): değişebilir.
  final bool draft;
  const OfficialDate({
    required this.name,
    required this.date,
    this.applyStart,
    this.applyEnd,
    this.late,
    this.result,
    this.source = OfficialCalendar.sourceName,
    this.url = OfficialCalendar.sourceUrl,
    this.draft = false,
  });

  bool get isOsym => source == OfficialCalendar.sourceName;

  static DateTime? _d(Object? v) => v is String && v.isNotEmpty ? DateTime.tryParse(v) : null;

  static OfficialDate? fromJson(Map j) {
    final d = _d(j['tarih']);
    if (d == null) return null;
    final b = j['basvuru'] is List ? j['basvuru'] as List : const [];
    final kurum = '${j['kurum'] ?? ''}';
    final url = '${j['url'] ?? ''}';
    return OfficialDate(
      name: '${j['ad'] ?? ''}',
      date: d,
      applyStart: b.isNotEmpty ? _d(b[0]) : null,
      applyEnd: b.length > 1 ? _d(b[1]) : null,
      late: _d(j['gec']),
      result: _d(j['sonuc']),
      source: kurum.isEmpty ? OfficialCalendar.sourceName : kurum,
      url: url.startsWith('https://') ? url : OfficialCalendar.sourceUrl,
      draft: j['durum'] == 'taslak',
    );
  }
}

/// Yıl boyunca sık yapılan sınav: tarih adayın randevusuyla belirlenir.
class ContinuousExam {
  final String source;
  final String url;
  const ContinuousExam(this.source, this.url);
}

class OfficialCalendar extends ChangeNotifier {
  OfficialCalendar._();
  static final instance = OfficialCalendar._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/sinav_takvimi.json';

  /// ÖSYM dışındaki resmî takvimler (MEB, College Board, JCQ...).
  static const otherFeedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/resmi_takvim.json';
  static const sourceName = 'ÖSYM';
  static const sourceUrl = 'https://www.osym.gov.tr/TR,8797/takvim.html';

  final Map<String, OfficialDate> _osym = {}, _other = {};
  final Map<String, ContinuousExam> continuous = {};

  /// Tüm resmî tarihler; aynı sınav iki dosyada varsa ÖSYM'ninki geçerli.
  Map<String, OfficialDate> get dates => {..._other, ..._osym};
  DateTime? checkedAt, changedAt;
  int version = 0, otherVersion = 0;
  List<String> changed = const [], otherChanged = const [];

  /// Kartı kapatılan takvim sürümleri (ÖSYM ve diğerleri ayrı sayılır).
  int dismissedVersion = 0, dismissedOther = 0;

  OfficialDate? of(String examId) => _osym[examId] ?? _other[examId];

  /// Yıl boyunca sık yapılan sınav mı (IELTS, TOEFL, ehliyet...)?
  ContinuousExam? continuousOf(String examId) => continuous[examId];

  /// Testler ve önizleme için.
  @visibleForTesting
  void debugSet(Map<String, OfficialDate> d,
      {int version = 1, List<String> changed = const [], DateTime? checked, Map<String, ContinuousExam> continuous = const {}}) {
    _osym.clear();
    _other.clear();
    d.forEach((k, v) => (v.isOsym ? _osym : _other)[k] = v);
    this.continuous
      ..clear()
      ..addAll(continuous);
    this.version = version;
    otherVersion = version;
    this.changed = changed;
    otherChanged = const [];
    checkedAt = checked ?? DateTime.now();
    dismissedVersion = 0;
    dismissedOther = 0;
    notifyListeners();
  }

  /// Testler için: resmi_takvim.json içeriğini uygular.
  @visibleForTesting
  void debugApplyOther(Map j) {
    _applyOther(j);
    notifyListeners();
  }

  /// Bilgi kartında gösterilecek değişen sınavlar ([mine] kullanıcının sınavları).
  List<String> changedFor(Iterable<String> mine) {
    final all = <String>{
      if (version > dismissedVersion) ...changed,
      if (otherVersion > dismissedOther) ...otherChanged,
    };
    return [for (final e in all) if (mine.contains(e) && of(e) != null) e];
  }

  void dismiss() {
    dismissedVersion = version;
    dismissedOther = otherVersion;
    _save();
    notifyListeners();
  }

  static Map<String, OfficialDate> _parse(Map j) {
    final out = <String, OfficialDate>{};
    final s = j['sinavlar'];
    if (s is Map) {
      s.forEach((k, v) {
        if (v is Map) {
          final d = OfficialDate.fromJson(v);
          if (d != null) out['$k'] = d;
        }
      });
    }
    return out;
  }

  void _apply(Map j) {
    _osym
      ..clear()
      ..addAll(_parse(j));
    checkedAt = DateTime.tryParse('${j['son_kontrol'] ?? ''}')?.toLocal();
    changedAt = DateTime.tryParse('${j['son_degisim'] ?? ''}')?.toLocal();
    version = (j['surum'] as num?)?.toInt() ?? 0;
    changed = [for (final x in (j['degisenler'] as List? ?? const [])) '$x'];
  }

  void _applyOther(Map j) {
    _other
      ..clear()
      ..addAll(_parse(j));
    continuous.clear();
    final c = j['surekli'];
    if (c is Map) {
      c.forEach((k, v) {
        if (v is Map && '${v['url'] ?? ''}'.startsWith('https://')) continuous['$k'] = ContinuousExam('${v['kurum'] ?? ''}', '${v['url']}');
      });
    }
    otherVersion = (j['surum'] as num?)?.toInt() ?? 0;
    otherChanged = [for (final x in (j['degisenler'] as List? ?? const [])) '$x'];
    final t = DateTime.tryParse('${j['son_kontrol'] ?? ''}')?.toLocal();
    if (t != null && (checkedAt == null || t.isAfter(checkedAt!))) checkedAt = t;
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}sinav_takvimi.json');
  }

  Map? _raw, _rawOther;

  Future<void> _save() async {
    try {
      await (await _file()).writeAsString(
          jsonEncode({'veri': _raw, 'veri2': _rawOther, 'kapatilan': dismissedVersion, 'kapatilan2': dismissedOther}));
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
          dismissedOther = (j['kapatilan2'] as num?)?.toInt() ?? 0;
          if (j['veri'] is Map) {
            _raw = j['veri'] as Map;
            _apply(_raw!);
          }
          if (j['veri2'] is Map) {
            _rawOther = j['veri2'] as Map;
            _applyOther(_rawOther!);
          }
        }
        notifyListeners();
      }
    } catch (_) {}
    final hour = DateTime.now().millisecondsSinceEpoch ~/ 3600000;
    Future<Map?> get(String url) async {
      try {
        final r = await http.get(Uri.parse('$url?t=$hour')).timeout(const Duration(seconds: 8));
        if (r.statusCode != 200) return null;
        final j = jsonDecode(utf8.decode(r.bodyBytes));
        return j is Map ? j : null;
      } catch (_) {
        return null; // İnternet yok: cihazdaki kopya kullanılır.
      }
    }

    final res = await Future.wait([get(feedUrl), get(otherFeedUrl)]);
    var any = false;
    if (res[0] != null) {
      // İlk kurulumda eski değişiklikler kart olarak gösterilmez.
      final first = _raw == null;
      _raw = res[0];
      _apply(_raw!);
      if (first) dismissedVersion = version;
      any = true;
    }
    if (res[1] != null) {
      final first = _rawOther == null;
      _rawOther = res[1];
      _applyOther(_rawOther!);
      if (first) dismissedOther = otherVersion;
      any = true;
    }
    if (any) {
      await _save();
      notifyListeners();
    }
    _loading = false;
  }
}
