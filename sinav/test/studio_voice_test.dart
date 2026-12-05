import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/core/podcast.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/core/studio_voice.dart';

PodcastEpisode _ep(String source) => PodcastEpisode(
      id: '$source:orta',
      title: 'Deneme',
      source: source,
      length: PodcastLength.short,
      created: DateTime(2026),
      chapters: const [
        PodChapter('Giriş', [PodLine('Merhaba.'), PodLine('Selam!', second: true)]),
        PodChapter('Konu', [PodLine('Osmanlı 1299.')]),
      ],
    );

void main() {
  late Directory tmp;
  setUp(() {
    tmp = Directory.systemTemp.createTempSync('studyo');
    StudioVoice.debugDir = tmp;
  });
  tearDown(() {
    StudioVoice.client = null;
    tmp.deleteSync(recursive: true);
    SinavPro.instance.debugSet();
  });

  test('stüdyo hakları plana göre', () {
    SinavPro.instance.debugSet();
    expect(SinavPro.instance.studioLimit, 2);
    SinavPro.instance.debugSet(plan: ProPlan.yearly);
    expect(SinavPro.instance.studioLimit, 10);
    SinavPro.instance.debugSet(plan: ProPlan.aiYearly);
    expect(SinavPro.instance.studioLimit, 30);
    expect(StudioVoice.serverEpisode(_ep('konu:k1')), startsWith('konu:'));
    expect(StudioVoice.serverEpisode(_ep('not:n1')), startsWith('not:'));
  });

  test('bölüm indirilir, satır dosyaları hazır olur', () async {
    final sent = <Map>[];
    StudioVoice.client = MockClient((r) async {
      final b = jsonDecode(r.body) as Map;
      sent.add(b);
      expect(r.headers['x-netice-plan'], 'free');
      return http.Response(jsonEncode({'audio': [for (final _ in b['lines'] as List) base64Encode([1, 2, 3])], 'used': 1, 'limit': 2}), 200);
    });
    final e = _ep('not:n1');
    final sv = StudioVoice.instance;
    await sv.prepare(e, Progress(persist: false));
    expect(sv.stateOf(e.id), StudioState.ready);
    expect(sent.first['lines'][1]['host'], 'B');
    expect(sv.fileFor(e, 1, 0), isNotNull);
    expect(sv.doneOf(e.id), 3);
  });

  test('hak dolunca hata mesajı, telefon sesi devam eder', () async {
    StudioVoice.client = MockClient((r) async => http.Response(jsonEncode({'error': 'quota', 'used': 2, 'limit': 2}), 429));
    final e = _ep('not:n2');
    final sv = StudioVoice.instance;
    await sv.prepare(e, Progress(persist: false));
    expect(sv.stateOf(e.id), StudioState.failed);
    expect(sv.quotaReached, isTrue);
    expect(sv.message, contains('2/2'));
  });
}
