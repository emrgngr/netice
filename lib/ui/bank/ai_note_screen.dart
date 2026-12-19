import 'package:material_ui/material_ui.dart';

import '../../bank/ai_note.dart';
import '../../bank/ai_questions.dart';
import '../../bank/bank_models.dart';
import '../../core/pro.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../pro_screen.dart';
import '../sheet.dart';
import '../theme.dart';
import '../widgets.dart';
import 'bank_widgets.dart';
import 'note_refs_editor.dart';
import 'note_screens.dart';

/// Müfredat / sınav önerileri (öğretmen serbest de yazabilir).
List<String> curriculumOptions() => [
      if (L10n.code == 'tr') ...[
        tr('MEB öğretim programı (Türkiye Yüzyılı Maarif Modeli)'),
        'LGS',
        'YKS (TYT / AYT)',
        'KPSS',
        'ALES',
        'YDS / YÖKDİL',
        tr('Polis Akademisi sınavları'),
        tr('MSÜ (Askerî okullar)'),
      ],
      if (L10n.code == 'az') 'DİM',
      'Cambridge IGCSE',
      'Cambridge A-Level',
      'IB (MYP / DP)',
      'AP (Advanced Placement)',
      'Common Core (US)',
      'Next Generation Science Standards (NGSS)',
      'GCSE (UK)',
      'National Curriculum (England)',
      'Abitur (DE)',
      'Baccalauréat (FR)',
      'ENEM / BNCC (BR)',
      'CBSE / NCERT (IN)',
      'Kurikulum Merdeka (ID)',
      '高考 Gaokao (CN)',
      '수능 CSAT (KR)',
      '学習指導要領 (JP)',
      'ФГОС / ЕГЭ (RU)',
      tr('Üniversite dersi'),
      tr('Meslekî eğitim'),
    ];

/// "Yapay zekâyla not hazırla": konu yazılır, kaynaklar internetten bulunur,
/// not [1], [2] atıflı ve kaynakçalı yazılır, öğretmenin adıyla kaydedilir.
class AiNoteScreen extends StatefulWidget {
  final String topic;
  final String subject;
  final String grade;

  /// Sihirbazdan açıldıysa yazılan notun kimliği döndürülür, not ekranı açılmaz.
  final bool returnNote;
  const AiNoteScreen({super.key, this.topic = '', this.subject = '', this.grade = '', this.returnNote = false});

  static Future<String?> open(BuildContext context, {String topic = '', String subject = '', String grade = '', bool returnNote = false}) async {
    await AiUsage.instance.load();
    if (!context.mounted) return null;
    return Navigator.of(context).push<String>(
        MaterialPageRoute(builder: (_) => AiNoteScreen(topic: topic, subject: subject, grade: grade, returnNote: returnNote)));
  }

  @override
  State<AiNoteScreen> createState() => _AiNoteScreenState();
}

class _AiNoteScreenState extends State<AiNoteScreen> {
  late final _topic = TextEditingController(text: widget.topic);
  late final _subject = TextEditingController(text: widget.subject.isNotEmpty ? widget.subject : bank.lastSubject);
  late final _grade = TextEditingController(text: widget.grade.isNotEmpty ? widget.grade : bank.lastGrade);
  final _curriculum = TextEditingController();
  final _outcomes = TextEditingController();
  final _instructions = TextEditingController();
  final _styleDesc = TextEditingController();
  final _styleExample = TextEditingController();
  late final _author = TextEditingController(text: defaultAuthor(context));
  AiNoteKind _kind = AiNoteKind.lecture;
  AiNoteLength _length = AiNoteLength.medium;
  Set<String> _extras = {'examples', 'glossary', 'summary'};
  bool _web = true;
  bool _kids = false;
  final List<AiNoteMaterial> _materials = [];
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_topic, _subject, _grade, _curriculum, _outcomes, _instructions, _styleDesc, _styleExample, _author]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<bool> _consent() async {
    final r = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.cloud_upload_outlined),
        title: Text(tr('Konu internet üzerinden gönderilecek')),
        content: Text(tr('Not yazmak için konunuz, seçtiğiniz kaynak metinler ve ayarlar Netice\'nin sunucusu üzerinden yapay zekâ hizmetine (Anthropic Claude) gönderilir. Netice bunları saklamaz; Anthropic de yapay zekâ eğitiminde kullanmaz.\n\nÖğrenci adı ya da numarası gibi kişisel bilgi göndermeyin.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Anladım, devam et'))),
        ],
      ),
    );
    return r ?? false;
  }

  Future<void> _addFromLibrary() async {
    final notes = [...bank.notes.where((n) => n.body.trim().length > 40)]..sort((a, b) => b.updated.compareTo(a.updated));
    if (notes.isEmpty) return toast(context, tr('Kütüphanede metinli not yok.'));
    final picked = await showSheet<BankNote>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
          child: ListView(shrinkWrap: true, children: [
            for (final n in notes)
              ListTile(
                leading: IconBadge(noteIcon(n.kind), color: noteColor(n.kind)),
                title: Text(n.displayTitle),
                subtitle: Text([n.subject, n.topicLabel].where((s) => s.isNotEmpty).toSet().join(' · '), maxLines: 1),
                onTap: () => Navigator.pop(ctx, n),
              ),
          ]),
        ),
      ),
    );
    if (picked == null) return;
    setState(() => _materials.add(AiNoteMaterial(picked.displayTitle, picked.body)));
  }

  Future<void> _pasteText() async {
    final title = TextEditingController();
    final text = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Kaynak metin ekle')),
        content: SizedBox(
          width: 520,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: title, decoration: InputDecoration(labelText: tr('Kaynağın adı'), hintText: tr('Örn. Ders kitabı, 3. ünite'), hintMaxLines: 8)),
            const SizedBox(height: 8),
            TextField(controller: text, minLines: 6, maxLines: 12, decoration: InputDecoration(labelText: tr('Metni yapıştırın'), alignLabelWithHint: true)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Ekle'))),
        ],
      ),
    );
    if (ok == true && text.text.trim().length > 40) {
      setState(() => _materials.add(AiNoteMaterial(title.text.trim().isEmpty ? tr('Kendi kaynağım') : title.text.trim(), text.text.trim())));
    }
    title.dispose();
    text.dispose();
  }

  Future<void> _write() async {
    if (_busy) return;
    if (_topic.text.trim().length < 3) return toast(context, tr('Notun konusunu yazın.'));
    final store = StoreScope.of(context);
    final tier = AiUsage.tierOf(store);
    final usage = AiUsage.instance;
    if (usage.remaining(tier) < _length.cost) {
      toast(context, quotaMessage(tier));
      await Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const ProScreen(feature: ProFeature.aiQuestions), fullscreenDialog: true));
      return;
    }
    if (!usage.consent) {
      if (!await _consent()) return;
      usage.giveConsent();
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await writeAiNote(
        AiNoteOptions(
          topic: _topic.text,
          subject: _subject.text,
          grade: _grade.text,
          curriculum: _curriculum.text,
          outcomes: _outcomes.text,
          kind: _kind,
          length: _length,
          extras: _extras,
          web: _web,
          kids: _kids,
          instructions: _instructions.text,
          styleDescription: _styleDesc.text,
          styleExample: _styleExample.text,
          materials: _materials,
        ),
        author: _author.text,
        usage: usage,
        tier: tier,
      );
      if (!mounted) return;
      final note = r.note.copyWith(folderId: bank.folderById(bank.openNoteFolder) != null ? bank.openNoteFolder : null);
      bank.upsertNote(note);
      final msg = r.note.refs.isNotEmpty
          ? tr('Not {0} kaynakla yazıldı ve kütüphaneye eklendi.', [r.note.refs.length])
          : (_web ? tr('Not yazıldı. İnternette uygun kaynak bulunamadı; kaynakçayı kendiniz ekleyebilirsiniz.') : tr('Not yazıldı ve kütüphaneye eklendi.'));
      toast(context, msg);
      if (widget.returnNote) {
        Navigator.pop(context, note.id);
      } else {
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => NoteViewScreen(noteId: note.id)));
      }
    } on AiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final label = const TextStyle(fontWeight: FontWeight.w700);
    final tier = AiUsage.tierOf(StoreScope.of(context));
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Yapay zekâyla not hazırla'), maxLines: 2)),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _busy ? null : _write,
              icon: _busy
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))
                  : const Icon(Icons.auto_awesome_rounded),
              label: Text(_busy ? tr('Kaynaklar aranıyor ve not yazılıyor…') : tr('Notu yaz')),
            ),
            const SizedBox(height: 6),
            Text(
              tr('İnternet gerekir · {0} hak düşer · kalan: {1}', [_length.cost, AiUsage.instance.remaining(tier)]),
              style: TextStyle(fontSize: 12, color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ]),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(padding: const EdgeInsets.fromLTRB(14, 4, 14, 32), children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(tr('Hangi konuda not yazılsın?'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _topic,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(labelText: tr('Konu'), hintText: tr('Örn. Fotosentez ve ışığın etkisi'), hintMaxLines: 8, prefixIcon: const Icon(Icons.topic_outlined)),
                  ),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: SuggestField(controller: _subject, label: tr('Ders'), icon: Icons.menu_book_outlined, options: () => bank.subjects)),
                    const SizedBox(width: 10),
                    Expanded(child: SuggestField(controller: _grade, label: tr('Sınıf / düzey'), icon: Icons.stairs_outlined, options: () => bank.grades)),
                  ]),
                  const SizedBox(height: 10),
                  SuggestField(controller: _curriculum, label: tr('Müfredat ya da sınav (isteğe bağlı)'), icon: Icons.account_balance_outlined, options: curriculumOptions),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _outcomes,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(labelText: tr('Kazanımlar (isteğe bağlı)'), hintText: tr('Her satıra bir kazanım'), hintMaxLines: 8, prefixIcon: const Icon(Icons.flag_outlined)),
                  ),
                ]),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Not türü'), style: label),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final k in AiNoteKind.values) ChoiceChip(label: Text(k.label), selected: _kind == k, onSelected: (_) => setState(() => _kind = k)),
                  ]),
                  const SizedBox(height: 12),
                  Text(tr('Uzunluk'), style: label),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final l in AiNoteLength.values) ChoiceChip(label: Text(l.label), selected: _length == l, onSelected: (_) => setState(() => _length = l)),
                  ]),
                  const SizedBox(height: 12),
                  Text(tr('Notta olsun'), style: label),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final e in aiNoteExtras)
                      FilterChip(
                        label: Text(aiNoteExtraLabel(e)),
                        selected: _extras.contains(e),
                        onSelected: (on) => setState(() => _extras = on ? {..._extras, e} : ({..._extras}..remove(e))),
                      ),
                  ]),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _kids,
                    onChanged: (v) => setState(() => _kids = v),
                    title: Text(tr('Çocuklar için (ilkokul)')),
                  ),
                ]),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Kaynaklar'), style: label),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _web,
                    onChanged: (v) => setState(() => _web = v),
                    secondary: const Icon(Icons.travel_explore_rounded),
                    title: Text(tr('İnternette güvenilir kaynak ara')),
                    subtitle: Text(tr('Bakanlık, üniversite, ansiklopedi gibi kaynaklar bulunur; metinde [1], [2] diye atıf yapılır, sonda kaynakça olur. Uydurma kaynak yazılmaz.')),
                  ),
                  Text(tr('Kendi kaynaklarınız (isteğe bağlı)'), style: t.textTheme.bodySmall),
                  const SizedBox(height: 6),
                  for (final (i, m) in _materials.indexed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.description_outlined),
                      title: Text(m.title),
                      subtitle: Text(tr('{0} karakter', [m.text.length])),
                      trailing: IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => setState(() => _materials.removeAt(i))),
                    ),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    OutlinedButton.icon(onPressed: _addFromLibrary, icon: const Icon(Icons.library_books_outlined), label: Text(tr('Kütüphanemden'))),
                    OutlinedButton.icon(onPressed: _pasteText, icon: const Icon(Icons.content_paste_rounded), label: Text(tr('Metin yapıştır'))),
                  ]),
                ]),
              ),
            ),
            Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                leading: const Icon(Icons.brush_rounded),
                title: Text(tr('Kendi not tarzım ve isteklerim'), style: label),
                subtitle: Text(tr('İsteğe bağlı'), style: t.textTheme.bodySmall),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  TextField(
                    controller: _styleDesc,
                    minLines: 2,
                    maxLines: 6,
                    decoration: InputDecoration(labelText: tr('Notlarım nasıl olur?'), hintText: tr('Örn. Kısa paragraflar, her bölüm sonunda "Unutma!" kutusu, sade dil'), hintMaxLines: 8, alignLabelWithHint: true),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _styleExample,
                    minLines: 3,
                    maxLines: 10,
                    decoration: InputDecoration(labelText: tr('Örnek notumdan bir parça (yapıştırın)'), alignLabelWithHint: true),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _instructions,
                    minLines: 1,
                    maxLines: 5,
                    decoration: InputDecoration(labelText: tr('Ek isteğiniz'), hintText: tr('Örn. Türkiye\'den örnekler ver; deney adımlarını tablo yap'), hintMaxLines: 8, alignLabelWithHint: true),
                  ),
                ],
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: TextField(
                  controller: _author,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: tr('Hazırlayan'),
                    helperMaxLines: 3,
                    helperText: tr('Not sizin adınızla kaydedilir; PDF\'te kapakta ve "© yıl Ad Soyad" satırında yazar.'),
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                ),
              ),
            ),
            if (_busy)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  tr('Yapay zekâ kaynakları arıyor, okuyor ve notu yazıyor. Uzun notlarda birkaç dakika sürebilir; ekrandan çıkmayın.'),
                  textAlign: TextAlign.center,
                ),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_error!, style: const TextStyle(color: NColors.coral, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
              ),
            const SizedBox(height: 8),
            Text(
              tr('Yapay zekâ yanılabilir. Notu ve kaynakları kontrol edin; dilediğiniz gibi düzenleyin.'),
              style: t.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ]),
        ),
      ),
    );
  }
}
