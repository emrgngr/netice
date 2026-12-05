import 'dart:math' as math;

import 'content.dart';
import 'mevzuat.dart';
import 'models.dart';

/// 10 soruluk düello. Sunucu gerekmez: aynı kodu giren iki kişi aynı soruları
/// aynı sırayla çözer; kod meydan okuyanın sonucunu da taşır.
///
/// Kod biçimi: XXXX-XXXX-XX (v1) ya da XXXXX-XXXXX-XX (v2), büyük harf + rakam.
/// İçinde sınav, tohum, doğru sayısı, süre ve iki denetim karakteri vardır.
class Duel {
  final String examId;
  final int seed;
  final int correct; // meydan okuyanın doğru sayısı (henüz oynamadıysa -1)
  final int seconds;

  const Duel({required this.examId, required this.seed, this.correct = -1, this.seconds = 0});

  static const size = 10;
  static const _alphabet = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ'; // karışan harfler yok

  factory Duel.create(String examId) => Duel(examId: examId, seed: math.Random().nextInt(1 << 20));

  Duel withResult(int c, int s) => Duel(examId: examId, seed: seed, correct: c, seconds: s);

  /// Düellonun soruları: sınavın sorularından tohuma göre karıştırılıp seçilir.
  List<Question> questions() {
    final all = validQuestions(Content.questionsOf(examId))..sort((a, b) => a.id.compareTo(b.id));
    all.shuffle(math.Random(seed));
    return all.take(size).toList();
  }

  /// Paylaşılacak kod. İlk 32 sınav eski (v1) biçimde, bit bit eskisiyle aynı
  /// üretilir; böylece eski uygulama sürümleri de bu kodları okuyabilir. Daha
  /// sonraki sınavlar 12 bitlik sınav alanı olan v2 biçimini kullanır.
  String get code {
    final ex = Content.exams.indexWhere((e) => e.id == examId);
    return ex >= 0 && ex < 32 ? encodeV1(ex) : encodeV2(ex < 0 ? 0 : ex);
  }

  /// v1: XXXX-XXXX-XX. 5 bit sınav, 20 bit tohum, 4 bit doğru (+1),
  /// 11 bit süre (sn, en çok 2047) = 40 bit = 8 karakter + 2 denetim.
  String encodeV1(int exam) {
    final v = (BigInt.from(exam & 31) << 35) | _tail();
    final body = _toChars(v, 8);
    return '${body.substring(0, 4)}-${body.substring(4)}-${_check(body)}';
  }

  /// v2: XXXXX-XXXXX-XX. 3 bit sürüm (=1), 12 bit sınav (4096 sınava kadar),
  /// 20 bit tohum, 4 bit doğru (+1), 11 bit süre = 50 bit = 10 karakter + 2 denetim.
  /// Uzunluk (10 / 12 karakter) iki biçimi birbirinden ayırır.
  String encodeV2(int exam) {
    var v = BigInt.from(1) << 12 | BigInt.from(exam & 0xFFF);
    v = (v << 35) | _tail();
    final body = _toChars(v, 10);
    return '${body.substring(0, 5)}-${body.substring(5)}-${_check(body)}';
  }

  /// Tohum, doğru sayısı ve süre: iki biçimde de son 35 bit.
  BigInt _tail() {
    var v = BigInt.from(seed & 0xFFFFF);
    v = (v << 4) | BigInt.from((correct + 1) & 15);
    return (v << 11) | BigInt.from(math.max(0, math.min(seconds, 2047)));
  }

  static String _toChars(BigInt v, int n) {
    final chars = <String>[];
    for (var i = 0; i < n; i++) {
      chars.add(_alphabet[(v & BigInt.from(31)).toInt()]);
      v = v >> 5;
    }
    return chars.reversed.join();
  }

  static String _check(String body) {
    final sum = body.codeUnits.fold<int>(0, (a, c) => (a * 31 + c) % 1024);
    return _alphabet[sum ~/ 32] + _alphabet[sum % 32];
  }

  String get link => 'https://www.neticeoptik.com/duello?k=$code';

  /// Koddan düello; geçersizse null. Bağlantının tamamı da yapıştırılabilir.
  /// Hem v1 (10 karakter) hem v2 (12 karakter) kodlarını okur.
  static Duel? parse(String input) {
    var s = input.trim().toUpperCase();
    final k = RegExp(r'K=([0-9A-Z-]+)').firstMatch(s);
    if (k != null) s = k.group(1)!;
    s = s.replaceAll(RegExp(r'[^0-9A-Z]'), '');
    if (s.length != 10 && s.length != 12) return null;
    final body = s.substring(0, s.length - 2);
    if (s.substring(s.length - 2) != _check(body)) return null;
    var v = BigInt.zero;
    for (final ch in body.split('')) {
      final i = _alphabet.indexOf(ch);
      if (i < 0) return null;
      v = (v << 5) | BigInt.from(i);
    }
    final secs = (v & BigInt.from(2047)).toInt();
    v = v >> 11;
    final c = (v & BigInt.from(15)).toInt() - 1;
    v = v >> 4;
    final seed = (v & BigInt.from(0xFFFFF)).toInt();
    v = v >> 20;
    final int ex;
    if (body.length == 8) {
      ex = (v & BigInt.from(31)).toInt();
    } else {
      ex = (v & BigInt.from(0xFFF)).toInt();
      if ((v >> 12).toInt() != 1) return null; // bilinmeyen sürüm
    }
    if (ex >= Content.exams.length || !Content.exams[ex].hasContent) return null;
    return Duel(examId: Content.exams[ex].id, seed: seed, correct: c, seconds: secs);
  }
}
