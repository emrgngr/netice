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

/// Yarışın kuralları ve o anki durumu (ekrandan bağımsız).
class BilgiYarisi {
  static const canSayisi = 3, gunlukSoru = 10, gunlukSure = 20, ekSure = 10;

  final List<Question> sorular;

  /// Soru başına saniye; 0 ise süresiz.
  final int sure;
  BilgiYarisi(this.sorular, {this.sure = gunlukSure});

  final List<bool> cevaplar = [];
  int puan = 0, can = canSayisi, seri = 0, enSeri = 0, sonPuan = 0;
  bool yariJoker = true, sureJoker = true;

  /// Bu soruda yarı yarıya jokeriyle elenen şıklar.
  final Set<int> elenen = {};

  int sira = 0;
  bool cevaplandi = false;
  int? secilen;

  Question get soru => sorular[sira];
  bool get sonSoru => sira == sorular.length - 1 || can == 0;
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
      can--;
    }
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

  // --- Soru seçimi ---------------------------------------------------------

  /// Yarış, ekranda bir bakışta okunan kısa sorularla yapılır.
  static bool uygun(Question q) => _sigar(q, 170, 70) && q.explanation.length <= 320;

  static bool _sigar(Question q, int metin, int sik) =>
      q.text.length <= metin && q.options.length >= 3 && q.options.length <= 5 && q.options.every((o) => o.length <= sik) && q.explanation.isNotEmpty;

  /// Kısa sorusu az olan sınavda daha uzun sorular da girer; süre de uzar.
  static const _enAz = 50, uzunSure = 45;
  static int gunlukSureOf(Iterable<Question> havuz) => havuz.every(uygun) ? gunlukSure : uzunSure;

  /// Günün yarışında rekorun ve soruların bağlı olduğu alan: Netice Kolluk'ta
  /// herkes için ortak, Netice Sınav'da çalışılan sınav.
  static String alan(Progress p) => AppFlavor.kolluk ? 'kolluk' : p.activeExam;

  static List<Question> havuz(Progress p) {
    final konular = AppFlavor.kolluk ? kollukMevzuatKonulari : Content.topicsOf(p.activeExam);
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
