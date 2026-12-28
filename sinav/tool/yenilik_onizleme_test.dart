// ignore_for_file: invalid_use_of_visible_for_testing_member
// Hazır denemeler ve mevzuat değişikliği ekranlarının önizlemesi.
// flutter test tool/yenilik_onizleme_test.dart [--dart-define=NETICE_APP=kolluk] → build/yenilik/<uygulama>/*.png
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice_sinav/core/bilgi_yarisi.dart';
import 'package:netice_sinav/core/community.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_tutanak_ornek.dart';
import 'package:netice_sinav/core/mevzuat_degisiklik.dart';
import 'package:netice_sinav/core/sinav_denemesi.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/bilgi_yarisi_screen.dart';
import 'package:netice_sinav/ui/community_screens.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/kolluk_tutanak_ornek_screen.dart';
import 'package:netice_sinav/ui/mevzuat_degisiklik_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/study_screen.dart';
import 'package:netice_sinav/ui/widgets.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/sinav_denemesi_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;
import 'kesik.dart';

void main() {
  testWidgets('önizleme', timeout: Timeout.none, (t) async {
    final sorun = <String>[];
    debugDisableShadows = false;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('sd').path);
    await t.runAsync(loadFonts);
    t.view.physicalSize = const Size(390, 1500) * 2;
    t.view.devicePixelRatio = 2;
    MevzuatBildirim.destekliTest = true;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('netice_sinav/hatirlatma'), (c) async => c.method == 'izinDurumu' ? true : null);
    DegisiklikService.instance.debugSet(jsonDecode(File('assets/mevzuat_degisiklik/degisiklikler.json').readAsStringSync()));
    final sinav = AppFlavor.kolluk ? 'guv_polis_okullari' : 'kpss_lisans';
    final d = DegisiklikService.instance.bul('2026-08-7593-cocuk-ceza')!;
    final simdi = DateTime.now().millisecondsSinceEpoch;
    Map<String, Object> yazi(int id, String ad, String metin, int dk, {int begeni = 0, int cevap = 0, bool ben = false}) =>
        {'id': id, 'nick': ad, 'text': metin, 'created': simdi - dk * 60000, 'likes': begeni, 'replies': cevap, 'liked': begeni > 5, 'mine': ben, 'who': 'y$id'};
    final yazilar = AppFlavor.kolluk
        ? [
            yazi(4, 'Kuzey34', 'Yakalama ile gözaltı arasındaki farkı en kısa nasıl anlatırsınız? Sınavda hep karıştırıyorum.', 4, begeni: 3, cevap: 5),
            yazi(3, 'Deniz', 'Bugün 12 günlük seriyi tamamladım. Sabah vardiyadan önce 10 soru çözmek işe yarıyor.', 55, begeni: 4, ben: true),
            yazi(2, 'GeceNöbeti', 'Örnek tutanaklardaki ders notları çok faydalı. Trafik için de böyle senaryolar gelse güzel olur.', 190, begeni: 12, cevap: 2),
          ]
        : [
            yazi(4, 'PlanlıÇalış', 'Paragrafta hızlanmak için önce soru kökünü mü okuyorsunuz, metni mi?', 4, begeni: 3, cevap: 5),
            yazi(3, 'Deniz', 'Bugün 12 günlük seriyi tamamladım. Sabah 10 soru çözmek gerçekten işe yarıyor.', 55, begeni: 4, ben: true),
            yazi(2, 'Tarihçi', 'İnkılap tarihi için konu anlatımını dinleyip ardından hap bilgi yarışına girin, akılda kalıyor.', 190, begeni: 12, cevap: 2),
          ];
    Community.client = MockClient((r) async {
      final m = switch (r.url.path) {
        '/t/yorum' => {'comments': '${r.url.queryParameters['q']}'.startsWith('cevap') ? yazilar.reversed.take(2).toList() : yazilar},
        '/t/grup' => {
            'owner': true,
            'task': 'Paragraf konusundan 200 soru',
            'members': [
              for (final (i, n) in ['Elif', 'Mert', 'Zeynep'].indexed) {'nick': n, 'xp': 900 - i * 120, 'stats': {'answered': 200, 'correct': 150 - i * 10, 'minutes': 180, 'streak': 6, 'days': [3, 5, 2, 6, 4, 1, 0], 'weak': []}},
            ],
            'races': [
              {'code': 'AB12CD', 'title': 'Türkçe', 'count': 10, 'ends': simdi + 20 * 3600000, 'open': true, 'finished': 14, 'mine': false},
              {'code': 'AB12CE', 'title': 'Tarih', 'count': 20, 'ends': simdi - 3600000, 'open': false, 'finished': 27, 'mine': false},
            ],
          },
        _ => <String, Object>{},
      };
      return http.Response.bytes(utf8.encode(jsonEncode(m)), 200);
    });
    final konu = Content.topicsOf(sinav).firstWhere((k) => k.questions.length > 10);
    const grup = int.fromEnvironment('GRUP', defaultValue: 0);
    if (AppFlavor.kolluk) await t.runAsync(kollukTutanakOrnekleri);
    for (final gece in [false, true]) {
      for (final (ad, w) in [
        ('1_ana_sayfa', const Shell()),
        ('2_degisiklik', MevzuatDegisiklikEkrani(d: d)),
        ('3_liste', const MevzuatDegisiklikListesi()),
        ('4_deneme_sekmesi', const TestsScreen()),
        ('5_deneme_takimi', DenemeTakimiScreen(takim: DenemeTakimi.of(sinav).last)),
        ('6_meydan', const MeydanScreen()),
        ('7_cevaplar', MeydanGonderiScreen(gonderi: yazilar.first)),
        ('8_test_joker', QuizScreen(title: konu.title, examId: sinav, questions: konu.questions.take(10).toList(), mode: QuizMode.practice)),
        ('12_yarisma', const BilgiYarisiScreen()),
        if (AppFlavor.kolluk) ...[
          ('9_ders_yolu', const Scaffold(body: SafeArea(child: PageBody(children: [_Yol()])))),
          ('10_tutanaklar', const KollukTutanakScreen()),
          ('11_ornek_tutanaklar', const OrnekTutanaklarScreen()),
        ] else ...[
          ('9_ders_yolu', const StudyScreen()),
          ('10_sinif', const GroupScreen(group: CommunityGroup(code: 'KPS24A', name: '12-A Sınıfı', exam: 'kpss_lisans', ownerKey: 'k'))),
          ('11_topluluk', const CommunityScreen()),
        ],
      ]) {
        final no = int.parse(ad.split('_').first);
        if (grup == 1 && no > 5 || grup == 2 && no <= 5) continue;
        await t.pumpWidget(const SizedBox());
        final p = demoProgress(fresh: true)
          ..finishOnboarding(selected: [sinav], active: sinav, target: 75, goal: 40, name: 'Deniz')
          ..language = 'tr'
          ..pathView = true
          ..testSure = 30;
        p.denemeBitti(DenemeTakimi.of(sinav).last.anahtar(1), 71);
        await t.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(p, gece, w)));
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        for (var k = 0; k < 10; k++) {
          await t.pump(const Duration(milliseconds: 100));
        }
        final x = t.takeException();
        if (x != null) sorun.add('HATA $ad: ${'$x'.split('\n').first}');
        kesikTopla(ad, sorun);
        await t.runAsync(() async {
          final img = await t.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot'))).toImage(pixelRatio: 1.5);
          final b = await img.toByteData(format: ui.ImageByteFormat.png);
          File('build/yenilik/${AppFlavor.feedName}/${ad}_${gece ? 'gece' : 'gunduz'}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(b!.buffer.asUint8List());
        });
      }
    }
    debugDisableShadows = true;
    expect(sorun, isEmpty, reason: sorun.join('\n'));
  });
}

/// Seçili görevin ders yolu.
class _Yol extends StatelessWidget {
  const _Yol();
  @override
  Widget build(BuildContext context) => GorevYolu(rol: BilgiYarisi.gorev(ProgressScope.of(context)));
}
