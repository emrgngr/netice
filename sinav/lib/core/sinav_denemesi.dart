import 'dart:math' as math;

import 'content.dart';
import 'mevzuat.dart' show validQuestions;
import 'models.dart';
import 'sinav_mevzuat.dart';

/// Gerçek sınavın bölümleri, soru sayısı ve süresiyle kurulmuş hazır deneme
/// takımı ("Geçmiş sınav düzeninde denemeler"). Soruların tamamı uygulamanın
/// kendi bankasındandır; çıkmış soru kopyalanmaz.
class DenemeTakimi {
  final String examId;
  final DagilimTablosu tablo;

  /// Bölüm adı ve soru sayısı.
  final List<(DagilimSatiri, int)> bolumler;
  final int dakika;

  /// Süre resmî belgede yazmıyorsa soru başına süreden hesaplanır.
  final bool sureTahmini;

  /// Takımdaki deneme sayısı; soru bankası yettiği kadar, en çok 10.
  final int adet;

  const DenemeTakimi._(this.examId, this.tablo, this.bolumler, this.dakika, this.sureTahmini, this.adet);

  /// Sonuç geçmişinde bu denemeyi tanıtan ad.
  String anahtar(int no) => '$examId|${tablo.baslik}|$no';

  int get soru => bolumler.fold(0, (a, b) => a + b.$2);
  bool get resmi => tablo.tur != DagilimTuru.yaklasik;

  static const enCok = 10, enAz = 3;

  /// Kendi yazılı sınavı olmayan ama merkezî sınav puanıyla alım yapılan
  /// sınavlar: aday o sınavın düzenindeki denemeyi çözer.
  static const _onSinav = {
    'guv_jsga': 'yks_tyt',
    'guv_jandarma_astsubay': 'kpss_onlisans',
  };

  static String _kaynakSinav(String examId) => _onSinav[examId] ?? examId;

  /// Sınavın deneme takımları. Dağılımı bilinmeyen sınavda liste boştur:
  /// tahminle deneme kurulmaz.
  static List<DenemeTakimi> of(String examId) {
    final m = sinavMevzuati(_kaynakSinav(examId));
    if (m == null) return const [];
    final exam = Content.exam(_kaynakSinav(examId));
    return [
      for (final t in m.tablolar) ?_kur(examId, exam, t),
    ];
  }

  static DenemeTakimi? _kur(String examId, Exam exam, DagilimTablosu t) {
    if (t.birim != Birim.soru && t.birim != Birim.yuzde) return null;
    if (t.satirlar.isEmpty || t.satirlar.any((s) => s.sayi == null || _konular(s).isEmpty)) return null;
    // Bankada bölümlere ayrılmamış ders (ör. YDS Almanca): bölüm adı yanıltır.
    final imzalar = {for (final s in t.satirlar) _konular(s).map((k) => k.id).join(',')};
    if (imzalar.length != t.satirlar.length) return null;
    final pay = t.satirlar.fold<num>(0, (a, s) => a + s.sayi!);
    final toplam = t.soru ?? (t.birim == Birim.yuzde ? 100 : pay.round());
    // Bölüm sayıları soru toplamını tutmuyorsa tablo eksiktir.
    if (t.birim == Birim.soru && pay != toplam) return null;
    final sayilar = _paylastir([for (final s in t.satirlar) s.sayi! / pay * toplam], toplam);
    var adet = enCok;
    for (final (i, s) in t.satirlar.indexed) {
      final havuz = _havuz(s).length;
      if (havuz < sayilar[i]) return null;
      if (sayilar[i] > 0) adet = math.min(adet, havuz ~/ sayilar[i]);
    }
    return DenemeTakimi._(examId, t, [for (final (i, s) in t.satirlar.indexed) (s, sayilar[i])],
        t.dakika ?? math.max(5, (toplam * exam.minutes / math.max(1, exam.questionCount)).round()), t.dakika == null, math.max(enAz, adet));
  }

  /// En büyük kalan yöntemi: yuvarlanan sayıların toplamı tam [toplam] olur.
  static List<int> _paylastir(List<double> p, int toplam) {
    final out = [for (final x in p) x.floor()];
    final sira = [for (var i = 0; i < p.length; i++) i]..sort((a, b) => (p[b] - out[b]).compareTo(p[a] - out[a]));
    for (var k = 0; k < toplam - out.fold<int>(0, (a, b) => a + b); ) {
      out[sira[k % sira.length]]++;
    }
    return out;
  }

  static List<Topic> _konular(DagilimSatiri s) {
    final gorulen = <String>{};
    return [
      for (final d in s.dersler)
        for (final k in Content.subjects)
          if (k.id == d)
            for (final t in k.topics)
              if (gorulen.add(t.id)) t,
      for (final id in s.konular)
        if (Content.topic(id) case final t?)
          if (gorulen.add(id)) t,
    ];
  }

  static Set<String> _havuz(DagilimSatiri s) => {for (final t in _konular(s)) for (final q in validQuestions(t.questions)) q.id};

  /// [no]. denemenin soruları (1'den başlar), bölüm sırasıyla. Aynı numara her
  /// telefonda aynı denemedir; havuz yettikçe denemeler arasında soru tekrarı olmaz.
  List<Question> sorular(int no) {
    final kullanilan = <String>{};
    return [
      for (final (i, (s, n)) in bolumler.indexed) ..._bolum(s, n, no, i, kullanilan),
    ];
  }

  List<Question> _bolum(DagilimSatiri s, int n, int no, int bolum, Set<String> kullanilan) {
    final r = math.Random(_tohum('$examId|${tablo.baslik}|$bolum'));
    // Konular dönüşümlü gelir; her konuda orta ve zor sorular önce, kolaylar aralarında.
    final siralar = [
      for (final (i, t) in _konular(s).indexed)
        if (validQuestions(t.questions).isNotEmpty) _zorlukKaristir([...validQuestions(t.questions)]..shuffle(r), i),
    ]..shuffle(r);
    final sira = <Question>[];
    final gorulen = <String>{};
    for (var k = 0; siralar.any((l) => k < l.length); k++) {
      for (final l in siralar) {
        if (k < l.length && gorulen.add(l[k].id)) sira.add(l[k]);
      }
      // Bütün denemelere yetecek kadarı yeter; büyük bankada gereksiz iş yapma.
      if (sira.length >= n * (enCok + bolumler.length)) break;
    }
    final out = <Question>[];
    for (var k = (no - 1) * n, adim = 0; out.length < n && adim < sira.length; k++, adim++) {
      final q = sira[k % sira.length];
      if (kullanilan.add(q.id)) out.add(q);
    }
    return out;
  }

  /// Beş soruda bir kolay, iki orta, iki zor; biri biterse kalanlar sırayla gelir.
  /// [kayma]: az sorulu bölümde de zorluklar karışsın diye her konu desenin başka yerinden başlar.
  static List<Question> _zorlukKaristir(List<Question> l, int kayma) {
    final d = {for (final z in [1, 2, 3]) z: [for (final q in l) if (q.level.clamp(1, 3) == z) q]};
    final out = <Question>[];
    const desen = [2, 3, 1, 2, 3];
    for (var k = 0; out.length < l.length; k++) {
      final z = desen[(k + kayma) % desen.length];
      final kaynak = d[z]!.isNotEmpty ? d[z]! : d.values.firstWhere((x) => x.isNotEmpty);
      out.add(kaynak.removeLast());
    }
    return out;
  }

  /// Her cihazda aynı sayı (String.hashCode sürüme göre değişebilir).
  static int _tohum(String s) {
    var h = 0x811c9dc5;
    for (final c in s.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0x7fffffff;
    }
    return h;
  }
}
