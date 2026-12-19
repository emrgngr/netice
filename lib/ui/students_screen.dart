import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../core/doc_text.dart';
import '../core/import_export.dart';
import '../core/spreadsheet.dart';
import '../core/store.dart';
import '../core/models.dart';
import '../main.dart';
import 'bulk_delete.dart';
import 'select_delete.dart';
import 'student_detail_screen.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'transfer_ui.dart';
import 'illustrations.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';
import '../core/ads.dart';
import 'ad_slot.dart';

/// Sınıflar ve öğrenciler; Excel/CSV'den aktarma.
class StudentsScreen extends StatefulWidget {
  final bool embedded;

  /// Açılışta seçili sınıf (arama sonucundan gelince).
  final String? initialClass;
  const StudentsScreen({super.key, this.embedded = false, this.initialClass});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> with SelectableState<StudentsScreen, String> {
  late String? _class = widget.initialClass;
  String _query = '';

  Future<void> _import() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: tr('Öğrenci listesi (Excel, PDF, Word veya CSV)'),
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls', 'ods', 'pdf', 'docx', 'csv', 'txt'],
    );
    if (files.isEmpty || !mounted) return;
    final file = files.first;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    final name = file.name.toLowerCase();
    List<Student> parsed;
    if (name.endsWith('.xlsx') || name.endsWith('.xls') || name.endsWith('.ods')) {
      try {
        final sheets = await compute((List<Object> a) => spreadsheetSheets(a[0] as Uint8List, a[1] as String), [bytes, name]);
        parsed = sheets == null ? StudentImport.parse(utf8.decode(bytes, allowMalformed: true)) : StudentImport.parseSheets(sheets);
      } catch (_) {
        if (!mounted) return;
        return toast(context, tr('Excel dosyası okunamadı. Dosyayı .xlsx veya CSV olarak yeniden kaydedin.'));
      }
      if (!mounted) return;
    } else if (name.endsWith('.pdf') || name.endsWith('.docx')) {
      try {
        final text = await compute((List<Object> a) => documentText(a[0] as Uint8List, a[1] as String), [bytes, name]);
        parsed = StudentImport.parseText(text);
      } catch (_) {
        parsed = const [];
      }
      if (!mounted) return;
      if (parsed.isEmpty) {
        return toast(context,
            tr('Belgede öğrenci listesi bulunamadı. Satırlar "sıra no, okul no, ad, soyad" düzeninde olmalı. Taranmış (fotoğraf) PDF okunamaz.'));
      }
    } else {
      String text;
      try {
        text = utf8.decode(bytes);
      } on FormatException {
        // Eski Excel sürümleri Windows-1254 kaydeder; Türkçe harfleri dönüştür.
        text = _cp1254(bytes);
      }
      parsed = StudentImport.parse(text);
    }
    final classCtl = TextEditingController(text: _class ?? '');
    final needsClass = parsed.any((s) => s.className.isEmpty);
    final byClass = <String, int>{};
    for (final s in parsed) {
      byClass[s.className] = (byClass[s.className] ?? 0) + 1;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('{0} öğrenci bulundu', [parsed.length])),
        content: SizedBox(
          width: 420,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (byClass.length > 1) ...[
              Text(tr('{0} sınıf bulundu:', [byClass.length]), style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text([for (final e in byClass.entries) '${e.key.isEmpty ? '?' : e.key} (${e.value})'].join(', ')),
              const SizedBox(height: 10),
            ],
            for (final s in parsed.take(5)) Text('${s.number}  ${s.fullName}  ${s.className}'),
            if (parsed.length > 5) Text(tr('… ve {0} öğrenci daha', [parsed.length - 5])),
            if (needsClass) ...[
              const SizedBox(height: 12),
              TextField(controller: classCtl, decoration: InputDecoration(labelText: tr('Sınıf / şube (dosyada yok)'))),
            ],
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: parsed.isEmpty ? null : () => Navigator.pop(ctx, true), child: Text(tr('Aktar'))),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final cls = classCtl.text.trim();
    final list = [
      for (final s in parsed)
        s.className.isNotEmpty
            ? s
            : s.copyWith(className: cls)
    ];
    final store = StoreScope.of(context);
    final before = store.students.length;
    final numbered = store.addStudents(list);
    final added = store.students.length - before;
    final classes = list.map((s) => s.className).toSet().length;
    final numberNote = numbered > 0 ? tr('Numarası olmayan {0} öğrenciye sıra numarası verildi.', [numbered]) : '';
    toast(
        context,
        [
          tr('{0} öğrenci, {1} sınıfa aktarıldı.{2}', [added, classes, added < list.length ? tr(' {0} kişi zaten kayıtlı olduğu için atlandı.', [list.length - added]) : '']),
          if (numberNote.isNotEmpty) numberNote,
        ].join(' '));
  }

  /// Elle öğrenci ekleme veya düzenleme. [existing] varsa düzenler.
  Future<void> _edit({Student? existing}) async {
    final store = StoreScope.of(context);
    final first = TextEditingController(text: existing?.firstName ?? '');
    final last = TextEditingController(text: existing?.lastName ?? '');
    final no = TextEditingController(text: existing?.number ?? '');
    final cls = TextEditingController(text: existing?.className ?? _class ?? store.classNames.firstOrNull ?? '');
    final phone = TextEditingController(text: existing?.parentPhone ?? '');
    final phone2 = TextEditingController(text: existing?.parentPhone2 ?? '');
    final pmail = TextEditingController(text: existing?.parentEmail ?? '');
    final mail = TextEditingController(text: existing?.email ?? '');
    final nid = TextEditingController(text: existing?.nationalId ?? '');
    final goal = TextEditingController(text: existing?.goal == null ? '' : '${existing!.goal!.round()}');
    var lang = existing?.parentLanguage ?? '';
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? tr('Öğrenci ekle') : tr('Öğrenciyi düzenle')),
        content: SizedBox(
          width: 380,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: first, autofocus: true, textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: tr('Adı'))),
              const SizedBox(height: 10),
              TextField(controller: last, textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: tr('Soyadı'))),
              const SizedBox(height: 10),
              TextField(controller: no, keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: tr('Okul no'), helperText: tr('Optik formdaki numarayla eşleşir. Boş bırakılırsa sıra numarası verilir.'))),
              const SizedBox(height: 10),
              TextField(controller: cls, textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(labelText: tr('Sınıf / şube'), hintText: tr('ör. 9-A'), hintMaxLines: 8)),
              if (store.classNames.isNotEmpty) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final c in store.classNames)
                      ActionChip(label: Text(c), onPressed: () => cls.text = c),
                  ]),
                ),
              ],
              const SizedBox(height: 10),
              TextField(controller: nid, textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                      labelText: tr('{0} (isteğe bağlı)', [idNumberLabel(store.school)]),
                      helperText: tr('Formda kimlik no alanı kodlatılırsa kâğıdı öğrenciyle eşleştirir. Yalnız bu cihazda kalır.'),
                      helperMaxLines: 2)),
              const SizedBox(height: 10),
              TextField(controller: phone, keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                      labelText: tr('Veli telefonu (isteğe bağlı)'),
                      hintText: tr('ör. 0532 123 45 67'), hintMaxLines: 8,
                      helperText: tr('Karneyi WhatsApp, SMS veya Telegram ile doğrudan veliye göndermek için. Yalnız bu cihazda kalır.'),
                      helperMaxLines: 2,
                      prefixIcon: const Icon(Icons.phone_outlined))),
              const SizedBox(height: 10),
              TextField(controller: phone2, keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                      labelText: tr('2. veli telefonu (isteğe bağlı)'),
                      helperText: tr('Anne ve baba ayrı ayrı alsın diye. Yalnız bu cihazda kalır.'),
                      helperMaxLines: 2,
                      prefixIcon: const Icon(Icons.phone_outlined))),
              const SizedBox(height: 10),
              TextField(controller: pmail, keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                      labelText: tr('Veli e-postası (isteğe bağlı)'),
                      hintText: tr('ör. veli@ornek.com'), hintMaxLines: 8,
                      helperText: tr('Karneyi e-postayla göndermek için. Birden çok adresi virgülle ayırın. Yalnız bu cihazda kalır.'),
                      helperMaxLines: 3,
                      prefixIcon: const Icon(Icons.alternate_email_rounded))),
              const SizedBox(height: 10),
              TextField(controller: mail, keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                      labelText: tr('Öğrenci e-postası (isteğe bağlı)'),
                      helperText: tr('Moodle\'a not aktarırken öğrenciyi kesin eşleştirir.'),
                      helperMaxLines: 2)),
              const SizedBox(height: 10),
              StatefulBuilder(
                builder: (ctx, setLang) => DropdownButtonFormField<String>(
                  initialValue: lang,
                  isExpanded: true,
                  decoration: InputDecoration(
                      labelText: tr('Velinin dili'),
                      helperText: tr('Karne ve veli mesajı bu dilde hazırlanır.'),
                      prefixIcon: const Icon(Icons.translate_rounded)),
                  items: [
                    DropdownMenuItem(value: '', child: Text(tr('Uygulamanın dili'))),
                    for (final l in AppLanguage.all) DropdownMenuItem(value: l.code, child: Text('${l.flag}  ${l.name}')),
                  ],
                  onChanged: (v) => setLang(() => lang = v ?? ''),
                ),
              ),
              const SizedBox(height: 10),
              TextField(controller: goal, keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: tr('Kişisel hedef % (isteğe bağlı)'),
                      hintText: tr('ör. 75'), hintMaxLines: 8,
                      helperText: tr('Karnede ve gelişim grafiğinde hedef çizgisi olarak görünür.'),
                      helperMaxLines: 2,
                      prefixIcon: const Icon(Icons.flag_outlined))),
            ]),
          ),
        ),
        actions: [
          if (existing != null)
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'delete'),
              style: TextButton.styleFrom(foregroundColor: NColors.coral),
              child: Text(tr('Sil')),
            ),
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, 'save'), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (!mounted || result == null) return;
    if (result == 'delete') {
      await deleteStudentsFlow(context, [existing!.id]);
      return;
    }
    final number = no.text.replaceAll(RegExp(r'\D'), '');
    final className = cls.text.trim();
    if (first.text.trim().isEmpty) return toast(context, tr('Öğrencinin adını yazın.'));
    if (className.isEmpty) return toast(context, tr('Sınıf / şube yazın.'));
    final clash = store.students.any((s) =>
        s.id != existing?.id && s.className == className && number.isNotEmpty && s.number == number);
    if (clash) return toast(context, tr('{0} sınıfında {1} numaralı bir öğrenci zaten var.', [className, number]));
    final st = Student(
      id: existing?.id ?? 's${DateTime.now().microsecondsSinceEpoch}',
      firstName: first.text.trim(),
      lastName: last.text.trim(),
      number: number,
      className: className,
      parentPhone: phone.text.trim(),
      parentPhone2: phone2.text.trim(),
      parentEmail: pmail.text.trim(),
      email: mail.text.trim(),
      parentLanguage: lang,
      nationalId: IdFields.normalizeId(nid.text),
      goal: (() {
        final g = double.tryParse(goal.text.trim().replaceAll(',', '.').replaceAll('%', ''));
        return g?.clamp(1, 100).toDouble();
      })(),
    );
    if (existing == null) {
      store.addStudents([st]);
    } else {
      store.updateStudent(st);
    }
    setState(() => _class = className);
    toast(context, existing == null ? '${st.fullName} eklendi.' : tr('Kaydedildi.'));
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final classes = store.classNames;
    final current = _class ?? (classes.isEmpty ? null : classes.first);
    final list = current == null
        ? <Student>[]
        : store.studentsOf(current).where((s) => _query.isEmpty || s.fullName.toLowerCase().contains(_query.toLowerCase()) || s.number.contains(_query)).toList();
    final order = [for (final s in list) s.id];
    sel.prune(store.students.map((s) => s.id));
    Future<void> deleteSelected() async {
      if (await deleteStudentsFlow(context, sel.picked) && mounted) sel.end();
    }
    void open(Student s) => Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => StudentDetailScreen(studentId: s.id, onEdit: (st) => _edit(existing: st))));

    final page = _page(context, store, classes, current, list, order, deleteSelected, open);
    // Aramadan (sınıf adı) ayrı sayfa olarak açılınca kendi çubuğu olur;
    // önceden Material zemini olmadığı için sayfa hata veriyordu.
    if (widget.embedded) return page;
    return Scaffold(appBar: AppBar(title: FitText(tr('Sınıflar ve öğrenciler'), maxLines: 2)), body: page);
  }

  Widget _page(BuildContext context, AppStore store, List<String> classes, String? current, List<Student> list, List<String> order,
      Future<void> Function() deleteSelected, void Function(Student) open) {
    return SelectionKeys<String>(
      sel: sel,
      all: () => order,
      onDelete: deleteSelected,
      bar: SelectionBar<String>(
        sel: sel,
        all: order,
        label: (n) => tr('{0} öğrenci seçildi', [n]),
        onDelete: deleteSelected,
        margin: EdgeInsets.zero,
      ),
      child: SafeArea(
      child: ListView(padding: EdgeInsets.fromLTRB(20, 20, 20, sel.active ? 110 : 20), children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            if (widget.embedded)
              Text(tr('Sınıflar ve öğrenciler'), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            Wrap(spacing: 8, runSpacing: 8, children: [
              FilledButton.icon(onPressed: _import, icon: const Icon(Icons.upload_file), label: Text(tr('Excel / PDF aktar'))),
              OutlinedButton.icon(
                  onPressed: () => _edit(), icon: const Icon(Icons.person_add_alt), label: Text(tr('Öğrenci ekle'))),
            ]),
          ],
        ),
        const SizedBox(height: 6),
        Text(tr('Tüm sınıfları tek Excel dosyasında (.xlsx, eski .xls, .ods veya CSV) aktarabilirsiniz: okul no, ad, soyad ve sınıf sütunları otomatik tanınır, öğrenciler sınıflarına kendiliğinden ayrılır. Öğrencinin geçmişini görmek için üstüne, düzenlemek için kalem simgesine dokunun.'),
            style: Theme.of(context).textTheme.bodySmall),
        const AdSlot.card(AdPage.classes, padding: EdgeInsets.only(top: 14)),
        const SizedBox(height: 16),
        if (classes.isNotEmpty)
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final c in classes)
              ChoiceChip(label: Text('$c (${store.studentsOf(c).length})'), selected: c == current, onSelected: (_) => setState(() {
                    _class = c;
                    sel.end();
                  })),
          ]),
        if (current != null && list.isNotEmpty)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: () => openTransferFile(context, current),
              icon: const Icon(Icons.drive_file_move_outline),
              label: Text(tr('Sınıfın devir dosyası')),
            ),
          ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: tr('Ad ya da numara ara'), hintMaxLines: 8),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          if (list.isNotEmpty && !sel.active) ...[const SizedBox(width: 8), SelectButton(sel)],
          if (wideLayout(context)) ...[const SizedBox(width: 12), const LayoutToggle()],
        ]),
        const SizedBox(height: 12),

        if (wideLayout(context) && list.isNotEmpty && store.studentGrid)
          LayoutBuilder(builder: (context, c) {
            final cols = (c.maxWidth / 250).floor().clamp(2, 6);
            return ServiceGrid(columns: cols, gap: 12, children: [
              for (final s in list)
                _StudentCard(
                  student: s,
                  selecting: sel.active,
                  picked: sel.has(s.id),
                  onTap: () => sel.tap(s.id, order, () => open(s)),
                  onLongPress: () => sel.longPress(s.id),
                  onEdit: () => _edit(existing: s),
                ),
            ]);
          })
        else
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            for (final s in list)
              ListTile(
                selected: sel.has(s.id),
                selectedTileColor: NColors.emerald.withValues(alpha: 0.10),
                leading: sel.active
                    ? SizedBox(width: 40, child: Center(child: SelectCheck(sel.has(s.id))))
                    : CircleAvatar(child: Text(s.firstName.isEmpty ? '?' : s.firstName.characters.first)),
                title: Text(s.fullName),
                subtitle: Text('${tr('No')} ${s.number}'),
                trailing: sel.active
                    ? null
                    : IconButton(
                        tooltip: tr('Düzenle'),
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        onPressed: () => _edit(existing: s),
                      ),
                onTap: () => sel.tap(s.id, order, () => open(s)),
                onLongPress: () => sel.longPress(s.id),
              ),
            if (list.isEmpty)
              EmptyState(
                kind: IllustrationKind.students,
                title: tr('Bu sınıfta öğrenci yok'),
                message: tr('e-Okul\'dan aldığınız Excel listesini "Excel aktar" ile yükleyin ya da öğrencileri tek tek ekleyin.'),
              ),
          ]),
        ),
      ]),
    ),
    );
  }
}

/// Geniş ekranda öğrenci kartı: yuvarlak baş harf rozeti, ad, numara.
class _StudentCard extends StatefulWidget {
  final Student student;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onEdit;
  final bool selecting;
  final bool picked;
  const _StudentCard({
    required this.student,
    required this.onTap,
    required this.onLongPress,
    required this.onEdit,
    this.selecting = false,
    this.picked = false,
  });

  @override
  State<_StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<_StudentCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final s = widget.student;
    final r = BorderRadius.circular(20);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        decoration: BoxDecoration(borderRadius: r, boxShadow: [
          if (!dark) BoxShadow(color: NColors.ink.withValues(alpha: _hover ? 0.14 : 0.07), blurRadius: _hover ? 20 : 14, offset: const Offset(0, 6)),
        ]),
        child: Material(
          color: t.cardTheme.color ?? t.colorScheme.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
              borderRadius: r,
              side: widget.picked
                  ? const BorderSide(color: NColors.emerald, width: 2)
                  : BorderSide(color: _hover ? NColors.emerald.withValues(alpha: 0.6) : t.colorScheme.outlineVariant)),
          child: InkWell(
            onTap: widget.onTap,
            onLongPress: widget.onLongPress,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 6, 14),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(shape: BoxShape.circle, gradient: inkGradient),
                  child: Text(s.firstName.isEmpty ? '?' : s.firstName.characters.first.toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.fullName, style: const TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text('${tr('No')} ${s.number}',
                        style: TextStyle(fontSize: 12.5, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
                  ]),
                ),
                if (widget.selecting)
                  Padding(padding: const EdgeInsets.all(10), child: SelectCheck(widget.picked))
                else
                  IconButton(
                    tooltip: tr('Düzenle'),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    onPressed: widget.onEdit,
                  ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

String _cp1254(List<int> bytes) {
  const map = {
    0xD0: 'Ğ', 0xDD: 'İ', 0xDE: 'Ş', 0xF0: 'ğ', 0xFD: 'ı', 0xFE: 'ş',
    0xC7: 'Ç', 0xE7: 'ç', 0xD6: 'Ö', 0xF6: 'ö', 0xDC: 'Ü', 0xFC: 'ü',
  };
  return String.fromCharCodes(bytes.map((b) => b < 0x80 ? b : (map[b]?.codeUnitAt(0) ?? b)));
}
