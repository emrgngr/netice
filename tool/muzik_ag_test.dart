// Gerçek ağ ile müzik denetimi (CI'daki "Müzik arşivi" işinde de çalışır):
//   flutter test tool/muzik_ag_test.dart                       -> arşiv listesi + parça indirme
//   flutter test tool/muzik_ag_test.dart --dart-define=COMMONS=1 -> Wikimedia aramasıyla telifsiz parça bulma
// Uygulamanın çalma yolu: parça önce cihaza iner, sonra cihazdaki dosyadan çalınır.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/music.dart';
import 'package:netice/core/net_proxy.dart';

bool _isMp3(List<int> b) =>
    b.length > 3 && ((b[0] == 0x49 && b[1] == 0x44 && b[2] == 0x33) || (b[0] == 0xFF && (b[1] & 0xE0) == 0xE0));

void main() {
  final dir = Directory.systemTemp.createTempSync('muzik_ag');
  MusicService.debugFolder = dir;
  MusicService.testMode = false;
  final m = MusicService.instance;

  test('arşiv listesi iner ve parça cihaza indirilip MP3 olarak kaydedilir', () async {
    await m.loadList(force: true);
    expect(m.loadFailed, isFalse);
    expect(m.tracks.length, greaterThan(20));
    expect(m.tracks.any((t) => t.turkish), isTrue);
    final t = m.tracks.first;
    final ok = await m.download(t);
    expect(ok, isTrue);
    final f = File('${dir.path}/${t.file}');
    expect(f.lengthSync(), greaterThan(500000));
    expect(_isMp3(f.readAsBytesSync().take(4).toList()), isTrue);
    expect(m.downloaded, contains(t.id));
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('Wikimedia: telifsiz parça bulunur, MP3 iner, otomatik keşif listeye koyar', () async {
    for (final topic in MusicTopic.all) {
      final r = await m.search(topic.query);
      // ignore: avoid_print
      print('${topic.key}: ${r.length} sonuç ${r.take(3).map((t) => '${t.title} [${t.license}]').join(' | ')}');
      expect(r.every((t) => MusicService.isFreeLicense(t.license)), isTrue);
    }
    final r = await m.search('Chopin nocturne');
    expect(r, isNotEmpty);
    final ok = await m.download(r.first);
    expect(ok, isTrue, reason: 'MP3 kopyası indirilemedi: ${r.first.directUrl}');
    final f = File('${dir.path}/${r.first.file}');
    expect(_isMp3(f.readAsBytesSync().take(4).toList()), isTrue);
    final n = await m.discover(MusicTopic.all.first, 'Keşif');
    expect(n, greaterThan(0));
    expect(m.playlists.single.trackIds.length, n);
  }, skip: const String.fromEnvironment('COMMONS').isNotEmpty ? false : 'Wikimedia bu ortamdan erişilemiyor; CI\'da COMMONS=1 ile çalışır',
      timeout: const Timeout(Duration(minutes: 5)));

  test('uygulamayla gelen kök sertifikalar Wikimedia ve GitHub için yeter (Windows)', () async {
    final ctx = SystemProxy.contextWithRoots(File('assets/certs/mozilla_roots.pem').readAsStringSync(), system: false);
    final c = HttpClient(context: ctx);
    for (final u in [
      'https://commons.wikimedia.org/w/api.php?action=query&format=json&meta=siteinfo',
      'https://upload.wikimedia.org/',
      '${MusicService.baseUrl}/muzik.json',
    ]) {
      final req = await c.getUrl(Uri.parse(u));
      req.headers.set('User-Agent', 'NeticeApp/1.0 (https://www.neticeoptik.com)');
      final res = await req.close();
      await res.drain<void>();
      // ignore: avoid_print
      print('$u -> ${res.statusCode}');
    }
    c.close();
  }, skip: const String.fromEnvironment('COMMONS').isNotEmpty ? false : 'yalnız CI', timeout: const Timeout(Duration(minutes: 2)));
}
