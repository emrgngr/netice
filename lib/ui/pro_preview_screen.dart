import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../core/pro.dart';
import '../core/store.dart';
import '../core/term.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../reports/pdf_documents.dart';
import 'pro_screen.dart';
import 'term_screen.dart';
import 'theme.dart';
import 'widgets.dart';
import 'zoom_view.dart';

/// Kilitli önizlemede gösterilen bir belge (ör. öğrenci karnesi).
class ProPreviewDoc {
  final String label;
  final ProFeature feature;

  /// "Pro ile indir" düğmesinin üstündeki açıklama.
  final String note;

  /// Belge öğrenci başınaysa seçilebilecek öğrenciler; değilse boş.
  final List<(String id, String name)> students;

  /// Belgenin PDF'i; öğrenci başına belgede seçilen öğrenciyle çağrılır.
  final Future<Uint8List> Function(String? studentId) build;

  const ProPreviewDoc({
    required this.label,
    required this.feature,
    required this.note,
    required this.build,
    this.students = const [],
  });
}

/// Pro belgesinin, öğretmenin kendi verileriyle hazırlanmış filigranlı
/// önizlemesi. İlk sayfanın yalnız üst bölümü okunur; kalanı bulanıktır.
/// Buradan yazdırma, paylaşma ya da kaydetme yapılamaz. Pro alınınca yerine
/// [onUnlocked] ile belgenin kendisi açılır.
class ProPreviewScreen extends StatefulWidget {
  final String title;
  final List<ProPreviewDoc> docs;
  final String? initialStudentId;
  final Route<void> Function(String? studentId) onUnlocked;

  const ProPreviewScreen({
    super.key,
    required this.title,
    required this.docs,
    required this.onUnlocked,
    this.initialStudentId,
  });

  @override
  State<ProPreviewScreen> createState() => _ProPreviewScreenState();
}

/// Önizleme sayfası: üst bölüm için okunur, kalanı için çok düşük
/// çözünürlüklü görüntü.
class _Page {
  final Uint8List sharp, blurred;
  final double aspect;
  const _Page(this.sharp, this.blurred, this.aspect);
}

class _ProPreviewScreenState extends State<ProPreviewScreen> {
  int _doc = 0;
  late String? _student = widget.initialStudentId;
  late Future<_Page> _page = _render();

  ProPreviewDoc get _current => widget.docs[_doc];

  /// Seçili öğrenci bu belgede yoksa listedeki ilk öğrenci.
  String? get _studentId {
    final s = _current.students;
    if (s.isEmpty) return null;
    return s.any((x) => x.$1 == _student) ? _student : s.first.$1;
  }

  Future<_Page> _render() async {
    final pdf = await _current.build(_studentId);
    final sharp = await Printing.raster(pdf, pages: const [0], dpi: 150).first;
    final low = await Printing.raster(pdf, pages: const [0], dpi: 12).first;
    return _Page(await sharp.toPng(), await low.toPng(), sharp.width / sharp.height);
  }

  void _select({int? doc, String? student}) => setState(() {
        _doc = doc ?? _doc;
        _student = student ?? _student;
        _page = _render();
      });

  Future<void> _unlock() async {
    final nav = Navigator.of(context);
    final id = _studentId;
    if (await requirePro(context, _current.feature) && mounted) nav.pushReplacement(widget.onUnlocked(id));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final students = _current.students;
    return Scaffold(
      appBar: AppBar(title: FitText(widget.title, maxLines: 2)),
      body: Column(children: [
        if (widget.docs.length > 1)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Wrap(spacing: 8, runSpacing: 6, alignment: WrapAlignment.center, children: [
              for (final (i, d) in widget.docs.indexed)
                ChoiceChip(
                  label: Text(d.label),
                  labelStyle: const TextStyle(fontSize: 13),
                  labelPadding: EdgeInsets.zero,
                  showCheckmark: false,
                  selected: i == _doc,
                  onSelected: (_) => _select(doc: i),
                ),
            ]),
          ),
        if (students.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: DropdownButtonFormField<String>(
                  // Belge değişince seçim yeni listeye göre kurulsun.
                  key: ValueKey('onizleme-ogrenci-$_doc'),
                  initialValue: _studentId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: tr('Karnesi gösterilecek öğrenci'),
                    prefixIcon: const Icon(Icons.person_search_outlined),
                    isDense: true,
                  ),
                  items: [for (final s in students) DropdownMenuItem(value: s.$1, child: Text(s.$2))],
                  onChanged: (v) => _select(student: v),
                ),
              ),
            ),
          ),
        Expanded(
          child: FutureBuilder<_Page>(
            future: _page,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
              final page = s.data;
              if (page == null) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(tr('Önizleme hazırlanamadı.'), textAlign: TextAlign.center),
                  ),
                );
              }
              return ZoomablePdfPages.lazy(
                pageCount: 1,
                aspectRatioOf: (_) => page.aspect,
                pageBuilder: (_, _) => _LockedPage(page),
                pageDecoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [BoxShadow(color: NColors.ink.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 6))],
                ),
              );
            },
          ),
        ),
        Material(
          color: scheme.surface,
          elevation: 12,
          child: SafeArea(
            top: false,
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(
                      _current.note,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: scheme.onSurface.withValues(alpha: 0.8), fontSize: 14, height: 1.4),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      key: const ValueKey('pro-ile-indir'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(54),
                        backgroundColor: NColors.deepEmerald,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        textStyle: TextStyle(fontFamily: NTheme.family, fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                      onPressed: _unlock,
                      icon: const Icon(Icons.lock_open_rounded),
                      // Mağaza satışı kapalı derlemede "Pro ile indir" demek yanıltır.
                      label: Text(ProService.salesDisabled ? tr('Pro\'yu incele') : tr('Pro ile indir')),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

/// Üstü okunur, aşağı doğru bulanıklaşan, filigranlı sayfa.
class _LockedPage extends StatelessWidget {
  final _Page page;
  const _LockedPage(this.page);

  /// Okunur bölümün bittiği ve bulanıklığın tam olduğu yükseklik oranları.
  static const _clear = 0.30, _hidden = 0.40;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: LayoutBuilder(builder: (context, box) {
          final w = box.maxWidth;
          return Stack(fit: StackFit.expand, children: [
            ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: w / 130, sigmaY: w / 130),
              child: Image.memory(page.blurred, fit: BoxFit.fill, filterQuality: FilterQuality.medium, gaplessPlayback: true),
            ),
            ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (r) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black, Colors.transparent],
                stops: [_clear, _hidden],
              ).createShader(r),
              child: Image.memory(page.sharp, fit: BoxFit.fill, filterQuality: FilterQuality.medium, gaplessPlayback: true),
            ),
            ExcludeSemantics(
              child: ClipRect(
                child: OverflowBox(
                  maxWidth: double.infinity,
                  maxHeight: double.infinity,
                  child: Transform.rotate(
                    angle: -math.pi / 6,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      for (var i = 0; i < 5; i++)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: w * 0.075),
                          child: Text(
                            tr('ÖNİZLEME'),
                            textScaler: TextScaler.noScaling,
                            style: TextStyle(
                              color: NColors.ink.withValues(alpha: 0.13),
                              fontSize: w * 0.13,
                              height: 1,
                              fontWeight: FontWeight.w900,
                              letterSpacing: w * 0.012,
                            ),
                          ),
                        ),
                    ]),
                  ),
                ),
              ),
            ),
          ]);
        }),
      );
}

/// Dönem sonu raporu ekranını açar. Pro değilse, son sınavın sınıfının dönem
/// belgelerini filigranlı önizlemeyle gösterir; gösterecek sonuç yoksa Pro
/// tanıtımını açar.
Future<void> openTermReport(BuildContext context) async {
  final store = StoreScope.of(context);
  final nav = Navigator.of(context);
  final report = store.isPro ? null : _defaultReport(store);
  if (report == null) {
    if (await requirePro(context, ProFeature.termReport)) await nav.push(MaterialPageRoute(builder: (_) => const TermScreen()));
    return;
  }
  final students = [
    for (final r in report.rows)
      if (r.average != null) (r.student.id, r.student.fullName),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  final school = store.reportSchool;
  final note = tr('{0} sınıfının dönem belgeleri hazır. Pro ile tamamını açın, PDF olarak indirin ya da yazdırın.', [report.className]);
  await nav.push(MaterialPageRoute(
    builder: (_) => ProPreviewScreen(
      title: tr('Dönem sonu raporu'),
      docs: [
        ProPreviewDoc(
          label: tr('Dönem not çizelgesi'),
          feature: ProFeature.termReport,
          note: note,
          build: (_) => buildTermGradesPdf(report, school: school),
        ),
        if (students.isNotEmpty)
          ProPreviewDoc(
            label: tr('Dönem kazanım karnesi'),
            feature: ProFeature.studentCards,
            note: note,
            students: students,
            build: (id) => buildTermCardsPdf(report, school: school, onlyStudentId: id),
          ),
        ProPreviewDoc(
          label: tr('Kazanım takip çizelgesi'),
          feature: ProFeature.outcomeTracking,
          note: note,
          build: (_) => buildOutcomeTrackingPdf(report, school: school),
        ),
      ],
      onUnlocked: (_) => MaterialPageRoute(builder: (_) => const TermScreen()),
    ),
  ));
}

TermReport? _defaultReport(AppStore store) {
  final d = TermReport.defaultSelection(store, DateTime.now());
  if (d == null) return null;
  final exams = TermReport.examsOf(store, d.$1, d.$2);
  return exams.isEmpty ? null : TermReport.build(store, d.$1, d.$2, exams);
}
