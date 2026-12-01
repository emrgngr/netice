import 'dart:convert';
import 'dart:io' show ZLibCodec;
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cryptography/dart.dart';
import 'package:cryptography/cryptography.dart';

/// Sonuçlarım: öğrencinin sonucu, sunucuya hiç gitmeden karekodun içinde.
///
/// Sonuç (küçük bir JSON) sıkıştırılır ve öğrencinin bildiği bir anahtarla
/// (kişisel şifre, okul numarası, veli telefonunun son 4 hanesi…) AES-GCM ile
/// şifrelenir. Ortaya çıkan veri bağlantının `#` kısmına yazılır:
///
///     https://neticeoptik.com/sonuc#<base64url>
///
/// Tarayıcılar `#` sonrasını sunucuya göndermez; neticeoptik.com/sonuc sayfası
/// ve uygulamadaki Sonuçlarım ekranı veriyi cihazda çözer. Netice'nin bir
/// sunucusu, hesabı ya da veritabanı yoktur.
///
/// İkili biçim (sürüm 1):
///
///     0      sürüm (1)
///     1      anahtar türü (ResultKeyType.code: 'p', 'n', 't', 'k', 's')
///     2..3   son gün: 2020-01-01'den bu yana gün (0 = süresiz), büyük uçlu
///     4..5   PBKDF2 tekrar sayısı / 1000, büyük uçlu
///     6..21  tuz (16 bayt)
///     22..33 AES-GCM iv (12 bayt)
///     34..   şifreli veri + 16 baytlık doğrulama etiketi
///
/// İlk 6 bayt AES-GCM ek verisidir (AAD): son gün ya da anahtar türü
/// değiştirilirse şifre çözülmez. Aynı biçimi web-sitesi/sonuc.js çözer.
class ResultLink {
  static const base = 'https://neticeoptik.com/sonuc';
  static const version = 1;

  /// Varsayılan tekrar sayısı. Kısa anahtarlar (4 hane) yine de denenerek
  /// bulunabilir; bu yüzden kişisel 6 haneli şifre önerilir.
  static const defaultIterations = 120000;

  static final _epoch = DateTime.utc(2020);

  static int dayNumber(DateTime d) => DateTime.utc(d.year, d.month, d.day).difference(_epoch).inDays;
  static DateTime fromDayNumber(int n) => _epoch.add(Duration(days: n));

  /// Anahtarı karşılaştırılabilir biçime getirir: boşluklar, tire ve noktalar
  /// atılır, harfler büyütülür (site aynı kuralı uygular).
  static String normalizeSecret(String s) => s.replaceAll(RegExp(r'[\s\-.]'), '').toUpperCase();

  static Future<SecretKey> _derive(String secret, List<int> salt, int iterations) => DartPbkdf2(
        macAlgorithm: DartHmac.sha256(),
        iterations: iterations,
        bits: 256,
      ).deriveKey(secretKey: SecretKey(utf8.encode(normalizeSecret(secret))), nonce: salt);

  /// Sonucu şifreler ve bağlantıyı döner.
  static Future<String> encode(
    Map<String, Object?> payload, {
    required ResultKeyType keyType,
    required String secret,
    DateTime? expires,
    int iterations = defaultIterations,
    math.Random? random,
  }) async {
    final rnd = random ?? math.Random.secure();
    final header = Uint8List(6);
    header[0] = version;
    header[1] = keyType.code.codeUnitAt(0);
    final day = expires == null ? 0 : dayNumber(expires).clamp(1, 65535);
    header[2] = day >> 8;
    header[3] = day & 0xff;
    final it = (iterations ~/ 1000).clamp(1, 65535);
    header[4] = it >> 8;
    header[5] = it & 0xff;
    final salt = List<int>.generate(16, (_) => rnd.nextInt(256));
    final iv = List<int>.generate(12, (_) => rnd.nextInt(256));
    final key = await _derive(secret, salt, it * 1000);
    final plain = ZLibCodec(level: 9).encode(utf8.encode(jsonEncode(payload)));
    final box = await DartAesGcm.with256bits().encrypt(plain, secretKey: key, nonce: iv, aad: header);
    final out = BytesBuilder(copy: false)
      ..add(header)
      ..add(salt)
      ..add(iv)
      ..add(box.cipherText)
      ..add(box.mac.bytes);
    return '$base#${base64Url.encode(out.toBytes()).replaceAll('=', '')}';
  }

  /// Bağlantının ya da yalnız `#` sonrasının başlığını okur (şifre gerekmez).
  static ResultLinkInfo? inspect(String link) {
    final bytes = _bytes(link);
    if (bytes == null || bytes.length < 34 + 16 || bytes[0] != version) return null;
    final type = ResultKeyType.fromCode(String.fromCharCode(bytes[1]));
    if (type == null) return null;
    final day = bytes[2] << 8 | bytes[3];
    return ResultLinkInfo(
      keyType: type,
      expires: day == 0 ? null : fromDayNumber(day),
      iterations: (bytes[4] << 8 | bytes[5]) * 1000,
    );
  }

  /// Okul numarası anahtarı: listede numara başında sıfırlarla yazılmış
  /// olabilir (0023330001); öğrenci çoğu zaman sıfırsız yazar. Karekod
  /// sıfırsız biçimle şifrelenir (site aynı kuralı uygular).
  static String numberSecret(String s) {
    final n = normalizeSecret(s);
    return RegExp(r'^\d+$').hasMatch(n) ? n.replaceFirst(RegExp(r'^0+(?=\d)'), '') : n;
  }

  /// Yazılan anahtarın denenecek biçimleri. Okul numarasında önce sıfırsız
  /// biçim, sonra (eski kartlar için) yazıldığı gibi.
  static List<String> secretCandidates(ResultKeyType type, String typed) {
    final n = normalizeSecret(typed);
    if (type != ResultKeyType.number) return [n];
    final z = numberSecret(typed);
    return {z, n}.toList();
  }

  /// [decode]'u ayrı iş parçacığında çalıştırır: anahtar türetme bilerek
  /// yavaştır, ekran donmasın.
  static Future<Map<String, Object?>?> decodeInBackground(String link, String secret) =>
      Isolate.run(() => decode(link, secret));

  /// Şifreyi çözer. Anahtar yanlışsa ya da veri bozuksa null.
  static Future<Map<String, Object?>?> decode(String link, String secret) async {
    final info = inspect(link);
    if (info == null) return null;
    for (final c in secretCandidates(info.keyType, secret)) {
      final r = await _decodeWith(link, c);
      if (r != null) return r;
    }
    return null;
  }

  static Future<Map<String, Object?>?> _decodeWith(String link, String secret) async {
    final bytes = _bytes(link);
    final info = inspect(link);
    if (bytes == null || info == null) return null;
    try {
      final key = await _derive(secret, bytes.sublist(6, 22), info.iterations);
      final body = bytes.sublist(34, bytes.length - 16);
      final mac = Mac(bytes.sublist(bytes.length - 16));
      final plain = await DartAesGcm.with256bits().decrypt(
        SecretBox(body, nonce: bytes.sublist(22, 34), mac: mac),
        secretKey: key,
        aad: bytes.sublist(0, 6),
      );
      final json = jsonDecode(utf8.decode(ZLibCodec().decode(plain)));
      return json is Map<String, Object?> ? json : null;
    } catch (_) {
      return null;
    }
  }

  static Uint8List? _bytes(String link) {
    var s = link.trim();
    final hash = s.indexOf('#');
    if (hash >= 0) s = s.substring(hash + 1);
    s = s.replaceAll(RegExp(r'\s'), '');
    if (s.isEmpty || !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(s)) return null;
    try {
      return base64Url.decode(base64Url.normalize(s));
    } catch (_) {
      return null;
    }
  }

  /// Rastgele 6 haneli kişisel şifre (karıştırılmaması için 0 ile başlamaz).
  static String randomPin([math.Random? random]) {
    final r = random ?? math.Random.secure();
    return '${1 + r.nextInt(9)}${List.generate(5, (_) => r.nextInt(10)).join()}';
  }
}

class ResultLinkInfo {
  final ResultKeyType keyType;
  final DateTime? expires;
  final int iterations;
  const ResultLinkInfo({required this.keyType, required this.expires, required this.iterations});

  /// Son günün sonuna kadar açılır.
  bool expiredAt(DateTime now) =>
      expires != null && !now.toUtc().isBefore(DateTime.utc(expires!.year, expires!.month, expires!.day + 1));
}

/// Sonucu açan anahtar. Kod tek harftir ve bağlantıda açık durur; sayfa
/// öğrenciye neyi yazacağını buna göre sorar.
enum ResultKeyType {
  /// Her öğrenciye ayrı 6 haneli şifre (en güçlüsü, karta basılır).
  pin('p'),

  /// Öğrenci/okul numarası.
  number('n'),

  /// Veli telefonunun son 4 hanesi.
  phone('t'),

  /// Kimlik numarasının son 4 hanesi.
  nationalId('k'),

  /// Eğitmenin sınıfa söylediği ortak şifre.
  shared('s');

  final String code;
  const ResultKeyType(this.code);

  static ResultKeyType? fromCode(String c) {
    for (final t in values) {
      if (t.code == c) return t;
    }
    return null;
  }
}
