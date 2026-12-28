import 'package:material_ui/material_ui.dart';

import '../core/lesson.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';

/// `**kalın**` ve `*eğik*` işaretlerini metin parçalarına çevirir.
List<InlineSpan> inlineSpans(String text, TextStyle base) {
  final out = <InlineSpan>[];
  final re = RegExp(r'\*\*(.+?)\*\*|\*(.+?)\*');
  var last = 0;
  for (final m in re.allMatches(text)) {
    if (m.start > last) out.add(TextSpan(text: text.substring(last, m.start)));
    if (m.group(1) != null) {
      out.add(
        TextSpan(
          text: m.group(1),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      );
    } else {
      out.add(
        TextSpan(
          text: m.group(2),
          style: const TextStyle(fontStyle: FontStyle.italic),
        ),
      );
    }
    last = m.end;
  }
  if (last < text.length) out.add(TextSpan(text: text.substring(last)));
  return out;
}

/// Ayrıntılı konu anlatımı: içindekiler + bölümler, örnek/dikkat kutuları.
class LessonView extends StatefulWidget {
  final Lesson lesson;
  const LessonView({super.key, required this.lesson});

  @override
  State<LessonView> createState() => _LessonViewState();
}

class _LessonViewState extends State<LessonView> {
  late final Map<LHeading, GlobalKey> _keys = {for (final h in widget.lesson.sections) h: GlobalKey()};

  void _go(LHeading h) {
    final ctx = _keys[h]?.currentContext;
    if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic, alignment: .02);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final lh = ProgressScope.of(context).lineHeight;
    final sections = widget.lesson.sections;
    // Matematik ve küme sembolleri ana yazı tipinde yok: her platformda aynı görünsün diye yedek.
    return DefaultTextStyle.merge(
      style: const TextStyle(fontFamilyFallback: ['DejaVuSans']),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (sections.length > 2)
            Container(
              margin: const EdgeInsets.only(bottom: 22),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: c.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(Icons.toc_rounded, size: 20, color: c.accInk),
                      const SizedBox(width: 8),
                      Text(
                        tr('İÇİNDEKİLER'),
                        style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1, fontSize: 13, color: c.accInk),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  for (final h in sections)
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _go(h),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                h.text,
                                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: c.ink),
                              ),
                            ),
                            Icon(Icons.chevron_right_rounded, size: 18, color: c.mute),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          for (final b in widget.lesson.blocks) _block(context, b, lh, key: b is LHeading ? _keys[b] : null),
        ],
      ),
    );
  }

  Widget _block(BuildContext context, LessonBlock b, double lh, {Key? key}) {
    final c = context.c;
    final body = TextStyle(fontSize: 16, height: lh, color: c.ink);
    switch (b) {
      case LHeading(:final text, :final level):
        if (level == 2) {
          // "4. Kamu düzeni" → numara rozette, başlık yanında.
          final m = RegExp(r'^(\d{1,2})[.)]\s+(.+)$').firstMatch(text);
          return Padding(
            key: key,
            padding: const EdgeInsets.only(top: 18, bottom: 14),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (m != null) ...[
                Container(
                  constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(11)),
                  child: Text(m.group(1)!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: m == null ? 0 : 3),
                  child: Text(m?.group(2) ?? text, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: c.ink, height: 1.3)),
                ),
              ),
            ]),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 6),
          child: Text(
            text,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: c.accInk, height: 1.3),
          ),
        );
      case LPara(:final text):
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text.rich(TextSpan(style: body, children: inlineSpans(text, body))),
        );
      case LList(:final items, :final numbered):
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 26,
                        child: numbered
                            ? Text(
                                '${i + 1}.',
                                style: body.copyWith(fontWeight: FontWeight.w800, color: c.accInk),
                              )
                            : Padding(
                                padding: EdgeInsets.only(top: (16 * lh - 7) / 2, left: 4),
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(color: c.acc, shape: BoxShape.circle),
                                  ),
                                ),
                              ),
                      ),
                      Expanded(
                        child: Text.rich(TextSpan(style: body, children: inlineSpans(items[i], body))),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      case LOptions(:final items):
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              for (final (k, v) in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        margin: const EdgeInsets.only(right: 10, top: 1),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.card,
                          shape: BoxShape.circle,
                          border: Border.all(color: c.line, width: 1.5),
                        ),
                        child: Text(
                          k,
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: c.ink),
                        ),
                      ),
                      Expanded(
                        child: Text.rich(TextSpan(style: body, children: inlineSpans(v, body))),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      case LTable():
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _LessonTable(table: b),
        );
      case LBox():
        return Padding(
          padding: const EdgeInsets.only(top: 2, bottom: 18),
          child: _LessonBox(box: b, render: (x) => _block(context, x, lh)),
        );
    }
  }
}

class _LessonTable extends StatelessWidget {
  final LTable table;
  const _LessonTable({required this.table});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final cols = table.header.length;
    final head = TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: Colors.white, height: 1.35);
    final cell = TextStyle(fontSize: 14, color: c.ink, height: 1.4);
    Widget cellOf(String s, TextStyle st) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      child: Text.rich(TextSpan(style: st, children: inlineSpans(s, st))),
    );
    // Geniş tablolar (4+ sütun) dar ekranda sıkışmasın: yatay kaydırılır.
    return LayoutBuilder(builder: (context, box) {
      final minW = cols * 130.0;
      final table = _table(c, cols, head, cell, cellOf);
      if (cols < 4 || box.maxWidth >= minW) return table;
      return Scrollbar(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(bottom: 10),
          child: SizedBox(width: minW, child: table),
        ),
      );
    });
  }

  Widget _table(SinavColors c, int cols, TextStyle head, TextStyle cell, Widget Function(String, TextStyle) cellOf) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Table(
          columnWidths: {
            for (var i = 0; i < cols; i++)
              i: FlexColumnWidth(
                cols > 2
                    ? (i == 0
                          ? 1.0
                          : i == cols - 1
                          ? 1.7
                          : 1.25)
                    : (i == 0 ? 1.0 : 1.5),
              ),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.top,
          children: [
            TableRow(
              decoration: BoxDecoration(color: c.dark ? c.hero1 : c.hero2),
              children: [for (final h in table.header) cellOf(h, head)],
            ),
            for (var r = 0; r < table.rows.length; r++)
              TableRow(
                decoration: BoxDecoration(color: r.isOdd ? c.bg : c.card),
                children: [
                  for (var i = 0; i < cols; i++)
                    cellOf(i < table.rows[r].length ? table.rows[r][i] : '', i == 0 ? cell.copyWith(fontWeight: FontWeight.w700) : cell),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _LessonBox extends StatefulWidget {
  final LBox box;
  final Widget Function(LessonBlock) render;
  const _LessonBox({required this.box, required this.render});

  @override
  State<_LessonBox> createState() => _LessonBoxState();
}

class _LessonBoxState extends State<_LessonBox> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final b = widget.box;
    final (Color edge, Color bg, IconData icon, String label) = switch (b.kind) {
      BoxKind.ornek => (c.acc, c.accSoft, Icons.edit_note_rounded, tr('ÇÖZÜMLÜ ÖRNEK')),
      BoxKind.dikkat => (c.warn, c.warn.withValues(alpha: c.dark ? .14 : .10), Icons.warning_amber_rounded, tr('DİKKAT')),
      BoxKind.bilgi => (c.em, c.emSoft, Icons.lightbulb_outline_rounded, tr('BİLGİ')),
      BoxKind.akilda => (c.acc2, c.accSoft, Icons.psychology_alt_outlined, tr('AKILDA KALSIN')),
      BoxKind.dayanak => (c.mute, c.bg, Icons.menu_book_outlined, tr('DAYANAK')),
    };
    final labelColor = switch (b.kind) {
      BoxKind.ornek || BoxKind.akilda => c.accInk,
      BoxKind.dikkat => c.dark ? c.warn : const Color(0xFFB45309),
      BoxKind.bilgi => c.em,
      BoxKind.dayanak => c.sub,
    };
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: c.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: edge.withValues(alpha: .4))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Renkli başlık şeridi + düz zeminde metin: uzun kutular da rahat okunur.
          Container(
            color: bg,
            padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
            child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: labelColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: label,
                        style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: .8, fontSize: 12.5, color: labelColor),
                      ),
                      if (b.title.isNotEmpty)
                        TextSpan(
                          text: '  ${b.title}',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: c.ink),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final x in b.body) widget.render(x),
          if (b.solution.isNotEmpty) ...[
            if (!_open)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.icon(
                    onPressed: () => setState(() => _open = true),
                    icon: const Icon(Icons.visibility_outlined, size: 18),
                    label: Text(tr('Çözümü göster')),
                  ),
                ),
              )
            else ...[
              Divider(color: edge.withValues(alpha: .4), height: 8),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.check_circle_outline_rounded, size: 18, color: c.em),
                  const SizedBox(width: 6),
                  Text(
                    tr('Çözüm'),
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: c.em),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final x in b.solution) widget.render(x),
            ],
          ],
            ]),
          ),
        ],
      ),
    );
  }
}
