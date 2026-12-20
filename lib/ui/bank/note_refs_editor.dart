import 'package:material_ui/material_ui.dart';
import '../widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../bank/bank_models.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../theme.dart';

/// Varsayılan "Hazırlayan": okul bilgilerindeki öğretmen adı, yoksa Google adı.
String defaultAuthor(BuildContext context) {
  final s = StoreScope.of(context);
  final t = s.school.teacher.trim();
  return t.isNotEmpty ? t : (s.googleName ?? '').trim();
}

/// Kaynakça düzenleyici: atıf biçimi + kaynak listesi (ekle, düzenle, sil, sırala).
class RefsEditor extends StatelessWidget {
  final List<NoteRef> refs;
  final CitationStyle style;
  final void Function(List<NoteRef> refs, CitationStyle style) onChanged;
  const RefsEditor({super.key, required this.refs, required this.style, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final lines = bibliography(refs, style);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DropdownButtonFormField<CitationStyle>(
        initialValue: style,
        isExpanded: true,
        decoration: InputDecoration(labelText: tr('Atıf biçimi'), prefixIcon: const Icon(Icons.format_quote_rounded)),
        items: [
          for (final s in CitationStyle.values)
            DropdownMenuItem(value: s, child: FitText('${s.label} · ${s.hint}', maxLines: 1)),
        ],
        onChanged: (s) => s == null ? null : onChanged(refs, s),
      ),
      const SizedBox(height: 8),
      Text(tr('Metinde [1], [2] diye atıf yapın; numara bu listedeki sıradır.'), style: t.textTheme.bodySmall),
      const SizedBox(height: 6),
      for (final (i, r) in refs.indexed)
        Card(
          margin: const EdgeInsets.only(bottom: 6),
          child: ListTile(
            dense: true,
            title: Text(i < lines.length ? lines[i] : r.title, style: const TextStyle(fontSize: 13)),
            subtitle: Text(r.kind.label, style: const TextStyle(fontSize: 11.5)),
            onTap: () async {
              final e = await editRefDialog(context, r);
              if (e != null) onChanged([...refs]..[i] = e, style);
            },
            trailing: PopupMenuButton<String>(
              onSelected: (v) {
                final l = [...refs];
                if (v == 'del') l.removeAt(i);
                if (v == 'up' && i > 0) l.insert(i - 1, l.removeAt(i));
                if (v == 'down' && i < l.length - 1) l.insert(i + 1, l.removeAt(i));
                if (v == 'open' && r.url.isNotEmpty) launchUrl(Uri.parse(r.url), mode: LaunchMode.externalApplication);
                onChanged(l, style);
              },
              itemBuilder: (_) => [
                if (r.url.isNotEmpty) PopupMenuItem(value: 'open', child: Text(tr('Adresi aç'))),
                if (i > 0) PopupMenuItem(value: 'up', child: Text(tr('Yukarı taşı'))),
                if (i < refs.length - 1) PopupMenuItem(value: 'down', child: Text(tr('Aşağı taşı'))),
                PopupMenuItem(value: 'del', child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral))),
              ],
            ),
          ),
        ),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          onPressed: () async {
            final e = await editRefDialog(context, NoteRef(accessed: DateTime.now()));
            if (e != null && !e.isEmpty) onChanged([...refs, e], style);
          },
          icon: const Icon(Icons.add_rounded),
          label: Text(tr('Kaynak ekle')),
        ),
      ),
    ]);
  }
}

/// Bir kaynağı düzenleme penceresi.
Future<NoteRef?> editRefDialog(BuildContext context, NoteRef r) {
  final authors = TextEditingController(text: r.authors);
  final title = TextEditingController(text: r.title);
  final pub = TextEditingController(text: r.publisher);
  final year = TextEditingController(text: r.year);
  final url = TextEditingController(text: r.url);
  var kind = r.kind;
  return showDialog<NoteRef>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) => AlertDialog(
        title: Text(tr('Kaynak')),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              DropdownButtonFormField<RefKind>(
                initialValue: kind,
                decoration: InputDecoration(labelText: tr('Kaynak türü')),
                items: [for (final k in RefKind.values) DropdownMenuItem(value: k, child: Text(k.label))],
                onChanged: (k) => set(() => kind = k ?? kind),
              ),
              TextField(controller: authors, decoration: InputDecoration(labelText: tr('Yazar(lar) ya da kurum'), hintText: tr('Soyadı, A.; Soyadı, B.'), hintMaxLines: 8)),
              TextField(controller: title, decoration: InputDecoration(labelText: tr('Başlık'))),
              TextField(controller: pub, decoration: InputDecoration(labelText: tr('Site, yayınevi ya da dergi'))),
              TextField(controller: year, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: tr('Yıl'))),
              TextField(controller: url, keyboardType: TextInputType.url, decoration: InputDecoration(labelText: tr('İnternet adresi (isteğe bağlı)'))),
            ]),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(
            onPressed: () => Navigator.pop(
              ctx,
              r.copyWith(
                authors: authors.text.trim(),
                title: title.text.trim(),
                publisher: pub.text.trim(),
                year: year.text.trim(),
                url: url.text.trim(),
                kind: kind,
                accessed: url.text.trim().isNotEmpty ? (r.accessed ?? DateTime.now()) : null,
              ),
            ),
            child: Text(tr('Kaydet')),
          ),
        ],
      ),
    ),
  );
}

/// Not görünümünde hazırlayan ve kaynakça.
class NoteAuthorAndRefs extends StatelessWidget {
  final BankNote note;
  const NoteAuthorAndRefs({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final lines = bibliography(note.refs, note.citation);
    if (lines.isEmpty && note.author.trim().isEmpty) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (lines.isNotEmpty) ...[
        const SizedBox(height: 18),
        Text('${tr('Kaynakça')} (${note.citation.label})', style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        for (final (i, l) in lines.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: InkWell(
              onTap: note.refs[i].url.isEmpty ? null : () => launchUrl(Uri.parse(note.refs[i].url), mode: LaunchMode.externalApplication),
              child: Text(l, style: TextStyle(fontSize: 13, color: note.refs[i].url.isEmpty ? null : t.colorScheme.primary)),
            ),
          ),
      ],
      if (note.author.trim().isNotEmpty) ...[
        const SizedBox(height: 10),
        Text(copyrightLine(note.author), style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6), fontWeight: FontWeight.w600)),
      ],
    ]);
  }
}
