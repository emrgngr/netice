import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/core/library.dart';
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
    expect(SinavPro.instance.studioLimit, 1, reason: 'ücretsizde bir kerelik deneme');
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
    // Not podcasti: Google sesleri ve uygulamanın dili.
    expect(sent.first['voices'], {'A': 'g_charon', 'B': 'g_kore'});
    expect(sent.first['lang'], 'tr');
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

  test('ücretsiz deneme bitince Pro tanıtımı', () async {
    StudioVoice.client = MockClient((r) async => http.Response(jsonEncode({'error': 'trial', 'used': 1, 'limit': 1}), 429));
    final e = _ep('konu:k9');
    final sv = StudioVoice.instance;
    await sv.prepare(e, Progress(persist: false));
    expect(sv.quotaReached, isTrue);
    expect(sv.message, contains('Pro'));
  });

  test('ses seçimi: konu podcasti ElevenLabs Türkçe sesleri, seçilen ses gider, tek seste ikisi aynı', () async {
    Library.instance.debugNoSave = true;
    final lib = Library.instance;
    final e = _ep('konu:k2');
    expect(StudioVoice.engineOf(e), StudioEngine.eleven);
    expect(StudioVoice.voicesFor(e), ('adam', 'eda'));
    lib.setStudioVoice(StudioEngine.eleven, true, 'gonul');
    // Başka ailenin anahtarı geçersiz sayılır.
    lib.setStudioVoice(StudioEngine.eleven, false, 'g_kore');
    expect(StudioVoice.voicesFor(e), ('adam', 'gonul'));
    lib.setTwoVoices(false);
    expect(StudioVoice.voicesFor(e), ('adam', 'adam'));
    lib.setTwoVoices(true);
    final sent = <Map>[];
    StudioVoice.client = MockClient((r) async {
      final b = jsonDecode(r.body) as Map;
      sent.add(b);
      return http.Response(jsonEncode({'audio': [for (final _ in b['lines'] as List) base64Encode([1])], 'used': 0, 'limit': 10}), 200);
    });
    await StudioVoice.instance.prepare(e, Progress(persist: false));
    expect(sent.first['voices'], {'A': 'adam', 'B': 'gonul'});
    expect(sent.first['lang'], 'tr');
    // Katalog: her ses anahtarı tek, her ailede kadın ve erkek ses var.
    final keys = StudioCatalog.all.map((v) => v.key).toSet();
    expect(keys.length, StudioCatalog.all.length);
    for (final en in StudioEngine.values) {
      expect(StudioCatalog.of(en).where((v) => v.female), isNotEmpty);
      expect(StudioCatalog.of(en).where((v) => !v.female), isNotEmpty);
    }
    expect(StudioCatalog.of(StudioEngine.google).length, 30);
    lib.studioVoices.clear();
  });
}
