/// Netice Kolluk › Kolluk kütüphanesi: Netice Kolluk'ta kullanılan bütün resmî
/// mevzuat metinleri (kanun, yönetmelik, genelge) madde madde, internetsiz.
///
/// Veri: assets/kolluk_kutuphane/kutuphane.bin (gzip'li JSON)
/// (python3 tool/mevzuat/kutuphane.py ile resmî metinlerden üretilir).
///
/// Arama: veri ilk açılışta ayrı bir isolate'te açılır, her madde katlanır
/// (büyük/küçük harf ve Türkçe karakter farkı kalkar, uzunluk korunur) ve
/// sözcük dizini (sözcük → madde listesi) kurulur. Sorgu, dizinde ikili
/// aramayla sözcük başı eşleşmesi bulur; aday maddeler bit kümesiyle kesişir,
/// yalnız adaylarda metin taranır. Böylece 2,5 milyon sözcüklük metinde arama
/// milisaniyeler sürer.
library;

import 'dart:convert';
import 'dart:async' show unawaited;
import 'dart:io' show Directory, File, GZipCodec, Platform;
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'search.dart' show foldUnit, isFoldSpace;

/// Uzantı bilerek .gz DEĞİL: Android derleyicisi (aapt) .gz dosyalarını açıp
/// uzantısını siler; APK'da "kutuphane.json" olur ve .gz adıyla bulunamaz
/// (telefonda "Kütüphane açılamadı"). Okurken gzip mi düz JSON mu bakılır.
const kollukKutuphaneAsset = 'assets/kolluk_kutuphane/kutuphane.bin';

/// Madde türü.
enum KMaddeTur { madde, ek, gecici, paragraf }

class KBolum {
  final String ad;

  /// 0: kitap/kısım (üst), 1: bölüm.
  final int duzey;
  const KBolum(this.ad, this.duzey);
}

class KMadde {
  /// Mevzuatın sırası ([KollukKutuphane.mevzuat] içinde).
  final int mevzuat;

  /// Mevzuat içindeki sırası.
  final int sira;
  final String no;
  final String baslik;
  final String metin;
  final KMaddeTur tur;

  /// Bağlı olduğu bölüm ([KMevzuat.bolumler] sırası), yoksa -1.
  final int bolum;
  final bool mulga;

  /// Değişiklik dipnotları: (numara, metin).
  final List<(int, String)> dipnotlar;

  /// Katlanmış "başlık\nmetin" (aramada; uzunluk özgün metinle aynı).
  final String katli;

  KMadde({
    required this.mevzuat,
    required this.sira,
    required this.no,
    required this.baslik,
    required this.metin,
    required this.tur,
    required this.bolum,
    required this.mulga,
    required this.dipnotlar,
    required this.katli,
  });

  /// "Madde 4/A", "Ek Madde 3", "Geçici Madde 1".
  String get etiket => switch (tur) {
    KMaddeTur.ek => 'Ek Madde $no',
    KMaddeTur.gecici => 'Geçici Madde $no',
    KMaddeTur.paragraf => 'Paragraf $no',
    KMaddeTur.madde => 'Madde $no',
  };

  /// Kısa atıf: "m. 4/A", "ek m. 3", "geç. m. 1".
  String get kisaEtiket => switch (tur) {
    KMaddeTur.ek => 'ek m. $no',
    KMaddeTur.gecici => 'geç. m. $no',
    KMaddeTur.paragraf => 'p. $no',
    KMaddeTur.madde => 'm. $no',
  };

  /// [katli] içinde metnin başladığı yer.
  int get metinBas => baslik.length + 1;
}

class KMevzuat {
  final int sira;
  final String id;
  final String ad;
  final String kisa;
  final String no;

  /// KANUN, YONETMELIK, CB_YONETMELIK, CB_GENELGE…
  final String tur;
  final String grup;

  /// Netice Kolluk konu kimliği (km_*): "Konu anlatımı" bağlantısı.
  final String konu;
  final DateTime? kabul;
  final DateTime? rg;
  final String rgSayi;

  /// Metnin resmî kaynaktan alındığı gün.
  final DateTime? gun;
  final String url;
  final List<String> giris;
  final List<(int, String)> genelDipnotlar;
  final List<KBolum> bolumler;

  /// Genel madde dizisindeki ilk maddesi ve madde sayısı.
  final int ilk;
  final int adet;

  KMevzuat({
    required this.sira,
    required this.id,
    required this.ad,
    required this.kisa,
    required this.no,
    required this.tur,
    required this.grup,
    required this.konu,
    required this.kabul,
    required this.rg,
    required this.rgSayi,
    required this.gun,
    required this.url,
    required this.giris,
    required this.genelDipnotlar,
    required this.bolumler,
    required this.ilk,
    required this.adet,
  });

  String get turAdi => switch (tur) {
    'KANUN' => 'Kanun',
    'CB_YONETMELIK' => 'Cumhurbaşkanlığı Yönetmeliği',
    'CB_KARARNAME' => 'Cumhurbaşkanlığı Kararnamesi',
    'CB_GENELGE' => 'Cumhurbaşkanlığı Genelgesi',
    'TUZUK' => 'Tüzük',
    'KHK' => 'Kanun Hükmünde Kararname',
    _ => 'Yönetmelik',
  };

  /// Listede görünen kısa ad: "CMK", "2559 sayılı Kanun" ya da adın kendisi.
  String get gorunenKisa => kisa.isNotEmpty ? kisa : (tur == 'KANUN' && no.isNotEmpty ? '$no s. Kanun' : ad);
}

/// Arama biçimi.
enum KAramaBicim {
  /// Bütün sözcükler aynı maddede (sırası önemsiz).
  tumu,

  /// Yazılan ifade aynen, bitişik.
  tamIfade,

  /// Sözcüklerden en az biri.
  herhangi,
}

enum KSiralama { ilgi, mevzuat }

/// Bir maddedeki eşleşmeler. [yerler]: katlanmış metinde (baş, uzunluk) çiftleri.
class KIsabet {
  final KMadde madde;
  final List<int> yerler;
  final double puan;
  const KIsabet(this.madde, this.yerler, this.puan);

  int get adet => yerler.length ~/ 2;
}

class KAramaSonucu {
  final String sorgu;
  final List<KIsabet> isabetler;

  /// Toplam geçiş sayısı (bütün maddelerde).
  final int gecis;

  /// Mevzuat sırası → isabetli madde sayısı (süzgeçten önce).
  final Map<int, int> mevzuatSayisi;
  final Duration sure;
  const KAramaSonucu(this.sorgu, this.isabetler, this.gecis, this.mevzuatSayisi, this.sure);

  static const bos = KAramaSonucu('', [], 0, {}, Duration.zero);
}

/// Aramada büyük/küçük harf ve Türkçe karakter farkını kaldırır; uzunluk aynı
/// kalır (vurgu yerleri özgün metinde de geçerlidir).
String kutuphaneKatla(String s) {
  final n = s.length;
  final b = Uint16List(n);
  for (var i = 0; i < n; i++) {
    final c = s.codeUnitAt(i);
    if (c < 128) {
      b[i] = c >= 65 && c <= 90 ? c + 32 : (c == 10 || c == 9 || c == 13 ? 32 : c);
    } else if (isFoldSpace(c)) {
      b[i] = 32;
    } else {
      final f = foldUnit(c);
      b[i] = f >= 0 ? f : c;
    }
  }
  return String.fromCharCodes(b);
}

bool _harf(int c) =>
    (c >= 97 && c <= 122) || (c >= 48 && c <= 57) || (c >= 0xC0 && c != 0x2019 && c != 0x201C && c != 0x201D && c != 0x2018 && c != 0x2013 && c != 0x2014);

/// Sorguyu çözümler: tırnak içindekiler ifade, kalanı sözcük.
({List<String> ifadeler, List<String> sozcukler}) kutuphaneSorgu(String q, KAramaBicim bicim) {
  final k = kutuphaneKatla(q).trim();
  final ifadeler = <String>[];
  final sozcukler = <String>[];
  if (bicim == KAramaBicim.tamIfade) {
    final t = k.replaceAll(RegExp(r'["“”]'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.isNotEmpty) ifadeler.add(t);
    return (ifadeler: ifadeler, sozcukler: sozcukler);
  }
  final kalan = k.replaceAllMapped(RegExp(r'["“”]([^"“”]+)["“”]'), (m) {
    final t = m.group(1)!.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.isNotEmpty) ifadeler.add(t);
    return ' ';
  });
  for (final w in _sozcukler(kalan)) {
    if (!sozcukler.contains(w)) sozcukler.add(w);
  }
  return (ifadeler: ifadeler, sozcukler: sozcukler);
}

List<String> _sozcukler(String katli) {
  final out = <String>[];
  var bas = -1;
  for (var i = 0; i <= katli.length; i++) {
    final h = i < katli.length && _harf(katli.codeUnitAt(i));
    if (h && bas < 0) {
      bas = i;
    } else if (!h && bas >= 0) {
      out.add(katli.substring(bas, i));
      bas = -1;
    }
  }
  return out;
}

/// Dizin ve veri (isolate'ten bütün olarak döner).
class _Veri {
  final List<KMevzuat> mevzuat;
  final List<KMadde> maddeler;
  final List<String> sozluk; // sıralı sözcükler
  final List<Int32List> listeler; // sözcük → madde sıraları (artan)
  final String uretildi;
  _Veri(this.mevzuat, this.maddeler, this.sozluk, this.listeler, this.uretildi);
}

DateTime? _tarih(Object? s) => s is String && s.length >= 10 ? DateTime.tryParse(s.substring(0, 10)) : null;

List<(int, String)> _dip(Object? v) => [
  for (final d in (v as List? ?? const []))
    if (d is List && d.length == 2) ((d[0] as num).toInt(), d[1] as String),
];

/// [tazeler]: kimlik → internetten gelen daha yeni metin (aynı biçimde kayıt).
/// Uygulamayla gelen metinden yeniyse onun yerine geçer; sıra değişmez.
_Veri _kur(Uint8List gz, [Map<String, String> tazeler = const {}]) {
  // gzip imzası 1f 8b; değilse (bir derleyici açmışsa) düz JSON'dur.
  final gzipli = gz.length > 2 && gz[0] == 0x1f && gz[1] == 0x8b;
  final j = jsonDecode(utf8.decode(gzipli ? GZipCodec().decode(gz) : gz)) as Map<String, dynamic>;
  final mevzuat = <KMevzuat>[];
  final maddeler = <KMadde>[];
  final dizin = <String, List<int>>{};
  for (final (si, ham as Map<String, dynamic>) in (j['mevzuat'] as List).indexed) {
    final m = _taze(ham, tazeler[ham['id']]);
    final ilk = maddeler.length;
    for (final (i, x as Map<String, dynamic>) in (m['m'] as List? ?? const []).indexed) {
      final baslik = x['b'] as String? ?? '';
      final metin = x['x'] as String? ?? '';
      final katli = kutuphaneKatla('$baslik\n$metin');
      final md = KMadde(
        mevzuat: si,
        sira: i,
        no: '${x['n'] ?? i + 1}',
        baslik: baslik,
        metin: metin,
        tur: KMaddeTur.values[(x['k'] as num?)?.toInt() ?? 0],
        bolum: (x['s'] as num?)?.toInt() ?? -1,
        mulga: x['m'] == 1,
        dipnotlar: _dip(x['d']),
        katli: katli,
      );
      final id = maddeler.length;
      maddeler.add(md);
      for (final w in _sozcukler(katli).toSet()) {
        (dizin[w] ??= <int>[]).add(id);
      }
    }
    mevzuat.add(
      KMevzuat(
        sira: si,
        id: m['id'] as String,
        ad: m['ad'] as String,
        kisa: m['kisa'] as String? ?? '',
        no: m['no'] as String? ?? '',
        tur: m['tur'] as String? ?? '',
        grup: m['grup'] as String? ?? '',
        konu: m['konu'] as String? ?? m['id'] as String,
        kabul: _tarih(m['kabul']),
        rg: _tarih(m['rg']),
        rgSayi: m['rgSayi'] as String? ?? '',
        gun: _tarih(m['gun']),
        url: m['url'] as String? ?? '',
        giris: [for (final g in (m['g'] as List? ?? const [])) g as String],
        genelDipnotlar: _dip(m['dn']),
        bolumler: [for (final b in (m['s'] as List? ?? const [])) KBolum(b[0] as String, (b[1] as num).toInt())],
        ilk: ilk,
        adet: maddeler.length - ilk,
      ),
    );
  }
  final sozluk = dizin.keys.toList()..sort();
  final listeler = [for (final w in sozluk) Int32List.fromList(dizin[w]!)];
  return _Veri(mevzuat, maddeler, sozluk, listeler, j['uretildi'] as String? ?? '');
}

Map<String, dynamic> _taze(Map<String, dynamic> eski, String? yeni) {
  if (yeni == null) return eski;
  try {
    final y = jsonDecode(yeni) as Map<String, dynamic>;
    final ok = y['id'] == eski['id'] && y['ad'] is String && (y['m'] as List).isNotEmpty && '${y['gun']}'.compareTo('${eski['gun']}') > 0;
    return ok ? y : eski;
  } catch (_) {
    return eski;
  }
}

/// Kütüphanenin tamamı (tek örnek). [hazirla] bir kez çağrılır; hazır olunca dinleyicilere haber verir.
class KollukKutuphane extends ChangeNotifier {
  KollukKutuphane._();
  static final instance = KollukKutuphane._();

  _Veri? _v;
  Future<void>? _yukleniyor;
  Object? hata;

  /// Hazırlığın sürdüğü süre (ölçüm için).
  Duration hazirlikSuresi = Duration.zero;

  bool get hazir => _v != null;
  List<KMevzuat> get mevzuat => _v?.mevzuat ?? const [];
  List<KMadde> get maddeler => _v?.maddeler ?? const [];
  int get sozcukSayisi => _v?.sozluk.length ?? 0;
  String get uretildi => _v?.uretildi ?? '';

  /// Grup adları, listedeki sırasıyla.
  List<String> get gruplar => <String>{
    for (final m in mevzuat)
      if (m.grup.isNotEmpty) m.grup,
  }.toList();

  KMevzuat? bul(String id) {
    for (final m in mevzuat) {
      if (m.id == id) return m;
    }
    return null;
  }

  List<KMadde> maddelerOf(KMevzuat m) => maddeler.sublist(m.ilk, m.ilk + m.adet);

  Future<void> hazirla() {
    if (_yukleniyor == null && Platform.environment.containsKey('FLUTTER_TEST') && File(kollukKutuphaneAsset).existsSync()) {
      // flutter test: sahte zamanda isolate beklenmez; aynı isolate'te, dosyadan kur.
      _v = _kur(File(kollukKutuphaneAsset).readAsBytesSync());
      _yukleniyor = Future.value();
    }
    return _yukleniyor ??= _yukle();
  }

  Future<void> _yukle() async {
    final sw = Stopwatch()..start();
    try {
      final bd = await rootBundle.load(kollukKutuphaneAsset);
      final gz = bd.buffer.asUint8List(bd.offsetInBytes, bd.lengthInBytes);
      // Ayrı isolate: açma ve dizin kurma arayüzü takmasın.
      _tazeler = await _okuTazeler();
      final t = _tazeler;
      _v = await Isolate.run(() => _kur(gz, t), debugName: 'kolluk-kutuphane');
    } catch (e) {
      hata = e;
      _yukleniyor = null;
    }
    hazirlikSuresi = sw.elapsed;
    notifyListeners();
    if (_v != null) unawaited(tazele());
  }

  // Değişen metinler: günlük denetim (mevzuat-izle.yml) yeni metni buraya koyar;
  // kütüphane uygulama güncellemesi beklemeden güncel kalır.
  static const _tazeAdres = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/mevzuat_metin';
  Map<String, String> _tazeler = {};

  static Future<Directory> _tazeDizin() async => Directory('${(await getApplicationSupportDirectory()).path}${Platform.pathSeparator}kutuphane_metin');

  static Future<Map<String, String>> _okuTazeler() async {
    final out = <String, String>{};
    try {
      final d = await _tazeDizin();
      if (!await d.exists()) return out;
      await for (final f in d.list()) {
        final ad = f.uri.pathSegments.last;
        if (f is File && ad.endsWith('.json')) out[ad.substring(0, ad.length - 5)] = await f.readAsString();
      }
    } catch (_) {}
    return out;
  }

  Future<void>? _tazeleniyor;
  DateTime? _sonTazeleme;

  /// Sunucudaki dizinde daha yeni metin varsa indirir ve kütüphaneyi yeniden
  /// kurar. İnternet yoksa eldeki metin kalır. Yarım saatte birden sık sormaz.
  Future<void> tazele() {
    if (Platform.environment.containsKey('FLUTTER_TEST') || _v == null) return Future.value();
    if (_sonTazeleme != null && DateTime.now().difference(_sonTazeleme!).inMinutes < 30) return _tazeleniyor ?? Future.value();
    _sonTazeleme = DateTime.now();
    return _tazeleniyor = _tazele();
  }

  Future<void> _tazele() async {
    try {
      final r = await http.get(Uri.parse('$_tazeAdres/dizin.json?t=${_sonTazeleme!.millisecondsSinceEpoch ~/ 1800000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final istenen = tazelenecekler(jsonDecode(utf8.decode(r.bodyBytes)));
      if (istenen.isEmpty) return;
      final d = await (await _tazeDizin()).create(recursive: true);
      final yeni = {..._tazeler};
      for (final e in istenen.entries) {
        final m = await http.get(Uri.parse('$_tazeAdres/${e.key}.json?g=${e.value}')).timeout(const Duration(seconds: 20));
        if (m.statusCode != 200) continue;
        final govde = utf8.decode(m.bodyBytes);
        if ((jsonDecode(govde) as Map)['id'] != e.key) continue;
        await File('${d.path}${Platform.pathSeparator}${e.key}.json').writeAsString(govde, flush: true);
        yeni[e.key] = govde;
      }
      if (yeni.length == _tazeler.length && yeni.entries.every((e) => _tazeler[e.key] == e.value)) return;
      _tazeler = yeni;
      final bd = await rootBundle.load(kollukKutuphaneAsset);
      final gz = bd.buffer.asUint8List(bd.offsetInBytes, bd.lengthInBytes);
      _v = await Isolate.run(() => _kur(gz, yeni), debugName: 'kolluk-kutuphane');
      notifyListeners();
    } catch (_) {
      // İnternet yok ya da dosya bozuk: eldeki metin geçerli kalır.
    }
  }

  /// Dizindeki {kimlik: gün} girişlerinden, eldeki metinden yeni olanlar.
  @visibleForTesting
  Map<String, String> tazelenecekler(Object? dizin) => {
    if (dizin is Map)
      for (final e in dizin.entries)
        if (e.key is String && RegExp(r'^\w+$').hasMatch(e.key as String) && DateTime.tryParse('${e.value}') != null)
          if (bul(e.key as String)?.gun?.isBefore(DateTime.parse('${e.value}')) ?? false) e.key as String: '${e.value}',
  };

  /// Sözcük başı [w] ile başlayan sözcüklerin madde kümesi (bit dizisi).
  Uint8List? _onekKume(String w) {
    final v = _v!;
    final s = v.sozluk;
    var lo = 0, hi = s.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (s[mid].compareTo(w) < 0) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    if (lo >= s.length || !s[lo].startsWith(w)) return null;
    final kume = Uint8List(v.maddeler.length);
    for (var i = lo; i < s.length && s[i].startsWith(w); i++) {
      for (final id in v.listeler[i]) {
        kume[id] = 1;
      }
    }
    return kume;
  }

  /// [sorgu]'yu kütüphanede arar. [mevzuatSira] verilirse yalnız o metinde,
  /// [gruplar] verilirse yalnız o gruplarda.
  KAramaSonucu ara(
    String sorgu, {
    KAramaBicim bicim = KAramaBicim.tumu,
    KSiralama siralama = KSiralama.ilgi,
    int? mevzuatSira,
    Set<String> gruplar = const {},
  }) {
    final v = _v;
    if (v == null) return KAramaSonucu.bos;
    final sw = Stopwatch()..start();
    final (:ifadeler, :sozcukler) = kutuphaneSorgu(sorgu, bicim);
    if (ifadeler.isEmpty && sozcukler.isEmpty) return KAramaSonucu.bos;
    final n = v.maddeler.length;

    // 1) Aday maddeler: dizinden (ifadelerde her sözcük de önek olarak gerekir).
    final terimKumeleri = <Uint8List?>[];
    for (final w in sozcukler) {
      terimKumeleri.add(_onekKume(w));
    }
    final ifadeKumeleri = <Uint8List?>[];
    for (final f in ifadeler) {
      Uint8List? k;
      for (final w in _sozcukler(f)) {
        final kk = _onekKume(w);
        if (kk == null) {
          k = null;
          break;
        }
        if (k == null) {
          k = kk;
        } else {
          for (var i = 0; i < n; i++) {
            k[i] &= kk[i];
          }
        }
      }
      ifadeKumeleri.add(k);
    }
    final aday = Uint8List(n);
    if (bicim == KAramaBicim.herhangi) {
      for (final k in [...terimKumeleri, ...ifadeKumeleri]) {
        if (k == null) continue;
        for (var i = 0; i < n; i++) {
          aday[i] |= k[i];
        }
      }
    } else {
      if (terimKumeleri.contains(null) || ifadeKumeleri.contains(null)) {
        return KAramaSonucu(sorgu, const [], 0, const {}, sw.elapsed);
      }
      aday.fillRange(0, n, 1);
      for (final k in [...terimKumeleri, ...ifadeKumeleri]) {
        for (var i = 0; i < n; i++) {
          aday[i] &= k![i];
        }
      }
    }

    // 2) Adaylarda yerleri bul, puanla.
    final butun = sozcukler.length > 1 ? sozcukler.join(' ') : null;
    final isabetler = <KIsabet>[];
    final sayilar = <int, int>{};
    var gecis = 0;
    for (var id = 0; id < n; id++) {
      if (aday[id] == 0) continue;
      final md = v.maddeler[id];
      final t = md.katli;
      final yerler = <int>[];
      var tamam = 0;
      var puan = 0.0;
      for (final f in ifadeler) {
        final once = yerler.length;
        for (var i = t.indexOf(f); i >= 0; i = t.indexOf(f, i + f.length)) {
          yerler
            ..add(i)
            ..add(f.length);
        }
        if (yerler.length > once) {
          tamam++;
          puan += 6 + ((yerler.length - once) ~/ 2).clamp(0, 6);
          if (yerler[once] < md.metinBas) puan += 12;
        }
      }
      for (final w in sozcukler) {
        final once = yerler.length;
        var tam = 0;
        for (var i = t.indexOf(w); i >= 0; i = t.indexOf(w, i + 1)) {
          if (i == 0 || !_harf(t.codeUnitAt(i - 1))) {
            yerler
              ..add(i)
              ..add(w.length);
            final e = i + w.length;
            // Sözcüğün tamamı ("zor") ya da Türkçe eki ("gözaltına") ayrı bir sözcüğün başından ("zorunlu") önde.
            final butunSozcuk = e >= t.length || !_harf(t.codeUnitAt(e));
            if (butunSozcuk) tam++;
            if (i < md.metinBas) puan += butunSozcuk ? 8 : 4;
          }
        }
        final k = (yerler.length - once) ~/ 2;
        if (k > 0) {
          tamam++;
          puan += 3 + k.clamp(0, 6) + tam.clamp(0, 4);
        }
      }
      final gereken = bicim == KAramaBicim.herhangi ? 1 : ifadeler.length + sozcukler.length;
      if (tamam < gereken || yerler.isEmpty) continue;
      if (butun != null) {
        final yer = t.indexOf(butun);
        if (yer >= 0) puan += yer < md.metinBas ? 35 : 18;
      }
      if (md.mulga) puan -= 6;
      sayilar[md.mevzuat] = (sayilar[md.mevzuat] ?? 0) + 1;
      if (mevzuatSira != null && md.mevzuat != mevzuatSira) continue;
      if (gruplar.isNotEmpty && !gruplar.contains(v.mevzuat[md.mevzuat].grup)) continue;
      gecis += yerler.length ~/ 2;
      isabetler.add(KIsabet(md, _sirala(yerler), puan - t.length / 4000));
    }
    if (siralama == KSiralama.ilgi) {
      isabetler.sort((a, b) {
        final p = b.puan.compareTo(a.puan);
        if (p != 0) return p;
        final m = a.madde.mevzuat.compareTo(b.madde.mevzuat);
        return m != 0 ? m : a.madde.sira.compareTo(b.madde.sira);
      });
    }
    return KAramaSonucu(sorgu, isabetler, gecis, sayilar, sw.elapsed);
  }

  /// Bir metindeki eşleşmeler (okuyucudaki "metinde ara" için), metin sırasıyla.
  KAramaSonucu metindeAra(String sorgu, int mevzuatSira, {KAramaBicim bicim = KAramaBicim.tamIfade}) =>
      ara(sorgu, bicim: bicim, siralama: KSiralama.mevzuat, mevzuatSira: mevzuatSira);

  /// Testler için: veriyi doğrudan kurar (rootBundle olmadan).
  @visibleForTesting
  void testIcinKur(Uint8List gz, [Map<String, String> tazeler = const {}]) {
    _v = _kur(gz, tazeler);
    _yukleniyor = Future.value();
  }
}

/// (baş, uzunluk) çiftlerini başa göre sıralar, iç içe olanları birleştirir.
List<int> _sirala(List<int> y) {
  final ciftler = [for (var i = 0; i < y.length; i += 2) (y[i], y[i + 1])]..sort((a, b) => a.$1.compareTo(b.$1));
  final out = <int>[];
  for (final (b, u) in ciftler) {
    if (out.isNotEmpty && b < out[out.length - 2] + out[out.length - 1]) {
      final sonBas = out[out.length - 2];
      out[out.length - 1] = (b + u - sonBas) > out[out.length - 1] ? b + u - sonBas : out[out.length - 1];
      continue;
    }
    out
      ..add(b)
      ..add(u);
  }
  return out;
}
