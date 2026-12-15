import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../ads/compat.dart' show toast;
import '../core/ai.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/doc_text.dart';
import '../core/library.dart';
import '../core/models.dart';
import '../core/podcast.dart';
import '../core/studio_voice.dart';
import '../core/pro.dart';
import 'note_summary_screen.dart';
import 'podcast_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Kütüphane: ders notları ve onlardan derlenen podcastler. Not eklenir
/// (PDF, Word, metin ya da yapıştırma), tek dokunuşla özetlenip sesli
/// bölüme dönüşür; kulaklıkla, ekran kapalıyken dinlenir.
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final topics = Content.topicsOf(p.activeExam);
    return ListenableBuilder(
      listenable: Library.instance,
      builder: (context, _) {
        final lib = Library.instance;
        return Scaffold(
          appBar: AppBar(title: Text(tr('Kütüphane ve podcast'))),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => addNote(context),
            icon: const Icon(Icons.note_add_outlined),
            label: Text(tr('Not ekle')),
          ),
          body: PageBody(max: 980, children: [
            SCard(
              gradient: heroGradient(c),
              art: 'guide',
              radius: 26,
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: .14), borderRadius: BorderRadius.circular(18)),
                  child: const Icon(Icons.headphones_rounded, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Notların podcast olsun'), style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(
                      tr('Ders notunu ekle; en önemli yerleri özetleyip sesli bölüme çevirelim. Kulaklığını tak, otobüste, yürürken, ekran kapalıyken dinle.'),
                      style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4),
                    ),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            if (!SinavPro.instance.isPro)
              const StudioProPromo()
            else
              FeatureTile(
                icon: Icons.mic_external_on_rounded,
                tint: c.em,
                title: tr('Stüdyo sesleri'),
                text: tr('{0} profesyonel ses arasından anlatanı ve soranı seç, her sesi dinle.', [StudioCatalog.all.length]),
                onTap: () => showStudioVoicePicker(context, null),
              ),
            if (lib.episodes.isNotEmpty) ...[
              SectionTitle(tr('Podcastlerim'), action: '${lib.episodes.length}'),
              for (final e in lib.episodes) ...[_EpisodeCard(e), const SizedBox(height: 8)],
            ],
            SectionTitle(tr('Notlarım'), action: lib.notes.isEmpty ? null : '${lib.notes.length}'),
            if (lib.notes.isEmpty)
              SCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Henüz not yok'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  const SizedBox(height: 4),
                  Text(tr('PDF, Word (.docx) ya da metin dosyası ekleyebilir veya notunu yapıştırabilirsin.'), style: TextStyle(color: c.sub)),
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    FilledButton.icon(onPressed: () => importNotes(context), icon: const Icon(Icons.upload_file_rounded), label: Text(tr('Dosyadan ekle'))),
                    OutlinedButton.icon(onPressed: () => editNote(context), icon: const Icon(Icons.edit_note_rounded), label: Text(tr('Yaz ya da yapıştır'))),
                  ]),
                ]),
              )
            else
              for (final n in lib.notes) ...[_NoteCard(n), const SizedBox(height: 8)],
            if (topics.isNotEmpty) ...[
              SectionTitle(tr('Konu özetlerini dinle'), action: p.exam.name),
              TileGrid(phone: 2, wide: 3, minTile: 140, children: [for (final t in topics) _TopicListenCard(t)]),
            ],
            const SizedBox(height: 72),
          ]),
        );
      },
    );
  }
}

/// "Not ekle": dosyadan ya da elle.
Future<void> addNote(BuildContext context) async {
  final v = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
          leading: const Icon(Icons.upload_file_rounded),
          title: Text(tr('Dosyadan ekle')),
          subtitle: Text(tr('PDF, Word (.docx), metin (.txt, .md); birden çok seçebilirsin')),
          onTap: () => Navigator.pop(ctx, 'dosya'),
        ),
        ListTile(
          leading: const Icon(Icons.edit_note_rounded),
          title: Text(tr('Yaz ya da yapıştır')),
          subtitle: Text(tr('Ders notunu, özetini ya da kitaptan bir bölümü')),
          onTap: () => Navigator.pop(ctx, 'yaz'),
        ),
        const SizedBox(height: 8),
      ]),
    ),
  );
  if (!context.mounted) return;
  if (v == 'dosya') {
    await importNotes(context);
  } else if (v == 'yaz') {
    await editNote(context);
  }
}

Future<void> importNotes(BuildContext context) async {
  try {
    final files = await FilePicker.pickFiles(
      dialogTitle: tr('Ders notu seç (birden çok seçebilirsin)'),
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'docx', 'txt', 'md'],
    );
    if (files.isEmpty || !context.mounted) return;
    var added = 0, empty = 0;
    for (final f in files) {
      final bytes = await f.readAsBytes();
      final text = (await compute((List<Object> a) => documentText(a[0] as Uint8List, a[1] as String), <Object>[bytes, f.name]))
          .replaceAll(RegExp(r'\n{3,}'), '\n\n')
          .trim();
      if (text.split(RegExp(r'\s+')).length < 20) {
        empty++;
        continue;
      }
      Library.instance.addNote(f.name.replaceAll(RegExp(r'\.[^.]+$'), '').replaceAll('_', ' '), text, file: f.name);
      added++;
    }
    if (!context.mounted) return;
    if (empty > 0) {
      toast(context, added == 0
          ? tr('Dosyadan yazı okunamadı. Taranmış (fotoğraf) PDF olabilir; notu yapıştırarak ekleyebilirsin.')
          : tr('{0} not eklendi; {1} dosyadan yazı okunamadı.', [added, empty]));
    } else {
      toast(context, added == 1 ? tr('Not eklendi. Şimdi "Podcast yap"a dokun.') : tr('{0} not eklendi.', [added]));
    }
  } catch (e) {
    if (context.mounted) toast(context, tr('Dosya açılamadı: {0}', [e]));
  }
}

/// Not yazma / düzenleme ekranı.
Future<void> editNote(BuildContext context, [LibraryNote? note]) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => _NoteEditor(note: note)));

class _NoteEditor extends StatefulWidget {
  final LibraryNote? note;
  const _NoteEditor({this.note});

  @override
  State<_NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<_NoteEditor> {
  late final title = TextEditingController(text: widget.note?.title ?? '');
  late final body = TextEditingController(text: widget.note?.body ?? '');

  @override
  void dispose() {
    title.dispose();
    body.dispose();
    super.dispose();
  }

  void _save() {
    if (body.text.trim().split(RegExp(r'\s+')).length < 20) {
      toast(context, tr('Podcast için biraz daha uzun bir not gerekli (en az 20 kelime).'));
      return;
    }
    final n = widget.note;
    if (n == null) {
      Library.instance.addNote(title.text, body.text);
    } else {
      Library.instance.updateNote(n.copyWith(title: title.text.trim().isEmpty ? n.title : title.text.trim(), body: body.text.trim()));
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? tr('Yeni not') : tr('Notu düzenle')),
        actions: [TextButton(onPressed: _save, child: Text(tr('Kaydet'))), const SizedBox(width: 8)],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextField(
                controller: title,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: tr('Başlık'), filled: true, fillColor: c.card, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: TextField(
                  controller: body,
                  expands: true,
                  maxLines: null,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    hintText: tr('Notunu buraya yaz ya da yapıştır.\n\nİpucu: Kısa satırlar başlık sayılır; podcast bu başlıklara göre bölümlere ayrılır.'),
                    filled: true,
                    fillColor: c.card,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Podcast hazırlama: uzunluk seçilir, bölüm derlenir ve oynatıcı açılır.
Future<void> makePodcast(BuildContext context, {LibraryNote? note, Topic? topic}) async {
  var length = PodcastLength.medium;
  var quiz = true;
  var ai = Library.instance.podcastAi;
  final ok = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) {
        final c = ctx.c;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(tr('Podcast hazırla'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 4),
              Text(note?.title ?? topic?.title ?? '', style: TextStyle(color: c.sub)),
              const SizedBox(height: 16),
              Text(tr('Ne kadar sürsün?'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
              const SizedBox(height: 8),
              SegmentedButton<PodcastLength>(
                segments: [
                  for (final l in PodcastLength.values) ButtonSegment(value: l, label: Text('${tr(l.label)}\n~${tr('{0} dk', [l.minutes])}', textAlign: TextAlign.center)),
                ],
                selected: {length},
                showSelectedIcon: false,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.btn : c.card),
                  foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.ink),
                  padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 10)),
                ),
                onSelectionChanged: (s) => set(() => length = s.first),
              ),
              if (topic != null && validQuestions(topic.questions).isNotEmpty)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: quiz,
                  activeThumbColor: c.btn,
                  title: Text(tr('Sonunda "Kendini dene" soruları')),
                  subtitle: Text(tr('Soru okunur, düşünmen için 5 saniye beklenir, sonra cevap gelir.')),
                  onChanged: (v) => set(() => quiz = v),
                ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: ai,
                activeThumbColor: c.btn,
                title: Text(tr('Yapay zekâ ile özetle (önerilen)')),
                subtitle: Text(tr('Metin gerçekten özetlenir; bir öğretmen ve bir öğrenci sohbet eder gibi anlatır, örnek ve sınav tuzaklarını söyler. İnternet gerekir, aylık yapay zekâ hakkından 2–3 birim düşer.')),
                onChanged: (v) => set(() => ai = v),
              ),
              if (!ai)
                Text(
                  tr('İnternetsiz hızlı özet: notun en önemli cümleleri (tanımlar, tarihler, sayılar, "önemli" vurguları) seçilip olduğu gibi okunur.'),
                  style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4),
                ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => Navigator.pop(ctx, true),
                icon: const Icon(Icons.headphones_rounded),
                label: Text(tr('Podcasti hazırla ve dinle')),
              ),
            ]),
          ),
        );
      },
    ),
  );
  if (ok != true || !context.mounted) return;
  Library.instance.setPodcastAi(ai);
  PodcastEpisode? e;
  if (ai) {
    e = await _aiPodcast(context, note: note, topic: topic, length: length, quiz: quiz);
    if (!context.mounted) return;
  }
  if (e != null) {
    // Yapay zekâ metni hazır.
  } else if (topic != null) {
    e = PodcastBuilder.fromTopic(topic, length: length, withQuiz: quiz);
  } else {
    e = PodcastBuilder.fromText(
      id: 'not:${note!.id}:${length.key}',
      title: note.title,
      text: note.body,
      source: 'not:${note.id}',
      length: length,
    );
  }
  if (e.chapters.length <= 2) {
    toast(context, tr('Bu nottan podcast çıkarılamadı. Not çok kısa olabilir.'));
    return;
  }
  Library.instance.saveEpisode(e);
  await openPodcast(context, e, restart: true);
}

/// Yapay zekâyla podcast metni ister; olmazsa nedenini söyler ve null döner
/// (çağıran internetsiz özete geçer).
Future<PodcastEpisode?> _aiPodcast(BuildContext context, {LibraryNote? note, Topic? topic, required PodcastLength length, required bool quiz}) async {
  final p = ProgressScope.read(context);
  final title = topic?.title ?? note!.title;
  final text = topic != null
      ? [
          for (final s in topic.summary) '${s.heading}\n${s.body}',
          if (topic.mustKnow.isNotEmpty) 'Sınavda çıkar:\n${topic.mustKnow.join('\n')}',
          if (topic.haps.isNotEmpty) 'Hap bilgiler:\n${[for (final h in topic.haps) '${h.front}: ${h.back}'].join('\n')}',
        ].join('\n\n')
      : note!.body;
  final quizCount = !quiz ? 0 : switch (length) { PodcastLength.short => 1, PodcastLength.medium => 2, PodcastLength.long => 4 };
  var cancelled = false;
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: Row(children: [
          const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3)),
          const SizedBox(width: 18),
          Expanded(child: Text(tr('Podcast yazılıyor… Metin özetleniyor ve sohbete çevriliyor. Bu 20–60 saniye sürebilir.'))),
        ]),
        actions: [
          TextButton(
            onPressed: () {
              cancelled = true;
              Navigator.pop(ctx);
            },
            child: Text(tr('Vazgeç')),
          ),
        ],
      ),
    ),
  );
  try {
    final a = await SinavAi.podcast(p, title: title, text: text, minutes: length.minutes, quiz: quizCount, shared: topic != null);
    if (cancelled || !context.mounted) return null;
    Navigator.of(context, rootNavigator: true).pop();
    final e = PodcastBuilder.fromAi(
      id: '${topic != null ? 'konu:${topic.id}' : 'not:${note!.id}'}:${length.key}:yz',
      title: title,
      data: a.data,
      source: topic != null ? 'konu:${topic.id}' : 'not:${note!.id}',
      length: length,
    );
    if (e.chapters.length <= 2) throw const AiError('incomplete');
    return e;
  } on AiError catch (err) {
    if (cancelled || !context.mounted) return null;
    Navigator.of(context, rootNavigator: true).pop();
    toast(context, '${err.message} ${tr('İnternetsiz hızlı özet hazırlandı.')}');
    return null;
  }
}

Future<void> openPodcast(BuildContext context, PodcastEpisode e, {bool restart = false}) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => PodcastScreen(episode: e, restart: restart)));

class _EpisodeCard extends StatelessWidget {
  final PodcastEpisode e;
  const _EpisodeCard(this.e);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pos = Library.instance.positions[e.id];
    final done = pos == null ? 0.0 : (e.elapsed(pos[0], pos[1]).inSeconds / e.estimate.inSeconds.clamp(1, 1 << 30)).clamp(0.0, 1.0);
    return SCard(
      onTap: () => openPodcast(context, e),
      child: Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
          child: Icon(Icons.play_arrow_rounded, color: c.accInk, size: 30),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 3),
            Text(
              tr('{0} · {1} · {2} bölüm{3}', [tr(e.length.label), fmtDuration(e.estimate.inSeconds), e.chapters.length - 2, done > 0 ? tr(' · %{0} dinlendi', [(done * 100).round()]) : '']),
              style: TextStyle(color: c.sub, fontSize: 12.5),
            ),
            if (done > 0) ...[const SizedBox(height: 6), Bar(value: done)],
          ]),
        ),
        PopupMenuButton<String>(
          icon: Icon(Icons.more_vert_rounded, color: c.mute),
          onSelected: (v) {
            if (v == 'bas') openPodcast(context, e, restart: true);
            if (v == 'sil') Library.instance.removeEpisode(e.id);
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'bas', child: Text(tr('Baştan dinle'))),
            PopupMenuItem(value: 'sil', child: Text(tr('Sil'))),
          ],
        ),
      ]),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final LibraryNote n;
  const _NoteCard(this.n);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(n.file.toLowerCase().endsWith('.pdf') ? Icons.picture_as_pdf_outlined : Icons.description_outlined, color: c.accInk),
          const SizedBox(width: 10),
          Expanded(child: Text(n.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert_rounded, color: c.mute),
            onSelected: (v) async {
              if (v == 'duzenle') await editNote(context, n);
              if (v == 'sil' && context.mounted) {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(tr('Not silinsin mi?')),
                    content: Text(tr('"{0}" kütüphaneden silinecek. Ondan yapılan podcastler kalır.', [n.title])),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sil'))),
                    ],
                  ),
                );
                if (ok == true) Library.instance.removeNote(n.id);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'duzenle', child: Text(tr('Düzenle'))),
              PopupMenuItem(value: 'sil', child: Text(tr('Sil'))),
            ],
          ),
        ]),
        Text(
          n.body.replaceAll(RegExp(r'\s+'), ' '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: c.sub, fontSize: 13, height: 1.35),
        ),
        const SizedBox(height: 10),
        Text(tr('{0} kelime{1}', [n.words, n.file.isEmpty ? '' : ' · ${n.file}']),
            maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.mute, fontSize: 12)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => makeNoteSummary(context, n),
              icon: const Icon(Icons.auto_awesome_rounded, size: 18),
              label: Text(Library.instance.summaries.containsKey(n.id) ? tr('Özeti aç') : tr('Özet çıkar'), maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FilledButton.icon(
              onPressed: () => makePodcast(context, note: n),
              icon: const Icon(Icons.headphones_rounded, size: 18),
              label: Text(tr('Podcast yap'), maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ),
        ]),
      ]),
    );
  }
}

class _TopicListenCard extends StatelessWidget {
  final Topic t;
  const _TopicListenCard(this.t);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return FeatureTile(
      icon: Icons.graphic_eq_rounded,
      tint: c.em,
      title: t.title,
      text: tr('{0} başlık', [t.summary.length]),
      onTap: () => makePodcast(context, topic: t),
    );
  }
}
