// Netice Kolluk bölüm videolarının ekranları (yalnız gece) → build/kolluk_uygulama/{tel,pc}_b_<ad>_gece.png
// Her ekranın yanına aynı adla .json yazılır: görünen yazıların ve ValueKey'li parçaların ekrandaki yeri.
// Senaryodaki işaretler ('bul': 'yazı' ya da '#anahtar') yerini bu dosyadan bulur (tool/sinav_video/tanitim.py),
// böylece ekran değişince işaret kaymaz.
// flutter test tool/kolluk/bolum_ekranlar_test.dart --dart-define=NETICE_APP=kolluk [--dart-define=ONLY=vaka_liste,ana]
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_basucu.dart';
import 'package:netice_sinav/core/kolluk_duyuru.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/kolluk_senaryo.dart';
import 'package:netice_sinav/core/kolluk_sartlar.dart';
import 'package:netice_sinav/core/kolluk_tercuman.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/kolluk_vaka.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/hap_calisma_screen.dart';
import 'package:netice_sinav/ui/help_screen.dart';
import 'package:netice_sinav/ui/kolluk_aday_kontrol_screen.dart';
import 'package:netice_sinav/ui/kolluk_ana_sayfa.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/kolluk_eskal_screen.dart';
import 'package:netice_sinav/ui/kolluk_fonetik_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/kolluk_tercuman_screen.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/tools_screen.dart';
import 'package:netice_sinav/ui/topic_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;
import '../kolluk_duyuru_onizleme_test.dart' show ornekDuyurular;

const _only = String.fromEnvironment('ONLY');

Progress _p() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  // Örnek (uydurma) tutanak bilgileri.
  p.setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123456', 'kurum': 'Ankara İl Emniyet Müdürlüğü', 'birim': 'Kızılay Polis Merkezi Amirliği'});
  return p;
}

/// Görünen yazılar ve anahtarlı parçalar: [{t|k, r: [x1, y1, x2, y2]}] (mantıksal ekran noktaları).
void _yerler(WidgetTester tester, String ad, Size boy) {
  final out = <Map<String, Object>>[];
  void ekle(String tur, String ad, Element e) {
    final b = e.renderObject;
    if (b is! RenderBox || !b.hasSize || !b.attached) return;
    final r = b.localToGlobal(Offset.zero) & b.size;
    if (r.bottom <= 0 || r.right <= 0 || r.top >= boy.height || r.left >= boy.width || r.isEmpty) return;
    out.add({tur: ad, 'r': [for (final v in [r.left, r.top, r.right, r.bottom]) v.roundToDouble()]});
  }

  for (final e in find.byType(RichText).evaluate()) {
    ekle('t', (e.widget as RichText).text.toPlainText(), e);
  }
  for (final e in find.byWidgetPredicate((w) => w.key is ValueKey<String>).evaluate()) {
    ekle('k', (e.widget.key! as ValueKey<String>).value, e);
  }
  File('build/kolluk_uygulama/$ad.json').writeAsStringSync(jsonEncode(out));
}

void main() {
  testWidgets('kolluk bölüm ekranları', (tester) async {
    expect(AppFlavor.kolluk, isTrue, reason: '--dart-define=NETICE_APP=kolluk ile çalıştırın');
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (c) async => Directory.systemTemp.createTempSync('kol').path,
    );
    await tester.runAsync(loadFonts);
    // Uygulamadaki bütün yazı tipleri (yazı tipi seçimi sayfası) ve tercümanın Arapça/Farsça cümleleri.
    await tester.runAsync(() async {
      for (final f in jsonDecode(await rootBundle.loadString('FontManifest.json')) as List) {
        final l = FontLoader(f['family'] as String);
        for (final x in f['fonts'] as List) {
          l.addFont(rootBundle.load(Uri.decodeFull(x['asset'] as String)));
        }
        await l.load();
      }
      // Temadaki yedek ailelerden boş olanlar kullanılır: 'NotoDil'i loadFonts Latin yazı tipiyle doldurdu,
      // aynı aileye eklenen kalın Arapça kutu olarak çıkıyor.
      for (final (aile, dosyalar) in [
        ('Apple Color Emoji', ['NotoSansArabic-Regular', 'NotoSansArabic-Bold']),
        ('Segoe UI Emoji', ['NotoSansSC-Regular']),
      ]) {
        final l = FontLoader(aile);
        for (final f in dosyalar) {
          l.addFont(Future.value(ByteData.sublistView(File('../assets/pdf_fonts/$f.ttf').readAsBytesSync())));
        }
        await l.load();
      }
    });
    // ignore: invalid_use_of_visible_for_testing_member
    final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
    final duyuru = KollukDuyurular.instance
      ..kaynaklar = cfg.kaynaklar
      // ignore: invalid_use_of_visible_for_testing_member
      ..debugSet(ornekDuyurular(), kurumlar: cfg.kurumlar, yenilendi: DateTime(2026, 12, 16, 8, 30));
    for (final k in cfg.kaynaklar) {
      duyuru.durum[k.id] = KaynakDurum(son: DateTime(2026, 12, 16, 8, 30), adet: 8);
    }
    final kut = KollukKutuphane.instance..testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    final cmk = kut.bul('km_cmk')!;
    final m91 = kut.maddelerOf(cmk).indexWhere((x) => x.no == '91');
    KollukDuyuruScreen.debugUygunluk(dogum: DateTime(2004, 5, 12), askerlik: false, yil: 2026);

    // Anlatımdaki sayılar buradan doğrulanır.
    // ignore: avoid_print
    print('SAYILAR ${jsonEncode({
      'rol': kollukRolleri.length, 'vaka': kollukVakalari.length, 'tutanak': kollukTutanaklari().length, 'tutanakKategori': kollukTutanakKategorileri().length,
      'senaryo': kollukSenaryolari.length, 'dil': tercumanDilleri.length, 'sart': kollukSartlari.length, 'saha': sahaKartlari.length,
      'hata': kollukHatalari.length, 'yanlis': yanlisBilinenler.length, 'teskilat': kollukTeskilatlari.length, 'sinav': Content.exams.length,
      'metin': kut.mevzuat.length, 'soru': {for (final t in kollukKonulari) ...t.questions.map((q) => q.id)}.length,
    })}');

    Future<void> dokun(Finder f) async {
      await tester.ensureVisible(f.first);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(f.first);
      await tester.pump(const Duration(milliseconds: 800));
      await tester.pump(const Duration(milliseconds: 400));
    }

    Future<void> kaydir(double dy) async {
      final s = find.byWidgetPredicate((w) => w is Scrollable && (w.axisDirection == AxisDirection.down));
      await tester.drag(s.first, Offset(0, -dy), warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 400));
    }

    Finder k(String a) => find.byKey(ValueKey(a));
    Widget kolluk(KollukSekme s) => switch (s) {
          KollukSekme.kutuphane || KollukSekme.anlatim || KollukSekme.sozluk => NeticeKollukScreen(
              baslik: 'Mevzuat', sekme: s, sekmeler: const [KollukSekme.mevzuat, KollukSekme.kutuphane, KollukSekme.anlatim, KollukSekme.sozluk]),
          KollukSekme.hap || KollukSekme.teskilat => NeticeKollukScreen(
              baslik: 'Saha', sekme: s, sekmeler: const [KollukSekme.hatalar, KollukSekme.hap, KollukSekme.teskilat]),
          _ => NeticeKollukScreen(
              baslik: 'Sınav', sekme: s, sekmeler: const [KollukSekme.sinav, KollukSekme.soru, KollukSekme.basla, KollukSekme.kariyer]),
        };
    Future<void> ekA() async {
      await tester.enterText(k('tutanak-ara'), 'EK-A');
      await tester.pumpAndSettle();
      await dokun(k('tutanak-resmi_ek_a'));
      for (final e in const {
        'Soyadı': 'YILMAZ',
        'Adı': 'Deniz',
        'Ana adı': 'Ayşe',
        'Baba adı': 'Mehmet',
        'Olay': '19.12.2026 tarihli işyeri hırsızlığı',
      }.entries) {
        final f = k('alan-${e.key}');
        if (f.evaluate().isNotEmpty) await tester.enterText(f, e.value);
      }
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump(const Duration(milliseconds: 400));
    }

    final arama = Content.topic('km_arama')!;
    final ekranlar = <(String, Widget Function(), Future<void> Function()?)>[
      ('gorev', () => const OnboardingScreen(), () async {
        await dokun(find.text('Başlayalım'));
        await dokun(k('ilk-gorev-polis'));
      }),
      ('ana', () => const Shell(), null),
      ('ana_vaka', () => const Shell(), () => kaydir(620)),
      ('ana_alt', () => const Shell(), () => kaydir(1500)),
      ('arama', () => const SearchScreen(query: 'ifade alma'), () async {
        await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 3)));
        await tester.pump(const Duration(seconds: 1));
      }),
      ('duyuru', () => const KollukDuyuruScreen(), null),
      ('hizli', () => const KollukRehberiScreen(sorgu: 'gözaltı süresi'), null),
      ('vaka_liste', () => const KollukVakaScreen(), null),
      ('vaka_ara', () => const KollukVakaScreen(), () async {
        await tester.enterText(k('vaka-ara'), 'kapkaç');
        await tester.pump(const Duration(milliseconds: 600));
      }),
      ('vaka_detay', () => const KollukVakaDetay(id: 'hirsizlik'), null),
      ('vaka_adim', () => const KollukVakaDetay(id: 'hirsizlik'), () => kaydir(620)),
      ('vaka_tutanak', () => const KollukVakaDetay(id: 'hirsizlik'), () async {
        for (var i = 0; i < 12; i++) {
          await kaydir(700);
        }
      }),
      ('kutuphane', () => const KollukKutuphaneScreen(), null),
      ('kutuphane_ara', () => const KollukKutuphaneScreen(sorgu: 'gözaltı süresi'), null),
      ('okuyucu', () => KollukMevzuatScreen(mevzuat: cmk, madde: m91, sorgu: 'gözaltı'), null),
      ('icindekiler', () => KollukMevzuatScreen(mevzuat: cmk, madde: m91), () => dokun(k('okuyucu-icindekiler'))),
      ('mevzuat', () => const Shell(initialTab: 1), null),
      ('anlatim', () => kolluk(KollukSekme.anlatim), null),
      ('konu', () => TopicScreen(topic: arama), () async {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 600)));
        await tester.pump(const Duration(milliseconds: 500));
      }),
      ('sozluk', () => kolluk(KollukSekme.sozluk), null),
      ('tutanak_liste', () => const KollukTutanakScreen(), null),
      ('tutanak_form', () => const KollukTutanakScreen(), ekA),
      ('tutanak_cikti', () => const KollukTutanakScreen(), () async {
        await ekA();
        await tester.tap(k('tutanak-cikti'));
        await tester.pumpAndSettle();
      }),
      ('kontrol', () => const KollukKontrolScreen(), () => dokun(k('kontrol-yakalama'))),
      ('sure', () => const KollukSureHesapScreen(), null),
      ('sureler', () => const KollukSureScreen(), null),
      ('saha_kartlari', () => const KollukSahaKartlariScreen(), null),
      ('saha_karti', () => SahaKartiScreen(kart: sahaKartlari.first), null),
      ('senaryo', () => const KollukSenaryoScreen(), null),
      ('senaryo_cevap', () => KollukSenaryoOyna(senaryo: kollukSenaryolari.first), () => dokun(k('senaryo-secenek-1'))),
      ('tercuman', () => const KollukTercumanScreen(), null),
      ('fonetik', () => const KollukFonetikScreen(sekme: 1), null),
      ('eskal', () => const KollukEskalScreen(tohum: 5), () => dokun(k('eskal-Orta'))),
      ('hatalar', () => const Shell(initialTab: 2), null),
      ('hap', () => kolluk(KollukSekme.hap), null),
      ('hap_calisma', () => const HapCalismaScreen(), null),
      ('teskilat', () => kolluk(KollukSekme.teskilat), null),
      ('sinavim', () => const Shell(initialTab: 3), null),
      ('sinav_paket', () => const Shell(initialTab: 3), () => kaydir(560)),
      ('soru_bankasi', () => kolluk(KollukSekme.soru), null),
      ('soru', () => QuizScreen(title: arama.title, examId: AppFlavor.defaultExam, questions: arama.questions.take(10).toList(), mode: QuizMode.practice), () async {
        await dokun(find.textContaining(arama.questions.first.options[arama.questions.first.answer], findRichText: true));
        await kaydir(260);
      }),
      ('sartlar', () => const KollukDuyuruScreen(sekme: 1), null),
      ('sart', () => const KollukSartScreen(sinav: 'guv_polis_okullari'), null),
      ('uygun', () => const KollukDuyuruScreen(sekme: 2), null),
      ('karsilastir', () => const KollukKarsilastirScreen(), null),
      ('aday', () => const KollukAdayKontrolScreen(), () async {
        await tester.enterText(find.byType(TextField).at(0), '176');
        await tester.enterText(find.byType(TextField).at(1), '74');
        await tester.pump(const Duration(milliseconds: 300));
      }),
      ('kariyer', () => kolluk(KollukSekme.kariyer), null),
      ('fiziki', () => const FitnessScreen(), null),
      ('mulakat', () => const InterviewScreen(), () => dokun(find.text('Olay ve durum soruları'))),
      ('nobet', () => const ShiftScreen(), null),
      ('terfi', () => const PersonalDatesScreen(), null),
      ('profil', () => const Shell(initialTab: 4), null),
      ('okuma', () => const ReadingSettingsScreen(), null),
      ('yardim', () => const HelpScreen(), null),
      ('videolar', () => const HelpScreen(initialTab: 1), null),
      // Menü açık kaldığı için en sonda.
      ('menu', () => const Shell(), () async {
        AppMenuDrawer.open(tester.element(find.byType(Shell)));
        await tester.pump(const Duration(seconds: 1));
      }),
    ];
    // demoProgress() binlerce cevabı işler (~45 sn): bütün ekranlar aynı örnek kullanıcıyı paylaşır.
    final ortak = _p();
    final hata = <String>[];
    for (final (boy, on) in const [(Size(390, 844), 'tel'), (Size(1366, 820), 'pc')]) {
      for (final (ad, w, then) in ekranlar) {
        if (_only.isNotEmpty && !_only.split(',').contains(ad)) continue;
        final tam = '${on}_b_${ad}_gece';
        try {
          await shot(tester, app(ad == 'gorev' ? demoProgress(fresh: true) : ortak, true, w()), boy, '../kolluk_uygulama/$tam', then: then);
          _yerler(tester, tam, boy);
        } catch (e) {
          hata.add('$tam: ${'$e'.split('\n').first}');
        }
        final x = tester.takeException();
        if (x != null) hata.add('$tam: ${'$x'.split('\n').first}');
      }
    }
    debugDisableShadows = true;
    expect(hata, isEmpty, reason: hata.join('\n'));
  }, timeout: Timeout.none);
}
