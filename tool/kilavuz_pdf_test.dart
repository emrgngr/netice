// Kullanım kılavuzu PDF'i için ekran görüntüleri ve işaretlenecek düğmelerin
// konumları. flutter test tool/kilavuz_pdf_test.dart --dart-define=KILAVUZ_DIL=tr
// Çıktı: build/kilavuz/<dil>/frames/<sahne>.png ve hedefler.json
// (hedefler 360x760 mantıksal koordinatta: {sahne: {ad: [x, y, gen, yük]}}).
// PDF: python3 tool/kilavuz/kilavuz_pdf.py <dil>
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/campaigns.dart';
import 'package:netice/core/lan_sync.dart';
import 'package:netice/core/music.dart';
import 'package:netice/core/phone_link.dart';
import 'package:netice/core/pro.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/batch_forms_screen.dart';
import 'package:netice/ui/bulk_scan_ui.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/music_screen.dart';
import 'package:netice/ui/doc_badges_screen.dart';
import 'package:netice/ui/parent_send_screen.dart';
import 'package:netice/ui/offline_results_screen.dart';
import 'package:netice/ui/results_publish_screen.dart';
import 'package:netice/core/result_codes.dart';
import 'package:netice/ui/phone_link_screen.dart';
import 'package:netice/ui/student_bundle_screen.dart';
import 'package:image/image.dart' as img;
import 'package:netice/omr/form_layout.dart';
import 'package:netice/ui/bank/ai_note_screen.dart';
import 'package:netice/ui/bank/ai_questions_screen.dart';
import 'package:netice/ui/bank/style_picker.dart';
import 'package:netice/ui/bank/topic_to_exam_screen.dart';
import 'package:netice/ui/official_exam_screen.dart';
import 'package:netice/ui/bank/booklet_wizard_screen.dart';
import 'package:netice/ui/bank/image_tools.dart';
import 'package:netice/ui/bank/import_screens.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/bank/question_editor_screen.dart';
import 'package:netice/ui/exam_settings_screen.dart';
import 'package:netice/ui/compare_screen.dart';
import 'package:netice/ui/general_stats_screen.dart';
import 'package:netice/ui/grade_scale_screen.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/onboarding_screen.dart';
import 'package:netice/ui/pro_screen.dart';
import 'package:netice/ui/profile_screen.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/unread_scans.dart';
import 'package:netice/omr/scan_diagnosis.dart';
import 'package:netice/ui/school_offer_screen.dart';
import 'package:netice/ui/school_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/student_detail_screen.dart';
import 'package:netice/ui/students_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/theme.dart';
import 'package:netice/ui/widgets.dart';

import 'guide_bank.dart';

Future<void> _fonts(String lang) async {
  Future<void> load(String family, List<String> files) async {
    final l = FontLoader(family);
    for (final f in files) {
      l.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await l.load();
  }

  // Test ortamında sistem yedek yazı tipi yok; Latin dışı dillerde o dilin
  // Noto yazı tipi yüklenir.
  final special = switch (lang) {
    'ar' => 'assets/pdf_fonts/NotoSansArabic-Regular.ttf',
    'zh' => 'assets/pdf_fonts/NotoSansSC-Regular.ttf',
    'ja' => 'assets/pdf_fonts/NotoSansJP-Regular.ttf',
    'ru' => 'assets/pdf_fonts/NotoSans-Regular.ttf',
    'hi' => 'assets/pdf_fonts/NotoSansDevanagari-Regular.ttf',
    'ko' => 'assets/pdf_fonts/NotoSansKR-Regular.ttf',
    _ => null,
  };
  await load('PlusJakartaSans', [
    if (special != null)
      special
    else
      for (final w in ['400Regular', '500Medium', '600SemiBold', '700Bold', '800ExtraBold'])
        'assets/fonts/PlusJakartaSans_$w.ttf',
  ]);
  // Not sistemi ekranındaki ülke adları için yedek yazı tipleri.
  await load('FbArabic', ['assets/pdf_fonts/NotoSansArabic-Regular.ttf']);
  await load('FbNoto', ['assets/pdf_fonts/NotoSans-Regular.ttf']);
  await load('FbSC', ['assets/pdf_fonts/NotoSansSC-Regular.ttf']);
  await load('FbJP', ['assets/pdf_fonts/NotoSansJP-Regular.ttf']);
  await load('FbKR', ['assets/pdf_fonts/NotoSansKR-Regular.ttf']);
  await load('FbHI', ['assets/pdf_fonts/NotoSansDevanagari-Regular.ttf']);
  await load('ReportSerif', ['assets/pdf_fonts/LiberationSerif-Regular.ttf', 'assets/pdf_fonts/LiberationSerif-Bold.ttf']);
  await load('MaterialIcons', [
    '${Platform.environment['FLUTTER_ROOT'] ?? '/opt/sdk/flutter'}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ]);
}

const _fallback = ['FbNoto', 'FbArabic', 'FbHI', 'FbKR', 'FbJP', 'FbSC'];

ThemeData _withFallback(ThemeData t) => t.copyWith(
      textTheme: t.textTheme.apply(fontFamilyFallback: _fallback),
      chipTheme: t.chipTheme.copyWith(
        labelStyle: (t.chipTheme.labelStyle ?? const TextStyle()).copyWith(fontFamilyFallback: _fallback),
      ),
    );

void main() {
  testWidgets('kılavuz görüntüleri', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    const lang = String.fromEnvironment('KILAVUZ_DIL', defaultValue: 'tr');
    await tester.runAsync(() => _fonts(lang));
    L10n.use(lang);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('kilavuz');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    // Reklam ve "reklamınız olsun" kartları kılavuz görüntülerine girmesin.
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    MusicService.testMode = true;
    final bank = BankStore.instance;
    await tester.runAsync(() async {
      await bank.load(dir: dir);
      await seedGuideBank(bank, lang);
    });

    const size = Size(360, 760);
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 72, bottom: 48);
    tester.view.viewPadding = tester.view.padding;
    final out = Directory('build/kilavuz/$lang/frames')..createSync(recursive: true);
    final targets = <String, Map<String, List<double>>>{};

    Future<void> capture(String name) async {
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
        final img = await b.toImage(pixelRatio: 3);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        File('${out.path}/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
      });
    }

    Future<void> settle() async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> mount(Widget w) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        RepaintBoundary(
          key: const ValueKey('shot'),
          child: StoreScope(
            store: store,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: _withFallback(NTheme.light()),
              darkTheme: _withFallback(NTheme.dark()),
              themeMode: store.themeMode == 'dark' ? ThemeMode.dark : ThemeMode.light,
              locale: L10n.locale,
              supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              home: w,
            ),
          ),
        ),
      );
      await settle();
    }

    Future<void> scene(String name, Widget w, Map<String, Finder> Function() finders,
        {Future<void> Function()? then}) async {
      // ignore: avoid_print
      print('SAHNE $name');
      await mount(w);
      if (then != null) {
        await then();
        await settle();
      }
      final m = <String, List<double>>{};
      for (final e in finders().entries) {
        var none = true;
        try {
          none = e.value.evaluate().isEmpty;
        } catch (_) {}
        if (none) {
          // ignore: avoid_print
          print('  bulunamadı: ${e.key}');
          continue;
        }
        final r = tester.getRect(e.value);
        if (r.bottom < 0 || r.top > size.height) continue;
        m[e.key] = [r.left, r.top, r.width, r.height];
      }
      targets[name] = m;
      await capture(name);
    }

    Finder text(String s) => find.text(s).last;
    Finder tip(String s) => find.byTooltip(s).first;
    Future<void> scrollTo(Finder f, {double center = 330}) async {
      final sc = find.byType(Scrollable).first;
      for (var i = 0; i < 30; i++) {
        var seen = false;
        try {
          seen = f.evaluate().isNotEmpty && tester.getRect(f).top < 640;
        } catch (_) {}
        if (seen) break;
        await tester.drag(sc, const Offset(0, -200));
        await settle();
      }
      try {
        final y = tester.getRect(f).top;
        if (y > center + 50) await tester.drag(sc, Offset(0, -(y - center)));
        await settle();
      } catch (_) {}
    }

    // 1. Başlarken
    await scene('01_tanitim', const OnboardingScreen(), () => {'devam': find.textContaining(tr('Devam')).first});
    await scene('02_ana', const HomeScreen(), () => {
          'tema': tip(tr('Gece moduna geç')),
          'yeni': tip(tr('Yeni sınav')),
          'okut': find.text(tr('Okut')).first,
          'ara': find.text(tr('Öğrenci, sınav, soru ya da özellik arayın')).first,
        });
    await scene('03_menu', const HomeScreen(), () => {
          'ana': text(tr('Ana sayfa')),
          'siniflar': text(tr('Sınıflar')),
          'kutuphane': text(tr('Kütüphane')),
          'profil': text(tr('Profil')),
          'ayarlar': text(tr('Ayarlar')),
        });
    await scene('04_siniflar', const Scaffold(body: StudentsScreen(embedded: true)), () => {
          'aktar': find.text(tr('Excel / PDF aktar')).first,
          'ekle': find.text(tr('Öğrenci ekle')).first,
        });
    await scene('05_profil', const Scaffold(body: ProfileScreen()), () => {'kurum': find.text(tr('Kurum bilgileri')).first},
        then: () => scrollTo(find.text(tr('Kurum bilgileri')).first));
    // Türkçede resmî başlık sırası, diğer dillerde o ülkenin biçimi.
    store.school = lang == 'tr'
        ? const SchoolInfo(
            type: InstitutionType.school,
            province: 'Ankara',
            district: 'Merkez',
            name: 'Atatürk Anadolu Lisesi',
            principal: 'Ayşe Demir',
            teacher: 'Emine Yılmaz',
            subject: 'Matematik',
            turkishFormat: true,
            fontFamily: 'times',
          )
        : SchoolInfo(
            name: _schoolName[lang] ?? 'Riverside High School',
            province: _city[lang] ?? 'London',
            principal: 'A. Smith',
            teacher: 'E. Brown',
            turkishFormat: false,
            fontFamily: 'times',
          );
    await scene('06_kurum', const SchoolScreen(), () => {
          if (lang == 'tr') ...{
            'il': find.text('Ankara').first,
            'ad': find.text(tr('Okul adı')).first,
            'baslik': find.text('ANKARA VALİLİĞİ').first,
          } else ...{
            'il': find.text(tr('Kurum türü')).first,
            'ad': find.text(_schoolName[lang] ?? '').first,
          },
        }, then: () async {
          if (lang == 'tr') await tester.drag(find.byType(Scrollable).first, const Offset(0, -330));
        });

    // 2. Sınav hazırlama
    await scene('07_yeni_sinav', const NewExamScreen(), () => {
          'soru': find.byType(NumberStepper).first,
          'kaydet': find.text(tr('Sınavı kaydet')).first,
        });
    await scene('08_sinav_ayar', const ExamSettingsScreen(examId: 'demo_exam'), () => {
          'tam': find.text(tr('Tam puan')).first,
          'yanlis': find.text(tr('Yanlış götürme')).first,
          'form': find.text(tr('Netice formu (önerilen)')).first,
        }, then: () async => tester.drag(find.byType(Scrollable).first, const Offset(0, -200)));
    // 160 soruya kadar: sık form notu.
    await scene('63_uzun_sinav', const NewExamScreen(), () => {
          'soru': find.byType(NumberStepper).first,
          'not': find.text(tr('100\'den çok soruda form, daha küçük dairelerle 5 sütun hâlinde basılır (en fazla {0} soru). Ad soyad ve kimlik alanları bu formda yer almaz.',
                  [FormLayout.maxQuestions]))
              .first,
        }, then: () async {
      await tester.enterText(find.descendant(of: find.byType(NumberStepper), matching: find.byType(TextField)).first, '160');
      await settle();
      FocusManager.instance.primaryFocus?.unfocus();
      await settle();
      await scrollTo(find.byType(NumberStepper).first, center: 260);
    });
    if (lang == 'tr') {
      await scene('64_resmi_sinav', const OfficialExamScreen(), () => {
            'lgs': text(tr('MEB · LGS')),
            'mebi': text(tr('MEBİ\'yi aç')),
            'osym': text(tr('ÖSYM kitapçıkları')),
          });
    }

    // 3. Form yazdırma
    await scene('09_form_yazdir', const ExamScreen(examId: 'demo_exam'), () => {'form': find.text(tr('Form yazdır')).last},
        then: () async => tester.tap(find.byIcon(Icons.more_vert).first));
    await scene('10_sablon', const SettingsScreen(), () => {'sablon': find.text(tr('Başka firma formları')).first},
        then: () => scrollTo(find.text(tr('Başka firma formları')).first));

    // 4. Kâğıt okutma
    await scene('11_okut', const ExamScreen(examId: 'demo_exam'), () => {'okut': find.byType(FloatingActionButton).first});
    await scene('12_okut_ekrani', const ScanScreen(examId: 'demo_exam'), () => {
          'sec': find.byType(FilledButton).first,
          'pdf': text(tr('Taranmış PDF')),
          'ornek': find.text(tr('Örnek form')).first,
        });

    // 5. Sonuçlar ve raporlar
    await scene('13_sonuclar', const ExamScreen(examId: 'demo_exam'), () => {
          'sekme': find.text(tr('Sonuçlar')).first,
          'ogrenci': find.byType(ListTile).last,
        }, then: () => scrollTo(find.text(tr('Öğrenciler')).first, center: 260));
    await scene('14_detay', const ExamScreen(examId: 'demo_exam'), () => {
          'gecmis': find.text(tr('Öğrenci geçmişi ve gelişimi')).first,
          'karne': find.text(tr('Karneyi veliye gönder')).first,
          'sil': find.text(tr('Bu okumayı sil')).first,
        }, then: () async {
          await scrollTo(find.text(tr('Öğrenciler')).first, center: 260);
          await tester.tap(find.byType(ListTile).at(2));
        });
    await scene('15_analiz', const ExamScreen(examId: 'demo_exam'), () => {
          'sekme': find.text(tr('Analiz')).first,
          'rapor': find.text(tr('Sınav raporu')).first,
          'karne': find.text(tr('Öğrenci karnesi')).first,
        }, then: () async => tester.tap(find.descendant(of: find.byType(TabBar), matching: find.text(tr('Analiz')))));
    await scene('16_ogrenci', const StudentDetailScreen(studentId: 'demo_5'), () => {
          'uyari': find.textContaining(tr('Destek gerekebilir')).first,
        });
    await scene('17_donem', const TermScreen(), () => {
          'sec': find.byType(Checkbox).first,
          'olustur': text(tr('Not çizelgesi (PDF)')),
        });
    await scene('43_sinif_analiz', const CompareScreen(), () => {
          'sec': find.byType(FilterChip).first,
          'one': text(tr('Öne çıkanlar')),
          'genel': tip(tr('Genel analiz')),
          'pdf': tip(tr('PDF rapor')),
        }, then: () => scrollTo(find.text(tr('Öne çıkanlar')).first, center: 300));
    await scene('44_genel_istatistik', const GeneralStatsScreen(), () => {
          'donem': find.byType(ChoiceChip).first,
          'sinif': find.byType(FilterChip).first,
          'basari': find.textContaining(tr('GENEL BAŞARI')).first,
          'pdf': tip(tr('PDF rapor')),
        });

    // 7. Soru bankası ve kitapçık
    final d = guideBankData(lang);
    Finder fab() => find.byType(FloatingActionButton).first;
    await scene('24_kutuphane', const LibraryScreen(), () => {
          'sekme': find.text(tr('Sorular')).first,
          'ara': find.text(tr('Soru, konu, etiket ara')).first,
          'zorluk': find.textContaining(tr('Kolay')).first,
          'ekle': fab(),
        });
    await scene('25_soru_ekle', const LibraryScreen(), () => {
          'yaz': text(tr('Soru yaz')),
          'kes': text(tr('PDF ya da fotoğraftan kes')),
          'excel': text(tr("Excel'den aktar")),
        }, then: () async => tester.tap(fab()));
    final page = DocPage(guidePage(d), 900, 1270);
    await scene('26_kes', CropImportScreen(pages: [page]), () => {
          'secim': find.byType(RectSelector).first,
          'cevap': text(tr('Doğru cevap')),
          'ekle': text(tr('Soru olarak ekle')),
        }, then: () async {
          // Sayfa görüntüsünün çözülmesini bekle.
          for (var i = 0; i < 5; i++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
            await settle();
          }
          final r = tester.getRect(find.descendant(of: find.byType(RectSelector).first, matching: find.byType(Image)).first);
          // Sayfanın üstündeki ilk soruyu seç.
          final from = Offset(r.left + r.width * 0.03, r.top + r.height * 0.075);
          final to = Offset(r.left + r.width * 0.96, r.top + r.height * 0.34);
          final g = await tester.startGesture(from);
          for (var i = 1; i <= 8; i++) {
            await g.moveTo(Offset.lerp(from, to, i / 8)!);
            await tester.pump(const Duration(milliseconds: 16));
          }
          await g.up();
          await settle();
          final c = find.text('C');
          if (c.evaluate().isNotEmpty) await tester.tap(c.last);
        });
    await scene('27_soru_yaz', QuestionEditorScreen(question: bank.questionById('bq3')), () => {
          'tur': text(tr('Çoktan seçmeli')),
          'gorsel': text(tr('Görsel ekle')),
          'kaydet': find.text(tr('Kaydet')).last,
        });
    await scene('28_soru_zorluk', QuestionEditorScreen(question: bank.questionById('bq3')), () => {
          'zorluk': text(tr('Orta')),
          'bloom': text(tr('Düşünme düzeyi')),
        }, then: () => scrollTo(find.text(tr('Zorluk')).first, center: 200));
    await scene('29_notlar', const LibraryScreen(initialTab: 1), () => {
          'tur': find.byType(ChoiceChip).at(1),
          'kart': find.text((d['notlar'] as List)[2][2] as String).first,
          'foy': tip(tr('Listedekilerden çalışma föyü (PDF)')),
          'ekle': fab(),
        });
    await scene('30_not', const NoteViewScreen(noteId: 'n3'), () => {
          'pdf': tip(tr('PDF olarak yazdır / paylaş')),
          'duzenle': tip(tr('Düzenle')),
          'uret': find.text(tr('Bu nottan soru üret')).first,
        });
    await scene('31_kitapciklar', const LibraryScreen(initialTab: 2), () => {
          'kart': find.text((d['kitapcik'] as List)[0] as String).first,
          'yeni': fab(),
        });
    await scene('32_sihirbaz', BookletWizardScreen(booklet: bank.bookletById('k1')), () => {
          'adim': find.text(tr('Görünüm')).first,
          'banka': text(tr('Bankadan seç')),
          'otomatik': text(tr('Otomatik seç')),
          'notlar': text(tr('Ders notlarından')),
          'diz': text(tr('Konuya göre diz')),
        });
    await scene('33_otomatik', const Scaffold(body: AutoPickSheet(used: {})), () => {
          'sayi': text(tr('Soru sayısı')),
          'konular': text(tr('Konular (boşsa hepsi)')),
          'sec': find.byType(FilledButton).last,
        });
    await scene('34_kitapcik_turu', BookletWizardScreen(booklet: bank.bookletById('k1')), () => {
          'sayi': text(tr('Kitapçık sayısı')),
          'karistir': text(tr('Şıkları karıştır')),
          'ileri': text(tr('İleri')),
        }, then: () async {
          for (var i = 0; i < 2; i++) {
            await tester.tap(find.text(tr('İleri')).last);
            await settle();
          }
        });
    await scene('35_banka_analiz', const LibraryScreen(initialTab: 3), () => {
          'zorluk': text(tr('Zorluk dağılımı')),
          'kapsam': text(tr('Konu kapsamı')),
        });

    // Nottan soru üretme (öneriler hazır gösterilir; internet gerekmez).
    final drafts = [for (final id in ['bq5', 'bq6', 'bq7']) bank.questionById(id)].whereType<BankQuestion>().toList();
    await scene('36_yz_soru', AiQuestionsScreen(noteId: 'n3', initialDrafts: drafts), () => {
          'sayi': text(tr('Soru sayısı')),
          'tur': text(tr('Soru türleri')),
          'zorluk': text(tr('Zorluk')),
        });
    await scene('37_yz_oneri', AiQuestionsScreen(noteId: 'n3', initialDrafts: drafts), () => {
          'cocuk': text(tr('Çocuklar için (ilkokul)')),
          'uret': find.byType(FilledButton).first,
          'oneri': text(tr('Öneriler')),
        }, then: () => scrollTo(find.text(tr('Çocuklar için (ilkokul)')).first, center: 150));
    await scene('38_cocuk', BookletWizardScreen(booklet: bank.bookletById('k1')), () => {
          'sablon': text(tr('Çocuk / İlkokul')),
          'tema': text(tr('Renk teması')),
          'aciklama': find.textContaining(tr('Cevaplar ilk sayfanın köşesindeki küçük kutudan telefonla okunur. İsimli cevap kartlarını sınav ekranındaki "Form yazdır" ile basabilirsiniz.').split(' ').take(4).join(' ')).first,
        }, then: () async {
          await tester.tap(find.text(tr('İleri')).last);
          await settle();
          await tester.tap(find.text(tr('Çocuk / İlkokul')).last);
          await settle();
          await tester.tap(find.text(KidTheme.space.label).last);
        });
    // Çocuk raporları: örnek sınav bu sahne için çocuk görünümüne alınır.
    final demoAt = store.exams.indexWhere((e) => e.id == 'demo_exam');
    final demo = store.exams[demoAt];
    store.exams[demoAt] = demo.copyWith(kidReports: true, kidTheme: KidTheme.space);
    await scene('39_cocuk_rapor', const ExamScreen(examId: 'demo_exam'), () => {
          'karne': find.text(tr('Öğrenci karnesi')).first,
          'belge': find.text(tr('Tebrik belgeleri')).first,
          'rapor': find.text(tr('Sınav raporu')).first,
        }, then: () async => tester.tap(find.descendant(of: find.byType(TabBar), matching: find.text(tr('Analiz')))));
    store.exams[demoAt] = demo;

    // 8. Silme
    await scene('18_sec_sil', const HomeScreen(), () => {
          'sec': find.text(tr('Seç ve sil')).first,
        }, then: () async {
          for (var i = 0; i < 8 && find.text(tr('Seç ve sil')).evaluate().isEmpty; i++) {
            await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -250));
            await settle();
          }
          // ignore: avoid_print
          print('  seç ve sil: ${find.text(tr('Seç ve sil')).evaluate().length}, scrollables: ${find.byType(Scrollable).evaluate().length}');
          await scrollTo(find.text(tr('Seç ve sil')).first, center: 300);
        });
    await scene('19_secildi', const HomeScreen(), () => {
          'kart': find.byIcon(Icons.check_rounded).first,
          'tumu': tip(tr('Tümünü seç')),
          'sil': tip(tr('Seçilenleri sil (Delete)')),
          'vazgec': tip(tr('Seçimi kapat (Esc)')),
        }, then: () async {
          for (var i = 0; i < 8 && find.text(tr('Seç ve sil')).evaluate().isEmpty; i++) {
            await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -250));
            await settle();
          }
          await scrollTo(find.text(tr('Seç ve sil')).first, center: 300);
          await tester.tap(find.text(tr('Seç ve sil')).first);
          await settle();
          await tester.tap(find.text(tr('Fizik Quiz 1 (örnek)')).first);
        });

    // 9. Ayarlar ve verileriniz
    await scene('20_gorunum', const SettingsScreen(), () => {
          'dil': find.text(tr('Uygulama dili')).first,
          'otomatik': find.text(tr('Otomatik')).first,
          'gunduz': find.text(tr('Gündüz')).first,
          'gece': find.text(tr('Gece')).first,
        });
    store.themeMode = 'dark';
    await scene('21_gece', const HomeScreen(), () => {'tema': tip(tr('Gündüz moduna geç'))});
    store.themeMode = 'light';
    await scene('22_yedek', const SettingsScreen(), () => {
          'kaydet': find.text(tr('Yedeği dosyaya kaydet')).first,
          'yukle': find.text(tr('Yedekten geri yükle')).first,
        }, then: () => scrollTo(find.text(tr('Yedeği dosyaya kaydet')).first));
    await scene('39_not_sistemi', const GradeScaleScreen(), () => {
          'kendim': text(tr('Kendim yazacağım')),
          'duzey': text(tr('Düzeyler')),
          'kaydet': find.text(tr('Kaydet')).last,
        }, then: () => scrollTo(find.text(tr('Kendim yazacağım')).first, center: 260));
    await scene('23_yardim', const HelpScreen(), () => {
          'kilavuz': find.text(tr('Kılavuz')).first,
          'sss': find.textContaining(tr('Sık sorulanlar')).first,
        });

    // Yeni özellikler (1.0.5 ve sonrası).
    final demoExam = store.exams.firstWhere((e) => e.id == 'demo_exam');
    Widget opener(void Function(BuildContext) open) => Scaffold(
          body: Builder(
            builder: (ctx) => Center(
              child: FilledButton(key: const Key('ac'), onPressed: () => open(ctx), child: const Text('…')),
            ),
          ),
        );
    Future<void> tapOpener() async {
      await tester.tap(find.byKey(const Key('ac')));
      await settle();
    }

    await scene('45_toplu_form', const BatchFormsScreen(), () => {
          'ders': text(tr('Dersler (sınavlar)')),
          'sinif': text(tr('Sınıflar')),
          'yazdir': find.text(tr('Önizle ve yazdır')).last,
        });
    await scene('46_toplu_okut', opener((c) => showScanModeSheet(c, demoExam)), () => {
          'toplu': text(tr('Tüm sınıfları toplu okut')),
          'secerek': text(tr('Sınıfları seçerek okut')),
          'hatirla': text(tr('Seçimimi hatırla, bir daha sorma')),
        }, then: tapOpener);
    await scene('47_telefon_okut', const HomeScreen(), () => {
          'bilgisayar': text(tr('Bilgisayara okut')),
        }, then: () async => tester.tap(find.text(tr('Okut')).first));
    PhoneLinkScreen.debugPeers = [
      LanPeer('192.168.1.20', phoneLinkPort, store.school.teacher.isEmpty ? 'Netice' : store.school.teacher, demoExam.name),
    ];
    await scene('48_bilgisayara_okut', const PhoneLinkScreen(), () => {
          'pc': find.byType(ListTile).first,
          'elle': text(tr('Adresi elle yaz')),
        });
    PhoneLinkScreen.debugPeers = null;
    await scene('49_toplu_belge', const StudentBundleScreen(examId: 'demo_exam'), () => {
          'belge': text(tr('1. Hangi belgeler?')),
          'yazdir': text(tr('Yazdır')),
        });
    // Veliye gönder: örnek veli telefonları ve e-postaları.
    {
      final ids = [for (final r in store.resultsOf(store.examById('demo_exam')!)) r.sheet.studentId].whereType<String>().toList();
      for (final (i, id) in ids.indexed) {
        final k = store.students.indexWhere((s) => s.id == id);
        if (k < 0) continue;
        store.students[k] = store.students[k].copyWith(
          parentPhone: i % 4 == 3 ? '' : '0532 ${(100 + i * 7) % 900 + 100} ${10 + i} ${20 + i}',
          parentEmail: i % 2 == 0 ? 'veli${i + 1}@ornek.com' : '',
        );
      }
      if (ids.length > 1) {
        store.markParentSent('demo_exam', ids[0]);
        store.markParentSent('demo_exam', ids[1]);
      }
    }
    parentSendDebugMobile = true;
    await scene('59_veli', const ParentSendScreen(examId: 'demo_exam'), () => {
          'yol': find.textContaining(tr('Gönderim yolu: {0}', ['@@']).split('@@').first).first,
          'siradaki': find.textContaining(tr('Sıradaki: {0}', ['@@']).split('@@').first).first,
          'duzenle': text(tr('Mesajı düzenle')),
        });
    parentSendDebugMobile = null;
    ResultCodes.dirOverride ??= Directory.systemTemp.createTempSync('sonuc_kodlari');
    await scene('61_sonuclarim', const ResultsPublishScreen(examId: 'demo_exam'), () => {
          'anahtar': text(tr('Öğrenci sonucu neyle açsın?')),
          'onizle': text(tr('Önizle')),
          'yazdir': text(tr('Yazdır')),
        });
    await scene('62_telefonsuz_sonuc', const OfflineResultsScreen(examId: 'demo_exam'), () => {
          'kart': text(tr('Kod kartları')),
          'fis': text(tr('Kapalı sonuç fişi')),
          'liste': text(tr('Kodlu ilan listesi')),
        });
    await scene('58_sinav_menu', const ExamScreen(examId: 'demo_exam'), () => {
          'toplu': find.text(tr('Toplu belge çıktısı')).last,
          'classroom': find.text(tr("Classroom / Moodle'a aktar")).last,
          'tekrar': find.text(tr('Kişiye özel tekrar testi')).last,
          'telafi': find.text(tr('Eşdeğer telafi sınavı')).last,
        }, then: () async => tester.tap(find.byIcon(Icons.more_vert).first));
    // Okunamayan kâğıtlar: nedenler, ne yapmalı, tümünü yeniden oku.
    await tester.runAsync(() async {
      final gri = img.Image(width: 420, height: 594, numChannels: 3);
      img.fill(gri, color: img.ColorRgb8(236, 236, 232));
      final jpg = img.encodeJpg(gri, quality: 60);
      for (final (src, c) in [
        ('tarama_9A.pdf · s.4', ScanCause.blurry),
        ('tarama_9A.pdf · s.9', ScanCause.blurry),
        ('tarama_9A.pdf · s.12', ScanCause.faint),
        ('tarama_9A.pdf · s.15', ScanCause.cornersMissing),
        ('IMG_2041.jpg', ScanCause.tooDark),
      ]) {
        await store.addUnreadScan('demo_exam', src, tr(c.title), cause: c.name, jpeg: jpg);
      }
    });
    await scene('72_okunamayan', const UnreadScansScreen(), () => {
          'nedenler': find.text(tr('Neden okunamadı?')).first,
          'yeniden': find.text(tr(ScanCause.blurry.title)).first,
        });
    await scene('73_son_sinavlar', const HomeScreen(), () => {
          'baslik': find.text(tr('Son sınavlar')).first,
          'gorunum': find.byType(SegmentedButton<String>).first,
        }, then: () => scrollTo(find.text(tr('Son sınavlar')).first, center: 150));
    store.unreadScans.clear();

    // Kütüphane klasörleri: her konu için bir not klasörü.
    final topics = (d['konular'] as List).cast<String>();
    final folders = [for (final t in topics.take(3)) bank.addFolder(t, FolderKind.notes)];
    for (final (i, n) in bank.notes.toList().indexed) {
      if (i < 4) bank.moveNotes([n.id], folders[i % folders.length].id);
    }
    await scene('50_klasor', const LibraryScreen(initialTab: 1), () => {
          'klasor': text(topics.first),
          'ekle': fab(),
        });

    // Konudan sınava: kaynakçalı, öğretmenin adıyla not → tarzlı soru.
    final n3 = bank.noteById('n3')!;
    final n3Before = n3;
    bank.upsertNote(n3.copyWith(author: store.school.teacher, citeStyle: CitationStyle.apa, refs: [
      NoteRef(authors: 'Urone, P. P.; Hinrichs, R.', title: 'College Physics 2e', publisher: 'OpenStax, Rice University', year: '2022', url: 'https://openstax.org/details/books/college-physics-2e', kind: RefKind.book),
      NoteRef(authors: 'Encyclopaedia Britannica', title: 'Kinetic energy', publisher: 'Britannica', year: '2025', url: 'https://www.britannica.com/science/kinetic-energy', accessed: DateTime(2026, 12, 6)),
      NoteRef(authors: 'Khan Academy', title: 'Work and energy', publisher: 'Khan Academy', year: '2024', url: 'https://www.khanacademy.org/science/physics/work-and-energy', accessed: DateTime(2026, 12, 6)),
    ]));
    await scene('65_konudan_sinav', TopicToExamScreen(noteId: n3.id), () => {
          'not': text(tr('Değiştir')),
          'akis': text(tr('Bu nottan sınava')),
          'uret': text(tr('Bu nottan soru üret')),
        });
    await scene('66_yz_not', AiNoteScreen(topic: n3.topic, subject: n3.subject, grade: n3.grade), () => {
          'konu': find.text(tr('Konu')).first,
          'tur': text(tr('Not türü')),
          'yaz': find.byType(FilledButton).last,
        });
    await scene('67_yz_not_kaynak', AiNoteScreen(topic: n3.topic, subject: n3.subject, grade: n3.grade), () => {
          'web': text(tr('İnternette güvenilir kaynak ara')),
          'kendi': text(tr('Kendi kaynaklarınız (isteğe bağlı)')),
          'hazirlayan': text(tr('Hazırlayan')),
        }, then: () => scrollTo(find.text(tr('Kaynaklar')).first, center: 110));
    await scene('68_kaynakca', NoteViewScreen(noteId: n3.id), () => {
          'kaynakca': find.textContaining('${tr('Kaynakça')} (').last,
          'telif': text(copyrightLine(store.school.teacher)),
        }, then: () => scrollTo(find.textContaining('${tr('Kaynakça')} (').last, center: 280));
    await scene('69_soru_tarzi', AiQuestionsScreen(noteId: n3.id, initialDrafts: drafts), () => {
          'tarz': text(tr('Soru tarzı')),
          'bicim': text(tr('Soru biçimleri (isteğe bağlı)')),
        }, then: () => scrollTo(find.text(tr('Soru tarzı')).first, center: 100));
    await scene('71_sekilli_soru', AiQuestionsScreen(noteId: n3.id, initialDrafts: drafts), () => {
          'bloom': text(tr('Düşünme düzeyi (Bloom, isteğe bağlı)')),
          'sekil': text(tr('Şekil, grafik ve tablolu sorular')),
          'konu': text(tr('Hangi konudan sorulsun?')),
        }, then: () => scrollTo(find.text(tr('Düşünme düzeyi (Bloom, isteğe bağlı)')).first, center: 100));
    await scene('70_tarzlarim', const MyStyleEditor(), () => {
          'ad': text(tr('Tarzın adı')),
          'tarif': text(tr('Tarzınızı anlatın')),
          'ornek': text(tr('Örnek sorular (yapıştırın)')),
        });
    bank.upsertNote(n3Before);
    final logoIm = img.Image(width: 300, height: 300, numChannels: 4)..clear(img.ColorRgba8(0, 0, 0, 0));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 145, color: img.ColorRgb8(19, 37, 79));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 110, color: img.ColorRgb8(255, 255, 255));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 70, color: img.ColorRgb8(246, 182, 50));
    final logo = await tester.runAsync(() => bank.addLogo(Uint8List.fromList(img.encodePng(logoIm)), store.school.name));
    final k1 = bank.bookletById('k1')!;
    final k1Before = k1;
    bank.upsertBooklet(k1.copyWith(
        options: k1.options.copyWith(coverPage: true, coverDesign: CoverDesign.official, logoId: logo!.imageId)));
    await scene('51_logolar', const LibraryScreen(initialTab: 4), then: () async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await settle();
      }
    }, () => {
          'logo': text(store.school.name),
          'yukle': find.byType(FloatingActionButton).evaluate().isNotEmpty ? fab() : text(tr('Yeni yükle')),
        });
    await scene('52_kapak', BookletWizardScreen(booklet: bank.bookletById('k1')), () => {
          'kapak': text(tr('Kapak tasarımı')),
          'logo': text(tr('Kurum logosu')),
        }, then: () async {
          await tester.tap(find.text(tr('İleri')).last);
          await settle();
          await scrollTo(find.text(tr('Kapak tasarımı')).first, center: 160);
          for (var i = 0; i < 5; i++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
            await settle();
          }
        });
    bank.upsertBooklet(k1Before);
    await scene('53_zorluk_yuzde', const Scaffold(body: AutoPickSheet(used: {})), () => {
          'zorluk': text(tr('Zorluk dağılımı')),
          'dengeli': text(tr('Dengeli 30/50/20')),
          'sec': find.byType(FilledButton).last,
        }, then: () => scrollTo(find.text(tr('Dengeli 30/50/20')).first, center: 380));
    await scene('54_yazi_tipi', const SettingsScreen(), () => {
          'yazi': text(tr('Yazı tipi')),
          'boyut': text(tr('Yazı boyutu')),
        }, then: () => scrollTo(find.text(tr('Yazı tipi')).first, center: 160));
    await scene('60_rozet', const DocBadgesScreen(), () => {
          'ac': text(tr('Belgelerde mağaza rozetleri')),
          'yer': text(tr('Raporlar, karneler ve kitapçıklar')),
        });
    MusicService.instance.debugSetTracks(_tracks, playingIndex: 0, isPlaying: true);
    MusicService.instance.duration = Duration(seconds: _tracks.first.seconds);
    MusicService.instance.position = const Duration(minutes: 1, seconds: 12);
    MusicService.instance.createPlaylist(tr('Sabah çalışması'), trackIds: const ['m1', 'm3', 'm5']);
    await scene('55_muzik', const MusicScreen(), () => {
          'cal': tip(tr('Karışık çal')),
          'bul': text(tr('Telifsiz müzik bul')),
          'liste': text(tr('Yeni çalma listesi')),
        });
    MusicService.instance.debugSetTracks(const []);

    // 10. Netice Pro
    // Netice Pro ekranı: kampanyasız bir gün, deneme bitmiş.
    Campaign.debugNow = DateTime(2026, 10, 15);
    AppStore.proFreeOnThisPlatform = false;
    store.trialStart = DateTime.now().subtract(const Duration(days: 40));
    await tester.runAsync(() => ProService.instance.attach(store));
    Finder plan(String s) => find.ancestor(of: find.text(s), matching: find.byType(InkWell)).first;
    await scene('40_pro', const ProScreen(), () => {
          'pro': plan(tr('Pro · yıllık')),
          'yz': plan(tr('Pro + Yapay Zekâ · yıllık')),
          'donem': plan(tr('Sınav dönemi paketi')),
        }, then: () => scrollTo(find.text(tr('Pro · yıllık')).first, center: 220));
    await scene('41_pro_alt', const ProScreen(), () => {
          'ekpaket': find.textContaining(tr('Ek soru paketi · {0} soru', [200])).first,
          'okul': text(tr('Okul / zümre paketi')),
        }, then: () => scrollTo(find.text(tr('Okul / zümre paketi')).first, center: 420));
    await scene('42_okul', const SchoolOfferScreen(), () => {
          'fiyat': find.byType(Card).first,
          'sayi': find.byType(Slider).first,
          'teklif': find.byType(FilledButton).last,
        });

    File('${out.path}/hedefler.json').writeAsStringSync(const JsonEncoder.withIndent(' ').convert(targets));
    // Ağacı test bitmeden kaldır; kapanıştaki yeniden yerleşim sahte taşma uyarısı vermesin.
    await tester.pumpWidget(const SizedBox());
    debugDisableShadows = true;
  });
}

const _schoolName = {
  'en': 'Riverside High School',
  'az': 'Bakı 6 nömrəli tam orta məktəb',
  'de': 'Goethe-Gymnasium',
  'ar': 'مدرسة النور الثانوية',
  'es': 'IES Miguel de Cervantes',
  'ru': 'Школа № 57',
  'it': 'Liceo Galileo Galilei',
  'fr': 'Lycée Victor Hugo',
  'zh': '北京市第四中学',
  'ja': '桜ヶ丘高等学校',
  'pt': 'Escola Estadual Monteiro Lobato',
  'hi': 'केंद्रीय विद्यालय, लखनऊ',
  'id': 'SMA Negeri 8 Jakarta',
  'ko': '한빛고등학교',
};

const _city = {
  'en': 'London',
  'az': 'Bakı',
  'de': 'Berlin',
  'ar': 'القاهرة',
  'es': 'Madrid',
  'ru': 'Москва',
  'it': 'Bologna',
  'fr': 'Paris',
  'zh': '北京',
  'ja': '東京',
  'pt': 'São Paulo',
  'hi': 'लखनऊ',
  'id': 'Jakarta',
  'ko': '서울',
};

const _tracks = [
  MusicTrack(id: 'm1', title: 'Für Elise', composer: 'Ludwig van Beethoven', file: 'm1.mp3', seconds: 176, kind: 'bati'),
  MusicTrack(id: 'm2', title: 'Eine kleine Nachtmusik', composer: 'Wolfgang Amadeus Mozart', file: 'm2.mp3', seconds: 342, kind: 'bati'),
  MusicTrack(id: 'm3', title: 'Clair de lune', composer: 'Claude Debussy', file: 'm3.mp3', seconds: 301, kind: 'bati'),
  MusicTrack(id: 'm4', title: 'Gymnopédie No. 1', composer: 'Erik Satie', file: 'm4.mp3', seconds: 205, kind: 'bati'),
  MusicTrack(id: 'm5', title: 'Hicaz taksim', composer: 'Geleneksel', file: 'm5.mp3', seconds: 188, kind: 'turk'),
  MusicTrack(id: 'm6', title: 'Hüseyni saz semaisi', composer: 'Geleneksel', file: 'm6.mp3', seconds: 240, kind: 'turk'),
];
