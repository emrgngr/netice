import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/deneme.dart';
import '../core/models.dart';
import '../core/report.dart';
import '../core/result_codes.dart';
import '../core/results_publish.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../reports/result_slips_pdf.dart';
import '../reports/student_bundle.dart' show safeFileName;
import 'report_preview_screen.dart';
import 'results_inbox_screen.dart' show ResultView, resultNumber;
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Akıllı telefon kullanılmayan kurumlar için sonuç dağıtımı: kişisel sonuç
/// kodları, kapalı sonuç fişi, adsız kodlu ilan listesi, kurum bilgisayarında
/// Sonuç köşesi ve akıllı tahta modu. Hepsi bu cihazda çalışır; internet,
/// hesap ve sunucu yoktur.
class OfflineResultsScreen extends StatefulWidget {
  final String examId;
  const OfflineResultsScreen({super.key, required this.examId});

  static Future<void> open(BuildContext context, Exam exam) {
    final store = StoreScope.of(context);
    if (store.resultsOf(exam).every((r) => store.studentById[r.sheet.studentId] == null)) {
      toast(context, tr('Önce kâğıt okutun ve öğrencilerle eşleştirin.'));
      return Future.value();
    }
    return Navigator.of(context).push(MaterialPageRoute(builder: (_) => OfflineResultsScreen(examId: exam.id)));
  }

  @override
  State<OfflineResultsScreen> createState() => _OfflineResultsScreenState();
}

class _OfflineResultsScreenState extends State<OfflineResultsScreen> {
  var _opts = const ResultShareOptions(name: ResultNameStyle.firstInitial);
  var _slipCode = true;
  var _listLandscape = false;
  var _kioskSeconds = 60;
  var _boardSeconds = 15;
  final _pin = TextEditingController();

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Exam? get _exam => StoreScope.of(context).exams.where((e) => e.id == widget.examId).firstOrNull;

  Future<List<SlipItem>> _items() async {
    final store = StoreScope.of(context);
    final exam = _exam!;
    // Sıra ve sınıf ortalaması sınav raporuyla aynı olsun: öğrencisi
    // eşleşmemiş kâğıtlar da hesaba katılır.
    final results = store.resultsOf(exam);
    final pairs = [
      for (final r in results)
        if (store.studentById[r.sheet.studentId] case final s?) (s, r),
    ]..sort((a, b) => a.$1.fullName.compareTo(b.$1.fullName));
    final report = ExamReport.build(exam, results);
    final deneme = exam.isMultiSubject ? DenemeReport.build(exam, results) : null;
    final codes = await ResultCodes.instance.codesFor(exam.id, [for (final (s, _) in pairs) s.id]);
    return [
      for (final (s, r) in pairs)
        SlipItem(
          s,
          codes[s.id]!,
          buildResultPayload(
              exam: exam,
              result: r,
              student: s,
              report: report,
              deneme: deneme,
              school: store.reportSchool,
              options: _opts,
              language: L10n.code),
        ),
    ];
  }

  String get _base => safeFileName(_exam?.name ?? 'sinav');

  Future<void> _pdf(String title, String file, Future<Uint8List> Function(List<SlipItem>) make) async {
    final items = await _items();
    if (!mounted) return;
    await ReportPreviewScreen.open(context, title: title, fileName: '${_base}_$file.pdf', build: () => make(items));
  }

  Future<void> _kiosk({required bool board}) async {
    final items = await _items();
    if (!mounted) return;
    final exam = _exam!;
    await Navigator.of(context).push(MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => ResultKioskScreen(
        title: board ? tr('Akıllı tahta') : tr('Sonuç köşesi'),
        examTitle: '${exam.name} · ${exam.className}',
        items: items,
        seconds: board ? _boardSeconds : _kioskSeconds,
        board: board,
        exitPin: _pin.text.trim(),
      ),
    ));
  }

  Future<void> _classBoard() async {
    final items = await _items();
    if (!mounted) return;
    final exam = _exam!;
    await Navigator.of(context).push(MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => ClassBoardScreen(exam: exam, items: items, exitPin: _pin.text.trim()),
    ));
  }

  Future<void> _resetCodes() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Sonuç kodları yenilensin mi?')),
        content: Text(tr('Dağıttığınız kod kartları ve fişlerdeki kodlar artık çalışmaz. Yeni kartları yeniden basmanız gerekir.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Yenile'))),
        ],
      ),
    );
    if (ok != true) return;
    await ResultCodes.instance.reset(widget.examId);
    if (mounted) toast(context, tr('Sonuç kodları yenilendi.'));
  }

  Future<void> _saveCodesCsv() async {
    final items = await _items();
    String cell(String v) => '"${v.replaceAll('"', '""')}"';
    final rows = [
      [tr('Ad soyad'), tr('Numara'), tr('Sınıf'), tr('Sonuç kodu')].map(cell).join(','),
      for (final it in items) [it.student.fullName, it.student.number, it.student.className, ResultCodes.pretty(it.code)].map(cell).join(','),
    ];
    try {
      await FilePicker.saveFile(
          fileName: '${_base}_sonuc_kodlari.csv',
          bytes: Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(rows.join('\r\n'))]),
          mimeType: 'text/csv');
    } catch (_) {
      if (mounted) toast(context, tr('Kaydedilemedi.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final exam = _exam;
    if (exam == null) return const Scaffold();
    final t = Theme.of(context);
    final school = StoreScope.of(context).reportSchool;
    final o = _opts;

    Widget tile(IconData icon, Color color, String title, String sub, VoidCallback onTap, {Widget? extra}) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
                  child: Icon(icon, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(sub, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                    ?extra,
                  ]),
                ),
                const Icon(Icons.chevron_right_rounded),
              ]),
            ),
          ),
        );

    Widget toggle(String label, bool v, ResultShareOptions Function(bool) set) => SwitchListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          title: Text(label),
          value: v,
          onChanged: (x) => setState(() => _opts = set(x)),
        );

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.offline),
      appBar: AppBar(title: FitText(tr('Telefonsuz sonuç dağıtımı'), maxLines: 2)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 32), children: [
        Card(
          color: t.colorScheme.secondaryContainer,
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              tr('Askerî okul, polis ve jandarma okulları gibi öğrencilerin telefon kullanmadığı kurumlar için. Her öğrenciye bu sınava özel bir sonuç kodu verilir. Öğrenci sonucunu kurum bilgisayarındaki Sonuç köşesinde ya da akıllı tahtada bu kodla görür, ya da kapalı fişle alır. Her şey bu bilgisayarda çalışır; internet ve sunucu gerekmez.'),
              style: TextStyle(color: t.colorScheme.onSecondaryContainer),
            ),
          ),
        ),
        Text(tr('Dağıtım yolları'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        tile(Icons.badge_outlined, const Color(0xFF6C7FD8), tr('Kod kartları'),
            tr('Her öğrenciye adıyla birlikte sonuç kodu; kesip elden verin.'),
            () => _pdf(tr('Kod kartları'), 'sonuc_kodlari', (i) => buildCodeCardsPdf(exam: exam, items: i, school: school))),
        tile(Icons.mark_email_unread_outlined, const Color(0xFFEF6C4D), tr('Kapalı sonuç fişi'),
            tr('Adı dışta kalır, sonuç içeride; katlayıp kenarlarından yapıştırın.'),
            () => _pdf(tr('Kapalı sonuç fişi'), 'kapali_fis',
                (i) => buildSealedSlipsPdf(exam: exam, items: i, school: school, showCode: _slipCode)),
            extra: Row(children: [
              Expanded(child: Text(tr('Fişte sonuç kodu da yazsın'), style: t.textTheme.bodySmall)),
              Switch(value: _slipCode, onChanged: (v) => setState(() => _slipCode = v)),
            ])),
        tile(Icons.format_list_numbered_rounded, const Color(0xFF0EA5E9), tr('Kodlu ilan listesi'),
            tr('Adsız liste: yalnız kodun son 4 karakteri. Panoya asın ya da projeksiyonda gösterin.'),
            () => _pdf(tr('Kodlu ilan listesi'), 'kodlu_liste',
                (i) => buildCodedListPdf(exam: exam, items: i, school: school, landscape: _listLandscape)),
            extra: Row(children: [
              Expanded(child: Text(tr('Yatay sayfa'), style: t.textTheme.bodySmall)),
              Switch(value: _listLandscape, onChanged: (v) => setState(() => _listLandscape = v)),
            ])),
        tile(Icons.desktop_windows_outlined, const Color(0xFF059669), tr('Sonuç köşesi'),
            tr('Kurum bilgisayarı tam ekran açılır; öğrenci kodunu yazar, sonucu görür, ekran kendiliğinden kapanır.'),
            () => _kiosk(board: false),
            extra: _seconds(_kioskSeconds, [30, 60, 90, 120], (v) => setState(() => _kioskSeconds = v))),
        tile(Icons.co_present_outlined, const Color(0xFF8B5CF6), tr('Akıllı tahta: sırayla bireysel'),
            tr('Klavye alt yarıda, kod gizli yazılır; sonuç bulanık görünür, öğrenci basılı tutunca okunur.'),
            () => _kiosk(board: true),
            extra: _seconds(_boardSeconds, [10, 15, 20, 30], (v) => setState(() => _boardSeconds = v))),
        tile(Icons.leaderboard_outlined, const Color(0xFF14B8A6), tr('Akıllı tahta: sınıf görünümü'),
            tr('İsimsiz: kodun son 4 karakteriyle puanlar, soru soru başarı ve puan dağılımı.'), _classBoard),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Ekranda ve fişte ne görünsün?'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              toggle(tr('Puan'), o.score, (v) => o.copyWith(score: v)),
              toggle(tr('Doğru, yanlış, boş'), o.counts, (v) => o.copyWith(counts: v)),
              toggle(tr('Net'), o.net, (v) => o.copyWith(net: v)),
              toggle(tr('Başarı düzeyi / not'), o.level, (v) => o.copyWith(level: v)),
              toggle(tr('Sınıftaki sırası'), o.rank, (v) => o.copyWith(rank: v)),
              toggle(tr('Sınıf ortalaması'), o.classAverage, (v) => o.copyWith(classAverage: v)),
              if (exam.isMultiSubject) toggle(tr('Ders ders sonuçlar'), o.sections, (v) => o.copyWith(sections: v)),
              toggle(tr('Kazanım / konu başarısı'), o.outcomes, (v) => o.copyWith(outcomes: v)),
              toggle(tr('Soru soru doğru ve yanlışlar'), o.answers, (v) => o.copyWith(answers: v)),
              toggle(tr('Ekranda adın baş harfleri görünsün'), o.name != ResultNameStyle.none,
                  (v) => o.copyWith(name: v ? ResultNameStyle.firstInitial : ResultNameStyle.none)),
              const SizedBox(height: 6),
              TextField(
                controller: _pin,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 8,
                decoration: InputDecoration(
                  labelText: tr('Eğitmen şifresi (tam ekrandan çıkmak için)'),
                  helperText: tr('Boş bırakırsanız çıkış için şifre sorulmaz.'),
                ),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          OutlinedButton.icon(onPressed: _saveCodesCsv, icon: const Icon(Icons.table_view_outlined), label: Text(tr('Kod listesi (Excel)'))),
          OutlinedButton.icon(onPressed: _resetCodes, icon: const Icon(Icons.refresh_rounded), label: Text(tr('Kodları yenile'))),
        ]),
      ]),
    );
  }

  Widget _seconds(int value, List<int> options, ValueChanged<int> onChanged) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Wrap(spacing: 6, runSpacing: 6, children: [
          for (final s in options)
            ChoiceChip(
              visualDensity: VisualDensity.compact,
              label: Text(tr('{0} sn', [s])),
              selected: value == s,
              onSelected: (_) => onChanged(s),
            ),
        ]),
      );
}

/// Tam ekrandan çıkışta eğitmen şifresini sorar.
Future<bool> _askExit(BuildContext context, String pin) async {
  if (pin.isEmpty) return true;
  final c = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(tr('Eğitmen şifresi')),
      content: TextField(
        controller: c,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        onSubmitted: (_) => Navigator.pop(ctx, c.text.trim() == pin),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim() == pin), child: Text(tr('Çık'))),
      ],
    ),
  );
  c.dispose();
  return ok ?? false;
}

/// Tam ekran kabuğu: telefonda/tablette sistem çubuklarını gizler, geri tuşunu
/// eğitmen şifresine bağlar.
class _FullScreen extends StatefulWidget {
  final String exitPin;
  final Widget child;
  const _FullScreen({required this.exitPin, required this.child});

  @override
  State<_FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<_FullScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  Future<void> _exit() async {
    if (await _askExit(context, widget.exitPin) && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _exit();
        },
        child: Stack(children: [
          widget.child,
          Positioned(
            top: 8,
            right: 8,
            child: SafeArea(
              child: IconButton(
                tooltip: tr('Çık'),
                onPressed: _exit,
                icon: const Icon(Icons.lock_outline_rounded, color: Colors.white54),
              ),
            ),
          ),
        ]),
      );
}

const _kioskBg = Color(0xFF0A1128);

/// Sonuç köşesi ve akıllı tahtada sırayla bireysel gösterim.
class ResultKioskScreen extends StatefulWidget {
  final String title;
  final String examTitle;
  final List<SlipItem> items;
  final int seconds;

  /// Akıllı tahta: klavye alt yarıda, sonuç bulanık; basılı tutunca okunur.
  final bool board;
  final String exitPin;
  const ResultKioskScreen({
    super.key,
    required this.title,
    required this.examTitle,
    required this.items,
    required this.seconds,
    required this.board,
    required this.exitPin,
  });

  @override
  State<ResultKioskScreen> createState() => _ResultKioskScreenState();
}

class _ResultKioskScreenState extends State<ResultKioskScreen> {
  late final Map<String, SlipItem> _byCode = {for (final it in widget.items) ResultCodes.normalize(it.code): it};
  final _focus = FocusNode();
  var _code = '';
  var _error = '';
  var _wrong = 0;
  DateTime? _lockUntil;
  SlipItem? _shown;
  var _left = 0;
  var _reveal = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _focus.dispose();
    super.dispose();
  }

  void _type(String ch) {
    if (_shown != null) return;
    final lock = _lockUntil;
    if (lock != null && DateTime.now().isBefore(lock)) return;
    setState(() {
      _error = '';
      if (ch == '⌫') {
        if (_code.isNotEmpty) _code = _code.substring(0, _code.length - 1);
      } else if (_code.length < 8) {
        _code += ch;
      }
    });
    if (_code.length == 8) _submit();
  }

  void _submit() {
    final it = _byCode[_code];
    if (it == null) {
      _wrong++;
      setState(() {
        _code = '';
        _error = tr('Kod bulunamadı. Kartınızdaki kodu yeniden yazın.');
        if (_wrong % 5 == 0) {
          _lockUntil = DateTime.now().add(const Duration(seconds: 30));
          _error = tr('Çok fazla yanlış deneme. 30 saniye bekleyin.');
        }
      });
      return;
    }
    _wrong = 0;
    setState(() {
      _shown = it;
      _code = '';
      _left = widget.seconds;
      _reveal = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _left--);
      if (_left <= 0) _close();
    });
  }

  void _close() {
    _timer?.cancel();
    setState(() {
      _shown = null;
      _reveal = false;
    });
    _focus.requestFocus();
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    if (e.logicalKey == LogicalKeyboardKey.backspace) {
      _type('⌫');
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.escape && _shown != null) {
      _close();
      return KeyEventResult.handled;
    }
    final ch = ResultCodes.normalize(e.character ?? '');
    if (ch.length == 1 && ResultCodes.alphabet.contains(ch)) {
      _type(ch);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _keyboard(double maxWidth) {
    const rows = ['ABCDEFGHJK', 'MNPQRSTVWX', 'YZ23456789'];
    final key = (maxWidth / 11).clamp(36.0, 86.0);
    Widget btn(String ch, {double w = 1}) => Padding(
          padding: const EdgeInsets.all(3),
          child: SizedBox(
            width: key * w,
            height: key * 0.9,
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor: const Color(0xFF1A3329),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => _type(ch),
              child: ch == '⌫'
                  ? Icon(Icons.backspace_outlined, size: key * 0.36)
                  : Text(ch, style: TextStyle(fontSize: key * 0.36, fontWeight: FontWeight.w700)),
            ),
          ),
        );
    return Column(mainAxisSize: MainAxisSize.min, children: [
      for (final r in rows) Row(mainAxisSize: MainAxisSize.min, children: [for (final c in r.split('')) btn(c)]),
      Row(mainAxisSize: MainAxisSize.min, children: [btn('⌫', w: 2)]),
    ]);
  }

  Widget _entry(BoxConstraints c) {
    final t = Theme.of(context);
    final masked = widget.board;
    final slots = Row(mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < 8; i++) ...[
        if (i == 4) const Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Text('–', style: TextStyle(color: Colors.white54, fontSize: 28))),
        Container(
          width: 44,
          height: 56,
          margin: const EdgeInsets.all(3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF111B38),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: i == _code.length ? const Color(0xFF10B981) : const Color(0xFF23305A), width: 2),
          ),
          child: Text(
            i < _code.length ? (masked ? '●' : _code[i]) : '',
            style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    ]);
    final head = Column(mainAxisSize: MainAxisSize.min, children: [
      Text(widget.title, style: t.textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(widget.examTitle, style: const TextStyle(color: Color(0xFFAEB9D6), fontSize: 16)),
      const SizedBox(height: 24),
      Text(tr('Kartınızdaki 8 karakterlik sonuç kodunu yazın'), style: const TextStyle(color: Colors.white, fontSize: 18)),
      const SizedBox(height: 12),
      FittedBox(child: slots),
      SizedBox(
        height: 36,
        child: Center(child: Text(_error, style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 16, fontWeight: FontWeight.w600))),
      ),
    ]);
    final kb = FittedBox(child: _keyboard(c.maxWidth));
    if (widget.board) {
      // Tahtada klavye alt yarıda: boyu kısa öğrenci de yetişir.
      return Column(children: [
        Expanded(child: Center(child: SingleChildScrollView(child: head))),
        SizedBox(height: c.maxHeight * 0.45, child: Center(child: kb)),
      ]);
    }
    return Center(child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [head, const SizedBox(height: 8), kb])));
  }

  Widget _result(BoxConstraints c) {
    final it = _shown!;
    final card = Container(
      constraints: const BoxConstraints(maxWidth: 760),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Theme(data: NTheme.light(), child: ResultView(data: it.data)),
    );
    final timer = Column(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: 320,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: _left / widget.seconds,
            minHeight: 8,
            color: const Color(0xFF10B981),
            backgroundColor: const Color(0xFF23305A),
          ),
        ),
      ),
      const SizedBox(height: 6),
      Text(tr('{0} saniye sonra kapanır', [_left]), style: const TextStyle(color: Color(0xFFAEB9D6))),
      const SizedBox(height: 10),
      FilledButton.icon(
        onPressed: _close,
        icon: const Icon(Icons.close_rounded),
        label: Text(tr('Kapat')),
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF059669), foregroundColor: Colors.white),
      ),
    ]);
    if (!widget.board) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
        child: Column(children: [Center(child: card), const SizedBox(height: 18), timer]),
      );
    }
    // Tahta: sonuç bulanık; öğrenci basılı tuttukça alt köşede okunur.
    return Column(children: [
      const SizedBox(height: 48),
      Text(tr('Sonucunuzu görmek için aşağıdaki alanı basılı tutun'),
          textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
      const Spacer(),
      Align(
        alignment: AlignmentDirectional.bottomEnd,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTapDown: (_) => setState(() => _reveal = true),
            onTapUp: (_) => setState(() => _reveal = false),
            onTapCancel: () => setState(() => _reveal = false),
            onLongPressEnd: (_) => setState(() => _reveal = false),
            onLongPress: () {},
            child: SizedBox(
              width: (c.maxWidth * 0.42).clamp(300.0, 560.0),
              height: c.maxHeight * 0.55,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: ImageFiltered(
                  enabled: !_reveal,
                  imageFilter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: SingleChildScrollView(physics: const NeverScrollableScrollPhysics(), child: card),
                ),
              ),
            ),
          ),
        ),
      ),
      timer,
      const SizedBox(height: 16),
    ]);
  }

  @override
  Widget build(BuildContext context) => _FullScreen(
        exitPin: widget.exitPin,
        child: Scaffold(
          backgroundColor: _kioskBg,
          body: Focus(
            focusNode: _focus,
            autofocus: true,
            onKeyEvent: _onKey,
            child: SafeArea(
              child: LayoutBuilder(builder: (ctx, c) => _shown == null ? _entry(c) : _result(c)),
            ),
          ),
        ),
      );
}

/// Akıllı tahta sınıf görünümü: isimsiz, kodun son 4 karakteriyle.
class ClassBoardScreen extends StatelessWidget {
  final Exam exam;
  final List<SlipItem> items;
  final String exitPin;
  const ClassBoardScreen({super.key, required this.exam, required this.items, required this.exitPin});

  @override
  Widget build(BuildContext context) {
    final sorted = [...items]..sort((a, b) => ResultCodes.tail(a.code).compareTo(ResultCodes.tail(b.code)));
    final qLen = items.fold<int>(0, (m, it) => ((it.data['q'] as String?)?.length ?? 0) > m ? (it.data['q'] as String).length : m);
    final rates = <double?>[
      for (var i = 0; i < qLen; i++)
        () {
          var c = 0, n = 0;
          for (final it in items) {
            final q = it.data['q'] as String?;
            if (q == null || i >= q.length || q[i] == 'x') continue;
            n++;
            if (q[i] == '+') c++;
          }
          return n == 0 ? null : c / n;
        }(),
    ];
    final max = (items.firstOrNull?.data['m'] as num?)?.toDouble() ?? 100;
    final hist = List<int>.filled(10, 0);
    for (final it in items) {
      final p = it.data['p'];
      if (p is num && max > 0) hist[((p / max) * 10).floor().clamp(0, 9)]++;
    }
    const fg = Colors.white;
    const muted = Color(0xFFAEB9D6);
    const panel = Color(0xFF111B38);
    Widget box(String title, Widget child) => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(title, style: const TextStyle(color: fg, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Expanded(child: child),
          ]),
        );
    final table = ListView(children: [
      for (final it in sorted)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF23305A)))),
          child: Row(children: [
            Expanded(
              child: Text('•••• ${ResultCodes.tail(it.code)}',
                  style: const TextStyle(color: fg, fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: 2, fontFeatures: [FontFeature.tabularFigures()])),
            ),
            if (it.data['nt'] is num)
              SizedBox(width: 90, child: Text(resultNumber(it.data['nt']), textAlign: TextAlign.end, style: const TextStyle(color: muted, fontSize: 18))),
            if (it.data['p'] is num)
              SizedBox(
                width: 100,
                child: Text(resultNumber(it.data['p']),
                    textAlign: TextAlign.end, style: const TextStyle(color: fg, fontSize: 24, fontWeight: FontWeight.w800)),
              ),
          ]),
        ),
    ]);
    final questions = LayoutBuilder(builder: (ctx, c) {
      if (rates.isEmpty) return Center(child: Text(tr('Soru soru bilgisi kapalı.'), style: const TextStyle(color: muted)));
      final w = (c.maxWidth / rates.length).clamp(8.0, 48.0);
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var i = 0; i < rates.length; i++)
            SizedBox(
              width: w,
              child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                if (rates[i] != null) Text('${(rates[i]! * 100).round()}', style: TextStyle(color: muted, fontSize: (w * 0.32).clamp(8, 13))),
                Container(
                  height: (c.maxHeight - 44) * (rates[i] ?? 0),
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: rates[i] == null
                        ? Colors.transparent
                        : rates[i]! >= 0.7
                            ? const Color(0xFF10B981)
                            : rates[i]! >= 0.4
                                ? const Color(0xFFF2B33D)
                                : const Color(0xFFE8613C),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ),
                const SizedBox(height: 4),
                Text('${i + 1}', style: TextStyle(color: fg, fontSize: (w * 0.36).clamp(8, 14))),
              ]),
            ),
        ]),
      );
    });
    final top = hist.fold<int>(0, (m, v) => v > m ? v : m);
    final histogram = LayoutBuilder(builder: (ctx, c) => Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var i = 0; i < 10; i++)
            Expanded(
              child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                Text('${hist[i]}', style: const TextStyle(color: fg, fontSize: 14)),
                Container(
                  height: top == 0 ? 0 : (c.maxHeight - 44) * hist[i] / top,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: const BoxDecoration(color: Color(0xFF6C7FD8), borderRadius: BorderRadius.vertical(top: Radius.circular(4))),
                ),
                const SizedBox(height: 4),
                Text('${i * 10}', style: const TextStyle(color: muted, fontSize: 12)),
              ]),
            ),
        ]));
    return _FullScreen(
      exitPin: exitPin,
      child: Scaffold(
        backgroundColor: _kioskBg,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 56, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${exam.name} · ${exam.className}', style: const TextStyle(color: fg, fontSize: 28, fontWeight: FontWeight.w800)),
              Text(tr('İsimsiz sınıf görünümü: kendi sonucunuzu kodunuzun son 4 karakteriyle bulun.'),
                  style: const TextStyle(color: muted, fontSize: 16)),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(builder: (ctx, c) {
                  final wide = c.maxWidth > 900;
                  final left = box(tr('Sonuçlar'), table);
                  final right = Column(children: [
                    Expanded(child: box(tr('Soru soru sınıf başarısı (%)'), questions)),
                    const SizedBox(height: 16),
                    Expanded(child: box(tr('Puan dağılımı (%)'), histogram)),
                  ]);
                  return wide
                      ? Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          SizedBox(width: c.maxWidth * 0.36, child: left),
                          const SizedBox(width: 16),
                          Expanded(child: right),
                        ])
                      : Column(children: [Expanded(child: left), const SizedBox(height: 16), Expanded(flex: 2, child: right)]);
                }),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
