import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../core/batch_forms.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import '../reports/kid_pdf.dart' show buildKidCardsPdf;
import '../reports/pdf_documents.dart';
import 'bank/bank_widgets.dart' show bank;
import 'report_preview_screen.dart';
import 'section_icons.dart';
import 'service_cards.dart' show RoundedPanel;
import 'theme.dart';
import 'ad_slot.dart';
import '../core/ads.dart';
import 'widgets.dart' show SectionTitle, errorText, toast;

/// Toplu optik form: birden çok ders ve sınıf için isimli formları tek
/// seferde üretir. Dersler ve sınıflar seçim daireli kartlarla seçilir;
/// sıralama, ayırıcı sayfa, yedek form gibi seçenekler yan bölmededir.
class BatchFormsScreen extends StatefulWidget {
  /// Açılışta seçili gelecek sınav (sınavın Form yazdır penceresinden gelindiyse).
  final String? examId;
  const BatchFormsScreen({super.key, this.examId});

  static Future<void> open(BuildContext context, {String? examId}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => BatchFormsScreen(examId: examId)));

  @override
  State<BatchFormsScreen> createState() => _BatchFormsScreenState();
}

class _BatchFormsScreenState extends State<BatchFormsScreen> {
  final _groups = <String>{};
  final _classes = <String>{};
  var _o = const BatchFormOptions();
  var _query = '';
  var _bigCards = false;

  /// Çıktı: 0 = tek PDF, 1 = ders başına ayrı PDF (ZIP), 2 = sınıf başına ayrı PDF (ZIP).
  var _split = 0;
  var _init = false;

  void _setup() {
    if (_init) return;
    _init = true;
    final store = StoreScope.of(context);
    final groups = batchExamGroups(store.exams);
    final start = widget.examId == null ? null : store.examById(widget.examId!);
    if (start != null) {
      final g = groups.where((g) => g.exams.any((e) => e.id == start.id)).firstOrNull;
      if (g != null) {
        _groups.add(g.key);
        _classes.addAll(g.classes.where((c) => store.studentsOf(c).isNotEmpty));
      }
    } else {
      // Varsayılan: bütün dersler, bütün sınıflar.
      _groups.addAll([for (final g in groups) if (!g.otherForm) g.key]);
      _classes.addAll([for (final c in store.classNames) if (store.studentsOf(c).isNotEmpty) c]);
    }
  }

  @override
  Widget build(BuildContext context) {
    _setup();
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final groups = batchExamGroups(store.exams);
    final classes = [for (final c in store.classNames) if (store.studentsOf(c).isNotEmpty) c];
    _groups.removeWhere((k) => !groups.any((g) => g.key == k));
    _classes.removeWhere((c) => !classes.contains(c));
    final pickedGroups = [for (final g in groups) if (_groups.contains(g.key)) g];
    final normal = [for (final g in pickedGroups) if (!g.kid) g];
    final kids = [for (final g in pickedGroups) if (g.kid) g];
    final pickedClasses = [for (final c in classes) if (_classes.contains(c)) c];
    final plan = planBatchForms(store, normal, pickedClasses, _o);
    final kidPlan = planBatchForms(store, kids, pickedClasses, _o.copyWith(divider: BatchDivider.none, spares: 0, duplexBlank: false));
    final q = _query.trim().toLowerCase();
    final shown = [for (final g in groups) if (q.isEmpty || g.name.toLowerCase().contains(q) || g.classes.any((c) => c.toLowerCase().contains(q))) g];
    final hasBooklets = normal.any((g) => g.first.hasBooklets);

    final examsSection = [
      SectionTitle(
        tr('Dersler (sınavlar)'),
        trailing: groups.isEmpty
            ? null
            : AllToggle(
                all: groups.where((g) => !g.otherForm).every((g) => _groups.contains(g.key)),
                onChanged: (v) => setState(() {
                  _groups.clear();
                  if (v) _groups.addAll([for (final g in groups) if (!g.otherForm) g.key]);
                }),
              ),
      ),
      if (groups.length > 6)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(isDense: true, prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Derslerde ara…')),
          ),
        ),
      if (groups.isEmpty)
        PickHint(tr('Henüz sınav yok. Önce her ders için sınav oluşturun.'))
      else
        PickGrid(children: [
          for (final g in shown)
            PickCard(
              picked: _groups.contains(g.key),
              enabled: !g.otherForm,
              icon: g.kid ? Icons.child_care_rounded : Icons.description_outlined,
              title: g.name,
              subtitle: [
                _date(g.date),
                tr('{0} soru', [g.first.questionCount]),
                if (g.first.hasBooklets) tr('{0} kitapçık', [g.first.bookletCount]),
              ].join(' · '),
              detail: g.otherForm
                  ? tr('Başka firma formuyla okunuyor; Netice formu basılmaz')
                  : g.kid
                      ? tr('Çocuk kartı · {0}', [g.classes.join(', ')])
                      : g.classes.join(', '),
              onTap: () => setState(() => _groups.contains(g.key) ? _groups.remove(g.key) : _groups.add(g.key)),
            ),
        ]),
    ];

    final classesSection = [
      SectionTitle(
        tr('Sınıflar'),
        trailing: classes.isEmpty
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
      if (classes.isEmpty)
        PickHint(tr('Kayıtlı öğrenci yok. Sınıflar sekmesinden öğrenci listesini ekleyin.'))
      else
        PickGrid(minWidth: 150, children: [
          for (final c in classes)
            PickCard(
              picked: _classes.contains(c),
              icon: Icons.groups_rounded,
              title: c,
              subtitle: tr('{0} öğrenci', [store.studentsOf(c).length]),
              detail: tr('{0} ders', [pickedGroups.where((g) => g.inClass(c) != null).length]),
              onTap: () => setState(() => _classes.contains(c) ? _classes.remove(c) : _classes.add(c)),
            ),
        ]),
    ];

    final optionsSection = [
      SectionTitle(tr('Sıralama')),
      PickChoices<BatchOrder>(
        value: _o.order,
        onChanged: (v) => setState(() => _o = _o.copyWith(
            order: v,
            divider: v != BatchOrder.student && _o.divider == BatchDivider.perStudent ? BatchDivider.perGroup : null)),
        items: [
          (BatchOrder.classExam, Icons.groups_rounded, tr('Sınıfa göre'), tr('Sınıf › ders › öğrenci: her sınıfın bütün dersleri art arda')),
          (BatchOrder.examClass, Icons.menu_book_rounded, tr('Derse göre'), tr('Ders › sınıf › öğrenci: her dersin formları ders öğretmenine')),
          (BatchOrder.student, Icons.person_rounded, tr('Öğrenciye göre'), tr('Sınıf › öğrenci › dersler: her öğrencinin formları yan yana')),
        ],
      ),
      SectionTitle(tr('Öğrenci sırası')),
      PickChoices<BatchStudentSort>(
        value: _o.sort,
        compact: true,
        onChanged: (v) => setState(() => _o = _o.copyWith(sort: v)),
        items: [
          (BatchStudentSort.number, Icons.pin_outlined, tr('Numara'), ''),
          (BatchStudentSort.firstName, Icons.sort_by_alpha_rounded, tr('Ad'), ''),
          (BatchStudentSort.lastName, Icons.sort_by_alpha_rounded, tr('Soyad'), ''),
        ],
      ),
      SectionTitle(tr('Ayırıcı sayfa')),
      PickChoices<BatchDivider>(
        value: _o.divider,
        onChanged: (v) => setState(() => _o = _o.copyWith(divider: v)),
        items: [
          (BatchDivider.none, Icons.block_rounded, tr('Yok'), tr('Formlar arka arkaya')),
          (BatchDivider.perGroup, Icons.bookmark_border_rounded, tr('Her ders + sınıf'), tr('Her grubun başında sınıf ve ders adı')),
          (BatchDivider.perClass, Icons.groups_rounded, tr('Her sınıf'), tr('Her sınıfın başında')),
          (BatchDivider.perExam, Icons.menu_book_rounded, tr('Her ders'), tr('Her dersin başında')),
          if (_o.order == BatchOrder.student)
            (BatchDivider.perStudent, Icons.person_rounded, tr('Her öğrenci'), tr('Her öğrencinin formlarının başında')),
        ],
      ),
      SectionTitle(tr('Çıktı')),
      PickChoices<int>(
        value: _split,
        onChanged: (v) => setState(() => _split = v),
        items: [
          (0, Icons.picture_as_pdf_outlined, tr('Tek PDF'), tr('Hepsi tek dosyada; önizleyip yazdırın')),
          (1, Icons.folder_zip_outlined, tr('Ders başına ayrı PDF'), tr('ZIP içinde her derse bir dosya')),
          (2, Icons.folder_zip_outlined, tr('Sınıf başına ayrı PDF'), tr('ZIP içinde her sınıfa bir dosya')),
        ],
      ),
      SectionTitle(tr('Diğer seçenekler')),
      RoundedPanel(
        child: Column(children: [
          if (_o.divider != BatchDivider.none && _o.divider != BatchDivider.perExam && _o.divider != BatchDivider.perStudent)
            OptionSwitch(
              icon: Icons.checklist_rounded,
              value: _o.dividerList,
              title: tr('Ayırıcıda teslim listesi'),
              subtitle: tr('Öğrenci adları ve imza sütunu'),
              onChanged: (v) => setState(() => _o = _o.copyWith(dividerList: v)),
            ),
          if (hasBooklets)
            OptionSwitch(
              icon: Icons.style_outlined,
              value: _o.alternateBooklets,
              title: tr('Kitapçıkları sırayla dağıt'),
              subtitle: tr('A, B, C…; kapalıysa öğrenci kitapçığını kendisi işaretler'),
              onChanged: (v) => setState(() => _o = _o.copyWith(alternateBooklets: v)),
            ),
          OptionSwitch(
            icon: Icons.person_search_rounded,
            value: _o.onlyMissing,
            title: tr('Yalnız kâğıdı okutulmamış öğrenciler'),
            subtitle: tr('Telafi ve eksikler için'),
            onChanged: (v) => setState(() => _o = _o.copyWith(onlyMissing: v)),
          ),
          OptionSwitch(
            icon: Icons.add_business_outlined,
            value: _o.openMissingClasses,
            title: tr('Dersi olmayan sınıflara da aç'),
            subtitle: tr('Aynı sınav o sınıf için ortak sınav olarak açılır'),
            onChanged: (v) => setState(() => _o = _o.copyWith(openMissingClasses: v)),
          ),
          OptionSwitch(
            icon: Icons.flip_rounded,
            value: _o.duplexBlank,
            title: tr('Çift yüzlü yazıcı'),
            subtitle: tr('Her formun arkası boş kalır'),
            onChanged: (v) => setState(() => _o = _o.copyWith(duplexBlank: v)),
          ),
          if (bank.logos.isNotEmpty)
            OptionSwitch(
              icon: Icons.shield_outlined,
              value: bank.logoOnForms,
              title: tr('Kurum logosunu bas'),
              subtitle: tr('Formun üst bandına, kurum adıyla; okumayı etkilemez'),
              onChanged: (v) => setState(() => bank.setLogoOnForms(v)),
            ),
          if (kids.isNotEmpty)
            OptionSwitch(
              icon: Icons.zoom_in_rounded,
              value: _bigCards,
              title: tr('Büyük kart (A4\'e 2 kart)'),
              subtitle: tr('1–2. sınıflar için iri daireler; kapalıysa A4\'e 4 kart basılır'),
              onChanged: (v) => setState(() => _bigCards = v),
            ),
          ListTile(
            leading: const Icon(Icons.note_add_outlined),
            title: Text(tr('Yedek boş form')),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(spacing: 6, runSpacing: 6, children: [
                for (final n in const [0, 1, 2, 3, 5, 10])
                  ChoiceChip(
                    label: Text(n == 0 ? tr('Yok') : '+$n'),
                    selected: _o.spares == n,
                    onSelected: (_) => setState(() => _o = _o.copyWith(spares: n)),
                  ),
              ]),
            ),
          ),
        ]),
      ),
    ];

    final summary = _Summary(
      plan: plan,
      kidPlan: kidPlan,
      skipped: plan.skipped + kidPlan.skipped,
      onPrint: plan.isEmpty ? null : () => _print(normal, pickedClasses),
      onKids: kidPlan.isEmpty ? null : () => _printKids(kids, pickedClasses),
      zip: _split != 0,
    );

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.batchForms),
      appBar: AppBar(title: Text(tr('Toplu optik form'))),
      body: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth >= 900) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(24, 4, 12, 32), children: [
                _Intro(),
                ...examsSection,
                ...classesSection,
              ]),
            ),
            SizedBox(
              width: c.maxWidth >= 1250 ? 440 : 380,
              child: Column(children: [
                Expanded(
                  child: ListView(padding: const EdgeInsets.fromLTRB(12, 4, 24, 16), children: optionsSection),
                ),
                Padding(padding: const EdgeInsets.fromLTRB(12, 0, 24, 20), child: summary),
              ]),
            ),
          ]);
        }
        return Column(children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
              _Intro(),
              ...examsSection,
              ...classesSection,
              ...optionsSection,
            ]),
          ),
          SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 6, 12, 10), child: summary)),
        ]);
      }),
      backgroundColor: t.scaffoldBackgroundColor,
    );
  }

  String _fileName(List<BatchExamGroup> groups) {
    final base = groups.length == 1 ? groups.first.name : 'toplu_optik_form';
    return '${base.replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '_')}.pdf';
  }

  Future<void> _print(List<BatchExamGroup> groups, List<String> classes) async {
    if (_split != 0) return _zip(groups, classes);
    final store = StoreScope.of(context);
    final plan = planBatchForms(store, groups, classes, _o, create: true);
    if (plan.opened > 0) toast(context, tr('{0} sınıf için aynı sınav açıldı. Sonuçlar ortak raporda birleşir.', [plan.opened]));
    final logo = bank.logoOnForms ? bank.defaultLogoBytes : null;
    await ReportPreviewScreen.open(
      context,
      title: tr('Toplu optik form'),
      fileName: _fileName(groups),
      build: () => buildBatchFormsPdf(plan.pages, school: store.reportSchool, logo: logo),
    );
  }

  Future<void> _printKids(List<BatchExamGroup> groups, List<String> classes) async {
    final store = StoreScope.of(context);
    final plan = planBatchForms(store, groups, classes, _o.copyWith(divider: BatchDivider.none, spares: 0, duplexBlank: false), create: true);
    // Kartlar sınav sınav art arda: ardışık aynı sınavın öğrencileri tek grupta.
    final cards = <(Exam, List<Student>)>[];
    for (final p in plan.pages.whereType<BatchFormPage>()) {
      if (p.student == null) continue;
      if (cards.isEmpty || cards.last.$1.id != p.exam.id) cards.add((p.exam, []));
      cards.last.$2.add(p.student!);
    }
    if (cards.isEmpty) return;
    await ReportPreviewScreen.open(
      context,
      title: tr('Çocuk kartları'),
      fileName: _fileName(groups),
      build: () => buildKidCardsPdf(cards, school: store.reportSchool, perPage: _bigCards ? 2 : 4),
    );
  }
}

String _safeName(String s) => s.replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '_');

extension on _BatchFormsScreenState {
  /// Ders (ya da sınıf) başına ayrı PDF'ler, tek ZIP dosyasında.
  Future<void> _zip(List<BatchExamGroup> groups, List<String> classes) async {
    final store = StoreScope.of(context);
    final logo = bank.logoOnForms ? bank.defaultLogoBytes : null;
    final parts = _split == 1
        ? [for (final g in groups) (g.name, [g], classes)]
        : [for (final c in classes) (c, groups, [c])];
    final nav = Navigator.of(context);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Expanded(child: Text(tr('Formlar hazırlanıyor'))),
          ]),
        ),
      ),
    );
    final archive = Archive();
    var opened = 0;
    try {
      final names = <String>{};
      for (final (name, gs, cs) in parts) {
        final plan = planBatchForms(store, gs, cs, _o, create: true);
        opened += plan.opened;
        if (plan.isEmpty) continue;
        final bytes = await buildBatchFormsPdf(plan.pages, school: store.reportSchool, logo: logo, title: name);
        var file = _safeName(name);
        for (var i = 2; names.contains(file); i++) {
          file = '${_safeName(name)}_$i';
        }
        names.add(file);
        archive.addFile(ArchiveFile('$file.pdf', bytes.length, bytes));
      }
    } catch (e) {
      nav.pop();
      if (mounted) toast(context, tr('Belgeler hazırlanamadı: {0}', [errorText(e)]));
      return;
    }
    nav.pop();
    if (!mounted) return;
    if (opened > 0) toast(context, tr('{0} sınıf için aynı sınav açıldı. Sonuçlar ortak raporda birleşir.', [opened]));
    try {
      final path = await FilePicker.saveFile(
          fileName: _split == 1 ? 'optik_formlar_ders_ders.zip' : 'optik_formlar_sinif_sinif.zip',
          bytes: Uint8List.fromList(ZipEncoder().encode(archive)),
          mimeType: 'application/zip');
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }
}

String _date(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

class _Intro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(children: [
        const GlossyIcon(Icons.print_rounded, Color(0xFF34D399), Color(0xFF047857), size: 44),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            tr('Seçtiğiniz derslerin isimli optik formlarını, seçtiğiniz sınıfların bütün öğrencileri için tek PDF\'te üretin. A4, %100 ölçekle yazdırın.'),
            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.75)),
          ),
        ),
      ]),
    );
  }
}

class PickHint extends StatelessWidget {
  final String text;
  const PickHint(this.text, {super.key});
  @override
  Widget build(BuildContext context) => RoundedPanel(
        child: Padding(padding: const EdgeInsets.all(18), child: Text(text, textAlign: TextAlign.center)),
      );
}

/// "Tümü" seçim dairesi (başlığın sağında).
class AllToggle extends StatelessWidget {
  final bool all;
  final ValueChanged<bool> onChanged;
  final String? label;
  const AllToggle({super.key, required this.all, required this.onChanged, this.label});
  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => onChanged(!all),
        icon: PickCircle(picked: all, size: 20),
        label: Text(label ?? tr('Tümünü seç')),
      );
}

/// Seçim dairesi: seçiliyken koyu zümrüt dolgu ve beyaz tik.
class PickCircle extends StatelessWidget {
  final bool picked;
  final double size;
  const PickCircle({super.key, required this.picked, this.size = 24});
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final c = NColors.buttonBg(dark);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: picked ? c : Colors.transparent,
        border: Border.all(color: picked ? c : Theme.of(context).colorScheme.outline, width: 2),
      ),
      child: picked ? Icon(Icons.check_rounded, size: size * 0.7, color: NColors.onGreen) : null,
    );
  }
}

/// Kartları ekran genişliğine göre sütunlara dizen ızgara.
class PickGrid extends StatelessWidget {
  final List<Widget> children;
  final double minWidth;
  const PickGrid({super.key, required this.children, this.minWidth = 230});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        const gap = 10.0;
        final cols = (c.maxWidth / minWidth).floor().clamp(1, 6);
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(spacing: gap, runSpacing: gap, children: [for (final ch in children) SizedBox(width: w, child: ch)]);
      });
}

/// Seçim daireli, yuvarlak köşeli kart.
class PickCard extends StatelessWidget {
  final bool picked;
  final bool enabled;
  final IconData? icon;
  final String title;
  final String subtitle;
  final String detail;
  final VoidCallback onTap;
  const PickCard({super.key, 
    required this.picked,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.detail = '',
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final accent = NColors.buttonBg(dark);
    final r = BorderRadius.circular(NDesign.current.radius);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.62);
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: picked ? accent.withValues(alpha: dark ? 0.18 : 0.08) : (t.cardTheme.color ?? t.colorScheme.surface),
        shape: RoundedRectangleBorder(
          borderRadius: r,
          side: BorderSide(color: picked ? accent : t.colorScheme.outlineVariant, width: picked ? 1.6 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              PickCircle(picked: picked),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    if (icon != null) ...[
                      Icon(icon, size: 16, color: muted),
                      const SizedBox(width: 6),
                    ],
                    Expanded(
                      child: Text(title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                    ),
                  ]),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(subtitle, style: t.textTheme.bodySmall?.copyWith(color: muted)),
                  ],
                  if (detail.isNotEmpty)
                    Text(detail, maxLines: 2, overflow: TextOverflow.ellipsis, style: t.textTheme.bodySmall?.copyWith(color: muted)),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Tek seçimli seçenek kartları (seçim daireli).
class PickChoices<T> extends StatelessWidget {
  final T value;
  final ValueChanged<T> onChanged;
  final List<(T, IconData, String, String)> items;
  final bool compact;
  const PickChoices({super.key, required this.value, required this.onChanged, required this.items, this.compact = false});
  @override
  Widget build(BuildContext context) => PickGrid(
        minWidth: compact ? 105 : 260,
        children: [
          for (final (v, icon, title, sub) in items)
            PickCard(picked: v == value, icon: compact ? null : icon, title: title, subtitle: sub, onTap: () => onChanged(v)),
        ],
      );
}

class OptionSwitch extends StatelessWidget {
  final IconData icon;
  final bool value;
  final String title;
  final String subtitle;
  final ValueChanged<bool> onChanged;
  const OptionSwitch({super.key, required this.icon, required this.value, required this.title, required this.subtitle, required this.onChanged});
  @override
  Widget build(BuildContext context) => SwitchListTile(
        secondary: Icon(icon),
        value: value,
        onChanged: onChanged,
        title: Text(title),
        subtitle: Text(subtitle),
      );
}

/// Alttaki özet kartı ve "Önizle ve yazdır" düğmesi.
class _Summary extends StatelessWidget {
  final BatchPlan plan;
  final BatchPlan kidPlan;
  final int skipped;
  final VoidCallback? onPrint;
  final VoidCallback? onKids;
  final bool zip;
  const _Summary({required this.plan, required this.kidPlan, required this.skipped, this.onPrint, this.onKids, this.zip = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    final forms = plan.forms + kidPlan.forms;
    return RoundedPanel(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(
            forms == 0 && plan.spares == 0
                ? tr('Ders ve sınıf seçin')
                : tr('{0} ders · {1} sınıf · {2} öğrenci', [
                    plan.exams + kidPlan.exams,
                    {plan.classes, kidPlan.classes}.reduce((a, b) => a > b ? a : b),
                    {plan.students, kidPlan.students}.reduce((a, b) => a > b ? a : b),
                  ]),
            style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          if (!plan.isEmpty)
            Text(
              plan.spares > 0
                  ? tr('{0} isimli form + {1} yedek · {2} sayfa', [plan.forms, plan.spares, plan.pages.length])
                  : tr('{0} isimli form · {1} sayfa', [plan.forms, plan.pages.length]),
              style: TextStyle(color: muted),
            ),
          if (!kidPlan.isEmpty) Text(tr('{0} çocuk kartı (ayrı PDF)', [kidPlan.forms]), style: TextStyle(color: muted)),
          if (plan.opened + kidPlan.opened > 0)
            Text(tr('{0} sınıfta ders yeni açılacak', [plan.opened + kidPlan.opened]), style: TextStyle(color: muted)),
          if (skipped > 0)
            Text(tr('{0} ders + sınıf atlanacak (o sınıfta bu ders yok)', [skipped]), style: TextStyle(color: muted)),
          const SizedBox(height: 10),
          Row(children: [
            if (onKids != null) ...[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onKids,
                  icon: const Icon(Icons.child_care_rounded),
                  label: Text(tr('Çocuk kartları')),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              flex: 2,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: NColors.buttonBg(dark),
                  foregroundColor: NColors.buttonFg(dark),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: onPrint,
                icon: Icon(zip ? Icons.save_alt_rounded : Icons.print_rounded),
                label: Text(zip ? tr('ZIP olarak kaydet') : tr('Önizle ve yazdır')),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}
