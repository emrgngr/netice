import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/bilgi_yarisi.dart';
import '../core/content.dart';
import '../core/flavor.dart';
import '../core/progress.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

enum ShareKind { result, streak, weekly, yarisma }

const _night = SinavColors.night;

/// Paylaşılabilir kart: Instagram hikâyesi boyutunda (1080×1920) Netice Sınav
/// logolu görsel. Deneme sonucu, seri ya da haftalık özet (veliye).
class ShareCardScreen extends StatefulWidget {
  final ShareKind kind;
  final TestResult? result;

  /// Bilgi yarışmasının sonucu; [gunluk] ise günün yarışı.
  final YarisSonuc? yaris;
  final bool gunluk;
  const ShareCardScreen({super.key, required this.kind, this.result, this.yaris, this.gunluk = false});

  static Future<void> open(BuildContext context, ShareKind kind, {TestResult? result, YarisSonuc? yaris, bool gunluk = false}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => ShareCardScreen(kind: kind, result: result, yaris: yaris, gunluk: gunluk)));

  @override
  State<ShareCardScreen> createState() => _ShareCardScreenState();
}

class _ShareCardScreenState extends State<ShareCardScreen> {
  final key = GlobalKey();
  bool busy = false;

  Future<void> _share({bool textOnly = false}) async {
    final p = ProgressScope.read(context);
    final text = _caption(p);
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    if (textOnly) {
      await SharePlus.instance.share(ShareParams(text: text, sharePositionOrigin: origin));
      return;
    }
    setState(() => busy = true);
    try {
      final ro = key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final img = await ro.toImage(pixelRatio: 1080 / ro.size.width);
      final data = await img.toByteData(format: ui.ImageByteFormat.png);
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}${Platform.pathSeparator}netice_sinav_${widget.kind.name}.png');
      await f.writeAsBytes(data!.buffer.asUint8List(), flush: true);
      await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'image/png')], text: text, sharePositionOrigin: origin));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  String _caption(Progress p) {
    switch (widget.kind) {
      case ShareKind.result:
        final r = widget.result!;
        return '${tr('Netice Sınav ile {0}: {1} net, %{2} başarı!', [r.title, fmtNet(r.net), r.percent.round()])} ${AppFlavor.websiteUrl}';
      case ShareKind.streak:
        return '${tr('{0} gündür her gün çalışıyorum! 🔥', [p.liveStreak])} ${AppFlavor.websiteUrl}';
      case ShareKind.weekly:
        return weeklyText(p);
      case ShareKind.yarisma:
        final y = widget.yaris!;
        return [
          '🏆 ${tr('Netice Sınav bilgi yarışması')}${widget.gunluk ? ' · ${fmtDate(DateTime.now())}' : ''}',
          y.kareler,
          tr('{0} puan · {1}/{2} doğru', [fmtInt(y.puan), y.dogru, y.toplam]),
          '${widget.gunluk ? tr('Bugün herkese aynı sorular. Beni geçebilir misin?') : tr('Beni geçebilir misin?')} ${AppFlavor.websiteUrl}',
        ].join('\n');
    }
  }

  /// Veliye gönderilecek haftalık özet metni.
  static String weeklyText(Progress p) {
    final w = p.lastWeek();
    final ans = w.fold(0, (a, d) => a + d.answered);
    final cor = w.fold(0, (a, d) => a + d.correct);
    final focus = w.fold(0, (a, d) => a + d.focusMinutes);
    final topics = w.fold(0, (a, d) => a + d.topicsRead);
    final active = w.where((d) => d.active).length;
    final since = DateTime.now().subtract(const Duration(days: 7));
    final tests = p.results.where((r) => r.date.isAfter(since)).toList();
    final name = p.nickname.isEmpty ? tr('Öğrenci') : p.nickname;
    final b = StringBuffer()
      ..writeln(tr('📊 Netice Sınav haftalık özet · {0}', [name]))
      ..writeln(tr('Sınav: {0} ({1} gün kaldı)', [p.exam.name, p.daysLeft(p.activeExam)]))
      ..writeln(tr('Çalışılan gün: {0} / 7', [active]))
      ..writeln(tr('Çözülen soru: {0} (doğru %{1})', [ans, ans == 0 ? 0 : (cor / ans * 100).round()]))
      ..writeln(tr('Okunan konu: {0}', [topics]))
      ..writeln(tr('Odak süresi: {0} dk', [focus]))
      ..writeln(tr('Seri: {0} gün', [p.liveStreak]));
    if (tests.isNotEmpty) b.writeln(tr('Deneme: {0} (son: {1} net)', [tests.length, fmtNet(tests.last.net)]));
    final weak = p.weakTopics(p.activeExam);
    if (weak.isNotEmpty) b.writeln(tr('Çalışılacak konular: {0}', [weak.map((t) => t.title).join(', ')]));
    return b.toString().trim();
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(widget.kind == ShareKind.weekly ? tr('Haftalık özet') : tr('Paylaşılabilir kart'), maxLines: 2)),
      body: Column(children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: AspectRatio(
                aspectRatio: 9 / 16,
                child: FittedBox(
                  child: RepaintBoundary(
                    key: key,
                    child: MediaQuery(
                      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
                      child: SizedBox(width: 360, height: 640, child: _Card(kind: widget.kind, result: widget.result, yaris: widget.yaris, gunluk: widget.gunluk, p: p)),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(children: [
              if (widget.kind == ShareKind.weekly)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(tr('Velin ya da öğretmeninle paylaş: görsel ya da yazı olarak WhatsApp, e-posta...'),
                      textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: 13)),
                ),
              Row(children: [
                if (widget.kind == ShareKind.weekly) ...[
                  Expanded(
                    child: OutlinedButton.icon(onPressed: () => _share(textOnly: true), icon: const Icon(Icons.notes_rounded), label: Text(tr('Yazı olarak'))),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: FilledButton.icon(
                    onPressed: busy ? null : () => _share(),
                    icon: const Icon(Icons.ios_share_rounded),
                    label: Text(tr('Paylaş')),
                  ),
                ),
              ]),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _Card extends StatelessWidget {
  final ShareKind kind;
  final TestResult? result;
  final YarisSonuc? yaris;
  final bool gunluk;
  final Progress p;
  const _Card({required this.kind, required this.result, required this.p, this.yaris, this.gunluk = false});

  @override
  Widget build(BuildContext context) {
    const c = _night;
    return Theme(
      data: buildTheme(c, font: p.fontFamily),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0B1636), Color(0xFF08102A), Color(0xFF0D3B3A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        padding: const EdgeInsets.fromLTRB(26, 34, 26, 26),
        child: DefaultTextStyle(
          style: TextStyle(fontFamily: p.fontFamily, color: Colors.white, fontFamilyFallback: const ['Noto Color Emoji', 'Apple Color Emoji', 'Segoe UI Emoji']),
          child: Builder(builder: (context) {
            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const BrandLockup(height: 34),
              const Spacer(),
              ...switch (kind) {
                ShareKind.result => _result(c),
                ShareKind.streak => _streak(c),
                ShareKind.weekly => _weekly(c),
                ShareKind.yarisma => _yarisma(c),
              },
              const Spacer(),
              Text(tr('Oku. Çöz. Neticeyi gör.'), style: TextStyle(color: c.acc2, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(AppFlavor.websiteUrl.replaceFirst('https://www.', ''), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w700)),
            ]);
          }),
        ),
      ),
    );
  }

  List<Widget> _result(SinavColors c) {
    final r = result!;
    return [
      Text(r.title, maxLines: 2, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 16)),
      const SizedBox(height: 18),
      Center(
        child: Ring(
          value: r.percent / 100,
          size: 210,
          stroke: 16,
          color: c.acc2,
          track: Colors.white.withValues(alpha: .12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(fmtNet(r.net), style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w800, color: Colors.white, height: 1)),
            Text('net', style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w700, fontSize: 18)),
          ]),
        ),
      ),
      const SizedBox(height: 18),
      Center(child: Text(tr('%{0} başarı', [r.percent.round()]), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: Colors.white))),
      const SizedBox(height: 14),
      Row(children: [
        _box(tr('Doğru'), '${r.correct}', c.em),
        const SizedBox(width: 8),
        _box(tr('Yanlış'), '${r.wrong}', c.bad),
        const SizedBox(width: 8),
        _box(tr('Boş'), '${r.empty}', c.mute),
      ]),
    ];
  }

  List<Widget> _yarisma(SinavColors c) {
    final y = yaris!;
    return [
      Center(child: Icon(Icons.emoji_events_rounded, size: 84, color: c.acc2)),
      const SizedBox(height: 10),
      Center(
        child: Text(gunluk ? tr('Günün bilgi yarışı') : tr('Bilgi yarışması'),
            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.15)),
      ),
      if (gunluk) Center(child: Text(fmtDate(DateTime.now()), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w700))),
      const SizedBox(height: 14),
      Center(child: Text(fmtInt(y.puan), style: TextStyle(fontSize: 68, fontWeight: FontWeight.w800, color: c.acc2, height: 1))),
      Center(child: Text(tr('puan'), style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 18))),
      const SizedBox(height: 16),
      Wrap(alignment: WrapAlignment.center, spacing: 6, runSpacing: 6, children: [
        for (var i = 0; i < y.toplam; i++)
          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: i >= y.cevaplar.length ? Colors.white.withValues(alpha: .15) : (y.cevaplar[i] ? const Color(0xFF16A34A) : const Color(0xFFDC2626)),
              borderRadius: BorderRadius.circular(7),
            ),
            child: i >= y.cevaplar.length ? null : Icon(y.cevaplar[i] ? Icons.check_rounded : Icons.close_rounded, size: 17, color: Colors.white),
          ),
      ]),
      const SizedBox(height: 16),
      Center(
        child: Text(tr('Beni geçebilir misin?'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
      ),
    ];
  }

  List<Widget> _streak(SinavColors c) => [
        const Center(child: Text('🔥', style: TextStyle(fontSize: 110))),
        Center(child: Text('${p.liveStreak}', style: const TextStyle(fontSize: 96, fontWeight: FontWeight.w800, color: Colors.white, height: 1))),
        Center(child: Text(tr('günlük seri'), style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: c.acc2))),
        const SizedBox(height: 18),
        Center(
          child: Text(tr('{0} rozet · {1} soru · {2} konu', [p.badges.length, p.totalAnswered, p.readTopics.length]),
              style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 15)),
        ),
        const SizedBox(height: 6),
        Center(child: Text(Content.exam(p.activeExam).name, style: TextStyle(color: Colors.white.withValues(alpha: .65), fontSize: 14))),
      ];

  List<Widget> _weekly(SinavColors c) {
    final w = p.lastWeek();
    final ans = w.fold(0, (a, d) => a + d.answered);
    final cor = w.fold(0, (a, d) => a + d.correct);
    final focus = w.fold(0, (a, d) => a + d.focusMinutes);
    final maxA = w.fold(1, (a, d) => d.answered > a ? d.answered : a);
    final names = [tr('Pzt'), tr('Sal'), tr('Çar'), tr('Per'), tr('Cum'), tr('Cmt'), tr('Paz')];
    final now = DateTime.now();
    return [
      Text(tr('Haftalık özet'), style: TextStyle(color: c.acc2, fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: 1)),
      const SizedBox(height: 4),
      Text(p.nickname.isEmpty ? Content.exam(p.activeExam).name : '${p.nickname} · ${Content.exam(p.activeExam).name}',
          style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 16),
      Row(children: [
        _box(tr('Soru'), '$ans', c.acc2),
        const SizedBox(width: 8),
        _box(tr('Doğru'), ans == 0 ? '—' : '%${(cor / ans * 100).round()}', c.em),
        const SizedBox(width: 8),
        _box(tr('Odak'), tr('{0} dk', [focus]), c.warn),
      ]),
      const SizedBox(height: 16),
      SizedBox(
        height: 120,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Container(
                    height: 6 + 74 * w[i].answered / maxA,
                    decoration: BoxDecoration(color: w[i].active ? c.acc2 : Colors.white.withValues(alpha: .15), borderRadius: BorderRadius.circular(6)),
                  ),
                  const SizedBox(height: 6),
                  Text(names[now.subtract(Duration(days: 6 - i)).weekday - 1], maxLines: 1, overflow: TextOverflow.clip, style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 11, fontWeight: FontWeight.w700)),
                ]),
              ),
            ),
        ]),
      ),
      const SizedBox(height: 12),
      Text(tr('🔥 {0} günlük seri · {1} gün kaldı', [p.liveStreak, p.daysLeft(p.activeExam)]),
          style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700)),
    ];
  }

  Widget _box(String label, String value, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: .08), borderRadius: BorderRadius.circular(16)),
          child: Column(children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color)),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w700, fontSize: 12.5)),
          ]),
        ),
      );
}
