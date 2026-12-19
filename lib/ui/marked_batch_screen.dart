import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../core/batch_forms.dart';
import '../core/marked_batch.dart';
import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import '../reports/pdf_documents.dart';
import '../reports/student_bundle.dart' show safeFileName;
import 'batch_forms_screen.dart' show AllToggle, OptionSwitch, PickCard, PickChoices, PickGrid;
import 'report_preview_screen.dart';
import 'section_icons.dart';
import 'service_cards.dart' show RoundedPanel;
import 'student_bundle_screen.dart' show renderMarkedSheet;
import 'theme.dart';
import 'widgets.dart' show FitText, SectionTitle, errorText, toast;

/// Okunan formların toplu çıktısı: sınavdan sonra okutulan (işaretli)
/// kâğıtları birden çok ders ve sınıf için tek PDF'te verir.
class MarkedBatchScreen extends StatefulWidget {
  /// Açılışta seçili gelecek sınav (sınav ekranından gelindiyse).
  final String? examId;
  const MarkedBatchScreen({super.key, this.examId});

  static Future<void> open(BuildContext context, {String? examId}) {
    final store = StoreScope.of(context);
    if (markedExamGroups(store).isEmpty) {
      toast(context, tr('Henüz okunmuş kâğıt yok. Kâğıtları okuttuktan sonra burada toplu çıktı alabilirsiniz.'));
      return Future.value();
    }
    return Navigator.of(context).push(MaterialPageRoute(builder: (_) => MarkedBatchScreen(examId: examId)));
  }

  @override
  State<MarkedBatchScreen> createState() => _MarkedBatchScreenState();
}

class _MarkedBatchScreenState extends State<MarkedBatchScreen> {
  final _groups = <String>{};
  final _classes = <String>{};
  var _o = const MarkedOptions();
  var _query = '';
  var _width = 1240.0;
  var _init = false;

  void _setup() {
    if (_init) return;
    _init = true;
    final store = StoreScope.of(context);
    final groups = markedExamGroups(store);
    final start = widget.examId == null ? null : store.examById(widget.examId!);
    final g = start == null ? null : groups.where((g) => g.exams.any((e) => e.id == start.id)).firstOrNull;
    if (g != null) {
      _groups.add(g.key);
      _classes.addAll(markedClasses(store, [g]));
    } else {
      // Varsayılan: bütün dersler, bütün sınıflar.
      _groups.addAll([for (final g in groups) g.key]);
      _classes.addAll(markedClasses(store, groups));
    }
  }

  (List<BatchExamGroup>, List<String>) _picked() {
    final store = StoreScope.of(context);
    final groups = markedExamGroups(store);
    final classes = markedClasses(store, groups);
    return ([for (final g in groups) if (_groups.contains(g.key)) g], [for (final c in classes) if (_classes.contains(c)) c]);
  }

  MarkedPlan _plan() {
    final store = StoreScope.of(context);
    final (g, c) = _picked();
    return planMarkedSheets(store, g, c, _o, hasImage: (r) => store.sheetImageFile(r.sheet) != null);
  }

  bool get _zip => _o.output != MarkedOutput.pdf;

  String get _baseName {
    final (g, _) = _picked();
    return g.length == 1 ? '${safeFileName(g.first.name)}_okunan_formlar' : 'okunan_formlar';
  }

  /// PDF (ya da ZIP) ilerleme penceresiyle hazırlanır.
  Future<Uint8List?> _build() async {
    final plan = _plan();
    if (plan.isEmpty) {
      toast(context, tr('Seçilen derslerde ve sınıflarda okunmuş kâğıt yok.'));
      return null;
    }
    final store = StoreScope.of(context);
    final school = store.reportSchool;
    final progress = ValueNotifier<(int, int)>((0, plan.items.length));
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
              GlossyIcon(Icons.fact_check_rounded, const Color(0xFF34D399), NColors.deepEmerald, size: 52),
              const SizedBox(height: 14),
              Text(tr('Kâğıtlar hazırlanıyor'), style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(value: v.$2 == 0 ? null : v.$1 / v.$2, minHeight: 8),
              ),
              const SizedBox(height: 8),
              Text(tr('{0} / {1} kâğıt', [v.$1, v.$2])),
            ]),
          ),
        ),
      ),
    );
    Future<Uint8List?> image(MarkedItem it) => renderMarkedSheet(store, it.exam, it.result, width: _width, marks: _o.marks);
    try {
      final parts = splitMarkedItems(plan.items, _o.output);
      if (!_zip) {
        return await buildMarkedSheetsPdf(layoutMarkedPages(plan.items, _o),
            options: _o,
            image: image,
            school: school,
            title: tr('Okunan formlar'),
            onProgress: (a, b) => progress.value = (a, b));
      }
      final archive = Archive();
      var done = 0;
      final names = <String>{};
      for (final (name, items) in parts) {
        final bytes = await buildMarkedSheetsPdf(layoutMarkedPages(items, _o),
            options: _o,
            image: image,
            school: school,
            title: name,
            onProgress: (a, _) => progress.value = (done + a, plan.items.length));
        done += items.length;
        var file = safeFileName(name);
        for (var i = 2; names.contains(file); i++) {
          file = '${safeFileName(name)}_$i';
        }
        names.add(file);
        archive.addFile(ArchiveFile('$file.pdf', bytes.length, bytes));
      }
      return Uint8List.fromList(ZipEncoder().encode(archive));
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
    await ReportPreviewScreen.open(context, title: tr('Okunan formlar'), fileName: '$_baseName.pdf', build: () async => bytes);
  }

  Future<void> _print() async {
    final bytes = await _build();
    if (bytes == null) return;
    await Printing.layoutPdf(onLayout: (_) async => bytes, name: '$_baseName.pdf');
  }

  Future<void> _save() async {
    final bytes = await _build();
    if (bytes == null) return;
    try {
      final path = await FilePicker.saveFile(
          fileName: '$_baseName.${_zip ? 'zip' : 'pdf'}', bytes: bytes, mimeType: _zip ? 'application/zip' : 'application/pdf');
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  Future<void> _share() async {
    final bytes = await _build();
    if (bytes == null) return;
    final name = '$_baseName.${_zip ? 'zip' : 'pdf'}';
    if (!_zip) {
      await Printing.sharePdf(bytes: bytes, filename: name, subject: tr('Okunan formlar'));
      return;
    }
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$name');
    await f.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'application/zip')], subject: tr('Okunan formlar')));
  }

  @override
  Widget build(BuildContext context) {
    _setup();
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final groups = markedExamGroups(store);
    final classes = markedClasses(store, groups);
    _groups.removeWhere((k) => !groups.any((g) => g.key == k));
    _classes.removeWhere((c) => !classes.contains(c));
    final pickedGroups = [for (final g in groups) if (_groups.contains(g.key)) g];
    final plan = _plan();
    final pages = layoutMarkedPages(plan.items, _o);
    final q = _query.trim().toLowerCase();
    final shown = [
      for (final g in groups)
        if (q.isEmpty || g.name.toLowerCase().contains(q) || g.classes.any((c) => c.toLowerCase().contains(q))) g
    ];
    int sheetsOf(BatchExamGroup g) => g.exams.fold(0, (a, e) => a + store.resultsOf(e).length);

    final examsSection = [
      SectionTitle(
        tr('Dersler (sınavlar)'),
        trailing: AllToggle(
          all: groups.every((g) => _groups.contains(g.key)),
          onChanged: (v) => setState(() {
            _groups.clear();
            if (v) _groups.addAll([for (final g in groups) g.key]);
          }),
        ),
      ),
      if (groups.length > 6)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(isDense: true, prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Derslerde ara…'), hintMaxLines: 8),
          ),
        ),
      PickGrid(children: [
        for (final g in shown)
          PickCard(
            picked: _groups.contains(g.key),
            icon: g.kid ? Icons.child_care_rounded : Icons.fact_check_outlined,
            title: g.name,
            subtitle: [_date(g.date), tr('{0} okunan kâğıt', [sheetsOf(g)])].join(' · '),
            detail: [for (final e in g.exams) if (store.resultsOf(e).isNotEmpty) e.className].join(', '),
            onTap: () => setState(() => _groups.contains(g.key) ? _groups.remove(g.key) : _groups.add(g.key)),
          ),
      ]),
    ];

    final classesSection = [
      SectionTitle(
        tr('Sınıflar'),
        trailing: AllToggle(
          label: tr('Tüm sınıflar'),
          all: classes.every(_classes.contains),
          onChanged: (v) => setState(() {
            _classes.clear();
            if (v) _classes.addAll(classes);
          }),
        ),
      ),
      PickGrid(minWidth: 150, children: [
        for (final c in classes)
          PickCard(
            picked: _classes.contains(c),
            icon: Icons.groups_rounded,
            title: c,
            subtitle: tr('{0} okunan kâğıt', [
              pickedGroups.fold<int>(0, (a, g) => a + (g.inClass(c) == null ? 0 : store.resultsOf(g.inClass(c)!).length)),
            ]),
            detail: tr('{0} ders', [pickedGroups.where((g) => g.inClass(c) != null && store.resultsOf(g.inClass(c)!).isNotEmpty).length]),
            onTap: () => setState(() => _classes.contains(c) ? _classes.remove(c) : _classes.add(c)),
          ),
      ]),
    ];

    final optionsSection = [
      SectionTitle(tr('Sıralama')),
      PickChoices<MarkedOrder>(
        value: _o.order,
        onChanged: (v) => setState(() => _o = _o.copyWith(
            order: v, divider: v != MarkedOrder.student && _o.divider == MarkedDivider.perStudent ? MarkedDivider.perGroup : null)),
        items: [
          (MarkedOrder.classExam, Icons.groups_rounded, tr('Sınıfa göre'), tr('Sınıf › ders › öğrenci: her sınıfın bütün dersleri art arda')),
          (MarkedOrder.examClass, Icons.menu_book_rounded, tr('Derse göre'), tr('Ders › sınıf › öğrenci: her dersin kâğıtları ders öğretmenine')),
          (MarkedOrder.student, Icons.person_rounded, tr('Öğrenciye göre'), tr('Sınıf › öğrenci › dersler: her öğrencinin bütün kâğıtları yan yana')),
        ],
      ),
      SectionTitle(tr('Öğrenci sırası')),
      PickChoices<MarkedSort>(
        value: _o.sort,
        compact: true,
        onChanged: (v) => setState(() => _o = _o.copyWith(sort: v)),
        items: [
          (MarkedSort.number, Icons.pin_outlined, tr('Numara'), ''),
          (MarkedSort.firstName, Icons.sort_by_alpha_rounded, tr('Ad'), ''),
          (MarkedSort.lastName, Icons.sort_by_alpha_rounded, tr('Soyad'), ''),
          (MarkedSort.scoreDesc, Icons.trending_down_rounded, tr('Puan ↓'), ''),
          (MarkedSort.scoreAsc, Icons.trending_up_rounded, tr('Puan ↑'), ''),
        ],
      ),
      SectionTitle(tr('Sayfa düzeni')),
      PickChoices<MarkedLayout>(
        value: _o.layout,
        onChanged: (v) => setState(() => _o = _o.copyWith(layout: v)),
        items: [
          (MarkedLayout.one, Icons.crop_portrait_rounded, tr('Her sayfaya bir kâğıt'), tr('Dikey A4, kâğıt tam boy')),
          (MarkedLayout.two, Icons.view_agenda_outlined, tr('Her sayfaya iki kâğıt'), tr('Yatay A4, yan yana; yarı yarıya kâğıt tasarrufu')),
        ],
      ),
      SectionTitle(tr('Ayırıcı sayfa')),
      PickChoices<MarkedDivider>(
        value: _o.divider,
        onChanged: (v) => setState(() => _o = _o.copyWith(divider: v)),
        items: [
          (MarkedDivider.none, Icons.block_rounded, tr('Yok'), tr('Kâğıtlar arka arkaya')),
          (MarkedDivider.perGroup, Icons.bookmark_border_rounded, tr('Her ders + sınıf'), tr('Her grubun başında sınıf ve ders adı')),
          (MarkedDivider.perClass, Icons.groups_rounded, tr('Her sınıf'), tr('Her sınıfın başında')),
          if (_o.order == MarkedOrder.examClass)
            (MarkedDivider.perExam, Icons.menu_book_rounded, tr('Her ders'), tr('Her dersin başında')),
          if (_o.order == MarkedOrder.student)
            (MarkedDivider.perStudent, Icons.person_rounded, tr('Her öğrenci'), tr('Her öğrencinin kâğıtlarının başında')),
        ],
      ),
      SectionTitle(tr('Çıktı')),
      PickChoices<MarkedOutput>(
        value: _o.output,
        onChanged: (v) => setState(() => _o = _o.copyWith(output: v)),
        items: [
          (MarkedOutput.pdf, Icons.picture_as_pdf_outlined, tr('Tek PDF'), tr('Hepsi tek dosyada; önizleyip yazdırın')),
          (MarkedOutput.zipClass, Icons.folder_zip_outlined, tr('Sınıf başına ayrı PDF'), tr('ZIP içinde her sınıfa bir dosya')),
          (MarkedOutput.zipExam, Icons.folder_zip_outlined, tr('Ders başına ayrı PDF'), tr('ZIP içinde her derse bir dosya')),
          (MarkedOutput.zipStudent, Icons.folder_zip_outlined, tr('Öğrenci başına ayrı PDF'), tr('ZIP içinde her öğrenciye bir dosya')),
        ],
      ),
      SectionTitle(tr('Görüntü kalitesi')),
      PickChoices<double>(
        value: _width,
        onChanged: (v) => setState(() => _width = v),
        items: [
          (900.0, Icons.compress_rounded, tr('Küçük dosya'), tr('Hızlı paylaşım, e-posta ve WhatsApp için')),
          (1240.0, Icons.image_outlined, tr('Standart'), tr('Yazdırmak için önerilen')),
          (1700.0, Icons.high_quality_outlined, tr('Yüksek'), tr('En net görüntü, büyük dosya')),
        ],
      ),
      SectionTitle(tr('Diğer seçenekler')),
      RoundedPanel(
        child: Column(children: [
          OptionSwitch(
            icon: Icons.donut_large_rounded,
            value: _o.marks,
            title: tr('Doğru ve yanlışları kâğıdın üstüne çiz'),
            subtitle: tr('Kapalıysa okutulan kâğıt olduğu gibi basılır'),
            onChanged: (v) => setState(() => _o = _o.copyWith(marks: v)),
          ),
          OptionSwitch(
            icon: Icons.badge_outlined,
            value: _o.header,
            title: tr('Öğrenci adı ve puanı'),
            subtitle: tr('Her kâğıdın üstünde ad, numara, sınıf, ders ve puan'),
            onChanged: (v) => setState(() => _o = _o.copyWith(header: v)),
          ),
          OptionSwitch(
            icon: Icons.palette_outlined,
            value: _o.legend,
            title: tr('İşaret açıklaması'),
            subtitle: tr('Sayfanın altında renklerin anlamı'),
            onChanged: (v) => setState(() => _o = _o.copyWith(legend: v)),
          ),
          OptionSwitch(
            icon: Icons.person_off_outlined,
            value: _o.unmatched,
            title: tr('Eşleşmeyen kâğıtları da ekle'),
            subtitle: tr('Öğrenciyle eşleşmemiş kâğıtlar sınıfın sonunda'),
            onChanged: (v) => setState(() => _o = _o.copyWith(unmatched: v)),
          ),
          OptionSwitch(
            icon: Icons.flip_rounded,
            value: _o.duplex,
            title: tr('Çift yüzlü yazıcı'),
            subtitle: tr('Her bölüm yeni yaprağın ön yüzünden başlar'),
            onChanged: (v) => setState(() => _o = _o.copyWith(duplex: v)),
          ),
        ]),
      ),
    ];

    final summary = _Summary(
      plan: plan,
      pages: pages.length,
      zip: _zip,
      onPreview: plan.isEmpty ? null : _preview,
      onPrint: plan.isEmpty ? null : _print,
      onSave: plan.isEmpty ? null : _save,
      onShare: plan.isEmpty ? null : _share,
    );

    return Scaffold(
      appBar: AppBar(title: FitText(tr('Okunan formlar toplu çıktı'), maxLines: 2)),
      backgroundColor: t.scaffoldBackgroundColor,
      body: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth >= 900) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(24, 4, 12, 32), children: [
                const _Intro(),
                ...examsSection,
                ...classesSection,
              ]),
            ),
            SizedBox(
              width: c.maxWidth >= 1250 ? 440 : 380,
              child: Column(children: [
                Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(12, 4, 24, 16), children: optionsSection)),
                Padding(padding: const EdgeInsets.fromLTRB(12, 0, 24, 20), child: summary),
              ]),
            ),
          ]);
        }
        return Column(children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
              const _Intro(),
              ...examsSection,
              ...classesSection,
              ...optionsSection,
            ]),
          ),
          SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 6, 12, 10), child: summary)),
        ]);
      }),
    );
  }
}

String _date(DateTime d) => L10n.date(d);

class _Intro extends StatelessWidget {
  const _Intro();
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(children: [
        const GlossyIcon(Icons.fact_check_rounded, Color(0xFF34D399), Color(0xFF047857), size: 44),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            tr('Sınavdan sonra okutulan kâğıtları, seçtiğiniz bütün dersler ve sınıflar için tek PDF\'te alın. Doğrular yeşil, yanlışlar kırmızı halkayla işaretlenir.'),
            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.75)),
          ),
        ),
      ]),
    );
  }
}

/// Alttaki özet kartı ve düğmeler.
class _Summary extends StatelessWidget {
  final MarkedPlan plan;
  final int pages;
  final bool zip;
  final VoidCallback? onPreview, onPrint, onSave, onShare;
  const _Summary({required this.plan, required this.pages, required this.zip, this.onPreview, this.onPrint, this.onSave, this.onShare});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    final filled = FilledButton.styleFrom(
      backgroundColor: NColors.buttonBg(dark),
      foregroundColor: NColors.buttonFg(dark),
      padding: const EdgeInsets.symmetric(vertical: 14),
    );
    return RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(
            plan.isEmpty ? tr('Ders ve sınıf seçin') : tr('{0} ders · {1} sınıf · {2} öğrenci', [plan.exams, plan.classes, plan.students]),
            style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          if (!plan.isEmpty) Text(tr('{0} kâğıt · {1} sayfa', [plan.items.length, pages]), style: TextStyle(color: muted)),
          if (plan.noImage > 0)
            Text(tr('{0} kâğıdın fotoğrafı saklanmamış; çıktıya giremez', [plan.noImage]), style: TextStyle(color: muted)),
          const SizedBox(height: 10),
          if (zip)
            Row(children: [
              Expanded(child: OutlinedButton.icon(onPressed: onShare, icon: const Icon(Icons.share_rounded), label: Text(tr('Paylaş')))),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: FilledButton.icon(style: filled, onPressed: onSave, icon: const Icon(Icons.save_alt_rounded), label: Text(tr('ZIP olarak kaydet'))),
              ),
            ])
          else ...[
            FilledButton.icon(style: filled, onPressed: onPreview, icon: const Icon(Icons.visibility_rounded), label: Text(tr('Önizle ve yazdır'))),
            const SizedBox(height: 8),
            Row(children: [
              for (final (i, (icon, label, run)) in [
                (Icons.print_rounded, tr('Yazdır'), onPrint),
                (Icons.save_alt_rounded, tr('Kaydet'), onSave),
                (Icons.share_rounded, tr('Paylaş'), onShare),
              ].indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: Tooltip(
                    message: label,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12)),
                      onPressed: run,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)]),
                      ),
                    ),
                  ),
                ),
              ],
            ]),
          ],
        ]),
      ),
    );
  }
}
