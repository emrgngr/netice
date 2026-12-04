import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/core/ai.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/progress.dart';

void main() {
  const q = Question('q1', 'Hangisi başkenttir?', ['İzmir', 'Ankara', 'Bursa'], 1, 'Ankara 1923ten beri başkenttir.');
  tearDown(() => SinavAi.client = null);

  test('Yanlışımı açıkla: istek biçimi ve cihaz kimliği', () async {
    late http.Request sent;
    SinavAi.client = MockClient((r) async {
      sent = r;
      return http.Response(jsonEncode({'steps': ['a', ' ', 'b'], 'remember': 'r', 'used': 3, 'limit': 60}), 200,
          headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final p = Progress(persist: false);
    final a = await SinavAi.explain(p, q, 0);
    expect(sent.headers['x-netice-app'], SinavAi.appKey);
    expect(sent.headers['x-netice-device'], p.deviceId);
    expect(RegExp(r'^[A-Za-z0-9-]{8,64}$').hasMatch(p.deviceId), isTrue);
    final body = jsonDecode(sent.body) as Map;
    expect(body['kind'], 'explain');
    expect((body['question'] as Map)['chosen'], 0);
    expect((body['question'] as Map)['answer'], 1);
    expect(a.list('steps'), ['a', 'b']);
    expect(a.used, 3);
    expect(a.limit, 60);
  });

  test('Kota ve hata kodları', () async {
    SinavAi.client = MockClient((r) async => http.Response(jsonEncode({'error': 'quota', 'used': 60, 'limit': 60}), 429));
    final p = Progress(persist: false);
    await expectLater(SinavAi.explain(p, q, null), throwsA(isA<AiError>().having((e) => e.code, 'code', 'quota').having((e) => e.limit, 'limit', 60)));
    SinavAi.client = MockClient((r) async => http.Response('<html>', 502));
    await expectLater(SinavAi.plan(p), throwsA(isA<AiError>().having((e) => e.code, 'code', 'upstream')));
    SinavAi.client = MockClient((r) async => throw http.ClientException('no net'));
    await expectLater(SinavAi.plan(p), throwsA(isA<AiError>().having((e) => e.code, 'code', 'offline')));
  });

  test('Plan isteği sınav bilgilerini taşır', () async {
    late Map body;
    SinavAi.client = MockClient((r) async {
      body = jsonDecode(r.body) as Map;
      return http.Response(jsonEncode({'days': [], 'advice': ''}), 200);
    });
    final p = Progress(persist: false)..dailyGoal = 55;
    await SinavAi.plan(p);
    expect(body['kind'], 'plan');
    expect(body['dailyGoal'], 55);
    expect(body['subjects'], isA<List>());
    expect(body['daysLeft'], isA<int>());
  });
}
