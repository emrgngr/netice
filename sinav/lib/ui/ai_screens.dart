import 'dart:convert';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ai.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Yapay zekâ ekranlarında ortak: yükleniyor, hata ve kota satırı.
class _AiState extends StatelessWidget {
  final bool loading;
  final AiError? error;
  final VoidCallback? onRetry;
  final String loadingText;
  const _AiState({required this.loading, required this.error, required this.onRetry, required this.loadingText});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    if (loading) {
      return SCard(
        child: Row(children: [
          const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.6)),
          const SizedBox(width: 14),
          Expanded(child: Text(loadingText, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600))),
        ]),
      );
    }
    if (error == null) return const SizedBox.shrink();
    return SCard(
      color: c.accSoft,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.cloud_off_rounded, color: c.accInk),
          const SizedBox(width: 8),
          Expanded(child: Text(error!.message, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, height: 1.4))),
        ]),
        if (onRetry != null && error!.code != 'quota') ...[
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(tr('Tekrar dene')))),
        ],
      ]),
    );
  }
}

class _Quota extends StatelessWidget {
  final AiAnswer a;
  const _Quota(this.a);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(
        '${tr('Yapay zekâ hata yapabilir; önemli bilgileri kaynağından doğrula.')} ${a.limit > 0 ? tr('Bu ay {0}/{1} hak kullanıldı.', [a.used, a.limit]) : ''}',
        textAlign: TextAlign.center,
        style: TextStyle(color: c.mute, fontSize: 12),
      ),
    );
  }
}

/// Başlıklı metin kutusu.
class _Box extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  final bool soft;
  const _Box({required this.icon, required this.title, required this.child, this.soft = false});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        color: soft ? c.emSoft : null,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, size: 20, color: soft ? c.em : c.accInk),
            const SizedBox(width: 8),
            Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
          ]),
          const SizedBox(height: 8),
          child,
        ]),
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  final List<String> steps;
  const _Steps(this.steps);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Column(children: [
      for (var i = 0; i < steps.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 12, backgroundColor: c.em, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800))),
            const SizedBox(width: 10),
            Expanded(child: SelectableText(steps[i], style: TextStyle(color: c.ink, height: 1.5))),
          ]),
        ),
    ]);
  }
}

class _Text extends StatelessWidget {
  final String text;
  const _Text(this.text);
  @override
  Widget build(BuildContext context) => SelectableText(text, style: TextStyle(color: context.c.ink, height: 1.5));
}

// -----------------------------------------------------------------------------
// Yanlışımı açıkla
// -----------------------------------------------------------------------------

/// Soru için adım adım anlatım: neden doğru, seçtiğin neden yanlış, akılda
/// tutma ipucu ve benzer mini soru.
class ExplainScreen extends StatefulWidget {
  final Question q;
  final int? chosen;

  /// Yanlış defterinde öğrencinin işaretlediği şık bilinmez.
  final bool knownChoice;
  const ExplainScreen({super.key, required this.q, required this.chosen, this.knownChoice = true});

  static void open(BuildContext context, Question q, int? chosen, {bool knownChoice = true}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExplainScreen(q: q, chosen: chosen, knownChoice: knownChoice)));

  @override
  State<ExplainScreen> createState() => _ExplainScreenState();
}

class _ExplainScreenState extends State<ExplainScreen> {
  AiAnswer? _a;
  AiError? _err;
  bool _loading = false;
  bool _showPractice = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _err = null;
    });
    try {
      final a = await SinavAi.explain(ProgressScope.read(context), widget.q, widget.chosen);
      if (mounted) setState(() => _a = a);
    } on AiError catch (e) {
      if (mounted) setState(() => _err = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final q = widget.q;
    final a = _a;
    String l(int i) => String.fromCharCode(65 + i);
    return Scaffold(
      appBar: AppBar(title: Text(tr('Yanlışımı açıkla'))),
      body: PageBody(children: [
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(q.text, style: TextStyle(color: c.ink, height: 1.45, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            for (var i = 0; i < q.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text('${l(i)}) ${q.options[i]}',
                    style: TextStyle(
                      color: i == q.answer ? c.em : (i == widget.chosen ? c.bad : c.sub),
                      fontWeight: i == q.answer || i == widget.chosen ? FontWeight.w800 : FontWeight.w500,
                    )),
              ),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 6, children: [
              Pill(tr('Doğru: {0}', [l(q.answer)]), bg: c.em, fg: Colors.white, icon: Icons.check_rounded),
              if (widget.knownChoice)
                Pill(widget.chosen == null ? tr('Boş bıraktın') : tr('Senin: {0}', [l(widget.chosen!)]), bg: c.accSoft, fg: c.accInk),
            ]),
          ]),
        ),
        const SizedBox(height: 12),
        _AiState(loading: _loading, error: _err, onRetry: _load, loadingText: tr('Asistan soruyu inceliyor...')),
        if (a != null) ...[
          if (a.list('steps').isNotEmpty) _Box(icon: Icons.format_list_numbered_rounded, title: tr('Adım adım çözüm'), child: _Steps(a.list('steps'))),
          if (a.s('why_wrong').isNotEmpty) _Box(icon: Icons.psychology_alt_outlined, title: tr('Neden yanlış oldu?'), child: _Text(a.s('why_wrong'))),
          if (a.s('remember').isNotEmpty) _Box(icon: Icons.lightbulb_outline_rounded, title: tr('Aklında tut'), soft: true, child: _Text(a.s('remember'))),
          if (a.s('practice_question').isNotEmpty)
            _Box(
              icon: Icons.quiz_outlined,
              title: tr('Kendini dene'),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _Text(a.s('practice_question')),
                const SizedBox(height: 8),
                if (_showPractice)
                  Text(a.s('practice_answer'), style: TextStyle(color: c.em, fontWeight: FontWeight.w700, height: 1.45))
                else
                  OutlinedButton(onPressed: () => setState(() => _showPractice = true), child: Text(tr('Cevabı göster'))),
              ]),
            ),
          if (a.s('note').isNotEmpty) _Box(icon: Icons.info_outline_rounded, title: tr('Not'), child: _Text(a.s('note'))),
          _Quota(a),
        ],
      ]),
    );
  }
}

/// Soru altında küçük "Yanlışımı açıkla" düğmesi.
class ExplainButton extends StatelessWidget {
  final Question q;
  final int? chosen;
  const ExplainButton({super.key, required this.q, required this.chosen});

  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => ExplainScreen.open(context, q, chosen),
        icon: const Icon(Icons.auto_awesome_rounded, size: 18),
        label: Text(chosen == q.answer ? tr('Daha ayrıntılı anlat') : tr('Yanlışımı açıkla')),
      );
}

// -----------------------------------------------------------------------------
// Fotoğraftan soru
// -----------------------------------------------------------------------------

/// Çözemediğin sorunun fotoğrafını çek; asistan adım adım çözsün.
class PhotoSolveScreen extends StatefulWidget {
  const PhotoSolveScreen({super.key});

  @override
  State<PhotoSolveScreen> createState() => _PhotoSolveScreenState();
}

class _PhotoSolveScreenState extends State<PhotoSolveScreen> {
  Uint8List? _img;
  bool _png = false;
  final _note = TextEditingController();
  AiAnswer? _a;
  AiError? _err;
  bool _loading = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await ImagePicker().pickImage(source: src, maxWidth: 1800, maxHeight: 1800, imageQuality: 82);
      if (f == null) return;
      final b = await f.readAsBytes();
      setState(() {
        _img = b;
        _png = f.name.toLowerCase().endsWith('.png');
        _a = null;
        _err = null;
      });
    } catch (_) {
      setState(() => _err = const AiError('bad_image'));
    }
  }

  Future<void> _solve() async {
    final img = _img;
    if (img == null) return;
    setState(() {
      _loading = true;
      _err = null;
      _a = null;
    });
    try {
      final a = await SinavAi.photo(ProgressScope.read(context), img, png: _png, note: _note.text.trim());
      if (mounted) setState(() => _a = a);
    } on AiError catch (e) {
      if (mounted) setState(() => _err = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final a = _a;
    final camera = ImagePicker().supportsImageSource(ImageSource.camera);
    return Scaffold(
      appBar: AppBar(title: Text(tr('Fotoğraftan soru'))),
      body: PageBody(children: [
        Text(tr('Çözemediğin sorunun fotoğrafını çek ya da galeriden seç. Asistan soruyu okur, adım adım çözer ve yöntemi anlatır.'),
            style: TextStyle(color: c.sub, height: 1.45)),
        const SizedBox(height: 12),
        Row(children: [
          if (camera) ...[
            Expanded(child: FilledButton.icon(onPressed: _loading ? null : () => _pick(ImageSource.camera), icon: const Icon(Icons.photo_camera_outlined), label: Text(tr('Fotoğraf çek')))),
            const SizedBox(width: 10),
          ],
          Expanded(child: OutlinedButton.icon(onPressed: _loading ? null : () => _pick(ImageSource.gallery), icon: const Icon(Icons.photo_library_outlined), label: Text(tr('Galeriden seç')))),
        ]),
        if (_img != null) ...[
          const SizedBox(height: 12),
          ClipRRect(borderRadius: BorderRadius.circular(16), child: ConstrainedBox(constraints: const BoxConstraints(maxHeight: 320), child: Image.memory(_img!, fit: BoxFit.contain))),
          const SizedBox(height: 10),
          TextField(
            controller: _note,
            maxLength: 300,
            decoration: InputDecoration(labelText: tr('Not (isteğe bağlı)'), hintText: tr('Örn. 3. sorudaki grafiği anlamadım')),
          ),
          FilledButton.icon(onPressed: _loading ? null : _solve, icon: const Icon(Icons.auto_awesome_rounded), label: Text(tr('Çöz ve anlat'))),
        ],
        const SizedBox(height: 12),
        _AiState(loading: _loading, error: _err, onRetry: _img == null ? null : _solve, loadingText: tr('Asistan soruyu okuyor ve çözüyor...')),
        if (a != null) ...[
          if (a.s('problem').isNotEmpty) _Box(icon: Icons.warning_amber_rounded, title: tr('Fotoğraf okunamadı'), child: _Text(a.s('problem'))),
          if (a.s('question').isNotEmpty) _Box(icon: Icons.article_outlined, title: tr('Okunan soru'), child: _Text(a.s('question'))),
          if (a.list('steps').isNotEmpty) _Box(icon: Icons.format_list_numbered_rounded, title: tr('Adım adım çözüm'), child: _Steps(a.list('steps'))),
          if (a.s('answer').isNotEmpty)
            _Box(icon: Icons.check_circle_outline_rounded, title: tr('Cevap'), soft: true, child: Text(a.s('answer'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, height: 1.45))),
          if (a.s('remember').isNotEmpty) _Box(icon: Icons.lightbulb_outline_rounded, title: tr('Aklında tut'), child: _Text(a.s('remember'))),
          _Quota(a),
        ],
        const SizedBox(height: 10),
        Text(tr('Fotoğraflar kaydedilmez; yalnız çözüm için kullanılır.'), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12)),
      ]),
    );
  }
}

// -----------------------------------------------------------------------------
// Haftalık plan
// -----------------------------------------------------------------------------

/// Kalan gün, zayıf ve okunmamış konulara göre 7 günlük kişisel plan.
class WeeklyPlanScreen extends StatefulWidget {
  const WeeklyPlanScreen({super.key});

  @override
  State<WeeklyPlanScreen> createState() => _WeeklyPlanScreenState();
}

class _WeeklyPlanScreenState extends State<WeeklyPlanScreen> {
  AiError? _err;
  bool _loading = false;

  Future<void> _make() async {
    final p = ProgressScope.read(context);
    setState(() {
      _loading = true;
      _err = null;
    });
    try {
      final a = await SinavAi.plan(p);
      p.setAiPlan(jsonEncode({...a.data, 'exam': p.activeExam, 'made': DateTime.now().toIso8601String()}));
    } on AiError catch (e) {
      if (mounted) setState(() => _err = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    Map<String, dynamic>? plan;
    try {
      if (p.aiPlan.isNotEmpty) plan = jsonDecode(p.aiPlan) as Map<String, dynamic>;
    } catch (_) {}
    if (plan != null && plan['exam'] != p.activeExam) plan = null;
    final days = (plan?['days'] as List?) ?? const [];
    final made = DateTime.tryParse('${plan?['made'] ?? ''}');
    return Scaffold(
      appBar: AppBar(title: Text(tr('Haftalık plan'))),
      body: PageBody(children: [
        Text(tr('Sınavına kalan gün, zayıf konuların ve günlük hedefine göre 7 günlük plan hazırlanır.'), style: TextStyle(color: c.sub, height: 1.45)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 6, children: [
          Pill(tr('{0} gün kaldı', [p.daysLeft(p.activeExam)]), icon: Icons.event_outlined),
          Pill(tr('Günde {0} soru', [p.dailyGoal]), icon: Icons.flag_outlined),
          Pill(tr('{0} zayıf konu', [p.weakTopics(p.activeExam).length]), icon: Icons.trending_down_rounded),
        ]),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _loading ? null : _make,
          icon: const Icon(Icons.auto_awesome_rounded),
          label: Text(plan == null ? tr('Planımı hazırla') : tr('Yeni plan hazırla')),
        ),
        const SizedBox(height: 12),
        _AiState(loading: _loading, error: _err, onRetry: _make, loadingText: tr('Planın hazırlanıyor...')),
        if (plan != null) ...[
          if ('${plan['advice'] ?? ''}'.trim().isNotEmpty)
            _Box(icon: Icons.tips_and_updates_outlined, title: tr('Bu haftanın tavsiyesi'), soft: true, child: _Text('${plan['advice']}'.trim())),
          for (var i = 0; i < days.length; i++) _PlanDay(index: i, day: days[i] as Map),
          if (made != null)
            Text(tr('Hazırlanma: {0}', ['${made.day}.${made.month}.${made.year}']), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12)),
        ],
      ]),
    );
  }
}

class _PlanDay extends StatelessWidget {
  final int index;
  final Map day;
  const _PlanDay({required this.index, required this.day});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final tasks = [for (final t in (day['tasks'] as List?) ?? const []) '$t'];
    final min = (day['minutes'] as num?)?.toInt() ?? 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: c.em, borderRadius: BorderRadius.circular(11)),
              child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text('${day['title'] ?? ''}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
            if (min > 0) Text(tr('{0} dk', [min]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 8),
          for (final t in tasks)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(top: 3), child: Icon(Icons.check_circle_outline_rounded, size: 16, color: c.em)),
                const SizedBox(width: 8),
                Expanded(child: Text(t, style: TextStyle(color: c.ink, height: 1.4))),
              ]),
            ),
        ]),
      ),
    );
  }
}
