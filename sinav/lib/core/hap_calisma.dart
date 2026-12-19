import 'dart:math' as math;

import '../l10n/l10n.dart';
import 'content.dart';
import 'flavor.dart';
import 'kolluk_rehber.dart';
import 'kolluk_sozluk.dart';
import 'models.dart';
import 'progress.dart';

/// Hap kart çalışması: aralıklı tekrar (Leitner kutuları) + her gün değişen
/// yeni kartlar + bitmeyen "Keşfet" akışı.
///
/// Havuz sınavın bütün konularından kurulur: hap bilgiler, "Sınavda çıkar"
/// bilgi kartları, soru kartları (soru → doğru cevap ve açıklama) ve Netice
/// Kolluk'ta kolluk sözlüğü terimleri. Daha önce hiç gösterilmemiş kartlar her
/// gün o güne özgü bir sırayla gelir; böylece her gün farklı bilgiler çıkar.

/// Kart türü.
enum KartTur {
  hap('hap'),
  bilgi('bilgi'),
  soru('soru'),
  terim('terim');

  final String id;
  const KartTur(this.id);

  static KartTur of(String id) => values.firstWhere((t) => t.id == id, orElse: () => hap);

  String get ad => switch (this) {
        hap => tr('Hap bilgi'),
        bilgi => tr('Sınavda çıkar'),
        soru => tr('Soru kartı'),
        terim => tr('Terim kartı'),
      };
}

/// Çalışılan tek kart.
class CalismaKarti {
  final String id;
  final KartTur tur;
  final String on;
  final String arka;
  final bool sik; // sınavda sık çıkar
  final bool madde; // resmî metinden madde kartı
  final String? konuId;
  final String? konu; // konu başlığı (kartın üstünde)

  const CalismaKarti(this.id, this.tur, this.on, this.arka, {this.sik = false, this.madde = false, this.konuId, this.konu});

  /// Bilgi kartlarının arka yüzü yok: tek yüzlü okunur.
  bool get tekYuz => arka.isEmpty;

  /// HapScreen ve PDF ile uyum.
  Hap get hap => Hap(id, on, arka, hot: sik);
}

/// Bir kartın çalışma sonucu.
enum Sonuc { tekrar, biliyorum, kolay }

/// Kutu aralıkları (gün): 1. kutu yarın, 6. kutu 3 ay sonra.
const kutuAraligi = <int>[0, 1, 3, 7, 16, 35, 90];
const enBuyukKutu = 6;

int gunNo(DateTime d) => DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000;
int get bugunNo => gunNo(DateTime.now());

/// Kalıcı çalışma durumu (Progress içinde 'hapCalisma' anahtarıyla saklanır).
class HapCalisma {
  /// Kart → kutu (1–6). Kutuda olmayan kart hiç çalışılmamış (yeni) kabul edilir.
  final Map<String, int> kutu = {};

  /// Kart → sıradaki tekrar günü (gunNo).
  final Map<String, int> vade = {};

  /// Ayarlar.
  int yeniGunluk = 20;
  Set<String> turler = {'hap', 'bilgi', if (AppFlavor.kolluk) 'terim'};
  bool yalnizSik = false;
  bool onceCevap = false; // kart açık gelir (okuma modu)
  bool sesli = false; // kart ekrana gelince sesli okunur
  String kapsam = AppFlavor.kolluk ? 'gorev' : 'aktif'; // aktif | tum | gorev (kolluk)
  String sira = 'karisik'; // karisik | konu | sik
  final Set<String> dersler = {}; // boş: tüm dersler

  /// Bugün eklenen yeni kart sayısı (gün değişince sıfırlanır).
  int yeniGun = 0;
  int yeniSayi = 0;

  /// Kart çalışılan günler (gunNo) ve gün başına kart sayısı (son 120 gün).
  final Map<int, int> gunluk = {};

  int get bugunYeni => yeniGun == bugunNo ? yeniSayi : 0;
  int get bugunCalisilan => gunluk[bugunNo] ?? 0;

  /// Kart çalışma serisi (bugün ya da dün çalışıldıysa sürer).
  int get seri {
    var g = bugunNo;
    if (!gunluk.containsKey(g)) g--;
    var n = 0;
    while (gunluk.containsKey(g)) {
      n++;
      g--;
    }
    return n;
  }

  /// Bir kart çalışıldı. [tekrarlandi]: bu oturumda daha önce "Tekrar et" denmişti.
  void isle(String id, Sonuc s, {bool tekrarlandi = false}) {
    final b = bugunNo;
    final yeni = !kutu.containsKey(id);
    if (yeni) {
      if (yeniGun != b) {
        yeniGun = b;
        yeniSayi = 0;
      }
      yeniSayi++;
    }
    final eski = kutu[id] ?? 0;
    final int k;
    switch (s) {
      case Sonuc.tekrar:
        k = 1;
      case Sonuc.biliyorum:
        k = tekrarlandi ? 1 : math.min(enBuyukKutu, math.max(eski, 1) + 1);
      case Sonuc.kolay:
        k = math.min(enBuyukKutu, math.max(eski, 1) + 2);
    }
    kutu[id] = k;
    vade[id] = b + kutuAraligi[k];
    gunluk.update(b, (v) => v + 1, ifAbsent: () => 1);
    if (gunluk.length > 120) {
      final eskiler = gunluk.keys.toList()..sort();
      for (final g in eskiler.take(gunluk.length - 120)) {
        gunluk.remove(g);
      }
    }
  }

  /// Kartı sıfırla (yeniden "yeni" olur).
  void sifirla(String id) {
    kutu.remove(id);
    vade.remove(id);
  }

  Map<String, Object?> toJson() => {
        'k': kutu,
        'v': vade,
        'yg': yeniGunluk,
        'tur': turler.toList(),
        'sik': yalnizSik,
        'once': onceCevap,
        'ses': sesli,
        'kap': kapsam,
        'sira': sira,
        'ders': dersler.toList(),
        'yd': yeniGun,
        'ys': yeniSayi,
        'gun': {for (final e in gunluk.entries) '${e.key}': e.value},
      };

  void fromJson(Map? m) {
    if (m == null) return;
    int i(Object? v, int d) => (v as num?)?.toInt() ?? d;
    kutu
      ..clear()
      ..addAll({for (final e in ((m['k'] as Map?) ?? const {}).entries) '${e.key}': i(e.value, 1).clamp(1, enBuyukKutu)});
    vade
      ..clear()
      ..addAll({for (final e in ((m['v'] as Map?) ?? const {}).entries) '${e.key}': i(e.value, 0)});
    yeniGunluk = i(m['yg'], 20).clamp(5, 200);
    final t = [for (final x in (m['tur'] as List?) ?? const []) '$x'];
    if (t.isNotEmpty) turler = t.toSet();
    yalnizSik = m['sik'] == true;
    onceCevap = m['once'] == true;
    sesli = m['ses'] == true;
    kapsam = '${m['kap'] ?? kapsam}';
    sira = '${m['sira'] ?? sira}';
    dersler
      ..clear()
      ..addAll([for (final x in (m['ders'] as List?) ?? const []) '$x']);
    yeniGun = i(m['yd'], 0);
    yeniSayi = i(m['ys'], 0);
    gunluk
      ..clear()
      ..addAll({for (final e in ((m['gun'] as Map?) ?? const {}).entries) if (int.tryParse('${e.key}') != null) int.parse('${e.key}'): i(e.value, 0)});
  }
}

/// Havuz ve günlük deste.
class HapDeste {
  HapDeste._();

  static String _harf(int i) => String.fromCharCode(65 + i);

  /// Bir konunun kartları (türlere göre).
  static Iterable<CalismaKarti> konuKartlari(Topic t, Set<String> turler) sync* {
    if (turler.contains('hap')) {
      for (final h in t.haps) {
        yield CalismaKarti(h.id, KartTur.hap, h.front, h.back, sik: h.hot, madde: h.madde, konuId: t.id, konu: t.title);
      }
    }
    if (turler.contains('bilgi')) {
      for (var i = 0; i < t.mustKnow.length; i++) {
        yield CalismaKarti('mk:${t.id}:$i', KartTur.bilgi, t.mustKnow[i], '', sik: true, konuId: t.id, konu: t.title);
      }
    }
    if (turler.contains('soru')) {
      for (final q in t.questions) {
        if (q.answer < 0 || q.answer >= q.options.length) continue;
        final secenek = [for (var i = 0; i < q.options.length; i++) '${_harf(i)}) ${q.options[i]}'].join('\n');
        final arka = '${tr('Doğru cevap')}: ${_harf(q.answer)}) ${q.options[q.answer]}${q.explanation.isEmpty ? '' : '\n\n${q.explanation}'}';
        yield CalismaKarti('q:${q.id}', KartTur.soru, '${q.text}\n\n$secenek', arka, sik: q.level >= 2, konuId: t.id, konu: t.title);
      }
    }
  }

  /// Ayarlara göre konular.
  static List<Topic> konular(Progress p) {
    final a = p.hapCalisma;
    final List<Topic> list;
    if (AppFlavor.kolluk && a.kapsam == 'gorev') {
      final rol = kollukRol(p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol);
      list = [...rol.tumKonular, ...Content.topicsOf(p.activeExam)];
    } else if (a.kapsam == 'tum') {
      final ids = p.exams.isEmpty ? [p.activeExam] : p.exams;
      list = [for (final e in ids) ...Content.topicsOf(e)];
    } else {
      list = Content.topicsOf(p.activeExam);
    }
    final seen = <String>{};
    return [
      for (final t in list)
        if (seen.add(t.id) && (a.dersler.isEmpty || a.dersler.contains(Content.subjectOfTopic(t.id)?.id))) t,
    ];
  }

  static String? _anahtar;
  static List<CalismaKarti> _onbellek = const [];

  /// Havuz; yalnız sınav ya da ayarlar değişince yeniden kurulur.
  static List<CalismaKarti> havuz(Progress p) {
    final a = p.hapCalisma;
    final k = [
      p.activeExam,
      p.exams.join(','),
      p.kollukRol,
      a.kapsam,
      (a.turler.toList()..sort()).join(','),
      a.yalnizSik,
      (a.dersler.toList()..sort()).join(','),
      p.language,
    ].join('|');
    if (k != _anahtar) {
      _onbellek = List.unmodifiable(_kur(p));
      _anahtar = k;
    }
    return _onbellek;
  }

  /// Ayarlara göre bütün kart havuzu.
  static List<CalismaKarti> _kur(Progress p) {
    final a = p.hapCalisma;
    final seen = <String>{};
    final out = <CalismaKarti>[
      for (final t in konular(p))
        for (final k in konuKartlari(t, a.turler))
          if (seen.add(k.id)) k,
      if (AppFlavor.kolluk && a.turler.contains('terim') && a.dersler.isEmpty)
        for (final h in kollukSozlukHaplari())
          if (seen.add(h.id)) CalismaKarti(h.id, KartTur.terim, h.front, h.back, konu: tr('Kolluk sözlüğü')),
    ];
    return a.yalnizSik ? out.where((k) => k.sik).toList() : out;
  }

  /// Güne (ve sınava) özgü karıştırma tohumu: her gün başka bir sıra.
  static int tohum(Progress p, [int? gun]) {
    var h = (gun ?? bugunNo) * 7919;
    for (final c in p.activeExam.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return h;
  }

  /// Hiç çalışılmamış kartlar, bugüne özgü sırayla.
  static List<CalismaKarti> yeniler(Progress p, List<CalismaKarti> havuz, {int? gun}) {
    final a = p.hapCalisma;
    final yeni = [for (final k in havuz) if (!a.kutu.containsKey(k.id)) k];
    if (a.sira == 'konu') return yeni;
    yeni.shuffle(math.Random(tohum(p, gun)));
    if (a.sira == 'sik') {
      // Önce sınavda sık çıkanlar (yine güne göre karışık).
      return [...yeni.where((k) => k.sik), ...yeni.where((k) => !k.sik)];
    }
    return yeni;
  }

  /// Vadesi gelmiş kartlar (en eski vade, en küçük kutu önce).
  static List<CalismaKarti> vadesiGelenler(Progress p, List<CalismaKarti> havuz, {int? gun}) {
    final a = p.hapCalisma;
    final g = gun ?? bugunNo;
    final list = [for (final k in havuz) if (a.kutu.containsKey(k.id) && (a.vade[k.id] ?? 0) <= g) k]
      ..sort((x, y) {
        final v = (a.vade[x.id] ?? 0).compareTo(a.vade[y.id] ?? 0);
        return v != 0 ? v : (a.kutu[x.id] ?? 1).compareTo(a.kutu[y.id] ?? 1);
      });
    return list;
  }

  /// Bugünün destesi: vadesi gelenler + günlük yeni kart hakkı kadar yeni kart
  /// (yeniler aralara serpiştirilir). [ekstra]: günlük hakkın üstüne yeni kart.
  static List<CalismaKarti> bugun(Progress p, {int ekstra = 0}) {
    final a = p.hapCalisma;
    final h = havuz(p);
    final eski = vadesiGelenler(p, h);
    final hak = math.max(0, a.yeniGunluk - a.bugunYeni) + ekstra;
    final yeni = yeniler(p, h).take(hak).toList();
    if (eski.isEmpty) return yeni;
    if (yeni.isEmpty) return eski;
    // Her 3 tekrar kartından sonra 1 yeni kart.
    final out = <CalismaKarti>[];
    var y = 0;
    for (var i = 0; i < eski.length; i++) {
      out.add(eski[i]);
      if (i % 3 == 2 && y < yeni.length) out.add(yeni[y++]);
    }
    out.addAll(yeni.skip(y));
    return out;
  }

  /// Keşfet: bitmeyen akış için [adet] kart; önce hiç görülmemişler.
  static List<CalismaKarti> kesfet(Progress p, int adet, {math.Random? r}) {
    final h = havuz(p);
    if (h.isEmpty) return const [];
    final rnd = r ?? math.Random();
    final a = p.hapCalisma;
    final yeni = [for (final k in h) if (!a.kutu.containsKey(k.id)) k];
    final kaynak = yeni.length >= adet ? yeni : h;
    return [for (var i = 0; i < adet; i++) kaynak[rnd.nextInt(kaynak.length)]];
  }

  /// "Bilmediklerim": 1. kutudaki kartlar.
  static List<CalismaKarti> bilmediklerim(Progress p) {
    final a = p.hapCalisma;
    return [for (final k in havuz(p)) if (a.kutu[k.id] == 1) k];
  }

  /// Önümüzdeki [gun] günün tekrar yükü (bugün dahil, gecikmişler bugüne).
  static List<int> tahmin(Progress p, List<CalismaKarti> havuz, {int gun = 7}) {
    final a = p.hapCalisma;
    final b = bugunNo;
    final out = List<int>.filled(gun, 0);
    for (final k in havuz) {
      final v = a.vade[k.id];
      if (v == null || !a.kutu.containsKey(k.id)) continue;
      final i = math.max(0, v - b);
      if (i < gun) out[i]++;
    }
    return out;
  }

  /// Kutulara göre dağılım (0: yeni, 1–6).
  static List<int> dagilim(Progress p, List<CalismaKarti> havuz) {
    final a = p.hapCalisma;
    final out = List<int>.filled(enBuyukKutu + 1, 0);
    for (final k in havuz) {
      out[a.kutu[k.id] ?? 0]++;
    }
    return out;
  }

  /// Ana ekran widget'ı için bugünün kartları (vadesi gelenler + yeniler).
  static List<CalismaKarti> widgetKartlari(Progress p, {int adet = 48}) {
    final h = havuz(p).where((k) => !k.tekYuz || k.on.length < 260).toList();
    if (h.isEmpty) return const [];
    return [...vadesiGelenler(p, h).take(adet ~/ 3), ...yeniler(p, h)].take(adet).toList();
  }
}
