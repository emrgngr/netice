import 'dart:ui' show ImageFilter;

import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';

import 'batch_forms_screen.dart';
import 'marked_batch_screen.dart';

import '../core/analysis.dart';
import '../core/models.dart';
import '../core/store.dart';
import '../core/progress.dart';
import '../main.dart';
import 'compare_screen.dart';
import 'back_nav.dart';
import 'desktop_shell.dart';
import 'section_icons.dart';
import 'service_cards.dart';
import 'general_stats_screen.dart';
import 'profile_screen.dart';
import 'onboarding_screen.dart';
import 'school_screen.dart';
import 'settings_screen.dart';
import 'illustrations.dart';
import 'help_screen.dart';
import 'bank/booklet_wizard_screen.dart';
import 'bank/library_screen.dart';
import 'bank/topic_to_exam_screen.dart';
import 'bulk_delete.dart';
import 'select_delete.dart';
import 'rate_share.dart';
import 'term_screen.dart';
import '../core/updates.dart';
import 'update_ui.dart';
import 'exam_screen.dart';
import 'new_exam_screen.dart';
import 'bulk_scan_ui.dart';
import 'camera_scan_screen.dart';
import 'student_detail_screen.dart';
import 'students_screen.dart';
import 'promo_card.dart';
import 'pro_screen.dart';
import '../core/pro.dart';
import 'phone_link_screen.dart';
import 'theme.dart';
import 'unread_scans.dart';
import 'widgets.dart';
import 'why_screen.dart';
import '../l10n/l10n.dart';
import '../core/ads.dart';
import 'ad_slot.dart';
import 'sample_reports_screen.dart';
import 'music_screen.dart';
import 'app_menu.dart';
import 'search_ui.dart';
import 'sheet.dart';
import 'brand_mark.dart';

/// Ana sayfa / pano. Geniş ekranda (masaüstü) yan menülü pano,
/// dar ekranda (telefon) büyük "Okut" düğmeli mobil düzen.
class HomeScreen extends StatefulWidget {
  /// Reklam yönetimindeki "Sayfada göster" için: bu sekmeyle açılır,
  /// karşılama/puanlama pencereleri sorulmaz.
  final int? previewTab;
  const HomeScreen({super.key, this.previewTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// Arama sonucundan ana ekranın bir sekmesine geçer (Sınıflar, Kütüphane…).
void homeGoTab(BuildContext context, int tab) {
  final st = context.findAncestorStateOfType<_HomeScreenState>();
  if (st == null) return;
  Navigator.of(context).popUntil((r) => r.isFirst);
  st._go(tab);
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  bool _guideShown = false;
  bool _rateShown = false;
  bool _whatsNewChecked = false;

  /// Gezilen sekmeler: geri tuşu önce bir önceki sekmeye döner.
  final _history = TabBackHistory();

  void _go(int i) {
    if (i == _tab) return;
    setState(() {
      _history.moved(_tab, i);
      _tab = i;
    });
  }

  /// Geri: önceki sekme; geçmiş yoksa ana sayfa; ana sayfadaysa uygulama kapanır.
  Widget _backScope(Widget child) => PopScope(
    canPop: widget.previewTab != null || (_history.isEmpty && _tab == 0),
    onPopInvokedWithResult: (didPop, _) {
      if (didPop) return;
      setState(() => _tab = _history.back() ?? 0);
    },
    child: child,
  );

  @override
  void initState() {
    super.initState();
    if (widget.previewTab != null) {
      _tab = widget.previewTab!;
      _guideShown = _rateShown = _whatsNewChecked = true;
    } else {
      UpdateService.instance.addListener(_onUpdateInfo);
    }
  }

  @override
  void dispose() {
    UpdateService.instance.removeListener(_onUpdateInfo);
    super.dispose();
  }

  /// Mağazada yeni sürüm görülünce bilgi kartı bir kez açılır (ana sayfa
  /// öndeyken; başka bir pencere açıksa sonraki denetimde).
  void _onUpdateInfo() {
    if (!mounted) return;
    final store = StoreScope.of(context);
    if (!store.loaded || !store.onboardingDone) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    // Bilgi kartı açıldıysa puanlama sorusu bu açılışta sorulmaz.
    if (maybeShowUpdatePrompt(context, store)) _rateShown = true;
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    if (!store.loaded) {
      return const Scaffold(body: Center(child: AppLogo(size: 72)));
    }
    if (!store.onboardingDone && !_guideShown) {
      _guideShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OnboardingScreen()));
        }
      });
    }
    if (store.onboardingDone && !_whatsNewChecked) {
      _whatsNewChecked = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        // Yenilikler gösterildiyse puanlama sorusu bu açılışta sorulmaz.
        if (await maybeShowWhatsNew(context, store)) _rateShown = true;
      });
    }
    if (store.onboardingDone && store.shouldAskRating && autoRatePromptAllowed && !_rateShown) {
      _rateShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showRateDialog(context);
      });
    }
    final wide = MediaQuery.sizeOf(context).width >= 900;
    // 5: masaüstü "Sınavlar" çalışma alanı; telefonda yoktur, panoya döner.
    final tab = (!wide && _tab > 4) ? 0 : _tab;
    final body = switch (tab) {
      0 => const _Dashboard(),
      1 => const StudentsScreen(embedded: true),
      2 => const LibraryScreen(embedded: true),
      3 => const ProfileScreen(),
      5 => const DesktopExamsWorkspace(),
      _ => const SettingsScreen(),
    };
    final page = const [
      AdPage.home,
      AdPage.classes,
      AdPage.help,
      AdPage.profile,
      AdPage.settings,
      AdPage.home,
    ][tab.clamp(0, 5)];
    final tabs = [
      (Icons.home_outlined, Icons.home_rounded, tr('Ana sayfa')),
      (Icons.groups_outlined, Icons.groups_rounded, tr('Sınıflar')),
      (Icons.local_library_outlined, Icons.local_library_rounded, tr('Kütüphane')),
      (Icons.person_outline_rounded, Icons.person_rounded, tr('Profil')),
      (Icons.settings_outlined, Icons.settings_rounded, tr('Ayarlar')),
    ];

    if (wide) {
      void go(int i) => _go(i);
      void push(Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
      var reviewCount = 0;
      for (final e in store.exams) {
        reviewCount += store.sheetsOf(e.id).where((s) => s.needsReview).length;
      }
      final (unreadN, missingN) = unreadCounts(store);
      DesktopNavItem item(int i, Section sec, {String? label, int? badge}) =>
          DesktopNavItem(section: sec, label: label, selected: tab == i, onTap: () => go(i), badge: badge);
      final sidebar = DesktopSidebar(
        compact: MediaQuery.sizeOf(context).width < 1180,
        groups: [
          DesktopNavGroup(tr('Çalışma'), [
            item(0, Section.dashboard),
            item(5, Section.exams, badge: store.exams.isEmpty ? null : store.exams.length),
            DesktopNavItem(section: Section.scan, onTap: () => startScanFlow(context)),
            if (reviewCount > 0)
              DesktopNavItem(
                  section: Section.review,
                  badge: reviewCount,
                  warn: true,
                  onTap: () => UnreadScansScreen.open(context, show: UnreadScansScreen.showReview)),
            if (unreadN + missingN > 0)
              DesktopNavItem(
                  section: Section.unread, badge: unreadN > 0 ? unreadN : missingN, warn: unreadN > 0, onTap: () => UnreadScansScreen.open(context)),
          ]),
          DesktopNavGroup(tr('Kurum'), [
            item(1, Section.classes),
            DesktopNavItem(section: Section.stats, onTap: () => push(const GeneralStatsScreen())),
            DesktopNavItem(section: Section.compare, onTap: () => push(const CompareScreen())),
            DesktopNavItem(section: Section.samples, onTap: () => push(const SampleReportsScreen())),
            item(2, Section.library),
          ]),
          DesktopNavGroup(tr('Hesap'), [
            item(3, Section.profile),
            item(4, Section.settings),
            DesktopNavItem(section: Section.help, onTap: () => push(const HelpScreen())),
            DesktopNavItem(section: Section.why, onTap: () => push(const WhyNeticeScreen())),
            DesktopNavItem(section: Section.music, onTap: () => push(const MusicScreen())),
          ]),
        ],
        // Her şey tek yerde: aramadaki özelliklerin gruplu listesi.
        footer: [DesktopNavItem(section: Section.menu, onTap: () => AppMenuDrawer.open(context, onTab: go))],
      );
      // Masaüstü kısayolları: Ctrl+F arama, Ctrl+N yeni sınav, Ctrl+K şube karşılaştırması.
      return _backScope(CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyF, control: true): () => openSearch(context, onTab: go),
          const SingleActivator(LogicalKeyboardKey.keyN, control: true): () => push(const NewExamScreen()),
          const SingleActivator(LogicalKeyboardKey.keyK, control: true): () => push(const CompareScreen()),
        },
        child: Focus(
          autofocus: true,
          child: Scaffold(
            body: Row(
              children: [
                sidebar,
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: tab == 5 ? body : Watermark(child: body)),
                      if (tab != 5) AdSlot.banner(page, padding: const EdgeInsets.fromLTRB(16, 6, 16, 10)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ));
    }
    return _backScope(Scaffold(
      body: Watermark(child: body),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdSlot.banner(page, padding: const EdgeInsets.fromLTRB(14, 6, 14, 6)),
          _Dock(tabs: tabs, index: tab, onSelect: _go),
        ],
      ),
    ));
  }
}

/// "Okut": tek sınav varsa doğrudan, birden çoksa sorarak okutmayı başlatır;
/// hiç sınav yoksa yeni sınav ekranını açar. Birden çok sınıfa verilen
/// sınavlar için listenin başında "Tüm sınıfları toplu okut" seçeneği çıkar.
Future<void> startScanFlow(BuildContext context) async {
  final store = StoreScope.of(context);
  // Telefonda: kâğıtları bilgisayardaki sınava okutma seçeneği de sunulur.
  final mobile = defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS;
  if (store.exams.isEmpty && !mobile) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NewExamScreen()));
    return;
  }
  // Ortak sınav grupları (en az iki sınıf), ilk görüldükleri sırayla.
  final groups = <List<Exam>>[];
  final seen = <String>{};
  for (final e in store.exams) {
    final c = e.commonId;
    if (c == null || seen.contains(c)) continue;
    seen.add(c);
    final g = store.classGroupOf(e);
    if (g.length > 1) groups.add(g);
  }
  if (store.exams.length == 1 && !mobile) {
    await startExamScan(context, store.exams.first);
    return;
  }
  final picked = await showSheet<Object>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final t = Theme.of(ctx);
      final dark = t.brightness == Brightness.dark;
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.only(bottom: 12),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  tr('Hangi sınavı okutacaksınız?'),
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ),
              for (final g in groups)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 2, 12, 6),
                  child: Material(
                    color: Colors.transparent,
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: dark ? nightEmeraldGradient : emeraldGradient,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        key: Key('toplu_${g.first.commonId}'),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        leading: const Icon(Icons.dynamic_feed_rounded, color: Colors.white),
                        title: Text(tr('{0} · tüm sınıfları toplu okut', [g.first.name]),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                        subtitle: Text(
                          '${g.map((e) => e.className).join(', ')} · ${tr('{0} sınıf', [g.length])}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                        onTap: () => Navigator.pop(ctx, (g.first, g)),
                      ),
                    ),
                  ),
                ),
              for (final e in store.exams)
                ListTile(
                  title: Text(e.name),
                  subtitle: Text('${e.className} · ${tr('{0} soru', [e.questionCount])}'),
                  onTap: () => Navigator.pop(ctx, (e, null)),
                ),
              if (store.exams.isEmpty)
                ListTile(
                  leading: const IconBadge(Icons.add_rounded),
                  title: Text(tr('Yeni sınav'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Cevap anahtarıyla başlayın')),
                  onTap: () => Navigator.pop(ctx, 'new'),
                ),
              // Telefonda: kâğıtları bilgisayardaki sınava okutma.
              if (mobile) ...[
                const Divider(height: 16),
                ListTile(
                  leading: const IconBadge(Icons.computer_rounded),
                  title: Text(tr('Bilgisayara okut'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Bilgisayardaki sınavın kâğıtlarını bu telefonla okutun (aynı Wi-Fi)')),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pop(ctx, 'pc'),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
  if (picked == null || !context.mounted) return;
  if (picked == 'pc') {
    await PhoneLinkScreen.open(context);
    return;
  }
  if (picked == 'new') {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NewExamScreen()));
    return;
  }
  if (picked is! (Exam, List<Exam>?)) return;
  final (exam, group) = picked;
  if (group != null) {
    Navigator.of(context).push(scanRoute(exam.id, classIds: [for (final e in group) e.id], trustCode: store.bulkTrustCode));
  } else {
    Navigator.of(context).push(scanRoute(exam.id));
  }
}

class _Dashboard extends StatefulWidget {
  const _Dashboard();

  @override
  State<_Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<_Dashboard> with SelectableState<_Dashboard, String> {
  /// "Dersler" görünümünde içine girilen dersin anahtarı (null = ders kartları).
  String? _subject;
  /// "Sınıflar" görünümünde içine girilen sınıf (null = sınıf kartları).
  String? _class;
  /// Son sınavlar araması ve sınıf/ders süzgeçleri (oturumluk, saklanmaz).
  final _query = TextEditingController();
  String? _classF, _subjectF;
  /// "Daha fazla göster" ile açılan ek kart sayısı.
  int _more = 0;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _deleteSelected() async {
    if (await deleteExamsFlow(context, sel.picked) && mounted) sel.end();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    var reviewCount = 0;
    final allScores = <double>[];
    for (final e in store.exams) {
      final rs = store.resultsOf(e);
      allScores.addAll(rs.map((r) => r.score / e.rule.maxScore * 100));
      reviewCount += store.sheetsOf(e.id).where((s) => s.needsReview).length;
    }
    final avg = allScores.isEmpty ? 0.0 : allScores.reduce((a, b) => a + b) / allScores.length;
    final saved = store.timeSaved;

    final stats = [
      StatCard(
        label: tr('Okunan kâğıt'),
        value: '${store.readCount}',
        hint: tr('kâğıt · {0} sınav', [store.exams.length]),
        icon: Icons.description_outlined,
        accent: const Color(0xFF6C7FD8),
      ),
      StatCard(
        label: tr('Ortalama'),
        value: fmt1(avg),
        hint: tr('100 üzerinden'),
        icon: Icons.insights_outlined,
        accent: NColors.emerald,
      ),
      StatCard(
        label: tr('Kontrol bekleyen'),
        value: '$reviewCount',
        hint: reviewCount > 0 ? tr('kâğıt bekliyor') : tr('Her şey yolunda'),
        accent: reviewCount > 0 ? NColors.amber : NColors.emerald,
        icon: reviewCount > 0 ? Icons.priority_high_rounded : Icons.verified_outlined,
        onTap: reviewCount > 0 ? () => UnreadScansScreen.open(context, show: UnreadScansScreen.showReview) : null,
      ),
      StatCard(
        label: tr('Kazandığınız zaman'),
        value: tr('{0} sa {1} dk', [saved.inHours, saved.inMinutes % 60]),
        hint: tr('Kâğıt başına elle ~1,5 dk'),
        icon: Icons.timer_outlined,
        accent: const Color(0xFFE29A3B),
      ),
    ];

    final hour = DateTime.now().hour;
    final greeting = hour < 11 ? tr('Günaydın') : (hour < 18 ? tr('İyi günler') : tr('İyi akşamlar'));
    void newExam() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NewExamScreen()));
    void openHelp() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelpScreen()));

    // Son sınavlar: arama + süzgeçler (sınıf, ders, durum, zaman) → sıralama → görünüm
    // (Tümü tek tek / Sınıflar: sınıf kartı, içinde dersler / Dersler: ders kartı, içinde şubeler).
    String subjectKey(Exam e) => e.commonId ?? e.name.trim().toLowerCase();
    final view = const {'all', 'class', 'subject'}.contains(store.homeExamView) ? store.homeExamView : 'all';
    final sort = store.homeExamSort, status = store.homeExamStatus, period = store.homeExamPeriod;

    // Okunan sayısı: sınıf listesindeki öğrencilerden kâğıdı okunanlar. Öğrencisi
    // bulunamayan kâğıtlar bu sayıya katılmaz (yoksa 49/44 gibi taşar); onlar
    // "kontrol bekliyor" satırında görünür.
    ({int read, int total, int review}) readCounts(Exam e, int results) {
      final sheets = store.sheetsOf(e.id);
      final roster = store.studentsOf(e.className);
      final ids = {for (final s in roster) s.id};
      final read = roster.isEmpty
          ? results
          : {for (final s in sheets) if (s.studentId != null && ids.contains(s.studentId)) s.studentId}.length;
      return (read: read, total: roster.length, review: sheets.where((s) => s.needsReview).length);
    }

    final infos = <String, _ExamInfo>{};
    _ExamInfo infoOf(Exam e) => infos.putIfAbsent(e.id, () {
          final rs = store.resultsOf(e);
          final c = readCounts(e, rs.length);
          return _ExamInfo(
            results: rs.length,
            read: c.read,
            total: c.total,
            review: c.review,
            scores: [for (final r in rs) r.score / e.rule.maxScore * 100],
          );
        });

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final since = switch (period) {
      'today' => today,
      'week' => today.subtract(const Duration(days: 6)),
      'month' => today.subtract(const Duration(days: 29)),
      'quarter' => today.subtract(const Duration(days: 89)),
      'year' => DateTime(now.year),
      _ => null,
    };
    bool statusOk(Exam e) {
      final i = infoOf(e);
      return switch (status) {
        'results' => i.results > 0,
        'empty' => i.results == 0,
        'review' => i.review > 0,
        'incomplete' => i.total > 0 && i.read < i.total,
        'complete' => i.total > 0 && i.read >= i.total,
        _ => true,
      };
    }

    final classOpts = {for (final e in store.exams) e.className}.toList()..sort(AppStore.compareClassNames);
    final subjectOpts = <String, String>{};
    for (final e in store.exams) {
      subjectOpts.putIfAbsent(subjectKey(e), () => e.name);
    }
    final sortedSubjectOpts = Map.fromEntries(subjectOpts.entries.toList()..sort((a, b) => naturalCompare(a.value, b.value)));
    if (_classF != null && !classOpts.contains(_classF)) _classF = null;
    if (_subjectF != null && !subjectOpts.containsKey(_subjectF)) _subjectF = null;
    final q = _query.text.trim().toLowerCase();
    final filtered = [
      for (final e in store.exams)
        if ((since == null || !e.date.isBefore(since)) &&
            (_classF == null || e.className == _classF) &&
            (_subjectF == null || subjectKey(e) == _subjectF) &&
            (q.isEmpty || e.name.toLowerCase().contains(q) || e.className.toLowerCase().contains(q)) &&
            statusOk(e))
          e,
    ];
    final filtersOn = q.isNotEmpty || _classF != null || _subjectF != null || status != 'any' || period != 'any';

    // Eşitlikte: tarih (yeni önce), sonra sınıf sırası, sonra ad.
    int tie(Exam a, Exam b) {
      final d = b.date.compareTo(a.date);
      if (d != 0) return d;
      final c = AppStore.compareClassNames(a.className, b.className);
      return c != 0 ? c : naturalCompare(a.name, b.name);
    }

    double ratio(int read, int total) => total == 0 ? 1 : read / total;
    int byKey(num? x, num? y, {bool desc = false, num missing = -1}) {
      final c = (x ?? missing).compareTo(y ?? missing);
      return desc ? -c : c;
    }

    int cmpExam(Exam a, Exam b) {
      final ia = infoOf(a), ib = infoOf(b);
      final c = switch (sort) {
        'oldest' => a.date.compareTo(b.date),
        'name' => naturalCompare(a.name, b.name),
        'class' => AppStore.compareClassNames(a.className, b.className),
        'avgHigh' => byKey(ia.mean, ib.mean, desc: true),
        'avgLow' => byKey(ia.mean, ib.mean, missing: 1000),
        'review' => ib.review.compareTo(ia.review),
        'progress' => ratio(ia.read, ia.total).compareTo(ratio(ib.read, ib.total)),
        _ => 0,
      };
      return c != 0 ? c : tie(a, b);
    }

    filtered.sort(cmpExam);

    // Sınıf ya da ders kartları (süzülmüş sınavlardan).
    final groups = <String, List<Exam>>{};
    if (view != 'all') {
      for (final e in filtered) {
        groups.putIfAbsent(view == 'class' ? e.className : subjectKey(e), () => []).add(e);
      }
    }
    _GroupInfo groupInfo(List<Exam> g) {
      var read = 0, total = 0, review = 0;
      final scores = <double>[];
      for (final e in g) {
        final i = infoOf(e);
        read += i.read;
        total += i.total;
        review += i.review;
        scores.addAll(i.scores);
      }
      return _GroupInfo(
        read: read,
        total: total,
        review: review,
        mean: scores.isEmpty ? null : scores.reduce((a, b) => a + b) / scores.length,
        last: g.map((e) => e.date).reduce((a, b) => a.isAfter(b) ? a : b),
        first: g.map((e) => e.date).reduce((a, b) => a.isBefore(b) ? a : b),
      );
    }

    final gInfo = {for (final k in groups.keys) k: groupInfo(groups[k]!)};
    String groupTitle(String k) => view == 'class' ? k : groups[k]!.first.name;
    int cmpGroup(String a, String b) {
      final x = gInfo[a]!, y = gInfo[b]!;
      final byName = view == 'class' ? AppStore.compareClassNames(a, b) : naturalCompare(groupTitle(a), groupTitle(b));
      final c = switch (sort) {
        'oldest' => x.first.compareTo(y.first),
        'name' || 'class' => byName,
        'avgHigh' => byKey(x.mean, y.mean, desc: true),
        'avgLow' => byKey(x.mean, y.mean, missing: 1000),
        'review' => y.review.compareTo(x.review),
        'progress' => ratio(x.read, x.total).compareTo(ratio(y.read, y.total)),
        _ => y.last.compareTo(x.last),
      };
      return c != 0 ? c : byName;
    }

    final groupKeys = groups.keys.toList()..sort(cmpGroup);
    if (view != 'subject' || !groups.containsKey(_subject)) _subject = null;
    if (view != 'class' || !groups.containsKey(_class)) _class = null;
    final openKey = view == 'class' ? _class : _subject;
    final openGroup = openKey == null ? null : groups[openKey]!;
    final showingGroups = view != 'all' && openGroup == null;
    // Ekranda görünen sınavlar (seçimde "tümünü seç" bunlara uygulanır).
    final allItems = showingGroups ? groupKeys.length : (openGroup ?? filtered).length;
    final limit = store.homeExamLimit <= 0 ? allItems : store.homeExamLimit + _more;
    final visible = allItems.clamp(0, limit);
    final shown = showingGroups
        ? [for (final k in groupKeys.take(visible)) ...groups[k]!]
        : (openGroup ?? filtered).take(visible).toList();

    // Kare kart: sınıf rozeti ve puan halkası üstte, ad ve bilgiler altta.
    Widget examTileBody(Exam e, bool picked, List rs, dynamic st, int review, int read, int total) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (sel.active) ...[SelectCheck(picked), const SizedBox(width: 10)],
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: NDesign.heroOf(context),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(e.className.isEmpty ? '–' : e.className,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
                  ),
                  const Spacer(),
                  // Dar telefonda seçim dairesiyle birlikte sığsın diye gerekirse küçülür.
                  if (rs.isNotEmpty)
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: ScoreRing(value: st.mean / e.rule.maxScore * 100, size: 50),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Text(e.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5)),
              const SizedBox(height: 4),
              Text(
                '${dmy(e.date)} · ${tr('{0} soru', [e.questionCount])}\n${tr('{0} okundu', ['$read${total > 0 ? '/$total' : ''}'])}',
                maxLines: 2,
                style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6), height: 1.4),
              ),
              if (review > 0) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.priority_high_rounded, size: 14, color: NColors.amber),
                    Flexible(
                      child: Text(
                        tr(' {0} kâğıt kontrol bekliyor', [review]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.textTheme.bodySmall?.copyWith(color: NColors.amber, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );

    Widget examTile(Exam e, {bool tile = false}) {
      final rs = store.resultsOf(e);
      final st = Analysis.examStats(e, rs);
      final i = infoOf(e);
      final read = i.read, total = i.total, review = i.review;
      final picked = sel.has(e.id);
      return Card(
        clipBehavior: Clip.antiAlias,
        shape: selectedShape(picked),
        child: InkWell(
          onTap: () => sel.tap(e.id, [for (final x in shown) x.id],
              () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExamScreen(examId: e.id)))),
          onLongPress: () => sel.longPress(e.id),
          child: tile ? examTileBody(e, picked, rs, st, review, read, total) : Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
            child: Row(
              children: [
                if (sel.active) ...[SelectCheck(picked), const SizedBox(width: 12)],
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: NDesign.heroOf(context),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    e.className.isEmpty ? '–' : e.className,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 3),
                      Text(
                        '${dmy(e.date)} ${hm(e.date)} · ${tr('{0} soru', [e.questionCount])} · '
                        '${tr('{0} okundu', ['$read${total > 0 ? '/$total' : ''}'])}',
                        style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
                      ),
                      if (review > 0) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.priority_high_rounded, size: 14, color: NColors.amber),
                            Text(
                              tr(' {0} kâğıt kontrol bekliyor', [review]),
                              style: t.textTheme.bodySmall?.copyWith(color: NColors.amber, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                if (rs.isNotEmpty)
                  ScoreRing(value: st.mean / e.rule.maxScore * 100, size: 54)
                else
                  Icon(Icons.chevron_right, color: t.colorScheme.onSurface.withValues(alpha: 0.4)),
              ],
            ),
          ),
        ),
      );
    }

    Widget classBadge(String c, {double size = 28}) => Container(
          constraints: BoxConstraints(minWidth: size),
          height: size,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(gradient: NDesign.heroOf(context), borderRadius: BorderRadius.circular(size * 0.32)),
          child: Center(
            widthFactor: 1,
            child: Text(c.isEmpty ? '–' : c,
                maxLines: 1, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: size * 0.42)),
          ),
        );

    Widget miniChip(String text) => Container(
          height: 28,
          constraints: const BoxConstraints(maxWidth: 160),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: t.colorScheme.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Center(
            widthFactor: 1,
            child: Text(text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 12, color: NColors.readable(t.colorScheme.primary, dark: t.brightness == Brightness.dark))),
          ),
        );

    // Sınıf kartı (içinde dersleri) ya da ders kartı (içinde şubeleri).
    Widget groupCard(String key, {bool tile = false}) {
      final g = groups[key]!;
      final gi = gInfo[key]!;
      final isClass = view == 'class';
      final ids = [for (final e in g) e.id];
      final picked = sel.active && sel.allOf(ids);
      final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
      const maxBadges = 8;
      // Sınıf kartında aynı adlı birden çok sınav tek çipte "×2" olarak görünür.
      final List<String> labels;
      if (isClass) {
        final n = <String, int>{};
        for (final e in g) {
          n[e.name] = (n[e.name] ?? 0) + 1;
        }
        labels = [for (final e in n.entries) e.value > 1 ? '${e.key} ×${e.value}' : e.key];
      } else {
        labels = [for (final e in g) e.className];
      }
      final badges = Wrap(spacing: 6, runSpacing: 6, children: [
        for (final c in labels.take(maxBadges)) isClass ? miniChip(c) : classBadge(c),
        if (labels.length > maxBadges)
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: t.colorScheme.onSurface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Center(
              widthFactor: 1,
              child: Text('+${labels.length - maxBadges}', style: TextStyle(fontWeight: FontWeight.w700, color: muted)),
            ),
          ),
      ]);
      final first = isClass
          ? '${tr('{0} ders', [g.length])} · ${tr('{0} öğrenci', [store.studentsOf(key).length])} · ${dmy(gi.last)}'
          : '${tr('{0} sınıf', [g.length])} · ${tr('{0} soru', [g.first.questionCount])} · ${dmy(gi.last)}';
      final info = Text(
        '$first\n${tr('{0} okundu', ['${gi.read}${gi.total > 0 ? '/${gi.total}' : ''}'])}',
        maxLines: 4,
        style: t.textTheme.bodySmall?.copyWith(color: muted, height: 1.4),
      );
      // Okunma oranı çubuğu: tamamlanınca yeşil, eksikse kehribar.
      final progress = gi.total == 0
          ? null
          : ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (gi.read / gi.total).clamp(0, 1).toDouble(),
                minHeight: 6,
                backgroundColor: t.colorScheme.onSurface.withValues(alpha: 0.08),
                color: gi.read >= gi.total ? NColors.emerald : NColors.amber,
              ),
            );
      final warn = gi.review > 0
          ? Row(children: [
              const Icon(Icons.priority_high_rounded, size: 14, color: NColors.amber),
              Flexible(
                child: Text(
                  tr(' {0} kâğıt kontrol bekliyor', [gi.review]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.textTheme.bodySmall?.copyWith(color: NColors.amber, fontWeight: FontWeight.w600),
                ),
              ),
            ])
          : null;
      final icon = isClass
          ? SizedBox(width: 44, height: 44, child: FittedBox(child: classBadge(key, size: 44)))
          : Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(gradient: NDesign.heroOf(context), borderRadius: BorderRadius.circular(14)),
              alignment: Alignment.center,
              child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 22),
            );
      final ring = gi.mean == null
          ? Icon(Icons.chevron_right, color: t.colorScheme.onSurface.withValues(alpha: 0.4))
          : ScoreRing(value: gi.mean!, size: tile ? 50 : 54);
      final title = Text(isClass ? tr('{0} sınıfı', [key]) : g.first.name,
          maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5));
      final details = <Widget>[
        title,
        const SizedBox(height: 4),
        info,
        if (progress != null) ...[const SizedBox(height: 8), progress],
        if (warn != null) ...[const SizedBox(height: 6), warn],
        const SizedBox(height: 10),
        badges,
      ];
      return Card(
        clipBehavior: Clip.antiAlias,
        shape: selectedShape(picked),
        child: InkWell(
          onTap: () => sel.active
              ? sel.toggleAll(ids)
              : setState(() {
                  _more = 0;
                  if (isClass) {
                    _class = key;
                  } else {
                    _subject = key;
                  }
                }),
          onLongPress: () {
            if (!sel.active) sel.start();
            sel.selectAll(ids);
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: tile
                ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      if (sel.active) ...[SelectCheck(picked), const SizedBox(width: 10)],
                      icon,
                      const Spacer(),
                      Flexible(
                        child: FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerEnd, child: ring),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    ...details,
                  ])
                : Row(children: [
                    if (sel.active) ...[SelectCheck(picked), const SizedBox(width: 12)],
                    icon,
                    const SizedBox(width: 14),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: details)),
                    const SizedBox(width: 10),
                    ring,
                  ]),
          ),
        ),
      );
    }

    // Kartları tasarım yönüne göre dizer: kart ızgarası, tek panel ya da satırlar.
    Widget layout(int n, Widget Function(int i, bool tile) item, int perRow) {
      final style = NDesign.current.lists;
      if (style == 'grouped') {
        return RoundedPanel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var i = 0; i < n; i++) ...[
              if (i > 0) const Divider(height: 1),
              item(i, false),
            ],
          ]),
        );
      }
      if (style == 'tiles') {
        return LayoutBuilder(builder: (context, c) {
          const gap = 14.0;
          final w = (c.maxWidth - gap * (perRow - 1)) / perRow;
          return Wrap(spacing: gap, runSpacing: gap, children: [
            for (var i = 0; i < n; i++) SizedBox(width: w, child: item(i, true)),
          ]);
        });
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < n; i++) Padding(padding: EdgeInsets.only(top: i == 0 ? 0 : 12), child: item(i, false)),
      ]);
    }

    void clearFilters() => setState(() {
          _query.clear();
          _classF = null;
          _subjectF = null;
          _more = 0;
          store.setHomeExamPrefs(status: 'any', period: 'any');
        });

    final sortOpts = {
      'newest': tr('En yeni önce'),
      'oldest': tr('En eski önce'),
      'name': tr('Ada göre (A–Z)'),
      'class': tr('Sınıfa göre'),
      'avgHigh': tr('Ortalama: yüksekten düşüğe'),
      'avgLow': tr('Ortalama: düşükten yükseğe'),
      'review': tr('Kontrol bekleyen önce'),
      'progress': tr('Okutması eksik olan önce'),
    };
    final statusOpts = {
      'results': tr('Sonucu olanlar'),
      'empty': tr('Henüz okutulmamış'),
      'incomplete': tr('Okutması eksik'),
      'complete': tr('Tamamı okunmuş'),
      'review': tr('Kontrol bekleyen'),
    };
    final periodOpts = {
      'today': tr('Bugün'),
      'week': tr('Son 7 gün'),
      'month': tr('Son 30 gün'),
      'quarter': tr('Son 3 ay'),
      'year': tr('Bu yıl'),
    };
    final limitOpts = {for (final n in const [6, 12, 24, 48, 96]) '$n': tr('{0} kart', [n]), '0': tr('Hepsi')};
    final activeCount = (_classF != null ? 1 : 0) +
        (_subjectF != null ? 1 : 0) +
        (status != 'any' ? 1 : 0) +
        (period != 'any' ? 1 : 0) +
        (sort != 'newest' ? 1 : 0);

    // Telefonda tüm tercihler tek alt pencerede: bölüm bölüm seçim çipleri.
    void openPrefsSheet() {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
          final st = Theme.of(ctx);
          void apply(VoidCallback f) {
            setState(() {
              _more = 0;
              f();
            });
            setSheet(() {});
          }

          Widget section(IconData icon, String title, Map<String, String> opts, String? value, ValueChanged<String?> on,
              {String? all}) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(icon, size: 18, color: st.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(title, style: st.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                ]),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  if (all != null) ChoiceChip(label: Text(all), selected: value == null, onSelected: (_) => apply(() => on(null))),
                  for (final e in opts.entries)
                    ChoiceChip(label: Text(e.value), selected: value == e.key, onSelected: (_) => apply(() => on(e.key))),
                ]),
              ]),
            );
          }

          final sNow = store.homeExamSort, stNow = store.homeExamStatus, pNow = store.homeExamPeriod;
          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.85),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 12, 8),
                  child: Row(children: [
                    Expanded(
                      child: Text(tr('Sırala ve süz'), style: st.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                    ),
                    TextButton.icon(
                      onPressed: () => apply(() {
                        _query.clear();
                        _classF = null;
                        _subjectF = null;
                        store.setHomeExamPrefs(sort: 'newest', status: 'any', period: 'any');
                      }),
                      icon: const Icon(Icons.filter_alt_off_rounded, size: 18),
                      label: Text(tr('Sıfırla')),
                    ),
                  ]),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      section(Icons.sort_rounded, tr('Sırala'), sortOpts, sNow, (v) => store.setHomeExamPrefs(sort: v ?? 'newest')),
                      section(Icons.filter_alt_rounded, tr('Durum'), statusOpts, stNow == 'any' ? null : stNow,
                          (v) => store.setHomeExamPrefs(status: v ?? 'any'),
                          all: tr('Tümü')),
                      section(Icons.event_rounded, tr('Zaman'), periodOpts, pNow == 'any' ? null : pNow,
                          (v) => store.setHomeExamPrefs(period: v ?? 'any'),
                          all: tr('Tüm zamanlar')),
                      if (classOpts.length > 1)
                        section(Icons.groups_rounded, tr('Sınıf'), {for (final c in classOpts) c: c}, _classF, (v) => _classF = v,
                            all: tr('Tüm sınıflar')),
                      if (subjectOpts.length > 1)
                        section(Icons.menu_book_rounded, tr('Ders'), sortedSubjectOpts, _subjectF, (v) => _subjectF = v,
                            all: tr('Tüm dersler')),
                      section(Icons.format_list_numbered_rounded, tr('Göster'), limitOpts, '${store.homeExamLimit}',
                          (v) => store.setHomeExamPrefs(limit: int.tryParse(v ?? '') ?? 12)),
                    ]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(tr('Tamam'))),
                  ),
                ),
              ]),
            ),
          );
        }),
      );
    }

    // Görünüm seçimi (Tümü / Sınıflar / Dersler), arama, sıralama ve süzgeçler.
    Widget viewBar() {
      final toggle = SegmentedButton<String>(
        showSelectedIcon: false,
        style: const ButtonStyle(visualDensity: VisualDensity.compact),
        segments: [
          ButtonSegment(
            value: 'all',
            icon: const Icon(Icons.view_module_rounded, size: 18),
            label: Text(tr('Tümü')),
            tooltip: tr('Tüm sınavlar tek tek'),
          ),
          ButtonSegment(
            value: 'class',
            icon: const Icon(Icons.groups_rounded, size: 18),
            label: Text(tr('Sınıflar')),
            tooltip: tr('Sınıf sınıf: sınıfa tıklayınca dersleri açılır'),
          ),
          ButtonSegment(
            value: 'subject',
            icon: const Icon(Icons.menu_book_rounded, size: 18),
            label: Text(tr('Dersler')),
            tooltip: tr('Ders ders: derse tıklayınca sınıfları açılır'),
          ),
        ],
        selected: {view},
        onSelectionChanged: (v) => setState(() {
          _subject = null;
          _class = null;
          _more = 0;
          store.setHomeExamView(v.first);
        }),
      );
      final search = TextField(
        controller: _query,
        onChanged: (_) => setState(() => _more = 0),
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          isDense: true,
          hintText: tr('Sınav, ders veya sınıf ara'),
          prefixIcon: const Icon(Icons.search_rounded, size: 20),
          suffixIcon: _query.text.isEmpty
              ? null
              : IconButton(
                  tooltip: tr('Temizle'),
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => setState(() => _query.clear()),
                ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
        ),
      );
      final pills = <Widget>[
        FilterMenu(
          icon: Icons.sort_rounded,
          label: tr('Sırala'),
          value: sort,
          active: sort != 'newest',
          options: sortOpts,
          onChanged: (v) => setState(() => store.setHomeExamPrefs(sort: v ?? 'newest')),
        ),
        FilterMenu(
          icon: Icons.filter_alt_rounded,
          label: tr('Durum'),
          all: tr('Tümü'),
          value: status == 'any' ? null : status,
          options: statusOpts,
          onChanged: (v) => setState(() {
            _more = 0;
            store.setHomeExamPrefs(status: v ?? 'any');
          }),
        ),
        FilterMenu(
          icon: Icons.event_rounded,
          label: tr('Zaman'),
          all: tr('Tüm zamanlar'),
          value: period == 'any' ? null : period,
          options: periodOpts,
          onChanged: (v) => setState(() {
            _more = 0;
            store.setHomeExamPrefs(period: v ?? 'any');
          }),
        ),
        if (classOpts.length > 1)
          FilterMenu(
            icon: Icons.groups_rounded,
            label: tr('Sınıf'),
            all: tr('Tüm sınıflar'),
            value: _classF,
            options: {for (final c in classOpts) c: c},
            onChanged: (v) => setState(() {
              _more = 0;
              _classF = v;
            }),
          ),
        if (subjectOpts.length > 1)
          FilterMenu(
            icon: Icons.menu_book_rounded,
            label: tr('Ders'),
            all: tr('Tüm dersler'),
            value: _subjectF,
            options: sortedSubjectOpts,
            onChanged: (v) => setState(() {
              _more = 0;
              _subjectF = v;
            }),
          ),
        FilterMenu(
          icon: Icons.format_list_numbered_rounded,
          label: tr('Göster'),
          value: '${store.homeExamLimit}',
          active: false,
          options: limitOpts,
          onChanged: (v) => setState(() {
            _more = 0;
            store.setHomeExamPrefs(limit: int.tryParse(v ?? '') ?? 12);
          }),
        ),
      ];
      final count = showingGroups
          ? (view == 'class' ? tr('{0} sınıf', [groupKeys.length]) : tr('{0} ders', [groupKeys.length]))
          : tr('{0} sınav', [(openGroup ?? filtered).length]);
      final summary = Row(children: [
        Icon(filtersOn ? Icons.filter_alt_rounded : Icons.list_alt_rounded,
            size: 16, color: t.colorScheme.onSurface.withValues(alpha: 0.55)),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            [
              filtersOn ? tr('{0} · {1} sınavdan süzüldü', [count, store.exams.length]) : count,
              if (!wide) sortOpts[sort] ?? '',
            ].join(' · '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.textTheme.bodySmall?.copyWith(
                color: t.colorScheme.onSurface.withValues(alpha: 0.65), fontWeight: FontWeight.w600),
          ),
        ),
        if (filtersOn) ...[
          const SizedBox(width: 6),
          TextButton.icon(
            style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
            onPressed: clearFilters,
            icon: const Icon(Icons.filter_alt_off_rounded, size: 16),
            label: Text(tr('Filtreleri temizle')),
          ),
        ],
      ]);
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (wide)
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              // Uzun çevirilerde (ör. Endonezce) düğmeler küçülür, taşmaz; arama kutusu sağda 300 px kalır.
              Flexible(child: FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: toggle)),
              const SizedBox(width: 12),
              SizedBox(width: 300, child: search),
            ])
          else ...[
            // Dar ekranda uzun çevirilerde düğmeler küçülür, taşmaz.
            FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: toggle),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: search),
              const SizedBox(width: 8),
              Badge(
                isLabelVisible: activeCount > 0,
                label: Text('$activeCount'),
                child: IconButton.filledTonal(
                  tooltip: tr('Sırala ve süz'),
                  onPressed: openPrefsSheet,
                  icon: const Icon(Icons.tune_rounded),
                ),
              ),
            ]),
          ],
          if (wide) ...[
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: pills),
          ],
          const SizedBox(height: 8),
          summary,
          if (openGroup != null) ...[
            const SizedBox(height: 6),
            Row(children: [
              IconButton.filledTonal(
                tooltip: view == 'class' ? tr('Tüm sınıflar') : tr('Tüm dersler'),
                onPressed: () => setState(() {
                  _subject = null;
                  _class = null;
                  _more = 0;
                }),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(view == 'class' ? tr('{0} sınıfı', [openKey!]) : openGroup.first.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  Text(
                    view == 'class' ? tr('{0} ders', [openGroup.length]) : tr('{0} sınıf', [openGroup.length]),
                    style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
                  ),
                ]),
              ),
            ]),
          ],
        ]),
      );
    }

    Widget examList(int perRow) {
      final Widget body;
      if (allItems == 0) {
        body = Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
            child: Column(children: [
              Icon(Icons.search_off_rounded, size: 40, color: t.colorScheme.onSurface.withValues(alpha: 0.45)),
              const SizedBox(height: 10),
              Text(tr('Bu seçimlere uyan sınav yok'),
                  textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5)),
              const SizedBox(height: 4),
              Text(tr('Aramayı ya da süzgeçleri değiştirin.'),
                  textAlign: TextAlign.center,
                  style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
              const SizedBox(height: 14),
              FilledButton.tonalIcon(
                onPressed: clearFilters,
                icon: const Icon(Icons.filter_alt_off_rounded),
                label: Text(tr('Filtreleri temizle')),
              ),
            ]),
          ),
        );
      } else if (showingGroups) {
        body = layout(visible, (i, tile) => groupCard(groupKeys[i], tile: tile), perRow);
      } else {
        final list = openGroup ?? filtered;
        body = layout(visible, (i, tile) => examTile(list[i], tile: tile), perRow);
      }
      final rest = allItems - visible;
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        viewBar(),
        body,
        if (rest > 0)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 8, children: [
              OutlinedButton.icon(
                onPressed: () => setState(() => _more += store.homeExamLimit),
                icon: const Icon(Icons.expand_more_rounded),
                label: Text(tr('Daha fazla göster ({0})', [rest < store.homeExamLimit ? rest : store.homeExamLimit])),
              ),
              TextButton(
                onPressed: () => setState(() => _more = allItems),
                child: Text(tr('Hepsini göster ({0})', [allItems])),
              ),
            ]),
          ),
      ]);
    }

    sel.prune(store.exams.map((e) => e.id));
    final examsTitle = SectionTitle(
      sel.active ? tr('{0} sınav seçildi', [sel.count]) : tr('Son sınavlar'),
      trailing: store.exams.isEmpty || sel.active
          ? null
          : Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(
                tooltip: tr('Toplu optik form'),
                onPressed: () => BatchFormsScreen.open(context),
                icon: const Icon(Icons.dynamic_feed_rounded),
              ),
              IconButton(
                tooltip: tr('Okunan formlar toplu çıktı'),
                onPressed: () => MarkedBatchScreen.open(context),
                icon: const Icon(Icons.fact_check_rounded),
              ),
              SelectButton(sel, label: tr('Seç ve sil')),
            ]),
    );
    final emptyCard = Card(
      child: EmptyState(
        kind: IllustrationKind.exams,
        title: tr('İlk sınavınızı oluşturun'),
        message: tr('Cevap anahtarını girin, formları yazdırın ve kâğıtları okutun. Sonuçlar burada listelenir.'),
        action: FilledButton.icon(
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NewExamScreen())),
          icon: const Icon(Icons.add_rounded),
          label: Text(tr('Yeni sınav')),
        ),
      ),
    );

    final hero = HeroPanel(art: IllustrationKind.scan, 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppLogo(size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      greeting,
                      style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    BrandText(
                      tr('Netice'),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const _ThemeToggle(onDark: true),
              const SizedBox(width: 6),
              IconButton.filledTonal(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.12),
                  foregroundColor: Colors.white,
                ),
                tooltip: tr('Yeni sınav'),
                onPressed: newExam,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const LiveClock(onDark: true),
              if (store.adFree || store.inTrial) ProChip(trialDays: store.adFree ? null : store.trialDaysLeft),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            tr('Kâğıttan sonuca, saniyeler içinde.'),
            style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            store.readCount == 0
                ? tr('İlk sınavınızı okutun; sonuçlar ve analiz kendiliğinden hazırlanır.')
                : tr('Bu dönem {0} kâğıt okundu, yaklaşık {1} sa {2} dk kazandınız.', [
                    store.readCount,
                    saved.inHours,
                    saved.inMinutes % 60,
                  ]),
            style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 20),
          GlowButton(label: tr('Okut'), icon: Icons.document_scanner_outlined, onPressed: () => startScanFlow(context)),
          const SizedBox(height: 16),
          const OfflineNotice(onDark: true),
        ],
      ),
    );

    return SelectionKeys<String>(
      sel: sel,
      all: () => [for (final e in shown) e.id],
      onDelete: _deleteSelected,
      bar: SelectionBar<String>(
        sel: sel,
        all: [for (final e in shown) e.id],
        label: (n) => tr('{0} sınav seçildi', [n]),
        onDelete: _deleteSelected,
        margin: EdgeInsets.zero,
      ),
      child: SafeArea(
      child: CustomScrollView(
        slivers: [
          if (wide) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(28, 26, 28, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            greeting,
                            style: t.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            store.readCount == 0
                                ? tr('İlk sınavınızı okutun; sonuçlar ve analiz kendiliğinden hazırlanır.')
                                : tr('Bu dönem {0} kâğıt okundu, yaklaşık {1} sa {2} dk kazandınız.', [
                                    store.readCount,
                                    saved.inHours,
                                    saved.inMinutes % 60,
                                  ]),
                            style: t.textTheme.bodyMedium?.copyWith(
                              color: t.colorScheme.onSurface.withValues(alpha: 0.65),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Dar pencerelerde ve uzun çevirilerde düğmeler alt satıra iner.
                    Flexible(
                      child: Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          const LiveClock(),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const _ThemeToggle(),
                              IconButton(
                                tooltip: tr('Yardım ve SSS'),
                                onPressed: openHelp,
                                icon: const Icon(Icons.help_outline_rounded),
                              ),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: newExam,
                            icon: const Icon(Icons.add),
                            label: Text(tr('Yeni sınav')),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bilgisayarda arama kutusu üstte, her zaman açık: tıklayıp yazmak yeter.
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(28, 18, 28, 0),
              sliver: SliverToBoxAdapter(child: SearchBox(onTab: (i) => homeGoTab(context, i))),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(28, 16, 28, 0),
              sliver: SliverToBoxAdapter(
                child: _QuickActions(onScan: () => startScanFlow(context), onNewExam: newExam),
              ),
            ),
          ] else ...[
            // Sol üstte tüm menü, yanında her zaman açık arama kutusu.
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              sliver: SliverToBoxAdapter(
                child: Row(children: [
                  MenuButton(onTab: (i) => homeGoTab(context, i)),
                  const SizedBox(width: 10),
                  Expanded(child: SearchBox(onTab: (i) => homeGoTab(context, i))),
                ]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              sliver: SliverToBoxAdapter(child: hero),
            ),
          ],
          if (!wide)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              sliver: SliverToBoxAdapter(
                child: _QuickActions(onScan: () => startScanFlow(context), onNewExam: newExam),
              ),
            ),
          SliverToBoxAdapter(child: UpdateBanner(padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 12, wide ? 28 : 16, 0))),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 14, wide ? 28 : 16, 0),
            sliver: const SliverToBoxAdapter(child: TopicToExamCard()),
          ),
          if ((unreadCounts(store), reviewCount) case ((final u, final m), final r) when u > 0 || r > 0 || (!wide && m > 0))
            SliverPadding(
              padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 12, wide ? 28 : 16, 0),
              sliver: SliverToBoxAdapter(
                child: Card(
                  margin: EdgeInsets.zero,
                  color: (u > 0 ? NColors.coral : NColors.amber).withValues(alpha: 0.10),
                  child: ListTile(
                    leading: const SectionIcon(Section.unread, size: 40),
                    title: Text(tr('Okunamayan kâğıtlar'), style: const TextStyle(fontWeight: FontWeight.w800)),
                    subtitle: Text([
                      if (u > 0) tr('{0} okunamayan kâğıt', [u]),
                      if (r > 0) tr('{0} kâğıt kontrol bekliyor', [r]),
                      if (m > 0) tr('{0} öğrencinin kâğıdı okutulmadı', [m]),
                    ].join(' · ')),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => UnreadScansScreen.open(context),
                  ),
                ),
              ),
            ),
          // Yeni kullanıcıya (ilk birkaç sınav) "Neden Netice?" karşılaştırması.
          if (store.exams.length < 3)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 12, wide ? 28 : 16, 0),
              sliver: const SliverToBoxAdapter(child: WhyNeticeBanner()),
            ),
          if (store.hasDemo && AppStore.showDemoNotice)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 12, wide ? 28 : 16, 0),
              sliver: const SliverToBoxAdapter(child: DemoDataCard()),
            ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(wide ? 28 : 16, wide ? 20 : 16, wide ? 28 : 16, 0),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: wide ? 4 : 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: wide ? 138 : 136,
              ),
              delegate: SliverChildListDelegate(stats),
            ),
          ),
          if (store.showPromo)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(wide ? 28 : 16, 4, wide ? 28 : 16, 4),
              sliver: const SliverToBoxAdapter(child: PromoCard()),
            ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: wide ? 28 : 16),
            sliver: const SliverToBoxAdapter(child: AdSlot.card(AdPage.home)),
          ),
          if (wide)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 32),
              sliver: SliverToBoxAdapter(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          examsTitle,
                          if (store.exams.isEmpty) emptyCard,
                          if (store.exams.isNotEmpty) examList(3),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      width: 380,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SectionTitle(tr('Analiz ve raporlar')),
                          _Insights(warnings: earlyWarnings(store)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: wide ? 28 : 16),
              sliver: SliverToBoxAdapter(child: examsTitle),
            ),
            if (store.exams.isEmpty)
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(child: emptyCard),
              ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              sliver: SliverToBoxAdapter(child: store.exams.isEmpty ? const SizedBox() : examList(2)),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionTitle(tr('Analiz ve raporlar')),
                    _Insights(warnings: earlyWarnings(store)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    ),
    );
  }
}

/// Masaüstü panosunun üstündeki büyük kısayol kartları.
class _QuickActions extends StatelessWidget {
  final VoidCallback onScan;
  final VoidCallback onNewExam;
  const _QuickActions({required this.onScan, required this.onNewExam});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Section.scan, tr('Kâğıt okut'), tr('Fotoğraf, taranmış PDF ya da telefondan'), NColors.emerald, onScan),
      (Section.newExam, tr('Yeni sınav'), tr('Cevap anahtarıyla başlayın'), const Color(0xFF15803D), onNewExam),
      (
        Section.booklet,
        tr('Kitapçık hazırla'),
        tr('Soru bankasından sınav kâğıdı'),
        const Color(0xFFBE123C),
        () => BookletWizardScreen.open(context),
      ),
      (
        Section.compare,
        tr('Şube karşılaştırması'),
        tr('Şubeleri yan yana karşılaştırın'),
        const Color(0xFF0F766E),
        () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CompareScreen())),
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 600) {
          // Telefonda: "Okut" zaten üstteki büyük düğmede; burada dört yuvarlak kısayol.
          final mobile = [
            items[1],
            items[2],
            items[3],
            (
              Section.stats,
              tr('Genel analiz'),
              '',
              const Color(0xFF0E7490),
              () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GeneralStatsScreen())),
            ),
          ];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (icon, title, _, color, run) in mobile)
                Expanded(
                  child: _MiniAction(section: icon, label: title, color: color, onTap: run),
                ),
            ],
          );
        }
        final cols = c.maxWidth >= 860 ? 4 : 2;
        return ServiceGrid(
          columns: cols,
          children: [
            for (final (i, (icon, title, sub, color, run)) in items.indexed)
              ServiceCard(section: icon, title: title, subtitle: sub, accent: color, onTap: run, hero: i == 0),
          ],
        );
      },
    );
  }
}

/// Lacivert zemin üstünde altın "PRO" etiketi; denemede kalan gün de yazılır.
class ProChip extends StatelessWidget {
  final int? trialDays;
  const ProChip({super.key, this.trialDays});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF7D774), Color(0xFFE0A93B)]),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.workspace_premium_rounded, size: 13, color: Color(0xFF3A2800)),
          const SizedBox(width: 4),
          Text(
            trialDays == null ? 'PRO' : tr('Pro deneme: {0} gün', [trialDays!]),
            style: const TextStyle(
              color: Color(0xFF3A2800),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

/// Telefon panosundaki yuvarlak kısayol: renkli simge kutusu ve altında adı.
class _MiniAction extends StatelessWidget {
  final Section section;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _MiniAction({required this.section, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: t.cardTheme.color ?? t.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: t.colorScheme.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: dark ? 0.0 : 0.16),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(child: SectionIcon(section, size: 42)),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                height: 1.2,
                fontWeight: FontWeight.w700,
                color: t.colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Erken uyarı listesi ve şube karşılaştırması kısayolu.
class _Insights extends StatelessWidget {
  final List<EarlyWarning> warnings;
  const _Insights({required this.warnings});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final school = StoreScope.of(context).school;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ServiceGrid(
          columns: 2,
          children: [
            ServiceCard(
              section: Section.compare,
              title: tr('Şube karşılaştırması'),
              subtitle: tr('Şubeleri ortalama, yayılım, düzey ve soru soru yan yana görün'),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CompareScreen())),
            ),
            ServiceCard(
              section: Section.stats,
              title: tr('Genel analiz'),
              subtitle: tr('Tüm sınıflar ve sınava giren tüm öğrenciler bir arada'),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GeneralStatsScreen())),
            ),
            ServiceCard(
              section: Section.term,
              title: tr('Dönem sonu raporu'),
              subtitle: tr('Dönem sonu notu ve öğrenci kazanım karneleri'),
              onTap: () async {
                if (await requirePro(context, ProFeature.termReport) && context.mounted) {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TermScreen()));
                }
              },
            ),
            ServiceCard(
              section: Section.school,
              title: school.isEmpty ? tr('Kurum bilgilerini girin') : school.name,
              subtitle: school.isEmpty
                  ? tr('Raporlarda resmi yazı başlığı olarak kullanılır')
                  : [
                      if (school.district.isNotEmpty || school.province.isNotEmpty)
                        [school.district, school.province].where((e) => e.isNotEmpty).join(' / '),
                      if (school.subject.isNotEmpty) school.subject,
                      school.official ? tr('Resmi başlık açık') : tr('Resmi başlık kapalı'),
                    ].join(' · '),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SchoolScreen())),
            ),
          ],
        ),
        if (warnings.isNotEmpty) ...[
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Row(
                    children: [
                      const SectionIcon(Section.review, size: 42),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr('Dikkat gerektiren öğrenciler ({0})', [warnings.length]),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              tr('Yalnızca size gösterilen bir hatırlatmadır.'),
                              style: TextStyle(color: muted, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                for (final w in warnings.take(4))
                  ListTile(
                    dense: true,
                    title: Text(w.student.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${w.student.className} · ${w.reason}'),
                    trailing: Text(
                      L10n.percent(w.lastPct.round()),
                      style: const TextStyle(fontWeight: FontWeight.w800, fontFeatures: tabular, color: NColors.coral),
                    ),
                    onTap: () =>
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (_) => StudentDetailScreen(studentId: w.student.id))),
                  ),
                if (warnings.length > 4)
                  TextButton(
                    onPressed: () => showSheet(
                      context: context,
                      showDragHandle: true,
                      isScrollControlled: true,
                      builder: (ctx) => SafeArea(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              for (final w in warnings)
                                ListTile(
                                  title: Text(w.student.fullName),
                                  subtitle: Text('${w.student.className} · ${w.reason}'),
                                  trailing: Text(L10n.percent(w.lastPct.round())),
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    Navigator.of(context).push(
                                      MaterialPageRoute(builder: (_) => StudentDetailScreen(studentId: w.student.id)),
                                    );
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    child: Text(tr('Tümünü göster ({0})', [warnings.length])),
                  ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Ana ekrandaki bilgi: uygulama çevrimdışı çalışır, veriler bu cihazda kalır.
class OfflineNotice extends StatelessWidget {
  final bool onDark;
  const OfflineNotice({super.key, this.onDark = false});

  static String get title => tr('Çevrimdışı çalışır · Verileriniz bu cihazda');
  static String get adsLine => tr('Üçüncü taraf reklam yok · Sizi izleyen reklam ağı yok');
  static String get adsDetail => tr(
    'Netice\'de üçüncü taraf reklam ve reklam ağı yoktur: reklam kimliğiniz okunmaz, hiçbir reklam şirketi sizi izlemez ve bilgileriniz kimseye satılmaz. Zaman zaman gördüğünüz tanıtımlar yalnızca Netice geliştiricisinin kendi uygulamaları, web siteleri ve ürünleri içindir. Netice Pro\'da bu tanıtımlar da gösterilmez.',
  );
  static String get detail => tr(
    'Netice internet olmadan çalışır. Öğrenci, sınav ve sonuç bilgileriniz yalnızca bu telefonda (veya bilgisayarda), uygulamanın kendi klasöründe saklanır; geliştiriciye ya da başka bir sunucuya gönderilmez.\n\nYalnızca sizin seçtiğiniz durumlarda veri cihazdan çıkar: bir raporu veya yedeği paylaştığınızda ya da Ayarlar > Hesap bölümünden isteğe bağlı Google Drive yedeğini açtığınızda (yedek kendi Google hesabınıza gider).\n\nUygulamayı silmeden önce yedek alın; aksi hâlde veriler telefonla birlikte silinir.',
  );

  static void show(BuildContext context) => showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.phonelink_lock_rounded, color: NColors.emerald),
      title: Text(tr('Verileriniz sizde kalır')),
      content: SingleChildScrollView(child: Text('$detail\n\n$adsDetail')),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Anladım')))],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final fg = onDark
        ? Colors.white.withValues(alpha: 0.85)
        : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.75);
    return Material(
      color: onDark ? Colors.white.withValues(alpha: 0.08) : NColors.emerald.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => show(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            children: [
              Icon(Icons.wifi_off_rounded, size: 16, color: onDark ? const Color(0xFF7BE0B4) : NColors.emerald),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(color: fg, fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      adsLine,
                      style: TextStyle(color: fg, fontSize: 11.5, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Icon(Icons.info_outline_rounded, size: 16, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}

/// Alt menü: yüzen, yuvarlatılmış bir bar. Seçili sekme zümrüt bir hap
/// içinde simge ve adıyla öne çıkar, diğerleri yalnızca simgeyle durur.
/// Gece/gündüz arasında tek dokunuşla geçiş. Simge açık olan modu gösterir.
class _ThemeToggle extends StatelessWidget {
  final bool onDark;
  const _ThemeToggle({this.onDark = false});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final icon = AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      transitionBuilder: (child, a) => RotationTransition(
        turns: Tween(begin: 0.6, end: 1.0).animate(a),
        child: ScaleTransition(scale: a, child: child),
      ),
      // Simge şu anki modu gösterir: gündüz güneş, gece ay (kullanıcı, 2026-12-02).
      child: Icon(dark ? Icons.dark_mode_rounded : Icons.light_mode_rounded, key: ValueKey(dark)),
    );
    void toggle() {
      HapticFeedback.selectionClick();
      store.setThemeMode(dark ? 'light' : 'dark');
    }

    final tip = dark ? tr('Gündüz moduna geç') : tr('Gece moduna geç');
    if (!onDark) return IconButton(tooltip: tip, onPressed: toggle, icon: icon);
    return IconButton.filledTonal(
      style: IconButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.12),
        foregroundColor: dark ? const Color(0xFFFCD34D) : Colors.white,
      ),
      tooltip: tip,
      onPressed: toggle,
      icon: icon,
    );
  }
}

/// Alt menü: yüzen cam görünümlü şerit. Seçili sekmenin arkasında kayan
/// zümrüt bir hap durur; tüm sekmelerin adı her zaman görünür.
class _Dock extends StatelessWidget {
  final List<(IconData, IconData, String)> tabs;
  final int index;
  final ValueChanged<int> onSelect;
  const _Dock({required this.tabs, required this.index, required this.onSelect});

  static const _dur = Duration(milliseconds: 320);
  static const _curve = Curves.easeOutBack;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.62 : 0.5);
    final active = dark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);
    final scale = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15);
    return SafeArea(
      minimum: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: NColors.ink.withValues(alpha: dark ? 0.55 : 0.16),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
              BoxShadow(color: NColors.emerald.withValues(alpha: dark ? 0.10 : 0.06), blurRadius: 40, spreadRadius: -8),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: 74,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: dark
                        ? [NDesign.current.containerDark.withValues(alpha: 0.94), NDesign.current.surfaceDark.withValues(alpha: 0.94)]
                        : [Colors.white.withValues(alpha: 0.96), const Color(0xFFF7F8FB).withValues(alpha: 0.94)],
                  ),
                  border: Border.all(
                    color: dark ? Colors.white.withValues(alpha: 0.08) : NColors.ink.withValues(alpha: 0.07),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, c) {
                    final w = c.maxWidth / tabs.length;
                    const pillW = 52.0, pillH = 32.0;
                    return Stack(
                      children: [
                        // Kayan zümrüt hap.
                        AnimatedPositioned(
                          duration: _dur,
                          curve: _curve,
                          left: w * index + (w - pillW) / 2,
                          top: 9,
                          width: pillW,
                          height: pillH,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: emeraldGradient,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: NColors.emerald.withValues(alpha: dark ? 0.45 : 0.38),
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            for (final (i, (icon, sel, label)) in tabs.indexed)
                              Expanded(
                                child: Semantics(
                                  button: true,
                                  selected: i == index,
                                  label: label,
                                  excludeSemantics: true,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(22),
                                    splashColor: NColors.emerald.withValues(alpha: 0.12),
                                    highlightColor: Colors.transparent,
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      onSelect(i);
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 9),
                                        SizedBox(
                                          height: pillH,
                                          child: Center(
                                            child: AnimatedScale(
                                              duration: _dur,
                                              curve: _curve,
                                              scale: i == index ? 1.08 : 1,
                                              child: Icon(
                                                i == index ? sel : icon,
                                                size: 23,
                                                color: i == index ? NColors.onGreen : muted,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2),
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: AnimatedDefaultTextStyle(
                                              duration: _dur,
                                              style: TextStyle(
                                                fontFamily: t.textTheme.labelSmall?.fontFamily,
                                                fontSize: 11.5,
                                                height: 1.1,
                                                letterSpacing: 0.1,
                                                fontWeight: i == index ? FontWeight.w800 : FontWeight.w600,
                                                color: i == index ? active : muted,
                                              ),
                                              child: Text(label, maxLines: 1, softWrap: false, textScaler: scale),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ana sayfada örnek veriler varken gösterilir; tek dokunuşla silinir.
class DemoDataCard extends StatelessWidget {
  const DemoDataCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return Card(
      color: NColors.amber.withValues(alpha: 0.12),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: NColors.amber),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                tr('Gördüğünüz sınıflar ve sınavlar uygulamayı tanımanız için eklenen örneklerdir.'),
                style: const TextStyle(height: 1.35),
              ),
            ),
            TextButton(
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(tr('Örnek veriler silinsin mi?')),
                    content: Text(
                      tr(
                        'Örnek öğrenciler, örnek sınavlar ve kâğıtları silinir. Sizin eklediğiniz sınıf ve sınavlara dokunulmaz.',
                      ),
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sil'))),
                    ],
                  ),
                );
                if (ok != true || !context.mounted) return;
                store.clearDemo();
                toast(context, tr('Örnek veriler silindi.'));
              },
              child: Text(tr('Örnekleri sil')),
            ),
          ],
        ),
      ),
    );
  }
}

/// Panoda "Konudan sınava": öğretmenin bütün yolunu açan kart (yeşil zemin, beyaz yazı).
class TopicToExamCard extends StatelessWidget {
  const TopicToExamCard({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final steps = [tr('Kaynakçalı not'), tr('Tarzlı sorular'), tr('Kitapçık'), tr('Optik form'), tr('Okuma'), tr('Analiz')];
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => TopicToExamScreen.open(context),
        child: Ink(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(colors: [Color(0xFF059669), NColors.emerald], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Row(children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
              child: const Icon(Icons.route_rounded, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Konudan sınava'), style: t.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final (i, s) in steps.indexed)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(20)),
                      child: Text('${i + 1}. $s', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                ]),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white),
          ]),
        ),
      ),
    );
  }
}

/// Ana sayfa "Son sınavlar" için bir sınavın özet sayıları (bir kez hesaplanır).
class _ExamInfo {
  final int results, read, total, review;
  final List<double> scores;
  const _ExamInfo({required this.results, required this.read, required this.total, required this.review, required this.scores});
  double? get mean => scores.isEmpty ? null : scores.reduce((a, b) => a + b) / scores.length;
}

/// Sınıf ya da ders kartının toplamları.
class _GroupInfo {
  final int read, total, review;
  final double? mean;
  final DateTime last, first;
  const _GroupInfo(
      {required this.read, required this.total, required this.review, required this.mean, required this.last, required this.first});
}
