import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/class_results_xlsx.dart';
import '../core/import_export.dart' show resultsCsv;
import '../core/models.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import '../reports/student_bundle.dart' show safeFileName;
import 'bulk_results_xlsx_screen.dart' show BulkResultsXlsxScreen;
import 'batch_forms_screen.dart' show AllToggle, OptionSwitch, PickCard, PickChoices, PickGrid;
import 'section_icons.dart';
import 'service_cards.dart' show RoundedPanel;
import 'theme.dart';
import 'widgets.dart' show SectionTitle, toast;

const _xlsxMime = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

/// Sınavın bütün şubeleri (ortak sınav) ya da yalnız kendisi; sınıf adına göre.
List<Exam> classExamsOf(AppStore store, Exam exam) {
  final list = exam.isCommon ? [for (final e in store.exams) if (e.commonId == exam.commonId) e] : [exam];
  list.sort((a, b) => _natural(a.className, b.className));
  return list;
}

int _natural(String a, String b) {
  final re = RegExp(r'\d+|\D+');
  final x = re.allMatches(a).map((m) => m[0]!).toList(), y = re.allMatches(b).map((m) => m[0]!).toList();
  for (var i = 0; i < x.length && i < y.length; i++) {
    final n = int.tryParse(x[i]), m = int.tryParse(y[i]);
    final c = n != null && m != null ? n.compareTo(m) : x[i].toLowerCase().compareTo(y[i].toLowerCase());
    if (c != 0) return c;
  }
  return x.length.compareTo(y.length);
}

/// "Sınıf sonuç belgesi" (Excel): seçenekler ve canlı önizleme.
class ClassResultsXlsxScreen extends StatefulWidget {
  final String examId;
  const ClassResultsXlsxScreen({super.key, required this.examId});

  static Future<void> open(BuildContext context, Exam exam) {
    final store = StoreScope.of(context);
    if (classExamsOf(store, exam).every((e) => store.resultsOf(e).isEmpty)) {
      toast(context, tr('Excel belgesi için önce kâğıt okutun.'));
      return Future.value();
    }
    return Navigator.of(context).push(MaterialPageRoute(builder: (_) => ClassResultsXlsxScreen(examId: exam.id)));
  }

  @override
  State<ClassResultsXlsxScreen> createState() => _ClassResultsXlsxScreenState();
}

class _ClassResultsXlsxScreenState extends State<ClassResultsXlsxScreen> {
  final _classes = <String>{};
  var _o = const ClassXlsxOptions();
  var _sheet = 0;
  var _init = false;

  Exam? get _exam => StoreScope.of(context).examById(widget.examId);

  void _setup(List<Exam> exams) {
    if (_init) return;
    _init = true;
    final store = StoreScope.of(context);
    _classes.addAll([for (final e in exams) if (store.resultsOf(e).isNotEmpty) e.className]);
  }

  List<ClassXlsxInput> _inputs(List<Exam> exams) {
    final store = StoreScope.of(context);
    return [
      for (final e in exams)
        if (_classes.contains(e.className)) ClassXlsxInput(e, store.resultsOf(e), store.studentsOf(e.className)),
    ];
  }

  List<XSheet> _sheets(List<Exam> exams) {
    final store = StoreScope.of(context);
    return buildClassResultSheets(_inputs(exams), students: store.studentById, school: store.reportSchool, o: _o);
  }

  String _base(Exam e) => '${safeFileName(e.name)}_sinif_sonuc_belgesi';

  Uint8List _bytes(Exam exam, List<Exam> exams) =>
      writeStyledXlsx(_sheets(exams), title: '${exam.name} · ${tr('Sınıf sonuç belgesi')}', rtl: L10n.rtl);

  Future<void> _save(Exam exam, List<Exam> exams) async {
    try {
      final path = await FilePicker.saveFile(fileName: '${_base(exam)}.xlsx', bytes: _bytes(exam, exams), mimeType: _xlsxMime);
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  Future<void> _share(Exam exam, List<Exam> exams) async {
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}${_base(exam)}.xlsx');
    await f.writeAsBytes(_bytes(exam, exams), flush: true);
    await SharePlus.instance
        .share(ShareParams(files: [XFile(f.path, mimeType: _xlsxMime)], subject: tr('Sınıf sonuç belgesi')));
  }

  /// Eski düz liste: bütün ayrıntılar tek tabloda (CSV).
  Future<void> _csv(Exam exam) async {
    final store = StoreScope.of(context);
    final csv = resultsCsv(exam, store.resultsOf(exam), store.studentById);
    await FilePicker.saveFile(
      fileName: '${safeFileName(exam.name)}_not_listesi.csv',
      bytes: Uint8List.fromList(utf8.encode(csv)),
      mimeType: 'text/csv',
    );
  }

  @override
  Widget build(BuildContext context) {
    final exam = _exam;
    if (exam == null) return const Scaffold();
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final exams = classExamsOf(store, exam);
    _setup(exams);
    final sheets = _sheets(exams);
    if (_sheet >= sheets.length) _sheet = 0;
    final multi = _classes.length > 1;

    final classesSection = [
      SectionTitle(
        tr('Sınıflar (her sınıf ayrı sayfa)'),
        trailing: exams.length < 2
            ? null
            : AllToggle(
                label: tr('Tüm sınıflar'),
                all: exams.every((e) => _classes.contains(e.className)),
                onChanged: (v) => setState(() {
                  _classes.clear();
                  if (v) _classes.addAll(exams.map((e) => e.className));
                }),
              ),
      ),
      PickGrid(minWidth: 150, children: [
        for (final e in exams)
          PickCard(
            picked: _classes.contains(e.className),
            icon: Icons.groups_rounded,
            title: e.className,
            subtitle: tr('{0} okunan kâğıt', [store.resultsOf(e).length]),
            detail: tr('{0} öğrenci', [store.studentsOf(e.className).length]),
            onTap: () => setState(() => _classes.contains(e.className) ? _classes.remove(e.className) : _classes.add(e.className)),
          ),
      ]),
      if (exams.length < 2)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            tr('Aynı sınavı başka şubelere de verdiyseniz "Ortak sınav yap" ile bağlayın; bütün şubeler bu dosyada ayrı sayfalar olarak gelir.'),
            style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.65)),
          ),
        ),
    ];

    final optionsSection = [
      SectionTitle(tr('Öğrenci sırası')),
      PickChoices<XlsSort>(
        value: _o.sort,
        compact: true,
        onChanged: (v) => setState(() => _o = _o.copyWith(sort: v)),
        items: [
          (XlsSort.number, Icons.pin_outlined, tr('Numara'), ''),
          (XlsSort.rank, Icons.emoji_events_outlined, tr('Puan sırası'), ''),
          (XlsSort.firstName, Icons.sort_by_alpha_rounded, tr('Ad'), ''),
          (XlsSort.lastName, Icons.sort_by_alpha_rounded, tr('Soyad'), ''),
        ],
      ),
      SectionTitle(tr('Sütunlar')),
      RoundedPanel(
        child: Column(children: [
          OptionSwitch(
            icon: Icons.grade_outlined,
            value: _o.level,
            title: tr('Not / düzey'),
            subtitle: tr('Ayarlardaki not sisteminize göre'),
            onChanged: (v) => setState(() => _o = _o.copyWith(level: v)),
          ),
          OptionSwitch(
            icon: Icons.rule_rounded,
            value: _o.passFail,
            title: tr('Geçti / Kaldı'),
            subtitle: tr('Geçme puanı: {0}', [exam.rule.pass.toStringAsFixed(exam.rule.pass % 1 == 0 ? 0 : 1)]),
            onChanged: (v) => setState(() => _o = _o.copyWith(passFail: v)),
          ),
          if (exam.isMultiSubject)
            OptionSwitch(
              icon: Icons.view_column_outlined,
              value: _o.sections,
              title: tr('Ders ders doğru, yanlış, net'),
              subtitle: tr('Deneme sınavının her dersi ayrı sütunlarda'),
              onChanged: (v) => setState(() => _o = _o.copyWith(sections: v)),
            ),
          OptionSwitch(
            icon: Icons.insights_rounded,
            value: _o.standard,
            title: tr('T puanı ve yüzdelik'),
            subtitle: tr('Sınıf içindeki konum'),
            onChanged: (v) => setState(() => _o = _o.copyWith(standard: v)),
          ),
          OptionSwitch(
            icon: Icons.flag_outlined,
            value: _o.outcomes,
            title: tr('Kazanım yüzdeleri'),
            subtitle: tr('Her kazanım için öğrencinin başarısı'),
            onChanged: (v) => setState(() => _o = _o.copyWith(outcomes: v)),
          ),
          OptionSwitch(
            icon: Icons.grid_on_rounded,
            value: _o.answers,
            title: tr('Soru soru cevaplar'),
            subtitle: tr('Öğrencinin işaretlediği şıklar; yanlışlar renkli'),
            onChanged: (v) => setState(() => _o = _o.copyWith(answers: v)),
          ),
          if (exam.hasBooklets)
            OptionSwitch(
              icon: Icons.style_outlined,
              value: _o.booklet,
              title: tr('Kitapçık türü'),
              subtitle: tr('A, B, C…'),
              onChanged: (v) => setState(() => _o = _o.copyWith(booklet: v)),
            ),
        ]),
      ),
      SectionTitle(tr('Sayfalar ve görünüm')),
      RoundedPanel(
        child: Column(children: [
          if (multi)
            OptionSwitch(
              icon: Icons.summarize_outlined,
              value: _o.summary,
              title: tr('Genel özet sayfası'),
              subtitle: tr('Sınıfların ortalamaları yan yana, en başta'),
              onChanged: (v) => setState(() => _o = _o.copyWith(summary: v)),
            ),
          if (multi)
            OptionSwitch(
              icon: Icons.leaderboard_outlined,
              value: _o.ranking,
              title: tr('Tüm öğrenciler sıralaması'),
              subtitle: tr('Bütün şubeler tek listede, puana göre'),
              onChanged: (v) => setState(() => _o = _o.copyWith(ranking: v)),
            ),
          OptionSwitch(
            icon: Icons.quiz_outlined,
            value: _o.items,
            title: tr('Soru analizi sayfası'),
            subtitle: tr('Her sorunun doğru oranı ve ayırt ediciliği'),
            onChanged: (v) => setState(() => _o = _o.copyWith(items: v)),
          ),
          OptionSwitch(
            icon: Icons.person_off_outlined,
            value: _o.absent,
            title: tr('Sınava girmeyenler'),
            subtitle: tr('Listede "Girmedi" olarak'),
            onChanged: (v) => setState(() => _o = _o.copyWith(absent: v)),
          ),
          OptionSwitch(
            icon: Icons.format_color_fill_rounded,
            value: _o.colors,
            title: tr('Puanları renklendir'),
            subtitle: tr('Geçme puanının altı kırmızı, yüksek puanlar yeşil'),
            onChanged: (v) => setState(() => _o = _o.copyWith(colors: v)),
          ),
          OptionSwitch(
            icon: Icons.draw_outlined,
            value: _o.signatures,
            title: tr('İmza alanı'),
            subtitle: tr('{0} ve {1}', [store.reportSchool.instructorRole, store.reportSchool.headRole]),
            onChanged: (v) => setState(() => _o = _o.copyWith(signatures: v)),
          ),
        ]),
      ),
    ];

    final dark = t.brightness == Brightness.dark;
    final filled = FilledButton.styleFrom(
      backgroundColor: NColors.buttonBg(dark),
      foregroundColor: NColors.buttonFg(dark),
      padding: const EdgeInsets.symmetric(vertical: 14),
    );
    final empty = _classes.isEmpty;
    final buttons = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      FilledButton.icon(
        style: filled,
        onPressed: empty ? null : () => _save(exam, exams),
        icon: const Icon(Icons.table_view_rounded),
        label: Text(tr('Excel olarak kaydet')),
      ),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(
          child: OutlinedButton.icon(
              onPressed: empty ? null : () => _share(exam, exams), icon: const Icon(Icons.share_rounded), label: Text(tr('Paylaş'))),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
              onPressed: () => _csv(exam), icon: const Icon(Icons.notes_rounded), label: Text(tr('Düz liste (CSV)'))),
        ),
      ]),
      const SizedBox(height: 4),
      TextButton.icon(
        onPressed: () => BulkResultsXlsxScreen.open(context),
        icon: const Icon(Icons.dataset_outlined),
        label: Text(tr('Tüm dersler ve sınıflar: toplu Excel')),
      ),
    ]);

    final preview = XlsxPreview(
      sheets: sheets,
      index: _sheet,
      onPick: (i) => setState(() => _sheet = i),
    );

    return Scaffold(
      appBar: AppBar(title: Text(tr('Sınıf sonuç belgesi (Excel)'))),
      backgroundColor: t.scaffoldBackgroundColor,
      body: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth >= 1000) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              width: c.maxWidth >= 1300 ? 420 : 370,
              child: Column(children: [
                Expanded(
                  child: ListView(padding: const EdgeInsets.fromLTRB(24, 4, 12, 16), children: [
                    const _Intro(),
                    ...classesSection,
                    ...optionsSection,
                  ]),
                ),
                Padding(padding: const EdgeInsets.fromLTRB(24, 0, 12, 20), child: buttons),
              ]),
            ),
            Expanded(child: Padding(padding: const EdgeInsets.fromLTRB(12, 16, 24, 20), child: preview)),
          ]);
        }
        return Column(children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
              const _Intro(),
              ...classesSection,
              SectionTitle(tr('Önizleme')),
              SizedBox(height: 460, child: preview),
              ...optionsSection,
            ]),
          ),
          SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 6, 12, 10), child: buttons)),
        ]);
      }),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(children: [
        const GlossyIcon(Icons.table_view_rounded, Color(0xFF34D399), Color(0xFF047857), size: 44),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            tr('Kurum başlıklı, renkli ve imzalı sonuç listesi. Her sınıf ayrı sayfada; ortalamalar Excel formülüdür, puanı düzeltirseniz kendiliğinden güncellenir.'),
            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.75)),
          ),
        ),
      ]),
    );
  }
}

/// Excel görünümlü önizleme: altta sayfa sekmeleri, beyaz kâğıt üstünde tablo.
class XlsxPreview extends StatelessWidget {
  final List<XSheet> sheets;
  final int index;
  final ValueChanged<int> onPick;
  const XlsxPreview({super.key, required this.sheets, required this.index, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    if (sheets.isEmpty) {
      return RoundedPanel(child: Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(tr('En az bir sınıf seçin.')))));
    }
    final sh = sheets[index];
    return ClipRRect(
      borderRadius: BorderRadius.circular(NDesign.current.radius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: dark ? const Color(0xFF1F2937) : const Color(0xFFE5E7EB),
          border: Border.all(color: t.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(NDesign.current.radius),
        ),
        child: Column(children: [
          Expanded(
            child: LayoutBuilder(builder: (context, c) {
              final paper = Container(color: Colors.white, padding: const EdgeInsets.all(12), child: _SheetGrid(sh));
              final full = _SheetGrid.widthOf(sh) + 24 + 28;
              if (full <= c.maxWidth || c.maxWidth >= 700) {
                return Scrollbar(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(14),
                    child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: paper),
                  ),
                );
              }
              // Telefonda sayfanın tamamı ekrana sığar; iki parmakla yakınlaştırılır.
              return _FitViewer(key: ValueKey(sh.name), scale: c.maxWidth / full, child: Padding(padding: const EdgeInsets.all(14), child: paper));
            }),
          ),
          // Sayfa sekmeleri (Excel'in altındaki gibi).
          Container(
            height: 44,
            color: dark ? const Color(0xFF111827) : const Color(0xFFF3F4F6),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              children: [
                for (final (i, s) in sheets.indexed)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(s.name),
                      selected: i == index,
                      selectedColor: NColors.buttonBg(dark),
                      labelStyle: TextStyle(
                          color: i == index ? NColors.buttonFg(dark) : t.colorScheme.onSurface, fontWeight: FontWeight.w700),
                      checkmarkColor: NColors.buttonFg(dark),
                      onSelected: (_) => onPick(i),
                    ),
                  ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

/// Bir sayfanın tablosu. Önizleme hızlı kalsın diye en çok 80 satır.
class _SheetGrid extends StatelessWidget {
  final XSheet sh;
  const _SheetGrid(this.sh);

  static const _px = 7.2; // Excel genişlik birimi → piksel

  static double widthOf(XSheet sh) => sh.widths.fold<double>(0, (a, w) => a + w * _px);

  @override
  Widget build(BuildContext context) {
    // Tek satırlık birleştirmeler: satır → (ilk sütun → son sütun).
    final spans = <int, Map<int, int>>{};
    for (final m in sh.merges) {
      final p = m.split(':');
      final a = _parse(p[0]), b = _parse(p[1]);
      if (a.$2 == b.$2) spans.putIfAbsent(a.$2, () => {})[a.$1] = b.$1;
    }
    double w(int c) => (c < sh.widths.length ? sh.widths[c] : 9) * _px;
    final cols = sh.widths.length;
    final shown = sh.rows.length > 80 ? 80 : sh.rows.length;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      for (var r = 0; r < shown; r++)
        SizedBox(
          height: (sh.heights[r] ?? 18) * 1.25,
          child: Row(mainAxisSize: MainAxisSize.min, children: () {
            final out = <Widget>[];
            final row = sh.rows[r];
            var c = 0;
            while (c < cols) {
              final end = spans[r]?[c] ?? c;
              var width = 0.0;
              for (var k = c; k <= end; k++) {
                width += w(k);
              }
              final cell = c < row.length ? row[c] : null;
              out.add(SizedBox(width: width, child: _CellView(cell)));
              c = end + 1;
            }
            return out;
          }()),
        ),
      if (sh.rows.length > shown)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(tr('… ve {0} satır daha', [sh.rows.length - shown]),
              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11, fontStyle: FontStyle.italic)),
        ),
    ]);
  }

  static (int, int) _parse(String ref) {
    final m = RegExp(r'^([A-Z]+)(\d+)$').firstMatch(ref)!;
    var c = 0;
    for (final ch in m[1]!.codeUnits) {
      c = c * 26 + (ch - 64);
    }
    return (c - 1, int.parse(m[2]!) - 1);
  }
}

class _CellView extends StatelessWidget {
  final XCell? cell;
  const _CellView(this.cell);

  static const _ink = Color(0xFF0F1B3D);
  static const _muted = Color(0xFF6B7280);
  static const _line = Color(0xFFD1D5DB);
  static const _zebra = Color(0xFFF3F4F6);
  static const _ivory = Color(0xFFF6F3EC);

  @override
  Widget build(BuildContext context) {
    final c = cell;
    if (c == null) return const SizedBox.expand();
    final s = c.s;
    final v = c.v;
    String text;
    if (v is num) {
      final dec = switch (s) {
        XStyle.int0 || XStyle.int0Z || XStyle.sumInt => 0,
        XStyle.num1 || XStyle.num1Z => 1,
        _ => v is int ? 0 : 2,
      };
      text = v.toStringAsFixed(dec).replaceAll('.', L10n.decimal);
    } else {
      text = v?.toString() ?? '';
    }
    Color? bg;
    var fg = const Color(0xFF1F2937);
    var bold = false;
    var italic = false;
    double size = 11;
    var align = Alignment.center;
    Border? border = Border.all(color: _line, width: 0.6);
    switch (s) {
      case XStyle.plain:
        border = null;
        align = Alignment.centerLeft;
      case XStyle.titleBand:
        bg = const Color(0xFF047857);
        fg = Colors.white; // yeşil zeminde daima beyaz
        bold = true;
        size = 14;
        border = null;
      case XStyle.title:
        fg = _ink;
        bold = true;
        size = 15;
        border = null;
      case XStyle.sub:
        fg = _muted;
        size = 10.5;
        border = null;
      case XStyle.head:
        bg = _ink;
        fg = Colors.white;
        bold = true;
        size = 10.5;
      case XStyle.text:
        align = Alignment.centerLeft;
      case XStyle.textZ:
        bg = _zebra;
        align = Alignment.centerLeft;
      case XStyle.num2 || XStyle.int0 || XStyle.textC || XStyle.num1:
        break;
      case XStyle.num2Z || XStyle.int0Z || XStyle.textCZ || XStyle.num1Z:
        bg = _zebra;
      case XStyle.sumLabel || XStyle.info:
        bg = s == XStyle.sumLabel ? _ivory : null;
        if (s == XStyle.info) border = null;
        fg = _ink;
        bold = true;
        align = Alignment.centerLeft;
      case XStyle.sumNum || XStyle.sumText || XStyle.sumInt:
        bg = _ivory;
        fg = _ink;
        bold = true;
      case XStyle.high:
        bg = const Color(0xFF059669);
        fg = Colors.white;
        bold = true;
      case XStyle.low:
        bg = const Color(0xFFFBE0D6);
        fg = const Color(0xFF9A3412);
        bold = true;
      case XStyle.signRole:
        fg = _ink;
        bold = true;
        border = null;
      case XStyle.signLine:
        fg = _muted;
        border = const Border(top: BorderSide(color: _ink, width: 0.8));
      case XStyle.note:
        fg = _muted;
        italic = true;
        size = 9.5;
        border = null;
        align = Alignment.centerLeft;
      case XStyle.absent:
        bg = const Color(0xFFFEF3C7);
        fg = _muted;
    }
    return Container(
      alignment: align,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: bg, border: border),
      child: Text(text,
          maxLines: s == XStyle.head ? 2 : 1,
          overflow: TextOverflow.ellipsis,
          textAlign: align == Alignment.center ? TextAlign.center : TextAlign.start,
          style: TextStyle(
              color: fg,
              fontSize: size,
              height: 1.1,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              fontStyle: italic ? FontStyle.italic : FontStyle.normal)),
    );
  }
}

/// Sığdırılmış, yakınlaştırılabilir önizleme (telefon).
class _FitViewer extends StatefulWidget {
  final double scale;
  final Widget child;
  const _FitViewer({super.key, required this.scale, required this.child});
  @override
  State<_FitViewer> createState() => _FitViewerState();
}

class _FitViewerState extends State<_FitViewer> {
  late final _c = TransformationController(Matrix4.diagonal3Values(widget.scale, widget.scale, 1));
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => InteractiveViewer(
        transformationController: _c,
        constrained: false,
        minScale: widget.scale * 0.9,
        maxScale: 3,
        boundaryMargin: const EdgeInsets.all(40),
        child: widget.child,
      );
}
