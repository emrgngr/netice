// Reklam yayınlama: başka yerden eklenen reklamlar bu cihazdaki eski listeyle silinmemeli.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/ads/ad_admin.dart';
import 'package:netice_sinav/ads/ads.dart';

void main() {
  Ad ad(String id, {String name = '', bool draft = false}) =>
      Ad(id: id, name: name, type: AdType.image, media: 'https://x/$id.jpg', draft: draft);
  Map<String, String> base(List<Ad> l) => {for (final a in l) a.id: jsonEncode(a.toJson())};
  List<String> ids(List<Ad> l) => [for (final a in l) a.id];

  test('bu arada yayına eklenen reklam korunur, bu cihazda silinen geri gelmez', () {
    final eski = [ad('a'), ad('b')];
    final out = AdAdmin.merge(mine: [ad('b'), ad('yeni')], live: [...eski, ad('baska')], base: base(eski));
    expect(ids(out), ['b', 'yeni', 'baska']);
  });

  test('başka yerde değişen reklamın güncel hâli, burada değişenin buradaki hâli kalır', () {
    final eski = [ad('a', name: '1'), ad('b', name: '1')];
    final out = AdAdmin.merge(
      mine: [
        ad('a', name: '1'),
        ad('b', name: 'benim'),
      ],
      live: [
        ad('a', name: 'guncel'),
        ad('b', name: 'guncel'),
      ],
      base: base(eski),
    );
    expect([for (final a in out) a.name], ['guncel', 'benim']);
  });

  test('başka yerde kaldırılan reklam geri gelmez', () {
    final eski = [ad('a'), ad('b')];
    expect(ids(AdAdmin.merge(mine: eski, live: [ad('b')], base: base(eski))), ['b']);
  });

  test('son eşitleme bilinmiyorsa yayındaki hiçbir reklam silinmez; taslak yinelenmez', () {
    final out = AdAdmin.merge(mine: [ad('a', draft: true)], live: [ad('a'), ad('b')], base: null);
    expect(ids(out), ['a', 'b']);
    expect(out.first.draft, isTrue);
  });

  test('yayınlama: panel açıkken başka yerden eklenen reklam ve görseli yerinde kalır', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final dir = await Directory.systemTemp.createTemp('reklam');
    addTearDown(() => dir.delete(recursive: true));
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => dir.path,
    );
    Ad pub(String id) =>
        Ad(id: id, name: id, type: AdType.image, media: AdService.rawUrl('${AdService.mediaDir}/$id.jpg'));
    var feed = Ad.listToJson([pub('a'), pub('b')]);
    final deleted = <String>[];
    final client = MockClient((r) async {
      final path = r.url.path;
      http.Response json(Object o, [int code = 200]) =>
          http.Response.bytes(utf8.encode(jsonEncode(o)), code, headers: {'content-type': 'application/json'});
      if (path.endsWith('/contents/${AdService.feedPath}')) {
        if (r.method == 'PUT') {
          feed = utf8.decode(base64Decode('${(jsonDecode(r.body) as Map)['content']}'));
          return json({}, 200);
        }
        return http.Response.bytes(utf8.encode(feed), 200);
      }
      if (r.method == 'DELETE') {
        deleted.add(path.split('/').last);
        return json({});
      }
      if (path.endsWith('/contents/${AdService.mediaDir}')) {
        return json([
          for (final id in ['a', 'b', 'c']) {'path': '${AdService.mediaDir}/$id.jpg', 'sha': id},
        ]);
      }
      return json({
        'permissions': {'push': true},
      });
    });
    await http.runWithClient(() async {
      final admin = AdAdmin.instance..token = 'x';
      expect(await admin.syncFromPublished(), isTrue);
      admin.token = 'x';
      // Panel açıkken başka yerden 'c' eklenir; burada 'a' silinip yayınlanır.
      feed = Ad.listToJson([pub('a'), pub('b'), pub('c')]);
      admin.remove('a');
      expect(await admin.publish(), isNull);
      expect(ids(Ad.listFromJson(jsonDecode(feed))), ['b', 'c']);
      expect(deleted, ['a.jpg']);
      expect(admin.dirty, isFalse);
    }, () => client);
  });
}
