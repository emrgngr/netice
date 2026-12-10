import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../select_delete.dart' show SelectCheck;
import '../theme.dart';
import 'bank_widgets.dart';

/// Kütüphanedeki bir sorunun kartı.
///
/// Tam görünümde soru bir bütün olarak görünür: okuma metni, öncüller,
/// soru kökü, görsel, şıklar ve doğru cevap (yeşil daire, beyaz harf),
/// istenirse çözüm. Kısa görünümde ([compact]) yalnız ilk satırlar ve
/// cevap etiketi görünür; uzun listelerde hızlı gezinmek içindir.
class QuestionCard extends StatefulWidget {
  final BankQuestion q;
  final int used;
  final bool selected;
  final bool selecting;
  final bool compact;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final Widget? trailing;
  const QuestionCard({
    super.key,
    required this.q,
    this.used = 0,
    this.selected = false,
    this.selecting = false,
    this.compact = false,
    required this.onTap,
    this.onLongPress,
    this.trailing,
  });

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  bool _solution = false;
  bool _passage = false;

  BankQuestion get q => widget.q;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final d = NDesign.current;
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.6);
    final passage = widget.compact ? null : bank.passageById(q.passageId);
    final radius = BorderRadius.circular(d.radius.clamp(16, 24));
    final body = <Widget>[
      _header(t, muted),
      const SizedBox(height: 10),
      if (passage != null && !passage.isEmpty) ...[_passageBox(t, dark, passage), const SizedBox(height: 12)],
      if (widget.compact) ...[
        if (q.text.trim().isNotEmpty)
          Text(q.text.trim(), maxLines: 2, overflow: TextOverflow.ellipsis, style: t.textTheme.bodyMedium?.copyWith(height: 1.35, fontWeight: FontWeight.w600))
        else if (q.imageId != null)
          Align(alignment: AlignmentDirectional.centerStart, child: _image(q.imageId, 60)),
      ] else ...[
        if (q.text.trim().isNotEmpty) Text(q.text.trim(), style: t.textTheme.bodyLarge?.copyWith(height: 1.45, fontWeight: FontWeight.w600)),
        if (q.imageId != null) ...[const SizedBox(height: 10), _image(q.imageId, 200)],
        if (q.type == QuestionType.multiple && q.items.any((s) => s.trim().isNotEmpty)) ...[const SizedBox(height: 8), _premises(t)],
        if (q.multiSelect && q.correct.length > 1) ...[const SizedBox(height: 4), _caption(t, tr('(Doğru olan bütün şıkları işaretleyiniz.)'))],
        const SizedBox(height: 12),
        ..._answers(t, dark),
        if (q.hasSolution) _solutionPart(t, dark),
      ],
      const SizedBox(height: 10),
      _footer(),
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: dark ? d.surfaceDark : d.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: widget.selected ? NColors.buttonBg(dark) : (dark ? d.outlineDark : d.outline),
            width: widget.selected ? 2 : 1,
          ),
        ),
        shadowColor: Colors.black26,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 14),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (widget.selecting)
                Padding(padding: const EdgeInsetsDirectional.only(end: 12, top: 2), child: SelectCheck(widget.selected)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  // —————————————————— Üst satır: ders · düzey · konu

  Widget _header(ThemeData t, Color muted) {
    final c = difficultyColor(q.difficulty);
    final label = [q.subject, q.grade, q.topicLabel].where((s) => s.trim().isNotEmpty).toSet().join(' · ');
    return Row(children: [
      Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(color: NColors.on(context, c).withValues(alpha: 0.16), borderRadius: BorderRadius.circular(10)),
        child: Icon(typeIcon(q.type), size: 17, color: NColors.on(context, Color.lerp(c, Colors.black, 0.25)!)),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          label.isEmpty ? tr('Konu yazılmamış') : label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: t.textTheme.labelLarge?.copyWith(color: muted, fontWeight: FontWeight.w700),
        ),
      ),
      if (q.favorite) const Padding(padding: EdgeInsetsDirectional.only(start: 4), child: Icon(Icons.star_rounded, size: 18, color: NColors.amber)),
      if (widget.trailing != null) SizedBox(height: 30, child: Center(child: widget.trailing)),
    ]);
  }

  // —————————————————— Okuma metni

  Widget _passageBox(ThemeData t, bool dark, BankPassage p) {
    final accent = NColors.navy(dark);
    final text = p.text.trim();
    final long = text.length > 280 || '\n'.allMatches(text).length > 4;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: dark ? 0.16 : 0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.menu_book_rounded, size: 16, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              p.title.trim().isEmpty ? tr('Okuma metni') : p.title.trim(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, color: accent),
            ),
          ),
        ]),
        if (text.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(text,
              maxLines: long && !_passage ? 5 : null,
              overflow: long && !_passage ? TextOverflow.fade : null,
              style: t.textTheme.bodyMedium?.copyWith(height: 1.5)),
        ],
        if (p.imageId != null) ...[const SizedBox(height: 8), _image(p.imageId, 150)],
        if (long)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 4)),
              onPressed: () => setState(() => _passage = !_passage),
              child: Text(_passage ? tr('Daha az göster') : tr('Metnin tamamını göster')),
            ),
          ),
      ]),
    );
  }

  // —————————————————— Öncüller (I, II, III)

  Widget _premises(ThemeData t) {
    const roman = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'];
    final items = [for (final s in q.items) if (s.trim().isNotEmpty) s.trim()];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < items.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: 34, child: Text('${i < roman.length ? roman[i] : i + 1}.', style: const TextStyle(fontWeight: FontWeight.w800))),
            Expanded(child: Text(items[i], style: t.textTheme.bodyMedium?.copyWith(height: 1.4))),
          ]),
        ),
    ]);
  }

  // —————————————————— Şıklar ve doğru cevap

  List<Widget> _answers(ThemeData t, bool dark) {
    switch (q.type) {
      case QuestionType.multiple:
        final n = q.choices.isNotEmpty || q.choiceImages.isNotEmpty
            ? [q.choices.length, q.choiceImages.length].reduce((a, b) => a > b ? a : b)
            : 0;
        if (n == 0) {
          // Şıklar görselin içinde: yalnız harfler, doğru olan yeşil.
          return [
            _caption(t, tr('Şıklar görselde')),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (var i = 0; i < q.choiceCount; i++) _Letter(String.fromCharCode(65 + i), correct: q.correct.contains(i)),
            ]),
          ];
        }
        final rows = [
          for (var i = 0; i < n; i++)
            _ChoiceRow(
              letter: String.fromCharCode(65 + i),
              text: i < q.choices.length ? q.choices[i].trim() : '',
              imageId: i < q.choiceImages.length ? q.choiceImages[i] : null,
              correct: q.correct.contains(i),
            ),
        ];
        // Kısa şıklar (sayı, tek sözcük) iki sütunda: kart gereksiz uzamaz.
        final short = q.choiceImages.every((x) => x == null) && q.choices.every((c) => c.trim().length <= 14);
        return [
          if (short)
            LayoutBuilder(builder: (context, c) {
              final w = (c.maxWidth - 8) / 2;
              return Wrap(spacing: 8, children: [for (final r in rows) SizedBox(width: w, child: r)]);
            })
          else
            ...rows,
          if (q.correct.isEmpty) _missing(t),
        ];
      case QuestionType.trueFalse:
        return [
          Row(children: [
            Expanded(child: _ChoiceRow(letter: tr('D'), text: tr('Doğru'), correct: q.correct.contains(0) && !q.correct.contains(1))),
            const SizedBox(width: 8),
            Expanded(child: _ChoiceRow(letter: tr('Y'), text: tr('Yanlış'), correct: q.correct.contains(1))),
          ]),
          if (q.correct.isEmpty) _missing(t),
        ];
      case QuestionType.matching || QuestionType.wordBank:
        final pool = [for (var i = 0; i < q.choices.length; i++) (String.fromCharCode(65 + i), q.choices[i].trim())];
        return [
          if (pool.isNotEmpty) ...[
            _caption(t, q.type == QuestionType.wordBank ? tr('Kelime havuzu') : tr('Seçenekler')),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final (l, s) in pool) _Chip('$l) $s'),
            ]),
            const SizedBox(height: 10),
          ],
          for (var i = 0; i < q.items.length; i++)
            _ItemRow(
              index: '${i + 1}',
              text: q.items[i].trim(),
              answer: i < q.itemKeys.length && q.itemKeys[i] >= 0 ? String.fromCharCode(65 + q.itemKeys[i]) : '?',
              answerText: i < q.itemKeys.length && q.itemKeys[i] >= 0 && q.itemKeys[i] < pool.length ? pool[q.itemKeys[i]].$2 : '',
            ),
        ];
      case QuestionType.trueFalseTable:
        return [
          for (var i = 0; i < q.items.length; i++)
            _ItemRow(
              index: '${i + 1}',
              text: q.items[i].trim(),
              answer: i < q.itemKeys.length && q.itemKeys[i] == 1 ? tr('Y') : tr('D'),
              answerText: i < q.itemKeys.length && q.itemKeys[i] == 1 ? tr('Yanlış') : tr('Doğru'),
            ),
        ];
      case QuestionType.ordering:
        return [
          _caption(t, tr('Doğru sıra')),
          for (var i = 0; i < q.items.length; i++) _ItemRow(index: '${i + 1}', text: q.items[i].trim(), numbered: true),
        ];
      case QuestionType.fill || QuestionType.open:
        return [_answerBox(t, dark)];
    }
  }

  Widget _caption(ThemeData t, String s) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(s, style: t.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800, color: t.colorScheme.onSurface.withValues(alpha: 0.6))),
      );

  Widget _missing(ThemeData t) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(children: [
          Icon(Icons.error_outline_rounded, size: 16, color: NColors.on(context, NColors.coral)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(tr('Doğru cevap seçilmemiş'),
                style: t.textTheme.labelMedium?.copyWith(color: NColors.on(context, NColors.coral), fontWeight: FontWeight.w700)),
          ),
        ]),
      );

  Widget _answerBox(ThemeData t, bool dark) {
    final a = q.answerText.trim();
    final green = NColors.on(context, NColors.deepEmerald);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: a.isEmpty ? t.colorScheme.outlineVariant : green.withValues(alpha: 0.7), width: 1.4),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(a.isEmpty ? Icons.edit_note_rounded : Icons.check_circle_rounded, size: 18, color: a.isEmpty ? t.colorScheme.outline : green),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(q.type == QuestionType.open ? tr('Beklenen cevap') : tr('Cevap'),
                style: t.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800, color: a.isEmpty ? t.colorScheme.outline : green)),
            const SizedBox(height: 2),
            Text(a.isEmpty ? tr('Cevap yazılmamış (öğretmen puanlar)') : a, style: t.textTheme.bodyMedium?.copyWith(height: 1.4)),
          ]),
        ),
      ]),
    );
  }

  // —————————————————— Çözüm

  Widget _solutionPart(ThemeData t, bool dark) {
    final accent = NColors.on(context, const Color(0xFFB7791F));
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            style: TextButton.styleFrom(visualDensity: VisualDensity.compact, foregroundColor: accent, padding: const EdgeInsets.symmetric(horizontal: 6)),
            onPressed: () => setState(() => _solution = !_solution),
            icon: Icon(_solution ? Icons.expand_less_rounded : Icons.lightbulb_outline_rounded, size: 18),
            label: Text(_solution ? tr('Çözümü gizle') : tr('Çözümü göster')),
          ),
        ),
        if (_solution)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: NColors.amber.withValues(alpha: dark ? 0.14 : 0.10), borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (q.solution.trim().isNotEmpty) SolutionSteps(q.solution, accent: accent),
              if (q.solutionImageId != null) ...[const SizedBox(height: 8), _image(q.solutionImageId, 160)],
            ]),
          ),
      ]),
    );
  }

  // —————————————————— Alt etiketler (sade)

  Widget _footer() {
    final answerPill = widget.compact && (q.type.optical || q.answerText.isNotEmpty);
    return Wrap(spacing: 6, runSpacing: 6, children: [
      DifficultyPill(q.difficulty),
      if (q.type != QuestionType.multiple) Pill(q.type.label, color: NColors.gray, icon: typeIcon(q.type)),
      if (answerPill)
        Pill(q.answerLabel.isEmpty || q.answerLabel == '–' ? tr('Cevap yok') : tr('Cevap: {0}', [q.answerLabel]),
            color: q.complete ? NColors.deepEmerald : NColors.coral, icon: q.complete ? Icons.check_rounded : Icons.error_outline_rounded),
      if (!q.complete && !(q.type.optical && widget.compact)) Pill(tr('Eksik'), color: NColors.coral, icon: Icons.error_outline_rounded),
      if (widget.used > 0) Pill(tr('{0} sınavda', [widget.used]), color: NColors.gray, icon: Icons.history_rounded),
      if (widget.compact && q.hasSolution) Pill(tr('Çözümlü'), color: NColors.amber, icon: Icons.lightbulb_outline_rounded),
      for (final tag in q.tags.take(3)) Pill('#$tag', color: NColors.gray),
    ]);
  }

  Widget _image(String? id, double maxHeight) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ColoredBox(
          color: Colors.white,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Align(alignment: AlignmentDirectional.centerStart, child: BankImage(id, height: maxHeight)),
          ),
        ),
      );
}

/// Şık harfi dairesi: doğru şıkta dolu yeşil + beyaz harf, diğerlerinde ince halka.
class _Letter extends StatelessWidget {
  final String letter;
  final bool correct;
  const _Letter(this.letter, {this.correct = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: correct ? NColors.buttonBg(dark) : Colors.transparent,
        border: Border.all(color: correct ? NColors.buttonBg(dark) : t.colorScheme.onSurface.withValues(alpha: 0.28), width: 1.5),
      ),
      child: Text(letter,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: correct ? NColors.onGreen : t.colorScheme.onSurface.withValues(alpha: 0.75),
          )),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  final String letter;
  final String text;
  final String? imageId;
  final bool correct;
  const _ChoiceRow({required this.letter, required this.text, this.imageId, this.correct = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final green = NColors.on(context, NColors.deepEmerald);
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(6, 4, 10, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: correct ? null : t.colorScheme.onSurface.withValues(alpha: dark ? 0.05 : 0.03),
        border: Border.all(color: correct ? green.withValues(alpha: 0.85) : Colors.transparent, width: 1.5),
      ),
      child: Row(children: [
        _Letter(letter, correct: correct),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (text.isNotEmpty)
              Text(text, style: t.textTheme.bodyMedium?.copyWith(height: 1.35, fontWeight: correct ? FontWeight.w700 : FontWeight.w500)),
            if (imageId != null)
              Padding(
                padding: EdgeInsets.only(top: text.isEmpty ? 0 : 4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ColoredBox(color: Colors.white, child: BankImage(imageId, height: 64)),
                ),
              ),
          ]),
        ),
        if (correct) ...[
          const SizedBox(width: 6),
          Icon(Icons.check_circle_rounded, size: 18, color: green),
        ],
      ]),
    );
  }
}

/// Eşleştirme, tablo, havuz ve sıralama maddeleri: numara, metin, cevap.
class _ItemRow extends StatelessWidget {
  final String index;
  final String text;
  final String? answer;
  final String answerText;
  final bool numbered;
  const _ItemRow({required this.index, required this.text, this.answer, this.answerText = '', this.numbered = false});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final green = NColors.on(context, NColors.deepEmerald);
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(10, 7, 8, 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: t.colorScheme.onSurface.withValues(alpha: dark ? 0.05 : 0.03),
      ),
      child: Row(children: [
        numbered
            ? _Letter(index, correct: true)
            : SizedBox(width: 24, child: Text('$index.', style: const TextStyle(fontWeight: FontWeight.w800))),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: t.textTheme.bodyMedium?.copyWith(height: 1.35))),
        if (answer != null) ...[
          const SizedBox(width: 8),
          if (answerText.isNotEmpty)
            Expanded(
              child: Text(answerText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: t.textTheme.labelMedium?.copyWith(color: green, fontWeight: FontWeight.w700)),
            ),
          const SizedBox(width: 6),
          _Letter(answer!, correct: answer != '?'),
        ],
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip(this.text);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: t.colorScheme.onSurface.withValues(alpha: 0.18)),
      ),
      child: Text(text, style: t.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}


/// Çözüm metni: "1) … 2) …" ya da satır satır yazılmışsa numaralı adımlar
/// (adım adım çözüm yolu), değilse düz metin.
class SolutionSteps extends StatelessWidget {
  final String text;
  final Color accent;
  const SolutionSteps(this.text, {super.key, required this.accent});

  /// Çözümü adımlara böler; tek adımsa boş liste.
  static List<String> split(String text) {
    final t = text.trim();
    if (t.isEmpty) return const [];
    final numbered = RegExp(r'(?:^|\s)(?:\d{1,2}[).]|Adım\s*\d+\s*[:.)-])\s+', caseSensitive: false);
    List<String> parts;
    if (numbered.allMatches(t).length >= 2) {
      parts = t.split(numbered);
    } else if (t.contains('\n')) {
      parts = t.split(RegExp(r'\n+'));
    } else {
      return const [];
    }
    parts = [for (final p in parts) if (p.trim().isNotEmpty) p.trim()];
    return parts.length >= 2 ? parts : const [];
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final steps = split(text);
    if (steps.isEmpty) return Text(text.trim(), style: t.textTheme.bodyMedium?.copyWith(height: 1.45));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(tr('Adım adım çözüm'), style: t.textTheme.labelLarge?.copyWith(color: accent, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      for (var i = 0; i < steps.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
              child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(steps[i], style: t.textTheme.bodyMedium?.copyWith(height: 1.45))),
          ]),
        ),
    ]);
  }
}
