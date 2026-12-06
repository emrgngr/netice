import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../bank/bank_store.dart';
import '../../bank/note_outline.dart';
import '../../bank/question_style.dart';
import '../../l10n/l10n.dart';
import '../sheet.dart';
import '../theme.dart';
import '../widgets.dart';
import 'bank_widgets.dart';

/// Yapay zekâyla soru üretirken "Soru tarzı ve konu" kartı: hazır sınav tarzı
/// ya da öğretmenin kendi tarzı, biçimler, düşünme düzeyleri, şekiller,
/// "Hangi konudan sorulsun?" (bölüm seçimi + serbest yazı).
class QuestionStyleCard extends StatefulWidget {
  final BankNote? note;
  final QuestionStyle value;
  final ValueChanged<QuestionStyle> onChanged;

  /// Seçilen tarzın olağan şık sayısı (ör. LGS 4) bildirilir.
  final ValueChanged<int>? onChoices;

  /// Kart çerçevesi olmadan (başka bir kartın içinde).
  final bool bare;
  const QuestionStyleCard({super.key, this.note, required this.value, required this.onChanged, this.onChoices, this.bare = false});

  @override
  State<QuestionStyleCard> createState() => _QuestionStyleCardState();
}

class _QuestionStyleCardState extends State<QuestionStyleCard> {
  late final _focus = TextEditingController(text: widget.value.focus);

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  QuestionStyle get v => widget.value;

  void _set({String? style, MyStyle? my, bool clearMy = false, Set<String>? formats, Set<CognitiveLevel>? cognitive, String? focus, List<String>? sections, bool? figures}) {
    widget.onChanged(QuestionStyle(
      style: style ?? v.style,
      myStyle: clearMy ? null : (my ?? v.myStyle),
      formats: formats ?? v.formats,
      cognitive: cognitive ?? v.cognitive,
      focus: focus ?? v.focus,
      sections: sections ?? v.sections,
      figures: figures ?? v.figures,
    ));
  }

  Future<void> _pick() async {
    final r = await pickQuestionStyle(context, current: v);
    if (r == null || !mounted) return;
    if (r.$2 != null) {
      final my = r.$2!;
      _set(my: my, formats: {...v.formats, ...my.formats}, figures: my.figures || v.figures);
      if (my.choices != null) widget.onChoices?.call(my.choices!);
    } else {
      _set(style: r.$1, clearMy: true);
      final c = examStyleOf(r.$1).choices;
      if (c != null) widget.onChoices?.call(c);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final heads = widget.note == null ? const <String>[] : <String>{for (final h in noteOutline(widget.note!.body)) h.title}.toList();
    final label = const TextStyle(fontWeight: FontWeight.w700);
    final content = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Soru tarzı'), style: label),
          const SizedBox(height: 6),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: IconBadge(v.myStyle != null ? Icons.brush_rounded : Icons.style_rounded, color: NColors.emerald),
            title: Text(v.label, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(
              v.myStyle != null ? tr('Kendi tarzınız') : tr('Sorular yalnız tarzı örnek alır; hiçbir sınavdan soru kopyalanmaz.'),
              style: t.textTheme.bodySmall,
            ),
            trailing: const Icon(Icons.expand_more_rounded),
            onTap: _pick,
          ),
          const SizedBox(height: 6),
          Text(tr('Soru biçimleri (isteğe bağlı)'), style: label),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final f in styleFormats)
              FilterChip(
                label: Text(styleFormatLabel(f)),
                selected: v.formats.contains(f),
                onSelected: (on) => _set(formats: on ? {...v.formats, f} : ({...v.formats}..remove(f))),
              ),
          ]),
          const SizedBox(height: 12),
          Text(tr('Düşünme düzeyi (Bloom, isteğe bağlı)'), style: label),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final c in CognitiveLevel.values.where((c) => c != CognitiveLevel.none))
              FilterChip(
                label: Text(c.label),
                selected: v.cognitive.contains(c),
                onSelected: (on) => _set(cognitive: on ? {...v.cognitive, c} : ({...v.cognitive}..remove(c))),
              ),
          ]),
          const SizedBox(height: 6),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: v.figures,
            onChanged: (x) => _set(figures: x),
            secondary: const Icon(Icons.insert_chart_outlined_rounded),
            title: Text(tr('Şekil, grafik ve tablolu sorular')),
            subtitle: Text(tr('Geometri şekilleri, grafikler, sayı doğruları, şemalar çizilir ve soruya eklenir.')),
          ),
          const Divider(height: 20),
          Text(tr('Hangi konudan sorulsun?'), style: label),
          const SizedBox(height: 4),
          Text(tr('Boş bırakırsanız notun tamamından sorulur.'), style: t.textTheme.bodySmall),
          if (heads.length > 1) ...[
            const SizedBox(height: 8),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final h in heads.take(40))
                FilterChip(
                  label: Text(h, maxLines: 1, overflow: TextOverflow.ellipsis),
                  selected: v.sections.contains(h),
                  onSelected: (on) => _set(sections: on ? [...v.sections, h] : [...v.sections.where((x) => x != h)]),
                ),
            ]),
          ],
          const SizedBox(height: 8),
          TextField(
            controller: _focus,
            minLines: 1,
            maxLines: 3,
            onChanged: (x) => _set(focus: x),
            decoration: InputDecoration(
              hintText: tr('Örn. yalnız osmoz ve difüzyon; hesaplamalı sorular olsun'),
              prefixIcon: const Icon(Icons.center_focus_strong_rounded),
            ),
          ),
        ]);
    if (widget.bare) return content;
    return Card(child: Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 16), child: content));
  }
}

/// Tarz seçme sayfası: Tarzlarım, önerilenler, tüm hazır tarzlar. Dönüş:
/// (hazır tarz anahtarı, kendi tarzım) — ikincisi doluysa o seçilmiştir.
Future<(String, MyStyle?)?> pickQuestionStyle(BuildContext context, {QuestionStyle? current}) {
  return showSheet<(String, MyStyle?)>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => ListenableBuilder(
      listenable: bank,
      builder: (ctx, _) {
        final t = Theme.of(ctx);
        final sug = suggestedStyles(L10n.code);
        Widget head(String s) => Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
              child: Text(s, style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, color: NColors.emerald)),
            );
        Widget tile(ExamStyle s) => ListTile(
              leading: Icon(current?.myStyle == null && current?.style == s.key ? Icons.radio_button_checked : Icons.radio_button_off, color: NColors.emerald),
              title: Text(s.label),
              subtitle: s.choices == null ? null : Text(tr('{0} şık', [s.choices!])),
              onTap: () => Navigator.pop(ctx, (s.key, null)),
            );
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.85),
            child: ListView(shrinkWrap: true, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                child: Text(tr('Hangi tarzda sorular yazılsın?'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              ),
              head(tr('Tarzlarım')),
              for (final m in bank.myStyles)
                ListTile(
                  leading: Icon(current?.myStyle?.id == m.id ? Icons.radio_button_checked : Icons.brush_rounded, color: NColors.emerald),
                  title: Text(m.label),
                  subtitle: Text(m.description.isNotEmpty ? m.description : m.examples, maxLines: 1, overflow: TextOverflow.ellipsis),
                  onTap: () => Navigator.pop(ctx, ('classroom', m)),
                  trailing: IconButton(
                    tooltip: tr('Düzenle'),
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => MyStyleEditor.open(ctx, m),
                  ),
                ),
              ListTile(
                leading: const Icon(Icons.add_circle_outline_rounded, color: NColors.emerald),
                title: Text(tr('Kendi tarzımı tanımla')),
                subtitle: Text(tr('Tarzınızı anlatın ve örnek sorularınızı ekleyin; yapay zekâ aynı tarzda yazar.')),
                onTap: () async {
                  final m = await MyStyleEditor.open(ctx, null);
                  if (m != null && ctx.mounted) Navigator.pop(ctx, ('classroom', m));
                },
              ),
              head(tr('Önerilen')),
              for (final k in ['classroom', ...sug]) tile(examStyleOf(k)),
              for (final r in StyleRegion.values) ...[
                head(r.label),
                for (final s in examStyles.where((s) => s.region == r && s.key != 'classroom')) tile(s),
              ],
              const SizedBox(height: 16),
            ]),
          ),
        );
      },
    ),
  );
}

/// "Tarzlarım" düzenleyici: ad, tarif, örnek sorular, şık sayısı, biçimler, şekiller.
class MyStyleEditor extends StatefulWidget {
  final MyStyle? style;
  const MyStyleEditor({super.key, this.style});

  static Future<MyStyle?> open(BuildContext context, MyStyle? s) =>
      Navigator.of(context).push<MyStyle>(MaterialPageRoute(builder: (_) => MyStyleEditor(style: s), fullscreenDialog: true));

  @override
  State<MyStyleEditor> createState() => _MyStyleEditorState();
}

class _MyStyleEditorState extends State<MyStyleEditor> {
  late final _name = TextEditingController(text: widget.style?.name ?? '');
  late final _desc = TextEditingController(text: widget.style?.description ?? '');
  late final _examples = TextEditingController(text: widget.style?.examples ?? '');
  late int? _choices = widget.style?.choices;
  late final Set<String> _formats = {...?widget.style?.formats};
  late bool _figures = widget.style?.figures ?? false;

  @override
  void dispose() {
    for (final c in [_name, _desc, _examples]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_desc.text.trim().isEmpty && _examples.text.trim().isEmpty) {
      toast(context, tr('Tarzınızı anlatın ya da en az bir örnek soru ekleyin.'));
      return;
    }
    final base = widget.style ?? MyStyle(id: BankStore.newId('st'), created: DateTime.now());
    final m = MyStyle(
      id: base.id,
      name: _name.text.trim(),
      description: _desc.text.trim(),
      examples: _examples.text.trim(),
      choices: _choices,
      formats: [for (final f in styleFormats) if (_formats.contains(f)) f],
      figures: _figures,
      created: base.created,
    );
    bank.upsertStyle(m);
    Navigator.pop(context, m);
  }

  /// Bankadaki sorulardan örnek: seçilenler metin olarak eklenir.
  Future<void> _fromBank() async {
    final qs = [...bank.questions.where((q) => q.text.trim().isNotEmpty)]..sort((a, b) => b.updated.compareTo(a.updated));
    if (qs.isEmpty) return toast(context, tr('Bankada henüz soru yok.'));
    final picked = <String>{};
    final ok = await showSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(tr('Örnek olarak en fazla 6 soru seçin'), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              Flexible(
                child: ListView(shrinkWrap: true, children: [
                  for (final q in qs.take(200))
                    CheckboxListTile(
                      value: picked.contains(q.id),
                      title: Text(q.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text([q.subject, q.topicLabel].where((s) => s.isNotEmpty).join(' · '), maxLines: 1),
                      onChanged: (on) => set(() => on == true && picked.length < 6 ? picked.add(q.id) : picked.remove(q.id)),
                    ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Ekle'))),
              ),
            ]),
          ),
        ),
      ),
    );
    if (ok != true || picked.isEmpty) return;
    final txt = [
      for (final (i, q) in qs.where((q) => picked.contains(q.id)).indexed)
        [
          '${i + 1}) ${q.text}',
          for (final (k, c) in q.choices.indexed) '${String.fromCharCode(65 + k)}) $c',
        ].join('\n'),
    ].join('\n\n');
    setState(() => _examples.text = [_examples.text.trim(), txt].where((s) => s.isNotEmpty).join('\n\n'));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.style == null ? tr('Kendi soru tarzım') : tr('Tarzı düzenle')),
        actions: [
          if (widget.style != null)
            IconButton(
              tooltip: tr('Sil'),
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () {
                bank.removeStyle(widget.style!.id);
                Navigator.pop(context);
              },
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
            label: Text(tr('Tarzı kaydet')),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
            Text(
              tr('Hangi ülkede, hangi sınava hazırlarsanız hazırlayın: tarzınızı kendi sözlerinizle anlatın, birkaç örnek soru ekleyin. Yapay zekâ yeni soruları bu tarzda yazar; örnekleriniz kopyalanmaz.'),
              style: t.textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            TextField(controller: _name, decoration: InputDecoration(labelText: tr('Tarzın adı'), hintText: tr('Örn. 8. sınıf deneme tarzım'))),
            const SizedBox(height: 12),
            TextField(
              controller: _desc,
              minLines: 3,
              maxLines: 8,
              decoration: InputDecoration(
                labelText: tr('Tarzınızı anlatın'),
                hintText: tr('Örn. Kökler 2–3 cümlelik günlük hayat senaryosuyla başlar; şıklar kısa; her testte 2 grafik sorusu; olumsuz kök az.'),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _examples,
              minLines: 5,
              maxLines: 16,
              decoration: InputDecoration(
                labelText: tr('Örnek sorular (yapıştırın)'),
                hintText: tr('Kendi yazdığınız 2–6 soruyu şıklarıyla yapıştırın.'),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(onPressed: _fromBank, icon: const Icon(Icons.library_books_outlined), label: Text(tr('Bankadaki sorularımdan örnek al'))),
            ),
            const SizedBox(height: 10),
            Text(tr('Şık sayısı'), style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, children: [
              ChoiceChip(label: Text(tr('Değiştirme')), selected: _choices == null, onSelected: (_) => setState(() => _choices = null)),
              for (final n in [3, 4, 5]) ChoiceChip(label: Text('$n'), selected: _choices == n, onSelected: (_) => setState(() => _choices = n)),
            ]),
            const SizedBox(height: 12),
            Text(tr('Soru biçimleri'), style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final f in styleFormats)
                FilterChip(
                  label: Text(styleFormatLabel(f)),
                  selected: _formats.contains(f),
                  onSelected: (on) => setState(() => on ? _formats.add(f) : _formats.remove(f)),
                ),
            ]),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _figures,
              onChanged: (x) => setState(() => _figures = x),
              title: Text(tr('Şekil, grafik ve tablolu sorular')),
            ),
          ]),
        ),
      ),
    );
  }
}
