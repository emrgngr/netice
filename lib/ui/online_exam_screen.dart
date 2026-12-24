import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../bank/bank_store.dart';
import '../bank/online_items.dart';
import '../core/models.dart';
import '../core/online_exam.dart';
import '../core/online_exam_server.dart';
import '../core/scoring.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'ad_slot.dart' show AdQr;
import 'service_cards.dart' show RoundedPanel;
import 'illustrations.dart';
import 'theme.dart';
import 'widgets.dart';
import 'sheet.dart';

/// Ekrandan sınav (kâğıtsız): öğretmen ayarları seçer, sınıfı açar, öğrenciler
/// karekodla tarayıcıdan girer; canlı panoda izlenir, teslim edilenler sınavın
/// kâğıtlarına "Ekran" olarak eklenir.
class OnlineExamScreen extends StatefulWidget {
  final String examId;

  /// Yalnız önizleme görüntüleri için: sunucu açmadan hazır oturum ve adres.
  @visibleForTesting
  final OnlineExamSession? debugSession;
  @visibleForTesting
  final String? debugUrl;
  @visibleForTesting
  final bool debugBoard;

  const OnlineExamScreen({super.key, required this.examId, this.debugSession, this.debugUrl, this.debugBoard = false});

  static Future<void> open(BuildContext context, Exam exam) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => OnlineExamScreen(examId: exam.id)));

  @override
  State<OnlineExamScreen> createState() => _OnlineExamScreenState();
}

class _OnlineExamScreenState extends State<OnlineExamScreen> {
  OnlineExamSettings _settings = const OnlineExamSettings();
  OnlineExamSession? _session;
  OnlineExamServer? _server;
  List<Uint8List> _pages = const [];
  String? _pdfName;
  bool _loadingPdf = false;
  bool _starting = false;
  bool _board = false;
  String? _error;
  Timer? _tick;
  final _saved = <String>{};

  @override
  void initState() {
    super.initState();
    _session = widget.debugSession;
    _session?.addListener(_changed);
    _board = widget.debugBoard;
  }

  List<String> get _urls => widget.debugUrl != null ? [widget.debugUrl!] : (_server?.urls ?? const []);
  String? get _qrUrl => widget.debugUrl != null ? '${widget.debugUrl}/?k=${_session?.roomCode}' : _server?.qrUrl;

  @override
  void dispose() {
    _tick?.cancel();
    _server?.stop();
    _session?.dispose();
    super.dispose();
  }

  Exam? _exam(BuildContext context) =>
      StoreScope.of(context).exams.where((e) => e.id == widget.examId).firstOrNull;

  Future<void> _pickPdf() async {
    final r = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
    final f = r.firstOrNull;
    if (f == null || !mounted) return;
    final data = await f.readAsBytes();
    setState(() => _loadingPdf = true);
    final pages = <Uint8List>[];
    try {
      await for (final p in Printing.raster(data, dpi: 110)) {
        pages.add(await p.toPng());
      }
    } catch (e) {
      if (mounted) toast(context, tr('PDF açılamadı: {0}', [errorText(e)]));
    }
    if (!mounted) return;
    setState(() {
      _loadingPdf = false;
      if (pages.isNotEmpty) {
        _pages = pages;
        _pdfName = f.name;
      }
    });
  }

  Future<void> _open(Exam exam) async {
    final store = StoreScope.of(context);
    setState(() {
      _starting = true;
      _error = null;
    });
    final items = buildOnlineItems(exam, BankStore.instance);
    final session = OnlineExamSession(
      exam: exam,
      students: store.studentsOf(exam.className),
      items: items,
      settings: _settings,
      teacher: store.school.teacher.trim(),
      school: store.school.name.trim(),
      pageCount: _pages.length,
    );
    session.onSubmitted = (seat) => _save(seat);
    final server = OnlineExamServer(session, image: BankStore.instance.imageBytes, pages: _pages);
    try {
      await server.start();
    } catch (e) {
      session.dispose();
      if (mounted) {
        setState(() {
          _starting = false;
          _error = tr('Sınıf açılamadı: {0}', [errorText(e)]);
        });
      }
      return;
    }
    if (!mounted) {
      await server.stop();
      return;
    }
    session.addListener(_changed);
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      session.tick();
      if (mounted) setState(() {});
    });
    setState(() {
      _session = session;
      _server = server;
      _starting = false;
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// Teslim edilen öğrencinin kâğıdını sınava ekler (analiz ve karneler hemen güncellenir).
  void _save(OnlineSeat seat) {
    final s = _session;
    if (s == null || !mounted) return;
    StoreScope.of(context).addScreenSheet(s.toSheet(seat));
    _saved.add(seat.student.id);
  }

  Future<bool> _confirmLeave() async {
    final s = _session;
    if (s == null || s.ended || s.joinedSeats.isEmpty) return true;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Sınav sürüyor')),
        content: Text(tr('Çıkarsanız sınıf kapanır; teslim etmemiş öğrencilerin o ana kadarki cevapları kaydedilip sınav bitirilir.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sınavı bitir ve çık'))),
        ],
      ),
    );
    if (go == true) s.endAll();
    return go == true;
  }

  Future<void> _endAll() async {
    final s = _session!;
    final open = s.joinedSeats.where((x) => !x.submitted).length;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Sınav bitirilsin mi?')),
        content: Text(open == 0
            ? tr('Bütün öğrenciler teslim etti.')
            : tr('{0} öğrenci henüz teslim etmedi; o ana kadarki cevapları kaydedilecek.', [open])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Bitir'))),
        ],
      ),
    );
    if (go != true) return;
    s.endAll();
    await _server?.stop();
    _tick?.cancel();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final exam = _exam(context);
    if (exam == null) return Scaffold(appBar: AppBar(), body: Center(child: Text(tr('Sınav bulunamadı.'))));
    final s = _session;
    return PopScope(
      canPop: s == null || s.ended,
      onPopInvokedWithResult: (did, _) async {
        if (did) return;
        if (await _confirmLeave() && context.mounted) {
          await _server?.stop();
          if (context.mounted) Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FitText(tr('Ekrandan sınav (kâğıtsız)'), maxLines: 1),
            FitText('${exam.name} · ${exam.className}', style: Theme.of(context).textTheme.bodySmall, maxLines: 1),
          ]),
          actions: [
            if (s != null && !s.ended)
              IconButton(
                tooltip: _board ? tr('Canlı pano') : tr('Akıllı tahtada göster'),
                icon: Icon(_board ? Icons.dashboard_outlined : Icons.cast_for_education_outlined),
                onPressed: () => setState(() => _board = !_board),
              ),
            const SizedBox(width: 8),
          ],
        ),
        body: s == null ? _setup(exam) : (_board && !s.ended ? _boardView(s) : _live(exam, s)),
      ),
    );
  }

  // ———————————————————————————— Ayarlar

  Widget _setup(Exam exam) {
    final t = Theme.of(context);
    final store = StoreScope.of(context);
    final students = store.studentsOf(exam.className);
    final items = buildOnlineItems(exam, BankStore.instance);
    final withText = items.where((q) => q.hasContent).length;
    final allText = withText == items.length && items.isNotEmpty;
    final choicesShown = items.where((q) => q.choicesShown).length;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.68);
    Widget chips<T>(List<(T, String)> options, T value, void Function(T) set) => Wrap(spacing: 8, runSpacing: 8, children: [
          for (final o in options)
            ChoiceChip(label: Text(o.$2), selected: o.$1 == value, onSelected: (_) => setState(() => set(o.$1))),
        ]);
    Widget block(IconData icon, String title, String? hint, Widget child) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: RoundedPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(icon, color: NColors.readable(NColors.emerald, dark: t.brightness == Brightness.dark)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(title, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
                ]),
                if (hint != null) Padding(padding: const EdgeInsets.only(top: 4, left: 34), child: Text(hint, style: TextStyle(color: muted))),
                const SizedBox(height: 12),
                child,
              ]),
            ),
          ),
        );
    final st = _settings;
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 900;
      final left = <Widget>[
        HeroPanel(art: IllustrationKind.devices, 
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            HeroArtRow(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Kâğıtsız sınav, internetsiz'),
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              ]),
            ),
            const SizedBox(height: 6),
            Text(
                tr('Öğrenciler hiçbir uygulama kurmadan, telefon, tablet ya da bilgisayarın tarayıcısından girer. Cihazlar bu cihazla aynı Wi-Fi ağında olmalı; internet gerekmez, hiçbir veri dışarı çıkmaz.'),
                style: const TextStyle(color: Colors.white, height: 1.4)),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _pill(Icons.groups_2_outlined, tr('{0} öğrenci', [students.length])),
              _pill(Icons.help_outline, tr('{0} soru', [exam.questionCount])),
              _pill(Icons.eco_outlined, tr('~{0} yaprak kâğıt tasarrufu', [students.length * (_pages.isNotEmpty ? _pages.length + 1 : (exam.questionCount / 10).ceil() + 1)])),
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        block(
          Icons.article_outlined,
          tr('Öğrenci ekranında ne görünecek?'),
          allText
              ? tr('Bütün sorular soru bankasından: soru metni, görseli ve şıkları ekranda.')
              : withText > 0
                  ? tr('{0} sorunun {1} tanesinin metni ekranda; diğerlerinde yalnız cevap düğmeleri var.', [items.length, withText])
                  : tr('Bu sınavın soru metni Netice\'de yok. Öğrenci yalnız cevap düğmelerini (dijital optik form) görür. Kitapçığın PDF\'ini eklerseniz sayfalar cevapların yanında görünür.'),
          Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
            OutlinedButton.icon(
              onPressed: _loadingPdf ? null : _pickPdf,
              icon: _loadingPdf
                  ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.picture_as_pdf_outlined),
              label: Text(_pages.isEmpty ? tr('Kitapçık PDF\'i ekle') : tr('PDF\'i değiştir')),
            ),
            if (_pages.isNotEmpty) ...[
              Text(tr('{0} · {1} sayfa', [_pdfName ?? 'PDF', _pages.length])),
              IconButton(
                tooltip: tr('Kaldır'),
                onPressed: () => setState(() {
                  _pages = const [];
                  _pdfName = null;
                }),
                icon: const Icon(Icons.close),
              ),
            ],
          ]),
        ),
        block(
          Icons.timer_outlined,
          tr('Süre'),
          tr('Süre bitince sınav kendiliğinden teslim edilir. Gerekirse canlı panodan ek süre verebilirsiniz.'),
          chips<int>([
            (0, tr('Süresiz')),
            for (final m in const [5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 60, 70, 75, 80, 90, 100, 105, 120, 135, 150, 155, 165, 180, 210, 240])
              (m, tr('{0} dk', [m])),
          ], st.minutes, (v) => _settings = st.copyWith(minutes: v)),
        ),
        block(
          Icons.badge_outlined,
          tr('Öğrenci nasıl girecek?'),
          tr('Hesap ya da kayıt yok. Öğrenci oda kodu ve okul numarasıyla girer; bir numara aynı anda tek cihazda açılır.'),
          RadioGroup<OnlineIdCheck>(
            groupValue: st.idCheck,
            onChanged: (v) => setState(() => _settings = st.copyWith(idCheck: v)),
            child: Column(children: [
            for (final o in [
              (OnlineIdCheck.number, tr('Okul numarası'), tr('En hızlısı. Numara sınıf listesinde olmalı.')),
              (OnlineIdCheck.nameStart, tr('Numara + adının ilk 3 harfi'), tr('Başkasının numarasıyla girmeyi zorlaştırır.')),
              (OnlineIdCheck.approval, tr('Numara + öğretmen onayı'), tr('Her girişi canlı panodan siz onaylarsınız. Önemli sınavlar için.')),
            ])
              RadioListTile<OnlineIdCheck>(
                contentPadding: EdgeInsets.zero,
                value: o.$1,
                title: Text(o.$2),
                subtitle: Text(o.$3),
              ),
          ])),
        ),
      ];
      final right = <Widget>[
        block(
          Icons.shield_outlined,
          tr('Güvenlik'),
          tr('Her öğrenci farklı sıralı kendi kitapçığını görür; ekrandan ayrılma, kopyalama ve ekran görüntüsü denemeleri size bildirilir.'),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: st.shuffleQuestions && allText && _pages.isEmpty,
              onChanged: allText && _pages.isEmpty ? (v) => setState(() => _settings = st.copyWith(shuffleQuestions: v)) : null,
              title: Text(tr('Soru sırası her öğrenciye farklı')),
              subtitle: Text(allText && _pages.isEmpty
                  ? tr('Aynı paragrafın soruları ve ders bölümleri bir arada kalır.')
                  : tr('Yalnız bütün soruların metni ekrandayken (PDF yokken) kullanılabilir.')),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: st.shuffleChoices && choicesShown > 0,
              onChanged: choicesShown > 0 ? (v) => setState(() => _settings = st.copyWith(shuffleChoices: v)) : null,
              title: Text(tr('Şık sırası her öğrenciye farklı')),
              subtitle: Text(choicesShown > 0
                  ? tr('{0} soruda şıklar yazılı; bunlar karıştırılır.', [choicesShown])
                  : tr('Şıkları yazılı soru yok.')),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: st.fullscreen,
              onChanged: (v) => setState(() => _settings = st.copyWith(fullscreen: v)),
              title: Text(tr('Tam ekran iste')),
              subtitle: Text(tr('Tam ekrandan çıkmak uyarı sayılır.')),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: st.allowBack,
              onChanged: (v) => setState(() => _settings = st.copyWith(allowBack: v)),
              title: Text(tr('Önceki sorulara dönebilsin')),
              subtitle: Text(tr('Kapalıyken sorular tek yönlü ilerler.')),
            ),
            const SizedBox(height: 8),
            Text(tr('Kaçıncı uyarıda sınav kilitlensin?'), style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            chips<int>([
              (0, tr('Kilitlenmesin, yalnız bildir')),
              for (final n in const [1, 2, 3, 4, 5, 7, 10]) (n, '$n'),
            ], st.warningLimit, (v) => _settings = st.copyWith(warningLimit: v)),
            const SizedBox(height: 14),
            Text(tr('Geç kalan öğrenci ne zamana kadar girebilsin?'), style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            chips<int>([
              (0, tr('Sınav boyunca')),
              for (final n in const [1, 3, 5, 10, 15, 20, 30, 45]) (n, tr('İlk {0} dk', [n])),
            ], st.lateJoinMinutes, (v) => _settings = st.copyWith(lateJoinMinutes: v)),
          ]),
        ),
        block(
          Icons.emoji_events_outlined,
          tr('Teslim edince öğrenci ne görsün?'),
          null,
          RadioGroup<OnlineResultView>(
            groupValue: st.result,
            onChanged: (v) => setState(() => _settings = st.copyWith(result: v)),
            child: Column(children: [
            for (final o in [
              (OnlineResultView.none, tr('Yalnız "Teslim edildi"'), tr('Sonuçları siz açıklarsınız (Sonuçlarım karekodu, karne).')),
              (OnlineResultView.score, tr('Doğru, yanlış, boş ve puanı'), tr('Öğrenci sonucunu hemen görür.')),
              (OnlineResultView.scoreAndKey, tr('Puan + cevap anahtarı'), tr('Her sorunun doğru cevabını da görür. Sınıfın hepsi bitirince açmanız önerilir.')),
            ])
              RadioListTile<OnlineResultView>(
                contentPadding: EdgeInsets.zero,
                value: o.$1,
                title: Text(o.$2),
                subtitle: Text(o.$3),
              ),
          ])),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(_error!, style: TextStyle(color: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark))),
          ),
        if (students.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(tr('Bu sınıfın öğrenci listesi boş. Öğrenciler numarayla girdiği için önce sınıf listesini ekleyin.'),
                style: TextStyle(color: NColors.readable(NColors.coral, dark: t.brightness == Brightness.dark))),
          ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
            backgroundColor: NColors.buttonBg(t.brightness == Brightness.dark),
            foregroundColor: Colors.white,
          ),
          onPressed: _starting || students.isEmpty ? null : () => _open(exam),
          icon: _starting
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : const Icon(Icons.wifi_tethering),
          label: Text(tr('Sınıfı aç'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 8),
        Text(tr('Sınıfı açınca öğrenciler girip bekler; siz "Sınavı başlat" deyince sorular aynı anda açılır.'),
            textAlign: TextAlign.center, style: TextStyle(color: muted)),
      ];
      if (!wide) return ListView(padding: const EdgeInsets.all(16), children: [...left, ...right]);
      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left)),
          const SizedBox(width: 20),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right)),
        ]),
      );
    });
  }

  Widget _pill(IconData icon, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        ]),
      );

  // ———————————————————————————— Canlı pano

  String _clock(int? s) {
    if (s == null) return tr('Süresiz');
    final h = s ~/ 3600, m = (s % 3600) ~/ 60, x = s % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return h > 0 ? '$h:${two(m)}:${two(x)}' : '${two(m)}:${two(x)}';
  }

  int? _remainingAll(OnlineExamSession s) {
    if (!s.started || s.settings.minutes <= 0) return s.settings.minutes <= 0 ? null : s.settings.minutes * 60;
    final end = s.startedAt!.add(Duration(minutes: s.settings.minutes));
    final r = end.difference(s.now()).inSeconds;
    return r < 0 ? 0 : r;
  }

  Widget _joinCard(OnlineExamSession s, {double qr = 200, bool big = false}) {
    final t = Theme.of(context);
    final url = _qrUrl;
    final dark = t.brightness == Brightness.dark;
    return RoundedPanel(
      child: Padding(
        padding: EdgeInsets.all(big ? 28 : 18),
        child: Column(children: [
          Text(tr('Sınava gir'), style: TextStyle(fontSize: big ? 30 : 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          if (url != null)
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: SizedBox.square(dimension: qr, child: AdQr(url)),
            )
          else
            Text(tr('Wi-Fi ağı bulunamadı. Bu cihazı bir Wi-Fi ağına bağlayın ya da telefonunuzun erişim noktasını (hotspot) açın.'),
                textAlign: TextAlign.center),
          const SizedBox(height: 14),
          Text(tr('Oda kodu'), style: TextStyle(fontSize: big ? 20 : 14, color: t.colorScheme.onSurface.withValues(alpha: 0.7))),
          SelectableText(
            '${s.roomCode.substring(0, 3)} ${s.roomCode.substring(3)}',
            style: TextStyle(
              fontSize: big ? 72 : 40,
              fontWeight: FontWeight.w900,
              letterSpacing: 6,
              color: NColors.readable(NColors.emerald, dark: dark),
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 8),
          for (final u in _urls)
            SelectableText(u, style: TextStyle(fontSize: big ? 26 : 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(tr('Karekodu okutun ya da adresi tarayıcıya yazın; sonra okul numaranızı girin.'),
              textAlign: TextAlign.center, style: TextStyle(fontSize: big ? 18 : 13, color: t.colorScheme.onSurface.withValues(alpha: 0.7))),
        ]),
      ),
    );
  }

  Widget _boardView(OnlineExamSession s) {
    final joined = s.joinedSeats.length;
    return LayoutBuilder(builder: (context, c) {
      final qr = (c.biggest.shortestSide * 0.45).clamp(180.0, 520.0);
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(children: [
              _joinCard(s, qr: qr, big: true),
              const SizedBox(height: 16),
              Text(
                s.started
                    ? '${_clock(_remainingAll(s))} · ${tr('{0} / {1} teslim', [s.submittedCount, joined])}'
                    : tr('{0} öğrenci girdi, sınavın başlaması bekleniyor', [joined]),
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                textAlign: TextAlign.center,
              ),
            ]),
          ),
        ),
      );
    });
  }

  Widget _live(Exam exam, OnlineExamSession s) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final seats = s.seats.values.toList()
      ..sort((a, b) {
        int rank(OnlineSeat x) => x.pending ? 0 : (x.locked && !x.submitted ? 1 : (x.joined && !x.submitted ? 2 : (x.submitted ? 3 : 4)));
        final r = rank(a).compareTo(rank(b));
        return r != 0 ? r : (int.tryParse(a.student.number) ?? 0).compareTo(int.tryParse(b.student.number) ?? 0);
      });
    final warnings = s.seats.values.fold(0, (a, x) => a + x.warnings);
    final rem = _remainingAll(s);
    final controls = Wrap(spacing: 8, runSpacing: 8, children: [
      if (!s.started)
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: Colors.white, minimumSize: const Size(0, 48)),
          onPressed: () => s.start(),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(tr('Sınavı başlat')),
        ),
      if (s.started && !s.ended) ...[
        OutlinedButton.icon(
          onPressed: () => s.addTimeAll(const Duration(minutes: 5)),
          icon: const Icon(Icons.more_time),
          label: Text(tr('Herkese +5 dk')),
        ),
        OutlinedButton.icon(
          onPressed: () => s.setPaused(!s.paused),
          icon: Icon(s.paused ? Icons.play_arrow_rounded : Icons.pause_rounded),
          label: Text(s.paused ? tr('Devam') : tr('Durdur')),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: NColors.coral, foregroundColor: Colors.white),
          onPressed: _endAll,
          icon: const Icon(Icons.stop_rounded),
          label: Text(tr('Sınavı bitir')),
        ),
      ],
    ]);
    final stats = Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: 160, height: 116, child: StatCard(label: tr('Kalan süre'), value: s.ended ? tr('Bitti') : (s.started ? _clock(rem) : tr('Başlamadı')), icon: Icons.timer_outlined)),
      SizedBox(width: 160, height: 116, child: StatCard(label: tr('Giren'), value: '${s.joinedSeats.length} / ${s.seats.length}', icon: Icons.login_rounded)),
      SizedBox(width: 160, height: 116, child: StatCard(label: tr('Teslim'), value: '${s.submittedCount}', icon: Icons.task_alt_rounded, accent: NColors.emerald)),
      SizedBox(width: 160, height: 116, child: StatCard(label: tr('Uyarı'), value: '$warnings', icon: Icons.warning_amber_rounded, accent: warnings > 0 ? NColors.amber : null)),
      SizedBox(width: 160, height: 116, child: StatCard(label: tr('Kâğıt tasarrufu'), value: tr('{0} yaprak', [s.paperSaved]), icon: Icons.eco_outlined, accent: NColors.emerald)),
    ]);
    final grid = LayoutBuilder(builder: (context, c) {
      final cols = (c.maxWidth / 230).floor().clamp(1, 8);
      final w = (c.maxWidth - (cols - 1) * 10) / cols;
      return Wrap(spacing: 10, runSpacing: 10, children: [for (final seat in seats) SizedBox(width: w, child: _seatTile(exam, s, seat))]);
    });
    final ended = s.ended
        ? Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: HeroPanel(art: IllustrationKind.devices, 
              child: Row(children: [
                const Icon(Icons.task_alt_rounded, color: Colors.white, size: 36),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    tr('Sınav bitti. {0} öğrencinin sonucu sınava eklendi; analiz, karne ve raporlarda kâğıttan okunanlarla birlikte görünür. Bu sınavla yaklaşık {1} yaprak kâğıt kullanılmadı.',
                        [_saved.length, s.paperSaved]),
                    style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
                  ),
                ),
              ]),
            ),
          )
        : const SizedBox.shrink();
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 1000;
      final main = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ended,
        stats,
        const SizedBox(height: 14),
        controls,
        const SizedBox(height: 18),
        Text(tr('Öğrenciler'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        grid,
      ]);
      if (s.ended) return SingleChildScrollView(padding: const EdgeInsets.all(16), child: main);
      if (!wide) {
        return ListView(padding: const EdgeInsets.all(16), children: [_joinCard(s, qr: 180), const SizedBox(height: 16), main]);
      }
      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 340, child: _joinCard(s, qr: 240)),
          const SizedBox(width: 24),
          Expanded(child: main),
        ]),
      );
    });
  }

  Widget _seatTile(Exam exam, OnlineExamSession s, OnlineSeat seat) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final now = s.now();
    final n = exam.questionCount;
    late final Color color;
    late final IconData icon;
    late final String status;
    if (seat.pending) {
      color = NColors.amber;
      icon = Icons.how_to_reg_outlined;
      status = tr('Onay bekliyor');
    } else if (seat.submitted) {
      color = NColors.emerald;
      icon = Icons.task_alt_rounded;
      final r = Scorer.score(exam, s.toSheet(seat));
      String f(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
      status = tr('Teslim · {0} puan', [f(r.score)]);
    } else if (seat.locked) {
      color = NColors.coral;
      icon = Icons.lock_outline;
      status = tr('Kilitlendi');
    } else if (seat.joined) {
      color = seat.onlineAt(now) ? NColors.emerald : NColors.amber;
      icon = seat.onlineAt(now) ? Icons.edit_note_rounded : Icons.wifi_off_rounded;
      status = s.started
          ? (seat.onlineAt(now) ? tr('{0} / {1} cevapladı', [seat.answered, n]) : tr('Bağlantı koptu · {0} / {1}', [seat.answered, n]))
          : tr('Girdi, bekliyor');
    } else {
      color = NColors.gray;
      icon = Icons.person_outline;
      status = tr('Girmedi');
    }
    final c = NColors.readable(color, dark: dark);
    return Material(
      color: t.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: color.withValues(alpha: 0.55), width: 1.5)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: seat.joinedAt == null ? null : () => _seatSheet(exam, s, seat),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(icon, color: c, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text('${seat.student.firstName} ${seat.student.lastName}', style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              if (seat.warnings > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: NColors.amber, borderRadius: BorderRadius.circular(10)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.warning_amber_rounded, size: 13, color: NColors.ink),
                    const SizedBox(width: 3),
                    Text('${seat.warnings}', style: const TextStyle(color: NColors.ink, fontWeight: FontWeight.w800, fontSize: 12)),
                  ]),
                ),
            ]),
            const SizedBox(height: 4),
            Text('${seat.student.number} · $status', style: TextStyle(color: c, fontSize: 13)),
            if (seat.joined && s.started && !seat.submitted) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(value: n == 0 ? 0 : seat.answered / n, minHeight: 6, color: NColors.emerald),
              ),
            ],
            if (seat.pending) ...[
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: NColors.buttonBg(dark), foregroundColor: Colors.white, visualDensity: VisualDensity.compact),
                    onPressed: () => s.approve(seat),
                    child: Text(tr('İzin ver')),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(child: OutlinedButton(onPressed: () => s.approve(seat, allow: false), child: Text(tr('Reddet')))),
              ]),
            ],
          ]),
        ),
      ),
    );
  }

  String _eventLabel(OnlineEvent e) => switch (e.type) {
        'join' => tr('Sınava girdi'),
        'reconnect' => tr('Yeniden bağlandı'),
        'hidden' => tr('Sayfadan ayrıldı (başka uygulama/sekme)'),
        'blur' => tr('Pencereden çıktı'),
        'fullscreen' => tr('Tam ekrandan çıktı'),
        'copy' => tr('Kopyalamayı denedi'),
        'paste' => tr('Yapıştırmayı denedi'),
        'print' => tr('Ekran görüntüsü / yazdırma kısayolu'),
        'menu' => tr('Sağ tık menüsü'),
        'lock' => tr('Sınav kilitlendi'),
        'unlock' => tr('Kilit açıldı'),
        'extra' => tr('Ek süre: {0} dk', [e.info]),
        'reset' => tr('Cihaz kilidi kaldırıldı'),
        'submit' => switch (e.info) {
            'time' => tr('Süre bitti, teslim edildi'),
            'teacher' => tr('Öğretmen bitirdi'),
            'locked' => tr('Kilitliyken öğretmen bitirdi'),
            _ => tr('Teslim etti'),
          },
        _ => e.type,
      };

  Future<void> _seatSheet(Exam exam, OnlineExamSession s, OnlineSeat seat) async {
    await showSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => ListenableBuilder(
        listenable: s,
        builder: (ctx, _) {
          final events = seat.events.where((e) => e.type != 'answer').toList().reversed.toList();
          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
              child: ListView(padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), shrinkWrap: true, children: [
                Text('${seat.student.firstName} ${seat.student.lastName}', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                Text(tr('{0} · {1} / {2} cevapladı · {3} uyarı · {4} cevap değiştirme',
                    [seat.student.number, seat.answered, exam.questionCount, seat.warnings, seat.changes])),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  if (seat.locked && !seat.submitted)
                    FilledButton.icon(onPressed: () => s.unlock(seat), icon: const Icon(Icons.lock_open), label: Text(tr('Kilidi aç'))),
                  if (!seat.submitted && s.started)
                    OutlinedButton.icon(
                        onPressed: () => s.addTime(seat, const Duration(minutes: 5)), icon: const Icon(Icons.more_time), label: Text(tr('+5 dk'))),
                  if (!seat.submitted)
                    OutlinedButton.icon(
                        onPressed: () => s.resetDevice(seat),
                        icon: const Icon(Icons.phonelink_erase_outlined),
                        label: Text(tr('Başka cihazdan girsin'))),
                  if (!seat.submitted && seat.joined)
                    OutlinedButton.icon(onPressed: () => s.endOne(seat), icon: const Icon(Icons.stop_rounded), label: Text(tr('Sınavını bitir'))),
                ]),
                const SizedBox(height: 16),
                Text(tr('Sınav tutanağı'), style: const TextStyle(fontWeight: FontWeight.w800)),
                for (final e in events)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(e.isWarning ? Icons.warning_amber_rounded : Icons.circle_outlined,
                        color: e.isWarning ? NColors.amber : null, size: 18),
                    title: Text(_eventLabel(e)),
                    trailing: Text(hmsOf(e.at)),
                  ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

String hmsOf(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.hour)}:${two(d.minute)}:${two(d.second)}';
}

/// Kâğıt listesinde ekrandan girilen sınavın küçük rozeti.
class ScreenBadge extends StatelessWidget {
  final ScreenInfo info;
  const ScreenBadge(this.info, {super.key});

  @override
  Widget build(BuildContext context) {
    final warn = info.warnings > 0;
    return Tooltip(
      message: screenSummary(info),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(
          color: warn ? NColors.amber : NColors.deepEmerald,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.devices_rounded, size: 12, color: warn ? NColors.ink : Colors.white),
          const SizedBox(width: 3),
          Text(warn ? tr('Ekran · {0} uyarı', [info.warnings]) : tr('Ekran'),
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: warn ? NColors.ink : Colors.white)),
        ]),
      ),
    );
  }
}

/// "Ekrandan girdi · 32 dk · 1 uyarı · 3 cevap değiştirme · süre bitti"
String screenSummary(ScreenInfo s) {
  final mins = (s.duration.inSeconds / 60).ceil();
  return [
    tr('Ekrandan girdi'),
    tr('{0} dk', [mins]),
    if (s.warnings > 0) tr('{0} uyarı', [s.warnings]),
    if (s.changes > 0) tr('{0} cevap değiştirme', [s.changes]),
    switch (s.how) {
      'time' => tr('süre bitince teslim edildi'),
      'teacher' => tr('öğretmen bitirdi'),
      'locked' => tr('kilitliyken öğretmen bitirdi'),
      _ => tr('kendisi teslim etti'),
    },
  ].join(' · ');
}
