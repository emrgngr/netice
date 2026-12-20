import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/class_results_xlsx.dart';
import '../core/models.dart';
import '../core/overview.dart' show OverviewPeriod;
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import 'batch_forms_screen.dart' show AllToggle, OptionSwitch, PickCard, PickChoices, PickGrid, PickHint;
import 'class_results_xlsx_screen.dart' show XlsxPreview;
import 'section_icons.dart';
import 'service_cards.dart' show RoundedPanel;
import 'theme.dart';
import 'widgets.dart' show FitText, SectionTitle, errorText, toast;

const _xlsxMime = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

/// Okunan sonuçların dersleri: ortak sınav ya da aynı ad tek derste; her
/// sınıfın o dersteki en son sınavı.
List<BulkSubject> bulkSubjectsOf(AppStore store, {OverviewPeriod period = OverviewPeriod.all}) {
  final since = period.days == null ? null : DateTime.now().subtract(Duration(days: period.days!));
  final groups = <String, Map<String, Exam>>{};
  final names = <String, String>{};
  for (final e in store.exams) {
    if (store.resultsOf(e).isEmpty) continue;
    if (since != null && e.date.isBefore(since)) continue;
    final key = e.commonId ?? e.name.trim().toLowerCase();
    final byClass = groups.putIfAbsent(key, () => {});
    final old = byClass[e.className];
    if (old == null || e.date.isAfter(old.date)) byClass[e.className] = e;
    names.putIfAbsent(key, () => e.name);
  }
  final out = [
    for (final MapEntry(key: k, value: m) in groups.entries)
      BulkSubject(k, names[k]!, [
        for (final e in m.values.toList()..sort((a, b) => AppStore.compareClassNames(a.className, b.className)))
          ClassXlsxInput(e, store.resultsOf(e), store.studentsOf(e.className)),
      ]),
  ];
  out.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return out;
}

/// Toplu Excel analiz çıktısı: dersler, sınıflar, dosyalara bölme
/// (tek dosya / sınıf / öğrenci / ders başına), sayfalar ve önizleme.
class BulkResultsXlsxScreen extends StatefulWidget {
  /// Açılışta seçili sınıf (ör. sınıf sayfasından; null = hepsi).
  final String? className;
  final BulkSplit split;
  const BulkResultsXlsxScreen({super.key, this.className, this.split = BulkSplit.single});

  static Future<void> open(BuildContext context, {String? className, BulkSplit split = BulkSplit.single}) {
    final store = StoreScope.of(context);
    if (!store.exams.any((e) => store.resultsOf(e).isNotEmpty)) {
      toast(context, tr('Excel belgesi için önce kâğıt okutun.'));
      return Future.value();
    }
    return Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => BulkResultsXlsxScreen(className: className, split: split)));
  }

  @override
  State<BulkResultsXlsxScreen> createState() => _BulkResultsXlsxScreenState();
}

class _BulkResultsXlsxScreenState extends State<BulkResultsXlsxScreen> {
  var _period = OverviewPeriod.all;
  final _subjects = <String>{};
  final _classes = <String>{};
  late var _o = BulkXlsxOptions(split: widget.split);
  var _init = false;
  var _sheet = 0;
  var _file = 0;

  void _setup(List<BulkSubject> subjects, List<String> classes) {
    if (_init) return;
    _init = true;
    _subjects.addAll(subjects.map((s) => s.key));
    final c = widget.className;
    _classes.addAll(c != null && classes.contains(c) ? [c] : classes);
  }

  static List<String> _classesOf(List<BulkSubject> subjects) {
    final set = {for (final s in subjects) for (final c in s.classes) c.exam.className};
    return set.toList()..sort(AppStore.compareClassNames);
  }

  BulkData _data(AppStore store, List<BulkSubject> all) {
    final subs = [
      for (final s in all)
        if (_subjects.contains(s.key))
          BulkSubject(s.key, s.name, [for (final c in s.classes) if (_classes.contains(c.exam.className)) c]),
    ].where((s) => s.classes.isNotEmpty).toList();
    final classes = {
      for (final c in _classesOf(all))
        if (_classes.contains(c) && subs.any((s) => s.classes.any((x) => x.exam.className == c))) c: store.studentsOf(c),
    };
    return BulkData(subs, classes, students: store.studentById, school: store.reportSchool);
  }

  bool get _zip => _o.split != BulkSplit.single;

  String get _baseName => switch (_o.split) {
        BulkSplit.single => 'Netice_toplu_sonuc_analiz',
        BulkSplit.perClass => 'Netice_sinif_sinif_excel',
        BulkSplit.perStudent => 'Netice_ogrenci_ogrenci_excel',
        BulkSplit.perSubject => 'Netice_ders_ders_excel',
      };

  /// Bütün dosyalar (ZIP) ya da tek dosya; ilerleme penceresiyle.
  Future<Uint8List?> _build(List<BulkXlsxFile> files) async {
    if (files.isEmpty) return null;
    final progress = ValueNotifier<int>(0);
    final nav = Navigator.of(context, rootNavigator: true);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: ValueListenableBuilder<int>(
          valueListenable: progress,
          builder: (_, v, _) => Column(mainAxisSize: MainAxisSize.min, children: [
            LinearProgressIndicator(value: files.length < 2 ? null : v / files.length),
            const SizedBox(height: 14),
            Text(tr('Excel dosyaları hazırlanıyor… {0} / {1}', [v, files.length])),
          ]),
        ),
      ),
    );
    try {
      if (!_zip) {
        await Future<void>.delayed(const Duration(milliseconds: 30));
        return writeStyledXlsx(files.first.build(), title: files.first.title, rtl: L10n.rtl);
      }
      final archive = Archive();
      for (final (i, f) in files.indexed) {
        final bytes = writeStyledXlsx(f.build(), title: f.title, rtl: L10n.rtl);
        archive.addFile(ArchiveFile(f.path, bytes.length, bytes));
        progress.value = i + 1;
        // Arayüz donmasın: her dosyadan sonra bir kare bekle.
        await Future<void>.delayed(Duration.zero);
      }
      return Uint8List.fromList(ZipEncoder().encode(archive));
    } catch (e) {
      if (mounted) toast(context, tr('Belgeler hazırlanamadı: {0}', [errorText(e)]));
      return null;
    } finally {
      nav.pop();
    }
  }

  Future<void> _save(List<BulkXlsxFile> files) async {
    final bytes = await _build(files);
    if (bytes == null) return;
    try {
      final path = await FilePicker.saveFile(
          fileName: '$_baseName.${_zip ? 'zip' : 'xlsx'}', bytes: bytes, mimeType: _zip ? 'application/zip' : _xlsxMime);
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  Future<void> _share(List<BulkXlsxFile> files) async {
    final bytes = await _build(files);
    if (bytes == null) return;
    final name = '$_baseName.${_zip ? 'zip' : 'xlsx'}';
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$name');
    await f.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
        ShareParams(files: [XFile(f.path, mimeType: _zip ? 'application/zip' : _xlsxMime)], subject: tr('Toplu sonuç ve analiz')));
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    final all = bulkSubjectsOf(store, period: _period);
    final classes = _classesOf(all);
    _setup(all, classes);
    final data = _data(store, all);
    final files = data.subjects.isEmpty ? const <BulkXlsxFile>[] : planBulkXlsx(data, _o);
    if (_file >= files.length) _file = 0;
    final sheets = files.isEmpty ? const <XSheet>[] : files[_file].build();
    if (_sheet >= sheets.length) _sheet = 0;
    final students = data.classes.values.fold<int>(0, (a, l) => a + l.length);
    void setO(BulkXlsxOptions o) => setState(() => _o = o);
    void setB(ClassXlsxOptions b) => setState(() => _o = _o.copyWith(base: b));
    final perStudent = _o.split == BulkSplit.perStudent, perSubject = _o.split == BulkSplit.perSubject;

    final pickSection = [
      SectionTitle(tr('Dönem')),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final p in OverviewPeriod.values)
          ChoiceChip(label: Text(p.label), selected: _period == p, onSelected: (_) => setState(() => _period = p)),
      ]),
      SectionTitle(
        tr('Dersler ({0})', [all.length]),
        trailing: all.length < 2
            ? null
            : AllToggle(
                label: tr('Tüm dersler'),
                all: all.every((s) => _subjects.contains(s.key)),
                onChanged: (v) => setState(() {
                  _subjects.clear();
                  if (v) _subjects.addAll(all.map((s) => s.key));
                }),
              ),
      ),
      if (all.isEmpty)
        PickHint(tr('Bu dönemde okunmuş sınav yok.'))
      else
        PickGrid(minWidth: 190, children: [
          for (final s in all)
            PickCard(
              picked: _subjects.contains(s.key),
              icon: Icons.menu_book_rounded,
              title: s.name,
              subtitle: tr('{0} sınıf', [s.classes.length]),
              detail: tr('{0} okunan kâğıt', [s.classes.fold<int>(0, (a, c) => a + c.results.length)]),
              onTap: () => setState(() => _subjects.contains(s.key) ? _subjects.remove(s.key) : _subjects.add(s.key)),
            ),
        ]),
      SectionTitle(
        tr('Sınıflar ({0})', [classes.length]),
        trailing: classes.length < 2
            ? null
            : AllToggle(
                label: tr('Tüm sınıflar'),
                all: classes.every(_classes.contains),
                onChanged: (v) => setState(() {
                  _classes.clear();
                  if (v) _classes.addAll(classes);
                }),
              ),
      ),
      if (classes.isNotEmpty)
        PickGrid(minWidth: 140, children: [
          for (final c in classes)
            PickCard(
              picked: _classes.contains(c),
              icon: Icons.groups_rounded,
              title: c,
              subtitle: tr('{0} öğrenci', [store.studentsOf(c).length]),
              detail: tr('{0} ders', [all.where((s) => s.classes.any((x) => x.exam.className == c)).length]),
              onTap: () => setState(() => _classes.contains(c) ? _classes.remove(c) : _classes.add(c)),
            ),
        ]),
    ];

    final optionsSection = [
      SectionTitle(tr('Çıktı biçimi')),
      PickChoices<BulkSplit>(
        value: _o.split,
        onChanged: (v) => setState(() {
          _o = _o.copyWith(split: v);
          _file = 0;
          _sheet = 0;
        }),
        items: [
          (BulkSplit.single, Icons.table_view_rounded, tr('Tek Excel dosyası'), tr('Tüm dersler ve tüm sınıflar; her sınıf ayrı sayfa')),
          (BulkSplit.perClass, Icons.groups_rounded, tr('Sınıf başına ayrı Excel'), tr('Her sınıfa bir dosya, ZIP içinde')),
          (BulkSplit.perStudent, Icons.person_rounded, tr('Öğrenci başına ayrı Excel'), tr('Her öğrenciye bir karne dosyası, sınıf klasörlerinde (ZIP)')),
          (BulkSplit.perSubject, Icons.menu_book_rounded, tr('Ders başına ayrı Excel'), tr('Her dersin sınıf sonuç belgesi, ZIP içinde')),
        ],
      ),
      if (!perSubject) ...[
        SectionTitle(tr('Çizelgelerde gösterilen değer')),
        PickChoices<BulkValue>(
          value: _o.value,
          compact: true,
          onChanged: (v) => setO(_o.copyWith(value: v)),
          items: [
            (BulkValue.pct, Icons.percent_rounded, tr('Başarı %'), ''),
            (BulkValue.score, Icons.score_rounded, tr('Puan'), ''),
            (BulkValue.net, Icons.functions_rounded, tr('Net'), ''),
          ],
        ),
      ],
      if (!perStudent && !perSubject) ...[
        SectionTitle(tr('Sayfalar')),
        RoundedPanel(
          child: Column(children: [
            OptionSwitch(
              icon: Icons.query_stats_rounded,
              value: _o.stats,
              title: tr('Genel istatistik'),
              subtitle: tr('Ders ders ortalama, ortanca, sapma, başarı oranı; ders × sınıf tablosu'),
              onChanged: (v) => setO(_o.copyWith(stats: v)),
            ),
            OptionSwitch(
              icon: Icons.leaderboard_outlined,
              value: _o.ranking,
              title: tr('Genel sıralama'),
              subtitle: tr('Bütün öğrenciler, derslerin ortalamasına göre'),
              onChanged: (v) => setO(_o.copyWith(ranking: v)),
            ),
            OptionSwitch(
              icon: Icons.grid_on_rounded,
              value: _o.classSheets,
              title: tr('Sınıf çizelgeleri'),
              subtitle: tr('Her sınıf ayrı sayfa: öğrenciler × dersler'),
              onChanged: (v) => setO(_o.copyWith(classSheets: v)),
            ),
            OptionSwitch(
              icon: Icons.person_outline_rounded,
              value: _o.studentSheets,
              title: tr('Öğrenci karneleri'),
              subtitle: tr('Her öğrenciye ayrı sayfa: ders ders sonuç, sınıf ortalaması, sıra'),
              onChanged: (v) => setO(_o.copyWith(studentSheets: v)),
            ),
            OptionSwitch(
              icon: Icons.menu_book_outlined,
              value: _o.subjectSheets,
              title: tr('Ders ayrıntıları'),
              subtitle: tr('Her dersin sınıf sonuç belgesi: doğru, yanlış, net, puan'),
              onChanged: (v) => setO(_o.copyWith(subjectSheets: v)),
            ),
          ]),
        ),
      ],
      SectionTitle(tr('Öğrenci sırası')),
      PickChoices<XlsSort>(
        value: _o.base.sort,
        compact: true,
        onChanged: (v) => setB(_o.base.copyWith(sort: v)),
        items: [
          (XlsSort.number, Icons.pin_outlined, tr('Numara'), ''),
          (XlsSort.rank, Icons.emoji_events_outlined, tr('Puan sırası'), ''),
          (XlsSort.firstName, Icons.sort_by_alpha_rounded, tr('Ad'), ''),
          (XlsSort.lastName, Icons.sort_by_alpha_rounded, tr('Soyad'), ''),
        ],
      ),
      SectionTitle(tr('Sütunlar ve görünüm')),
      RoundedPanel(
        child: Column(children: [
          OptionSwitch(
            icon: Icons.grade_outlined,
            value: _o.base.level,
            title: tr('Not / düzey'),
            subtitle: tr('Ayarlardaki not sisteminize göre'),
            onChanged: (v) => setB(_o.base.copyWith(level: v)),
          ),
          OptionSwitch(
            icon: Icons.rule_rounded,
            value: _o.base.passFail,
            title: tr('Geçti / Kaldı'),
            subtitle: tr('Her dersin geçme puanına göre'),
            onChanged: (v) => setB(_o.base.copyWith(passFail: v)),
          ),
          OptionSwitch(
            icon: Icons.insights_rounded,
            value: _o.base.standard,
            title: tr('T puanı ve yüzdelik'),
            subtitle: tr('Sınıf içindeki konum'),
            onChanged: (v) => setB(_o.base.copyWith(standard: v)),
          ),
          if (perSubject || _o.subjectSheets) ...[
            OptionSwitch(
              icon: Icons.flag_outlined,
              value: _o.base.outcomes,
              title: tr('Kazanım yüzdeleri'),
              subtitle: tr('Her kazanım için öğrencinin başarısı'),
              onChanged: (v) => setB(_o.base.copyWith(outcomes: v)),
            ),
            OptionSwitch(
              icon: Icons.grid_on_rounded,
              value: _o.base.answers,
              title: tr('Soru soru cevaplar'),
              subtitle: tr('Öğrencinin işaretlediği şıklar; yanlışlar renkli'),
              onChanged: (v) => setB(_o.base.copyWith(answers: v)),
            ),
            OptionSwitch(
              icon: Icons.quiz_outlined,
              value: _o.base.items,
              title: tr('Soru analizi sayfası'),
              subtitle: tr('Her sorunun doğru oranı ve ayırt ediciliği'),
              onChanged: (v) => setB(_o.base.copyWith(items: v)),
            ),
          ],
          OptionSwitch(
            icon: Icons.person_off_outlined,
            value: _o.base.absent,
            title: tr('Sınava girmeyenler'),
            subtitle: tr('Listede "Girmedi" olarak'),
            onChanged: (v) => setB(_o.base.copyWith(absent: v)),
          ),
          OptionSwitch(
            icon: Icons.format_color_fill_rounded,
            value: _o.base.colors,
            title: tr('Puanları renklendir'),
            subtitle: tr('Geçme puanının altı kırmızı, yüksek puanlar yeşil'),
            onChanged: (v) => setB(_o.base.copyWith(colors: v)),
          ),
          OptionSwitch(
            icon: Icons.draw_outlined,
            value: _o.base.signatures,
            title: tr('İmza alanı'),
            subtitle: tr('{0} ve {1}', [store.reportSchool.instructorRole, store.reportSchool.headRole]),
            onChanged: (v) => setB(_o.base.copyWith(signatures: v)),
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
    final summary = files.isEmpty
        ? tr('En az bir ders ve bir sınıf seçin.')
        : [
            tr('{0} ders', [data.subjects.length]),
            tr('{0} sınıf', [data.classes.length]),
            tr('{0} öğrenci', [students]),
            if (_zip) tr('{0} Excel dosyası (ZIP)', [files.length]) else tr('{0} sayfa', [sheets.length]),
          ].join(' · ');
    final buttons = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(summary, textAlign: TextAlign.center, style: t.textTheme.bodySmall?.copyWith(color: muted, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      FilledButton.icon(
        style: filled,
        onPressed: files.isEmpty ? null : () => _save(files),
        icon: Icon(_zip ? Icons.folder_zip_outlined : Icons.table_view_rounded),
        label: Text(_zip ? tr('ZIP olarak kaydet') : tr('Excel olarak kaydet')),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
          onPressed: files.isEmpty ? null : () => _share(files), icon: const Icon(Icons.share_rounded), label: Text(tr('Paylaş'))),
    ]);

    final preview = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (files.length > 1)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: DropdownButtonFormField<int>(
            initialValue: _file,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: tr('Önizlenen dosya ({0} / {1})', [_file + 1, files.length]),
              prefixIcon: const Icon(Icons.description_outlined),
              border: const OutlineInputBorder(),
              isDense: true,
            ),
            items: [
              for (final (i, f) in files.indexed.take(500)) DropdownMenuItem(value: i, child: FitText(f.path, maxLines: 1)),
            ],
            onChanged: (v) => setState(() {
              _file = v ?? 0;
              _sheet = 0;
            }),
          ),
        ),
      Expanded(child: XlsxPreview(sheets: sheets, index: _sheet, onPick: (i) => setState(() => _sheet = i))),
    ]);

    return Scaffold(
      appBar: AppBar(title: FitText(tr('Toplu Excel analiz çıktısı'), maxLines: 2)),
      body: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth >= 1000) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              width: c.maxWidth >= 1300 ? 440 : 380,
              child: Column(children: [
                Expanded(
                  child: ListView(padding: const EdgeInsets.fromLTRB(24, 4, 12, 16), children: [
                    const _Intro(),
                    ...pickSection,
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
              ...pickSection,
              ...optionsSection.take(2),
              SectionTitle(tr('Önizleme')),
              SizedBox(height: files.length > 1 ? 520 : 460, child: preview),
              ...optionsSection.skip(2),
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
            tr('Bütün derslerin ve sınıfların sonuçları, istatistikleri ve sıralamaları Excel\'de: tek dosyada ya da sınıf, öğrenci veya ders başına ayrı dosyalarda. Ortalamalar Excel formülüdür.'),
            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.75)),
          ),
        ),
      ]),
    );
  }
}
