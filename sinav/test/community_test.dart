import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/core/community.dart';
import 'package:netice_sinav/core/progress.dart';

void main() {
  tearDown(() => Community.client = null);

  test('ISO hafta sunucuyla aynı', () {
    expect(Community.isoWeek(DateTime(2026, 12, 6)), '2026-W49');
    expect(Community.isoWeek(DateTime(2026, 12, 7)), '2026-W50');
    expect(Community.isoWeek(DateTime(2027, 1, 1)), '2026-W53');
    expect(Community.isoWeek(DateTime(2027, 1, 4)), '2027-W01');
  });

  test('Türkiye geneli deneme: aynı haftada herkese aynı sorular', () {
    final a = Community.weeklyMock('kpss_lisans', now: DateTime(2026, 12, 2));
    final b = Community.weeklyMock('kpss_lisans', now: DateTime(2026, 12, 5));
    final c = Community.weeklyMock('kpss_lisans', now: DateTime(2026, 12, 9));
    expect(a, isNotEmpty);
    expect([for (final q in a) q.id], [for (final q in b) q.id]);
    expect([for (final q in a) q.id], isNot([for (final q in c) q.id]));
    expect({for (final q in a) q.id}.length, a.length);
  });

  test('haftalık puan ve lig isteği', () async {
    final p = Progress(persist: false)..nickname = 'Kartal';
    for (var i = 0; i < 5; i++) {
      p.today.answered++;
    }
    p.today.correct = 3;
    p.today.focusMinutes = 10;
    expect(p.weekXp, 3 * 10 + 2 * 2 + 10 * 2);
    late Map body;
    late http.Request req;
    Community.client = MockClient((r) async {
      req = r;
      body = jsonDecode(r.body) as Map;
      return http.Response(jsonEncode({'tier': 1, 'players': [], 'ends': 0, 'up': 5, 'down': 5}), 200);
    });
    final d = await Community.league(p);
    expect(d['tier'], 1);
    expect(body['xp'], p.weekXp);
    expect(body['nick'], 'Kartal');
    expect(req.url.path, '/t/lig');
    expect(req.headers['x-netice-device'], p.deviceId);
  });

  test('hata kodları ve grup kaydı', () async {
    final p = Progress(persist: false)..nickname = 'Öğretmen';
    Community.client = MockClient((r) async => http.Response(jsonEncode({'error': 'no_group'}), 404));
    await expectLater(Community.joinGroup(p, 'ABCDEF'), throwsA(isA<CommunityError>().having((e) => e.code, 'code', 'no_group')));
    Community.client = MockClient((r) async => http.Response(jsonEncode({'code': 'ABCDEF', 'ownerKey': 'k' * 24, 'name': '12-A', 'exam': 'yks_tyt'}), 200));
    final g = await Community.createGroup(p, '12-A');
    expect(g.owner, isTrue);
    expect(p.groups.single.code, 'ABCDEF');
    final back = CommunityGroup.fromJson(jsonDecode(jsonEncode(g.toJson())) as Map);
    expect(back.ownerKey, g.ownerKey);
    Community.client = MockClient((r) async => throw http.ClientException('yok'));
    await expectLater(Community.institutions(p), throwsA(isA<CommunityError>().having((e) => e.code, 'code', 'offline')));
  });
}
