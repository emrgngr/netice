import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../core/deneme.dart';
import '../core/models.dart';
import '../core/report.dart';
import '../core/results_link.dart';
import '../core/results_publish.dart';
import '../core/scoring.dart';
import '../core/store.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../reports/results_cards_pdf.dart';
import '../reports/student_bundle.dart' show safeFileName;
import 'report_preview_screen.dart';
import 'section_icons.dart';
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// "Sonuçlarım karekodu": her öğrenciye sonucunu taşıyan şifreli karekod.
/// Sonuç hiçbir sunucuya gitmez; karekodun içindedir ve öğrencinin bildiği
/// anahtarla telefonda ya da neticeoptik.com/sonuc sayfasında açılır.
class ResultsPublishScreen extends StatefulWidget {
  final String examId;
  const ResultsPublishScreen({super.key, required this.examId});

  static Future<void> open(BuildContext context, Exam exam) {
    final store = StoreScope.of(context);
    if (store.resultsOf(exam).every((r) => store.studentById[r.sheet.studentId] == null)) {
      toast(context, tr('Önce kâğıt okutun ve öğrencilerle eşleştirin.'));
      return Future.value();
    }
    return Navigator.of(context).push(MaterialPageRoute(builder: (_) => ResultsPublishScreen(examId: exam.id)));
  }

  @override
  State<ResultsPublishScreen> createState() => _ResultsPublishScreenState();
}

enum _Expiry { week, month, threeMonths, schoolYear, none, custom }

class _ResultsPublishScreenState extends State<ResultsPublishScreen> {
  var _key = ResultKeyType.pin;
  final _shared = TextEditingController();
  final _message = TextEditingController();
  var _expiry = _Expiry.month;
  DateTime? _custom;
  var _opts = const ResultShareOptions();
  var _layout = ResultCardLayout.eight;
  var _pinOnCard = true;

  /// Son üretilen kartlar; seçenekler değişmedikçe yeniden üretilmez (şifreler
  /// önizleme, yazdırma ve kaydetmede aynı kalır).
  String? _cacheKey;
  List<PublishedResult>? _cache;

  @override
  void dispose() {
    _shared.dispose();
    _message.dispose();
    super.dispose();
  }

  Exam? get _exam => StoreScope.of(context).exams.where((e) => e.id == widget.examId).firstOrNull;

  DateTime? get _expires {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return switch (_expiry) {
      _Expiry.week => today.add(const Duration(days: 7)),
      _Expiry.month => today.add(const Duration(days: 30)),
      _Expiry.threeMonths => today.add(const Duration(days: 90)),
      // Kuzey yarım kürede ders yılı haziran sonunda biter; yazın verilen
      // sonuçlar bir sonraki haziranın sonuna kadar açık kalır.
      _Expiry.schoolYear => DateTime(now.month > 6 ? now.year + 1 : now.year, 6, 30),
      _Expiry.none => null,
      _Expiry.custom => _custom ?? today.add(const Duration(days: 30)),
    };
  }

  /// Son [_pairs] çağrısındaki bütün sonuçlar (eşleşmeyen kâğıtlar dahil).
  List<Result>? _allResults;

  List<(Student, Result)> _pairs(AppStore store, Exam exam) {
    final all = _allResults = store.resultsOf(exam);
    final list = [
      for (final r in all)
        if (store.studentById[r.sheet.studentId] case final s?) (s, r),
    ];
    list.sort((a, b) => a.$1.fullName.compareTo(b.$1.fullName));
    return list;
  }

  /// Bu anahtar türünde bilgisi eksik öğrenciler.
  List<Student> _missing(List<(Student, Result)> pairs) => [
        for (final (s, _) in pairs)
          if (_key != ResultKeyType.pin && resultSecretFor(s, _key, shared: _shared.text) == null) s,
      ];

  Future<List<PublishedResult>?> _generate() async {
    final store = StoreScope.of(context);
    final exam = _exam;
    if (exam == null) return null;
    if (_key == ResultKeyType.shared && ResultLink.normalizeSecret(_shared.text).length < 4) {
      toast(context, tr('Ortak şifre en az 4 karakter olmalı.'));
      return null;
    }
    final pairs = _pairs(store, exam);
    final opts = _opts.copyWith(message: _message.text);
    final expires = _expires;
    final key = jsonEncode([
      _key.code,
      _shared.text,
      expires?.toIso8601String(),
      opts.name.index,
      opts.institution,
      opts.className,
      opts.score,
      opts.counts,
      opts.net,
      opts.level,
      opts.rank,
      opts.classAverage,
      opts.sections,
      opts.outcomes,
      opts.answers,
      opts.message,
      [for (final (s, r) in pairs) '${s.id}:${r.score}'],
    ]);
    if (key == _cacheKey && _cache != null) return _cache;
    // Sıra ve sınıf ortalaması sınav raporuyla aynı olsun: öğrencisi
    // eşleşmemiş kâğıtlar da hesaba katılır.
    final results = _allResults ?? [for (final (_, r) in pairs) r];
    final report = ExamReport.build(exam, results);
    final deneme = exam.isMultiSubject ? DenemeReport.build(exam, results) : null;
    final school = store.reportSchool;
    final jobs = <(Map<String, Object?>, ResultKeyType, String, DateTime?)>[];
    final who = <(Student, String?)>[];
    for (final (s, r) in pairs) {
      final pin = _key == ResultKeyType.pin ? ResultLink.randomPin() : null;
      final secret = resultSecretFor(s, _key, pin: pin, shared: _shared.text);
      if (secret == null) continue;
      final payload = buildResultPayload(
          exam: exam,
          result: r,
          student: s,
          report: report,
          deneme: deneme,
          school: school,
          options: opts,
          language: L10n.code);
      jobs.add((payload, _key, secret, expires));
      who.add((s, pin));
    }
    if (jobs.isEmpty) {
      toast(context, tr('Bu anahtar için bilgisi olan öğrenci yok.'));
      return null;
    }
    final progress = ValueNotifier<(int, int)>((0, jobs.length));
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
              GlossyIcon(Icons.qr_code_2_rounded, const Color(0xFF34D399), NColors.deepEmerald, size: 52),
              const SizedBox(height: 14),
              Text(tr('Karekodlar şifreleniyor'), style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(value: v.$2 == 0 ? null : v.$1 / v.$2, minHeight: 8),
              ),
              const SizedBox(height: 8),
              Text(tr('{0} / {1} öğrenci', [v.$1, v.$2])),
            ]),
          ),
        ),
      ),
    );
    try {
      final links = await encodeResultLinks(jobs, onProgress: (a, b) => progress.value = (a, b));
      _cache = [for (var i = 0; i < links.length; i++) PublishedResult(who[i].$1, links[i], who[i].$2)];
      _cacheKey = key;
      return _cache;
    } catch (e) {
      if (mounted) toast(context, tr('Karekodlar hazırlanamadı: {0}', [errorText(e)]));
      return null;
    } finally {
      nav.pop();
    }
  }

  Future<Uint8List?> _pdf() async {
    final items = await _generate();
    final exam = _exam;
    if (items == null || exam == null || !mounted) return null;
    // Çok uzun bağlantı küçük kartta sık karekod olur; bazı telefonlar zor okur.
    final longest = items.fold<int>(0, (m, it) => it.link.length > m ? it.link.length : m);
    if (_layout == ResultCardLayout.eight && longest > 1000) {
      toast(context, tr('Karekodlar çok sık oldu. "Sayfada 4 büyük kart" seçin ya da soru soru veya kazanım bilgisini kapatın.'));
    }
    return buildResultCardsPdf(
      exam: exam,
      items: items,
      keyType: _key,
      school: StoreScope.of(context).reportSchool,
      expires: _expires,
      layout: _layout,
      pinOnCard: _pinOnCard,
    );
  }

  String get _baseName => '${safeFileName(_exam?.name ?? 'sinav')}_sonuclarim';

  Future<void> _preview() async {
    final bytes = await _pdf();
    if (bytes == null || !mounted) return;
    await ReportPreviewScreen.open(context, title: tr('Sonuçlarım kartları'), fileName: '$_baseName.pdf', build: () async => bytes);
  }

  Future<void> _print() async {
    final bytes = await _pdf();
    if (bytes == null) return;
    await Printing.layoutPdf(onLayout: (_) async => bytes, name: '$_baseName.pdf');
  }

  Future<void> _savePdf() async {
    final bytes = await _pdf();
    if (bytes == null) return;
    try {
      final path = await FilePicker.saveFile(fileName: '$_baseName.pdf', bytes: bytes, mimeType: 'application/pdf');
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  /// Bağlantı listesi (CSV): e-postayla ya da kurumun kendi sistemiyle
  /// dağıtmak için. Bağlantı da şifre gibi kişiye özeldir.
  Future<void> _saveList() async {
    final items = await _generate();
    if (items == null) return;
    String cell(String v) => '"${v.replaceAll('"', '""')}"';
    final rows = [
      [tr('Ad soyad'), tr('Numara'), tr('Sınıf'), tr('Bağlantı'), if (_key == ResultKeyType.pin) tr('Şifre')].map(cell).join(','),
      for (final it in items)
        [it.student.fullName, it.student.number, it.student.className, it.link, if (_key == ResultKeyType.pin) it.pin ?? '']
            .map(cell)
            .join(','),
    ];
    final bytes = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(rows.join('\r\n'))]);
    try {
      final path = await FilePicker.saveFile(fileName: '${_baseName}_baglantilar.csv', bytes: bytes, mimeType: 'text/csv');
      if (path != null && mounted) toast(context, tr('Kaydedildi.'));
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  (String, String, int) _keyInfo(ResultKeyType t) => switch (t) {
        ResultKeyType.pin => (tr('Kişisel şifre (6 hane)'), tr('Her öğrenciye ayrı şifre üretilir ve karta basılır. En güvenli seçenek.'), 3),
        ResultKeyType.phone =>
          (tr('Veli telefonunun son 4 hanesi'), tr('Öğrenci listesindeki veli telefonundan alınır. Veli kolayca açar.'), 2),
        ResultKeyType.nationalId =>
          (tr('Kimlik numarasının son 4 hanesi'), tr('Öğrenci listesindeki kimlik numarasından alınır.'), 2),
        ResultKeyType.number => (tr('Okul numarası'), tr('Öğrenci zaten bilir; ama sınıf arkadaşları da bilebilir.'), 1),
        ResultKeyType.shared =>
          (tr('Sınıfa ortak şifre'), tr('Sınıfa söylediğiniz tek şifre. Kart kimin elindeyse o açar.'), 1),
      };

  String _expiryLabel(_Expiry e) => switch (e) {
        _Expiry.week => tr('7 gün'),
        _Expiry.month => tr('30 gün'),
        _Expiry.threeMonths => tr('3 ay'),
        _Expiry.schoolYear => tr('Ders yılı sonuna kadar'),
        _Expiry.none => tr('Süresiz'),
        _Expiry.custom => _custom == null ? tr('Tarih seç') : L10n.date(_custom!),
      };

  String _nameLabel(ResultNameStyle s) => switch (s) {
        ResultNameStyle.firstInitial => tr('Ad ve soyadın baş harfi'),
        ResultNameStyle.firstOnly => tr('Yalnız ad'),
        ResultNameStyle.full => tr('Ad soyad'),
        ResultNameStyle.none => tr('Ad yazılmasın'),
      };

  String _layoutLabel(ResultCardLayout l) => switch (l) {
        ResultCardLayout.eight => tr('Sayfada 8 kart'),
        ResultCardLayout.four => tr('Sayfada 4 büyük kart'),
        ResultCardLayout.single => tr('Her öğrenciye bir sayfa'),
      };

  @override
  Widget build(BuildContext context) {
    final exam = _exam;
    if (exam == null) return const Scaffold();
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final pairs = _pairs(store, exam);
    final missing = _missing(pairs);
    final count = pairs.length - missing.length;
    final o = _opts;

    Widget section(String title, List<Widget> children) => Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(title, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              ...children,
            ]),
          ),
        );

    Widget toggle(String label, bool v, ResultShareOptions Function(bool) set, {String? sub}) => SwitchListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          title: Text(label),
          subtitle: sub == null ? null : Text(sub),
          value: v,
          onChanged: (x) => setState(() => _opts = set(x)),
        );

    Widget strength(int n) => Row(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < 3; i++)
            Container(
              width: 14,
              height: 5,
              margin: const EdgeInsets.only(left: 3),
              decoration: BoxDecoration(
                color: i < n ? const Color(0xFF10B981) : t.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ]);

    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sonuçlarım karekodu'), maxLines: 2)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: [
          Card(
            color: t.colorScheme.secondaryContainer,
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.lock_outline_rounded, color: t.colorScheme.onSecondaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    tr('Her öğrenci kendi sonucunu taşıyan bir karekod alır. Sonuç hiçbir sunucuya gönderilmez: karekodun içinde şifreli durur ve yalnız öğrencinin bildiği anahtarla telefonda ya da neticeoptik.com/sonuc sayfasında açılır. Hesap ve internet bağlantısı gerekmez. Verilen karekod geri alınamaz; süre dolunca açılmaz.'),
                    style: TextStyle(color: t.colorScheme.onSecondaryContainer),
                  ),
                ),
              ]),
            ),
          ),
          section(tr('Öğrenci sonucu neyle açsın?'), [
            RadioGroup<ResultKeyType>(
              groupValue: _key,
              onChanged: (v) => setState(() => _key = v ?? _key),
              child: Column(children: [
                for (final k in ResultKeyType.values)
                  RadioListTile<ResultKeyType>(
                    contentPadding: EdgeInsets.zero,
                    value: k,
                    title: Row(children: [Expanded(child: Text(_keyInfo(k).$1)), strength(_keyInfo(k).$3)]),
                    subtitle: Text(_keyInfo(k).$2),
                  ),
              ]),
            ),
            if (_key == ResultKeyType.shared)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: TextField(
                  controller: _shared,
                  decoration: InputDecoration(labelText: tr('Ortak şifre'), helperText: tr('En az 4 karakter; sınıfa sözlü söyleyin.')),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            if (_key == ResultKeyType.pin)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(tr('Şifre kartın üzerinde yazsın')),
                subtitle: Text(tr('Kapatırsanız şifreler en sonda yalnız size ait bir listede çıkar; öğrenciye siz söylersiniz.')),
                value: _pinOnCard,
                onChanged: (v) => setState(() => _pinOnCard = v),
              ),
            if (missing.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  tr('{0} öğrencinin bu bilgisi eksik; onlara karekod hazırlanmaz: {1}',
                      [missing.length, missing.take(6).map((s) => s.fullName).join(', ')]),
                  style: TextStyle(color: t.colorScheme.error),
                ),
              ),
          ]),
          section(tr('Ne kadar süre açılsın?'), [
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in _Expiry.values)
                ChoiceChip(
                  label: Text(_expiryLabel(e)),
                  selected: _expiry == e,
                  onSelected: (_) async {
                    if (e == _Expiry.custom) {
                      final now = DateTime.now();
                      final d = await showDatePicker(
                        context: context,
                        firstDate: now,
                        lastDate: DateTime(now.year + 5),
                        initialDate: _custom ?? now.add(const Duration(days: 30)),
                      );
                      if (d == null) return;
                      _custom = d;
                    }
                    setState(() => _expiry = e);
                  },
                ),
            ]),
            const SizedBox(height: 6),
            Text(
              _expires == null ? tr('Süre sınırı yok.') : tr('{0} gününün sonuna kadar açılır.', [L10n.date(_expires!)]),
              style: t.textTheme.bodySmall,
            ),
          ]),
          section(tr('Ad nasıl görünsün?'), [
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in ResultNameStyle.values)
                ChoiceChip(
                  label: Text(_nameLabel(s)),
                  selected: o.name == s,
                  onSelected: (_) => setState(() => _opts = o.copyWith(name: s)),
                ),
            ]),
            const SizedBox(height: 6),
            Text(tr('Karttaki tam ad yalnız kâğıtta kalır; açılan sayfada bu seçim görünür.'), style: t.textTheme.bodySmall),
          ]),
          section(tr('Sonuçlarım\'da ne görünsün?'), [
            toggle(tr('Kurum adı'), o.institution, (v) => o.copyWith(institution: v)),
            toggle(tr('Sınıf / şube'), o.className, (v) => o.copyWith(className: v)),
            toggle(tr('Puan'), o.score, (v) => o.copyWith(score: v)),
            toggle(tr('Doğru, yanlış, boş'), o.counts, (v) => o.copyWith(counts: v)),
            toggle(tr('Net'), o.net, (v) => o.copyWith(net: v)),
            toggle(tr('Başarı düzeyi / not'), o.level, (v) => o.copyWith(level: v)),
            toggle(tr('Sınıftaki sırası'), o.rank, (v) => o.copyWith(rank: v)),
            toggle(tr('Sınıf ortalaması'), o.classAverage, (v) => o.copyWith(classAverage: v)),
            if (exam.isMultiSubject) toggle(tr('Ders ders sonuçlar'), o.sections, (v) => o.copyWith(sections: v)),
            toggle(tr('Kazanım / konu başarısı'), o.outcomes, (v) => o.copyWith(outcomes: v)),
            toggle(tr('Soru soru doğru ve yanlışlar'), o.answers, (v) => o.copyWith(answers: v)),
            const SizedBox(height: 6),
            TextField(
              controller: _message,
              maxLength: 160,
              maxLines: 2,
              decoration: InputDecoration(labelText: tr('Herkese kısa not (isteğe bağlı)')),
            ),
          ]),
          section(tr('Kart düzeni'), [
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final l in ResultCardLayout.values)
                ChoiceChip(
                  label: Text(_layoutLabel(l)),
                  selected: _layout == l,
                  onSelected: (_) => setState(() => _layout = l),
                ),
            ]),
          ]),
          Text(tr('{0} öğrenciye karekod hazırlanacak.', [count]), style: t.textTheme.titleSmall),
        ],
      ),
      bottomNavigationBar: AdBottomBar(page: AdPage.publish, child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
            FilledButton.icon(onPressed: count == 0 ? null : _preview, icon: const Icon(Icons.visibility_outlined), label: Text(tr('Önizle'))),
            OutlinedButton.icon(onPressed: count == 0 ? null : _print, icon: const Icon(Icons.print_outlined), label: Text(tr('Yazdır'))),
            OutlinedButton.icon(onPressed: count == 0 ? null : _savePdf, icon: const Icon(Icons.save_alt_rounded), label: Text(tr('PDF kaydet'))),
            OutlinedButton.icon(
                onPressed: count == 0 ? null : _saveList, icon: const Icon(Icons.table_view_outlined), label: Text(tr('Bağlantı listesi'))),
          ]),
        ),
      )),
    );
  }
}
