import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/calendar.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/progress.dart' show dayKey;
import '../core/security.dart';
import '../core/time_alerts.dart';
import '../l10n/l10n.dart';
import 'calendar_screen.dart';
import 'community_screens.dart';
import 'exam_picker.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'kolluk_rehber_screen.dart';
import 'mevzuat_screen.dart';
import 'word_games_screen.dart' show Speaker;

/// Güvenlik ve askerî bölüm: polis, jandarma, sahil güvenlik, TSK personeli ve
/// adayları, bekçi, korucu, gümrük muhafaza, infaz koruma, özel güvenlik,
/// itfaiye ve misyon görevleri için araçlar. Hesap gerekmez; veriler cihazda.
class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  static void open(BuildContext context) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SecurityScreen()));

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    void push(Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
    final tools = <(IconData, String, String, Widget)>[
      (Icons.directions_run_rounded, tr('Fiziki yeterlilik'), tr('Parkur kronometresi, haftalık plan, gelişim'), const FitnessScreen()),
      (Icons.record_voice_over_outlined, tr('Mülakat provası'), tr('Sesli soru, düşünme ve cevap süresi, öz puan'), const InterviewScreen()),
      (Icons.schedule_rounded, tr('Nöbet modu'), tr('Vardiyana göre çalışma saati, 5 dk mini test'), const ShiftScreen()),
      (Icons.military_tech_outlined, tr('Terfi ve sınav takvimi'), tr('Terfi, kurs, başvuru tarihlerin ve hatırlatıcılar'), const PersonalDatesScreen()),
      (Icons.gavel_rounded, tr('Güncel mevzuat'), tr('PVSK, Jandarma, TSK Personel ve diğer kanunların resmî metni'), const MevzuatScreen()),
    ];
    final secExams = Content.exams.where((e) => e.group == 'Güvenlik').toList();
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Güvenlik ve Askerî'), maxLines: 2)),
      body: PageBody(max: 980, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'kolluk',
          child: Row(children: [
            const Icon(Icons.shield_outlined, color: Colors.white, size: 36),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Kolluk ve askerî personel merkezi'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                const SizedBox(height: 4),
                Text(
                  tr('Adaylar, görevdeki personel ve emekliler için: polis, jandarma, sahil güvenlik, TSK, bekçi, korucu, gümrük muhafaza, infaz koruma, özel güvenlik, itfaiye ve misyon görevleri.'),
                  style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.35),
                ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SCard(
          key: const ValueKey('kolluk-rehberi-karti'),
          color: c.btn,
          onTap: () => push(const KollukRehberiScreen()),
          child: Row(children: [
            const Icon(Icons.local_police_outlined, color: Colors.white, size: 32),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Kolluk rehberi'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17)),
                const SizedBox(height: 3),
                Text(tr('Görevine göre çalışma yolu, saha kartları, süreler ve sayılar, 8 mevzuat bölümü ve resmî metinler'),
                    style: const TextStyle(color: Colors.white, height: 1.35, fontSize: 13.5)),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white),
          ]),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, box) {
          final cols = box.maxWidth > 700 ? 4 : 2;
          final w = (box.maxWidth - (cols - 1) * 10) / cols;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final t in tools) SizedBox(width: w, child: _HubCard(icon: t.$1, title: t.$2, text: t.$3, onTap: () => push(t.$4))),
          ]);
        }),
        SectionTitle(tr('Güvenlik sınavları'), action: tr('Sınavlarım'), onAction: () => ExamPicker.open(context)),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final e in secExams)
            ChoiceChip(
              label: FitText(e.name, maxLines: 1, minScale: 0.65),
              selected: p.activeExam == e.id,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: p.activeExam == e.id ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: p.activeExam == e.id ? Colors.white : c.ink),
              onSelected: (_) {
                p.setActiveExam(e.id);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} ana ekrana getirildi.', [e.name]))));
              },
            ),
        ]),
        const SizedBox(height: 8),
        Text(tr('Soru sayısı ve süreler uygulamanın deneme boyutudur. Resmî şartlar, tarihler ve puanlar için kurumun güncel kılavuzunu kontrol edin.'),
            style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4)),
        SectionTitle(tr('Emekliler için ikinci kariyer')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.work_history_outlined, color: c.accInk),
              const SizedBox(width: 10),
              Expanded(child: Text(tr('Tecrüben yeni bir kapı açar'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16))),
            ]),
            const SizedBox(height: 6),
            Text(tr('Emeklilik sonrası özel güvenlik, kamu kadroları ve yabancı dil sınavlarına buradan hazırlan.'), style: TextStyle(color: c.sub, height: 1.4)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final id in const ['guv_ozel_guvenlik', 'kpss_lisans', 'kpss_onlisans', 'kpss_ortaogretim', 'yds'])
                OutlinedButton(
                  onPressed: () {
                    p.setActiveExam(id);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} ana ekrana getirildi.', [Content.exam(id).name]))));
                  },
                  child: Text(Content.exam(id).name),
                ),
            ]),
          ]),
        ),
        SectionTitle(tr('Kurum paketi')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.apartment_rounded, color: c.accInk),
              const SizedBox(width: 10),
              Expanded(child: Text(tr('Birlik, il müdürlüğü ve okullar için toplu kullanım'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16))),
            ]),
            const SizedBox(height: 6),
            Text(
              tr('Eğitim şubesi bir grup kurar, personel kodla katılır. Eğitim panosundan ödev verilir, ilerleme izlenir; kurum ligi ile birlikler arası deneme yarışı yapılır. Hesap ya da kişisel bilgi istenmez.'),
              style: TextStyle(color: c.sub, height: 1.4),
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              FilledButton.icon(onPressed: () => push(const GroupsScreen()), icon: const Icon(Icons.school_outlined), label: Text(tr('Eğitim panosu'))),
              OutlinedButton.icon(onPressed: () => push(const InstitutionsScreen()), icon: const Icon(Icons.emoji_events_outlined), label: Text(tr('Kurum ligi'))),
              OutlinedButton.icon(
                onPressed: () => launchUrl(Uri.parse('mailto:info@neticeoptik.com?subject=Netice%20S%C4%B1nav%20Kurum%20Paketi')),
                icon: const Icon(Icons.mail_outline_rounded),
                label: const Text('info@neticeoptik.com'),
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 12),
        SCard(
          color: c.emSoft,
          child: Row(children: [
            Icon(Icons.lock_outline_rounded, color: c.em),
            const SizedBox(width: 12),
            Expanded(
              child: Text(tr('Hesap gerekmez, verileriniz cihazınızda kalır.'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _HubCard extends StatelessWidget {
  final IconData icon;
  final String title, text;
  final VoidCallback onTap;
  const _HubCard({required this.icon, required this.title, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: ConstrainedBox(
        // En az 124 yükseklik; uzun açıklamada kart uzar, yazı kesilmez.
        constraints: const BoxConstraints(minHeight: 124),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, color: c.accInk),
          ),
          const SizedBox(height: 10),
          FitText(title, maxLines: 2, minScale: 0.75, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15)),
          const SizedBox(height: 2),
          Text(text, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
        ]),
      ),
    );
  }
}

/// mm:ss,c biçimi (kronometre).
String fmtStopwatch(int ms) {
  final m = ms ~/ 60000, s = (ms ~/ 1000) % 60, cs = (ms ~/ 10) % 100;
  return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')},${cs.toString().padLeft(2, '0')}';
}

List<String> get _weekdays => [tr('Pazartesi'), tr('Salı'), tr('Çarşamba'), tr('Perşembe'), tr('Cuma'), tr('Cumartesi'), tr('Pazar')];

// =============================================================================
// Fiziki yeterlilik antrenörü

class FitnessScreen extends StatefulWidget {
  const FitnessScreen({super.key});

  @override
  State<FitnessScreen> createState() => _FitnessScreenState();
}

class _FitnessScreenState extends State<FitnessScreen> {
  final watch = Stopwatch();
  Timer? ticker;
  final laps = <int>[];
  String kind = 'parkur';

  Map<String, String> get kinds => {'parkur': tr('Parkur'), 'kosu': tr('Koşu'), 'diger': tr('Diğer')};

  @override
  void dispose() {
    ticker?.cancel();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      if (watch.isRunning) {
        watch.stop();
        ticker?.cancel();
      } else {
        watch.start();
        ticker = Timer.periodic(const Duration(milliseconds: 100), (_) {
          if (mounted) setState(() {});
        });
      }
    });
  }

  void _lap() => setState(() => laps.add(watch.elapsedMilliseconds - laps.fold(0, (a, b) => a + b)));

  void _reset() => setState(() {
        watch
          ..stop()
          ..reset();
        ticker?.cancel();
        laps.clear();
      });

  void _save() {
    final ms = watch.elapsedMilliseconds;
    if (ms < 1000) return;
    ProgressScope.read(context).updateSecurity((s) => s.logs.add(FitnessLog(date: DateTime.now(), kind: kind, ms: ms, laps: [...laps])));
    _reset();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Süren kaydedildi.'))));
  }

  Future<void> _editTarget() async {
    final p = ProgressScope.read(context);
    final cur = p.security.targets[kind];
    final ctl = TextEditingController(text: cur == null ? '' : '${cur ~/ 60}:${(cur % 60).toString().padLeft(2, '0')}');
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Hedef süre')),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Güncel kılavuzdaki parkur şartını girin.'), style: TextStyle(color: ctx.c.sub)),
          const SizedBox(height: 10),
          TextField(
            key: const ValueKey('hedef-sure'),
            controller: ctl,
            autofocus: true,
            keyboardType: TextInputType.datetime,
            decoration: InputDecoration(hintText: tr('dk:sn (ör. 1:20)'), hintMaxLines: 8),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, ''), child: Text(tr('Hedefi sil'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctl.text), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (v == null) return;
    final parts = v.trim().split(RegExp(r'[:.,]'));
    final secs = parts.length == 2 ? (int.tryParse(parts[0]) ?? 0) * 60 + (int.tryParse(parts[1]) ?? 0) : int.tryParse(v.trim());
    p.updateSecurity((s) {
      if (secs == null || secs <= 0) {
        s.targets.remove(kind);
      } else {
        s.targets[kind] = secs;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final target = p.security.targets[kind];
    final logs = p.security.logs.where((l) => l.kind == kind).toList();
    final best = logs.isEmpty ? null : logs.map((l) => l.ms).reduce(math.min);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Fiziki yeterlilik'), maxLines: 2)),
      body: PageBody(children: [
        SegmentedButton<String>(
          segments: [for (final e in kinds.entries) ButtonSegment(value: e.key, label: Text(e.value))],
          selected: {kind},
          onSelectionChanged: watch.isRunning ? null : (s) => setState(() => kind = s.first),
        ),
        const SizedBox(height: 12),
        SCard(
          gradient: heroGradient(c),
          child: Column(children: [
            Text(fmtStopwatch(watch.elapsedMilliseconds),
                key: const ValueKey('kronometre'),
                style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()])),
            const SizedBox(height: 4),
            Text(
              target == null ? tr('Hedef süre girilmedi') : tr('Hedef: {0}', [fmtDuration(target)]),
              style: TextStyle(color: Colors.white.withValues(alpha: .8)),
            ),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _toggle,
                  icon: Icon(watch.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded),
                  label: Text(watch.isRunning ? tr('Durdur') : tr('Başlat')),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white, disabledForegroundColor: Colors.white.withValues(alpha: .45), side: BorderSide(color: Colors.white.withValues(alpha: .5), width: 1.5)),
                  onPressed: watch.isRunning ? _lap : (watch.elapsedMilliseconds > 0 ? _reset : null),
                  child: Text(watch.isRunning ? tr('Tur') : tr('Sıfırla')),
                ),
              ),
            ]),
            if (!watch.isRunning && watch.elapsedMilliseconds >= 1000) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: Text(tr('Süreyi kaydet'))),
              ),
            ],
          ]),
        ),
        if (laps.isNotEmpty) ...[
          SectionTitle(tr('Turlar')),
          for (final (i, l) in laps.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Row(children: [
                Text(tr('Tur {0}', [i + 1]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
                const Spacer(),
                Text(fmtStopwatch(l), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
              ]),
            ),
        ],
        SectionTitle(tr('Kişisel hedef'), action: tr('Düzenle'), onAction: _editTarget),
        SCard(
          onTap: _editTarget,
          child: Row(children: [
            Icon(Icons.flag_outlined, color: c.accInk),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                target == null ? tr('Güncel kılavuzdaki parkur şartını girin') : tr('{0} hedefin: {1}', [kinds[kind], fmtDuration(target)]),
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
            ),
            if (best != null) Pill(tr('En iyi {0}', [fmtStopwatch(best)]), bg: c.emSoft, fg: c.em),
          ]),
        ),
        SectionTitle(tr('Gelişim')),
        if (logs.isEmpty)
          Text(tr('Henüz kayıt yok. Kronometreyi başlat, bitince süreyi kaydet.'), style: TextStyle(color: c.sub))
        else ...[
          SCard(
            child: SizedBox(
              height: 120,
              child: CustomPaint(
                size: Size.infinite,
                painter: _TrendPainter(
                  values: [for (final l in logs.skip(math.max(0, logs.length - 12))) l.ms / 1000],
                  target: target?.toDouble(),
                  line: c.acc,
                  grid: c.line,
                  goal: c.em,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (final l in logs.reversed.take(10))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Row(children: [
                Text(fmtDate(l.date), style: TextStyle(color: c.sub)),
                const Spacer(),
                Text(fmtStopwatch(l.ms), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
                if (target != null) ...[
                  const SizedBox(width: 8),
                  Icon(l.ms <= target * 1000 ? Icons.check_circle_rounded : Icons.timelapse_rounded, size: 18, color: l.ms <= target * 1000 ? c.good : c.warn),
                ],
              ]),
            ),
        ],
        SectionTitle(tr('Haftalık antrenman planı')),
        for (final d in weeklyTraining)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              padding: const EdgeInsets.all(14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(_focusIcon(d.focus), color: c.accInk),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr(d.title), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                    const SizedBox(height: 2),
                    Text(tr(d.detail), style: TextStyle(color: c.sub, fontSize: 13, height: 1.35)),
                  ]),
                ),
              ]),
            ),
          ),
        Text(tr('Şablon genel bir öneridir. Sağlık durumun için hekimine danış; resmî parkur ve koşu şartları kurumun güncel kılavuzundadır.'),
            style: TextStyle(color: c.mute, fontSize: 12)),
      ]),
    );
  }

  static IconData _focusIcon(String f) => switch (f) {
        'dayaniklilik' => Icons.directions_run_rounded,
        'kuvvet' => Icons.fitness_center_rounded,
        'surat' => Icons.bolt_rounded,
        'esneklik' => Icons.self_improvement_rounded,
        _ => Icons.bedtime_outlined,
      };
}

class _TrendPainter extends CustomPainter {
  final List<double> values;
  final double? target;
  final Color line, grid, goal;
  _TrendPainter({required this.values, required this.target, required this.line, required this.grid, required this.goal});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    var lo = values.reduce(math.min), hi = values.reduce(math.max);
    if (target != null) {
      lo = math.min(lo, target!);
      hi = math.max(hi, target!);
    }
    if (hi - lo < 1) {
      hi += 1;
      lo -= 1;
    }
    double y(double v) => 8 + (v - lo) / (hi - lo) * (size.height - 16); // kısa (daha iyi) süre üstte
    canvas.drawLine(Offset(0, size.height - 1), Offset(size.width, size.height - 1), Paint()..color = grid);
    if (target != null) {
      final ty = y(target!);
      canvas.drawLine(Offset(0, ty), Offset(size.width, ty), Paint()
        ..color = goal
        ..strokeWidth = 1.5);
    }
    final dx = values.length == 1 ? 0.0 : size.width / (values.length - 1);
    final path = Path();
    for (final (i, v) in values.indexed) {
      final o = Offset(values.length == 1 ? size.width / 2 : i * dx, y(v));
      if (i == 0) {
        path.moveTo(o.dx, o.dy);
      } else {
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawCircle(o, 3.5, Paint()..color = line);
    }
    canvas.drawPath(path, Paint()
      ..color = line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5);
  }

  @override
  bool shouldRepaint(_TrendPainter old) => old.values != values || old.target != target || old.line != line;
}

// =============================================================================
// Mülakat provası

class InterviewScreen extends StatefulWidget {
  /// Testlerde rastgelelik sabitlenir.
  final int? seed;
  const InterviewScreen({super.key, this.seed});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

enum _Phase { idle, thinking, answering, rate }

class _InterviewScreenState extends State<InterviewScreen> {
  static const thinkSeconds = 30, answerSeconds = 120;
  late final math.Random rnd = math.Random(widget.seed);
  String group = '';
  late InterviewQuestion q = _pick();
  _Phase phase = _Phase.idle;
  int left = 0, answered = 0;
  Timer? timer;

  static String groupName(String g) => switch (g) {
        'kendini' => tr('Kendini tanıtma'),
        'motivasyon' => tr('Meslek motivasyonu'),
        'etik' => tr('Etik ve durum'),
        'ekip' => tr('Ekip çalışması'),
        'stres' => tr('Stres yönetimi'),
        'kurum' => tr('Kurum ve mevzuat bilgisi'),
        'olay' => tr('Olay ve durum soruları'),
        _ => tr('Tümü'),
      };

  InterviewQuestion _pick() {
    final pool = interviewQuestions.where((x) => group.isEmpty || x.group == group).toList();
    return pool[rnd.nextInt(pool.length)];
  }

  @override
  void dispose() {
    timer?.cancel();
    Speaker.stop();
    super.dispose();
  }

  void _next() {
    timer?.cancel();
    setState(() {
      var n = _pick();
      for (var i = 0; i < 5 && n.id == q.id; i++) {
        n = _pick();
      }
      q = n;
      phase = _Phase.idle;
    });
  }

  void _read() => Speaker.say(q.text, ProgressScope.read(context).ttsRate, lang: 'tr-TR');

  void _start() {
    timer?.cancel();
    setState(() {
      phase = _Phase.thinking;
      left = thinkSeconds;
      answered = 0;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        if (phase == _Phase.answering) answered++;
        left--;
        final pr = ProgressScope.read(context);
        if (left > 0) {
          TimeAlerts.tickIf(pr, left);
          return;
        }
        if (phase == _Phase.thinking) {
          // Düşünme süresi bitti, cevaplamaya geç.
          TimeAlerts.cue(pr, 'uyari');
          phase = _Phase.answering;
          left = answerSeconds;
        } else {
          TimeAlerts.cue(pr, 'bitti');
          _finish();
        }
      });
    });
  }

  void _finish() {
    timer?.cancel();
    setState(() => phase = _Phase.rate);
  }

  void _rate(int v) {
    ProgressScope.read(context).updateSecurity((s) => s.ratings.add(InterviewRating(date: DateTime.now(), questionId: q.id, score: v, seconds: answered)));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Puanın kaydedildi: {0}/5', [v]))));
    _next();
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final hist = p.security.ratings;
    final avg = hist.isEmpty ? null : hist.fold(0, (a, r) => a + r.score) / hist.length;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Mülakat provası'), maxLines: 2)),
      body: PageBody(children: [
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final g in ['', ...interviewGroups])
            ChoiceChip(
              label: Text(groupName(g)),
              selected: group == g,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: group == g ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: group == g ? Colors.white : c.ink),
              onSelected: (_) {
                group = g;
                _next();
              },
            ),
        ]),
        const SizedBox(height: 12),
        SCard(
          gradient: heroGradient(c),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              // Uzun grup adı (ör. Fransızca) taşmasın.
              Flexible(child: Pill(groupName(q.group), bg: Colors.white.withValues(alpha: .16), fg: Colors.white)),
              const Spacer(),
              IconButton(
                tooltip: tr('Sesli oku'),
                onPressed: _read,
                icon: const Icon(Icons.volume_up_rounded, color: Colors.white),
              ),
            ]),
            const SizedBox(height: 8),
            Text(q.text, key: const ValueKey('mulakat-soru'), style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, height: 1.35)),
            const SizedBox(height: 14),
            if (phase == _Phase.thinking || phase == _Phase.answering) ...[
              Text(
                phase == _Phase.thinking ? tr('Düşünme süresi: {0} sn', [left]) : tr('Cevap süresi: {0}', [fmtDuration(left)]),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Bar(value: left / (phase == _Phase.thinking ? thinkSeconds : answerSeconds), color: Colors.white),
              const SizedBox(height: 12),
            ],
            if (phase == _Phase.rate) ...[
              Text(tr('Cevabını 1–5 arası puanla'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Row(children: [
                for (var v = 1; v <= 5; v++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: FilledButton(
                        key: ValueKey('puan-$v'),
                        style: FilledButton.styleFrom(minimumSize: const Size(40, 46), padding: EdgeInsets.zero),
                        onPressed: () => _rate(v),
                        child: Text('$v'),
                      ),
                    ),
                  ),
              ]),
              const SizedBox(height: 8),
            ],
            Wrap(spacing: 8, runSpacing: 8, children: [
              if (phase == _Phase.idle)
                FilledButton.icon(onPressed: _start, icon: const Icon(Icons.play_arrow_rounded), label: Text(tr('Provaya başla'))),
              if (phase == _Phase.thinking)
                FilledButton.icon(
                  onPressed: () => setState(() {
                    phase = _Phase.answering;
                    left = answerSeconds;
                  }),
                  icon: const Icon(Icons.mic_none_rounded),
                  label: Text(tr('Cevaplamaya geç')),
                ),
              if (phase == _Phase.answering) FilledButton.icon(onPressed: _finish, icon: const Icon(Icons.stop_rounded), label: Text(tr('Cevabı bitir'))),
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: _next,
                icon: const Icon(Icons.shuffle_rounded),
                label: Text(tr('Yeni soru')),
              ),
            ]),
          ]),
        ),
        SectionTitle(tr('İpuçları')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('STAR yöntemi'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
            const SizedBox(height: 6),
            for (final t in [
              tr('Durum: Olayın geçtiği yeri ve zamanı kısaca anlat.'),
              tr('Görev: Senden beklenen neydi?'),
              tr('Eylem: Senin yaptığın somut adımlar neler?'),
              tr('Sonuç: Ne oldu, ne öğrendin?'),
              tr('Kısa ve net konuş; göz teması kur, dik otur.'),
              tr('Bilmediğin bir soruda dürüst ol; uydurma.'),
            ])
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_rounded, size: 18, color: c.em),
                  const SizedBox(width: 8),
                  Expanded(child: Text(t, style: TextStyle(color: c.sub, height: 1.35))),
                ]),
              ),
          ]),
        ),
        SectionTitle(tr('Geçmiş'), action: avg == null ? null : tr('Ortalama {0}/5', [avg.toStringAsFixed(1).replaceAll('.', ',')])),
        if (hist.isEmpty)
          Text(tr('Henüz prova yok. Bir soruyu cevapla ve kendini puanla.'), style: TextStyle(color: c.sub))
        else
          for (final r in hist.reversed.take(15))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(interviewQuestion(r.questionId)?.text ?? r.questionId, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
                      Text(fmtDate(r.date), style: TextStyle(color: c.sub, fontSize: 12)),
                    ]),
                  ),
                  const SizedBox(width: 8),
                  Pill('${r.score}/5', bg: r.score >= 4 ? c.emSoft : c.accSoft, fg: r.score >= 4 ? c.em : c.accInk),
                ]),
              ),
            ),
        const SizedBox(height: 6),
        Text(tr('Sorular özgün çalışma sorularıdır; resmî mülakat soruları değildir. Ses kaydı alınmaz.'), style: TextStyle(color: c.mute, fontSize: 12)),
      ]),
    );
  }
}

// =============================================================================
// Nöbet / vardiya modu

class ShiftScreen extends StatelessWidget {
  const ShiftScreen({super.key});

  static void miniTest(BuildContext context) {
    final p = ProgressScope.read(context);
    final all = validQuestions(Content.questionsOf(p.activeExam))..shuffle();
    if (all.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bu sınavın soruları yakında; başka bir sınav seç.'))));
      return;
    }
    final qs = all.take(5).toList();
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => QuizScreen(title: tr('Nöbet arası · 5 dakika'), examId: p.activeExam, questions: qs, mode: QuizMode.practice, timeLimit: 300),
    ));
  }

  String _hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final s = p.security;
    final pattern = ShiftPattern.byId(s.shift);
    final start = DateTime.tryParse(s.shiftStart);
    final plan = ShiftPlanner.plan(s, DateTime.now());
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Nöbet modu'), maxLines: 2)),
      body: PageBody(children: [
        SCard(
          color: c.emSoft,
          child: Row(children: [
            Icon(Icons.bolt_rounded, color: c.em),
            const SizedBox(width: 12),
            Expanded(child: Text(tr('Nöbette 5 dakikan mı var? 5 soruluk mini test çöz.'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700))),
          ]),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(onPressed: () => miniTest(context), icon: const Icon(Icons.timer_outlined), label: Text(tr('5 dakikalık mini test'))),
        SectionTitle(tr('Nöbet düzenim')),
        TileGrid(phone: 2, wide: 4, minTile: 140, children: [
          for (final sp in ShiftPattern.all)
            ChoiceTile(
              selected: s.shift == sp.id,
              onTap: () => p.updateSecurity((x) => x.shift = sp.id),
              title: Text(tr(sp.name), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
            ),
        ]),
        const SizedBox(height: 10),
        if (pattern != null && pattern.blocks.isNotEmpty)
          SCard(
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: start ?? DateTime.now(),
                firstDate: DateTime.now().subtract(const Duration(days: 60)),
                lastDate: DateTime.now().add(const Duration(days: 60)),
                helpText: tr('İlk nöbet günü'),
              );
              if (d == null || !context.mounted) return;
              final t = await showTimePicker(context: context, initialTime: TimeOfDay(hour: start?.hour ?? 8, minute: start?.minute ?? 0), helpText: tr('Nöbet başlama saati'));
              if (t == null) return;
              p.updateSecurity((x) => x.shiftStart = DateTime(d.year, d.month, d.day, t.hour, t.minute).toIso8601String());
            },
            child: Row(children: [
              Icon(Icons.edit_calendar_outlined, color: c.accInk),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  start == null ? tr('Bir nöbetinin başladığı gün ve saati gir') : tr('Nöbet başlangıcı: {0} {1}', [fmtDate(start), _hm(start)]),
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
                ),
              ),
            ]),
          ),
        if (s.shift == 'ozel') ...[
          const SizedBox(height: 4),
          Text(tr('İzinli günlerini seç'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 1; i <= 7; i++)
              FilterChip(
                label: Text(_weekdays[i - 1]),
                selected: s.customOff.contains(i),
                showCheckmark: false,
                selectedColor: c.btn,
                backgroundColor: c.card,
                side: BorderSide(color: s.customOff.contains(i) ? c.btn : c.line),
                labelStyle: TextStyle(fontWeight: FontWeight.w700, color: s.customOff.contains(i) ? Colors.white : c.ink),
                onSelected: (v) => p.updateSecurity((x) => v ? x.customOff.add(i) : x.customOff.remove(i)),
              ),
          ]),
        ],
        if (plan.isNotEmpty) ...[
          SectionTitle(
            tr('Önümüzdeki 7 gün'),
            action: tr('Takvime ekle'),
            onAction: () => CalendarScreen.share(context, 'netice_nobet_plani', [
              for (final sl in plan.where((x) => x.start != null))
                CalEvent(
                  uid: 'nobet-${dayKey(sl.day)}',
                  title: tr('Netice Sınav: {0} dk çalışma', [sl.minutes]),
                  description: tr('Nöbet planına göre önerilen çalışma saati.'),
                  start: sl.start!,
                  durationMinutes: sl.minutes,
                  alarms: const [10],
                ),
            ]),
          ),
          for (final sl in plan)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Icon(sl.offDuty ? Icons.wb_sunny_outlined : Icons.local_police_outlined, color: sl.offDuty ? c.em : c.accInk),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${_weekdays[sl.day.weekday - 1]} · ${fmtDate(sl.day)}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text(
                        sl.start == null
                            ? tr('Nöbet günü · yalnız 5 dakikalık mini test')
                            : sl.offDuty
                                ? tr('İzin günü · {0} sularında {1} dk çalış', [_hm(sl.start!), sl.minutes])
                                : tr('Nöbet günü · {0} sularında {1} dk', [_hm(sl.start!), sl.minutes]),
                        style: TextStyle(color: c.sub, fontSize: 13),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
          Text(tr('Uzun nöbetlerden sonra dinlenme payı bırakılır. Öneriler 09:00–22:00 arasındadır.'), style: TextStyle(color: c.mute, fontSize: 12)),
        ] else
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(tr('Nöbet düzenini seç; izinli günlerine göre çalışma saatleri önerelim.'), style: TextStyle(color: c.sub)),
          ),
      ]),
    );
  }
}

// =============================================================================
// Terfi, kurs ve başvuru takvimi

class PersonalDatesScreen extends StatelessWidget {
  const PersonalDatesScreen({super.key});

  static Map<String, String> get kinds => {
        'terfi': tr('Terfi'),
        'kurs': tr('Kurs'),
        'basvuru': tr('Başvuru'),
        'sinav': tr('Sınav'),
        'diger': tr('Diğer'),
      };

  static CalEvent _event(PersonalDate d) => CalEvent(
        uid: 'kisisel-${d.id}',
        title: '${kinds[d.kind] ?? ''}: ${d.title}',
        description: tr('Netice Sınav hatırlatıcısı. Resmî tarihi kurumundan kontrol et.'),
        start: d.date,
        allDay: true,
        alarms: const [60 * 24 * 7, 60 * 24, 0],
      );

  Future<void> _add(BuildContext context) async {
    final p = ProgressScope.read(context);
    final ctl = TextEditingController();
    var kind = 'terfi';
    DateTime? date;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(tr('Tarih ekle')),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextField(controller: ctl, autofocus: true, decoration: InputDecoration(labelText: tr('Başlık (ör. Kıdem terfisi, dil kursu)'))),
            const SizedBox(height: 12),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final e in kinds.entries)
                ChoiceChip(
                  label: Text(e.value),
                  selected: kind == e.key,
                  showCheckmark: false,
                  selectedColor: ctx.c.btn,
                  labelStyle: TextStyle(fontWeight: FontWeight.w700, color: kind == e.key ? Colors.white : ctx.c.ink),
                  onSelected: (_) => set(() => kind = e.key),
                ),
            ]),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final d = await showDatePicker(
                  context: ctx,
                  initialDate: date ?? DateTime.now(),
                  firstDate: DateTime.now().subtract(const Duration(days: 30)),
                  lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                );
                if (d != null) set(() => date = d);
              },
              icon: const Icon(Icons.event_rounded),
              label: Text(date == null ? tr('Tarih seç') : fmtDate(date!)),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kaydet'))),
          ],
        ),
      ),
    );
    if (ok != true || date == null || ctl.text.trim().isEmpty) return;
    p.updateSecurity((s) {
      s.dates.add(PersonalDate(id: '${DateTime.now().microsecondsSinceEpoch}', title: ctl.text.trim(), kind: kind, date: date!));
      s.dates.sort((a, b) => a.date.compareTo(b.date));
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final dates = p.security.dates;
    final today = DateTime.now();
    final t0 = DateTime(today.year, today.month, today.day);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Terfi ve sınav takvimi'), maxLines: 2)),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: c.btn,
        foregroundColor: Colors.white,
        onPressed: () => _add(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(tr('Tarih ekle')),
      ),
      body: PageBody(children: [
        Text(
          tr('Terfi, kurs, başvuru ve sınav tarihlerini ekle; hatırlatıcıları telefonunun ya da bilgisayarının takvimine ekle. Resmî tarihleri kurumunun duyurusundan kontrol et.'),
          style: TextStyle(color: c.sub, height: 1.4),
        ),
        const SizedBox(height: 8),
        if (dates.isEmpty)
          EmptyState(icon: Icons.military_tech_outlined, title: tr('Henüz tarih yok'), text: tr('Sağ alttaki düğmeyle ilk tarihini ekle.'))
        else ...[
          SectionTitle(
            tr('Tarihlerim'),
            action: tr('Tümünü takvime ekle'),
            onAction: () => CalendarScreen.share(context, 'netice_kisisel_tarihler', [for (final d in dates) _event(d)]),
          ),
          for (final d in dates)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d.title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      const SizedBox(height: 2),
                      Text('${kinds[d.kind] ?? ''} · ${fmtDate(d.date)}', style: TextStyle(color: c.sub, fontSize: 13)),
                    ]),
                  ),
                  Pill(
                    d.date.isBefore(t0) ? tr('Geçti') : tr('{0} gün', [d.date.difference(t0).inDays]),
                    bg: d.date.isBefore(t0) ? c.line : c.accSoft,
                    fg: d.date.isBefore(t0) ? c.sub : c.accInk,
                  ),
                  IconButton(
                    tooltip: tr('Takvime ekle'),
                    onPressed: () => CalendarScreen.share(context, 'netice_${d.kind}', [_event(d)]),
                    icon: Icon(Icons.event_available_rounded, color: c.accInk),
                  ),
                  IconButton(
                    tooltip: tr('Sil'),
                    onPressed: () => p.updateSecurity((s) => s.dates.removeWhere((x) => x.id == d.id)),
                    icon: Icon(Icons.delete_outline_rounded, color: c.mute),
                  ),
                ]),
              ),
            ),
        ],
        const SizedBox(height: 70),
      ]),
    );
  }
}
