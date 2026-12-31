import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

/// Netice'nin kendi reklamları (reklam ağı yok, kullanıcı izlenmez).
/// Liste `reklamlar` dalındaki reklam/berrak_reklamlar.json dosyasıdır ve
/// neticeoptik.com/yonetim/merkez.html üzerinden yönetilir. Dosya ve temizlik
/// bilgisi hiçbir yere gönderilmez; yalnız (gün, reklam, adet) sayılır.
/// Silme ve onay ekranlarında bilerek reklam yeri yoktur.
enum AdType { image, slider, video }

enum AdFormat {
  banner('serit', 5),
  card('kart', 16 / 9);

  final String key;
  final double ratio;
  const AdFormat(this.key, this.ratio);
}

enum AdPage {
  home('ana_sayfa', 'Ana sayfa'),
  junk('onbellek', 'Önbellek temizliği'),
  box('kutu', 'Geri getirme kutusu'),
  report('rapor', 'Raporlar');

  final String key;
  final String label;
  const AdPage(this.key, this.label);
}

/// Reklam Merkezi'ndeki yer listesi (python3 tool/site/reklam_alanlari.py buradan okur).
class AdPlacement {
  final int no;
  final AdPage page;
  final AdFormat format;
  final String title, where;
  final double position;
  const AdPlacement(this.no, this.page, this.format, this.title, this.where, this.position);

  static const all = [
    AdPlacement(1, AdPage.home, AdFormat.card, 'Ana sayfa · kart',
        'Ana sayfada temizlik kartlarının altında büyük kart. Telefonda ve bilgisayarda görünür.', 0.7),
    AdPlacement(2, AdPage.home, AdFormat.banner, 'Ana sayfa · şerit',
        'Ana sayfanın en altında duran ince bant. Telefonda ve bilgisayarda görünür.', 0.95),
    AdPlacement(3, AdPage.junk, AdFormat.card, 'Temizlik bitti · kart',
        'Bilgisayarda temizlik bitip "Tertemiz" yazısı çıkınca altında büyük kart.', 0.7),
    AdPlacement(4, AdPage.box, AdFormat.banner, 'Geri getirme kutusu · şerit',
        'Bilgisayarda kutu sayfasının en altında ince bant. Dosya seçilince gizlenir.', 0.95),
    AdPlacement(5, AdPage.report, AdFormat.card, 'Raporlar · kart',
        'Bilgisayarda Raporlar sayfasının sonunda büyük kart.', 0.8),
  ];
}

class Ad {
  final String id, link, cta, code, style, videoFit, videoFocus, videoBg;
  final AdType type;
  final AdFormat format;
  final List<String> media, links, pages, languages, countries;
  final List<int> weekdays;
  final bool active, countdown, sound, tapSound, loop;
  final DateTime? start, end;
  final int seconds, dailyCap, weight, hourFrom, hourTo;

  Ad({required this.id, required this.media, this.type = AdType.image, this.format = AdFormat.card, this.link = '',
      this.links = const [], this.cta = '', this.code = '', this.style = 'kaydir', this.pages = const [],
      this.languages = const [], this.countries = const [], this.weekdays = const [], this.active = true,
      this.countdown = false, this.sound = false, this.tapSound = false, this.loop = true, this.start, this.end,
      this.seconds = 8, this.dailyCap = 0, this.weight = 1, this.hourFrom = 0, this.hourTo = 24,
      this.videoFit = 'doldur', this.videoFocus = 'orta', this.videoBg = '#000000'});

  static Ad? fromJson(Object? j) {
    if (j is! Map) return null;
    String s(String k, [String d = '']) => '${j[k] ?? d}'.trim();
    List<String> l(String k) => [if (j[k] is List) for (final x in j[k] as List) '${x ?? ''}'.trim()];
    int n(String k, int d, int a, int b) => (j[k] is num ? (j[k] as num).toInt() : d).clamp(a, b);
    final slides = l('gorseller');
    final type = switch (s('tur')) { 'video' => AdType.video, 'slider' when slides.length > 1 => AdType.slider, _ => AdType.image };
    final media = type == AdType.slider ? slides : [s('dosya')];
    final format = AdFormat.values.where((f) => f.key == s('bicim')).firstOrNull;
    if (s('id').isEmpty || format == null || j['taslak'] == true || !media.every((m) => m.startsWith('https://'))) return null;
    final h = j['saat'] is List && (j['saat'] as List).length == 2 ? (j['saat'] as List) : const [0, 24];
    int hour(Object? v, int d) => v is num ? v.toInt().clamp(0, 24) : d;
    return Ad(
      id: s('id'), type: type, media: media, format: format, link: s('baglanti'), links: l('baglantilar'),
      cta: s('dugme'), code: s('kod'), style: s('gecis', 'kaydir'), pages: l('sayfalar'), languages: l('diller'),
      countries: [for (final c in l('ulkeler')) c.toUpperCase()],
      weekdays: [for (final d in l('gunler')) ?int.tryParse(d)],
      active: j['aktif'] != false, countdown: j['geriSayim'] == true, sound: j['sesli'] == true,
      tapSound: j['dokununcaSes'] == true, loop: j['tekrar'] != false,
      start: DateTime.tryParse(s('baslangic')), end: DateTime.tryParse(s('bitis')),
      seconds: n('sure', type == AdType.slider ? 3 : 8, 2, 60), dailyCap: n('gunlukSinir', 0, 0, 100),
      weight: n('oncelik', 1, 1, 5), hourFrom: hour(h[0], 0), hourTo: hour(h[1], 24),
      videoFit: s('videoYerlesim', 'doldur'), videoFocus: s('videoOdak', 'orta'), videoBg: s('videoZemin', '#000000'),
    );
  }

  String linkAt(int i) {
    final l = type == AdType.slider && i < links.length && links[i].isNotEmpty ? links[i] : link;
    return l.startsWith('https://') ? l : '';
  }

  bool runs(DateTime now, {required String lang, required String country}) {
    final day = DateTime(now.year, now.month, now.day), h = now.hour;
    return active &&
        (start == null || !day.isBefore(start!)) &&
        (end == null || !day.isAfter(end!)) &&
        (weekdays.isEmpty || weekdays.contains(now.weekday)) &&
        (hourFrom < hourTo ? h >= hourFrom && h < hourTo : h >= hourFrom || h < hourTo) &&
        (languages.isEmpty || languages.contains(lang)) &&
        (countries.isEmpty || countries.contains(country));
  }

  bool on(AdPage x) => pages.isEmpty || pages.contains('hepsi') || pages.contains(x.key);

  /// "Bitmesine 2 gün" (bitişe bir haftadan az kaldıysa).
  String? left(DateTime now) {
    if (!countdown || end == null) return null;
    final r = DateTime(end!.year, end!.month, end!.day + 1).difference(now);
    if (r <= Duration.zero || r > const Duration(days: 7)) return null;
    return r.inHours < 24 ? 'Bitmesine ${math.max(1, (r.inMinutes / 60).ceil())} saat' : 'Bitmesine ${(r.inHours / 24).ceil()} gün';
  }
}

/// Önceliğe göre dönüş sırası: 3,2,1 → A B C A B A.
List<Ad> rotation(List<Ad> l) => [
      for (var r = 0; r < l.fold(0, (a, b) => math.max(a, b.weight)); r++)
        for (final a in l)
          if (a.weight > r) a,
    ];

class AdService extends ChangeNotifier {
  AdService._();
  static final instance = AdService._();
  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/berrak_reklamlar.json';
  static const statsUrl = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev/olay';

  /// Uygulama yalnız Türkçe; ülke cihazın bölge ayarından gelir.
  static const lang = 'tr';
  String country = _deviceCountry();

  List<Ad> ads = const [];
  bool _stats = true, _busy = false;
  Directory? _dir;
  http.Client _http = http.Client();
  Timer? _hourly, _flush;
  final _files = <String, File>{};
  final _broken = <String>{};
  final _closed = <String>{};
  final _seen = <String, int>{};
  final _pending = <String, int>{};

  static String _deviceCountry() {
    for (final x in Platform.localeName.split(RegExp('[_.@-]')).skip(1)) {
      if (RegExp(r'^[A-Za-z]{2}$').hasMatch(x)) return x.toUpperCase();
    }
    return '';
  }

  static String _day(DateTime d) => d.toIso8601String().substring(0, 10);

  Future<void> start(String dir, {http.Client? client}) async {
    if (client != null) _http = client;
    _dir = Directory(p.join(dir, 'reklam'));
    _hourly ??= Timer.periodic(const Duration(hours: 1), (_) => refresh());
    try {
      final j = jsonDecode(await File(p.join(_dir!.path, 'gosterim.json')).readAsString()) as Map;
      if (j['gun'] == _day(DateTime.now())) {
        _seen.addAll({for (final e in (j['sayi'] as Map).entries) '${e.key}': (e.value as num).toInt()});
      }
    } catch (_) {}
    try {
      _apply(await File(p.join(_dir!.path, 'liste.json')).readAsString());
      await _attach(download: false);
    } catch (_) {}
    await refresh();
  }

  void _apply(String body) {
    final j = jsonDecode(body) as Map;
    ads = [if (j['reklamlar'] is List) for (final a in j['reklamlar'] as List) ?Ad.fromJson(a)];
    _stats = j['ayarlar'] is! Map || (j['ayarlar'] as Map)['istatistik'] != false;
  }

  Future<void> refresh() async {
    if (_busy || _dir == null) return;
    _busy = true;
    try {
      final r = await _http
          .get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 300000}'))
          .timeout(const Duration(seconds: 10));
      if (r.statusCode == 200) {
        final body = utf8.decode(r.bodyBytes);
        _apply(body);
        await _dir!.create(recursive: true);
        await File(p.join(_dir!.path, 'liste.json')).writeAsString(body);
        await _attach(download: true);
      }
    } catch (_) {
      // İnternet yok: son indirilenler gösterilir.
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  static String fileName(String url) {
    var h = 0x811c9dc5; // FNV-1a: sürümden sürüme değişmez
    for (final b in utf8.encode(url)) {
      h = ((h ^ b) * 0x01000193) & 0xffffffff;
    }
    return '${h.toRadixString(16)}${p.extension(Uri.parse(url).path)}';
  }

  /// Görsel ve videoları cihaza bağlar, eksikleri indirir, artık kullanılmayanları siler.
  Future<void> _attach({required bool download}) async {
    final dir = Directory(p.join(_dir!.path, 'medya'));
    if (download) await dir.create(recursive: true);
    final keep = <String>{};
    for (final a in ads) {
      for (final u in a.media) {
        final f = File(p.join(dir.path, fileName(u)));
        keep.add(p.basename(f.path));
        if (!await f.exists()) {
          if (!download || !a.runs(DateTime.now(), lang: lang, country: country)) continue;
          try {
            final r = await _http.get(Uri.parse(u)).timeout(const Duration(minutes: 3));
            if (r.statusCode != 200 || r.bodyBytes.isEmpty) continue;
            final t = File('${f.path}.part');
            await t.writeAsBytes(r.bodyBytes, flush: true);
            await t.rename(f.path);
          } catch (_) {
            continue;
          }
        }
        _files[u] = f;
        notifyListeners();
      }
    }
    if (!download) return;
    await for (final e in dir.list()) {
      if (e is File && !keep.contains(p.basename(e.path))) await e.delete().catchError((_) => e);
    }
  }

  List<File>? filesFor(Ad a) {
    final l = [for (final u in a.media) ?_files[u]];
    return l.length == a.media.length ? l : null;
  }

  /// [keep]: şu an ekranda duran reklam; günlük sınırı dolsa da yarıda kaybolmaz.
  List<Ad> adsFor(AdPage page, AdFormat f, {bool video = true, String? keep}) {
    if (_closed.contains('${page.key}/${f.key}')) return const [];
    final now = DateTime.now();
    return [
      for (final a in ads)
        if (a.format == f && a.on(page) && a.runs(now, lang: lang, country: country) &&
            (a.id == keep || a.dailyCap == 0 || (_seen[a.id] ?? 0) < a.dailyCap) && (video || a.type != AdType.video) &&
            !_broken.contains(a.id) && filesFor(a) != null)
          a,
    ];
  }

  /// Uygulama yeniden açılana kadar o yer kapanır.
  void close(AdPage page, AdFormat f) {
    _closed.add('${page.key}/${f.key}');
    notifyListeners();
  }

  void broken(Ad a) {
    _broken.add(a.id);
    notifyListeners();
  }

  void seen(Ad a) {
    _seen[a.id] = (_seen[a.id] ?? 0) + 1;
    _count(a, 'g');
    if (_dir != null) {
      File(p.join(_dir!.path, 'gosterim.json'))
          .writeAsString(jsonEncode({'gun': _day(DateTime.now()), 'sayi': _seen}))
          .ignore();
    }
  }

  void clicked(Ad a) => _count(a, 't');

  void _count(Ad a, String kind) {
    if (!_stats || _dir == null) return;
    final k = '${_day(DateTime.now().toUtc())}|${a.id}|$kind';
    if (_pending.length < 200 || _pending.containsKey(k)) _pending[k] = (_pending[k] ?? 0) + 1;
    _flush ??= Timer(const Duration(minutes: 3), flush);
  }

  /// Kimliksiz sayaç: yalnız gün, reklam ve adet gider.
  Future<void> flush() async {
    _flush?.cancel();
    _flush = null;
    if (_pending.isEmpty) return;
    final batch = Map.of(_pending);
    try {
      final r = await _http
          .post(Uri.parse(statsUrl),
              headers: {'content-type': 'application/json', 'x-netice-app': 'netice-app-1'},
              body: jsonEncode({
                'olaylar': [
                  for (final e in batch.entries)
                    if (e.key.split('|') case [final d, final id, final t]) {'gun': d, 'reklam': id, 'surum': 'a', 'tur': t, 'n': e.value},
                ]
              }))
          .timeout(const Duration(seconds: 20));
      if (r.statusCode != 200 && r.statusCode != 400) return;
      for (final e in batch.entries) {
        final n = (_pending[e.key] ?? 0) - e.value;
        n > 0 ? _pending[e.key] = n : _pending.remove(e.key);
      }
    } catch (_) {
      _flush ??= Timer(const Duration(minutes: 10), flush);
    }
  }

  @visibleForTesting
  void debugSet(List<Ad> list, Map<String, File> files, {String c = 'TR'}) {
    ads = list;
    country = c;
    _files
      ..clear()
      ..addAll(files);
    _closed.clear();
    _seen.clear();
    _broken.clear();
    notifyListeners();
  }

  @visibleForTesting
  void debugStop() {
    _hourly?.cancel();
    _flush?.cancel();
    _hourly = _flush = null;
    _dir = null;
    _pending.clear();
  }
}
