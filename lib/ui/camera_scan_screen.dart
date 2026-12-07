
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../core/phone_link.dart';
import '../core/scoring.dart';
import '../core/store.dart' show BulkScan, ScanStatus, specFor;
import '../main.dart';
import '../omr/form_layout.dart';
import '../omr/frame_quality.dart';
import '../omr/omr_reader.dart';
import '../omr/sheet_reader.dart';
import '../omr/kid_layout.dart';
import '../omr/serial_scanner.dart';
import 'bulk_scan_ui.dart';
import 'scan_feedback.dart';
import 'exam_screen.dart';
import 'review_screen.dart' show autoMatchNote, bookletIssueText, unmatchedReason;
import 'rate_share.dart';
import 'scan_screen.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Kamerayla seri okuma: deklanşör yok. Kâğıt çerçeveye girince dört köşe
/// işareti bulunur, iki ardışık karede aynı okunursa kaydedilir; titreşim
/// ve ses verilir. Öğretmen bir sonraki kâğıdı koyar.
class CameraScanScreen extends StatefulWidget {
  final String examId;

  /// Sınav ekranından açıldıysa "Bitir" o ekrana geri döner (aynı sınav
  /// ekranı ikinci kez açılmaz; geri tuşu tek basışta öncekine gider).
  final bool fromExam;

  /// Tüm sınıfların toplu okunması: okunacak sınıfların sınavları
  /// (null = yalnız [examId] sınıfı).
  final List<String>? classIds;

  /// Toplu okumada formdaki sınav kodu sınıfı belirlesin mi.
  final bool trustCode;

  /// Telefondan bilgisayara okutma: kâğıtlar bu telefonda kaydedilmez,
  /// okunur okunmaz Wi-Fi ile bilgisayara gönderilir ([examId] kullanılmaz).
  final PhoneLinkSession? remote;
  const CameraScanScreen(
      {super.key, required this.examId, this.fromExam = false, this.classIds, this.trustCode = false, this.remote});

  @override
  State<CameraScanScreen> createState() => _CameraScanScreenState();
}

class _CameraScanScreenState extends State<CameraScanScreen> with WidgetsBindingObserver {
  /// Başarılı okumada ekran parlaması.
  final _flash = ValueNotifier<int>(0);
  CameraController? _controller;
  String? _error;
  bool _busy = false;
  _FrameJob? _lastJob;
  bool _torch = false;
  DateTime _lastFrame = DateTime.fromMillisecondsSinceEpoch(0);
  /// Çocuk sınavı: köşedeki küçük cevap kutusu okunur.
  late final bool _kid = widget.remote?.exam.spec.kids ?? StoreScope.of(context).examById(widget.examId)?.kidForm ?? false;

  /// Bilgisayara okutmada son yanıt (öğrenci, sayaç).
  PhoneLinkReply? _reply;
  int _sending = 0;
  late final _scanner = SerialScanner(releaseAfter: _kid ? 3 : 0);
  Sheet? _lastSheet;
  String get _frameHint => _kid
      ? tr('Köşedeki cevap kutusunu dört siyah karesi görünecek şekilde çerçeveye alın')
      : tr('Kâğıdı dört köşesi görünecek şekilde çerçeveye alın');
  late String _hint = _frameHint;
  bool _warn = false;
  FrameAdvice? _pendingAdvice;
  int _sessionCount = 0;

  /// Oturum başındaki "kontrol bekleyen" kâğıt sayısı; puan isteği yalnız
  /// sorunsuz geçen bir okuma oturumundan sonra gösterilir.
  int? _reviewAtStart;
  bool _rateAsked = false;

  /// Başarılı bir okuma oturumundan (en az 10 kâğıt, yeni kontrol gerektiren
  /// kâğıt yok) çıkarken, daha önce puan verilmediyse yıldız penceresi açılır.
  bool _shouldAskRating(int review) {
    if (widget.remote != null || !autoRatePromptAllowed) return false;
    final store = StoreScope.of(context);
    return !_rateAsked && _sessionCount >= 10 && review <= (_reviewAtStart ?? review) && store.rating == 0 && !store.ratePrompted;
  }

  Future<void> _close(int review) async {
    if (_shouldAskRating(review)) {
      _rateAsked = true;
      await showRateDialog(context);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final s = StoreScope.of(context);
        ScanFeedback.warmUp(s.scanMelody);
        if (s.errorSound) ScanFeedback.warmUpError(s.errorMelody);
      }
    });
    _start();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _flash.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      c.dispose();
      _controller = null;
    } else if (state == AppLifecycleState.resumed) {
      _start();
    }
  }

  Future<void> _start() async {
    try {
      final cams = await availableCameras();
      if (cams.isEmpty) {
        setState(() => _error = tr('Bu cihazda kamera bulunamadı.'));
        return;
      }
      final back = cams.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cams.first);
      final c = CameraController(
        back,
        ResolutionPreset.veryHigh,
        enableAudio: false,
        imageFormatGroup: defaultTargetPlatform == TargetPlatform.iOS ? ImageFormatGroup.bgra8888 : ImageFormatGroup.yuv420,
      );
      await c.initialize();
      try {
        await c.setFocusMode(FocusMode.auto);
      } catch (_) {}
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() {
        _controller = c;
        _error = null;
      });
      await c.startImageStream(_onFrame);
    } on CameraException catch (e) {
      setState(() => _error = e.code.contains('Denied')
          ? tr('Kamera izni verilmedi. Telefonun Ayarlar > Uygulamalar > Netice > İzinler bölümünden kameraya izin verin.')
          : tr('Kamera açılamadı: {0}', [e.description ?? e.code]));
    }
  }

  void _onFrame(CameraImage frame) {
    final now = DateTime.now();
    if (_busy || now.difference(_lastFrame).inMilliseconds < 250) return;
    _busy = true;
    _lastFrame = now;
    final remote = widget.remote;
    final exam = remote == null ? StoreScope.of(context).examById(widget.examId)! : null;
    final p = frame.planes.first;
    final job = _FrameJob(
      bytes: Uint8List.fromList(p.bytes),
      width: frame.width,
      height: frame.height,
      bytesPerRow: p.bytesPerRow,
      bgra: frame.format.group == ImageFormatGroup.bgra8888,
      quarterTurns: (_controller?.description.sensorOrientation ?? 90) ~/ 90,
      spec: remote?.exam.spec ?? specFor(StoreScope.of(context), exam!),
    );
    compute(_readFrame, job).then((out) {
      if (!mounted) return;
      final (r, advice) = out;
      if (r != null) _lastJob = job;
      final accepted = _scanner.feed(r);
      if (accepted != null) {
        if (remote != null) {
          _sendToPc(remote, accepted);
        } else {
          _accept(exam!, accepted);
        }
      } else {
        _showAdvice(r != null ? FrameAdvice.ok : advice);
      }
    }).whenComplete(() => _busy = false);
  }

  /// Canlı ipucu: aynı sorun iki ardışık karede görülürse gösterilir (titreşmesin diye).
  void _showAdvice(FrameAdvice a) {
    final confirmed = a == FrameAdvice.ok || a == _pendingAdvice;
    _pendingAdvice = a;
    if (!confirmed) return;
    final text = switch (a) {
      FrameAdvice.tooDark => _torch ? tr('Ortam karanlık · daha aydınlık bir yere geçin') : tr('Ortam karanlık · feneri açın'),
      FrameAdvice.glare => tr('Işık yansıyor · telefonu biraz eğin'),
      FrameAdvice.blurry => tr('Görüntü bulanık · telefonu sabit tutun'),
      FrameAdvice.tooFar => tr('Biraz yaklaşın'),
      FrameAdvice.tilted => tr('Telefonu kâğıda paralel tutun'),
      FrameAdvice.edge => tr('Köşeler sığmıyor · biraz uzaklaşın'),
      FrameAdvice.ok => _scanner.formVisible ? tr('Form algılandı · okunuyor') : _frameHint,
    };
    if (text == _hint) return;
    setState(() {
      _hint = text;
      _warn = a != FrameAdvice.ok;
    });
  }

  /// Toplu okumada sınıfların sınavları (yoksa null).
  List<Exam>? get _group {
    final ids = widget.classIds;
    if (ids == null || ids.length < 2) return null;
    final store = StoreScope.of(context);
    return [for (final id in ids) ?store.examById(id)];
  }

  void _accept(Exam exam, OmrResult r) {
    final store = StoreScope.of(context);
    final group = _group;
    final sheet = store.addScan(exam, r, bulk: group == null ? null : BulkScan(group, trustCode: widget.trustCode));
    final status = store.lastScanStatus;
    if (status == ScanStatus.duplicate) {
      ScanFeedback.duplicate(store);
      setState(() {
        _hint = tr('Bu kâğıt zaten okunmuştu · sıradakini koyun');
        _warn = true;
      });
      return;
    }
    // İşaretli kâğıt görüntüsü arka planda hazırlanıp kâğıda bağlanır.
    final job = _lastJob;
    if (job != null) {
      compute(_rectifyFrame, job).then((jpeg) {
        if (jpeg != null) store.attachSheetImage(sheet, jpeg);
      });
    }
    if (sheet.examId != exam.id && group == null) {
      toast(context, tr('Bu kâğıt "{0}" sınavına ait; oraya kaydedildi.', [store.examById(sheet.examId)?.name]));
    }
    if (status == ScanStatus.conflict) {
      toast(context, tr('Bu numarayla farklı cevaplı bir kâğıt zaten okunmuştu. Yeni kâğıt "Kontrol" listesine alındı; kimin olduğunu oradan seçin.'));
    }
    // Numarası eksik kâğıtlar sınıf listesinden tamamlanır (bu kâğıt ya da
    // daha önce eşleşmeyen bir kâğıt: kalan tek öğrenci gibi).
    final found = store.resolveUnmatched(store.examById(sheet.examId) ?? exam);
    if (group != null) found.addAll(store.resolveUnplaced(group));
    final current = found[sheet] ?? sheet;
    final unknown = current.studentId == null;
    if (unknown) {
      ScanFeedback.failed(store);
    } else {
      ScanFeedback.success(store);
      _flash.value++;
    }
    final others = found.keys.where((k) => !identical(k, sheet)).length;
    if (others > 0) toast(context, tr('{0} kâğıdın sahibi sınıf listesinden bulundu.', [others]));
    setState(() {
      _lastSheet = current;
      _sessionCount++;
      final cls = store.examById(current.examId)?.className ?? '';
      _hint = current.unplaced
          ? tr('Sınıfı bulunamadı · kâğıt ayrı listede bekliyor')
          : unknown
              ? tr('Öğrenci tespit edilemedi · kâğıt Kontrol listesine alındı')
              : status == ScanStatus.replaced
                  ? tr('Yeniden okundu · önceki okumanın yerine geçti')
                  : group != null
                      ? tr('Okundu · {0} sınıfına yerleşti · sıradakini koyun', [cls])
                      : tr('Okundu · sıradaki kâğıdı koyun');
      _warn = unknown;
    });
  }

  /// Bilgisayara okutma: kâğıdı (işaretler + düzleştirilmiş görüntü)
  /// bilgisayara gönderir; kayıt ve öğrenci eşleştirme orada yapılır.
  Future<void> _sendToPc(PhoneLinkSession remote, OmrResult r) async {
    final store = StoreScope.of(context);
    final job = _lastJob;
    setState(() {
      _sending++;
      _hint = tr('Bilgisayara gönderiliyor…');
      _warn = false;
    });
    try {
      final jpeg = job == null ? null : await compute(_rectifyFrame, job);
      final reply = await remote.client.sendSheet(r, jpeg);
      if (!mounted) return;
      final unknown = reply.status == 'unknown';
      if (reply.status == 'duplicate') {
        ScanFeedback.duplicate(store);
      } else if (unknown) {
        ScanFeedback.failed(store);
      } else {
        ScanFeedback.success(store);
        _flash.value++;
      }
      setState(() {
        _reply = reply;
        if (reply.status != 'duplicate') _sessionCount++;
        _hint = switch (reply.status) {
          'duplicate' => tr('Bu kâğıt zaten okunmuştu · sıradakini koyun'),
          'unknown' => tr('Öğrenci tespit edilemedi · kâğıt Kontrol listesine alındı'),
          'replaced' => tr('Yeniden okundu · önceki okumanın yerine geçti'),
          'conflict' => tr('Bu numarayla farklı cevaplı bir kâğıt zaten var. Kâğıt "Kontrol" listesine alındı.'),
          _ => tr('Bilgisayara gönderildi · sıradaki kâğıdı koyun'),
        };
        _warn = unknown || reply.status == 'duplicate' || reply.status == 'conflict';
      });
    } catch (_) {
      if (!mounted) return;
      ScanFeedback.failed(store);
      setState(() {
        _hint = tr('Bilgisayara ulaşılamadı. Bilgisayarda "Telefondan al" açık mı? Kâğıdı çekip yeniden gösterin.');
        _warn = true;
      });
    } finally {
      _sending--;
    }
  }

  Future<void> _toggleTorch() async {
    final c = _controller;
    if (c == null) return;
    try {
      await c.setFlashMode(_torch ? FlashMode.off : FlashMode.torch);
      setState(() => _torch = !_torch);
    } catch (_) {}
  }


  /// Kamera görüntüsü, köşe kılavuzu ve canlı ipucu.
  Widget _cameraView(double? ratio) {
    final c = _controller;
    return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Container(
                  color: NColors.darkSurface,
                  child: _error != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, height: 1.5)),
                          ),
                        )
                      : (c == null || !c.value.isInitialized)
                          ? const Center(child: CircularProgressIndicator(color: NColors.emerald))
                          : Stack(fit: StackFit.expand, children: [
                              FittedBox(
                                fit: BoxFit.cover,
                                child: SizedBox(
                                  width: c.value.previewSize?.height ?? 1080,
                                  height: c.value.previewSize?.width ?? 1920,
                                  child: CameraPreview(c),
                                ),
                              ),
                              IgnorePointer(child: CustomPaint(painter: _GuidePainter(active: _scanner.formVisible, ratio: ratio))),
                              Positioned(
                                top: 14,
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: _Pill(
                                        key: ValueKey(_hint),
                                        text: _hint,
                                        dark: true,
                                        icon: _warn ? Icons.lightbulb_outline_rounded : null,
                                        iconColor: NColors.amber),
                                  ),
                                ),
                              ),
                            ]),
                ),
              ),
            );
  }

  /// Telefondan bilgisayara okutma görünümü: kâğıtlar bilgisayara gider.
  Widget _buildRemote(BuildContext context, PhoneLinkSession remote) {
    final x = remote.exam;
    final reply = _reply;
    return SuccessFlash(
      pulse: _flash,
      child: Scaffold(
        backgroundColor: NColors.darkBg,
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Row(children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back, color: Colors.white)),
                Expanded(
                  child: Column(children: [
                    Text('${x.className} · ${x.name}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                    Text(tr('{0} soru · {1} şık', [x.spec.questions, x.spec.choices]),
                        style: const TextStyle(color: Colors.white60, fontSize: 12)),
                  ]),
                ),
                IconButton(
                  tooltip: tr('Fener'),
                  onPressed: _toggleTorch,
                  icon: Icon(_torch ? Icons.flashlight_on : Icons.flashlight_off_outlined, color: Colors.white),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 6, children: [
                _Pill(
                  icon: Icons.computer_rounded,
                  iconColor: NColors.emerald,
                  text: tr('Bilgisayara bağlı: {0}', [remote.client.pc.teacher.isEmpty ? remote.client.pc.address : remote.client.pc.teacher]),
                ),
                _Pill(text: tr('{0} okundu', ['${reply?.read ?? 0}${(reply?.total ?? 0) > 0 ? ' / ${reply!.total}' : ''}'])),
              ]),
            ),
            Expanded(child: _cameraView(_kid ? 1 / x.spec.kidLayout.aspect : null)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: reply == null || reply.status == 'duplicate'
                    ? const SizedBox(height: 76, key: ValueKey('empty'))
                    : _RemoteCard(key: ValueKey(_sessionCount), reply: reply),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: GlowButton(
                height: 54,
                label: _sending > 0 ? tr('Bilgisayara gönderiliyor…') : tr('Bitir'),
                icon: Icons.check_rounded,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final remote = widget.remote;
    if (remote != null) return _buildRemote(context, remote);
    final exam = store.examById(widget.examId)!;
    final group = _group;
    final all = group ?? [exam];
    final read = all.fold<int>(0, (n, e) => n + store.sheetsOf(e.id).length);
    final total = all.fold<int>(0, (n, e) => n + store.studentsOf(e.className).length);
    final review = all.fold<int>(0, (n, e) => n + store.sheetsOf(e.id).where((s) => s.needsReview).length);
    final lost = group == null ? 0 : store.unplacedIn(group).length;
    _reviewAtStart ??= review;

    return PopScope(
      canPop: !_shouldAskRating(review),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close(review);
      },
      child: SuccessFlash(pulse: _flash, child: Scaffold(
      backgroundColor: NColors.darkBg,
      body: SafeArea(
        child: Column(children: [
          // Üst çubuk
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(children: [
              IconButton(
                onPressed: () => _close(review),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              Expanded(
                child: Column(children: [
                  Text(group == null ? '${exam.className} · ${exam.name}' : '${exam.name} · ${tr('Tüm sınıflar')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  Text(
                      group == null
                          ? tr('{0} soru · {1} şık', [exam.questionCount, exam.choiceCount])
                          : tr('{0} sınıf · {1} soru · {2} şık', [group.length, exam.questionCount, exam.choiceCount]),
                      style: const TextStyle(color: Colors.white60, fontSize: 12)),
                ]),
              ),
              IconButton(
                tooltip: tr('Fener'),
                onPressed: _toggleTorch,
                icon: Icon(_torch ? Icons.flashlight_on : Icons.flashlight_off_outlined, color: Colors.white),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _Pill(
                icon: Icons.circle,
                iconColor: NColors.emerald,
                text: tr('Seri mod açık'),
              ),
              const SizedBox(width: 8),
              _Pill(text: tr('{0} okundu', ['$read${total > 0 ? ' / $total' : ''}'])),
              if (group != null) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  key: const Key('sinif_ilerleme'),
                  onTap: () => showBulkProgressSheet(context, group),
                  child: _Pill(
                    icon: lost > 0 ? Icons.help_outline_rounded : Icons.grid_view_rounded,
                    iconColor: lost > 0 ? NColors.coral : NColors.emerald,
                    text: lost > 0 ? tr('Sınıfı bulunamadı: {0}', [lost]) : tr('Sınıflar'),
                  ),
                ),
              ],
            ]),
          ),
          // Kamera
          Expanded(child: _cameraView(_kid ? 1 / kidLayoutFor(exam)!.aspect : null)),
          // Son okunan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, a) => SlideTransition(
                position: Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(a),
                child: FadeTransition(opacity: a, child: child),
              ),
              child: _lastSheet == null
                  ? const SizedBox(height: 76, key: ValueKey('empty'))
                  : _LastCard(key: ValueKey(_sessionCount), exam: exam, sheet: _lastSheet!, group: group),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: review > 0 ? NColors.amber : Colors.white,
                    side: BorderSide(color: review > 0 ? NColors.amber.withValues(alpha: 0.6) : Colors.white24),
                    backgroundColor: Colors.white.withValues(alpha: 0.04),
                    minimumSize: const Size(0, 54),
                  ),
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => ScanScreen(examId: exam.id, classIds: widget.classIds, trustCode: widget.trustCode))),
                  icon: Icon(review > 0 ? Icons.priority_high_rounded : Icons.photo_library_outlined),
                  label: Text(review > 0 ? 'Kontrol ($review)' : tr('Galeri / PDF')),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: GlowButton(
                  height: 54,
                  label: tr('Bitir ve sonuçlar'),
                  icon: Icons.check_rounded,
                  onPressed: () => widget.fromExam
                      ? Navigator.of(context).maybePop()
                      : Navigator.of(context)
                          .pushReplacement(MaterialPageRoute(builder: (_) => ExamScreen(examId: exam.id))),
                ),
              ),
            ]),
          ),
        ]),
      ),
    )));
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color? iconColor;
  final bool dark;
  const _Pill({super.key, required this.text, this.icon, this.iconColor, this.dark = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: dark ? Colors.black.withValues(alpha: 0.55) : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: icon == Icons.circle ? 9 : 15, color: iconColor), const SizedBox(width: 6)],
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600, fontFeatures: tabular)),
        ]),
      );
}

/// Bilgisayara okutmada son kâğıt: bilgisayarın bulduğu öğrenci.
class _RemoteCard extends StatelessWidget {
  final PhoneLinkReply reply;
  const _RemoteCard({super.key, required this.reply});

  @override
  Widget build(BuildContext context) {
    final unknown = reply.status == 'unknown';
    final warn = reply.status == 'conflict';
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 18, 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: unknown || warn ? null : emeraldGradient,
            color: unknown ? NColors.coral : (warn ? NColors.amber.withValues(alpha: 0.2) : null),
            shape: BoxShape.circle,
          ),
          child: Icon(unknown ? Icons.close_rounded : (warn ? Icons.priority_high_rounded : Icons.check_rounded),
              color: warn ? NColors.amber : Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(reply.student == null ? tr('Öğrenci tespit edilemedi') : '${reply.student} · ${reply.number ?? ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: NColors.ink, fontWeight: FontWeight.w700, fontSize: 16)),
            const SizedBox(height: 2),
            Text(
              reply.otherExam != null
                  ? tr('Bu kâğıt "{0}" sınavına ait; oraya kaydedildi.', [reply.otherExam])
                  : unknown
                      ? tr('Bilgisayarda Kontrol listesinden öğrenciyi seçin.')
                      : tr('Bilgisayara kaydedildi'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: unknown ? const Color(0xFFC2410C) : const Color(0xFF047857), fontWeight: FontWeight.w600),
            ),
          ]),
        ),
        const Icon(Icons.computer_rounded, color: Color(0xFF047857)),
      ]),
    );
  }
}

class _LastCard extends StatelessWidget {
  final Exam exam;
  final Sheet sheet;
  final List<Exam>? group;
  const _LastCard({super.key, required this.exam, required this.sheet, this.group});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final st = store.studentById[sheet.studentId];
    final placedIn = store.examById(sheet.examId) ?? exam;
    final r = Scorer.score(placedIn, sheet);
    final lost = group != null && sheet.unplaced;
    final warn = sheet.needsReview;
    // Öğrenci bulunamadı: kırmızı X, okunamayan bölge.
    final unknown = st == null;
    final note = unknown ? null : autoMatchNote(sheet);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 18, 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            gradient: warn ? null : emeraldGradient,
            color: unknown ? NColors.coral : (warn ? NColors.amber.withValues(alpha: 0.2) : null),
            shape: BoxShape.circle,
          ),
          child: Icon(unknown ? Icons.close_rounded : (warn ? Icons.priority_high_rounded : Icons.check_rounded),
              color: unknown || !warn ? Colors.white : NColors.amber),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              if (group != null && !lost) ...[ClassBadge(placedIn.className), const SizedBox(width: 6)],
              Expanded(
                child: Text(
                    lost
                        ? tr('Sınıfı bulunamadı')
                        : st == null
                            ? tr('Öğrenci tespit edilemedi')
                            : '${st.fullName} · ${st.number}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: NColors.ink, fontWeight: FontWeight.w700, fontSize: 16)),
              ),
            ]),
            const SizedBox(height: 2),
            if (lost)
              Text(unplacedReason(store, sheet, group!),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFFC2410C), fontWeight: FontWeight.w600))
            else if (unknown)
              Text(tr('Okunamayan bölge: {0}', [unmatchedReason(store, sheet)]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFFC2410C), fontWeight: FontWeight.w600))
            else if (note != null)
              Text(note,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.w600))
            else if (warn)
              Text(bookletIssueText(sheet) ?? tr('Kontrol gerekiyor'),
                  maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFFB7791F), fontWeight: FontWeight.w600))
            else
              Theme(data: NTheme.light(), child: DybText(r.correct, r.wrong, r.blank)),
          ]),
        ),
        Text(fmt1(r.score),
            style: const TextStyle(color: NColors.ink, fontSize: 30, fontWeight: FontWeight.w800, fontFeatures: tabular)),
      ]),
    );
  }
}

/// Köşe kılavuzları; form algılanınca zümrüt yeşiline döner.
class _GuidePainter extends CustomPainter {
  final bool active;
  /// Genişlik / yükseklik; null = A4 form.
  final double? boxRatio;
  _GuidePainter({required this.active, double? ratio}) : boxRatio = ratio;

  @override
  void paint(Canvas canvas, Size s) {
    final ratio = boxRatio ?? FormLayout.pageWidth / FormLayout.pageHeight;
    var h = s.height * 0.86, w = h * ratio;
    if (w > s.width * 0.9) {
      w = s.width * 0.9;
      h = w / ratio;
    }
    final r = Rect.fromCenter(center: s.center(Offset.zero), width: w, height: h);
    final p = Paint()
      ..color = active ? NColors.emerald : Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const l = 34.0;
    for (final (c, dx, dy) in [
      (r.topLeft, 1.0, 1.0),
      (r.topRight, -1.0, 1.0),
      (r.bottomRight, -1.0, -1.0),
      (r.bottomLeft, 1.0, -1.0),
    ]) {
      canvas.drawLine(c, c + Offset(l * dx, 0), p);
      canvas.drawLine(c, c + Offset(0, l * dy), p);
    }
  }

  @override
  bool shouldRepaint(_GuidePainter o) => o.active != active || o.boxRatio != boxRatio;
}

class _FrameJob {
  final Uint8List bytes;
  final int width, height, bytesPerRow, quarterTurns;
  final bool bgra;
  final ReadSpec spec;
  _FrameJob({
    required this.bytes,
    required this.width,
    required this.height,
    required this.bytesPerRow,
    required this.bgra,
    required this.quarterTurns,
    required this.spec,
  });
}

/// Karedeki formu yeniden bulup düzleştirilmiş JPEG üretir.
Uint8List? _rectifyFrame(_FrameJob j) {
  try {
    final g = (j.bgra
            ? GrayImage.fromBgra(j.bytes, j.width, j.height, j.bytesPerRow)
            : GrayImage.fromLumaPlane(j.bytes, j.width, j.height, j.bytesPerRow))
        .rotate(j.quarterTurns);
    return sheetJpeg(g, readSheet(g, j.spec), j.spec);
  } catch (_) {
    return null;
  }
}

/// Kareyi okur ve canlı ipucunu hesaplar.
(OmrResult?, FrameAdvice) _readFrame(_FrameJob j) {
  try {
    final g = (j.bgra
            ? GrayImage.fromBgra(j.bytes, j.width, j.height, j.bytesPerRow)
            : GrayImage.fromLumaPlane(j.bytes, j.width, j.height, j.bytesPerRow))
        .rotate(j.quarterTurns);
    OmrResult? r;
    try {
      r = readSheet(g, j.spec);
    } catch (_) {}
    final advice = FrameQuality.assess(g, markers: r?.markers);
    // Hiçbir şey okunmadıysa (yanlış eşleşme) kabul etme.
    if (r != null && r.studentNumber == null && r.questions.every((q) => q.answer.state == MarkState.blank)) r = null;
    return (r, advice);
  } catch (_) {
    return (null, FrameAdvice.ok);
  }
}

/// Telefonda kamera, masaüstünde dosya/PDF okuma ekranı. [classIds] verilirse
/// bu sınıfların kâğıtları birlikte (karışık) okutulur.
Route<void> scanRoute(String examId, {bool fromExam = false, List<String>? classIds, bool trustCode = false}) =>
    MaterialPageRoute(
      builder: (_) => (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)
          ? CameraScanScreen(examId: examId, fromExam: fromExam, classIds: classIds, trustCode: trustCode)
          : ScanScreen(examId: examId, classIds: classIds, trustCode: trustCode),
    );

/// Kullanılmayan değişken uyarısını önlemek için zamanlayıcı türü dışa açılır.
