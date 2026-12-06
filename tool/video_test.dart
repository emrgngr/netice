// Rehber videosu için ekran görüntüleri ve işaret konumları.
// flutter test tool/video_test.dart --dart-define=LANG_SHOT=tr
// Çıktı: build/video/frames/<dil>/<sahne>.png ve hedefler.json
// (hedefler 360x760 mantıksal koordinatta: x, y, genişlik, yükseklik).
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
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
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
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
import 'package:netice/ui/race_screen.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/ad_slot.dart' show AdQr;
import 'package:netice/bank/online_items.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/ui/bank/question_editor_screen.dart';
import 'package:netice/ui/batch_forms_screen.dart';
import 'package:netice/ui/bulk_scan_ui.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/music_screen.dart';
import 'package:netice/ui/doc_badges_screen.dart';
import 'package:netice/ui/parent_send_screen.dart';
import 'package:netice/ui/offline_results_screen.dart';
import 'package:netice/ui/results_publish_screen.dart';
import 'package:netice/core/result_codes.dart';
import 'package:netice/core/report.dart';
import 'package:netice/core/results_inbox.dart';
import 'package:netice/core/results_publish.dart';
import 'package:netice/reports/result_slips_pdf.dart';
import 'package:netice/ui/results_inbox_screen.dart';
import 'package:netice/ui/phone_link_screen.dart';
import 'package:netice/ui/student_bundle_screen.dart';
import 'package:image/image.dart' as img;
import 'package:netice/ui/exam_settings_screen.dart';
import 'package:netice/ui/compare_screen.dart';
import 'package:netice/ui/general_stats_screen.dart';
import 'package:netice/ui/grade_scale_screen.dart';
import 'package:netice/ui/pro_screen.dart';
import 'package:netice/ui/school_offer_screen.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/onboarding_screen.dart';
import 'package:netice/core/models.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/school_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/widgets.dart';
import 'package:netice/ui/splash_screen.dart';
import 'package:netice/ui/student_detail_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/students_screen.dart';
import 'package:netice/ui/theme.dart';

import 'guide_bank.dart';

Future<void> _fonts(String lang) async {
  Future<void> load(String family, List<String> files) async {
    final l = FontLoader(family);
    for (final f in files) {
      l.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await l.load();
  }

  final special = switch (lang) {
    'ar' => 'assets/pdf_fonts/NotoSansArabic-Regular.ttf',
    'zh' => 'assets/pdf_fonts/NotoSansSC-Regular.ttf',
    'ja' => 'assets/pdf_fonts/NotoSansJP-Regular.ttf',
    'ru' => 'assets/pdf_fonts/NotoSans-Regular.ttf',
    'hi' => 'assets/pdf_fonts/NotoSansDevanagari-Regular.ttf',
    'ko' => 'assets/pdf_fonts/NotoSansKR-Regular.ttf',
    _ => null,
  };
  await load(
    'PlusJakartaSans',
    special != null
        ? [special]
        : [
            for (final w in ['400Regular', '500Medium', '600SemiBold', '700Bold', '800ExtraBold'])
              'assets/fonts/PlusJakartaSans_$w.ttf',
          ],
  );
  // Not sistemi ekranındaki ülke adları için yedek yazı tipleri.
  for (final f in [
    ('FbNoto', 'NotoSans-Regular'),
    ('FbArabic', 'NotoSansArabic-Regular'),
    ('FbHI', 'NotoSansDevanagari-Regular'),
    ('FbKR', 'NotoSansKR-Regular'),
    ('FbJP', 'NotoSansJP-Regular'),
    ('FbSC', 'NotoSansSC-Regular'),
  ]) {
    await load(f.$1, ['assets/pdf_fonts/${f.$2}.ttf']);
  }
  await load('ReportSerif', ['assets/pdf_fonts/LiberationSerif-Regular.ttf', 'assets/pdf_fonts/LiberationSerif-Bold.ttf']);
  await load('MaterialIcons', [
    const String.fromEnvironment(
      'ICON_FONT',
      defaultValue: '/opt/sdk/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ),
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
  testWidgets('rehber videosu kareleri', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    debugDisableShadows = false;
    await tester.runAsync(() => _fonts(lang));
    L10n.use(lang);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('video');
    await tester.runAsync(() => store.load(dir: dir));
    final bank = BankStore.instance;
    await tester.runAsync(() async {
      await bank.load(dir: dir);
      await seedGuideBank(bank, lang);
    });
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    // Reklam ve "reklamınız olsun" kartları videoya girmesin.
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    MusicService.testMode = true;

    const size = Size(360, 760);
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 72, bottom: 72);
    tester.view.viewPadding = tester.view.padding;
    final out = Directory('build/video/frames/$lang')..createSync(recursive: true);
    final targets = <String, List<List<double>>>{};

    Future<void> capture(String name) async {
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
        final img = await b.toImage(pixelRatio: 3);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        File('${out.path}/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
      });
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
              locale: L10n.locale,
              supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              home: w,
            ),
          ),
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> settle() async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    void mark(String name, List<Finder> finders) {
      targets[name] = [
        for (final f in finders)
          if (f.evaluate().isNotEmpty)
            (() {
              final r = tester.getRect(f.first);
              return [r.left, r.top, r.width, r.height];
            })(),
      ]..removeWhere((r) => r[1] < 40 || r[1] + r[3] > 740);
    }

    Future<void> scene(String name, Widget w, List<Finder> Function() finders, {Future<void> Function()? then}) async {
      // ignore: avoid_print
      print('SAHNE $name');
      await mount(w);
      if (then != null) {
        await then();
        await settle();
      }
      mark(name, finders());
      await capture(name);
    }

    // Açılış animasyonu: 24 kare.
    for (var i = 0; i < 24; i++) {
      await mount(SplashScreen(next: const SizedBox(), night: false, freezeAt: i / 23));
      await capture('00_acilis_${i.toString().padLeft(2, '0')}');
    }

    Finder text(String s) => find.text(s);
    Finder tip(String s) => find.byTooltip(s);

    await scene('01_tanitim', const OnboardingScreen(), () => [find.textContaining(tr('Devam'))]);
    await scene('02_ana', const HomeScreen(), () => [tip(tr('Yeni sınav')), text(tr('Okut')), text(tr('Öğrenci, sınav, soru ya da özellik arayın'))]);
    await scene(
      '03_siniflar',
      const Scaffold(body: StudentsScreen(embedded: true)),
      () => [text(tr('Excel / PDF aktar')), text(tr('Öğrenci ekle'))],
    );
    await scene(
      '04_yeni_sinav',
      const NewExamScreen(),
      () => [find.byType(NumberStepper), find.text(tr('Sınavı kaydet'))],
    );
    await scene(
      '05_form_yazdir',
      const ExamScreen(examId: 'demo_exam'),
      () => [text(tr('Form yazdır'))],
      then: () async => tester.tap(
        find.byType(PopupMenuButton<Object>).evaluate().isNotEmpty
            ? find.byType(PopupMenuButton<Object>)
            : find.byIcon(Icons.more_vert).first,
      ),
    );
    await scene('06_okut', const ExamScreen(examId: 'demo_exam'), () => [find.byType(FloatingActionButton)]);
    await scene('07_okut_ekrani', const ScanScreen(examId: 'demo_exam'), () => [find.byType(FilledButton)]);
    await scene('08_sonuclar', const ExamScreen(examId: 'demo_exam'), () => [find.byType(ListTile)]);
    await scene(
      '09_analiz',
      const ExamScreen(examId: 'demo_exam'),
      () => [text(tr('Sınav raporu')), text(tr('Öğrenci karnesi'))],
      then: () async =>
          tester.tap(find.descendant(of: find.byType(TabBar), matching: find.textContaining(tr('Analiz')))),
    );
    await scene(
      '10_ogrenci',
      const StudentDetailScreen(studentId: 'demo_5'),
      () => [find.textContaining(tr('Destek gerekebilir'))],
    );
    // Kurum bilgileri: Türkçede resmi başlık sırası (Valilik > Millî Eğitim >
    // okul), diğer dillerde o ülkenin biçimi.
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
    await scene(
      '11_kurum',
      const SchoolScreen(),
      () => [
        if (lang == 'tr') ...[
          text(tr('Okul adı')),
          text('ANKARA VALİLİĞİ'),
        ] else ...[
          text(tr('Kurum türü')),
          text(_schoolName[lang] ?? 'Riverside High School'),
        ],
      ],
      then: () async {
        if (lang == 'tr') await tester.drag(find.byType(Scrollable).first, const Offset(0, -330));
      },
    );
    await scene(
      '12_ayarlar',
      const SettingsScreen(),
      () => [text(tr('Uygulama dili')), text(tr('Yedeği dosyaya kaydet'))],
    );
    // Kütüphane: soru bankası, notlar ve kitapçık (bölüm videosu "library").
    Finder fab() => find.byType(FloatingActionButton);
    await scene('12_kutuphane', const LibraryScreen(),
        () => [find.textContaining(tr('Kolay')).first, fab()]);
    await scene('k_soru_kes', CropImportScreen(pages: [DocPage(guidePage(guideBankData(lang)), 900, 1270)]),
        () => [find.byType(RectSelector), text(tr('Doğru cevap'))], then: () async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await settle();
      }
      final r = tester.getRect(find.descendant(of: find.byType(RectSelector), matching: find.byType(Image)).first);
      final from = Offset(r.left + r.width * 0.03, r.top + r.height * 0.075);
      final to = Offset(r.left + r.width * 0.96, r.top + r.height * 0.34);
      final g = await tester.startGesture(from);
      for (var i = 1; i <= 8; i++) {
        await g.moveTo(Offset.lerp(from, to, i / 8)!);
        await tester.pump(const Duration(milliseconds: 16));
      }
      await g.up();
    });
    await scene('k_soru_yaz', QuestionEditorScreen(question: bank.questionById('bq3')),
        () => [text(tr('Çoktan seçmeli')), text(tr('Görsel ekle')), text(tr('Şıklar'))]);
    await scene('k_notlar', const LibraryScreen(initialTab: 1),
        () => [find.byType(ChoiceChip).at(1), fab()]);
    await scene('k_sihirbaz', BookletWizardScreen(booklet: bank.bookletById('k1')),
        () => [text(tr('Bankadan seç')), text(tr('Otomatik seç'))]);
    await scene('k_kitapcik_turu', BookletWizardScreen(booklet: bank.bookletById('k1')),
        () => [text(tr('Kitapçık sayısı')), text(tr('Şıkları karıştır'))], then: () async {
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text(tr('İleri')).last);
        await settle();
      }
    });
    await scene('k_banka_analiz', const LibraryScreen(initialTab: 3),
        () => [text(tr('Zorluk dağılımı')), text(tr('Konu kapsamı'))]);
    // Kılavuz bölüm videoları için ek sahneler (tool/video/kilavuz.json).
    Future<void> reveal(Finder f, {double dy = -160, bool lazy = false}) async {
      // lazy: hedef henüz çizilmemiş olabilir (uzun liste), yine de kaydır.
      if (!lazy && f.evaluate().isEmpty) return;
      try {
        await tester.dragUntilVisible(f, find.byType(Scrollable).first, Offset(0, dy));
        await settle();
        // Hedefi ekranın ortasına doğru getir.
        final y = tester.getRect(f.first).top;
        if (y > 380) await tester.drag(find.byType(Scrollable).first, Offset(0, -(y - 300)));
      } catch (_) {}
    }

    await scene(
      'k_sinav_ayar',
      const ExamSettingsScreen(examId: 'demo_exam'),
      () => [text(tr('Tam puan')), text(tr('Kitapçık türü')), text(tr('Klasik (yazılı) sorular'))],
      then: () async => tester.drag(find.byType(Scrollable).first, const Offset(0, -200)),
    );
    await scene(
      'k_sablon',
      const SettingsScreen(),
      () => [text(tr('Başka firma formları'))],
      then: () => reveal(text(tr('Başka firma formları'))),
    );
    await scene('k_donem', const TermScreen(), () => [find.byType(Checkbox), find.byType(FilledButton)]);
    await scene(
      'k_yedek',
      const SettingsScreen(),
      () => [text(tr('Yedeği dosyaya kaydet')), text(tr('Yedekten geri yükle'))],
      then: () => reveal(text(tr('Yedeği dosyaya kaydet'))),
    );
    // Nottan soru üretme ve çocuk kitapçığı (bölüm videosu "library").
    final drafts = [for (final id in ['bq5', 'bq6', 'bq7']) bank.questionById(id)].whereType<BankQuestion>().toList();
    await scene('k_yz_soru', AiQuestionsScreen(noteId: 'n3', initialDrafts: drafts),
        () => [text(tr('Çocuklar için (ilkokul)')), find.byType(FilledButton).first, text(tr('Öneriler'))],
        then: () => reveal(text(tr('Çocuklar için (ilkokul)')), dy: -200));
    // Konudan sınava (bölüm videosu "library"): kaynakçalı, öğretmenin adıyla not ve tarzlı soru.
    final n3 = bank.noteById('n3')!;
    final n3Before = n3;
    bank.upsertNote(n3.copyWith(author: store.school.teacher, citeStyle: CitationStyle.apa, refs: [
      NoteRef(authors: 'Urone, P. P.; Hinrichs, R.', title: 'College Physics 2e', publisher: 'OpenStax, Rice University', year: '2022', url: 'https://openstax.org/details/books/college-physics-2e', kind: RefKind.book),
      NoteRef(authors: 'Encyclopaedia Britannica', title: 'Kinetic energy', publisher: 'Britannica', year: '2025', url: 'https://www.britannica.com/science/kinetic-energy', accessed: DateTime(2026, 12, 6)),
      NoteRef(authors: 'Khan Academy', title: 'Work and energy', publisher: 'Khan Academy', year: '2024', url: 'https://www.khanacademy.org/science/physics/work-and-energy', accessed: DateTime(2026, 12, 6)),
    ]));
    await scene('k_konudan_sinav', TopicToExamScreen(noteId: n3.id),
        () => [text(tr('Değiştir')), text(tr('Bu nottan sınava')), text(tr('Bu nottan soru üret'))]);
    await scene('k_yz_not', AiNoteScreen(topic: n3.topic, subject: n3.subject, grade: n3.grade),
        () => [text(tr('Konu')), text(tr('Not türü')), text(tr('İnternette güvenilir kaynak ara'))]);
    await scene('k_kaynakca', NoteViewScreen(noteId: n3.id),
        () => [find.textContaining('${tr('Kaynakça')} ('), text(copyrightLine(store.school.teacher))],
        then: () => reveal(find.textContaining('${tr('Kaynakça')} ('), dy: -300));
    await scene('k_soru_tarzi', AiQuestionsScreen(noteId: n3.id, initialDrafts: drafts),
        () => [text(tr('Soru tarzı')), text(tr('Şekil, grafik ve tablolu sorular')), text(tr('Hangi konudan sorulsun?'))],
        then: () => reveal(text(tr('Soru tarzı')), dy: -200));
    await scene('k_tarzlarim', const MyStyleEditor(),
        () => [text(tr('Tarzın adı')), text(tr('Tarzınızı anlatın')), text(tr('Örnek sorular (yapıştırın)'))]);
    bank.upsertNote(n3Before);
    // Uzun sınav (160 soru) ve MEBİ / ÖSYM denemesi (bölüm videosu "exam").
    await scene('k_uzun_sinav', const NewExamScreen(), () => [
          find.byType(NumberStepper),
          text(tr('100\'den çok soruda form, daha küçük dairelerle 5 sütun hâlinde basılır (en fazla {0} soru). Ad soyad ve kimlik alanları bu formda yer almaz.',
              [FormLayout.maxQuestions])),
        ], then: () async {
      await tester.enterText(find.descendant(of: find.byType(NumberStepper), matching: find.byType(TextField)).first, '160');
      await settle();
      FocusManager.instance.primaryFocus?.unfocus();
      await settle();
    });
    if (lang == 'tr') {
      await scene('k_resmi_sinav', const OfficialExamScreen(),
          () => [text(tr('MEB · LGS')), text(tr('MEBİ\'yi aç')), text(tr('ÖSYM kitapçıkları'))]);
    }
    await scene('k_cocuk', BookletWizardScreen(booklet: bank.bookletById('k1')),
        () => [text(tr('Çocuk / İlkokul')), text(tr('Renk teması'))], then: () async {
      await tester.tap(find.text(tr('İleri')).last);
      await settle();
      await tester.tap(find.text(tr('Çocuk / İlkokul')).last);
      await settle();
      await tester.tap(find.text(KidTheme.space.label).last);
    });
    // Çocuk raporları: örnek sınav bu sahne için çocuk görünümüne alınır
    // (kaydedilmeden; liste doğrudan değiştirilir).
    final demoAt = store.exams.indexWhere((e) => e.id == 'demo_exam');
    final demo = store.exams[demoAt];
    store.exams[demoAt] = demo.copyWith(kidReports: true, kidTheme: KidTheme.space);
    await scene('k_cocuk_rapor', const ExamScreen(examId: 'demo_exam'),
        () => [text(tr('Öğrenci karnesi')), text(tr('Tebrik belgeleri'))],
        then: () => tester.tap(find.descendant(of: find.byType(TabBar), matching: find.text(tr('Analiz')))));
    store.exams[demoAt] = demo;
    // Sınıf sınıf analiz ve genel istatistik (bölüm videosu "report").
    await scene('k_sinif_analiz', const CompareScreen(),
        () => [find.byType(FilterChip), text(tr('Öne çıkanlar')), tip(tr('PDF rapor'))],
        then: () async {
          await reveal(find.text(tr('Öne çıkanlar')), lazy: true);
          // Sınav seçimi de görünsün: biraz geri kaydır.
          await tester.drag(find.byType(Scrollable).first, const Offset(0, 220));
        });
    await scene('k_genel_istatistik', const GeneralStatsScreen(),
        () => [find.byType(ChoiceChip), find.textContaining(tr('GENEL BAŞARI')), tip(tr('PDF rapor'))]);
    // Not sistemi (bölüm videosu "report").
    await scene('k_not_sistemi', const GradeScaleScreen(),
        () => [text(tr('Hazır sistemler')), text(tr('Kendim yazacağım')), text(tr('Düzeyler'))],
        then: () => reveal(text(tr('Kendim yazacağım'))));
    // Silme ve düzeltme (bölüm videosu "fix").
    Future<void> toSelect() async {
      for (var i = 0; i < 8 && find.text(tr('Seç ve sil')).evaluate().isEmpty; i++) {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -250));
        await settle();
      }
      await reveal(find.text(tr('Seç ve sil')));
    }
    await scene('k_sec_sil', const HomeScreen(), () => [text(tr('Seç ve sil'))], then: toSelect);
    await scene('k_secildi', const HomeScreen(),
        () => [find.byIcon(Icons.check_rounded), tip(tr('Tümünü seç')), tip(tr('Seçilenleri sil (Delete)'))], then: () async {
      await toSelect();
      await tester.tap(find.text(tr('Seç ve sil')).first);
      await settle();
      await tester.tap(find.text(tr('Fizik Quiz 1 (örnek)')).first);
    });
    await scene('k_okuma_sil', const ExamScreen(examId: 'demo_exam'), () => [text(tr('Bu okumayı sil'))], then: () async {
      // Sonuç satırları artık kart: üçüncü öğrencinin adına dokunulur.
      final ids = [for (final r in store.resultsOf(store.examById('demo_exam')!)) r.sheet.studentId].whereType<String>().toList();
      final name = find.text(store.studentById[ids[ids.length > 2 ? 2 : 0]]!.fullName);
      await reveal(name);
      await tester.tap(name.first);
    });
    // 1.0.5 ve sonrası yeni özellikler.
    final demoExam = store.exams.firstWhere((e) => e.id == 'demo_exam');
    Widget opener(void Function(BuildContext) open) => Scaffold(
          body: Builder(
            builder: (ctx) => Center(
              child: FilledButton(key: const Key('ac'), onPressed: () => open(ctx), child: const Text('…')),
            ),
          ),
        );
    await scene('k_toplu_form', const BatchFormsScreen(),
        () => [text(tr('Dersler (sınavlar)')), text(tr('Sınıflar')), text(tr('Önizle ve yazdır'))]);
    await scene('k_toplu_okut', opener((c) => showScanModeSheet(c, demoExam)),
        () => [text(tr('Tüm sınıfları toplu okut')), text(tr('Sınıfları seçerek okut'))], then: () async {
      await tester.tap(find.byKey(const Key('ac')));
      await settle();
    });
    await scene('k_telefon_okut', const HomeScreen(), () => [text(tr('Bilgisayara okut'))],
        then: () async => tester.tap(find.text(tr('Okut')).first));
    PhoneLinkScreen.debugPeers = [
      LanPeer('192.168.1.20', phoneLinkPort, store.school.teacher.isEmpty ? 'Netice' : store.school.teacher, demoExam.name),
    ];
    await scene('k_bilgisayara_okut', const PhoneLinkScreen(), () => [find.byType(ListTile).first]);
    PhoneLinkScreen.debugPeers = null;
    await scene('k_sinav_menu', const ExamScreen(examId: 'demo_exam'),
        () => [text(tr('Toplu belge çıktısı')), text(tr("Classroom / Moodle'a aktar")), text(tr('Kişiye özel tekrar testi'))],
        then: () async => tester.tap(find.byIcon(Icons.more_vert).first));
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
    await scene('k_veli', const ParentSendScreen(examId: 'demo_exam'), () => [
          find.textContaining(tr('Gönderim yolu: {0}', ['@@']).split('@@').first),
          find.textContaining(tr('Sıradaki: {0}', ['@@']).split('@@').first),
          text(tr('Mesajı düzenle')),
        ]);
    parentSendDebugMobile = null;
    ResultCodes.dirOverride ??= Directory.systemTemp.createTempSync('sonuc_kodlari');
    await scene('k_sonuclarim', const ResultsPublishScreen(examId: 'demo_exam'), () => [
          text(tr('Öğrenci sonucu neyle açsın?')),
          text(tr('Önizle')),
          text(tr('Yazdır')),
        ]);
    await scene('k_telefonsuz_sonuc', const OfflineResultsScreen(examId: 'demo_exam'), () => [
          text(tr('Kod kartları')),
          text(tr('Kapalı sonuç fişi')),
          text(tr('Kodlu ilan listesi')),
        ]);
    // Öğrencinin gördüğü ekranlar: Sonuçlarım listesi, açılan sonuç, sonuç köşesi, akıllı tahta.
    {
      final exam = store.examById('demo_exam')!;
      final results = store.resultsOf(exam).where((r) => store.studentById[r.sheet.studentId] != null).toList();
      final report = ExamReport.build(exam, results);
      ResultsInbox.dirOverride ??= Directory.systemTemp.createTempSync('sonuc_kutu');
      final codes = (await tester.runAsync(
          () => ResultCodes.instance.codesFor(exam.id, [for (final r in results) r.sheet.studentId!])))!;
      final items = [
        for (final r in results)
          SlipItem(
            store.studentById[r.sheet.studentId]!,
            codes[r.sheet.studentId]!,
            buildResultPayload(
                exam: exam,
                result: r,
                student: store.studentById[r.sheet.studentId]!,
                report: report,
                school: store.reportSchool,
                options: const ResultShareOptions(rank: true),
                language: lang),
          ),
      ];
      await tester.runAsync(() async {
        for (final it in items.take(2)) {
          await ResultsInbox.instance.add(SavedResult(
              link: 'https://neticeoptik.com/sonuc#AX${it.code}', secret: '1', data: it.data, added: DateTime.now()));
        }
      });
      await scene('k_sonuc_liste', const ResultsInboxScreen(), () => [find.byType(Card)]);
      await scene(
          'k_sonuc_ac',
          Scaffold(
              appBar: AppBar(title: Text(tr('Sonuçlarım'))),
              body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: ResultView(data: items.first.data))),
          () => []);
      final kiosk = ResultKioskScreen(
          title: tr('Sonuç köşesi'), examTitle: '${exam.name} · ${exam.className}', items: items, seconds: 60, board: false, exitPin: '');
      await scene('k_sonuc_kosesi', kiosk, () => [find.byType(FilledButton)]);
      await scene('k_sonuc_kosesi_ac', kiosk, () => [], then: () async {
        for (final ch in items.first.code.split('')) {
          final b = find.widgetWithText(FilledButton, ch);
          if (b.evaluate().isEmpty) continue;
          await tester.tap(b.first, warnIfMissed: false);
          await tester.pump();
        }
      });
      final board = ResultKioskScreen(
          title: tr('Akıllı tahta'), examTitle: '${exam.name} · ${exam.className}', items: items, seconds: 15, board: true, exitPin: '');
      await scene('k_akilli_tahta', board, () => [], then: () async {
        for (final ch in items[1].code.split('')) {
          final b = find.widgetWithText(FilledButton, ch);
          if (b.evaluate().isEmpty) continue;
          await tester.tap(b.first, warnIfMissed: false);
          await tester.pump();
        }
      });
      // Sınıf görünümü geniş tahta için tasarlandı: yatay ekran olarak, ortada küçültülmüş gösterilir.
      await scene(
          'k_tahta_sinif',
          ColoredBox(
            color: const Color(0xFF0B1430),
            child: Center(
              child: FittedBox(
                child: SizedBox(
                  width: 1366,
                  height: 768,
                  child: MediaQuery(
                    data: const MediaQueryData(size: Size(1366, 768)),
                    child: ClassBoardScreen(exam: exam, items: items, exitPin: ''),
                  ),
                ),
              ),
            ),
          ),
          () => []);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 70));
    }
    await scene('k_toplu_belge', const StudentBundleScreen(examId: 'demo_exam'),
        () => [text(tr('1. Hangi belgeler?')), text(tr('Yazdır'))]);
    final topics = (guideBankData(lang)['konular'] as List).cast<String>();
    final folders = [for (final t in topics.take(3)) bank.addFolder(t, FolderKind.notes)];
    for (final (i, n) in bank.notes.toList().indexed) {
      if (i < 4) bank.moveNotes([n.id], folders[i % folders.length].id);
    }
    await scene('k_klasor', const LibraryScreen(initialTab: 1), () => [text(topics.first), fab()]);
    await scene('k_zorluk_yuzde', const Scaffold(body: AutoPickSheet(used: {})),
        () => [text(tr('Zorluk dağılımı')), text(tr('Dengeli 30/50/20'))],
        then: () => reveal(text(tr('Dengeli 30/50/20')), dy: -200, lazy: true));
    final logoIm = img.Image(width: 300, height: 300, numChannels: 4)..clear(img.ColorRgba8(0, 0, 0, 0));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 145, color: img.ColorRgb8(19, 37, 79));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 110, color: img.ColorRgb8(255, 255, 255));
    img.fillCircle(logoIm, x: 150, y: 150, radius: 70, color: img.ColorRgb8(246, 182, 50));
    final logo = await tester.runAsync(() => bank.addLogo(Uint8List.fromList(img.encodePng(logoIm)), store.school.name));
    final k1 = bank.bookletById('k1')!;
    bank.upsertBooklet(k1.copyWith(
        options: k1.options.copyWith(coverPage: true, coverDesign: CoverDesign.official, logoId: logo!.imageId)));
    await scene('k_kapak', BookletWizardScreen(booklet: bank.bookletById('k1')),
        () => [text(tr('Kapak tasarımı')), text(tr('Kurum logosu'))], then: () async {
      await tester.tap(find.text(tr('İleri')).last);
      await settle();
      await reveal(text(tr('Kapak tasarımı')), dy: -200, lazy: true);
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await settle();
      }
    });
    bank.upsertBooklet(k1);
    await scene('k_logolar', const LibraryScreen(initialTab: 4), () => [text(store.school.name)], then: () async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await settle();
      }
    });
    await scene('k_yazi_tipi', const SettingsScreen(), () => [text(tr('Yazı tipi')), text(tr('Yazı boyutu'))],
        then: () => reveal(text(tr('Yazı tipi')), dy: -200));
    await scene('k_rozet', const DocBadgesScreen(),
        () => [text(tr('Belgelerde mağaza rozetleri')), text(tr('Raporlar, karneler ve kitapçıklar'))]);
    MusicService.instance.debugSetTracks(_tracks, playingIndex: 0, isPlaying: true);
    MusicService.instance.duration = Duration(seconds: _tracks.first.seconds);
    MusicService.instance.position = const Duration(minutes: 1, seconds: 12);
    MusicService.instance.createPlaylist(tr('Sabah çalışması'), trackIds: const ['m1', 'm3', 'm5']);
    await scene('k_muzik', const MusicScreen(), () => [tip(tr('Karışık çal')), text(tr('Telifsiz müzik bul')), text(tr('Yeni çalma listesi'))]);
    MusicService.instance.debugSetTracks(const []);

    // Netice Pro (bölüm videosu "pro"): kampanyasız bir gün, deneme bitmiş.
    Campaign.debugNow = DateTime(2026, 10, 15);
    AppStore.proFreeOnThisPlatform = false;
    store.trialStart = DateTime.now().subtract(const Duration(days: 40));
    await tester.runAsync(() => ProService.instance.attach(store));
    Finder plan(String s) => find.ancestor(of: find.text(s), matching: find.byType(InkWell));
    await scene('k_pro', const ProScreen(),
        () => [plan(tr('Pro · yıllık')), plan(tr('Pro + Yapay Zekâ · yıllık')), plan(tr('Sınav dönemi paketi'))],
        then: () => reveal(find.text(tr('Pro · yıllık')), lazy: true));
    await scene('k_pro_alt', const ProScreen(),
        () => [find.textContaining(tr('Ek soru paketi · {0} soru', [200])), text(tr('Okul / zümre paketi'))],
        then: () => reveal(find.text(tr('Okul / zümre paketi')), dy: -300, lazy: true));
    await scene('k_okul', const SchoolOfferScreen(), () => [find.byType(Card).first, find.byType(FilledButton).last]);
    // Yarışma başlat (Akademi 14. bölüm): sorular notlara bağlanır, kaynak görünür.
    // Ücretsiz sürüm (deneme bitmiş): katılımcı sınırı 10, büyük sayılarda PRO etiketi.
    {
      final gb = guideBankData(lang);
      final rTopics = (gb['konular'] as List).cast<String>();
      String firstSentence(String body) {
        final t = body.replaceAll('\n', ' ').trim();
        final m = RegExp(r'^.+?[.!?。！？।](\s|$)').firstMatch(t);
        return (m?.group(0) ?? t).trim();
      }
      for (final q in bank.questions.toList()) {
        final note = bank.notes.where((n) => n.topic == q.topic).firstOrNull;
        if (note == null) continue;
        bank.upsertQuestion(q.copyWith(
          noteId: note.id,
          source: note.title,
          sourceSection: q.topic,
          sourceQuote: firstSentence(note.body),
        ));
      }
      final rIds = [for (final q in bank.questions) if (q.type != QuestionType.open) q.id];
      final rQs = [for (final id in rIds) bank.questionById(id)!];
      final rTitle = '${gb['ders']} · ${rTopics.first}';
      // Takma adlar benzersiz olmalı (aynı adlı öğrenciler olabilir).
      final nicks = <String>[];
      for (final st in store.students) {
        final nk = OnlineExamSession.cleanNick(st.firstName);
        if (nk.isNotEmpty && !nicks.any((x) => x.toLowerCase() == nk.toLowerCase())) nicks.add(nk);
        if (nicks.length == 14) break;
      }
      final hostNick = nicks.isEmpty ? 'Ela' : nicks.removeAt(0);
      var rNow = DateTime(2026, 12, 2, 20, 0);
      OnlineExamSession race({bool started = true, bool host = false, bool ended = false}) {
        final (exam, items) = buildStudyRace(rQs, bank, name: rTitle, date: rNow);
        final rs = OnlineExamSession(
          exam: exam,
          students: const [],
          items: items,
          race: true,
          settings: OnlineExamSettings.race.copyWith(shuffleQuestions: false, shuffleChoices: false),
          roomCode: '615204',
          random: math.Random(4),
          clock: () => rNow,
        );
        final rnd = math.Random(9);
        for (var i = 0; i < nicks.length; i++) {
          rs.join(code: '615204', number: '', device: 'd$i', name: nicks[i]);
        }
        if (host) rs.join(code: '615204', number: '', device: 'host', name: hostNick);
        if (started) {
          rs.start();
          rNow = rNow.add(const Duration(minutes: 5, seconds: 40));
          for (final seat in rs.seats.values.where((x) => x.device != 'host')) {
            final skill = 0.35 + rnd.nextDouble() * 0.6;
            final n = rnd.nextInt(3) == 0 ? items.length : 3 + rnd.nextInt(items.length - 3);
            for (var v = 0; v < n; v++) {
              final m = seat.order[v];
              final it = items[m];
              final good = rnd.nextDouble() < skill;
              if (it.open) {
                rs.answer(seat.token, v, const [], text: good ? it.answerText : '?');
              } else {
                final right = exam.questions[m].correct.first;
                rs.answer(seat.token, v, [good ? right : (right + 1) % it.choiceCount]);
              }
            }
            seat.lastSeen = rNow;
            if (n == items.length) {
              seat.submittedAt = rNow.subtract(Duration(seconds: rnd.nextInt(90)));
              seat.how = 'student';
            }
          }
        }
        if (ended) rs.endAll();
        return rs;
      }

      final rNote = bank.notes.firstWhere((n) => bank.questions.any((q) => q.noteId == n.id));
      await scene('y_giris', NoteViewScreen(noteId: rNote.id), () => [text(tr('Yarışma başlat'))],
          then: () => reveal(text(tr('Yarışma başlat')), dy: -200, lazy: true));
      await scene('y_kurulum', RaceScreen(questionIds: rIds, title: rTitle),
          () => [text(tr('Yarışma başlat')), find.byType(FilterChip).first]);
      await scene('y_ayarlar', RaceScreen(questionIds: rIds, title: rTitle),
          () => [text(tr('En çok kaç kişi katılsın?')), text(tr('Yarışmayı aç, katılımcıları davet et'))],
          then: () => reveal(text(tr('Yarışmayı aç, katılımcıları davet et')), dy: -300, lazy: true));
      rNow = DateTime(2026, 12, 2, 20, 0);
      await scene('y_davet', RaceScreen(questionIds: rIds, debugSession: race(started: false), debugUrl: 'http://192.168.43.1:47830'),
          () => [find.byType(AdQr), find.textContaining('615 204')]);
      rNow = DateTime(2026, 12, 2, 20, 0);
      final hs = race(host: true);
      final hTok = hs.seats.values.firstWhere((x) => x.device == 'host').token!;
      final m0 = hs.seats.values.firstWhere((x) => x.device == 'host').order[0];
      hs.answer(hTok, 0, [(hs.exam.questions[m0].correct.first + 1) % hs.items[m0].choiceCount]);
      await scene('y_cevap', RacePlayScreen(session: hs, token: hTok), () => [find.byType(RaceFeedback), text(tr('Notta devamını oku'))],
          then: () => reveal(find.byType(RaceFeedback), dy: -200, lazy: true));
      rNow = DateTime(2026, 12, 2, 20, 0);
      await scene('y_siralama', RaceScreen(questionIds: rIds, debugSession: race(host: true), debugUrl: 'http://192.168.43.1:47830'),
          () => [find.byType(RaceRow)], then: () => reveal(find.byType(RaceRow), dy: -300, lazy: true));
      final hSeat = hs.seats.values.firstWhere((x) => x.device == 'host');
      for (var v = 1; v < hs.items.length; v++) {
        final m = hSeat.order[v];
        if (!hSeat.revealed.contains(m)) hs.answer(hTok, v, [hs.exam.questions[m].correct.first]);
      }
      rNow = rNow.add(const Duration(minutes: 1));
      hs.submit(hTok);
      await scene('y_sonuc', RacePlayScreen(session: hs, token: hTok), () => [text(tr('Bitirdin!')), text(tr('Sıralama'))]);
    }
    AppStore.proFreeOnThisPlatform = true;
    await scene('13_yardim', const HelpScreen(), () => [find.textContaining(tr('Sık sorulanlar'))]);

    File('${out.path}/hedefler.json').writeAsStringSync(const JsonEncoder.withIndent(' ').convert(targets));
    L10n.use('tr');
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
