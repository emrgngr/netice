import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:printing/printing.dart';

import '../core/lan_sync.dart' show LanHost;
import '../core/models.dart';
import '../core/phone_link.dart';
import '../core/pdf_pages.dart';
import '../core/scoring.dart';
import '../core/store.dart' show AppStore, BulkScan, ScanStatus, mixedSpecFor, specFor;
import '../main.dart';
import '../omr/form_layout.dart';
import '../omr/form_raster.dart';
import '../omr/omr_reader.dart';
import '../omr/scan_diagnosis.dart';
import '../omr/sheet_reader.dart';
import 'review_screen.dart' show autoMatchNote, bookletIssueText, unmatchedLabel, unmatchedReason;
import 'bulk_scan_ui.dart';
import 'scan_feedback.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Okuma ekranı. İlk sürüm: fotoğraf/tarama dosyaları ve çok sayfalı PDF
/// toplu okuma. Kamerayla seri mod bir sonraki adımda eklenecek.
class ScanScreen extends StatefulWidget {
  final String examId;

  /// Yalnız önizleme görselleri için: listeye hazır satırlar
  /// (kaynak, kâğıt; kâğıt yoksa hata metni ve okunamayan bölge).
  @visibleForTesting
  final List<(String, Sheet?, String?, String?)>? preview;

  /// Tüm sınıfların toplu okunması: okunacak sınıfların sınavları
  /// (null = yalnız [examId] sınıfı).
  final List<String>? classIds;

  /// Toplu okumada formdaki sınav kodu sınıfı belirlesin mi.
  final bool trustCode;

  /// Yalnız önizleme görselleri için: "Telefondan al" panelinde bağlı telefon ve gelen kâğıt sayısı.
  static (String, int)? debugPhone;
  const ScanScreen({super.key, required this.examId, this.preview, this.classIds, this.trustCode = false});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

/// Bu oturumda okunan bir kâğıt. Form hiç okunamadıysa [sheet] null olur ve
/// yalnız bu ekranda kırmızı X ile gösterilir (kaydedilmez).
class _ScanEntry {
  final String source;
  final Sheet? sheet;
  final String? error;
  final String? region;
  _ScanEntry(this.source, {this.sheet, this.error, this.region});
}

/// Toplu okumada sırayla işlenecek bir dosya.
class _Input {
  final String name;
  final Future<Uint8List> Function() bytes;
  _Input(this.name, this.bytes);
  bool get isPdf => name.toLowerCase().endsWith('.pdf');
}

class _ScanScreenState extends State<ScanScreen> {
  /// Yalnız okunan kâğıtlar listelenir; okunamayanlar kaydedilmez,
  /// kısa bir uyarıyla geçilir ve sayısı özet satırında görünür.
  late final List<_ScanEntry> _entries = [
    for (final (src, sheet, err, region) in widget.preview ?? const <(String, Sheet?, String?, String?)>[])
      _ScanEntry(src, sheet: sheet, error: err, region: region),
  ];
  int _failed = 0;
  final _flash = ValueNotifier<int>(0);

  @override
  void dispose() {
    _phone?.stop();
    _flash.dispose();
    super.dispose();
  }

  /// Okunamayan dosya/sayfa: listeye eklenmez, tek dosyada kısa uyarı.
  void _fail(String source, String message, {String? region}) {
    _failed++;
    ScanFeedback.failed(StoreScope.of(context));
    if (_batchTotal <= 1) toast(context, '$source: $message');
    setState(() => _entries.insert(0, _ScanEntry(source, error: message, region: region ?? tr('dosya açılamadı'))));
  }

  /// Eşleşmeyen kâğıtları sınıf listesinden tamamlar (eksik numara, eleme).
  void _resolve(Iterable<String> examIds) {
    final store = StoreScope.of(context);
    var n = 0;
    for (final id in examIds.toSet()) {
      final e = store.examById(id);
      if (e != null) n += store.resolveUnmatched(e).length;
    }
    if (_group != null) {
      final seen = <String>{};
      for (final id in examIds) {
        final e = store.examById(id);
        final g = e == null ? null : _groupFor(store, e);
        if (g != null && seen.add(g.map((x) => x.id).join(','))) n += store.resolveUnplaced(g).length;
      }
      final g = _group!;
      if (seen.add(g.map((x) => x.id).join(','))) n += store.resolveUnplaced(g).length;
    }
    if (n > 0 && mounted) {
      toast(context, tr('{0} kâğıdın sahibi sınıf listesinden bulundu.', [n]));
      setState(() {});
    }
  }
  bool _busy = false;
  String _status = '';
  int _batchTotal = 0, _batchDone = 0;
  bool _cancel = false;
  bool _onlyProblems = false;

  /// Toplu okumada listeyi bir sınıfa (ya da sınıfı bulunamayanlara) süzer.
  String? _classFilter;

  /// Toplu okumada sınıfların sınavları (yoksa null).
  List<Exam>? get _group {
    final ids = widget.classIds;
    if (ids == null || ids.length < 2) return null;
    final store = StoreScope.of(context);
    return [for (final id in ids) ?store.examById(id)];
  }

  static bool get _mobile => defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS;

  Exam get _exam => StoreScope.of(context).examById(widget.examId)!;

  /// Toplu okumada kâğıdın dersinin sınıfları: başlatılan dersse seçilen
  /// sınıflar, karışık PDF'te başka bir dersse o dersin bütün sınıfları.
  List<Exam>? _groupFor(AppStore store, Exam exam) {
    final group = _group;
    if (group == null || group.any((e) => e.id == exam.id)) return group;
    final g = store.classGroupOf(exam);
    return g.length > 1 ? g : null;
  }

  /// Aynı anda okunan sayfa sayısı: bilgisayarda çekirdek sayısına göre
  /// (en çok 4), telefonda 2. Sayfalar sırayla kaydedilir.
  static int get _parallel => _mobile ? 2 : (Platform.numberOfProcessors - 1).clamp(1, 4);

  Future<void> _readGray(String source, GrayImage gray) =>
      _finish(source, _launchGray(gray, mixedSpecFor(StoreScope.of(context), _exam)));

  /// Okumayı arka planda başlatır; sonuç (ya da hata) [_finish] ile işlenir.
  static Future<Object> _launchGray(GrayImage gray, MixedSpec spec) =>
      compute(_readJob, _Job(gray, spec)).then<Object>((v) => v, onError: (Object e) => e);

  /// PDF sayfası: renkli piksellerin griye çevrilmesi de arka planda yapılır,
  /// uzun taramalarda ekran donmasın.
  static Future<Object> _launchRgba(Uint8List rgba, int w, int h, MixedSpec spec) =>
      compute(_readRgbaJob, _RgbaJob(rgba, w, h, spec)).then<Object>((v) => v, onError: (Object e) => e);

  Future<void> _finish(String source, Future<Object> work) async {
    final out = await work;
    if (!mounted) return;
    if (out is _ReadFail) {
      final e = out.error;
      final msg = e is OmrException ? e.message : 'Okunamadı: {0}';
      final region = e is OmrException ? _regionOf(e.message) : tr('formun tamamı');
      // Asıl neden (bulanık, soluk, boş sayfa…) ve ilk çözüm önerisi.
      final cause = out.cause;
      _fail(
          source,
          cause == ScanCause.other
              ? (e is OmrException ? tr(e.message) : tr('Okunamadı: {0}', [errorText(e)]))
              : '${tr(cause.title)} · ${tr(cause.fixes.first)}',
          region: region);
      // Görüntü saklanır: "Okunamayan kâğıtlar" bölümünden yeniden okutulur ya da elle girilir.
      StoreScope.of(context).addUnreadScan(_exam.id, source, e is OmrException ? msg : '$e',
          region: region, cause: cause.name, jpeg: out.preview);
      return;
    }
    if (out is OmrException) {
      _fail(source, tr(out.message), region: _regionOf(out.message));
      return;
    }
    if (out is! (OmrResult, Uint8List?, String?)) {
      _fail(source, tr('Okunamadı: {0}', [out]), region: tr('formun tamamı'));
      return;
    }
    final (r, jpeg, otherId) = out;
    // Kâğıt başka dersin (yerleşimi farklı sınavın) formuysa o sınavın
    // yerleşimiyle okundu; oraya kaydedilir.
    final exam = (otherId == null ? null : StoreScope.of(context).examById(otherId)) ?? _exam;
    _save(source, exam, r, jpeg);
  }

  /// Okunan kâğıdı kaydeder, listeye ekler ve geri bildirim verir.
  /// Kâğıt zaten okunmuşsa null döner.
  (Sheet?, ScanStatus) _save(String source, Exam exam, OmrResult r, Uint8List? jpeg) {
    final store = StoreScope.of(context);
    final group = _groupFor(store, exam);
    final sheet = store.addScan(exam, r, bulk: group == null ? null : BulkScan(group, trustCode: widget.trustCode));
    final status = store.lastScanStatus;
    if (jpeg != null && status != ScanStatus.duplicate) store.attachSheetImage(sheet, jpeg);
    if (status == ScanStatus.duplicate) {
      ScanFeedback.duplicate(store);
      toast(context, tr('Bu kâğıt zaten okunmuştu; tekrar eklenmedi.'));
      return (null, status);
    }
    if (status == ScanStatus.conflict) {
      toast(context, tr('Bu numarayla farklı cevaplı bir kâğıt zaten var. Kâğıt "Kontrol" listesine alındı.'));
    }
    if (sheet.examId != exam.id && _group == null) {
      toast(context, tr('Bu kâğıt "{0}" sınavına ait; oraya kaydedildi.', [store.examById(sheet.examId)?.name]));
    }
    if (sheet.studentId == null) {
      // Cevaplar okundu ama öğrenci bulunamadı: kırmızı X.
      ScanFeedback.failed(store);
    } else {
      ScanFeedback.success(store);
      _flash.value++;
    }
    setState(() => _entries.insert(0, _ScanEntry(source, sheet: sheet)));
    _resolve([sheet.examId]);
    return (_current(store, sheet), status);
  }

  // ———————————————————————————— Telefondan al

  PhoneLinkHost? _phone;
  List<String> _phoneAddrs = const [];
  String? _phoneName;
  int _phoneCount = 0;

  Future<void> _startPhone() async {
    final store = StoreScope.of(context);
    final host = PhoneLinkHost(
      name: store.school.teacher.trim().isEmpty ? 'Netice' : store.school.teacher.trim(),
      exam: () {
        final e = _exam;
        return PhoneLinkExam(e.name, e.className, specFor(store, e));
      },
      onConnect: (phone) {
        if (mounted) setState(() => _phoneName = phone.isEmpty ? tr('Telefon') : phone);
      },
      onSheet: (r, jpeg, phone) {
        if (!mounted) return const PhoneLinkReply('closed');
        final exam = _exam;
        final (sheet, status) = _save(tr('Telefon'), exam, r, jpeg);
        setState(() {
          _phoneCount++;
          _phoneName = phone.isEmpty ? (_phoneName ?? tr('Telefon')) : phone;
        });
        final st = sheet?.studentId == null ? null : store.studentById[sheet!.studentId];
        return PhoneLinkReply(
          switch (status) {
            ScanStatus.duplicate => 'duplicate',
            ScanStatus.conflict => 'conflict',
            ScanStatus.replaced => 'replaced',
            _ => st == null ? 'unknown' : 'added',
          },
          student: st?.fullName,
          number: st?.number,
          read: store.sheetsOf(exam.id).length,
          total: store.studentsOf(exam.className).length,
          otherExam: sheet != null && sheet.examId != exam.id ? store.examById(sheet.examId)?.name : null,
        );
      },
    );
    try {
      await host.start();
    } catch (e) {
      if (mounted) toast(context, tr('Ağ bağlantısı açılamadı: {0}', [errorText(e)]));
      return;
    }
    final addrs = await LanHost.localAddresses();
    if (!mounted) {
      await host.stop();
      return;
    }
    setState(() {
      _phone = host;
      _phoneAddrs = addrs;
      _phoneName = null;
      _phoneCount = 0;
    });
  }

  Future<void> _stopPhone() async {
    await _phone?.stop();
    if (mounted) setState(() => _phone = null);
  }

  Future<void> _pickFiles({bool pdfOnly = false}) async {
    final files = await FilePicker.pickFiles(
      dialogTitle: pdfOnly ? tr('Taranmış PDF dosyalarını seçin') : tr('Cevap kâğıtlarını seçin'),
      type: FileType.custom,
      allowedExtensions: pdfOnly ? ['pdf'] : ['jpg', 'jpeg', 'png', 'pdf'],
    );
    if (files.isEmpty) return;
    await _processAll([for (final f in files) _Input(f.name, f.readAsBytes)]);
  }

  /// Telefonun galerisinden birden çok fotoğraf seçip sırayla okur.
  Future<void> _pickGallery() async {
    List<XFile> files;
    try {
      files = await ImagePicker().pickMultiImage(requestFullMetadata: false);
    } catch (e) {
      if (mounted) toast(context, tr('Galeri açılamadı: {0}', [errorText(e)]));
      return;
    }
    if (files.isEmpty) return;
    await _processAll([for (final f in files) _Input(f.name, f.readAsBytes)]);
  }

  Future<void> _processAll(List<_Input> inputs) async {
    final startEntries = _entries.length;
    final startFailed = _failed;
    setState(() {
      _busy = true;
      _cancel = false;
      _batchTotal = inputs.length;
      _batchDone = 0;
      _status = tr('Dosyalar hazırlanıyor…');
    });
    // İlerleme sayfa sayfa gösterilir: önce PDF'lerin sayfa sayısına bakılır.
    // Sayı bulunamayan PDF tek adım sayılır.
    final units = <int>[];
    for (final f in inputs) {
      if (!f.isPdf) {
        units.add(1);
        continue;
      }
      try {
        units.add(await compute(_pageCountJob, await f.bytes()) ?? 1);
      } catch (_) {
        units.add(1);
      }
    }
    if (!mounted) return;
    setState(() => _batchTotal = units.fold(0, (a, b) => a + b));
    // Okuma bilgileri bir kez hazırlanır. Sayfalar arka planda birkaç tane
    // aynı anda okunur, sonuçlar sayfa sırasıyla kaydedilir.
    final spec = mixedSpecFor(StoreScope.of(context), _exam);
    final par = _parallel;
    final pending = <(String, Future<Object>, VoidCallback)>[];
    Future<void> drain(int keep) async {
      while (pending.length > keep) {
        final (src, work, done) = pending.removeAt(0);
        await _finish(src, work);
        if (!mounted) return;
        setState(done);
      }
    }

    for (var i = 0; i < inputs.length; i++) {
      final f = inputs[i];
      if (_cancel || !mounted) break;
      final bytes = await f.bytes();
      if (f.isPdf) {
        var page = 0;
        final known = units[i];
        final pages = known > 1 ? known : null;
        try {
          await for (final raster in Printing.raster(bytes, dpi: 150)) {
            if (_cancel || !mounted) break;
            page++;
            final p = page;
            setState(() => _status = pages == null
                ? tr('{0} · sayfa {1} okunuyor', [f.name, page])
                : tr('{0} · sayfa {1} / {2} okunuyor', [f.name, page, pages]));
            pending.add((
              '${f.name} · s.$page',
              _launchRgba(raster.pixels, raster.width, raster.height, spec),
              // Tahmin edilen sayıdan fazla sayfa çıkarsa çubuk taşmasın.
              () {
                if (p <= known) _batchDone++;
              },
            ));
            await drain(par - 1);
            if (!mounted) return;
          }
        } catch (e) {
          if (mounted) _fail(f.name, tr('PDF açılamadı: {0}', [errorText(e)]));
        }
        await drain(0);
        if (!mounted) return;
        if (page == 0 && !_cancel) {
          _fail(f.name, tr('PDF\'te okunacak sayfa bulunamadı.'));
        }
        // Sayfa sayısı az tahmin edildiyse ya da hiç bilinmiyorsa eksik adımları tamamla.
        if (!_cancel) setState(() => _batchDone += math.max(0, known - page));
      } else {
        setState(() => _status = tr('{0} okunuyor', [f.name]));
        final gray = await compute(_decodeJob, bytes);
        if (!mounted) return;
        if (gray == null) {
          _fail(f.name, tr('Görüntü açılamadı.'));
          setState(() => _batchDone++);
        } else {
          pending.add((f.name, _launchGray(gray, spec), () => _batchDone++));
          await drain(par - 1);
        }
      }
    }
    await drain(0);
    if (!mounted) return;
    final store = StoreScope.of(context);
    final batch = [
      for (final e in _entries.sublist(0, _entries.length - startEntries))
        if (e.sheet != null) _current(store, e.sheet!)
    ];
    _resolve([_exam.id, ...batch.map((s) => s.examId)]);
    final now = [for (final s in batch) _current(store, s)];
    final ok = now.where((s) => !s.needsReview).length;
    final lost = now.where((s) => s.studentId == null && s.unplaced).length;
    final unknown = now.where((s) => s.studentId == null).length - lost;
    final classes = now.where((s) => s.studentId != null).map((s) => s.examId).toSet().length;
    final review = now.where((s) => s.studentId != null && s.needsReview).length;
    final err = _failed - startFailed;
    setState(() {
      _busy = false;
      _batchTotal = 0;
      _status = [
        if (_cancel) tr('Durduruldu'),
        tr('{0} okundu', [ok]),
        if (_group != null && classes > 0) tr('{0} sınıfa yerleşti', [classes]),
        if (lost > 0) tr('{0} kâğıdın sınıfı bulunamadı', [lost]),
        if (review > 0) tr('{0} kontrol bekliyor', [review]),
        if (unknown > 0) tr('{0} öğrenci tespit edilemedi', [unknown]),
        if (err > 0) tr('{0} okunamadı', [err]),
      ].join(' · ');
      _onlyProblems = false;
    });
  }

  /// Ekranda örnek bir doldurulmuş form üretip okur: öğretmen sistemi
  /// kâğıt basmadan deneyebilir.
  Future<void> _trySample() async {
    final store = StoreScope.of(context);
    final rnd = math.Random();
    final group = _group;
    // Toplu okumada örnek form rastgele bir sınıftan bir öğrenciye ait olur.
    final exam = group == null ? _exam : group[rnd.nextInt(group.length)];
    final students = store.studentsOf(exam.className);
    final st = students.isEmpty ? null : students[rnd.nextInt(students.length)];
    final answers = <int, List<int>>{
      for (var q = 0; q < exam.questionCount; q++)
        if (rnd.nextDouble() > 0.08)
          q: [rnd.nextDouble() < 0.7 ? exam.questions[q].correct.first : rnd.nextInt(exam.choiceCount)]
    };
    final number = st == null ? null : (int.tryParse(st.number) ?? 0).toString().padLeft(exam.numberDigits, '0');
    setState(() => _busy = true);
    final gray = await compute(_sampleJob, _Sample(exam.questionCount, exam.choiceCount, answers, number, exam.numberDigits));
    await _readGray(tr('Örnek form{0}', [st == null ? '' : ' · ${st.fullName}${group == null ? '' : ' · ${exam.className}'}']), gray);
    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final exam = _exam;
    final store = StoreScope.of(context);
    final students = store.studentById;
    final group = _group;
    final all = group ?? [exam];
    final read = all.fold<int>(0, (n, e) => n + store.sheetsOf(e.id).length);
    final total = all.fold<int>(0, (n, e) => n + store.studentsOf(e.className).length);
    final t = Theme.of(context);
    bool problem(_ScanEntry e) => e.sheet == null || _current(store, e.sheet!).needsReview;
    bool inClass(_ScanEntry e) {
      final f = _classFilter;
      if (f == null) return true;
      final s = e.sheet == null ? null : _current(store, e.sheet!);
      if (f == ClassProgressStrip.unplacedKey) return s != null && s.unplaced && s.studentId == null;
      return s != null && s.examId == f && !(s.unplaced && s.studentId == null);
    }
    final shown = _entries.where((e) => (!_onlyProblems || problem(e)) && inClass(e)).toList();
    // Kâğıdı henüz okunmayan öğrenciler (okunamayan form kimin olabilir?).
    final missing = [for (final e in all) ...store.missingStudents(e)];

    return Scaffold(
      backgroundColor: NColors.darkBg,
      appBar: AppBar(
        backgroundColor: NColors.darkBg,
        foregroundColor: Colors.white,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FitText(group == null ? '${exam.className} · ${exam.name}' : '${exam.name} · ${tr('Tüm sınıflar')}',
              style: const TextStyle(color: Colors.white), maxLines: 1),
          FitText(
              group == null
                  ? tr('{0} soru · {1} şık', [exam.questionCount, exam.choiceCount])
                  : tr('{0} sınıf · {1} soru · {2} şık', [group.length, exam.questionCount, exam.choiceCount]),
              style: t.textTheme.bodySmall?.copyWith(color: Colors.white70), maxLines: 1),
        ]),
      ),
      body: SuccessFlash(pulse: _flash, child: Watermark(child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  Chip(
                    backgroundColor: NColors.darkSurface,
                    side: BorderSide.none,
                    label: Text(tr('{0} okundu', ['$read${total > 0 ? ' / $total' : ''}']),
                        style: const TextStyle(color: Colors.white, fontFeatures: tabular)),
                  ),
                  const Spacer(),
                  if (_busy) const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                ]),
              ),
              if (group != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ClassProgressStrip(
                    exams: group,
                    // Geniş ekranda bütün sınıflar görünsün (alt alta sarılır).
                    wrap: !_mobile && MediaQuery.sizeOf(context).width >= 700,
                    selected: _classFilter,
                    onSelect: (v) => setState(() => _classFilter = v),
                  ),
                ),
              if (_batchTotal > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Row(children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: _batchDone / _batchTotal,
                          minHeight: 8,
                          color: NColors.emerald,
                          backgroundColor: Colors.white12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('$_batchDone / $_batchTotal', style: const TextStyle(color: Colors.white, fontFeatures: tabular)),
                    TextButton(
                      onPressed: _cancel ? null : () => setState(() => _cancel = true),
                      child: Text(tr('Durdur'), style: TextStyle(color: NColors.coral)),
                    ),
                  ]),
                ),
              if (_status.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(children: [
                    Expanded(child: Text(_status, style: const TextStyle(color: Colors.white70))),
                    if (!_busy && _entries.any(problem))
                      FilterChip(
                        label: Text(tr('Yalnızca sorunlular')),
                        selected: _onlyProblems,
                        onSelected: (v) => setState(() => _onlyProblems = v),
                      ),
                  ]),
                ),
              if (_phone != null) _PhonePanel(host: _phone!, addresses: _phoneAddrs, phone: _phoneName ?? ScanScreen.debugPhone?.$1, count: ScanScreen.debugPhone?.$2 ?? _phoneCount, onStop: _stopPhone),
              Expanded(
                child: _entries.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Icon(Icons.document_scanner_outlined, size: 72, color: NColors.emerald),
                          const SizedBox(height: 16),
                          Text(
                            tr('Cevap kâğıtlarının fotoğraflarını ya da tarayıcıdan çıkan çok sayfalı PDF\'i seçin. PDF\'teki her sayfa bir kâğıt sayılır, hepsi tek seferde okunur. Kâğıdın dört köşesindeki siyah kareler görünür olmalı.'),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70, height: 1.5),
                          ),
                          if (!_mobile && _phone == null) ...[
                            const SizedBox(height: 10),
                            Text(
                              tr('Telefonla okutmak için "Telefondan al"a basın: telefonda Netice ile okuttuğunuz her kâğıt aynı Wi-Fi üzerinden anında buraya gelir.'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white70, height: 1.5),
                            ),
                          ],
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: _busy ? null : _trySample,
                            child: Text(tr('Kâğıt basmadan örnek formla dene'), style: TextStyle(color: NColors.emerald)),
                          ),
                        ]),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: shown.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (_, i) => _EntryCard(
                          entry: shown[i],
                          exam: exam,
                          students: students,
                          missing: missing,
                          group: group,
                        ),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                // Ana iş (galeri / dosya) tam genişlikte; örnek form altta ikincil düğme.
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Row(children: [
                    if (_mobile) ...[
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _busy ? null : _pickGallery,
                          icon: const Icon(Icons.photo_library_outlined),
                          label: Text(tr('Galeriden seç')),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Tarayıcıdan çıkan çok sayfalı PDF: her sayfa bir kâğıt,
                      // hepsi tek seferde okunur.
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _busy ? null : () => _pickFiles(pdfOnly: true),
                          icon: const Icon(Icons.picture_as_pdf_outlined),
                          label: Text(tr('Taranmış PDF')),
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _busy ? null : _pickFiles,
                          icon: const Icon(Icons.add_photo_alternate_outlined),
                          label: Text(tr('Fotoğraf / PDF seç')),
                        ),
                      ),
                      // Telefonda Netice ile okunan kâğıtlar Wi-Fi ile buraya gelir
                      // (açıkken kod paneli üstte görünür).
                      if (_phone == null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _startPhone,
                          icon: const Icon(Icons.phonelink_rounded),
                          label: Text(tr('Telefondan al')),
                        ),
                      ),
                      ],
                    ],
                  ]),
                  const SizedBox(height: 6),
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: Colors.white70),
                    onPressed: _busy ? null : _trySample,
                    icon: const Icon(Icons.auto_awesome, size: 18),
                    label: Text(tr('Örnek form')),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(tr('Bitir ve sonuçlar'), style: TextStyle(color: Colors.white)),
                ),
              ),
            ]),
          ),
        ),
      ))),
    );
  }
}

/// "Telefondan al" açıkken: eşleşme kodu, adres ve telefondaki adımlar.
class _PhonePanel extends StatelessWidget {
  final PhoneLinkHost host;
  final List<String> addresses;
  final String? phone;
  final int count;
  final VoidCallback onStop;
  const _PhonePanel({required this.host, required this.addresses, required this.phone, required this.count, required this.onStop});

  @override
  Widget build(BuildContext context) {
    const muted = TextStyle(color: Colors.white70, height: 1.45);
    Widget step(int n, String text) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: NColors.emerald, shape: BoxShape.circle),
              child: Text('$n', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: muted)),
          ]),
        );
    final connected = phone != null;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NColors.darkSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: NColors.emerald.withValues(alpha: 0.55)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(connected ? Icons.phonelink_ring_rounded : Icons.wifi_tethering_rounded, color: NColors.emerald),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              connected
                  ? tr('{0} bağlı · {1} kâğıt geldi', [phone, count])
                  : tr('Telefon bekleniyor · bu ekranı açık tutun'),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
            ),
          ),
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            onPressed: onStop,
            icon: const Icon(Icons.stop_rounded, size: 18),
            label: Text(tr('Durdur')),
          ),
        ]),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, c) {
          final code = Column(children: [
            Text(tr('EŞLEŞME KODU'), style: const TextStyle(fontSize: 11, letterSpacing: 1.2, color: Colors.white60, fontWeight: FontWeight.w700)),
            Text(host.pin,
                style: const TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w800, letterSpacing: 10, fontFeatures: tabular)),
            if (addresses.isNotEmpty)
              Text(tr('Adres: {0}', [addresses.map((a) => host.port == phoneLinkPort ? a : '$a:${host.port}').join(' · ')]),
                  style: const TextStyle(color: Colors.white60, fontSize: 12.5)),
          ]);
          final steps = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            step(1, tr('Telefonu bu bilgisayarla aynı Wi-Fi ağına bağlayın.')),
            step(2, tr('Telefonda Netice\'yi açın, "Okut"a basın ve "Bilgisayara okut"u seçin.')),
            step(3, tr('Listede bu bilgisayara dokunun ve yandaki kodu yazın.')),
            step(4, tr('Kâğıtları telefonun kamerasına gösterin. Her kâğıt anında buraya gelir.')),
          ]);
          return c.maxWidth >= 560
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  SizedBox(width: 200, child: code),
                  const SizedBox(width: 16),
                  Expanded(child: steps),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [code, const SizedBox(height: 12), steps]);
        }),
        if (Platform.isWindows) ...[
          const SizedBox(height: 4),
          Text(tr('Windows güvenlik duvarı izin sorarsa "Erişime izin ver"e basın.'),
              style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ]),
    );
  }
}

/// Kâğıdın depodaki güncel hâli (görüntü eklendi, öğrencisi bulundu…).
Sheet _current(AppStore store, Sheet s) =>
    store.sheets.where((x) => identical(x, s)).firstOrNull ??
    store.sheets.where((x) => identical(x.answers, s.answers)).firstOrNull ??
    s;

/// Okuma listesindeki bir satır: yeşil tik (okundu), turuncu ünlem (işaret
/// kontrolü), kırmızı X (öğrenci tespit edilemedi ya da form okunamadı).
/// Kırmızı X satırında formun okunamayan bölgesi ve olası öğrenciler yazılır.
class _EntryCard extends StatelessWidget {
  final _ScanEntry entry;
  final Exam exam;
  final Map<String, Student> students;
  final List<Student> missing;
  final List<Exam>? group;
  const _EntryCard({required this.entry, required this.exam, required this.students, required this.missing, this.group});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final raw = entry.sheet;
    Widget mark(Color c, IconData icon) => CircleAvatar(
          backgroundColor: c.withValues(alpha: 0.18),
          child: Icon(icon, color: c),
        );
    // Kırmızı X: dolu kırmızı daire, beyaz çarpı; kartın kenarı da kırmızı.
    const redX = CircleAvatar(
      backgroundColor: NColors.coral,
      child: Icon(Icons.close_rounded, color: Colors.white, size: 26),
    );
    final redBorder = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: NColors.coral, width: 2),
    );
    Widget line(String text, Color color, {bool bold = false}) => Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(text, style: TextStyle(color: color, fontWeight: bold ? FontWeight.w600 : null, height: 1.35)),
        );
    // Form hiç okunamadı: kaynak, neden ve kâğıdı gelmeyen öğrenciler.
    if (raw == null) {
      return Card(
        shape: redBorder,
        child: ListTile(
          leading: redX,
          title: Text(tr('Form okunamadı'), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            line(entry.source, t.colorScheme.onSurfaceVariant),
            line(tr('Okunamayan bölge: {0}', [entry.region ?? tr('formun tamamı')]), NColors.coral, bold: true),
            if (entry.error != null) line(entry.error!, t.colorScheme.onSurfaceVariant),
            if (missing.isNotEmpty && missing.length <= 3)
              line(tr('Kâğıdı henüz okunmayan: {0}', [missing.map((s) => '${s.fullName} (${s.number})').join(', ')]),
                  t.colorScheme.onSurfaceVariant),
          ]),
        ),
      );
    }
    final sheet = _current(store, raw);
    final placedIn = store.examById(sheet.examId) ?? exam;
    final r = Scorer.score(placedIn, sheet);
    final st = students[sheet.studentId];
    final reviewN = sheet.answers.where((a) => a.needsReview).length;
    final g = group;
    Widget titled(String text, {bool badge = true}) => Row(children: [
          if (g != null && badge) ...[ClassBadge(placedIn.className), const SizedBox(width: 8)],
          Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700))),
        ]);
    // Toplu okuma: kâğıdın sınıfı bulunamadı; öğretmen sınıfı ve öğrenciyi seçer.
    if (st == null && g != null && sheet.unplaced) {
      return Card(
        shape: redBorder,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ListTile(
              leading: redX,
              title: titled(tr('Sınıfı bulunamadı'), badge: false),
              subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                line(entry.source, t.colorScheme.onSurfaceVariant),
                line(unplacedReason(store, sheet, g), NColors.coral, bold: true),
              ]),
              trailing: Text(fmt1(r.score),
                  style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, fontFeatures: tabular)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FilledButton.icon(
                  key: const Key('sinif_sec'),
                  style: FilledButton.styleFrom(
                    backgroundColor: NColors.buttonBg(t.brightness == Brightness.dark),
                    foregroundColor: NColors.buttonFg(t.brightness == Brightness.dark),
                  ),
                  onPressed: () => showPlaceSheet(context, sheet, g),
                  icon: const Icon(Icons.how_to_reg_rounded),
                  label: Text(tr('Sınıf ve öğrenci seç')),
                ),
              ),
            ),
          ]),
        ),
      );
    }
    if (st == null) {
      final sug = store.suggestStudents(sheet);
      return Card(
        shape: redBorder,
        child: ListTile(
          leading: redX,
          title: titled(tr('Öğrenci tespit edilemedi')),
          subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            line('${entry.source} · ${unmatchedLabel(sheet)}', t.colorScheme.onSurfaceVariant),
            line(tr('Okunamayan bölge: {0}', [unmatchedReason(store, sheet)]), NColors.coral, bold: true),
            if (sug.isNotEmpty)
              line(tr('Olası öğrenci: {0}', [sug.map((s) => '${s.fullName} (${s.number})').join(', ')]),
                  t.colorScheme.onSurfaceVariant),
            line(tr('Sonuçlar > Kontrol bölümünden öğrenciyi seçebilirsiniz.'), t.colorScheme.onSurfaceVariant),
          ]),
          trailing: Text(fmt1(r.score),
              style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, fontFeatures: tabular)),
        ),
      );
    }
    final note = autoMatchNote(sheet);
    final warn = reviewN > 0 || sheet.bookletIssue != null;
    return Card(
      child: ListTile(
        leading: warn ? mark(NColors.amber, Icons.priority_high) : mark(NColors.emerald, Icons.check),
        title: titled('${st.fullName} · ${st.number}'),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (note != null) line(note, NColors.emerald, bold: true),
          if (bookletIssueText(sheet) != null) line(bookletIssueText(sheet)!, NColors.amber, bold: true),
          warn
              ? Text(reviewN > 0 ? tr('{0} işaret kontrol bekliyor', [reviewN]) : tr('Kitapçık türü kontrol bekliyor'),
                  style: const TextStyle(color: NColors.amber))
              : DybText(r.correct, r.wrong, r.blank),
        ]),
        trailing: Text(fmt1(r.score),
            style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, fontFeatures: tabular)),
      ),
    );
  }
}

/// Form hiç okunamadığında hangi bölgenin bulunamadığı (Türkçe ham hata metninden).
String _regionOf(String raw) {
  if (raw.startsWith('Cevap kutusu')) return tr('köşedeki cevap kutusu');
  if (raw.startsWith('Kâğıt bulunamadı')) return tr('kâğıdın kenarları');
  if (raw.contains('köşe')) return tr('formun dört köşesindeki siyah kareler');
  return tr('formun tamamı');
}

GrayImage _rgbaToGray(Uint8List rgba, int w, int h) {
  final out = Uint8List(w * h);
  for (var i = 0, j = 0; i < out.length; i++, j += 4) {
    out[i] = ((rgba[j] * 299 + rgba[j + 1] * 587 + rgba[j + 2] * 114) ~/ 1000);
  }
  return GrayImage(w, h, out);
}

class _Job {
  final GrayImage image;
  final MixedSpec spec;
  _Job(this.image, this.spec);
}

/// Okunamayan sayfa: hata ve sayfanın küçük görüntüsü.
class _ReadFail {
  final Object error;
  final Uint8List? preview;

  /// Görüntüye bakılarak bulunan asıl neden.
  final ScanCause cause;
  _ReadFail(this.error, this.preview, this.cause);
}

/// Okunan kâğıt (sonuç, düzleştirilmiş görüntü, başka sınavın kimliği) ya da [_ReadFail].
Object _readJob(_Job j) {
  try {
    final (r, used, other) = readSheetMixed(j.image, j.spec);
    Uint8List? jpeg;
    try {
      jpeg = sheetJpeg(j.image, r, used);
    } catch (_) {}
    return (r, jpeg, other);
  } catch (e) {
    Uint8List? preview;
    try {
      preview = previewJpeg(j.image);
    } catch (_) {}
    var cause = ScanCause.other;
    try {
      cause = ScanDiagnosis.diagnose(j.image, e is OmrException ? e.message : '$e');
    } catch (_) {}
    return _ReadFail(e is OmrException ? e : '$e', preview, cause);
  }
}

class _RgbaJob {
  final Uint8List rgba;
  final int w, h;
  final MixedSpec spec;
  _RgbaJob(this.rgba, this.w, this.h, this.spec);
}

Object _readRgbaJob(_RgbaJob j) => _readJob(_Job(_rgbaToGray(j.rgba, j.w, j.h), j.spec));

int? _pageCountJob(Uint8List bytes) => pdfPageCount(bytes);

GrayImage? _decodeJob(Uint8List bytes) => GrayImage.decode(bytes);

class _Sample {
  final int questions, choices;
  final Map<int, List<int>> answers;
  final String? number;
  final int digits;
  _Sample(this.questions, this.choices, this.answers, this.number, this.digits);
}

GrayImage _sampleJob(_Sample s) {
  final raster = FormRaster(FormLayout(questionCount: s.questions, choiceCount: s.choices, digits: s.digits));
  return GrayImage.fromImage(raster.render(answers: s.answers, studentNumber: s.number));
}
