import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/models.dart';
import '../core/mevzuat.dart';
import 'question_bank_screen.dart';
import 'pro_kilit.dart';
import 'quiz_screen.dart';
import '../core/pro_sinir.dart';
import 'score_screen.dart';
import 'tools_screen.dart';
import 'scope.dart';
import 'pdf_export_sheet.dart';
import 'soru_sayisi.dart';
import 'sinav_denemesi_screen.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Denemeler: deneme başlat (süreli), ders testleri, geçmiş ve gelişim.
class TestsScreen extends StatelessWidget {
  const TestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final exam = p.exam;
    final all = validQuestions(Content.questionsOf(exam.id));
    // Karma deneme gerçek sınav kadar soru ve süreyle (ör. KPSS 120 soru, 130 dk);
    // havuz daha küçükse havuzun tamamı, soru başına gerçek süreyle.
    final count = math.min(all.length, exam.questionCount);
    final minutes = math.max(5, (exam.minutes * count / exam.questionCount).round());
    final history = p.results.where((r) => r.examId == exam.id).toList().reversed.toList();
    final full = history.where((r) => r.full).toList();
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Deneme'), maxLines: 2), actions: [
        if (all.isNotEmpty) IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.exam(context, exam.id), icon: const Icon(Icons.picture_as_pdf_outlined)),
        const SizedBox(width: 4),
      ]),
      body: all.isEmpty
          ? EmptyState(icon: Icons.timer_outlined, title: tr('Denemeler yakında'), text: tr('{0} denemeleri hazırlanıyor.', [exam.name]))
          : PageBody(max: 1080, children: [
              SCard(
                gradient: heroGradient(c),
                art: 'exams',
                radius: 26,
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  HeroArtRow(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('KARMA DENEME'), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontWeight: FontWeight.w800, letterSpacing: 1.2, fontSize: 12.5)),
                    const SizedBox(height: 8),
                    Text(tr('{0} soru · {1} dakika', [count, minutes]),
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    ]),
                  ),
                  const SizedBox(height: 6),
                  Text(tr('Her seferinde tüm konulardan karışık yeni sorular, gerçek sınavdaki süreyle. Cevaplar sonda görünür, net otomatik hesaplanır.'),
                      style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () async {
                      if (!await proHakVar(context, Kota.deneme) || !context.mounted) return;
                      final qs = mixedMock(exam.id, count);
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => QuizScreen(
                          title: tr('{0} karma deneme', [exam.name]),
                          examId: exam.id,
                          questions: qs,
                          mode: QuizMode.exam,
                          timeLimit: minutes * 60,
                          onResult: (_) => ProSinir.instance.kullan(Kota.deneme),
                        ),
                      ));
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(tr('Denemeyi başlat')),
                  ),
                  const ProKalanSatiri(Kota.deneme, onDark: true),
                  const SizedBox(height: 4),
                  TextButton.icon(
                    key: const ValueKey('deneme-soru-sayisi'),
                    onPressed: () async {
                      if (!await proHakVar(context, Kota.deneme) || !context.mounted) return;
                      final title = tr('{0} karma deneme', [exam.name]);
                      final perQ = exam.minutes / math.max(1, exam.questionCount);
                      final n = await soruSayisiSor(context, title: title, enFazla: all.length, varsayilan: count, dakikaSoruBasi: perQ);
                      if (n == null || !context.mounted) return;
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => QuizScreen(
                          title: title,
                          examId: exam.id,
                          questions: mixedMock(exam.id, n),
                          mode: QuizMode.exam,
                          timeLimit: math.max(60, (n * perQ * 60).round()),
                          onResult: (_) => ProSinir.instance.kullan(Kota.deneme),
                        ),
                      ));
                    },
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.tune_rounded),
                    label: Text(tr('Soru sayısını kendin seç')),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => PdfExport.questions(
                      context,
                      tr('{0} deneme kitapçığı', [exam.name]),
                      mixedMock(exam.id, count),
                      subtitle: tr('{0} soru · {1} dakika', [count, minutes]),
                    ),
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.picture_as_pdf_outlined),
                    label: Text(tr('Kâğıda bas: PDF deneme kitapçığı')),
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              TileGrid(wide: 2, children: [
                FeatureTile(
                  icon: Icons.inventory_2_outlined,
                  tint: c.acc,
                  title: tr('Soru bankası'),
                  text: ProSinir.instance.etkin
                      ? tr('{0} soru: derse, konuya, zorluğa göre süz', [fmtInt(all.length)])
                      : tr('{0} soru: derse, konuya, zorluğa göre süz, istediğin kadar çöz', [fmtInt(all.length)]),
                  onTap: () => QuestionBankScreen.open(context, examId: exam.id),
                ),
                FeatureTile(
                  icon: Icons.person_search_outlined,
                  title: tr('Benim sınavım'),
                  text: tr('Yalnız yanlış yaptığın ve zayıf olduğun konulardan deneme; soru sayısını sen seç'),
                  onTap: () => openMyExam(context),
                ),
                FeatureTile(
                  icon: Icons.calculate_outlined,
                  tint: c.em,
                  title: tr('Puan hesaplama ve cevap kontrolü'),
                  text: tr('Netlerinden tahmini puanını gör'),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ScoreScreen())),
                ),
              ]),
              GecmisDuzenBolumu(examId: exam.id),
              SectionTitle(tr('Ders testleri')),
              TileGrid(phone: 2, wide: 4, minTile: 140, children: [
                for (final s in Content.subjectsOf(exam.id))
                  FeatureTile(
                    icon: Icons.quiz_outlined,
                    tint: Color(s.color),
                    title: s.name,
                    text: tr('{0} soru', [fmtInt(validQuestions([for (final t in s.topics) ...t.questions]).length)]),
                    onTap: () => QuestionBankScreen.open(context, examId: exam.id, subjectId: s.id),
                  ),
              ]),
              const AdSlot.card(AdPage.tests, padding: EdgeInsets.only(top: 10)),
              if (full.length >= 2) ...[
                SectionTitle(tr('Gelişim')),
                SCard(child: SizedBox(height: 140, child: _Trend(values: [for (final r in full.reversed.take(10).toList().reversed) r.percent]))),
              ],
              SectionTitle(tr('Geçmiş'), action: history.isEmpty ? null : tr('{0} test', [history.length])),
              if (history.isEmpty)
                Text(tr('Henüz test çözmedin. İlk denemen burada görünecek.'), style: TextStyle(color: c.sub))
              else
                TileGrid(phone: 2, wide: 4, minTile: 140, children: [
                  for (final r in history.take(20))
                    FeatureTile(
                      icon: r.full ? Icons.timer_outlined : Icons.quiz_outlined,
                      tint: c.em,
                      trailing: tr('{0} net', [fmtNet(r.net)]),
                      title: r.title,
                      text: '${fmtDate(r.date)}\n${r.correct} D · ${r.wrong} Y · ${r.empty} B',
                    ),
                ]),
            ]),
    );
  }
}

class _Trend extends StatelessWidget {
  final List<double> values;
  const _Trend({required this.values});

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _TrendPainter(values, context.c), size: Size.infinite);
}

class _TrendPainter extends CustomPainter {
  final List<double> v;
  final SinavColors c;
  _TrendPainter(this.v, this.c);

  @override
  void paint(Canvas canvas, Size s) {
    if (v.length < 2) return;
    final grid = Paint()
      ..color = c.line
      ..strokeWidth = 1;
    for (final y in [0, .5, 1]) {
      canvas.drawLine(Offset(0, s.height * y), Offset(s.width, s.height * y), grid);
    }
    final pts = [
      for (var i = 0; i < v.length; i++) Offset(s.width * i / (v.length - 1), s.height * (1 - v[i] / 100)),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, Paint()
      ..color = c.acc
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round);
    for (final p in pts) {
      canvas.drawCircle(p, 4.5, Paint()..color = c.acc);
      canvas.drawCircle(p, 2, Paint()..color = c.card);
    }
  }

  @override
  bool shouldRepaint(_TrendPainter o) => true;
}

/// Karma deneme soruları: her konudan sırayla (dengeli), karışık, en çok [count] soru.
List<Question> mixedMock(String examId, int count, [math.Random? rnd]) {
  final r = rnd ?? math.Random();
  final pools = [
    for (final t in Content.topicsOf(examId))
      if (validQuestions(t.questions).isNotEmpty) [...validQuestions(t.questions)]..shuffle(r),
  ]..shuffle(r);
  final out = <Question>[];
  for (var i = 0; out.length < count && pools.any((p) => i < p.length); i++) {
    for (final p in pools) {
      if (i < p.length && out.length < count) out.add(p[i]);
    }
  }
  out.shuffle(r);
  // Gerçek sınavdaki gibi dersler sırayla (Türkçe 1–30, Matematik 31–60…); ders içinde karışık.
  final order = <String, int>{
    for (final (si, s) in Content.subjectsOf(examId).indexed)
      for (final t in s.topics)
        for (final q in t.questions) q.id: si,
  };
  final pos = {for (final (k, q) in out.indexed) q.id: k};
  out.sort((a, b) {
    final d = (order[a.id] ?? 1 << 20).compareTo(order[b.id] ?? 1 << 20);
    return d != 0 ? d : pos[a.id]!.compareTo(pos[b.id]!);
  });
  return out;
}
