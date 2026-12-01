import 'package:material_ui/material_ui.dart';

import '../core/music.dart';
import '../l10n/l10n.dart';
import 'music_screen.dart';
import 'theme.dart';

/// Her sayfanın üstünde duran küçük, yüzen müzik çalar. Yalnız bir parça
/// başlatılmışsa görünür; sürüklenerek istenen yere taşınır, küçültülünce
/// yuvarlak bir düğmeye dönüşür. Kapat düğmesi müziği durdurup çaları kaldırır.
///
/// MaterialApp.builder içinde, sayfaların (Navigator) üstünde durur; bu yüzden
/// ipucu (tooltip) kullanılmaz ve sayfa açmak için [navigatorKey] kullanılır.
class MusicOverlay extends StatefulWidget {
  final Widget child;
  final GlobalKey<NavigatorState> navigatorKey;
  const MusicOverlay({super.key, required this.child, required this.navigatorKey});

  @override
  State<MusicOverlay> createState() => _MusicOverlayState();
}

class _MusicOverlayState extends State<MusicOverlay> {
  /// Kullanıcının sürüklediği konum (sol üst köşe); null ise varsayılan yer.
  static Offset? _pos;
  bool _volume = false;

  final music = MusicService.instance;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        ListenableBuilder(
          listenable: Listenable.merge([music, MusicScreen.visible]),
          builder: (context, _) {
            if (!music.active || MusicScreen.visible.value > 0) return const SizedBox.shrink();
            // Boş alana dokunuşlar alttaki sayfaya geçer (Stack yalnız çalara tepki verir).
            return Positioned.fill(
              child: LayoutBuilder(
                builder: (context, c) => Stack(clipBehavior: Clip.none, children: [_positioned(context, c.biggest)]),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _positioned(BuildContext context, Size area) {
    final mq = MediaQuery.of(context);
    final collapsed = music.collapsed;
    final phone = area.width < 600;
    final w = collapsed ? 56.0 : (phone ? area.width - 24 : 400.0).clamp(0.0, 420.0);
    final h = collapsed ? 56.0 : (_volume ? 104.0 : 60.0);
    // Varsayılan: telefonda alt menünün hemen üstü, geniş ekranda sağ alt köşe.
    final def = phone
        ? Offset(12, area.height - mq.padding.bottom - 96 - h)
        : Offset(area.width - w - 24, area.height - h - 24);
    var p = _pos ?? def;
    p = Offset(
      p.dx.clamp(4.0, (area.width - w - 4).clamp(4.0, double.infinity)),
      p.dy.clamp(mq.padding.top + 4, (area.height - h - mq.padding.bottom - 4).clamp(mq.padding.top + 4, double.infinity)),
    );
    return Positioned(
      left: p.dx,
      top: p.dy,
      width: w,
      child: GestureDetector(
        onPanUpdate: (d) => setState(() => _pos = p + d.delta),
        child: Material(
          type: MaterialType.transparency,
          child: collapsed ? _disc(context) : _bar(context),
        ),
      ),
    );
  }

  void _openScreen() {
    final nav = widget.navigatorKey.currentState;
    if (nav == null) return;
    nav.push(MaterialPageRoute(builder: (_) => const MusicScreen()));
  }

  BoxDecoration _deco(BuildContext context, {required double radius}) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF22306A), Color(0xFF0F1B3D)]),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withValues(alpha: dark ? 0.14 : 0.08)),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.5 : 0.25), blurRadius: 18, offset: const Offset(0, 6))],
    );
  }

  /// Küçültülmüş hâl: yeşil yuvarlak düğme, beyaz simge. Dokununca açılır.
  Widget _disc(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      label: tr('Müzik çaları aç'),
      child: InkWell(
        key: const Key('muzik_disk'),
        customBorder: const CircleBorder(),
        onTap: () => music.setCollapsed(false),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [NColors.emerald, NColors.buttonBg(dark)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 14, offset: const Offset(0, 5))],
          ),
          child: Icon(music.playing ? Icons.graphic_eq_rounded : Icons.music_note_rounded, color: NColors.onGreen),
        ),
      ),
    );
  }

  Widget _btn(IconData icon, String label, VoidCallback? onTap, {Key? key, double size = 24}) => Semantics(
        button: true,
        label: label,
        child: InkResponse(
          key: key,
          onTap: onTap,
          radius: 20,
          child: Padding(padding: const EdgeInsets.all(6), child: Icon(icon, color: Colors.white, size: size)),
        ),
      );

  Widget _bar(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cur = music.current!;
    final narrow = MediaQuery.sizeOf(context).width < 430;
    final dur = music.duration.inMilliseconds > 0 ? music.duration : Duration(seconds: cur.seconds);
    final frac = dur.inMilliseconds == 0 ? 0.0 : (music.position.inMilliseconds / dur.inMilliseconds).clamp(0.0, 1.0);
    return Container(
      decoration: _deco(context, radius: 22),
      clipBehavior: Clip.antiAlias,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          height: 57,
          child: Row(children: [
            const SizedBox(width: 8),
            // Yeşil daire, beyaz simge: dokununca Müzik sayfası açılır.
            Semantics(
              button: true,
              label: tr('Müzik'),
              child: InkWell(
                key: const Key('muzik_sayfasi'),
                customBorder: const CircleBorder(),
                onTap: _openScreen,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: NColors.buttonBg(dark)),
                  child: music.buffering
                      ? const Padding(
                          padding: EdgeInsets.all(11),
                          child: CircularProgressIndicator(strokeWidth: 2.2, color: NColors.onGreen),
                        )
                      : Icon(music.playing ? Icons.graphic_eq_rounded : Icons.music_note_rounded, color: NColors.onGreen, size: 22),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: InkWell(
                onTap: _openScreen,
                child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(cur.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13.5)),
                  Text(cur.composer,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12)),
                ]),
              ),
            ),
            if (!narrow) _btn(Icons.skip_previous_rounded, tr('Önceki'), music.previous),
            _btn(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded, music.playing ? tr('Duraklat') : tr('Çal'),
                music.toggle,
                key: const Key('muzik_bar_cal'), size: 30),
            _btn(Icons.skip_next_rounded, tr('Sonraki'), () => music.next()),
            _btn(music.volume == 0 ? Icons.volume_off_rounded : Icons.volume_up_rounded, tr('Ses düzeyi'),
                () => setState(() => _volume = !_volume),
                key: const Key('muzik_bar_ses'), size: 21),
            _btn(Icons.expand_more_rounded, tr('Küçült'), () {
              setState(() => _volume = false);
              music.setCollapsed(true);
            }, key: const Key('muzik_kucult'), size: 22),
            _btn(Icons.close_rounded, tr('Müziği kapat'), music.close, key: const Key('muzik_bar_kapat'), size: 20),
            const SizedBox(width: 4),
          ]),
        ),
        if (_volume)
          SizedBox(
            height: 44,
            child: Row(children: [
              const SizedBox(width: 6),
              _btn(music.volume == 0 ? Icons.volume_off_rounded : Icons.volume_down_rounded, tr('Sesi kıs'),
                  () => music.stepVolume(-1),
                  key: const Key('muzik_bar_kis'), size: 20),
              Expanded(child: _VolumeBar(value: music.volume, onChanged: music.setVolume)),
              _btn(Icons.volume_up_rounded, tr('Sesi aç'), () => music.stepVolume(1), key: const Key('muzik_bar_ac'), size: 20),
              SizedBox(
                width: 40,
                child: Text('%${(music.volume * 100).round()}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 4),
            ]),
          ),
        // İnce ilerleme çizgisi (yeşil).
        SizedBox(
          height: 3,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(widthFactor: frac, child: Container(color: NColors.emerald)),
          ),
        ),
      ]),
    );
  }
}

/// Ses düzeyi çubuğu. Yüzen çalar sayfaların (Overlay) dışında durduğu için
/// Slider yerine basit bir çubuk: dokunarak ya da sürükleyerek ayarlanır.
class _VolumeBar extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  const _VolumeBar({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      slider: true,
      label: tr('Ses düzeyi'),
      value: '${(value * 100).round()}%',
      child: LayoutBuilder(builder: (context, c) {
        void set(Offset p) => onChanged((p.dx / c.maxWidth).clamp(0.0, 1.0));
        return GestureDetector(
          key: const Key('muzik_bar_ses_cubugu'),
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => set(d.localPosition),
          onHorizontalDragStart: (d) => set(d.localPosition),
          onHorizontalDragUpdate: (d) => set(d.localPosition),
          child: SizedBox(
            height: 36,
            child: Stack(alignment: AlignmentDirectional.centerStart, children: [
              Container(
                height: 4,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(2)),
              ),
              FractionallySizedBox(
                widthFactor: value,
                child: Container(height: 4, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2))),
              ),
              Positioned(
                left: (c.maxWidth - 16) * value,
                child: Container(width: 16, height: 16, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
              ),
            ]),
          ),
        );
      }),
    );
  }
}
