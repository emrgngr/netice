/// Hap bilgi yarışması: kısa sorular, geri sayım, üç can, joker ve puan.
/// Günün yarışında aynı sınava çalışan herkese aynı sorular gelir; hesap ve
/// sunucu gerekmez, sorular günün tarihinden hesaplanır.
library;

import 'dart:math' as math;

import 'content.dart';
import 'flavor.dart';
import 'kolluk_rehber.dart';
import 'mevzuat.dart';
import 'models.dart';
import 'progress.dart';

/// Bitmiş bir yarış: puan ve soru soru doğru/yanlış dizisi.
class YarisSonuc {
  final int puan;
  final List<bool> cevaplar;

  /// Yarıştaki soru sayısı; canı bitenin cevap sayısı bundan azdır.
  final int toplam;
  const YarisSonuc(this.puan, this.cevaplar, this.toplam);

  int get dogru => cevaplar.where((v) => v).length;
  double get oran => toplam == 0 ? 0 : dogru / toplam;

  String yaz() => '$puan:$toplam:${cevaplar.map((v) => v ? 1 : 0).join()}';

  static YarisSonuc? oku(String s) {
    final p = s.split(':');
    if (p.length != 3) return null;
    final puan = int.tryParse(p[0]), toplam = int.tryParse(p[1]);
    if (puan == null || toplam == null) return null;
    return YarisSonuc(puan, [for (final c in p[2].split('')) c == '1'], toplam);
  }

  /// Paylaşım satırı: soruları belli etmeden kim kaç bildi.
  String get kareler => [
        for (final v in cevaplar) v ? '🟩' : '🟥',
        for (var i = cevaplar.length; i < toplam; i++) '⬜',
      ].join();
}

enum YarisTuru { serbest, gunluk, haftaSonu, yanlis, merdiven, oda }

/// Yarışın kuralları ve o anki durumu (ekrandan bağımsız).
class BilgiYarisi {
  static const canSayisi = 3, gunlukSoru = 10, gunlukSure = 20, ekSure = 10;

  final List<Question> sorular;

  /// Soru başına saniye; 0 ise süresiz.
  final int sure;

  /// Başlangıçtaki can. 0: can kuralı yok (kullanıcılarla yarışta herkes bütün soruları görür).
  final int canHakki;

  /// "Soruyu değiştir" jokerinin sorusu; yoksa bu joker çıkmaz.
  final Question? yedek;
  BilgiYarisi(List<Question> sorular, {this.sure = gunlukSure, this.canHakki = canSayisi, this.yedek}) : sorular = List.of(sorular);

  final List<bool> cevaplar = [];
  late int can = canHakki;
  int puan = 0, seri = 0, enSeri = 0, sonPuan = 0;
  bool yariJoker = true, sureJoker = true, ciftJoker = true, degistirJoker = true;

  /// Çift cevap jokeri bu soruda açık: ilk yanlış seçim yalnız o şıkkı eler.
  bool ciftAcik = false;

  /// Bu soruda jokerle elenen şıklar.
  final Set<int> elenen = {};

  int sira = 0;
  bool cevaplandi = false;
  int? secilen;

  Question get soru => sorular[sira];
  bool get sonSoru => sira == sorular.length - 1 || (canHakki > 0 && can == 0);
  YarisSonuc get sonuc => YarisSonuc(puan, List.of(cevaplar), sorular.length);

  /// Doğru cevap 100 puan; kalan her saniye 5 puan ekler, üst üste doğrular
  /// puanı en çok yarısı kadar artırır.
  static int hesapla(int kalan, int seri) => (100 + 5 * math.max(0, kalan)) * (10 + math.min(5, math.max(0, seri - 1))) ~/ 10;

  /// [sik] null ise süre doldu.
  bool cevapla(int? sik, int kalan) {
    assert(!cevaplandi);
    cevaplandi = true;
    secilen = sik;
    final d = sik == soru.answer;
    cevaplar.add(d);
    if (d) {
      seri++;
      enSeri = math.max(enSeri, seri);
      sonPuan = hesapla(kalan, seri);
      puan += sonPuan;
    } else {
      seri = 0;
      sonPuan = 0;
      if (canHakki > 0) can--;
    }
    ciftAcik = false;
    return d;
  }

  void sonraki() {
    assert(cevaplandi && !sonSoru);
    sira++;
    cevaplandi = false;
    secilen = null;
    elenen.clear();
  }

  bool get yariKullanilir => yariJoker && !cevaplandi && soru.options.length > 2;

  /// Doğru şık ve bir yanlış şık kalır.
  void yariYariya([math.Random? r]) {
    if (!yariKullanilir) return;
    yariJoker = false;
    final yanlis = [for (var i = 0; i < soru.options.length; i++) if (i != soru.answer) i]..shuffle(r);
    elenen.addAll(yanlis.skip(1));
  }

  bool get ciftKullanilir => ciftJoker && !cevaplandi && soru.options.length - elenen.length > 2;
  void ciftCevap() {
    if (!ciftKullanilir) return;
    ciftJoker = false;
    ciftAcik = true;
  }

  /// Çift cevapta ilk seçim yanlışsa şık elenir ve true döner; soru sürer.
  bool ciftDene(int sik) {
    if (!ciftAcik || sik == soru.answer) return false;
    ciftAcik = false;
    elenen.add(sik);
    return true;
  }

  bool get degistirKullanilir => degistirJoker && !cevaplandi && yedek != null;
  void degistir() {
    if (!degistirKullanilir) return;
    degistirJoker = false;
    sorular[sira] = yedek!;
    elenen.clear();
    ciftAcik = false;
  }

  /// Bu sorunun süresi (saniye).
  int get soruSuresi => sure;

  // --- Soru seçimi ---------------------------------------------------------

  /// Yarış, ekranda bir bakışta okunan kısa sorularla yapılır.
  static bool uygun(Question q) => _sigar(q, 170, 70) && q.explanation.length <= 320;

  static bool _sigar(Question q, int metin, int sik) =>
      q.text.length <= metin && q.options.length >= 3 && q.options.length <= 5 && q.options.every((o) => o.length <= sik) && q.explanation.isNotEmpty;

  /// Kısa sorusu az olan sınavda daha uzun sorular da girer; süre de uzar.
  static const _enAz = 50, uzunSure = 45;
  static bool haftaSonuMu(String gun) => gun.endsWith('h');
  static int gunlukSureOf(Iterable<Question> havuz) => havuz.every(uygun) ? gunlukSure : uzunSure;

  /// Günün yarışında rekorun ve soruların bağlı olduğu alan: Netice Kolluk'ta
  /// görev (bekçi bekçiyle yarışır), Netice Sınav'da çalışılan sınav.
  static String alan(Progress p) => AppFlavor.kolluk ? 'kolluk_${gorev(p).id}' : p.activeExam;

  static KollukRol gorev(Progress p) => gorevOf(p.kollukRol, p.activeExam);

  static List<Question> havuz(Progress p) => AppFlavor.kolluk ? _suz(gorev(p).tumKonular) : havuzOf(p.activeExam);

  static List<Question> havuzOf(String sinav) => _suz(AppFlavor.kolluk ? kollukMevzuatKonulari : Content.topicsOf(sinav));

  /// Bir dersin (Netice Kolluk'ta bir kanunun) yarışa uygun soruları.
  static List<Question> dersHavuzu(Subject s) => _suz(s.topics);

  /// Yarışta seçilebilen dersler. Netice Kolluk'ta her mevzuat konusu bir ders gibidir.
  static List<Subject> dersler(String sinav) => [
        for (final s in AppFlavor.kolluk
            ? [for (final t in kollukMevzuatKonulari) Subject(id: t.id, name: t.title, color: 0, topics: [t])]
            : Content.subjectsOf(sinav))
          if (dersHavuzu(s).length >= 5) s,
      ];

  /// Yanlış defterindeki sorulardan yarışa sığanlar.
  static List<Question> yanlislar(Progress p) => _bul(p.wrongBook.keys).where((q) => _sigar(q, 400, 160)).toList();
  static const yanlisEnAz = 3;

  static Iterable<Question> _bul(Iterable<String> kimlikler) {
    final ara = kimlikler.toSet();
    if (ara.isEmpty) return const [];
    final m = {
      for (final s in Content.subjects)
        for (final t in s.topics)
          for (final q in t.questions)
            if (ara.contains(q.id)) q.id: q
    };
    return validQuestions([for (final k in kimlikler) ?m[k]]);
  }

  /// Sunucudan gelen yarışın soruları; biri bu sürümde yoksa null (uygulama güncellenmeli).
  static List<Question>? sorulariBul(List<String> kimlikler) {
    final l = _bul(kimlikler).toList();
    return l.length == kimlikler.length ? l : null;
  }

  /// Soru bankasının özeti: yalnız aynı soruları taşıyan sürümler eşleşir.
  static String banka(Iterable<Question> havuz) {
    var h = 0;
    for (final q in havuz) {
      h = (h + _ozet(q.id)) & 0xffffffff;
    }
    return h.toRadixString(36);
  }

  // --- Hafta sonu yarışı ---------------------------------------------------

  static const haftaSonuSoru = 20;

  /// Cumartesi ve pazar tek yarıştır: "2026-12-26h" (cumartesinin tarihi). Hafta içi null.
  static String? haftaSonu(DateTime t) => t.weekday < DateTime.saturday ? null : '${dayKey(DateTime(t.year, t.month, t.day - (t.weekday - DateTime.saturday)))}h';

  static List<Question> _suz(Iterable<Topic> konular) {
    final gorulen = <String>{};
    final hepsi = [for (final q in validQuestions([for (final t in konular) ...t.questions])) if (gorulen.add(q.id)) q];
    final kisa = hepsi.where(uygun).toList();
    return kisa.length >= _enAz ? kisa : hepsi.where((q) => _sigar(q, 400, 160)).toList();
  }

  static int _ozet(String s) {
    var h = 0x811c9dc5;
    for (final c in s.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0xffffffff;
    }
    // Son karakterleri farklı kimlikler yan yana düşmesin.
    h ^= h >> 15;
    h = (h * 0x2c1b3c6d) & 0xffffffff;
    return h ^ (h >> 12);
  }

  /// Günün soruları. Soru, kendi kimliğinin o günkü özetine göre seçilir;
  /// bankaya yeni soru eklense de eski sürümdekiyle çoğu ortak kalır.
  static List<Question> gunun(Iterable<Question> havuz, String alan, String gun, {int adet = gunlukSoru}) {
    final l = [for (final q in havuz) (_ozet('$gun|$alan|${q.id}'), q)]
      ..sort((a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.id.compareTo(b.$2.id));
    return _kolaydanZora([for (final (_, q) in l.take(adet)) q]);
  }

  static List<Question> serbest(Iterable<Question> havuz, int adet, [math.Random? r]) => _kolaydanZora(([...havuz]..shuffle(r)).take(adet).toList());

  static List<Question> _kolaydanZora(List<Question> qs) {
    final sira = {for (final (i, q) in qs.indexed) q.id: i};
    return qs..sort((a, b) => a.level != b.level ? a.level.compareTo(b.level) : sira[a.id]!.compareTo(sira[b.id]!));
  }
}

/// Bilgi merdiveni: on beş basamak, giderek zorlaşan sorular. Yanlışta yarış
/// biter ve son baraj puanı kalır; istenirse puanla çekilinir.
class BilgiMerdiveni extends BilgiYarisi {
  BilgiMerdiveni(super.sorular, {super.sure, super.yedek}) : super(canHakki: 1);

  static const basamaklar = [100, 200, 300, 500, 1000, 2000, 4000, 7000, 10000, 15000, 25000, 40000, 60000, 80000, 100000];
  static const barajlar = {5, 10};

  /// [cevaplanan] basamak çıkıldıysa yanlışta kalacak puan.
  static int baraj(int cevaplanan) => [for (final b in barajlar) if (cevaplanan >= b) basamaklar[b - 1]].fold(0, math.max);

  bool cekildi = false;

  /// Yukarı çıktıkça soru zorlaşır, düşünme süresi uzar.
  @override
  int get soruSuresi => sure + 10 * (sira ~/ 5);

  @override
  bool get sonSoru => super.sonSoru || cekildi;

  @override
  bool cevapla(int? sik, int kalan) {
    final once = puan;
    final d = super.cevapla(sik, kalan);
    puan = d ? basamaklar[sira] : baraj(sira);
    sonPuan = d ? puan - once : 0;
    return d;
  }

  /// Çıkılan basamak sayısı.
  int get cikilan => cevaplar.where((v) => v).length;

  /// On beş soru ve bir yedek: beşer beşer kolay, orta, zor. Bir düzey eksikse yakınından tamamlanır.
  static (List<Question>, Question?) sec(Iterable<Question> havuz, [math.Random? r]) {
    final l = [...havuz]..shuffle(r);
    final secilen = <Question>[];
    for (final duzey in [1, 2, 3]) {
      secilen.addAll(l.where((q) => q.level == duzey && !secilen.contains(q)).take(5).toList());
    }
    secilen.addAll(l.where((q) => !secilen.contains(q)).take(basamaklar.length - secilen.length).toList());
    final sirali = BilgiYarisi._kolaydanZora(secilen);
    return (sirali, l.where((q) => !secilen.contains(q)).firstOrNull);
  }
}
