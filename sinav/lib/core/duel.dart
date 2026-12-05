import 'dart:math' as math;

import 'content.dart';
import 'mevzuat.dart';
import 'models.dart';

/// 10 soruluk düello. Sunucu gerekmez: aynı kodu giren iki kişi aynı soruları
/// aynı sırayla çözer; kod meydan okuyanın sonucunu da taşır.
///
/// Kod biçimi: XXXX-XXXX-XX (büyük harf + rakam). İçinde sınav, tohum,
/// doğru sayısı, süre ve bir denetim karakteri vardır.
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

  String get code {
    final ex = Content.exams.indexWhere((e) => e.id == examId);
    // 5 bit sınav, 20 bit tohum, 4 bit doğru (+1), 11 bit süre (sn, en çok 2047)
    var v = BigInt.from(ex & 31);
    v = (v << 20) | BigInt.from(seed & 0xFFFFF);
    v = (v << 4) | BigInt.from((correct + 1) & 15);
    v = (v << 11) | BigInt.from(math.min(seconds, 2047));
    final chars = <String>[];
    for (var i = 0; i < 8; i++) {
      chars.add(_alphabet[(v & BigInt.from(31)).toInt()]);
      v = v >> 5;
    }
    final body = chars.reversed.join();
    final sum = body.codeUnits.fold<int>(0, (a, c) => (a * 31 + c) % 1024);
    final check = _alphabet[sum ~/ 32] + _alphabet[sum % 32];
    return '${body.substring(0, 4)}-${body.substring(4)}-$check';
  }

  String get link => 'https://www.neticeoptik.com/duello?k=$code';

  /// Koddan düello; geçersizse null. Bağlantının tamamı da yapıştırılabilir.
  static Duel? parse(String input) {
    var s = input.trim().toUpperCase();
    final k = RegExp(r'K=([0-9A-Z-]+)').firstMatch(s);
    if (k != null) s = k.group(1)!;
    s = s.replaceAll(RegExp(r'[^0-9A-Z]'), '');
    if (s.length != 10) return null;
    final body = s.substring(0, 8);
    final sum = body.codeUnits.fold<int>(0, (a, c) => (a * 31 + c) % 1024);
    if (s.substring(8) != _alphabet[sum ~/ 32] + _alphabet[sum % 32]) return null;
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
    final ex = (v & BigInt.from(31)).toInt();
    if (ex >= Content.exams.length || !Content.exams[ex].hasContent) return null;
    return Duel(examId: Content.exams[ex].id, seed: seed, correct: c, seconds: secs);
  }
}
