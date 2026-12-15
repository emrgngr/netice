import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../bank/bank_analysis.dart';
import '../bank/bank_store.dart';
import '../bank/personal_review.dart';
import '../core/models.dart';
import '../core/pro.dart';
import '../core/progress.dart';
import '../core/scoring.dart';
import '../core/store.dart';
import '../core/term.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../omr/form_layout.dart';
import '../omr/kid_layout.dart';
import '../reports/student_bundle.dart';
import 'annotated_sheet.dart';
import 'exam_screen.dart' show developmentNotes, developmentHistory;
import 'pro_screen.dart';
import 'report_preview_screen.dart';
import 'section_icons.dart';
import 'select_delete.dart' show SelectCheck;
import 'service_cards.dart' show ServiceGrid;
import 'illustrations.dart';
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Okutulan kâğıdın fotoğrafına sonuçları çizip JPEG olarak verir
/// (toplu çıktıdaki "İşaretli kâğıt" sayfası için). Görüntü yoksa null.
Future<Uint8List?> renderMarkedSheet(AppStore store, Exam exam, Result r, {double width = 1240, bool marks = true}) async {
  final f = store.sheetImageFile(r.sheet);
  if (f == null) return null;
  try {
    final codec = await ui.instantiateImageCodec(await f.readAsBytes());
    final src = (await codec.getNextFrame()).image;
    final template = exam.kidForm ? null : store.templateById(exam.templateId);
    final kid = kidLayoutFor(exam);
    final aspect = kid != null
        ? 1 / kid.aspect
        : (template == null ? FormLayout.pageWidth / FormLayout.pageHeight : 1 / template.aspect);
    final w = width, h = (width / aspect).roundToDouble();
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = Colors.white);
    canvas.drawImageRect(src, Rect.fromLTWH(0, 0, src.width.toDouble(), src.height.toDouble()), Rect.fromLTWH(0, 0, w, h),
        Paint()..filterQuality = FilterQuality.high);
    if (marks) SheetMarksPainter(exam: exam, result: r, booklet: r.sheet.booklet, template: template).paint(canvas, Size(w, h));
    final out = await rec.endRecording().toImage(w.round(), h.round());
    final data = await out.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (data == null) return null;
    final (iw, ih, raw) = (out.width, out.height, data.buffer.asUint8List());
    return await _jpegInIsolate(iw, ih, raw);
  } catch (_) {
    return null;
  }
}

/// Ayrı fonksiyon: Isolate.run'a verilen kapanış yalnız piksel verisini
/// taşısın (ekranı/görüntüyü yakalarsa gönderilemez).
Future<Uint8List> _jpegInIsolate(int iw, int ih, Uint8List raw) => Isolate.run(() => Uint8List.fromList(img.encodeJpg(
    img.Image.fromBytes(width: iw, height: ih, bytes: raw.buffer, numChannels: 4, order: img.ChannelOrder.rgba),
    quality: 86)));

/// Sınavın dönemi: sınavın tarihine düşen dönemde aynı sınıfın okunan sınavları.
TermReport? termReportFor(AppStore store, Exam exam) {
  final term = Term.around(exam.date).firstWhere((t) => t.contains(exam.date), orElse: () => Term.around(exam.date).last);
  final exams = store.exams
      .where((e) => e.className == exam.className && term.contains(e.date) && store.resultsOf(e).isNotEmpty)
      .toList();
  if (exams.isEmpty) return null;
  return TermReport.build(store, exam.className, term, exams);
}

/// Toplu çıktı için sınavın bütün verisini hazırlar.
StudentBundleData bundleDataFor(AppStore store, Exam exam) {
  final results = store.resultsOf(exam);
  final ids = [for (final r in results) r.sheet.studentId];
  final bank = BankStore.instance;
  final reviews = PersonalReview.coverableTopics(exam, bank) == 0
      ? const <StudentReview>[]
      : PersonalReview.build(exam, results, store.studentById, bank, o: const ReviewOptions(perStudent: 10, seed: 1));
  return StudentBundleData(
    exam: exam,
    results: results,
    students: store.studentById,
    school: store.reportSchool,
    histories: {
      for (final id in ids)
        if (id != null && store.studentById[id] != null) id: historyOf(store, store.studentById[id]!),
    },
    notes: developmentNotes(store, ids),
    kidHistory: developmentHistory(store, exam, ids),
    studyTopics: BankAnalysis.studyTopics(exam, results, bank),
    hasSheetImage: (r) => store.sheetImageFile(r.sheet) != null,
    sheetImage: (r) => renderMarkedSheet(store, exam, r),
    term: termReportFor(store, exam),
    reviews: reviews,
    reviewImage: (id) => bank.imageFile(id)?.readAsBytesSync(),
    tipsFor: (t) => bank.notesFor(t),
  );
}

/// "Toplu belge çıktısı": öğrenci kartındaki belgeleri (karne, geçmiş ve
/// gelişim, işaretli kâğıt…) seçilen öğrenciler için sırayla tek PDF'te
/// ya da öğrenci başına ayrı PDF'lerle (ZIP) verir.
class StudentBundleScreen extends StatefulWidget {
  final String examId;

  /// Açılışta seçili gelecek öğrenciler (boşsa tüm öğrenciler).
  final Set<String> initialStudents;

  /// Açılışta seçili belgeler (boşsa karne + geçmiş/gelişim + işaretli kâğıt).
  final Set<StudentDoc> initialDocs;
  const StudentBundleScreen({super.key, required this.examId, this.initialStudents = const {}, this.initialDocs = const {}});

  static Future<void> open(BuildContext context, Exam exam, {Set<String> students = const {}, Set<StudentDoc> docs = const {}}) {
    final store = StoreScope.of(context);
    if (store.resultsOf(exam).every((r) => store.studentById[r.sheet.studentId] == null)) {
      toast(context, tr('Toplu çıktı için önce kâğıt okutun ve öğrencilerle eşleştirin.'));
      return Future.value();
    }
    return Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => StudentBundleScreen(examId: exam.id, initialStudents: students, initialDocs: docs)));
  }

  @override
  State<StudentBundleScreen> createState() => _StudentBundleScreenState();
}

enum _Format { pdf, zip }

class _StudentBundleScreenState extends State<StudentBundleScreen> {
  late Set<StudentDoc> _docs;
  bool _all = true;
  final _picked = <String>{};
  final _classes = <String>{};
  var _sort = BundleSort.number;
  var _byStudent = true;
  var _dividers = false;
  var _duplex = false;
  var _reviewKey = false;
  var _format = _Format.pdf;
  var _query = '';
  bool _init = false;
  StudentBundleData? _data;

  @override
  void initState() {
    super.initState();
    _docs = widget.initialDocs.isEmpty ? {StudentDoc.card, StudentDoc.history, StudentDoc.sheet} : {...widget.initialDocs};
    if (widget.initialStudents.isNotEmpty) {
      _all = false;
      _picked.addAll(widget.initialStudents);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_init) return;
    _init = true;
    _data = _makeData(StoreScope.of(context));
  }

  Exam? get _exam => StoreScope.of(context).exams.where((e) => e.id == widget.examId).firstOrNull;

  StudentBundleData? _makeData(AppStore store) {
    final exam = store.exams.where((e) => e.id == widget.examId).firstOrNull;
    return exam == null ? null : bundleDataFor(store, exam);
  }

  List<StudentDoc> get _offered => [
        for (final d in StudentDoc.values)
          if (d != StudentDoc.certificate || _data!.exam.kidStyle) d,
      ];

  List<String> get _chosenStudents {
    final d = _data!;
    final base = [
      for (final s in d.candidates)
        if (_classes.isEmpty || _classes.contains(s.className))
          if (_all || _picked.contains(s.id)) s.id,
    ];
    return d.sorted(base, _sort);
  }

  List<StudentDoc> get _chosenDocs => [for (final d in StudentDoc.values) if (_docs.contains(d) && _offered.contains(d)) d];

  (IconData, Color, String) _docInfo(StudentDoc d) => switch (d) {
        StudentDoc.card => (Icons.badge_outlined, const Color(0xFF10B981), tr('Sınıfla karşılaştırmalı tek sayfa karne')),
        StudentDoc.history => (Icons.timeline_rounded, const Color(0xFF6C7FD8), tr('Tüm sınavları, gelişim çizgisi ve kazanımları')),
        StudentDoc.sheet => (Icons.image_search_rounded, const Color(0xFFF59E0B), tr('Okutulan kâğıdın üzerinde doğru ve yanlışlar')),
        StudentDoc.answers => (Icons.fact_check_outlined, const Color(0xFF0EA5E9), tr('Her sorunun cevabı, doğru cevabı ve kazanımı')),
        StudentDoc.review => (Icons.assignment_ind_outlined, const Color(0xFF8B5CF6), tr('Yanlışlarına benzer sorular, soru bankasından')),
        StudentDoc.reflection => (Icons.rate_review_outlined, const Color(0xFFEC4899), tr('Öğrencinin kendi hatalarını değerlendirdiği kâğıt')),
        StudentDoc.term => (Icons.calendar_month_outlined, const Color(0xFF14B8A6), tr('Bu dönemin tüm sınavlarıyla kazanım karnesi')),
        StudentDoc.certificate => (Icons.workspace_premium_outlined, const Color(0xFFEF6C4D), tr('Yıldızlı tebrik belgesi')),
      };

  ProFeature? _proOf(StudentDoc d) => switch (d) {
        StudentDoc.card || StudentDoc.certificate => ProFeature.studentCards,
        StudentDoc.review => ProFeature.personalReview,
        StudentDoc.term => ProFeature.termReport,
        _ => null,
      };

  Future<bool> _checkPro() async {
    final need = {for (final d in _chosenDocs) ?_proOf(d)};
    for (final f in need) {
      if (!await requirePro(context, f) || !mounted) return false;
    }
    return true;
  }

  String get _baseName {
    final e = _data!.exam;
    return '${safeFileName(e.name)}_ogrenci_belgeleri';
  }

  /// Belgeyi ilerleme penceresiyle hazırlar.
  Future<Uint8List?> _build() async {
    final students = _chosenStudents, docs = _chosenDocs;
    if (docs.isEmpty) {
      toast(context, tr('En az bir belge seçin.'));
      return null;
    }
    if (students.isEmpty) {
      toast(context, tr('En az bir öğrenci seçin.'));
      return null;
    }
    if (!await _checkPro()) return null;
    final progress = ValueNotifier<(int, int)>((0, students.length * docs.length));
    if (!mounted) return null;
    final nav = Navigator.of(context);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: ValueListenableBuilder<(int, int)>(
            valueListenable: progress,
            builder: (ctx, v, _) => Column(mainAxisSize: MainAxisSize.min, children: [
              const SizedBox(height: 6),
              GlossyIcon(Icons.print_rounded, const Color(0xFF34D399), NColors.deepEmerald, size: 52),
              const SizedBox(height: 14),
              Text(tr('Belgeler hazırlanıyor'), style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(value: v.$2 == 0 ? null : v.$1 / v.$2, minHeight: 8),
              ),
              const SizedBox(height: 8),
              Text(tr('{0} / {1} belge', [v.$1, v.$2])),
            ]),
          ),
        ),
      ),
    );
    final opts = BundleOptions(byStudent: _byStudent, dividers: _dividers, duplex: _duplex, reviewKey: _reviewKey);
    try {
      return _format == _Format.zip
          ? await buildStudentBundleZip(_data!, order: students, docs: docs, options: opts, onProgress: (a, b) => progress.value = (a, b))
          : await buildStudentBundlePdf(_data!, order: students, docs: docs, options: opts, onProgress: (a, b) => progress.value = (a, b));
    } catch (e) {
      if (mounted) toast(context, tr('Belgeler hazırlanamadı: {0}', [errorText(e)]));
      return null;
    } finally {
      nav.pop();
    }
  }

  Future<void> _preview() async {
    final bytes = await _build();
    if (bytes == null || !mounted) return;
    await ReportPreviewScreen.open(context,
        title: tr('Toplu öğrenci belgeleri'), fileName: '$_baseName.pdf', build: () async => bytes);
  }

  Future<void> _print() async {
    final bytes = await _build();
    if (bytes == null) return;
    await Printing.layoutPdf(onLayout: (_) async => bytes, name: '$_baseName.pdf');
  }

  Future<void> _save() async {
    final bytes = await _build();
    if (bytes == null) return;
    final zip = _format == _Format.zip;
    try {
      final path = await FilePicker.saveFile(
          fileName: '$_baseName.${zip ? 'zip' : 'pdf'}', bytes: bytes, mimeType: zip ? 'application/zip' : 'application/pdf');
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  Future<void> _share() async {
    final bytes = await _build();
    if (bytes == null) return;
    final name = '$_baseName.${_format == _Format.zip ? 'zip' : 'pdf'}';
    if (_format == _Format.pdf) {
      await Printing.sharePdf(bytes: bytes, filename: name, subject: tr('Toplu öğrenci belgeleri'));
      return;
    }
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$name');
    await f.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'application/zip')], subject: tr('Toplu öğrenci belgeleri')));
  }

  @override
  Widget build(BuildContext context) {
    final exam = _exam;
    final d = _data;
    if (exam == null || d == null) return const Scaffold();
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final wide = MediaQuery.sizeOf(context).width >= 760;
    final students = _chosenStudents;
    final docs = _chosenDocs;
    final classes = {for (final s in d.candidates) s.className}.toList()..sort();
    final count = [for (final id in students) for (final k in docs) if (d.available(k, id)) 1].length;

    Widget section(String title, Widget child, {Widget? trailing}) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(title, trailing: trailing),
          child,
        ]);

    final docCards = section(
      tr('1. Hangi belgeler?'),
      LayoutBuilder(builder: (context, c) {
        final cols = ((c.maxWidth + 12) ~/ (230 + 12)).clamp(2, 4);
        return ServiceGrid(columns: cols, gap: 12, children: [
          for (final k in _offered)
            _ChoiceCard(
              icon: _docInfo(k).$1,
              color: _docInfo(k).$2,
              title: studentDocTitle(k),
              subtitle: _docInfo(k).$3,
              note: tr('{0} / {1} öğrenci', [d.candidates.where((s) => d.available(k, s.id)).length, d.candidates.length]),
              pro: _proOf(k) != null && !StoreScope.of(context).isPro,
              picked: _docs.contains(k),
              onTap: () => setState(() => _docs.contains(k) ? _docs.remove(k) : _docs.add(k)),
            ),
        ]);
      }),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        TextButton(onPressed: () => setState(() => _docs.addAll(_offered)), child: Text(tr('Hepsi'))),
        TextButton(onPressed: () => setState(_docs.clear), child: Text(tr('Hiçbiri'))),
      ]),
    );

    final q = _query.trim().toLowerCase();
    final visible = [
      for (final id in d.sorted(d.candidates.map((s) => s.id), _sort))
        if ((_classes.isEmpty || _classes.contains(d.students[id]!.className)) &&
            (q.isEmpty || d.students[id]!.fullName.toLowerCase().contains(q) || d.students[id]!.number.contains(q)))
          d.students[id]!,
    ];
    final studentPart = section(
      tr('2. Hangi öğrenciler?'),
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ServiceGrid(columns: 2, gap: 12, children: [
          _ChoiceCard(
            icon: Icons.groups_2_outlined,
            color: const Color(0xFF10B981),
            title: tr('Tüm öğrenciler'),
            subtitle: tr('{0} öğrenci', [d.candidates.where((s) => _classes.isEmpty || _classes.contains(s.className)).length]),
            picked: _all,
            radio: true,
            onTap: () => setState(() => _all = true),
          ),
          _ChoiceCard(
            icon: Icons.how_to_reg_outlined,
            color: const Color(0xFF6C7FD8),
            title: tr('Seçtiğim öğrenciler'),
            subtitle: tr('{0} seçili', [_picked.length]),
            picked: !_all,
            radio: true,
            onTap: () => setState(() => _all = false),
          ),
        ]),
        if (classes.length > 1) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilterChip(
                label: Text(tr('Tüm sınıflar')),
                selected: _classes.isEmpty,
                onSelected: (_) => setState(_classes.clear)),
            for (final c in classes)
              FilterChip(
                label: Text(c),
                selected: _classes.contains(c),
                onSelected: (v) => setState(() => v ? _classes.add(c) : _classes.remove(c)),
              ),
          ]),
        ],
        if (!_all) ...[
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(isDense: true, prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Ad ya da numara ara')),
            onChanged: (v) => setState(() => _query = v),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Wrap(children: [
              TextButton(onPressed: () => setState(() => _picked.addAll(visible.map((s) => s.id))), child: Text(tr('Tümünü seç'))),
              TextButton(onPressed: () => setState(() => _picked.removeAll(visible.map((s) => s.id))), child: Text(tr('Temizle'))),
            ]),
          ),
          const SizedBox(height: 10),
          LayoutBuilder(builder: (context, c) {
            final cols = ((c.maxWidth + 10) ~/ (200 + 10)).clamp(2, 5);
            return ServiceGrid(columns: cols, gap: 10, children: [
              for (final s in visible)
                _StudentChip(
                  student: s,
                  score: d.standingOf[s.id]?.result.score,
                  picked: _picked.contains(s.id),
                  onTap: () => setState(() => _picked.contains(s.id) ? _picked.remove(s.id) : _picked.add(s.id)),
                ),
            ]);
          }),
        ],
      ]),
    );

    Widget radios<T>(List<(T, IconData, String, String)> items, T value, void Function(T) set, {int? columns}) =>
        LayoutBuilder(builder: (context, c) {
          final cols = columns ?? ((c.maxWidth + 12) ~/ (210 + 12)).clamp(2, 3);
          return ServiceGrid(columns: cols, gap: 12, children: [
            for (final (i, (v, icon, title, sub)) in items.indexed)
              _ChoiceCard(
                icon: icon,
                color: _palette[i % _palette.length],
                title: title,
                subtitle: sub,
                picked: v == value,
                radio: true,
                compact: true,
                onTap: () => setState(() => set(v)),
              ),
          ]);
        });

    final sortPart = section(
      tr('3. Sıralama'),
      radios<BundleSort>([
        (BundleSort.number, Icons.format_list_numbered_rounded, bundleSortTitle(BundleSort.number), tr('1, 2, 3…')),
        (BundleSort.name, Icons.sort_by_alpha_rounded, bundleSortTitle(BundleSort.name), tr('Adın ilk harfine göre')),
        (BundleSort.surname, Icons.sort_by_alpha_rounded, bundleSortTitle(BundleSort.surname), tr('Soyadın ilk harfine göre')),
        (BundleSort.scoreDesc, Icons.trending_down_rounded, bundleSortTitle(BundleSort.scoreDesc), tr('En yüksek puan önce')),
        (BundleSort.scoreAsc, Icons.trending_up_rounded, bundleSortTitle(BundleSort.scoreAsc), tr('En düşük puan önce')),
        (BundleSort.classNumber, Icons.meeting_room_outlined, bundleSortTitle(BundleSort.classNumber), tr('Şube şube, numara sırasıyla')),
      ], _sort, (v) => _sort = v),
    );

    final layoutPart = section(
      tr('4. Düzen ve biçim'),
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        radios<bool>([
          (true, Icons.person_outline_rounded, tr('Öğrenci öğrenci'), tr('Her öğrencinin belgeleri arka arkaya')),
          (false, Icons.layers_outlined, tr('Belge belge'), tr('Önce tüm karneler, sonra diğer belgeler')),
        ], _byStudent, (v) => _byStudent = v, columns: 2),
        const SizedBox(height: 12),
        radios<_Format>([
          (_Format.pdf, Icons.picture_as_pdf_outlined, tr('Tek PDF'), tr('Hepsi tek dosyada, sırayla yazdırılır')),
          (_Format.zip, Icons.folder_zip_outlined, tr('Öğrenci başına ayrı PDF'), tr('Her öğrenciye bir dosya, tek ZIP içinde')),
        ], _format, (v) => _format = v, columns: 2),
        const SizedBox(height: 12),
        Card(
          child: Column(children: [
            SwitchListTile(
              value: _dividers,
              onChanged: (v) => setState(() => _dividers = v),
              secondary: const Icon(Icons.bookmark_border_rounded),
              title: Text(tr('Ayraç sayfası ekle')),
              subtitle: Text(_byStudent
                  ? tr('Her öğrencinin başına adının yazılı olduğu bir sayfa')
                  : tr('Her belge grubunun başına bir kapak sayfası')),
            ),
            if (_format == _Format.pdf)
              SwitchListTile(
                value: _duplex,
                onChanged: (v) => setState(() => _duplex = v),
                secondary: const Icon(Icons.flip_outlined),
                title: Text(tr('Çift taraflı baskıya hazırla')),
                subtitle: Text(tr('Her öğrenci yeni yaprağın ön yüzünden başlar; kâğıtlar karışmaz')),
              ),
            if (_docs.contains(StudentDoc.review))
              SwitchListTile(
                value: _reviewKey,
                onChanged: (v) => setState(() => _reviewKey = v),
                secondary: const Icon(Icons.key_outlined),
                title: Text(tr('Tekrar testine cevap anahtarı ekle')),
              ),
          ]),
        ),
      ]),
    );

    final summary = HeroPanel(art: IllustrationKind.reports, 
      child: Row(children: [
        GlossyIcon(Icons.print_rounded, const Color(0xFF34D399), NColors.deepEmerald, size: wide ? 60 : 50),
        const SizedBox(width: 16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Toplu öğrenci belgeleri'),
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text('${exam.name} · ${exam.className}', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            Wrap(spacing: 18, runSpacing: 8, children: [
              _HeroNum(tr('Öğrenci'), '${students.length}'),
              _HeroNum(tr('Belge türü'), '${docs.length}'),
              _HeroNum(tr('Toplam belge'), '$count'),
            ]),
          ]),
        ),
      ]),
    );

    final zip = _format == _Format.zip;
    final bar = SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: BoxDecoration(
          color: t.colorScheme.surface,
          border: Border(top: BorderSide(color: t.colorScheme.outlineVariant)),
        ),
        child: Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 8, children: [
          if (!zip)
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  backgroundColor: NColors.buttonBg(dark), foregroundColor: Colors.white, shape: const StadiumBorder()),
              onPressed: _preview,
              icon: const Icon(Icons.visibility_outlined),
              label: Text(tr('Önizle')),
            ),
          if (!zip)
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  backgroundColor: NColors.buttonBg(dark), foregroundColor: Colors.white, shape: const StadiumBorder()),
              onPressed: _print,
              icon: const Icon(Icons.print_rounded),
              label: Text(tr('Yazdır')),
            ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
            onPressed: _save,
            icon: const Icon(Icons.save_alt_rounded),
            label: Text(tr('Kaydet')),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
            onPressed: _share,
            icon: const Icon(Icons.ios_share_rounded),
            label: Text(tr('Paylaş')),
          ),
        ]),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(tr('Toplu belge çıktısı'))),
      bottomNavigationBar: AdBottomBar(page: AdPage.bundle, child: bar),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 32), children: [
            summary,
            docCards,
            studentPart,
            if (wide)
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: sortPart),
                const SizedBox(width: 20),
                Expanded(child: layoutPart),
              ])
            else ...[
              sortPart,
              layoutPart,
            ],
            const SizedBox(height: 12),
            Text(
              tr('Bir öğrenci için çıkmayan belge (ör. görüntüsü bu cihazda olmayan kâğıt) atlanır; diğer belgeleri yine sırayla gelir.'),
              style: TextStyle(fontSize: 12, color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ]),
        ),
      ),
    );
  }

  static const _palette = [
    Color(0xFF10B981), Color(0xFF6C7FD8), Color(0xFFF59E0B), Color(0xFF8B5CF6), Color(0xFF0EA5E9), Color(0xFFEC4899),
  ];
}

class _HeroNum extends StatelessWidget {
  final String label, value;
  const _HeroNum(this.label, this.value);

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, fontFeatures: tabular)),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11.5, fontWeight: FontWeight.w600)),
      ]);
}

/// Seçim kartı: parlak simge, başlık, açıklama; köşede yuvarlak seçim dairesi.
class _ChoiceCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String? note;
  final bool picked;
  final bool pro;
  final bool radio;
  final bool compact;
  final VoidCallback onTap;
  const _ChoiceCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.picked,
    required this.onTap,
    this.note,
    this.pro = false,
    this.radio = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final radius = BorderRadius.circular(NDesign.current.radius - 2);
    final accent = NColors.buttonBg(dark);
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.62);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      decoration: BoxDecoration(borderRadius: radius, boxShadow: [
        if (!dark && NDesign.current.shadow > 0)
          BoxShadow(color: (picked ? accent : color).withValues(alpha: picked ? 0.18 : 0.08), blurRadius: 16, offset: const Offset(0, 6)),
      ]),
      child: Material(
        color: picked ? accent.withValues(alpha: dark ? 0.20 : 0.07) : (t.cardTheme.color ?? t.colorScheme.surface),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
            borderRadius: radius, side: BorderSide(color: picked ? accent : t.colorScheme.outlineVariant, width: picked ? 2 : 1)),
        child: InkWell(
          onTap: onTap,
          child: Stack(children: [
            PositionedDirectional(
              top: -38,
              end: -38,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: dark ? 0.14 : 0.08)),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(compact ? 12 : 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  GlossyIcon(icon, Color.lerp(color, Colors.white, 0.25)!, color, size: compact ? 34 : 40),
                  const Spacer(),
                  if (pro)
                    Container(
                      margin: const EdgeInsetsDirectional.only(end: 6, top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(color: NColors.amber, borderRadius: BorderRadius.circular(20)),
                      child: const Text('PRO', style: TextStyle(color: Color(0xFF3A2800), fontSize: 10, fontWeight: FontWeight.w800)),
                    ),
                  SelectCheck(picked, size: 24),
                ]),
                SizedBox(height: compact ? 8 : 10),
                Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: compact ? 13.5 : 14.5, color: t.colorScheme.onSurface)),
                const SizedBox(height: 3),
                Text(subtitle, style: TextStyle(fontSize: 12, color: muted, height: 1.3)),
                if (note != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                        color: color.withValues(alpha: dark ? 0.22 : 0.12), borderRadius: BorderRadius.circular(20)),
                    child: Text(note!,
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: NColors.readable(color, dark: dark))),
                  ),
                ],
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Öğrenci seçimi: yuvarlak kart, numara rozeti, ad, puan ve seçim dairesi.
class _StudentChip extends StatelessWidget {
  final Student student;
  final double? score;
  final bool picked;
  final VoidCallback onTap;
  const _StudentChip({required this.student, required this.score, required this.picked, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final accent = NColors.buttonBg(dark);
    return Material(
      color: picked ? accent.withValues(alpha: dark ? 0.20 : 0.07) : (t.cardTheme.color ?? t.colorScheme.surface),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: picked ? accent : t.colorScheme.outlineVariant, width: picked ? 1.6 : 1)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
          child: Row(children: [
            SelectCheck(picked, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(student.fullName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('${tr('No')} ${student.number} · ${student.className}',
                    style: TextStyle(fontSize: 11.5, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
              ]),
            ),
            if (score != null) Text(fmt1(score!), style: const TextStyle(fontWeight: FontWeight.w800, fontFeatures: tabular)),
          ]),
        ),
      ),
    );
  }
}
