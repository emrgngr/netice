/// Kolluk duyuruları: resmî kurumların (EGM, Polis Akademisi, Jandarma, JSGA,
/// Sahil Güvenlik, İçişleri, MSB Personel Temin, Kara Kuvvetleri, ÖSYM, CTE)
/// duyuru ve haber sayfalarından yalnız başlık, tarih ve kurumun kendi kısa
/// özetini okur. Tam metin hep kurumun sayfasında açılır (telif ve doğruluk).
///
/// Okuma cihazda yapılır: bu sitelerin bir kısmı yurt dışı sunuculara kapalı,
/// kullanıcının cihazı ise açabiliyor. Kurum başına en çok iki saatte bir
/// istek gider, son liste cihazda saklanır (internet yokken de görünür).
///
/// Kaynak listesi `assets/kolluk_duyuru/kaynaklar.json`'dadır. ilk-surum
/// dalındaki kopyası daha yüksek 'surum' taşıyorsa o kullanılır; böylece bir
/// kurum sayfasını değiştirirse yeni sürüm çıkmadan düzeltilebilir.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Bir kurumun bir sayfası (ör. EGM duyuruları).
class DuyuruKaynak {
  final String id, kurum, tur, bicim, url, sayfa;
  final Map<String, dynamic> j;
  DuyuruKaynak(this.j)
      : id = '${j['id']}',
        kurum = '${j['kurum']}',
        tur = '${j['tur'] ?? 'duyuru'}',
        bicim = '${j['bicim'] ?? 'blok'}',
        url = '${j['url']}',
        sayfa = '${j['sayfa'] ?? j['url']}';
  String? s(String k) => j[k] is String && (j[k] as String).isNotEmpty ? j[k] as String : null;
}

class Kurum {
  final String id, ad, kisa;
  final int renk;
  const Kurum(this.id, this.ad, this.kisa, this.renk);
}

/// Duyuru türü (rozet): alım ilanı, sınav, sonuç, duyuru, haber.
enum DuyuruEtiket { ilan, sinav, sonuc, duyuru, haber }

class Duyuru {
  final String url, kaynak, kurum, tur, baslik, ozet;
  final DateTime? tarih;

  /// Cihazın bu duyuruyu ilk gördüğü an (tarihsiz duyurular için sıralama).
  final DateTime ilk;
  const Duyuru({
    required this.url,
    required this.kaynak,
    required this.kurum,
    required this.tur,
    required this.baslik,
    this.ozet = '',
    this.tarih,
    required this.ilk,
  });

  DateTime get siraTarihi => tarih ?? ilk;

  DuyuruEtiket get etiket {
    final b = trKucuk(baslik);
    if (RegExp(r'sonuç|sonuc|kazanan|yerleştirme|liste(si)? ilan|nihai liste|asil|yedek aday').hasMatch(b)) return DuyuruEtiket.sonuc;
    if (RegExp(r'alım|alimi|temin|başvuru|ilan|kılavuz|aday(ı|lığı)? (alım|temin)|kadro').hasMatch(b)) return DuyuruEtiket.ilan;
    if (RegExp(r'sınav|mülakat|fiziki|yeterlilik|giriş belgesi|sözlü|yazılı|seçme|kesin kayıt').hasMatch(b)) return DuyuruEtiket.sinav;
    return tur == 'haber' ? DuyuruEtiket.haber : DuyuruEtiket.duyuru;
  }

  Map<String, dynamic> toJson() => {
        'url': url,
        'k': kaynak,
        'ku': kurum,
        't': tur,
        'b': baslik,
        if (ozet.isNotEmpty) 'o': ozet,
        if (tarih != null) 'd': _gun(tarih!),
        'i': ilk.toIso8601String(),
      };

  static Duyuru? fromJson(Map j) {
    final u = '${j['url'] ?? ''}';
    if (!u.startsWith('http')) return null;
    return Duyuru(
      url: u,
      kaynak: '${j['k'] ?? ''}',
      kurum: '${j['ku'] ?? ''}',
      tur: '${j['t'] ?? 'duyuru'}',
      baslik: '${j['b'] ?? ''}',
      ozet: '${j['o'] ?? ''}',
      tarih: j['d'] is String ? DateTime.tryParse(j['d'] as String) : null,
      ilk: DateTime.tryParse('${j['i'] ?? ''}') ?? DateTime.now(),
    );
  }

  Duyuru ilkGorulme(DateTime t) =>
      Duyuru(url: url, kaynak: kaynak, kurum: kurum, tur: tur, baslik: baslik, ozet: ozet, tarih: tarih, ilk: t);
}

String _gun(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Türkçe küçük harf (İ→i, I→ı); arama ve eşleştirme için.
String trKucuk(String s) => s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

// ---------------------------------------------------------------------------
// Ayrıştırma (saf işlevler; testler doğrudan çağırır)
// ---------------------------------------------------------------------------

const _adliVarliklar = {
  'amp': '&', 'quot': '"', 'apos': "'", 'lt': '<', 'gt': '>', 'nbsp': ' ',
  'ccedil': 'ç', 'Ccedil': 'Ç', 'uuml': 'ü', 'Uuml': 'Ü', 'ouml': 'ö', 'Ouml': 'Ö',
  'icirc': 'î', 'Icirc': 'Î', 'acirc': 'â', 'Acirc': 'Â', 'ucirc': 'û', 'Ucirc': 'Û',
  'rsquo': '’', 'lsquo': '‘', 'rdquo': '”', 'ldquo': '“', 'ndash': '–', 'mdash': '—',
  'hellip': '…', 'laquo': '«', 'raquo': '»', 'bull': '•', 'middot': '·', 'deg': '°',
};

/// HTML varlıklarını çözer (&amp;, &#199;, &#x15F;, &uuml; ...).
String varlikCoz(String s) => s.replaceAllMapped(RegExp(r'&(#x[0-9a-fA-F]+|#\d+|[a-zA-Z]+);'), (m) {
      final v = m[1]!;
      if (v.startsWith('#x') || v.startsWith('#X')) return String.fromCharCode(int.tryParse(v.substring(2), radix: 16) ?? 63);
      if (v.startsWith('#')) return String.fromCharCode(int.tryParse(v.substring(1)) ?? 63);
      return _adliVarliklar[v] ?? m[0]!;
    });

/// Etiketleri atıp düz, tek satırlık metin verir.
String duzMetin(String html) => varlikCoz(html
        .replaceAll(RegExp(r'<(script|style)\b[\s\S]*?</\1>', caseSensitive: false), ' ')
        .replaceAll(RegExp(r'<[^>]+>'), ' '))
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

const _aylar = {'oca': 1, 'şub': 2, 'sub': 2, 'mar': 3, 'nis': 4, 'may': 5, 'haz': 6, 'tem': 7, 'ağu': 8, 'agu': 8, 'eyl': 9, 'eki': 10, 'kas': 11, 'ara': 12};
const _ayDeseni = r'(Oca|Şub|Sub|Mar|Nis|May|Haz|Tem|Ağu|Agu|Eyl|Eki|Kas|Ara)[a-zçğıöşü]*';

/// Metindeki ilk tarihi bulur: 14.12.2026, 2026-12-14, "11 Ara", "Aralık 10".
/// Yılsız tarih [simdi]den ileride kalırsa bir önceki yıl sayılır.
DateTime? tarihBul(String s, {DateTime? simdi}) {
  final n = simdi ?? DateTime.now();
  DateTime? kur(int y, int a, int g) => (a >= 1 && a <= 12 && g >= 1 && g <= 31) ? DateTime(y, a, g) : null;
  var m = RegExp(r'(\d{1,2})[./](\d{1,2})[./](20\d\d)').firstMatch(s);
  if (m != null) return kur(int.parse(m[3]!), int.parse(m[2]!), int.parse(m[1]!));
  m = RegExp(r'(20\d\d)-(\d{2})-(\d{2})').firstMatch(s);
  if (m != null) return kur(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  int? ay(String x) => _aylar[trKucuk(x).substring(0, 3)];
  int? g, a, y;
  m = RegExp('(\\d{1,2})\\s+$_ayDeseni\\.?\\s*(20\\d\\d)?', caseSensitive: false).firstMatch(s);
  if (m != null) {
    g = int.parse(m[1]!);
    a = ay(m[2]!);
    y = m[3] == null ? null : int.parse(m[3]!);
  } else {
    m = RegExp('$_ayDeseni\\s+(\\d{1,2})\\b', caseSensitive: false).firstMatch(s);
    if (m == null) return null;
    a = ay(m[1]!);
    g = int.parse(m[2]!);
  }
  if (a == null) return null;
  if (y == null) {
    y = n.year;
    if (DateTime(y, a, g).isAfter(n.add(const Duration(days: 2)))) y--;
  }
  return kur(y, a, g);
}

String _kisalt(String s, int n) {
  if (s.length <= n) return s;
  final k = s.substring(0, n);
  final i = k.lastIndexOf(' ');
  return '${(i > n * .6 ? k.substring(0, i) : k).trimRight()}…';
}

String _baslikTemizle(String b) => b
    .replaceFirst(RegExp('^\\d{1,2}\\s+$_ayDeseni\\s+', caseSensitive: false), '')
    .replaceFirst(RegExp(r'^\d{1,2}[./]\d{1,2}[./]\d{4}\s*'), '')
    .trim();

bool _suz(DuyuruKaynak k, String baslik) {
  final d = k.s('dahil'), h = k.s('haric');
  final b = trKucuk(baslik);
  if (d != null && !RegExp(trKucuk(d)).hasMatch(b)) return false;
  if (h != null && RegExp(trKucuk(h)).hasMatch(b)) return false;
  return true;
}

/// Bir kaynağın sayfasını ayrıştırır. Hata olursa boş liste döner.
List<Duyuru> ayristir(DuyuruKaynak k, String govde, {DateTime? simdi}) {
  final n = simdi ?? DateTime.now();
  try {
    return switch (k.bicim) {
      'json' => _json(k, jsonDecode(govde), n),
      'gomulu' => _gomulu(k, govde, n),
      _ => _blok(k, govde, n),
    };
  } catch (_) {
    return const [];
  }
}

List<Duyuru> _blok(DuyuruKaynak k, String h, DateTime n) {
  final desen = k.s('blok');
  if (desen == null) return const [];
  final en = (k.j['en'] as num?)?.toInt() ?? 12; // en kısa başlık
  final basla = [for (final m in RegExp(desen, caseSensitive: false).allMatches(h)) h.lastIndexOf('<', m.start).clamp(0, h.length)];
  final out = <Duyuru>[];
  final gorulen = <String>{};
  final taban = Uri.parse(k.url);
  for (var i = 0; i < basla.length; i++) {
    final s = basla[i];
    final son = i + 1 < basla.length ? basla[i + 1] : h.length;
    final c = h.substring(s, son < s + 4000 ? son : (s + 4000 > h.length ? h.length : s + 4000));
    final l1 = RegExp(r'''href\s*=\s*["']([^"'#][^"']*)["']''', caseSensitive: false).firstMatch(c);
    final l2 = RegExp(r'''location(?:\.href)?\s*=\s*["']([^"']+)["']''', caseSensitive: false).firstMatch(c);
    final lm = (l1 != null && l2 != null) ? (l1.start < l2.start ? l1 : l2) : (l1 ?? l2);
    if (lm == null) continue;
    String? baslik;
    var basliktan = false;
    for (final x in RegExp(r'<h[1-6][^>]*>([\s\S]*?)</h[1-6]>', caseSensitive: false).allMatches(c)) {
      final t = duzMetin(x[1]!);
      if (t.length >= en && !RegExp(r'^\d{1,2}[./]\d{1,2}[./]\d{4}$').hasMatch(t)) {
        baslik = t;
        basliktan = true;
        break;
      }
    }
    if (baslik == null) {
      final as = [for (final x in RegExp(r'<a\b[^>]*>([\s\S]*?)</a>', caseSensitive: false).allMatches(c)) duzMetin(x[1]!)]
        ..removeWhere((t) => t.length < en)
        ..sort((a, b) => b.length.compareTo(a.length));
      if (as.isNotEmpty) baslik = as.first;
    }
    if (baslik == null) {
      final t = RegExp(r'''title\s*=\s*["']([^"']{12,})["']''', caseSensitive: false).firstMatch(c);
      if (t != null) baslik = varlikCoz(t[1]!).trim();
    }
    if (baslik == null) continue;
    if (!basliktan) baslik = _baslikTemizle(baslik);
    if (baslik.length < en || !_suz(k, baslik)) continue;
    final Uri url;
    try {
      url = taban.resolve(varlikCoz(lm[1]!.trim()).replaceAll(r'\', '/'));
    } catch (_) {
      continue;
    }
    if (!url.isScheme('https') && !url.isScheme('http')) continue;
    if (!gorulen.add('$url')) continue;
    final duz = duzMetin(c);
    final ozet = [for (final x in RegExp(r'<p\b[^>]*>([\s\S]*?)</p>', caseSensitive: false).allMatches(c)) duzMetin(x[1]!)]
        .where((p) => p.length >= 40 && !baslik!.contains(p) && !(p.contains(baslik) && p.length < baslik.length + 25))
        .firstOrNull;
    out.add(Duyuru(
      url: '$url',
      kaynak: k.id,
      kurum: k.kurum,
      tur: k.tur,
      baslik: _kisalt(baslik, 220),
      ozet: ozet == null ? '' : _kisalt(ozet, 220),
      tarih: tarihBul(duz.split(baslik).join(' '), simdi: n),
      ilk: n,
    ));
  }
  return out;
}

/// İç içe JSON dizgesini (ör. "data": "\"[{...}]\"") listeye açar.
Object? _ac(Object? v) {
  var x = v;
  for (var i = 0; i < 3 && x is String; i++) {
    try {
      x = jsonDecode(x);
    } catch (_) {
      return null;
    }
  }
  return x;
}

List<Duyuru> _json(DuyuruKaynak k, Object? kok, DateTime n) {
  var l = kok;
  final yol = k.s('liste');
  if (yol != null) {
    for (final p in yol.split('.')) {
      l = _ac(l);
      l = l is Map ? l[p] : null;
    }
  }
  l = _ac(l);
  if (l is! List) return const [];
  return _ogeler(k, l, n);
}

List<Duyuru> _gomulu(DuyuruKaynak k, String h, DateTime n) {
  final d = k.s('json');
  if (d == null) return const [];
  final m = RegExp(d, caseSensitive: false).firstMatch(h);
  if (m == null || m.groupCount < 1) return const [];
  final l = _ac(m[1]!.trim());
  return l is List ? _ogeler(k, l, n) : const [];
}

List<Duyuru> _ogeler(DuyuruKaynak k, List l, DateTime n) {
  final out = <Duyuru>[];
  final gorulen = <String>{};
  final bA = k.s('baslik') ?? 'baslik', tA = k.s('tarih') ?? 'tarih', oA = k.s('ozet'), bag = k.s('baglanti') ?? '{url}';
  for (final o in l) {
    if (o is! Map) continue;
    final baslik = duzMetin('${o[bA] ?? ''}');
    if (baslik.length < 8 || !_suz(k, baslik)) continue;
    final ham = bag.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) => Uri.encodeComponent('${o[m[1]] ?? ''}').replaceAll('%2F', '/'));
    final Uri url;
    try {
      url = Uri.parse(k.url).resolve(ham);
    } catch (_) {
      continue;
    }
    if (!gorulen.add('$url')) continue;
    final ozet = oA == null ? '' : duzMetin(varlikCoz('${o[oA] ?? ''}'));
    out.add(Duyuru(
      url: '$url',
      kaynak: k.id,
      kurum: k.kurum,
      tur: k.tur,
      baslik: _kisalt(baslik, 220),
      ozet: ozet.length < 30 ? '' : _kisalt(ozet, 220),
      tarih: tarihBul('${o[tA] ?? ''}', simdi: n),
      ilk: n,
    ));
  }
  return out;
}

// ---------------------------------------------------------------------------
// Servis
// ---------------------------------------------------------------------------

class KaynakDurum {
  final DateTime? son; // son başarılı okuma
  final String? hata;
  final int adet;
  const KaynakDurum({this.son, this.hata, this.adet = 0});
}

class KollukDuyurular extends ChangeNotifier {
  KollukDuyurular._();
  static final instance = KollukDuyurular._();

  static const asset = 'assets/kolluk_duyuru/kaynaklar.json';
  static const uzakUrl = 'https://raw.githubusercontent.com/emrgngr/netice/ilk-surum/sinav/assets/kolluk_duyuru/kaynaklar.json';

  /// Aynı kuruma en erken bu kadar sonra yeniden gidilir.
  static const bekleme = Duration(hours: 2);
  static const _ua = 'Mozilla/5.0 (compatible; NeticeKolluk/1.0; +https://www.neticeoptik.com)';

  List<DuyuruKaynak> kaynaklar = const [];
  Map<String, Kurum> kurumlar = const {};
  List<Duyuru> _liste = const [];
  final Map<String, KaynakDurum> durum = {};
  DateTime? yenilendi;
  bool yukleniyor = false;
  bool _hazir = false;

  /// Yeniden eskiye; tarihsizler ilk görüldüğü güne göre.
  List<Duyuru> get liste => _liste;

  Kurum kurum(String id) => kurumlar[id] ?? Kurum(id, id, id, 0xFF0B5D57);

  @visibleForTesting
  void debugSet(List<Duyuru> l, {Map<String, Kurum>? kurumlar, DateTime? yenilendi}) {
    _liste = [...l]..sort((a, b) => b.siraTarihi.compareTo(a.siraTarihi));
    if (kurumlar != null) this.kurumlar = kurumlar;
    this.yenilendi = yenilendi ?? DateTime.now();
    _hazir = true;
    notifyListeners();
  }

  /// Kaynak yapılandırmasını ayrıştırır (uygulama, uzak liste ve önizleme kullanır).
  static ({List<DuyuruKaynak> kaynaklar, Map<String, Kurum> kurumlar, int surum}) yapilandirmaOku(Map j) {
    final k = [for (final x in (j['kaynaklar'] as List? ?? const [])) if (x is Map) DuyuruKaynak(Map<String, dynamic>.from(x))];
    final ku = <String, Kurum>{};
    (j['kurumlar'] as Map? ?? const {}).forEach((id, v) {
      if (v is Map) {
        final r = int.tryParse('${v['renk'] ?? ''}'.replaceFirst('#', ''), radix: 16);
        ku['$id'] = Kurum('$id', '${v['ad'] ?? id}', '${v['kisa'] ?? v['ad'] ?? id}', r == null ? 0xFF0B5D57 : 0xFF000000 | r);
      }
    });
    return (kaynaklar: k, kurumlar: ku, surum: (j['surum'] as num?)?.toInt() ?? 0);
  }

  Future<File> _dosya() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}kolluk_duyuru.json');
  }

  Future<void> _yapilandirma() async {
    Map? yerel;
    try {
      yerel = jsonDecode(await rootBundle.loadString(asset)) as Map;
    } catch (_) {}
    var y = yerel == null ? null : yapilandirmaOku(yerel);
    try {
      final r = await http.get(Uri.parse('$uzakUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200) {
        final u = yapilandirmaOku(jsonDecode(utf8.decode(r.bodyBytes)) as Map);
        if (y == null || u.surum > y.surum) y = u;
      }
    } catch (_) {}
    if (y != null) {
      kaynaklar = y.kaynaklar;
      kurumlar = y.kurumlar;
    }
  }

  /// Açılışta: cihazdaki liste hemen, sonra gerekiyorsa kurumlardan yenisi.
  Future<void> load({bool zorla = false}) async {
    // Testlerde ağa ve cihaz klasörüne gidilmez; veri debugSet ile verilir.
    if (!kIsWeb && Platform.environment['FLUTTER_TEST'] == 'true') return;
    if (!_hazir) {
      _hazir = true;
      try {
        final f = await _dosya();
        if (await f.exists()) {
          final j = jsonDecode(await f.readAsString());
          if (j is Map) {
            _liste = [for (final x in (j['liste'] as List? ?? const [])) if (x is Map) Duyuru.fromJson(x)].whereType<Duyuru>().toList();
            yenilendi = DateTime.tryParse('${j['yenilendi'] ?? ''}');
            (j['durum'] as Map? ?? const {}).forEach((k, v) {
              if (v is Map) durum['$k'] = KaynakDurum(son: DateTime.tryParse('${v['son'] ?? ''}'), hata: v['hata'] as String?, adet: (v['adet'] as num?)?.toInt() ?? 0);
            });
            notifyListeners();
          }
        }
      } catch (_) {}
    }
    if (yukleniyor) return;
    if (!zorla && yenilendi != null && DateTime.now().difference(yenilendi!) < bekleme) return;
    await yenile();
  }

  Future<void> yenile() async {
    if (yukleniyor) return;
    yukleniyor = true;
    notifyListeners();
    try {
      await _yapilandirma();
      final simdi = DateTime.now();
      final eski = {for (final d in _liste) d.url: d};
      final sonuc = await Future.wait(kaynaklar.map((k) => _oku(k, simdi)));
      final yeni = <Duyuru>[];
      final okunan = <String>{};
      for (var i = 0; i < kaynaklar.length; i++) {
        final k = kaynaklar[i];
        final r = sonuc[i];
        if (r == null) {
          // Okunamadı: bu kaynağın eski duyuruları kalır.
          yeni.addAll(_liste.where((d) => d.kaynak == k.id));
          continue;
        }
        okunan.add(k.id);
        for (final d in r.take(30)) {
          final e = eski[d.url];
          yeni.add(e == null ? d : d.ilkGorulme(e.ilk));
        }
      }
      final sinir = simdi.subtract(const Duration(days: 400));
      final tekil = <String, Duyuru>{};
      for (final d in yeni) {
        if (d.siraTarihi.isAfter(sinir)) tekil.putIfAbsent(d.url, () => d);
      }
      _liste = tekil.values.toList()..sort((a, b) => b.siraTarihi.compareTo(a.siraTarihi));
      if (okunan.isNotEmpty) yenilendi = simdi;
      await _kaydet();
    } finally {
      yukleniyor = false;
      notifyListeners();
    }
  }

  Future<List<Duyuru>?> _oku(DuyuruKaynak k, DateTime simdi) async {
    try {
      final r = await http.get(Uri.parse(k.url), headers: {
        'User-Agent': _ua,
        'Accept': 'text/html,application/json;q=0.9,*/*;q=0.8',
        'Accept-Language': 'tr-TR,tr;q=0.9',
      }).timeout(const Duration(seconds: 15));
      if (r.statusCode != 200) {
        durum[k.id] = KaynakDurum(son: durum[k.id]?.son, hata: 'HTTP ${r.statusCode}');
        return null;
      }
      final govde = utf8.decode(r.bodyBytes, allowMalformed: true);
      final l = await compute(_ayristirIs, (k.j, govde, simdi.millisecondsSinceEpoch));
      if (l.isEmpty) {
        durum[k.id] = KaynakDurum(son: durum[k.id]?.son, hata: 'boş');
        return null;
      }
      durum[k.id] = KaynakDurum(son: simdi, adet: l.length);
      return l;
    } catch (e) {
      durum[k.id] = KaynakDurum(son: durum[k.id]?.son, hata: e is TimeoutException ? 'zaman aşımı' : 'bağlantı');
      return null;
    }
  }

  Future<void> _kaydet() async {
    try {
      await (await _dosya()).writeAsString(jsonEncode({
        'yenilendi': yenilendi?.toIso8601String(),
        'liste': [for (final d in _liste) d.toJson()],
        'durum': {
          for (final e in durum.entries)
            e.key: {'son': e.value.son?.toIso8601String(), 'hata': e.value.hata, 'adet': e.value.adet},
        },
      }));
    } catch (_) {}
  }
}

List<Duyuru> _ayristirIs((Map<String, dynamic>, String, int) a) =>
    ayristir(DuyuruKaynak(a.$1), a.$2, simdi: DateTime.fromMillisecondsSinceEpoch(a.$3));
