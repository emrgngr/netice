import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../core/scoring.dart';
import '../core/store.dart';
import '../omr/form_layout.dart';
import '../omr/kid_layout.dart';
import '../omr/template.dart';
import 'theme.dart';
import '../l10n/l10n.dart';

/// İşaretli kâğıt: düzleştirilmiş kâğıt fotoğrafının üzerine her soru için
/// doğru (yeşil halka), yanlış (kırmızı halka + doğru şık yeşil kesik halka),
/// boş (doğru şık gri kesik halka), silik/belirsiz işaret (turuncu halka ve
/// soru işareti: öğretmen kontrol edecek) ve iptal (gri çizgi) işaretleri çizilir.
class AnnotatedSheet extends StatelessWidget {
  final Uint8List jpeg;
  final Exam exam;
  final Result result;

  /// Kâğıdın kitapçığı; A değilse daireler o kitapçığın sırasına göre gösterilir.
  final int booklet;

  /// Başka firma formu ise şablonu.
  final FormTemplate? template;
  const AnnotatedSheet(
      {super.key, required this.jpeg, required this.exam, required this.result, this.booklet = 0, this.template});

  @override
  Widget build(BuildContext context) => AspectRatio(
        aspectRatio: kidLayoutFor(exam) != null
            ? 1 / kidLayoutFor(exam)!.aspect
            : (template == null ? FormLayout.pageWidth / FormLayout.pageHeight : 1 / template!.aspect),
        child: Stack(fit: StackFit.expand, children: [
          Image.memory(jpeg, fit: BoxFit.fill, gaplessPlayback: true),
          CustomPaint(painter: SheetMarksPainter(exam: exam, result: result, booklet: booklet, template: template)),
        ]),
      );
}

class SheetMarksPainter extends CustomPainter {
  final Exam exam;
  final Result result;
  final int booklet;
  final bool drawScore;
  final FormTemplate? template;
  SheetMarksPainter({required this.exam, required this.result, this.booklet = 0, this.drawScore = true, this.template});

  @override
  void paint(Canvas canvas, Size size) {
    // Çocuk sınavında görüntü, köşedeki cevap kutusudur.
    final kid = kidLayoutFor(exam);
    final t = kid == null ? template : null;
    final k = size.width / (kid != null ? kid.width : (t == null ? FormLayout.pageWidth : FormTemplate.width));
    // Rozet ölçüsü (mm); küçük kutuda rozet kutuya göre küçültülür.
    final mm = kid != null ? k * 0.55 : size.width / FormLayout.pageWidth;
    final layout = layoutFor(exam, mini: result.sheet.mini, classic: result.sheet.classicForm);
    Offset at(Pt p) => Offset(p.x * k, p.y * k);
    // Şablonda daire boyutu bloktan gelir.
    final unit = kid != null ? KidLayout.bubbleRadius : (t == null || t.blocks.isEmpty ? layout.bubbleR : t.blocks.first.radius);
    final r = unit * k * (t == null ? 1.45 : 1.25);
    final sw = t == null ? 0.55 * k * (kid != null ? 0.8 : 1) : unit * k * 0.2;
    Pt bubble(int row, int c) {
      if (kid != null) return kid.answerBubble(row, c);
      if (t == null) return layout.answerBubble(row, c);
      for (final b in t.blocks) {
        final q = row - (b.start - 1);
        if (q >= 0 && q < b.count) return b.bubble(q, c);
      }
      return const Pt(-100, -100);
    }

    Paint ring(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = sw;
    void dashed(Offset c, Color col) {
      const n = 10;
      for (var i = 0; i < n; i++) {
        final a = i * 2 * 3.14159265 / n;
        canvas.drawArc(Rect.fromCircle(center: c, radius: r), a, 3.14159265 / n, false, ring(col));
      }
    }

    // A sırasındaki soru i, öğrencinin kitapçığında hangi satırda basılı?
    int printedRow(int aIndex) => exam.printedIndex(booklet, aIndex);

    for (var i = 0; i < exam.questionCount; i++) {
      final q = exam.questionAt(result.sheet.booklet, i);
      final row = printedRow(i);
      final marked = result.sheet.answers[i].marked;
      if (q.cancelled) {
        final a = at(bubble(row, 0));
        final b = at(bubble(row, exam.choiceCount - 1));
        canvas.drawLine(a - Offset(r, 0), b + Offset(r, 0), Paint()
          ..color = NColors.gray
          ..strokeWidth = sw);
        continue;
      }
      final outcome = result.outcomes[i];
      // Silik ya da belirsiz işaret (öğretmen henüz bakmadı): ayrı renk.
      final pending = result.sheet.answers[i].needsReview;
      for (final c in marked) {
        canvas.drawCircle(at(bubble(row, exam.printedChoice(booklet, i, c))), r,
            ring(pending ? NColors.amber : (q.correct.contains(c) && outcome == Outcome.correct ? NColors.emerald : NColors.coral)));
      }
      if (outcome != Outcome.correct) {
        for (final c in q.correct) {
          if (marked.contains(c)) continue;
          dashed(at(bubble(row, exam.printedChoice(booklet, i, c))), outcome == Outcome.blank ? NColors.gray : NColors.emerald);
        }
      }
      // Satır sonunda onay / çarpı / çizgi
      final end = at(bubble(row, exam.choiceCount - 1)) + Offset(r * 2.3, 0);
      final m = r * 0.75;
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = sw * 1.3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      if (pending) {
        // Soru işareti: kontrol bekliyor.
        final tp = TextPainter(
          text: TextSpan(text: '?', style: TextStyle(color: NColors.amber, fontSize: m * 2.2, fontWeight: FontWeight.w900, height: 1)),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, end + Offset(m * 0.6 - tp.width / 2, -tp.height / 2));
        continue;
      }
      switch (outcome) {
        case Outcome.correct:
          canvas.drawPath(
              Path()
                ..moveTo(end.dx, end.dy)
                ..lineTo(end.dx + m * 0.6, end.dy + m * 0.6)
                ..lineTo(end.dx + m * 1.6, end.dy - m * 0.7),
              p..color = NColors.emerald);
        case Outcome.wrong:
          p.color = NColors.coral;
          canvas.drawLine(end + Offset(0, -m * 0.6), end + Offset(m * 1.2, m * 0.6), p);
          canvas.drawLine(end + Offset(0, m * 0.6), end + Offset(m * 1.2, -m * 0.6), p);
        default:
          canvas.drawLine(end, end + Offset(m * 1.2, 0), p..color = NColors.gray);
      }
    }

    if (drawScore) {
      // Sağ üstte puan rozeti
      final box = RRect.fromRectAndRadius(
          kid != null
              ? Rect.fromLTWH(size.width - 46 * mm, 15 * mm, 38 * mm, 18 * mm)
              : Rect.fromLTWH(size.width - 58 * mm, t == null ? 246 * mm : 12 * mm, 38 * mm, 18 * mm),
          Radius.circular(3 * mm));
      canvas.drawRRect(box, Paint()..color = NColors.ink.withValues(alpha: 0.92));
      final tp = TextPainter(
        text: TextSpan(children: [
          TextSpan(
              text: result.score.toStringAsFixed(result.score % 1 == 0 ? 0 : 1).replaceAll('.', L10n.decimal),
              style: TextStyle(fontFamily: 'PlusJakartaSans', color: Colors.white, fontSize: 9 * mm, fontWeight: FontWeight.w900)),
          TextSpan(
              text: '\n${result.correct} ${tr('D')} · ${result.wrong} ${tr('Y')} · ${result.blank} ${tr('B')}',
              style: TextStyle(fontFamily: 'PlusJakartaSans', color: Colors.white70, fontSize: 2.9 * mm, fontWeight: FontWeight.w600)),
        ]),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout(minWidth: box.width, maxWidth: box.width);
      tp.paint(canvas, Offset(box.left, box.top + (box.height - tp.height) / 2));
    }
  }

  @override
  bool shouldRepaint(SheetMarksPainter o) => o.result != result || o.template != template;
}
