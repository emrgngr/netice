/// Netice Sınav topluluğu: lig, Türkiye geneli deneme, çalışma odası,
/// gruplar (öğretmen panosu), kurum ligi, soru altı tartışma ve başarı
/// hikâyeleri. Hesap yoktur: rastgele cihaz kimliği + takma ad.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:http/http.dart' as http;

import '../l10n/l10n.dart';
import 'bilgi_yarisi.dart';
import 'content.dart';
import 'mevzuat.dart';
import 'models.dart';
import 'progress.dart';

class CommunityError implements Exception {
  final String code;
  const CommunityError(this.code);

  String get message => switch (code) {
        'offline' => tr('İnternet bağlantısı yok. Bağlanınca tekrar dene.'),
        'bad_nick' => tr('Takma ad 2–20 harf olmalı ve kaba söz içermemeli.'),
        'rude' => tr('Yazında uygun olmayan bir söz var. Lütfen düzelt.'),
        'too_short' => tr('Biraz daha yaz.'),
        'too_many' => tr('Bu soruya yeterince yazdın.'),
        'no_group' => tr('Bu kodla bir grup bulunamadı.'),
        'bad_code' => tr('Grup kodu 6 harf ve rakamdan oluşur.'),
        'not_member' => tr('Bu grubun üyesi değilsin.'),
        'group_full' => tr('Grup dolu.'),
        'limit' => tr('Bugünlük sınıra ulaştın. Yarın tekrar dene.'),
        'no_race' => tr('Bu kodla bir yarış bulunamadı.'),
        'race_over' => tr('Bu yarışın süresi doldu.'),
        'race_full' => tr('Bu yarış dolu.'),
        'eski_surum' => tr('Bu yarışın soruları sende yok. Uygulamayı güncelleyip tekrar dene.'),
        'no_comment' => tr('Bu yazı kaldırılmış.'),
        'not_configured' => tr('Topluluk henüz hazır değil. Yakında açılacak.'),
        _ => tr('Sunucuya ulaşılamadı. Biraz sonra tekrar dene.'),
      };

  @override
  String toString() => 'CommunityError($code)';
}

/// Kullanıcılarla yarış: "acik" hemen yarış, "oda" kodlu arkadaş odası, "sinif" öğretmenin yarışı.
class YarisOdasi {
  final String kod, tur, ad;
  final List<String> sorular;
  final int sure, kisi;

  /// Yarışı bu cihaz mı kurdu?
  final bool kuran;

  /// Bu cihazın saatine göre başlangıç; oda henüz başlatılmadıysa null.
  final DateTime? baslangic;
  final DateTime bitis;
  final List<Yarismaci> yarismacilar;
  const YarisOdasi(this.kod, this.tur, this.ad, this.sorular, this.sure, this.kisi, this.kuran, this.baslangic, this.bitis, this.yarismacilar);

  factory YarisOdasi.oku(Map<String, dynamic> m) {
    int n(String k) => (m[k] as num?)?.toInt() ?? 0;
    // Cihazın saati yanlış olabilir; süreler sunucunun saatine göre hesaplanır.
    DateTime yerel(int ms) => DateTime.now().add(Duration(milliseconds: ms - n('now')));
    return YarisOdasi('${m['code']}', '${m['kind']}', '${m['title'] ?? ''}', [for (final q in m['qids'] as List) '$q'], n('secs'), n('count'), m['host'] == true,
        n('starts') == 0 ? null : yerel(n('starts')), yerel(n('ends')), [
      for (final x in m['players'] as List)
        Yarismaci('${x['nick']}', (x['score'] as num).toInt(), (x['correct'] as num).toInt(), (x['done'] as num).toInt(), x['finished'] == true, x['me'] == true),
    ]);
  }

  bool get acik => tur == 'acik';
  bool get sinif => tur == 'sinif';
  Yarismaci? get ben => yarismacilar.where((y) => y.ben).firstOrNull;
  int get siram => yarismacilar.indexWhere((y) => y.ben) + 1;
  int get bitiren => yarismacilar.where((y) => y.bitti).length;
  bool get surenVar => yarismacilar.any((y) => !y.bitti);

  /// Birinci miyim (en az bir rakip de bitirdiyse)?
  bool get birinciyim => siram == 1 && ben!.bitti && bitiren >= 2 && ben!.puan > 0;
}

class Yarismaci {
  final String ad;
  final int puan, dogru, cevap;
  final bool bitti, ben;
  const Yarismaci(this.ad, this.puan, this.dogru, this.cevap, this.bitti, this.ben);
}

/// Lig basamakları (her hafta ilk 5 üst lige çıkar, son 5 iner).
const leagueTiers = ['Bronz', 'Gümüş', 'Altın', 'Platin', 'Elmas'];
const leagueTierColors = [0xFFB7794A, 0xFF9AA4B5, 0xFFE0A526, 0xFF3FB6B2, 0xFF6C8CFF];

class Community {
  static const base = 'https://netice-topluluk.bilgi-7ff.workers.dev';
  static const appKey = 'netice-sinav-1';

  /// Testlerde sahte istemci verilebilir.
  static http.Client? client;

  static Map<String, String> _headers(Progress p, {String owner = ''}) => {
        'content-type': 'application/json',
        'x-netice-app': appKey,
        'x-netice-device': p.ensureDeviceId(),
        if (owner.isNotEmpty) 'x-netice-owner': owner,
      };

  static Future<Map<String, dynamic>> _go(Future<http.Response> Function(http.Client c) f) async {
    final c = client ?? http.Client();
    try {
      final res = await f(c).timeout(const Duration(seconds: 25));
      Map<String, dynamic> m;
      try {
        m = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      } catch (_) {
        throw const CommunityError('server');
      }
      if (res.statusCode != 200) throw CommunityError('${m['error'] ?? 'server'}');
      return m;
    } on SocketException {
      throw const CommunityError('offline');
    } on TimeoutException {
      throw const CommunityError('offline');
    } on http.ClientException {
      throw const CommunityError('offline');
    } finally {
      if (client == null) c.close();
    }
  }

  static Future<Map<String, dynamic>> post(Progress p, String path, Map<String, Object?> body, {String owner = ''}) =>
      _go((c) => c.post(Uri.parse('$base/t/$path'), headers: _headers(p, owner: owner), body: jsonEncode(body)));

  static Future<Map<String, dynamic>> get(Progress p, String path, Map<String, String> query, {String owner = ''}) =>
      _go((c) => c.get(Uri.parse('$base/t/$path').replace(queryParameters: query), headers: _headers(p, owner: owner)));

  // --------------------------------------------------------------- Lig
  static Future<Map<String, dynamic>> league(Progress p) =>
      post(p, 'lig', {'exam': p.activeExam, 'nick': p.nickname, 'xp': p.weekXp});

  // --------------------------------------------------------------- Deneme
  /// Bu haftanın Türkiye geneli denemesi: herkes aynı soruları alır (hafta + sınav tohumlu).
  static List<Question> weeklyMock(String examId, {DateTime? now}) {
    final all = validQuestions(Content.questionsOf(examId));
    if (all.isEmpty) return const [];
    final w = isoWeek(now ?? DateTime.now());
    // Sabit tohum (String.hashCode sürümden sürüme değişebilir): sınav + hafta harfleri.
    final seed = '$examId|$w'.codeUnits.fold<int>(17, (a, b) => (a * 31 + b) & 0x7fffffff);
    final list = [...all]..shuffle(math.Random(seed));
    final n = math.min(list.length, math.max(20, math.min(60, Content.exam(examId).questionCount ~/ 2)));
    return list.take(n).toList();
  }

  /// "2026-W49" (Türkiye'de hafta pazartesi başlar; sunucuyla aynı).
  static String isoWeek(DateTime d) {
    final t = DateTime.utc(d.year, d.month, d.day);
    final thursday = t.add(Duration(days: 3 - (t.weekday - 1)));
    final jan1 = DateTime.utc(thursday.year, 1, 1);
    final n = 1 + thursday.difference(jan1).inDays ~/ 7;
    return '${thursday.year}-W${n.toString().padLeft(2, '0')}';
  }

  static Future<Map<String, dynamic>> mockStats(Progress p) => get(p, 'deneme', {'exam': p.activeExam});

  static Future<Map<String, dynamic>> mockSubmit(Progress p, TestResult r) => post(p, 'deneme', {
        'exam': r.examId,
        'nick': p.nickname,
        'net': netOf(r.examId, r.correct, r.wrong),
        'total': r.total,
        'seconds': r.seconds,
        'week': isoWeek(r.date),
      });

  // --------------------------------------------------------------- Oda
  static Future<Map<String, dynamic>> room(Progress p, String room, {int minutes = 25, bool leave = false}) =>
      post(p, 'oda', {'room': room, 'nick': p.nickname, 'minutes': minutes, 'leave': leave});

  // --------------------------------------------------------------- Gruplar
  static Future<CommunityGroup> createGroup(Progress p, String name, {bool join = true}) async {
    final m = await post(p, 'grup/kur', {'name': name, 'exam': p.activeExam, 'nick': p.nickname, 'join': join});
    final g = CommunityGroup(code: '${m['code']}', name: '${m['name']}', exam: '${m['exam']}', ownerKey: '${m['ownerKey']}');
    p.addGroup(g);
    return g;
  }

  static Future<CommunityGroup> joinGroup(Progress p, String code, {bool share = true}) async {
    final m = await post(p, 'grup/katil', {'code': code.trim().toUpperCase(), 'nick': p.nickname, 'share': share});
    final old = p.groups.where((g) => g.code == m['code']).firstOrNull;
    final g = CommunityGroup(code: '${m['code']}', name: '${m['name']}', exam: '${m['exam']}', ownerKey: old?.ownerKey ?? '');
    p.addGroup(g);
    await syncGroups(p);
    return g;
  }

  static Future<void> leaveGroup(Progress p, CommunityGroup g) async {
    try {
      await post(p, 'grup/ayril', {'code': g.code});
    } finally {
      p.removeGroup(g.code);
    }
  }

  /// Haftalık özeti üyesi olduğum gruplara gönderir (öğretmen panosu için).
  static Future<void> syncGroups(Progress p) async {
    if (p.groups.isEmpty) return;
    final days = p.lastWeek();
    await post(p, 'grup/guncelle', {
      'codes': [for (final g in p.groups) g.code],
      'xp': p.weekXp,
      'stats': {
        'minutes': days.fold<int>(0, (a, d) => a + d.focusMinutes),
        'answered': days.fold<int>(0, (a, d) => a + d.answered),
        'correct': days.fold<int>(0, (a, d) => a + d.correct),
        'topics': days.fold<int>(0, (a, d) => a + d.topicsRead),
        'streak': p.streak,
        'weak': [for (final t in p.weakTopics(p.activeExam)) t.title],
        'days': p.weekDays,
      },
    });
  }

  static Future<Map<String, dynamic>> group(Progress p, CommunityGroup g) => get(p, 'grup', {'code': g.code}, owner: g.ownerKey);

  static Future<void> setTask(Progress p, CommunityGroup g, String task) => post(p, 'grup/gorev', {'code': g.code, 'task': task}, owner: g.ownerKey);

  static Future<void> kick(Progress p, CommunityGroup g, String nick) => post(p, 'grup/cikar', {'code': g.code, 'nick': nick}, owner: g.ownerKey);

  static Future<Map<String, dynamic>> institutions(Progress p) => get(p, 'kurumlar', {'exam': p.activeExam});

  // --------------------------------------------------------------- Bilgi yarışması
  /// Günün (ya da hafta sonunun) puanını genel sıralamaya yazar; ilk sonuç geçerlidir.
  static Future<Map<String, dynamic>> yarisGun(Progress p, String gun, String alan, YarisSonuc s, int sure) =>
      post(p, 'yaris/gun', {'day': gun, 'exam': alan, 'nick': p.nickname, 'score': s.puan, 'correct': s.dogru, 'total': s.toplam, 'secs': sure});

  static Future<YarisOdasi> yarisEslesme(Progress p, String alan, String banka, List<Question> sorular, int sure) async => YarisOdasi.oku(
      await post(p, 'yaris/eslesme', {'exam': alan, 'nick': p.nickname, 'bank': banka, 'qids': [for (final q in sorular) q.id], 'secs': sure}));

  /// Kodlu oda; [grup] verilirse öğretmen, sınıfına [saat] saat açık kalan yarış açar.
  static Future<YarisOdasi> yarisKur(Progress p, String alan, List<Question> sorular, int sure, {String ad = '', CommunityGroup? grup, int saat = 24}) async => YarisOdasi.oku(await post(
      p,
      'yaris/kur',
      {
        'exam': alan,
        'title': ad,
        'qids': [for (final q in sorular) q.id],
        'secs': sure,
        if (grup == null) 'nick': p.nickname else ...{'group': grup.code, 'hours': saat},
      },
      owner: grup?.ownerKey ?? ''));

  static Future<YarisOdasi> yarisKatil(Progress p, String kod) async => YarisOdasi.oku(await post(p, 'yaris/katil', {'code': kod.trim().toUpperCase(), 'nick': p.nickname}));
  static Future<YarisOdasi> yarisBasla(Progress p, String kod) async => YarisOdasi.oku(await post(p, 'yaris/basla', {'code': kod}));
  static Future<YarisOdasi> yaris(Progress p, String kod) async => YarisOdasi.oku(await get(p, 'yaris', {'code': kod}));
  static Future<YarisOdasi> yarisPuan(Progress p, String kod, YarisSonuc s, {bool bitti = false}) async => YarisOdasi.oku(
      await post(p, 'yaris/puan', {'code': kod, 'score': s.puan, 'correct': s.dogru, 'done': s.cevaplar.length, 'finished': bitti}));

  // --------------------------------------------------------------- Yorumlar
  /// [q]: soru kimliği, "hikaye:…", "meydan:…" ya da "cevap:…". Meydan'da [once]
  /// verilirse o gönderiden eskiler gelir.
  static Future<List<Map<String, dynamic>>> comments(Progress p, String q, {int? once}) async =>
      [for (final c in (await get(p, 'yorum', {'q': q, if (once != null) 'before': '$once'}))['comments'] as List) c as Map<String, dynamic>];

  static Future<Map<String, dynamic>> addComment(Progress p, String q, String text) => post(p, 'yorum', {'q': q, 'nick': p.nickname, 'text': text});

  static Future<void> like(Progress p, int id) => post(p, 'yorum/begen', {'id': id});
  static Future<void> report(Progress p, int id) => post(p, 'yorum/bildir', {'id': id});
  static Future<void> deleteComment(Progress p, int id) => post(p, 'yorum/sil', {'id': id});

  /// Başarı hikâyeleri, sınav başına ayrı bir tartışma gibi tutulur.
  static String storiesKey(String examId) => 'hikaye:$examId';
}
