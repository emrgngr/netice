import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../main.dart';
import '../core/pro.dart';
import 'key_from_photo.dart';
import 'pro_screen.dart';
import 'rubric_screen.dart';
import 'sections_screen.dart';
import 'bank/bank_widgets.dart' show SuggestField, bank;
import 'bulk_delete.dart';
import 'theme.dart';
import 'widgets.dart';
import 'template_screen.dart';
import 'id_fields_picker.dart';
import '../l10n/l10n.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Sınav ayarları: ad, tarih, puanlama, geçme puanı ve soru bazında
/// cevap anahtarı / puan / kazanım / iptal. Kaydedince tüm kâğıtlar
/// yeniden okutmaya gerek kalmadan yeniden puanlanır.
class ExamSettingsScreen extends StatefulWidget {
  final String examId;
  const ExamSettingsScreen({super.key, required this.examId});

  @override
  State<ExamSettingsScreen> createState() => _ExamSettingsScreenState();
}

class _ExamSettingsScreenState extends State<ExamSettingsScreen> {
  late Exam _exam;
  late final TextEditingController _name;
  late final TextEditingController _class;
  late final TextEditingController _pass;
  late final TextEditingController _max;
  late List<Question> _qs;
  late List<TextEditingController> _points;
  late List<TextEditingController> _codes;
  late int _wpc;
  late bool _booklet;
  late int _digits;
  late IdFields _ids;
  late bool _kidReports;
  late KidTheme _kidTheme;

  /// Kitapçıklar kendi cevap anahtarlarıyla mı girilir (soru sırası yerine)?
  /// Yeni sınav'da girilen ve sonradan açılan kitapçıklar bu yolla girilir;
  /// soru bankasından basılan kitapçıklar soru sırasıyla gelir.
  late bool _ownKeys;

  /// B, C, D… kitapçıklarının cevap anahtarı kutuları ("ABCDE…").
  final List<TextEditingController> _keyTexts = [];
  String? _template;
  late List<(TextEditingController, TextEditingController)> _open;

  /// Klasik soruların ölçütleri ve bankadaki kimlikleri (_open ile aynı sırada).
  late List<List<RubricCriterion>> _rubrics;
  late List<String?> _openBank;
  /// B, C, D… kitapçıklarının sıraları (her biri bir kutu).
  final List<TextEditingController> _orders = [];
  late DateTime _date;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _exam = StoreScope.of(context).examById(widget.examId)!;
    _name = TextEditingController(text: _exam.name);
    _class = TextEditingController(text: _exam.className);
    _pass = TextEditingController(text: _num(_exam.rule.pass));
    _max = TextEditingController(text: _num(_exam.rule.maxScore));
    _qs = [..._exam.questions];
    _points = [for (final q in _qs) TextEditingController(text: _num(q.points))];
    _codes = [for (final q in _qs) TextEditingController(text: q.outcomeCode ?? '')];
    _wpc = _exam.rule.wrongsPerCorrect;
    _booklet = _exam.hasBooklets;
    _digits = _exam.numberDigits;
    _ids = _exam.idFields;
    _kidReports = _exam.kidStyle;
    _kidTheme = _exam.kidTheme;
    _template = _exam.templateId;
    _open = [
      for (final q in _exam.openQuestions)
        (TextEditingController(text: q.label), TextEditingController(text: _num(q.maxPoints)))
    ];
    _rubrics = [for (final q in _exam.openQuestions) q.rubric];
    _openBank = [for (final q in _exam.openQuestions) q.bankId];
    _ownKeys = _exam.bookletKeys.isNotEmpty || !_exam.hasBooklets;
    for (final o in _exam.bookletOrders) {
      _addOrder(o.map((v) => v + 1).join(', '));
    }
    if (_orders.isEmpty) _addOrder('');
    for (var b = 1; b <= _orders.length; b++) {
      _addKeyText(_exam.hasOwnKey(b) ? formatKey(_exam.bookletKeys[b - 1]) : '');
    }
    _date = _exam.date;
    _loaded = true;
  }

  void _addOrder(String text) => _orders.add(TextEditingController(text: text)..addListener(() => setState(() {})));
  void _addKeyText(String text) => _keyTexts.add(TextEditingController(text: text)..addListener(() => setState(() {})));

  /// Kitapçık sayısını değiştirir; eklenen kitapçıkların kutuları boş gelir.
  void _setBookletCount(int n) => setState(() {
        while (_orders.length < n - 1) {
          _addOrder('');
        }
        while (_orders.length > n - 1) {
          _orders.removeLast().dispose();
        }
        while (_keyTexts.length < n - 1) {
          _addKeyText('');
        }
        while (_keyTexts.length > n - 1) {
          _keyTexts.removeLast().dispose();
        }
      });

  @override
  void dispose() {
    for (final c in [..._orders, ..._keyTexts]) {
      c.dispose();
    }
    super.dispose();
  }

  static String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString().replaceAll('.', L10n.decimal);
  static double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', '.'));

  void _toggle(int i, int c) => setState(() {
        final set = {..._qs[i].correct};
        set.contains(c) ? set.remove(c) : set.add(c);
        if (set.isNotEmpty) _qs[i] = _qs[i].copyWith(correct: set);
      });

  Future<void> _fromPhoto() async {
    final key = await readKeyFromPhoto(context, questions: _qs.length, choices: _exam.choiceCount);
    if (key == null) return;
    setState(() {
      for (var i = 0; i < _qs.length; i++) {
        if (key[i].isNotEmpty) _qs[i] = _qs[i].copyWith(correct: key[i]);
      }
    });
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
        context: context, initialDate: _date, firstDate: DateTime(2020), lastDate: DateTime(2100), helpText: tr('Sınav tarihi'));
    if (d != null) setState(() => _date = DateTime(d.year, d.month, d.day, _date.hour, _date.minute));
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_date), helpText: tr('Sınav saati'));
    if (t != null) setState(() => _date = DateTime(_date.year, _date.month, _date.day, t.hour, t.minute));
  }

  void _save() {
    final max = _parse(_max.text);
    final pass = _parse(_pass.text);
    if (_name.text.trim().isEmpty) return toast(context, tr('Sınava bir ad verin.'));
    if (max == null || max <= 0) return toast(context, tr('Tam puan geçerli bir sayı olmalı.'));
    if (pass == null || pass < 0 || pass > max) return toast(context, tr('Geçme puanı 0 ile tam puan arasında olmalı.'));
    final qs = <Question>[];
    for (var i = 0; i < _qs.length; i++) {
      final p = _parse(_points[i].text);
      if (p == null || p <= 0) return toast(context, tr('{0}. sorunun puanı geçerli değil.', [i + 1]));
      final code = _codes[i].text.trim();
      qs.add(Question(
          no: _qs[i].no,
          correct: _qs[i].correct,
          points: p,
          cancelled: _qs[i].cancelled,
          outcomeCode: code.isEmpty ? null : code,
          bankId: _qs[i].bankId,
          misconceptions: _qs[i].misconceptions,
          cognitive: _qs[i].cognitive,
          multiSelect: _qs[i].multiSelect));
    }
    final open = <OpenQuestion>[];
    for (var i = 0; i < _open.length; i++) {
      final m = _parse(_open[i].$2.text);
      if (m == null || m <= 0) return toast(context, tr('{0}. klasik sorunun puanı geçerli değil.', [i + 1]));
      final label = _open[i].$1.text.trim();
      open.add(OpenQuestion(
          label: label.isEmpty ? tr('Klasik {0}', [i + 1]) : label,
          maxPoints: m,
          bankId: i < _openBank.length ? _openBank[i] : null,
          rubric: i < _rubrics.length ? _rubrics[i] : const []));
    }
    final openSum = open.fold(0.0, (a, q) => a + q.maxPoints);
    if (openSum >= max) {
      return toast(context, tr('Klasik soruların toplamı ({0}) tam puandan küçük olmalı; kalanı test kısmıdır.', [_num(openSum)]));
    }
    final tpl = StoreScope.of(context).templateById(_template);
    if (tpl != null && _booklet) {
      return toast(context, tr('Başka firma formlarında kitapçık türü okunamaz; kitapçık seçeneğini kapatın.'));
    }
    if (tpl != null && tpl.questionCount < _qs.length) {
      return toast(context, tr('"{0}" şablonunda {1} soru var; sınavda {2} soru var. Şablona blok ekleyin.', [tpl.name, tpl.questionCount, _qs.length]));
    }
    final orders = <List<int>>[];
    final keys = <List<Set<int>>>[];
    if (_booklet && _ownKeys) {
      for (var b = 0; b < _keyTexts.length; b++) {
        final k = parseKey(_keyTexts[b].text, _qs.length, _exam.choiceCount);
        if (k == null) {
          return toast(context,
              tr('{0} kitapçığının cevap anahtarına {1} sorunun doğru şıkkını sırayla yazın (ör. ABCDE…).', [Exam.bookletLetter(b + 1), _qs.length]));
        }
        keys.add(k);
        orders.add([for (var i = 0; i < _qs.length; i++) i]);
      }
    } else if (_booklet) {
      for (var b = 0; b < _orders.length; b++) {
        final order = Exam.parseBookletOrder(_orders[b].text, _qs.length);
        if (order == null) {
          return toast(context,
              tr('{0} kitapçığı sırası 1–{1} arasındaki her numarayı bir kez içermeli.', [Exam.bookletLetter(b + 1), _qs.length]));
        }
        orders.add(order);
      }
    }
    // Ders bölümleri ayrı ekranda kaydedilir; en güncel sınavın üzerine yazılır.
    final store = StoreScope.of(context);
    final latest = store.examById(widget.examId) ?? _exam;
    store.upsertExam(latest.copyWith(
      bookletOrders: orders,
      // Sıra elle değiştiyse (ya da kitapçıklar kendi anahtarıyla girildiyse)
      // kitapçık bankadan basılan karışık şık eşlemesi geçersizdir.
      bookletChoiceOrders:
          !_ownKeys && orders.toString() == _exam.bookletOrders.toString() ? _exam.bookletChoiceOrders : const [],
      bookletKeys: keys,
      openQuestions: open,
      templateId: tpl?.id,
      clearTemplate: tpl == null,
      name: _name.text.trim(),
      className: _class.text.trim(),
      date: _date,
      questions: qs,
      rule: ScoringRule(wrongsPerCorrect: _wpc, maxScore: max, passScore: pass),
      numberDigits: _digits,
      kidReports: _kidReports,
      kidTheme: _kidTheme,
    ));
    if (_ids != latest.idFields) store.setIdFields(latest, _ids);
    // Ortak sınavın diğer şubeleri aynı anahtar ve kitapçıklarla puanlanır.
    final others = store.syncCommonKey(store.examById(widget.examId)!);
    toast(
        context,
        others > 0
            ? tr('Kaydedildi; {0} şubedeki aynı sınav da güncellendi, tüm puanlar yeniden hesaplandı.', [others])
            : tr('Kaydedildi; tüm puanlar yeniden hesaplandı.'));
    Navigator.pop(context);
  }

  /// Bir kitapçığın (B, C…) kendi cevap anahtarı kutusu: yazılan harf
  /// sayısı, hatalı harf ve A ile aynı anahtar uyarısı.
  Widget _keyField(int booklet, TextEditingController c, Color muted) {
    final t = Theme.of(context);
    final letter = Exam.bookletLetter(booklet);
    final n = _qs.length;
    final k = parseKey(c.text, n, _exam.choiceCount);
    final typed = keyLength(c.text);
    bool same(List<Set<int>> x, List<Set<int>> y) =>
        [for (var i = 0; i < n; i++) x[i].length == y[i].length && x[i].containsAll(y[i])].every((v) => v);
    // Bu anahtarın aynısı olan kitapçıklar (A ve yazılmış diğerleri).
    final twins = k == null
        ? const <String>[]
        : [
            if (same(k, [for (final q in _qs) q.correct])) 'A',
            for (var o = 0; o < _keyTexts.length; o++)
              if (o + 1 != booklet)
                if (parseKey(_keyTexts[o].text, n, _exam.choiceCount) case final ko? when same(k, ko)) Exam.bookletLetter(o + 1),
          ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: c,
        keyboardType: TextInputType.text,
        textCapitalization: TextCapitalization.characters,
        minLines: 1,
        maxLines: 3,
        style: const TextStyle(fontFamily: 'monospace', letterSpacing: 1.2),
        decoration: InputDecoration(
          labelText: tr('{0} kitapçığının cevap anahtarı', [letter]),
          hintText: tr('Örn. ABCDE EDCBA …  (birden çok doğru şık: (AB))'), hintMaxLines: 8,
          helperText: k == null ? tr('{0} / {1} soru yazıldı', [typed, n]) : null,
          errorText: c.text.trim().isEmpty || k != null
              ? null
              : typed == n
                  ? tr('Yalnız A–{0} arası harfler yazılabilir', [Exam.bookletLetter(_exam.choiceCount - 1)])
                  : tr('{0} soru gerekiyor, {1} yazıldı', [n, typed]),
        ),
      ),
      if (twins.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.warning_amber_rounded, size: 18, color: NColors.amber),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                tr('{0} anahtarı {1} anahtarıyla tamamen aynı: bu kitapçıkların kâğıtları aynı anahtarla puanlanır. Soruların yeri farklıysa {0} kitapçığının kendi anahtarını yazın.', [letter, twins.join(', ')]),
                style: t.textTheme.bodySmall,
              ),
            ),
          ]),
        ),
      Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Wrap(spacing: 4, children: [
          TextButton.icon(
            onPressed: () => setState(() => c.text = formatKey([for (final q in _qs) q.correct])),
            icon: const Icon(Icons.content_copy_rounded, size: 18),
            label: Text(tr('A\'yı kopyala')),
          ),
          TextButton.icon(
            onPressed: () async {
              final key = await readKeyFromPhoto(context, questions: n, choices: _exam.choiceCount);
              if (key != null && mounted) setState(() => c.text = formatKey(key));
            },
            icon: const Icon(Icons.photo_camera_outlined, size: 18),
            label: Text(tr('Fotoğraftan oku')),
          ),
        ]),
      ),
    ]);
  }

  /// Bir kitapçığın (B, C…) soru sırası kutusu, anahtar önizlemesi ve karışık sıra düğmesi.
  Widget _orderField(int booklet, TextEditingController c, Color muted) {
    final t = Theme.of(context);
    final letter = Exam.bookletLetter(booklet);
    final o = Exam.parseBookletOrder(c.text, _qs.length);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: c,
        keyboardType: TextInputType.text,
        minLines: 1,
        maxLines: 3,
        decoration: InputDecoration(
          labelText: tr('{0} kitapçığındaki soruların A\'daki numaraları', [letter]),
          hintText: tr('Örn. 3, 1, 4, 2, …  ({0}\'nin 1. sorusu A\'nın 3. sorusu)', [letter]), hintMaxLines: 8,
          errorText: c.text.trim().isEmpty || o != null ? null : tr('1–{0} arası her numara bir kez yazılmalı', [_qs.length]),
        ),
      ),
      const SizedBox(height: 4),
      Row(children: [
        Expanded(
          child: Text(
            o == null
                ? tr('{0} anahtarı sıra girilince burada görünür.', [letter])
                : tr('{0} anahtarı: {1}', [
                    letter,
                    [
                      for (final i in o)
                        _qs[i].correct.isEmpty ? '–' : _qs[i].correct.map((c) => String.fromCharCode(65 + c)).join('/')
                    ].join(' ')
                  ]),
            style: t.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ),
        TextButton.icon(
          onPressed: () => setState(() => c.text = ([for (var i = 1; i <= _qs.length; i++) i]..shuffle()).join(', ')),
          icon: const Icon(Icons.shuffle_rounded, size: 18),
          label: Text(tr('Karışık sıra öner')),
        ),
      ]),
    ]);
  }

  Future<void> _delete() async {
    final nav = Navigator.of(context);
    if (await deleteExamsFlow(context, [_exam.id])) nav.popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sınav ayarları'), maxLines: 2), actions: [
        IconButton(tooltip: tr('Sınavı sil'), onPressed: _delete, icon: const Icon(Icons.delete_outline)),
      ]),
      bottomNavigationBar: AdBottomBar(page: AdPage.examSettings, child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton(onPressed: _save, child: Text(tr('Kaydet ve yeniden puanla'))),
        ),
      )),
      body: Watermark(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(padding: const EdgeInsets.all(20), children: [
              TextField(controller: _name, decoration: InputDecoration(labelText: tr('Sınav adı'))),
              const SizedBox(height: 12),
              TextField(controller: _class, decoration: InputDecoration(labelText: tr('Sınıf / şube'))),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: _pickDate, icon: const Icon(Icons.calendar_today_rounded, size: 18), label: Text(dmy(_date)))),
                const SizedBox(width: 12),
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: _pickTime, icon: const Icon(Icons.schedule_rounded, size: 18), label: Text(hm(_date)))),
              ]),
              SectionTitle(tr('Puanlama')),
              Row(children: [
                Expanded(
                  child: TextField(
                    controller: _max,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(labelText: tr('Tam puan')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _pass,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(labelText: tr('Geçme puanı')),
                  ),
                ),
              ]),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: _wpc,
                decoration: InputDecoration(labelText: tr('Yanlış götürme')),
                items: [
                  DropdownMenuItem(value: 0, child: Text(tr('Yok'))),
                  DropdownMenuItem(value: 3, child: Text(tr('3 yanlış 1 doğru'))),
                  DropdownMenuItem(value: 4, child: Text(tr('4 yanlış 1 doğru'))),
                ],
                onChanged: (v) => setState(() => _wpc = v ?? 0),
              ),
              SectionTitle(tr('Deneme sınavı')),
              Builder(builder: (context) {
                final ex = StoreScope.of(context).examById(widget.examId) ?? _exam;
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.view_column_outlined),
                    title: Text(tr('Ders bölümleri'), style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(ex.isMultiSubject
                        ? [for (final s in ex.sections) '${s.name} (${s.count})'].join(' · ')
                        : tr('Birden çok ders varsa ders ders net, toplam net ve sıralama')),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () async {
                      await SectionsScreen.open(context, widget.examId);
                      if (mounted) setState(() {});
                    },
                  ),
                );
              }),
              SectionTitle(tr('Form türü')),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    DropdownButtonFormField<String?>(
                      isExpanded: true,
                      initialValue: StoreScope.of(context).templateById(_template)?.id,
                      decoration: InputDecoration(labelText: tr('Öğrencilerin dolduracağı form')),
                      items: [
                        DropdownMenuItem(value: null, child: FitText(tr('Netice formu (önerilen)'), maxLines: 1)),
                        for (final tp in StoreScope.of(context).templates)
                          DropdownMenuItem(value: tp.id, child: FitText(tp.name, maxLines: 1)),
                      ],
                      onChanged: (v) => setState(() => _template = v),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<int>(
                      isExpanded: true,
                      initialValue: _digits,
                      decoration: InputDecoration(labelText: tr('Formdaki öğrenci numarası')),
                      items: [
                        DropdownMenuItem(value: 10, child: Text(tr('10 hane'))),
                        DropdownMenuItem(value: 6, child: Text(tr('6 hane (eski formlar)'))),
                      ],
                      onChanged: (v) => setState(() => _digits = v ?? 10),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tr('Basılmış formlarınız hangi düzendeyse onu seçin; değiştirirseniz formları yeniden basın.'),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (_template == null && !_exam.kidForm) ...[
                      const SizedBox(height: 14),
                      Text(tr('Formda kodlanacak bilgiler'), style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                      IdFieldsPicker(
                        value: _ids,
                        onChanged: (v) => setState(() => _ids = v),
                        questionCount: _qs.length,
                        digits: _digits,
                        booklets: _booklet ? _exam.bookletCount.clamp(2, 8) : 1,
                        school: StoreScope.of(context).reportSchool,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      tr('Yayınevi ya da başka firmanın formunu kullanıyorsanız önce o form için şablon oluşturun.'),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () async {
                          await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TemplatesScreen()));
                          if (mounted) setState(() {});
                        },
                        icon: const Icon(Icons.grid_on_rounded),
                        label: Text(tr('Başka firma formları')),
                      ),
                    ),
                  ]),
                ),
              ),
              SectionTitle(tr('Rapor görünümü')),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SwitchListTile(
                  value: _kidReports,
                  // Köşe kutulu çocuk formunda raporlar hep çocuk görünümündedir.
                  onChanged: _exam.kidForm ? null : (v) => setState(() => _kidReports = v),
                  title: Text(tr('Çocuk dostu raporlar (ilkokul)'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Karne ve sınıf raporu renkli, yıldızlı ve sade olur; sıra ve T puanı gösterilmez. Gelişim grafiği ve sınıf ortalaması yer alır.')),
                ),
                if (_kidReports)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final th in KidTheme.values)
                        ChoiceChip(
                          avatar: CircleAvatar(backgroundColor: Color(th.accent), radius: 7),
                          label: Text(th.label),
                          selected: _kidTheme == th,
                          onSelected: (_) => setState(() => _kidTheme = th),
                        ),
                    ]),
                  ),
                ]),
              ),
              SectionTitle(tr('Kitapçık türü')),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  SwitchListTile(
                    value: _booklet,
                    onChanged: (v) => setState(() => _booklet = v),
                    title: Text(tr('Birden çok kitapçık var (A, B, C…)'), style: TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(tr('Kopya önlemek için soruların yeri değişik kitapçıklar. Formda kitapçık daireleri çıkar, kâğıtlar kendiliğinden doğru anahtarla puanlanır.')),
                  ),
                  if (_booklet)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Text(tr('Kitapçık sayısı'), style: t.textTheme.titleSmall),
                        const SizedBox(height: 4),
                        NumberStepper(
                          value: _orders.length + 1,
                          min: 2,
                          max: Exam.maxBooklets,
                          semanticLabel: tr('Kitapçık sayısı'),
                          onChanged: _setBookletCount,
                        ),
                        Text(
                          tr('Kitapçıklar: {0}', [[for (var b = 0; b <= _orders.length; b++) Exam.bookletLetter(b)].join(', ')]),
                          style: t.textTheme.bodySmall?.copyWith(color: muted),
                        ),
                        const SizedBox(height: 10),
                        Text(tr('Diğer kitapçıkları nasıl gireceksiniz?'), style: t.textTheme.titleSmall),
                        const SizedBox(height: 6),
                        Wrap(spacing: 8, runSpacing: 6, children: [
                          ChoiceChip(
                            label: Text(tr('Her kitapçığın kendi cevap anahtarı')),
                            selected: _ownKeys,
                            onSelected: (_) => setState(() => _ownKeys = true),
                          ),
                          ChoiceChip(
                            label: Text(tr('Soruların A\'daki numaraları (sıra)')),
                            selected: !_ownKeys,
                            onSelected: (_) => setState(() => _ownKeys = false),
                          ),
                        ]),
                        const SizedBox(height: 6),
                        Text(
                          _ownKeys
                              ? tr('A kitapçığı aşağıdaki Sorular bölümündeki anahtardır. Diğer kitapçıkların doğru şıklarını kendi soru sırasıyla yazın; kâğıtlar işaretlenen kitapçığın anahtarıyla puanlanır.')
                              : tr('A kitapçığı yukarıdaki cevap anahtarıdır. Diğer kitapçıklar için soruların A\'daki numaralarını sırayla yazın.'),
                          style: t.textTheme.bodySmall?.copyWith(color: muted),
                        ),
                        for (var b = 0; b < _orders.length; b++) ...[
                          const SizedBox(height: 14),
                          _ownKeys ? _keyField(b + 1, _keyTexts[b], muted) : _orderField(b + 1, _orders[b], muted),
                        ],
                      ]),
                    ),
                ]),
              ),
              SectionTitle(tr('Klasik (yazılı) sorular')),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(
                      _open.isEmpty
                          ? tr('Sınavda açık uçlu sorular da varsa ekleyin. Puanlarını kâğıtları okuttuktan sonra "Klasik puan gir" ekranından girersiniz.')
                          : () {
                              final sum = _open.fold(0.0, (a, o) => a + (_parse(o.$2.text) ?? 0));
                              final max = _parse(_max.text) ?? 0;
                              return tr('Klasik toplam {0} puan · test kısmı {1} puan üzerinden hesaplanır · tam puan {2}', [_num(sum), _num((max - sum).clamp(0, max).toDouble()), _num(max)]);
                            }(),
                      style: t.textTheme.bodySmall?.copyWith(color: muted),
                    ),
                    for (var i = 0; i < _open.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              controller: _open[i].$1,
                              decoration: InputDecoration(labelText: tr('Soru adı'), hintText: tr('Klasik {0}', [i + 1]), hintMaxLines: 8),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 90,
                            child: TextField(
                              controller: _open[i].$2,
                              readOnly: _rubrics[i].isNotEmpty,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(labelText: tr('Puan')),
                            ),
                          ),
                          IconButton(
                            tooltip: _rubrics[i].isEmpty ? tr('Ölçüt (rubrik) ekle') : tr('Ölçütler: {0}', [_rubrics[i].length]),
                            onPressed: () async {
                              if (!await requirePro(context, ProFeature.rubrics) || !context.mounted) return;
                              final r = await RubricEditor.open(context,
                                  title: _open[i].$1.text.trim(),
                                  initial: _rubrics[i],
                                  suggestedTotal: _parse(_open[i].$2.text) ?? 10);
                              if (r == null || !mounted) return;
                              setState(() {
                                _rubrics[i] = r;
                                if (r.isNotEmpty) _open[i].$2.text = _num(r.fold(0.0, (a, c) => a + c.maxPoints));
                              });
                            },
                            icon: Badge(
                              isLabelVisible: _rubrics[i].isNotEmpty,
                              label: Text('${_rubrics[i].length}'),
                              child: Icon(Icons.rule_rounded, color: _rubrics[i].isNotEmpty ? NColors.emerald : null),
                            ),
                          ),
                          IconButton(
                            tooltip: tr('Kaldır'),
                            onPressed: () => setState(() {
                              _open.removeAt(i);
                              _rubrics.removeAt(i);
                              _openBank.removeAt(i);
                            }),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                        ]),
                      ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => setState(() {
                          _open.add((
                            TextEditingController(text: tr('Klasik {0}', [_open.length + 1])),
                            TextEditingController(text: '10'),
                          ));
                          _rubrics.add(const []);
                          _openBank.add(null);
                        }),
                        icon: const Icon(Icons.add),
                        label: Text(tr('Klasik soru ekle')),
                      ),
                    ),
                  ]),
                ),
              ),
              SectionTitle(tr('Sorular'),
                  trailing: TextButton.icon(
                    onPressed: _fromPhoto,
                    icon: const Icon(Icons.photo_camera_outlined, size: 18),
                    label: Text(tr('Anahtarı fotoğraftan oku')),
                  )),
              Text(tr('Doğru şıkka dokunun; birden çok şık seçerseniz hepsi doğru sayılır. Puan ağırlıklı sorular içindir.'),
                  style: t.textTheme.bodySmall?.copyWith(color: muted)),
              const SizedBox(height: 10),
              for (var i = 0; i < _qs.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          SizedBox(
                            width: 38,
                            child: Text('${i + 1}.',
                                style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontFeatures: tabular,
                                    decoration: _qs[i].cancelled ? TextDecoration.lineThrough : null)),
                          ),
                          Expanded(
                            child: Wrap(spacing: 6, runSpacing: 6, children: [
                              for (var c = 0; c < _exam.choiceCount; c++)
                                ChoiceChip(
                                  label: Text(letter(c), style: const TextStyle(fontWeight: FontWeight.w800)),
                                  showCheckmark: false,
                                  selected: _qs[i].correct.contains(c),
                                  onSelected: _qs[i].cancelled ? null : (_) => _toggle(i, c),
                                ),
                            ]),
                          ),
                        ]),
                        if (_qs[i].correct.length > 1)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 38, top: 6),
                            child: Wrap(spacing: 6, runSpacing: 6, children: [
                              ChoiceChip(
                                label: Text(tr('Biri yeterli')),
                                selected: !_qs[i].multiSelect,
                                onSelected: (_) => setState(() => _qs[i] = _qs[i].copyWith(multiSelect: false)),
                              ),
                              ChoiceChip(
                                label: Text(tr('Hepsi işaretlenmeli')),
                                selected: _qs[i].multiSelect,
                                onSelected: (_) => setState(() => _qs[i] = _qs[i].copyWith(multiSelect: true)),
                              ),
                            ]),
                          ),
                        const SizedBox(height: 8),
                        Row(children: [
                          SizedBox(
                            width: 76,
                            child: TextField(
                              controller: _points[i],
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: InputDecoration(labelText: tr('Puan'), isDense: true),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: bank.outcomeLists.isEmpty
                                ? TextField(
                                    controller: _codes[i],
                                    decoration: InputDecoration(labelText: tr('Kazanım / konu'), isDense: true),
                                  )
                                : SuggestField(controller: _codes[i], label: tr('Kazanım / konu'), options: () => bank.outcomesOf()),
                          ),
                          const SizedBox(width: 4),
                          Column(mainAxisSize: MainAxisSize.min, children: [
                            Switch(
                              value: _qs[i].cancelled,
                              activeThumbColor: NColors.coral,
                              onChanged: (v) => setState(() => _qs[i] = _qs[i].copyWith(cancelled: v)),
                            ),
                            Text(tr('İptal'), style: t.textTheme.labelSmall),
                          ]),
                        ]),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Cevap anahtarını kutuya yazılacak metne çevirir: "ABCDE …", birden çok
/// doğru şık parantezle "(AB)", boş soru "-". Beşerli gruplanır.
String formatKey(List<Set<int>> key) {
  final parts = [
    for (final k in key)
      k.isEmpty
          ? '-'
          : k.length == 1
              ? String.fromCharCode(65 + k.first)
              : '(${(k.toList()..sort()).map((c) => String.fromCharCode(65 + c)).join()})'
  ];
  return [for (var i = 0; i < parts.length; i += 5) parts.sublist(i, i + 5 > parts.length ? parts.length : i + 5).join()].join(' ');
}

/// Kutuya yazılan anahtarın soruları: rakamlar, boşluk ve noktalama atlanır
/// ("1-A 2-B" de olur), "(AB)" bir soruda birden çok doğru şıktır.
List<Set<int>?> _keyTokens(String text) {
  final out = <Set<int>?>[];
  Set<int>? group;
  for (final ch in text.toUpperCase().replaceAll('İ', 'I').split('')) {
    final c = ch.codeUnitAt(0) - 65;
    if (ch == '(') {
      group = {};
    } else if (ch == ')') {
      if (group != null) out.add(group);
      group = null;
    } else if (c >= 0 && c < 26) {
      group != null ? group.add(c) : out.add({c});
    } else if (RegExp(r'[^\x00-\x7F]').hasMatch(ch) && RegExp(r'\p{L}', unicode: true).hasMatch(ch)) {
      out.add(null); // Ç, Ş gibi geçersiz harf
    }
  }
  return out;
}

/// Yazılan anahtardaki soru sayısı.
int keyLength(String text) => _keyTokens(text).length;

/// Yazılan anahtar; soru sayısı [n] değilse ya da şık [choices] dışındaysa null.
List<Set<int>>? parseKey(String text, int n, int choices) {
  final t = _keyTokens(text);
  if (t.length != n) return null;
  final out = <Set<int>>[];
  for (final k in t) {
    if (k == null || k.isEmpty || k.any((c) => c >= choices)) return null;
    out.add(k);
  }
  return out;
}
