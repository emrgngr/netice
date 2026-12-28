import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'pro_kilit.dart';
import 'quiz_screen.dart';
import '../core/pro_sinir.dart';
import 'scope.dart';
import 'pdf_export_sheet.dart';
import 'soru_sayisi.dart';
import 'theme.dart';
import 'widgets.dart';

/// Soru bankasında sorunun durumu.
enum BankStatus { all, unsolved, wrong, correct, wrongBook }

/// Soru bankası: seçilen sınavın tüm soruları; derse, konuya, duruma ve zorluğa göre
/// süzülür, aranır; istenen sayıda soru alıştırma ya da süreli deneme olarak çözülür.
class QuestionBankScreen extends StatefulWidget {
  final String? examId;
  final String? subjectId;
  final String? topicId;
  const QuestionBankScreen({super.key, this.examId, this.subjectId, this.topicId});

  static Future<void> open(BuildContext context, {String? examId, String? subjectId, String? topicId}) => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => QuestionBankScreen(examId: examId, subjectId: subjectId, topicId: topicId)),
      );

  @override
  State<QuestionBankScreen> createState() => _QuestionBankScreenState();
}

class _QuestionBankScreenState extends State<QuestionBankScreen> {
  static const _counts = [10, 20, 40, 80, 120, 200, 0]; // 0: tümü

  late String examId;
  String? subjectId;
  String? topicId;
  BankStatus status = BankStatus.all;
  int level = 0; // 0 tümü, 1 kolay, 2 orta, 3 zor
  int count = 20;
  bool shuffled = true;
  bool timed = false;
  String query = '';
  int shown = 30;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    examId = widget.examId ?? ProgressScope.read(context).activeExam;
    subjectId = widget.subjectId;
    topicId = widget.topicId;
    if (topicId != null) subjectId ??= Content.subjectOfTopic(topicId!)?.id;
    if (subjectId != null && !Content.subjectsOf(examId).any((s) => s.id == subjectId)) {
      // Ders bu sınavda yoksa (ör. konudan gelindi) dersi içeren ilk sınav açılır.
      examId = Content.exams.firstWhere((e) => e.subjectIds.contains(subjectId), orElse: () => Content.exam(examId)).id;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Topic> get _topics {
    final subs = Content.subjectsOf(examId).where((s) => subjectId == null || s.id == subjectId);
    return [
      for (final s in subs)
        for (final t in s.topics)
          if (topicId == null || t.id == topicId) t,
    ];
  }

  List<Question> _filtered(Map<String, bool> last, Map<String, int> wrongBook) {
    final q = query.trim().toLowerCase();
    return [
      for (final t in _topics)
        for (final x in validQuestions(t.questions))
          if ((level == 0 || x.level == level) &&
              switch (status) {
                BankStatus.all => true,
                BankStatus.unsolved => !last.containsKey(x.id),
                BankStatus.wrong => last[x.id] == false,
                BankStatus.correct => last[x.id] == true,
                BankStatus.wrongBook => wrongBook.containsKey(x.id),
              } &&
              (q.isEmpty || x.text.toLowerCase().contains(q) || x.options.any((o) => o.toLowerCase().contains(q))))
            x,
    ];
  }

  Future<void> _start(List<Question> pool) async {
    if (pool.isEmpty) return;
    final list = [...pool];
    if (shuffled) list.shuffle(math.Random());
    var n = count == 0 ? list.length : math.min(count, list.length);
    if (timed) {
      n = await proSoruIzni(context, n);
      if (n == 0 || !mounted) return;
    }
    final qs = list.take(n).toList();
    final exam = Content.exam(examId);
    final perQ = exam.minutes * 60 / math.max(1, exam.questionCount);
    final scope = topicId != null
        ? Content.topic(topicId!)?.title
        : subjectId != null
            ? Content.subjectsOf(examId).where((s) => s.id == subjectId).firstOrNull?.name
            : exam.name;
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => QuizScreen(
        title: tr('Soru bankası · {0}', [scope ?? exam.name]),
        examId: examId,
        questions: qs,
        mode: timed ? QuizMode.exam : QuizMode.practice,
        timeLimit: timed ? math.max(60, (perQ * qs.length).round()) : null,
        onResult: timed ? (r) => ProSinir.instance.kullan(Kota.soru, r.correct + r.wrong) : null,
      ),
    ));
  }

  Future<void> _pickExam() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.c.bg2,
      builder: (_) => _ExamSheet(current: examId),
    );
    if (picked != null && picked != examId) {
      setState(() {
        examId = picked;
        subjectId = null;
        topicId = null;
        shown = 30;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final exam = Content.exam(examId);
    final subjects = Content.subjectsOf(examId);
    final all = Content.questionsOf(examId);
    final solved = all.where((q) => p.lastAnswers.containsKey(q.id)).length;
    final wrong = all.where((q) => p.lastAnswers[q.id] == false).length;
    final pool = _filtered(p.lastAnswers, p.wrongBook);
    final n = count == 0 ? pool.length : math.min(count, pool.length);
    final selSubject = subjects.where((s) => s.id == subjectId).firstOrNull;

    final chipMax = math.min(MediaQuery.sizeOf(context).width, 1080.0) - 80;
    Widget chip(String label, bool selected, VoidCallback onTap) => ChoiceChip(
          // Uzun ders adları (ör. "Kolluk Mevzuatı: Kamu Düzeni ve Terörle Mücadele") taşmasın.
          label: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: chipMax),
            child: Text(label),
          ),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => setState(() {
            onTap();
            shown = 30;
          }),
          selectedColor: c.acc,
          labelStyle: TextStyle(fontWeight: FontWeight.w700, color: selected ? (c.dark ? c.bg : Colors.white) : c.ink),
          side: BorderSide(color: selected ? c.acc : c.line),
          backgroundColor: c.card,
        );

    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Text(t, style: TextStyle(fontWeight: FontWeight.w800, color: c.sub, fontSize: 12.5, letterSpacing: .4)),
        );

    return Scaffold(
      appBar: AppBar(title: FitText(tr('Soru bankası'), maxLines: 2), actions: [
        if (pool.isNotEmpty)
          IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.questions(
                context,
                tr('Soru bankası · {0}', [Content.topic(topicId ?? '')?.title ?? selSubject?.name ?? exam.name]),
                pool,
                subtitle: exam.name,
              ), icon: const Icon(Icons.picture_as_pdf_outlined)),
        const SizedBox(width: 4),
      ]),
      body: all.isEmpty
          ? EmptyState(
              icon: Icons.inventory_2_outlined,
              title: tr('Bu sınavın soruları hazırlanıyor'),
              text: tr('{0} için soru bankası yakında. Başka bir sınav seçebilirsin.', [exam.name]),
              action: FilledButton.icon(onPressed: _pickExam, icon: const Icon(Icons.swap_horiz_rounded), label: Text(tr('Sınav seç'))),
            )
          : PageBody(max: 1080, children: [
              SCard(
                gradient: heroGradient(c),
                art: 'soru_bankasi',
                radius: 26,
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text(tr('SORU BANKASI'),
                          style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w800, letterSpacing: 1.2, fontSize: 12.5)),
                    ),
                    TextButton.icon(
                      onPressed: _pickExam,
                      style: TextButton.styleFrom(foregroundColor: Colors.white),
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: Text(tr('Sınav değiştir')),
                    ),
                  ]),
                  HeroArtRow(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(exam.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(tr('{0} soru', [fmtInt(all.length)]), style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    Text(
                      tr('{0} çözüldü · {1} yanlış · {2} henüz çözülmedi', [fmtInt(solved), fmtInt(wrong), fmtInt(all.length - solved)]),
                      style: TextStyle(color: Colors.white.withValues(alpha: .88)),
                    ),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  Bar(value: all.isEmpty ? 0 : solved / all.length, color: Colors.white),
                ]),
              ),
              label(tr('DERS')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                chip(tr('Tüm dersler'), subjectId == null, () {
                  subjectId = null;
                  topicId = null;
                }),
                for (final s in subjects)
                  chip('${s.name} · ${fmtInt(validQuestions([for (final t in s.topics) ...t.questions]).length)}', subjectId == s.id, () {
                    subjectId = s.id;
                    topicId = null;
                  }),
              ]),
              if (selSubject != null) ...[
                label(tr('KONU')),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  chip(tr('Tüm konular'), topicId == null, () => topicId = null),
                  for (final t in selSubject.topics) chip('${t.title} · ${fmtInt(validQuestions(t.questions).length)}', topicId == t.id, () => topicId = t.id),
                ]),
              ],
              label(tr('DURUM')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                chip(tr('Tümü'), status == BankStatus.all, () => status = BankStatus.all),
                chip(tr('Çözmediklerim'), status == BankStatus.unsolved, () => status = BankStatus.unsolved),
                chip(tr('Yanlış yaptıklarım'), status == BankStatus.wrong, () => status = BankStatus.wrong),
                chip(tr('Doğru yaptıklarım'), status == BankStatus.correct, () => status = BankStatus.correct),
                chip(tr('Yanlış defterim'), status == BankStatus.wrongBook, () => status = BankStatus.wrongBook),
              ]),
              label(tr('ZORLUK')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                chip(tr('Tümü'), level == 0, () => level = 0),
                chip(tr('Kolay'), level == 1, () => level = 1),
                chip(tr('Orta'), level == 2, () => level = 2),
                chip(tr('Zor'), level == 3, () => level = 3),
              ]),
              label(tr('ARA')),
              TextField(
                controller: _search,
                onChanged: (v) => setState(() {
                  query = v;
                  shown = 30;
                }),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded),
                  hintText: tr('Soru ya da şık içinde ara'), hintMaxLines: 8,
                  suffixIcon: query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: tr('Temizle'),
                          onPressed: () => setState(() {
                            _search.clear();
                            query = '';
                          }),
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              label(tr('SORU SAYISI')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final k in _counts) chip(k == 0 ? tr('Tümü ({0})', [fmtInt(pool.length)]) : '$k', count == k, () => count = k),
                if (pool.isNotEmpty)
                  ActionChip(
                    key: const ValueKey('banka-soru-elle'),
                    avatar: const Icon(Icons.edit_outlined, size: 16),
                    label: Text(_counts.contains(count) ? tr('İstediğin sayı') : tr('{0} soru', [fmtInt(count)])),
                    onPressed: () async {
                      final n = await soruSayisiSor(context, title: tr('Soru bankası'), enFazla: pool.length, varsayilan: count == 0 ? pool.length : count);
                      if (n == null || !mounted) return;
                      setState(() => count = n >= pool.length ? 0 : n);
                      _start(pool);
                    },
                  ),
              ]),
              label(tr('ÇÖZME BİÇİMİ')),
              Wrap(spacing: 8, runSpacing: 8, children: [
                chip(tr('Alıştırma: cevap hemen'), !timed, () => timed = false),
                chip(tr('Süreli: cevaplar sonda'), timed, () => timed = true),
                chip(tr('Karışık sıra'), shuffled, () => shuffled = true),
                chip(tr('Sırayla'), !shuffled, () => shuffled = false),
              ]),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: pool.isEmpty ? null : () => _start(pool),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(pool.isEmpty ? tr('Bu süzgece uyan soru yok') : tr('{0} soruyu çöz', [fmtInt(n)])),
                ),
              ),
              SectionTitle(tr('Eşleşen sorular'), action: fmtInt(pool.length)),
              for (final (i, q) in pool.take(shown).indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _QuestionRow(
                    index: i + 1,
                    q: q,
                    last: p.lastAnswers[q.id],
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => QuizScreen(title: tr('Soru bankası'), examId: examId, questions: pool.skip(i).take(math.max(1, count == 0 ? pool.length : count)).toList(), mode: QuizMode.practice),
                    )),
                  ),
                ),
              if (pool.length > shown)
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => shown += 50),
                    icon: const Icon(Icons.expand_more_rounded),
                    label: Text(tr('{0} soru daha göster', [fmtInt(math.min(50, pool.length - shown))])),
                  ),
                ),
            ]),
    );
  }
}

class _QuestionRow extends StatelessWidget {
  final int index;
  final Question q;
  final bool? last;
  final VoidCallback onTap;
  const _QuestionRow({required this.index, required this.q, required this.last, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final (icon, color) = switch (last) {
      true => (Icons.check_circle_rounded, c.good),
      false => (Icons.cancel_rounded, c.bad),
      null => (Icons.radio_button_unchecked_rounded, c.mute),
    };
    final lv = switch (q.level) { 1 => tr('Kolay'), 3 => tr('Zor'), _ => tr('Orta') };
    return SCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 34,
          child: Text('$index', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub)),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(q.text, style: TextStyle(color: c.ink, height: 1.35)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, children: [
              Pill(lv),
              if (Content.topicOfQuestion(q.id) case final t?) Pill(t.title, bg: c.emSoft, fg: c.em),
            ]),
          ]),
        ),
        const SizedBox(width: 8),
        Icon(icon, color: color, size: 22),
      ]),
    );
  }
}

class _ExamSheet extends StatefulWidget {
  final String current;
  const _ExamSheet({required this.current});

  @override
  State<_ExamSheet> createState() => _ExamSheetState();
}

class _ExamSheetState extends State<_ExamSheet> {
  String q = '';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final exams = [
      for (final e in Content.exams)
        if (Content.questionCount(e.id) > 0 && (q.isEmpty || e.name.toLowerCase().contains(q.toLowerCase()) || tr(e.group).toLowerCase().contains(q.toLowerCase()))) e,
    ]..sort((a, b) => Content.questionCount(b.id).compareTo(Content.questionCount(a.id)));
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .85,
      builder: (_, ctrl) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            autofocus: false,
            onChanged: (v) => setState(() => q = v),
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Sınav ara'), hintMaxLines: 8),
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: ctrl,
            itemCount: exams.length,
            itemBuilder: (_, i) {
              final e = exams[i];
              return ListTile(
                selected: e.id == widget.current,
                selectedColor: c.accInk,
                title: Text(e.name, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                subtitle: Text('${tr(e.group)} · ${tr('{0} soru', [fmtInt(Content.questionCount(e.id))])}', style: TextStyle(color: c.sub)),
                trailing: e.id == widget.current ? Icon(Icons.check_rounded, color: c.em) : null,
                onTap: () => Navigator.of(context).pop(e.id),
              );
            },
          ),
        ),
      ]),
    );
  }
}
