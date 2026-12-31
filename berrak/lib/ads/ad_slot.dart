import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../ui/widgets.dart';
import 'ads.dart';

/// Sayfadaki reklam yeri. Gösterilecek reklam yoksa hiç yer kaplamaz.
class AdSlot extends StatefulWidget {
  final AdPage page;
  final AdFormat format;
  final EdgeInsets padding;
  const AdSlot.card(this.page, {super.key, this.padding = const EdgeInsets.only(top: 24)}) : format = AdFormat.card;
  const AdSlot.banner(this.page, {super.key, this.padding = const EdgeInsets.fromLTRB(12, 8, 12, 10)})
      : format = AdFormat.banner;

  static bool get video => Platform.isAndroid || Platform.isIOS || Platform.isMacOS || Platform.isWindows;
  @override
  State<AdSlot> createState() => _AdSlotState();
}

class _AdSlotState extends State<AdSlot> {
  final s = AdService.instance;
  int turn = 0, shownTurn = -1;
  Ad? shown;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    s.addListener(_changed);
  }

  @override
  void dispose() {
    s.removeListener(_changed);
    timer?.cancel();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _next() {
    if (mounted) setState(() => turn++);
  }

  @override
  Widget build(BuildContext context) {
    final list = s.adsFor(widget.page, widget.format, video: AdSlot.video, keep: shownTurn == turn ? shown?.id : null);
    if (list.isEmpty) {
      timer?.cancel();
      timer = null;
      return const SizedBox.shrink();
    }
    final all = rotation(list);
    final same = shownTurn == turn ? list.where((a) => a.id == shown?.id).firstOrNull : null;
    final ad = same ?? all[turn % all.length];
    if (same == null) {
      shown = ad;
      shownTurn = turn;
      timer?.cancel();
      timer = null;
      // Çizim sürerken değil, kare bitince sayılır.
      WidgetsBinding.instance.addPostFrameCallback((_) => s.seen(ad));
    }
    if (list.length > 1 && ad.type == AdType.image) timer ??= Timer(Duration(seconds: ad.seconds), _next);
    final banner = widget.format == AdFormat.banner;
    return Padding(
      padding: widget.padding,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: banner ? math.min(728, MediaQuery.sizeOf(context).height * .8) : 720),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(banner ? 16 : 24),
            child: AdView(ad, s.filesFor(ad)!,
                key: ValueKey('${ad.id}/$turn'),
                onEnd: list.length > 1 ? _next : null, onClose: () => s.close(widget.page, widget.format)),
          ),
        ),
      ),
    );
  }
}

class AdView extends StatefulWidget {
  final Ad ad;
  final List<File> files;
  final VoidCallback? onEnd;
  final VoidCallback onClose;
  const AdView(this.ad, this.files, {super.key, this.onEnd, required this.onClose});
  @override
  State<AdView> createState() => _AdViewState();
}

class _AdViewState extends State<AdView> {
  int slide = 0;
  Ad get ad => widget.ad;

  Future<void> _open() async {
    final l = ad.linkAt(slide);
    if (l.isEmpty) return;
    AdService.instance.clicked(ad);
    try {
      await launchUrl(Uri.parse(l), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (mounted) toast(context, 'Bağlantı açılamadı.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final banner = ad.format == AdFormat.banner, link = ad.linkAt(slide), left = ad.left(DateTime.now());
    return AspectRatio(
      aspectRatio: ad.format.ratio,
      child: LayoutBuilder(builder: (context, b) {
        final k = (banner ? b.maxHeight / 80 : b.maxWidth / 380).clamp(.75, 1.35).toDouble();
        return Stack(fit: StackFit.expand, children: [
          Semantics(
            button: link.isNotEmpty, label: 'Reklam',
            child: Material(
              color: const Color(0xFF0B1F19),
              child: InkWell(
                onTap: link.isEmpty ? null : _open,
                child: switch (ad.type) {
                  AdType.image => AdPicture(widget.files.first),
                  AdType.slider => _Slides(ad, widget.files, onEnd: widget.onEnd, onSlide: (i) => setState(() => slide = i)),
                  AdType.video => _Video(ad, widget.files.first, onEnd: widget.onEnd),
                },
              ),
            ),
          ),
          Positioned(
            left: 8, top: 8,
            child: IgnorePointer(
              child: Row(children: [
                _tag('Reklam', const Color(0x80000000)),
                if (left != null) ...[const SizedBox(width: 5), _tag(left, const Color(0xFFC2410C))],
              ]),
            ),
          ),
          Positioned(
            right: 2, top: 2,
            child: IconButton(
              tooltip: 'Reklamı kapat', onPressed: widget.onClose, visualDensity: VisualDensity.compact,
              icon: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Color(0x80000000), shape: BoxShape.circle),
                child: const Icon(Icons.close_rounded, size: 15, color: Colors.white),
              ),
            ),
          ),
          if (ad.code.isNotEmpty && (!banner || b.maxWidth >= 460))
            Positioned(left: 10 * k, bottom: 10 * k, child: _code(k)),
          if (ad.cta.isNotEmpty)
            Positioned(
              right: (banner || ad.type == AdType.video ? 42 : 10) * k, bottom: 10 * k,
              child: FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF05875F), foregroundColor: Colors.white, minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: EdgeInsets.symmetric(horizontal: 15 * k, vertical: 9 * k)),
                onPressed: link.isEmpty ? null : _open,
                child: Text(ad.cta, style: ts(13 * k, Colors.white, FontWeight.w800, 1.1)),
              ),
            ),
        ]);
      }),
    );
  }

  Widget _tag(String t, Color bg) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(t, style: ts(10.5, Colors.white, FontWeight.w700)));

  Widget _code(double k) => Material(
        color: Colors.white, borderRadius: BorderRadius.circular(10), clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: ad.code));
            if (mounted) toast(context, 'Kod kopyalandı: ${ad.code}');
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10 * k, vertical: 7 * k),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(ad.code, style: ts(13 * k, const Color(0xFF0F1B3D), FontWeight.w800, 1.1)),
              SizedBox(width: 6 * k),
              Icon(Icons.copy_rounded, size: 13 * k, color: const Color(0xFF55606F)),
            ]),
          ),
        ),
      );
}

/// Şekli yere uyan görsel yeri doldurur; uymayan kesilmeden, bulanık zeminle sığar.
class AdPicture extends StatefulWidget {
  final File file;
  const AdPicture(this.file, {super.key});
  @override
  State<AdPicture> createState() => _AdPictureState();
}

class _AdPictureState extends State<AdPicture> {
  ImageStream? stream;
  double? ratio;
  late final listener = ImageStreamListener((i, sync) {
    ratio = i.image.width / i.image.height;
    i.dispose();
    if (!sync && mounted) setState(() {});
  }, onError: (_, _) {});

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    stream?.removeListener(listener);
    stream = FileImage(widget.file).resolve(createLocalImageConfiguration(context))..addListener(listener);
  }

  @override
  void dispose() {
    stream?.removeListener(listener);
    super.dispose();
  }

  Widget _image(BoxFit f) => Image.file(widget.file, fit: f, gaplessPlayback: true,
      excludeFromSemantics: true, errorBuilder: (_, _, _) => const SizedBox.shrink());

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, b) {
        final area = b.biggest.aspectRatio, r = ratio ?? area;
        if (1 - math.min(r / area, area / r) <= .12) return SizedBox.expand(child: _image(BoxFit.cover));
        return blurred(_image(BoxFit.cover), _image(BoxFit.contain));
      });
}

Widget blurred(Widget back, Widget front) => ClipRect(
      child: Stack(fit: StackFit.expand, children: [
        ImageFiltered(imageFilter: ui.ImageFilter.blur(sigmaX: 22, sigmaY: 22, tileMode: TileMode.clamp), child: back),
        const ColoredBox(color: Color(0x33000000)),
        front,
      ]),
    );

class _Slides extends StatefulWidget {
  final Ad ad;
  final List<File> files;
  final VoidCallback? onEnd;
  final ValueChanged<int> onSlide;
  const _Slides(this.ad, this.files, {this.onEnd, required this.onSlide});
  @override
  State<_Slides> createState() => _SlidesState();
}

class _SlidesState extends State<_Slides> {
  int i = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: widget.ad.seconds), (_) {
      if (!mounted || !TickerMode.valuesOf(context).enabled) return;
      if (i == widget.files.length - 1 && widget.onEnd != null) return widget.onEnd!();
      setState(() => i = (i + 1) % widget.files.length);
      widget.onSlide(i);
      _ready();
    });
  }

  /// Sıradaki görsel geçişten önce açılır.
  void _ready() =>
      precacheImage(FileImage(widget.files[(i + 1) % widget.files.length]), context, onError: (_, _) {});

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _ready();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Widget _move(Widget child, Animation<double> a) {
    final entering = child.key == ValueKey(i);
    Widget slide(Offset o) => SlideTransition(
        position: Tween(begin: entering ? o : -o, end: Offset.zero).animate(a), child: child);
    return switch (widget.ad.style) {
      'sol' || 'yakinlas' when !entering => child,
      'sol' => FadeTransition(opacity: a, child: child),
      'yakinlas' => FadeTransition(
          opacity: a, child: ScaleTransition(scale: Tween(begin: 1.18, end: 1.0).animate(a), child: child)),
      'dikey' => slide(const Offset(0, 1)),
      'cevir' => AnimatedBuilder(
          animation: a, child: child,
          builder: (_, w) => Visibility(
                visible: a.value > .5,
                child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, .0015)
                      ..rotateY((1 - a.value) * (entering ? math.pi : -math.pi)),
                    child: w),
              )),
      _ => slide(const Offset(1, 0)),
    };
  }

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        ClipRect(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            switchInCurve: Curves.easeInOutCubic, switchOutCurve: Curves.easeInOutCubic,
            layoutBuilder: (c, old) => Stack(fit: StackFit.expand, children: [...old, ?c]),
            // Her çizimde yeni işlev: çıkan görselin geçişi de yeniden kurulur.
            transitionBuilder: (w, a) => _move(w, a),
            child: SizedBox.expand(key: ValueKey(i), child: AdPicture(widget.files[i])),
          ),
        ),
        Positioned(
          left: 0, right: 0, bottom: 7,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var k = 0; k < widget.files.length; k++)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 2.5), width: k == i ? 16 : 6, height: 6,
                decoration: BoxDecoration(
                    color: k == i ? Colors.white : const Color(0x99FFFFFF), borderRadius: BorderRadius.circular(3),
                    boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 3)]),
              ),
          ]),
        ),
      ]);
}

/// Sessiz başlar. Sayfanın üstüne başka sayfa açılınca durur.
class _Video extends StatefulWidget {
  final Ad ad;
  final File file;
  final VoidCallback? onEnd;
  const _Video(this.ad, this.file, {this.onEnd});
  @override
  State<_Video> createState() => _VideoState();
}

class _VideoState extends State<_Video> {
  VideoPlayerController? c;
  late bool muted = !widget.ad.sound;
  bool ended = false;
  bool get loop => widget.onEnd == null && widget.ad.loop;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final v = VideoPlayerController.file(widget.file, videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    try {
      await v.initialize();
      await v.setVolume(muted ? 0 : 1);
      await v.setLooping(loop);
      if (!mounted) return await v.dispose();
      v.addListener(_tick);
      setState(() => c = v);
      _sync();
    } catch (_) {
      unawaited(v.dispose().catchError((_) {}));
      if (mounted) AdService.instance.broken(widget.ad);
    }
  }

  void _tick() {
    final v = c!.value;
    if (loop || ended || v.duration == Duration.zero) return;
    if (v.position >= v.duration - const Duration(milliseconds: 150)) {
      ended = true;
      widget.onEnd?.call();
    }
  }

  void _sync() => TickerMode.valuesOf(context).enabled ? c?.play() : c?.pause();

  void _sound() {
    setState(() => muted = !muted);
    c?.setVolume(muted ? 0 : 1);
  }

  @override
  void didUpdateWidget(_Video o) {
    super.didUpdateWidget(o);
    c?.setLooping(loop);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ended) _sync();
  }

  @override
  void dispose() {
    c?.removeListener(_tick);
    c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = c, ad = widget.ad;
    if (v == null) return const SizedBox.expand();
    final size = v.value.size.isEmpty ? const Size(16, 9) : v.value.size;
    Widget at(BoxFit f, [Alignment a = Alignment.center]) => FittedBox(
        fit: f, alignment: a, clipBehavior: Clip.hardEdge,
        child: SizedBox(width: size.width, height: size.height, child: VideoPlayer(v)));
    return Stack(fit: StackFit.expand, children: [
      switch (ad.videoFit) {
        'bulanik' => blurred(at(BoxFit.cover), at(BoxFit.contain)),
        'renkli' => ColoredBox(
            color: Color(0xFF000000 | (int.tryParse(ad.videoBg.replaceFirst('#', ''), radix: 16) ?? 0)), child: at(BoxFit.contain)),
        'uzat' => at(BoxFit.fill),
        _ => at(BoxFit.cover, switch (ad.videoFocus) {
            'ust' => Alignment.topCenter, 'alt' => Alignment.bottomCenter,
            'sol' => Alignment.centerLeft, 'sag' => Alignment.centerRight, _ => Alignment.center,
          }),
      },
      if (ad.tapSound && muted) Positioned.fill(child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: _sound)),
      Positioned(
        right: 2, bottom: 2,
        child: IconButton(
          tooltip: muted ? 'Sesi aç' : 'Sesi kapat', onPressed: _sound, visualDensity: VisualDensity.compact,
          icon: Container(
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(color: Color(0x80000000), shape: BoxShape.circle),
            child: Icon(muted ? Icons.volume_off_rounded : Icons.volume_up_rounded, size: 16, color: Colors.white),
          ),
        ),
      ),
    ]);
  }
}
