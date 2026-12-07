import 'package:material_ui/material_ui.dart';

import '../race_screen.dart';
import '../../bank/bank_models.dart';
import '../../bank/bank_store.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../select_delete.dart';
import '../theme.dart';
import '../service_cards.dart' show ChunkedList;
import '../widgets.dart';
import 'ai_questions_screen.dart';
import 'ai_note_screen.dart';
import 'topic_to_exam_screen.dart';
import 'bank_analysis_view.dart';
import 'bank_widgets.dart';
import 'folders.dart';
import '../present/presentation_screens.dart' show DeckSetupScreen, DecksTab;
import 'outcome_lists_screen.dart';
import 'booklet_wizard_screen.dart';
import 'extract_screen.dart';
import 'import_screens.dart';
import 'logos_tab.dart';
import 'note_screens.dart';
import 'question_editor_screen.dart';
import '../ad_slot.dart';
import '../../core/ads.dart';
import '../sheet.dart';

/// Kütüphane: soru bankası, konu özetleri / hap bilgiler, kitapçıklar ve analiz.
class LibraryScreen extends StatefulWidget {
  /// Alt menüde sekme olarak mı açıldı (geri düğmesi yok).
  final bool embedded;
  final int initialTab;
  const LibraryScreen({super.key, this.embedded = false, this.initialTab = 0});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: 6, vsync: this, initialIndex: widget.initialTab)..addListener(() => setState(() {}));

  @override
  void initState() {
    super.initState();
    if (!bank.loaded) bank.load();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _addMenu() {
    final tab = _tabs.index;
    final q = [
      ActionTileData(Icons.edit_note_rounded, tr('Soru yaz'), tr('Metin, şıklar, görsel ve çözümle tek tek ekleyin'), () => QuestionEditorScreen.open(context)),
      ActionTileData(Icons.crop_rounded, tr('PDF ya da fotoğraftan kes'),
          tr('Kitap, deneme ya da yaprak test sayfasında soruları seçip hızla ekleyin'), () => CropImportScreen.start(context),
          color: NColors.ink),
      ActionTileData(Icons.document_scanner_rounded, tr('Belgeden soruları ayıkla'),
          tr('Test kitabı, yaprak test ya da çıkmış sınavdaki soruları cevaplarıyla otomatik alın'), () => ExtractQuestionsScreen.open(context),
          color: const Color(0xFF0E7490)),
      ActionTileData(Icons.auto_awesome_rounded, tr('Ders notundan üret'),
          tr('Yapay zekâ notunuzdan çoktan seçmeli soru, cevap ve çözüm önerir'), () => pickNoteForAi(context),
          color: const Color(0xFF7C5CE0)),
      ActionTileData(Icons.table_view_rounded, tr('Excel\'den aktar'), tr('Şablona yazdığınız soruları ve notları tek seferde ekleyin'),
          () => importBankExcel(context),
          color: const Color(0xFF1D6F42)),
      ActionTileData(Icons.create_new_folder_outlined, tr('Yeni klasör'), tr('Sorularınızı konuya, teste ya da üniteye göre ayırın'), () async {
        final f = await createFolder(context, FolderKind.questions);
        if (f != null) setState(() => bank.openQuestionFolder = f.id);
      }, color: const Color(0xFF2563EB)),
    ];
    final n = [
      ActionTileData(Icons.route_rounded, tr('Konudan sınava'),
          tr('Not → sorular → kitapçık ve form → okuma → analiz, tek yolda'), () => TopicToExamScreen.open(context),
          color: NColors.emerald),
      ActionTileData(Icons.auto_awesome_rounded, tr('Yapay zekâyla not hazırla'),
          tr('Konuyu yazın; kaynaklı ve kaynakçalı not sizin adınızla hazırlansın'), () => AiNoteScreen.open(context),
          color: const Color(0xFF7C5CE0)),
      ActionTileData(Icons.bolt_rounded, tr('Hap bilgi yaz'), tr('Kısa kural, formül ya da püf noktası'),
          () => NoteEditorScreen.open(context, null, NoteKind.tip),
          color: NColors.amber),
      ActionTileData(Icons.edit_note_rounded, tr('Konu özeti yaz'), tr('Ders notunuzu elle yazın'), () => NoteEditorScreen.open(context)),
      ActionTileData(Icons.picture_as_pdf_rounded, tr('PDF ders notları'),
          tr('Birden çok PDF\'i tek seferde seçin; klasörlere konur, uzun olanlar bölümlere ayrılır'),
          () => noteFromDocument(context, only: NoteOrigin.pdf),
          color: originColor(NoteOrigin.pdf)),
      ActionTileData(Icons.description_rounded, tr('Word belgesi'), tr('Belgedeki yazı nota aktarılır, düzenleyebilirsiniz'),
          () => noteFromDocument(context, only: NoteOrigin.word),
          color: originColor(NoteOrigin.word)),
      ActionTileData(Icons.table_chart_rounded, tr('Excel tablosu'), tr('Tablodaki satırlar nota aktarılır'),
          () => noteFromDocument(context, only: NoteOrigin.excel),
          color: originColor(NoteOrigin.excel)),
      ActionTileData(Icons.photo_camera_outlined, tr('Fotoğraftan not'),
          tr('Defter ya da kitap sayfasının fotoğrafı; telefonda yazısı da okunur'), () => noteFromPhoto(context),
          color: NColors.coral),
      ActionTileData(Icons.crop_rounded, tr('PDF sayfasından kes'), tr('Sayfadaki şema, tablo ya da kutuyu nota ekleyin'),
          () => CropImportScreen.start(context, target: CropTarget.note),
          color: NColors.ink),
      ActionTileData(Icons.create_new_folder_outlined, tr('Yeni klasör'), tr('Notlarınızı konuya, haftaya ya da üniteye göre ayırın'), () async {
        final f = await createFolder(context, FolderKind.notes);
        if (f != null) setState(() => bank.openNoteFolder = f.id);
      }, color: const Color(0xFF2563EB)),
    ];
    final more = [
      ActionTileData(Icons.download_rounded, tr('Excel şablonunu indir'), tr('Sütunları hazır, örnekli şablon'), () => saveBankTemplate(context),
          color: NColors.gray),
      ActionTileData(Icons.inventory_2_outlined, tr('Banka paketi aç (.netbank)'), tr('Meslektaşınızın paylaştığı soru ve notları ekleyin'),
          () => importBankPack(context),
          color: NColors.gray),
    ];
    if (tab == 2) {
      BookletWizardScreen.open(context);
      return;
    }
    if (tab == 5) {
      addLogoFromFile(context);
      return;
    }
    final open = bank.folderById(tab == 1 ? bank.openNoteFolder : bank.openQuestionFolder);
    final title = open != null
        ? (tab == 1 ? tr('"{0}" klasörüne not ekle', [open.name]) : tr('"{0}" klasörüne soru ekle', [open.name]))
        : (tab == 1 ? tr('Not ekle') : tr('Soru ekle'));
    showActionSheet(context, title, [...(tab == 1 ? n : q), ...more]);
  }

  void _menu(String v) {
    switch (v) {
      case 'template':
        saveBankTemplate(context);
      case 'excel':
        exportBankExcel(context);
      case 'pack':
        exportBankPack(context);
      case 'import':
        importBankPack(context);
      case 'importExcel':
        importBankExcel(context);
      case 'outcomes':
        OutcomeListsScreen.open(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final fabLabel = switch (_tabs.index) {
      0 => tr('Soru ekle'),
      1 => tr('Not ekle'),
      2 => tr('Yeni kitapçık'),
      5 => tr('Logo yükle'),
      _ => null,
    };
    return ListenableBuilder(
      listenable: bank,
      builder: (context, _) => Scaffold(
        bottomNavigationBar: widget.embedded ? null : const AdBannerBar(AdPage.library),
        backgroundColor: widget.embedded ? Colors.transparent : null,
        appBar: AppBar(
          automaticallyImplyLeading: !widget.embedded,
          backgroundColor: widget.embedded ? Colors.transparent : null,
          titleSpacing: widget.embedded ? 20 : null,
          title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Kütüphane'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            Text(
              bank.decks.isEmpty
                  ? tr('{0} soru · {1} not · {2} kitapçık', [bank.questions.length, bank.notes.length, bank.booklets.length])
                  : tr('{0} soru · {1} not · {2} kitapçık · {3} sunum', [bank.questions.length, bank.notes.length, bank.booklets.length, bank.decks.length]),
              style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ]),
          actions: [
            if (bank.questions.isNotEmpty)
              IconButton(
                tooltip: tr('Yarışma başlat'),
                onPressed: () => RaceScreen.open(context),
                icon: const Icon(Icons.emoji_events_outlined),
              ),
            PopupMenuButton<String>(
              tooltip: tr('Diğer'),
              onSelected: _menu,
              itemBuilder: (_) => [
                PopupMenuItem(value: 'importExcel', child: ListTile(leading: const Icon(Icons.table_view_rounded), title: Text(tr('Excel\'den aktar')))),
                PopupMenuItem(value: 'template', child: ListTile(leading: const Icon(Icons.download_rounded), title: Text(tr('Excel şablonunu indir')))),
                PopupMenuItem(value: 'outcomes', child: ListTile(leading: const Icon(Icons.account_tree_outlined), title: Text(tr('Kazanım listeleri')))),
                PopupMenuItem(value: 'excel', child: ListTile(leading: const Icon(Icons.ios_share_rounded), title: Text(tr('Tümünü Excel\'e aktar')))),
                const PopupMenuDivider(),
                PopupMenuItem(value: 'pack', child: ListTile(leading: const Icon(Icons.inventory_2_outlined), title: Text(tr('Banka paketini paylaş')))),
                PopupMenuItem(value: 'import', child: ListTile(leading: const Icon(Icons.unarchive_outlined), title: Text(tr('Banka paketi aç (.netbank)')))),
              ],
            ),
            const SizedBox(width: 6),
          ],
          bottom: TabBar(
            controller: _tabs,
            isScrollable: !wide,
            tabAlignment: wide ? TabAlignment.fill : TabAlignment.start,
            tabs: [
              Tab(icon: const Icon(Icons.quiz_outlined, size: 20), text: tr('Sorular'), iconMargin: const EdgeInsets.only(bottom: 2)),
              Tab(icon: const Icon(Icons.sticky_note_2_outlined, size: 20), text: tr('Notlar'), iconMargin: const EdgeInsets.only(bottom: 2)),
              Tab(icon: const Icon(Icons.auto_stories_outlined, size: 20), text: tr('Kitapçıklar'), iconMargin: const EdgeInsets.only(bottom: 2)),
              Tab(icon: const Icon(Icons.slideshow_outlined, size: 20), text: tr('Sunumlar'), iconMargin: const EdgeInsets.only(bottom: 2)),
              Tab(icon: const Icon(Icons.insights_rounded, size: 20), text: tr('Analiz'), iconMargin: const EdgeInsets.only(bottom: 2)),
              Tab(icon: const Icon(Icons.shield_outlined, size: 20), text: tr('Logolar'), iconMargin: const EdgeInsets.only(bottom: 2)),
            ],
          ),
        ),
        // Liste boşken boş sayfadaki düğmeler yeterli; ikinci (yüzen) düğme çıkmaz.
        floatingActionButton: fabLabel == null ||
                switch (_tabs.index) {
                  0 => bank.questions.isEmpty && bank.foldersOf(FolderKind.questions).isEmpty,
                  1 => bank.notes.isEmpty && bank.foldersOf(FolderKind.notes).isEmpty,
                  2 => bank.booklets.isEmpty,
                  5 => bank.logos.isEmpty,
                  _ => false,
                }
            ? null
            : HideWhileSelecting(
                child: FloatingActionButton.extended(
                heroTag: 'library-fab',
                onPressed: _addMenu,
                icon: Icon(switch (_tabs.index) { 2 => Icons.auto_stories_rounded, 5 => Icons.upload_rounded, _ => Icons.add_rounded }),
                label: Text(fabLabel),
              )),
        body: TabBarView(controller: _tabs, children: const [
          QuestionsTab(),
          NotesTab(),
          BookletsTab(),
          DecksTab(),
          BankAnalysisView(),
          LogosTab(),
        ]),
      ),
    );
  }
}

// ———————————————————————————— Sorular

/// Sekme, kütüphane değişince (not eklendi, taşındı, silindi) hemen yenilenir.
mixin _BankListener<T extends StatefulWidget> on State<T> {
  void _onBank() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    bank.addListener(_onBank);
  }

  @override
  void dispose() {
    bank.removeListener(_onBank);
    super.dispose();
  }
}

enum _Sort { newest, oldest, topic, difficulty }

class QuestionsTab extends StatefulWidget {
  const QuestionsTab({super.key});

  @override
  State<QuestionsTab> createState() => _QuestionsTabState();
}

class _QuestionsTabState extends State<QuestionsTab> with _BankListener {
  BankFilter _f = const BankFilter();
  _Sort _sort = _Sort.newest;
  final _sel = <String>{};
  final _search = TextEditingController();

  String? get _folder =>
      bank.folderById(bank.openQuestionFolder) != null || bank.openQuestionFolder == unfiled ? bank.openQuestionFolder : null;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<BankQuestion> _list(Map<String, int> used) {
    final folder = _folder;
    final l = bank.questions.where((q) => inFolder(q.folderId, folder) && _f.matches(q, used: (used[q.id] ?? 0) > 0)).toList();
    switch (_sort) {
      case _Sort.newest:
        l.sort((a, b) => b.created.compareTo(a.created));
      case _Sort.oldest:
        l.sort((a, b) => a.created.compareTo(b.created));
      case _Sort.topic:
        BankStore.mergeSortStable(l, (a, b) {
          final s = a.subject.toLowerCase().compareTo(b.subject.toLowerCase());
          return s != 0 ? s : a.topicLabel.toLowerCase().compareTo(b.topicLabel.toLowerCase());
        });
      case _Sort.difficulty:
        BankStore.mergeSortStable(l, (a, b) => a.difficulty.index.compareTo(b.difficulty.index));
    }
    return l;
  }

  Future<void> _filters() async {
    final r = await showSheet<BankFilter>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => FilterSheet(initial: _f),
    );
    if (r != null) setState(() => _f = r);
  }

  Future<void> _delete() async {
    final ids = {..._sel};
    final list = [for (final q in bank.questions) if (ids.contains(q.id)) q];
    if (list.isEmpty) return;
    final booklets = bank.booklets.where((b) => b.questionIds.any(ids.contains)).length;
    final ok = await confirmDelete(
      context,
      title: list.length == 1 ? tr('Soru silinsin mi?') : tr('{0} soru silinsin mi?', [list.length]),
      preview: [for (final q in list) q.text.trim().split('\n').first],
      warnings: [
        tr('Soru metni, şıklar, görseller ve etiketler'),
        if (booklets > 0) tr('Bu sorular {0} kitapçıktan da çıkar', [booklets]),
      ],
      keeps: [tr('Yapılmış sınavlar ve sonuçları olduğu gibi kalır.')],
    );
    if (!ok || !mounted) return;
    final removed = bank.removeQuestions(ids);
    setState(_sel.clear);
    showUndo(context, tr('{0} soru silindi.', [removed.length]), undo: () => bank.restoreQuestions(removed));
  }

  Future<void> _bulkEdit() async {
    final subject = TextEditingController(), grade = TextEditingController(), topic = TextEditingController(), tag = TextEditingController();
    Difficulty? d;
    final ok = await showSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(ctx).bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tr('{0} soruyu toplu düzenle', [_sel.length]), style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(tr('Yalnız doldurduğunuz alanlar değişir.'), style: Theme.of(ctx).textTheme.bodySmall),
            const SizedBox(height: 14),
            SegmentedButton<Difficulty?>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: null, label: Text(tr('Aynı kalsın'))),
                for (final x in Difficulty.values) ButtonSegment(value: x, label: Text(x.label)),
              ],
              selected: {d},
              onSelectionChanged: (s) => set(() => d = s.first),
            ),
            const SizedBox(height: 12),
            SuggestField(controller: subject, label: tr('Ders'), options: () => bank.subjects),
            const SizedBox(height: 8),
            SuggestField(controller: grade, label: tr('Sınıf / düzey'), options: () => bank.grades),
            const SizedBox(height: 8),
            SuggestField(controller: topic, label: tr('Konu / ünite'), options: () => bank.topicsOf(subject.text.trim())),
            const SizedBox(height: 8),
            SuggestField(controller: tag, label: tr('Etiket ekle'), options: () => bank.tags),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Uygula'))),
          ]),
        ),
      ),
    );
    if (ok == true) {
      bank.updateMany(_sel, (q) => q.copyWith(
            difficulty: d,
            subject: subject.text.trim().isEmpty ? null : subject.text.trim(),
            grade: grade.text.trim().isEmpty ? null : grade.text.trim(),
            topic: topic.text.trim().isEmpty ? null : topic.text.trim(),
            tags: tag.text.trim().isEmpty || q.tags.contains(tag.text.trim()) ? null : [...q.tags, tag.text.trim()],
          ));
      if (mounted) toast(context, tr('{0} soru güncellendi.', [_sel.length]));
    }
    for (final c in [subject, grade, topic, tag]) {
      c.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final used = BankStore.usage(store.exams);
    final list = _list(used);
    final t = Theme.of(context);
    if (bank.questions.isEmpty && bank.foldersOf(FolderKind.questions).isEmpty) {
      return ListView(children: [
        BankEmpty(
          icon: Icons.quiz_outlined,
          title: tr('Soru bankanız boş'),
          text: tr('Sorularınızı elle yazın, kitap ya da PDF sayfasından kesin veya Excel şablonuyla toplu ekleyin. Hepsi bu cihazda saklanır.'),
          actions: [
            FilledButton.icon(onPressed: () => QuestionEditorScreen.open(context), icon: const Icon(Icons.edit_note_rounded), label: Text(tr('Soru yaz'))),
            OutlinedButton.icon(onPressed: () => CropImportScreen.start(context), icon: const Icon(Icons.crop_rounded), label: Text(tr('PDF\'ten kes'))),
            OutlinedButton.icon(onPressed: () => importBankExcel(context), icon: const Icon(Icons.table_view_rounded), label: Text(tr('Excel\'den aktar'))),
          ],
        ),
      ]);
    }
    final counts = [for (final d in Difficulty.values) bank.questions.where((q) => q.difficulty == d).length];
    return Column(children: [
      FolderStrip(
        kind: FolderKind.questions,
        selected: _folder,
        onSelected: (v) => setState(() {
          bank.openQuestionFolder = v;
          _sel.clear();
        }),
      ),
      if (_sel.isNotEmpty)
        Material(
          color: NColors.emerald.withValues(alpha: 0.12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(children: [
              IconButton(tooltip: tr('Seçimi kaldır'), onPressed: () => setState(_sel.clear), icon: const Icon(Icons.close_rounded)),
              Text(tr('{0} seçili', [_sel.length]), style: const TextStyle(fontWeight: FontWeight.w800)),
              const Spacer(),
              IconButton(
                tooltip: tr('Tümünü seç'),
                onPressed: () => setState(() => _sel.addAll(list.map((q) => q.id))),
                icon: const Icon(Icons.select_all_rounded),
              ),
              IconButton(
                tooltip: tr('Bu sorularla kitapçık oluştur'),
                onPressed: () => BookletWizardScreen.open(context, questionIds: [for (final q in list) if (_sel.contains(q.id)) q.id]),
                icon: const Icon(Icons.auto_stories_rounded),
              ),
              IconButton(
                tooltip: tr('Bu sorularla yarışma başlat'),
                onPressed: () => RaceScreen.open(context, questionIds: [for (final q in list) if (_sel.contains(q.id)) q.id]),
                icon: const Icon(Icons.emoji_events_outlined),
              ),
              IconButton(
                tooltip: tr('Klasöre taşı'),
                icon: const Icon(Icons.drive_file_move_outline),
                onPressed: () async {
                  if (await moveToFolder(context, FolderKind.questions, {..._sel}) && mounted) setState(_sel.clear);
                },
              ),
              IconButton(tooltip: tr('Toplu düzenle'), onPressed: _bulkEdit, icon: const Icon(Icons.edit_attributes_outlined)),
              PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'excel') exportBankExcel(context, questionIds: _sel);
                  if (v == 'pack') exportBankPack(context, questionIds: _sel, noteIds: const []);
                  if (v == 'delete') _delete();
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'excel', child: Text(tr('Excel\'e aktar'))),
                  PopupMenuItem(value: 'pack', child: Text(tr('Paket olarak paylaş'))),
                  PopupMenuItem(value: 'delete', child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral))),
                ],
              ),
            ]),
          ),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: _search,
              onChanged: (v) => setState(() => _f = _f.copyWith(query: v)),
              decoration: InputDecoration(
                isDense: true,
                hintText: tr('Soru, konu, etiket ara'),
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () => setState(() {
                          _search.clear();
                          _f = _f.copyWith(query: '');
                        })),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Badge(
            isLabelVisible: _f.activeCount > 0,
            label: Text('${_f.activeCount}'),
            backgroundColor: NColors.emerald,
            child: IconButton.filledTonal(tooltip: tr('Süzgeç'), onPressed: _filters, icon: const Icon(Icons.tune_rounded)),
          ),
          PopupMenuButton<_Sort>(
            tooltip: tr('Sırala'),
            icon: const Icon(Icons.sort_rounded),
            initialValue: _sort,
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => [
              PopupMenuItem(value: _Sort.newest, child: Text(tr('En yeni'))),
              PopupMenuItem(value: _Sort.oldest, child: Text(tr('En eski'))),
              PopupMenuItem(value: _Sort.topic, child: Text(tr('Ders ve konuya göre'))),
              PopupMenuItem(value: _Sort.difficulty, child: Text(tr('Kolaydan zora'))),
            ],
          ),
          IconButton(
            tooltip: _sel.isEmpty ? tr('Seç') : tr('Seçimi kaldır'),
            icon: Icon(_sel.isEmpty ? Icons.checklist_rounded : Icons.checklist_rtl_rounded),
            onPressed: list.isEmpty ? null : () => setState(() => _sel.isEmpty ? _sel.add(list.first.id) : _sel.clear()),
          ),
        ]),
      ),
      SizedBox(
        height: 48,
        child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), children: [
          ChoiceChip(
            label: Text(tr('Tümü · {0}', [bank.questions.length])),
            selected: _f.difficulties.isEmpty,
            onSelected: (_) => setState(() => _f = _f.copyWith(difficulties: {})),
          ),
          for (final d in Difficulty.values) ...[
            const SizedBox(width: 6),
            ChoiceChip(
              avatar: Icon(Icons.circle, size: 10, color: difficultyColor(d)),
              label: Text('${d.label} · ${counts[d.index]}'),
              selected: _f.difficulties.contains(d),
              selectedColor: difficultyColor(d).withValues(alpha: 0.22),
              labelStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w600),
              onSelected: (on) => setState(() => _f = _f.copyWith(difficulties: on ? {..._f.difficulties, d} : ({..._f.difficulties}..remove(d)))),
            ),
          ],
          const SizedBox(width: 6),
          FilterChip(
            avatar: const Icon(Icons.star_rounded, size: 16, color: NColors.amber),
            label: Text(tr('Favoriler')),
            selected: _f.favoritesOnly,
            showCheckmark: false,
            onSelected: (v) => setState(() => _f = _f.copyWith(favoritesOnly: v)),
          ),
          const SizedBox(width: 6),
          FilterChip(
            label: Text(tr('Hiç kullanılmamış')),
            selected: _f.unusedOnly,
            onSelected: (v) => setState(() => _f = _f.copyWith(unusedOnly: v)),
          ),
        ]),
      ),
      Expanded(
        child: list.isEmpty
            ? ListView(children: [
                if (!bank.questions.any((q) => inFolder(q.folderId, _folder)))
                  BankEmpty(
                    icon: Icons.folder_open_rounded,
                    title: tr('Bu klasör boş'),
                    text: tr('Aşağıdaki "Soru ekle" düğmesiyle bu klasöre soru ekleyin ya da başka soruları seçip "Klasöre taşı" ile buraya alın.'),
                  )
                else
                BankEmpty(
                  icon: Icons.filter_alt_off_outlined,
                  title: tr('Eşleşen soru yok'),
                  text: tr('Süzgeçleri gevşetin ya da aramayı temizleyin.'),
                  actions: [
                    TextButton(
                        onPressed: () => setState(() {
                              _search.clear();
                              _f = const BankFilter();
                            }),
                        child: Text(tr('Süzgeçleri temizle'))),
                  ],
                ),
              ])
            : ChunkedList(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
                itemCount: list.length,
                top: Padding(
                  padding: const EdgeInsets.fromLTRB(6, 2, 6, 6),
                  child: Text(tr('{0} soru listeleniyor', [list.length]),
                      style: t.textTheme.labelMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.55))),
                ),
                itemBuilder: (context, i) {
                  final q = list[i];
                  final selected = _sel.contains(q.id);
                  return QuestionCard(
                    q: q,
                    used: used[q.id] ?? 0,
                    selected: selected,
                    selecting: _sel.isNotEmpty,
                    onTap: () => _sel.isNotEmpty
                        ? setState(() => selected ? _sel.remove(q.id) : _sel.add(q.id))
                        : QuestionEditorScreen.open(context, q),
                    onLongPress: () => setState(() => selected ? _sel.remove(q.id) : _sel.add(q.id)),
                    trailing: _sel.isNotEmpty
                        ? null
                        : PopupMenuButton<String>(
                            tooltip: tr('Seçenekler'),
                            icon: Icon(Icons.more_vert_rounded, color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
                            onSelected: (v) async {
                              switch (v) {
                                case 'move':
                                  await moveToFolder(context, FolderKind.questions, {q.id});
                                case 'out':
                                  bank.moveQuestions([q.id], null);
                                  toast(context, tr('Klasörden çıkarıldı.'));
                                case 'select':
                                  setState(() => _sel.add(q.id));
                                case 'delete':
                                  setState(() => _sel
                                    ..clear()
                                    ..add(q.id));
                                  _delete();
                              }
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(value: 'move', child: ListTile(leading: const Icon(Icons.drive_file_move_outline), title: Text(tr('Klasöre taşı')))),
                              if (bank.folderById(q.folderId) != null)
                                PopupMenuItem(value: 'out', child: ListTile(leading: const Icon(Icons.folder_off_outlined), title: Text(tr('Klasörden çıkar')))),
                              PopupMenuItem(value: 'select', child: ListTile(leading: const Icon(Icons.checklist_rounded), title: Text(tr('Seç')))),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'delete',
                                child: ListTile(
                                  leading: const Icon(Icons.delete_outline_rounded, color: NColors.coral),
                                  title: Text(tr('Sil'), style: const TextStyle(color: NColors.coral)),
                                ),
                              ),
                            ],
                          ),
                  );
                },
              ),
      ),
    ]);
  }
}

class QuestionCard extends StatelessWidget {
  final BankQuestion q;
  final int used;
  final bool selected;
  final bool selecting;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final Widget? trailing;
  const QuestionCard({
    super.key,
    required this.q,
    this.used = 0,
    this.selected = false,
    this.selecting = false,
    required this.onTap,
    this.onLongPress,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final c = difficultyColor(q.difficulty);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: selected ? NColors.emerald : Colors.transparent, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(width: 5, color: c),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (selecting)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 10, top: 2),
                      child: SelectCheck(selected),
                    ),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Icon(typeIcon(q.type), size: 15, color: muted),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            [q.subject, q.grade, q.topicLabel].where((s) => s.trim().isNotEmpty).toSet().join(' · ').ifEmpty(tr('Konu yazılmamış')),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: t.textTheme.labelMedium?.copyWith(color: muted, fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (q.favorite) const Icon(Icons.star_rounded, size: 16, color: NColors.amber),
                      ]),
                      const SizedBox(height: 6),
                      if (q.text.trim().isNotEmpty)
                        Text(q.text.trim(), maxLines: 3, overflow: TextOverflow.ellipsis, style: t.textTheme.bodyMedium?.copyWith(height: 1.35)),
                      if (q.imageId != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: ColoredBox(
                              color: Colors.white,
                              child: Align(alignment: AlignmentDirectional.centerStart, child: BankImage(q.imageId, height: q.text.trim().isEmpty ? 110 : 64)),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      Wrap(spacing: 6, runSpacing: 6, children: [
                        DifficultyPill(q.difficulty),
                        if (q.type.optical || q.answerText.isNotEmpty)
                          Pill(q.answerLabel.isEmpty ? tr('Cevap yok') : tr('Cevap: {0}', [q.answerLabel]),
                              color: q.complete ? NColors.ink : NColors.coral, icon: q.complete ? Icons.check_rounded : Icons.error_outline_rounded),
                        if (!q.complete && !q.type.optical) Pill(tr('Eksik'), color: NColors.coral, icon: Icons.error_outline_rounded),
                        if (used > 0) Pill(tr('{0} sınavda', [used]), color: NColors.gray, icon: Icons.history_rounded),
                        if (q.hasSolution) Pill(tr('Çözümlü'), color: NColors.emerald, icon: Icons.lightbulb_outline_rounded),
                      ]),
                    ]),
                  ),
                  ?trailing,
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Ayrıntılı süzgeç.
class FilterSheet extends StatefulWidget {
  final BankFilter initial;
  final bool notes;
  const FilterSheet({super.key, required this.initial, this.notes = false});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late BankFilter _f = widget.initial;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    Widget head(String s) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(s, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
        );
    final topics = _f.subjects.isEmpty ? bank.topicsOf() : {for (final s in _f.subjects) ...bank.topicsOf(s)}.toList();
    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        builder: (context, scroll) => Column(children: [
          Expanded(
            child: ListView(controller: scroll, padding: const EdgeInsets.fromLTRB(20, 0, 20, 12), children: [
              Text(tr('Süzgeç'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              if (bank.subjects.isNotEmpty) ...[
                head(tr('Ders')),
                ChoiceChips<String>(values: bank.subjects, selected: _f.subjects, label: (s) => s, onChanged: (s) => setState(() => _f = _f.copyWith(subjects: s))),
              ],
              if (bank.grades.isNotEmpty) ...[
                head(tr('Sınıf / düzey')),
                ChoiceChips<String>(values: bank.grades, selected: _f.grades, label: (s) => s, onChanged: (s) => setState(() => _f = _f.copyWith(grades: s))),
              ],
              if (topics.isNotEmpty) ...[
                head(tr('Konu')),
                ChoiceChips<String>(values: topics, selected: _f.topics, label: (s) => s, onChanged: (s) => setState(() => _f = _f.copyWith(topics: s))),
              ],
              if (!widget.notes) ...[
                head(tr('Zorluk')),
                ChoiceChips<Difficulty>(
                  values: Difficulty.values,
                  selected: _f.difficulties,
                  label: (d) => d.label,
                  color: difficultyColor,
                  onChanged: (s) => setState(() => _f = _f.copyWith(difficulties: s)),
                ),
                head(tr('Soru türü')),
                ChoiceChips<QuestionType>(values: QuestionType.values, selected: _f.types, label: (d) => d.label, onChanged: (s) => setState(() => _f = _f.copyWith(types: s))),
              ],
              if (bank.tags.isNotEmpty) ...[
                head(tr('Etiket')),
                ChoiceChips<String>(values: bank.tags, selected: _f.tags, label: (s) => '#$s', onChanged: (s) => setState(() => _f = _f.copyWith(tags: s))),
              ],
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(tr('Yalnız favoriler')),
                value: _f.favoritesOnly,
                onChanged: (v) => setState(() => _f = _f.copyWith(favoritesOnly: v)),
              ),
              if (!widget.notes)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(tr('Yalnız hiç sınavda kullanılmamışlar')),
                  value: _f.unusedOnly,
                  onChanged: (v) => setState(() => _f = _f.copyWith(unusedOnly: v)),
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Row(children: [
              TextButton(onPressed: () => Navigator.pop(context, BankFilter(query: _f.query)), child: Text(tr('Temizle'))),
              const Spacer(),
              FilledButton(onPressed: () => Navigator.pop(context, _f), child: Text(tr('Uygula'))),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ———————————————————————————— Notlar

class NotesTab extends StatefulWidget {
  const NotesTab({super.key});

  @override
  State<NotesTab> createState() => _NotesTabState();
}

enum _NoteSort { type, subject, newest }

class _NotesTabState extends State<NotesTab> with _BankListener, SelectableState<NotesTab, String> {
  BankFilter _f = const BankFilter();
  NoteKind? _kind;
  NoteOrigin? _type;
  _NoteSort _sort = _NoteSort.type;

  String? get _folder => bank.folderById(bank.openNoteFolder) != null || bank.openNoteFolder == unfiled || bank.openNoteFolder == archiveKey
      ? bank.openNoteFolder
      : null;

  /// Seçili notlardan sorular (yapay zekâ).
  Future<void> _makeQuestions(List<BankNote> notes) async {
    if (notes.isEmpty) return toast(context, tr('Önce not seçin.'));
    await AiQuestionsScreen.openMany(context, notes);
  }

  /// Seçili notlardan kitapçık/sınav: bu notlardan bankaya eklenmiş sorularla
  /// kitapçık sihirbazı açılır; hiç soru yoksa önce soru üretilir.
  Future<void> _makeBooklet(List<BankNote> notes) async {
    if (notes.isEmpty) return toast(context, tr('Önce not seçin.'));
    final ids = {for (final n in notes) n.id};
    final qs = [for (final q in bank.questions) if (q.noteId != null && ids.contains(q.noteId)) q.id];
    if (qs.isEmpty) {
      toast(context, tr('Bu notlardan henüz soru yok. Önce soruları üretin, sonra kitapçık ve cevap anahtarını oluşturun.'));
      await AiQuestionsScreen.openMany(context, notes);
      return;
    }
    await BookletWizardScreen.open(context, questionIds: qs);
  }

  Future<void> _selectionAction(String v, List<BankNote> notes, String? folder) async {
    if (notes.isEmpty) return toast(context, tr('Önce not seçin.'));
    final ids = {for (final n in notes) n.id};
    switch (v) {
      case 'questions':
        await _makeQuestions(notes);
      case 'booklet':
        await _makeBooklet(notes);
      case 'exam':
        await TopicToExamScreen.open(context, noteId: notes.first.id);
      case 'slides':
        await DeckSetupScreen.open(context, notes.first);
      case 'extract':
        await ExtractQuestionsScreen.openNote(context, notes.first);
      case 'pdf':
        await openNotesPdf(context, notes, title: tr('Çalışma föyü'));
      case 'move':
        if (await moveToFolder(context, FolderKind.notes, ids) && mounted) sel.end();
      case 'archive':
        archiveNotesWithUndo(context, ids, archived: folder != archiveKey);
        sel.end();
      case 'share':
        await exportBankPack(context, questionIds: const [], noteIds: ids);
      case 'delete':
        await _delete(ids);
    }
  }

  Future<void> _delete(Set<String> ids) async {
    final list = [for (final n in bank.notes) if (ids.contains(n.id)) n];
    if (list.isEmpty) return;
    final ok = await confirmDelete(
      context,
      title: list.length == 1 ? tr('Not silinsin mi?') : tr('{0} not silinsin mi?', [list.length]),
      preview: [for (final n in list) n.title.trim().isEmpty ? n.topicLabel : n.title],
      warnings: [tr('Notun metni, görselleri ve etiketleri')],
      keeps: [tr('Klasörler ve bu notlardan üretilmiş sorular olduğu gibi kalır.')],
    );
    if (!ok || !mounted) return;
    final removed = bank.removeNotes(ids);
    sel.end();
    showUndo(context, tr('{0} not silindi.', [removed.length]), undo: () => bank.restoreNotes(removed));
  }

  int _cmpSubject(BankNote a, BankNote b) {
    final s = a.subject.toLowerCase().compareTo(b.subject.toLowerCase());
    if (s != 0) return s;
    final tp = a.topicLabel.toLowerCase().compareTo(b.topicLabel.toLowerCase());
    return tp != 0 ? tp : a.displayTitle.toLowerCase().compareTo(b.displayTitle.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    if (bank.notes.isEmpty && bank.foldersOf(FolderKind.notes).isEmpty) {
      return ListView(children: [
        BankEmpty(
          icon: Icons.sticky_note_2_outlined,
          title: tr('Henüz not yok'),
          text: tr('Konu özetleri ve hap bilgiler ekleyin. Sınav analizinde zayıf çıkan konular için bu notlar öğrenciye ve veliye önerilir.'),
          actions: [
            FilledButton.icon(
                onPressed: () => AiNoteScreen.open(context), icon: const Icon(Icons.auto_awesome_rounded), label: Text(tr('Yapay zekâyla not hazırla'))),
            OutlinedButton.icon(
                onPressed: () => NoteEditorScreen.open(context, null, NoteKind.tip), icon: const Icon(Icons.bolt_rounded), label: Text(tr('Hap bilgi yaz'))),
            OutlinedButton.icon(onPressed: () => noteFromDocument(context), icon: const Icon(Icons.description_outlined), label: Text(tr('PDF / Word / Excel\'den'))),
            OutlinedButton.icon(onPressed: () => noteFromPhoto(context), icon: const Icon(Icons.photo_camera_outlined), label: Text(tr('Fotoğraftan'))),
            OutlinedButton.icon(
              onPressed: () async {
                final f = await createFolder(context, FolderKind.notes);
                if (f != null) setState(() => bank.openNoteFolder = f.id);
              },
              icon: const Icon(Icons.create_new_folder_outlined),
              label: Text(tr('Yeni klasör')),
            ),
          ],
        ),
      ]);
    }
    final folder = _folder;
    final inView = bank.notes.where((n) => noteInView(n, folder)).toList();
    final list = inView.where((n) => (_kind == null || n.kind == _kind) && (_type == null || n.type == _type) && _f.matchesNote(n)).toList();
    switch (_sort) {
      case _NoteSort.type:
        BankStore.mergeSortStable(list, (a, b) {
          final c = a.type.index.compareTo(b.type.index);
          if (c != 0) return c;
          // Aynı türde: önce klasör (1. Hafta, 2. Hafta…), sonra başlık sırası.
          final fa = bank.folderById(a.folderId)?.name.toLowerCase() ?? '\u{FFFF}';
          final fb = bank.folderById(b.folderId)?.name.toLowerCase() ?? '\u{FFFF}';
          final f = fa.compareTo(fb);
          if (f != 0) return f;
          // Aynı belgeden bölümler eklendiği sırada kalır.
          if (a.source.isNotEmpty && a.source == b.source) return 0;
          return _cmpSubject(a, b);
        });
      case _NoteSort.subject:
        BankStore.mergeSortStable(list, _cmpSubject);
      case _NoteSort.newest:
        list.sort((a, b) => b.updated.compareTo(a.updated));
    }
    final order = [for (final n in list) n.id];
    sel.prune(bank.notes.map((n) => n.id));
    final picked = [for (final n in list) if (sel.has(n.id)) n];
    final typeCounts = {for (final o in NoteOrigin.values) o: inView.where((n) => n.type == o).length};
    final tipCount = inView.where((n) => n.kind == NoteKind.tip).length;
    String groupOf(BankNote n) => switch (_sort) {
          _NoteSort.type => n.type.name,
          _NoteSort.subject => n.subject.toLowerCase(),
          _NoteSort.newest => '',
        };
    Widget groupHead(BankNote n) {
      final count = list.where((x) => groupOf(x) == groupOf(n)).length;
      final (IconData icon, Color color, String label) = _sort == _NoteSort.type
          ? (originIcon(n.type), originColor(n.type), n.type.label)
          : (Icons.menu_book_outlined, NColors.gray, n.subject.isEmpty ? tr('Ders yazılmamış') : n.subject);
      return Padding(
        padding: const EdgeInsets.fromLTRB(6, 14, 6, 8),
        child: Row(children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Text(label, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(width: 8),
          Text('$count', style: t.textTheme.labelMedium?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.55))),
          const SizedBox(width: 10),
          Expanded(child: Divider(color: t.colorScheme.outlineVariant)),
        ]),
      );
    }

    return SelectionKeys<String>(
      sel: sel,
      all: () => order,
      onDelete: () => _delete(sel.picked),
      bar: _NoteActionBar(count: picked.length, archived: folder == archiveKey, onAction: (v) => _selectionAction(v, picked, folder)),
      child: Column(children: [
      FolderStrip(
        kind: FolderKind.notes,
        selected: folder,
        onSelected: (v) {
          setState(() => bank.openNoteFolder = v);
          sel.end();
        },
      ),
      if (sel.active) _NoteSelectHead(sel: sel, order: order),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Row(children: [
          Expanded(
            child: TextField(
              onChanged: (v) => setState(() => _f = _f.copyWith(query: v)),
              decoration: InputDecoration(isDense: true, hintText: tr('Not ara'), prefixIcon: const Icon(Icons.search_rounded)),
            ),
          ),
          const SizedBox(width: 8),
          Badge(
            isLabelVisible: _f.activeCount > 0,
            label: Text('${_f.activeCount}'),
            backgroundColor: NColors.emerald,
            child: IconButton.filledTonal(
              tooltip: tr('Süzgeç'),
              icon: const Icon(Icons.tune_rounded),
              onPressed: () async {
                final r = await showSheet<BankFilter>(
                    context: context, isScrollControlled: true, showDragHandle: true, builder: (_) => FilterSheet(initial: _f, notes: true));
                if (r != null) setState(() => _f = r);
              },
            ),
          ),
          PopupMenuButton<_NoteSort>(
            tooltip: tr('Sırala'),
            icon: const Icon(Icons.sort_rounded),
            initialValue: _sort,
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => [
              PopupMenuItem(value: _NoteSort.type, child: Text(tr('Belge türüne göre'))),
              PopupMenuItem(value: _NoteSort.subject, child: Text(tr('Ders ve konuya göre'))),
              PopupMenuItem(value: _NoteSort.newest, child: Text(tr('En yeni'))),
            ],
          ),
          IconButton(
            tooltip: sel.active ? tr('Seçimi kapat') : tr('Seç (toplu işlem)'),
            isSelected: sel.active,
            icon: const Icon(Icons.checklist_rounded),
            onPressed: list.isEmpty ? null : () => sel.active ? sel.end() : sel.start(),
          ),
          IconButton(
            tooltip: tr('Listedekilerden çalışma föyü (PDF)'),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: list.isEmpty ? null : () => openNotesPdf(context, list, title: tr('Çalışma föyü')),
          ),
        ]),
      ),
      SizedBox(
        height: 48,
        child: sel.active
            ? _NoteSelectChips(sel: sel, list: list)
            : ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), children: [
          // Toplu işlem burada başlar: seçince altta "Soru oluştur" çıkar.
          ActionChip(
            avatar: const Icon(Icons.checklist_rounded, size: 18, color: NColors.emerald),
            label: Text(tr('Seç')),
            labelStyle: TextStyle(color: t.colorScheme.onSurface, fontWeight: FontWeight.w700),
            side: const BorderSide(color: NColors.emerald, width: 1.4),
            tooltip: tr('Notları seçip soru, kitapçık, sunum ya da PDF hazırlayın'),
            onPressed: list.isEmpty ? null : sel.start,
          ),
          const SizedBox(width: 6),
          ChoiceChip(label: Text(tr('Tümü · {0}', [inView.length])), selected: _type == null, onSelected: (_) => setState(() => _type = null)),
          for (final o in NoteOrigin.values)
            if (typeCounts[o]! > 0 || _type == o) ...[
              const SizedBox(width: 6),
              ChoiceChip(
                showCheckmark: false,
                avatar: Icon(originIcon(o), size: 16, color: originColor(o)),
                label: Text('${o.label} · ${typeCounts[o]}'),
                selected: _type == o,
                selectedColor: originColor(o).withValues(alpha: 0.18),
                labelStyle: TextStyle(color: t.colorScheme.onSurface, fontWeight: FontWeight.w600),
                onSelected: (on) => setState(() => _type = on ? o : null),
              ),
            ],
          if (tipCount > 0 || _kind != null) ...[
          const SizedBox(width: 10),
          FilterChip(
            avatar: Icon(noteIcon(NoteKind.tip), size: 16, color: noteColor(NoteKind.tip)),
            label: Text(tr('Yalnız hap bilgiler · {0}', [tipCount])),
            selected: _kind == NoteKind.tip,
            showCheckmark: false,
            selectedColor: noteColor(NoteKind.tip).withValues(alpha: 0.2),
            labelStyle: TextStyle(color: t.colorScheme.onSurface, fontWeight: FontWeight.w600),
            onSelected: (on) => setState(() => _kind = on ? NoteKind.tip : null),
          ),
          ],
        ]),
      ),
      Expanded(
        child: list.isEmpty
            ? ListView(children: [
                BankEmpty(
                  icon: folder == archiveKey
                      ? Icons.inventory_2_outlined
                      : folder != null && folder != unfiled
                          ? Icons.folder_open_rounded
                          : Icons.filter_alt_off_outlined,
                  title: inView.isEmpty ? (folder == archiveKey ? tr('Arşiv boş') : tr('Bu klasör boş')) : tr('Eşleşen not yok'),
                  text: inView.isEmpty
                      ? (folder == archiveKey
                          ? tr('Artık kullanmadığınız notları menüsünden "Arşive kaldır" ile buraya alın; silinmez, istediğinizde geri çıkarırsınız.')
                          : tr('Aşağıdaki "Not ekle" düğmesiyle bu klasöre not ekleyin ya da başka notları seçip "Klasöre taşı" ile buraya alın.'))
                      : tr('Süzgeçleri gevşetin ya da aramayı temizleyin.'),
                  actions: [
                    if (inView.isNotEmpty)
                      TextButton(
                          onPressed: () => setState(() {
                                _f = const BankFilter();
                                _type = null;
                                _kind = null;
                              }),
                          child: Text(tr('Süzgeçleri temizle'))),
                  ],
                ),
              ])
            : ChunkedList(
                padding: EdgeInsets.fromLTRB(12, 0, 12, sel.active ? 210 : 96),
                itemCount: list.length,
                minItemWidth: 380,
                // Bölüm değişince tam genişlikte başlık (belge türü ya da ders).
                header: (context, i) {
                  if (_sort == _NoteSort.newest) return null;
                  if (i > 0 && groupOf(list[i - 1]) == groupOf(list[i])) return null;
                  return groupHead(list[i]);
                },
                itemBuilder: (context, i) {
                  final n = list[i];
                  return NoteCard(
                    note: n,
                    selected: sel.has(n.id),
                    selecting: sel.active,
                    showFolder: folder == null || folder == archiveKey || (bank.folderById(folder) != null && n.folderId != folder),
                    onTap: () => sel.tap(n.id, order, () => NoteViewScreen.open(context, n)),
                    onLongPress: () => sel.longPress(n.id),
                    onMenu: (v) async {
                      switch (v) {
                        case 'edit':
                          NoteEditorScreen.open(context, n);
                        case 'move':
                          await moveToFolder(context, FolderKind.notes, {n.id});
                        case 'out':
                          bank.moveNotes([n.id], null);
                          toast(context, tr('Klasörden çıkarıldı.'));
                        case 'select':
                          sel.active ? sel.toggle(n.id) : sel.start(n.id);
                        case 'archive':
                          archiveNotesWithUndo(context, [n.id], archived: !n.archived);
                        case 'extract':
                          ExtractQuestionsScreen.openNote(context, n);
                        case 'slides':
                          DeckSetupScreen.open(context, n);
                        case 'delete':
                          _delete({n.id});
                      }
                    },
                  );
                },
              ),
      ),
    ]),
    );
  }
}

/// Kütüphanedeki not kartı: belge türü simgesi, başlık, konu, klasör ve
/// her zaman görünen seçenek menüsü (düzenle, taşı, sil).
class NoteCard extends StatelessWidget {
  final BankNote note;
  final bool selected;
  final bool selecting;
  final bool showFolder;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final ValueChanged<String> onMenu;
  const NoteCard({
    super.key,
    required this.note,
    required this.selected,
    required this.selecting,
    required this.showFolder,
    required this.onTap,
    required this.onLongPress,
    required this.onMenu,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final n = note;
    final c = originColor(n.type);
    final folder = bank.folderById(n.folderId);
    final preview = n.body.length > 240 ? n.body.substring(0, 240) : n.body;
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: selected ? NColors.emerald : t.colorScheme.outlineVariant.withValues(alpha: 0.5), width: selected ? 2 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 4, 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (selecting) Padding(padding: const EdgeInsetsDirectional.only(end: 10, top: 8), child: SelectCheck(selected)),
            IconBadge(originIcon(n.type), color: c, size: 42),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  if (n.kind == NoteKind.tip) ...[
                    Icon(noteIcon(NoteKind.tip), size: 16, color: noteColor(NoteKind.tip)),
                    const SizedBox(width: 4),
                  ],
                  Expanded(
                    child: Text(n.shortTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  ),
                  if (n.favorite) const Icon(Icons.star_rounded, color: NColors.amber, size: 18),
                ]),
                const SizedBox(height: 2),
                Text(
                  [
                    if (n.docSection case (final doc, _)) doc,
                    n.subject,
                    n.grade,
                    if (n.topicLabel != n.subject && n.topicLabel != n.displayTitle) n.topicLabel,
                  ].where((s) => s.trim().isNotEmpty).join(' · ').ifEmpty(n.kind.label),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: muted, fontWeight: FontWeight.w600, fontSize: 12.5),
                ),
                if (preview.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(preview.replaceAll('\n', ' '), maxLines: 2, overflow: TextOverflow.ellipsis, style: t.textTheme.bodySmall),
                ],
                if (preview.isEmpty && n.imageIds.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(tr('{0} görsel', [n.imageIds.length]), style: t.textTheme.bodySmall),
                ],
                if (showFolder && folder != null) ...[
                  const SizedBox(height: 6),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.folder_rounded, size: 15, color: folderColor(folder)),
                    const SizedBox(width: 4),
                    Flexible(child: Text(bank.folderLabel(folder), maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: muted))),
                  ]),
                ],
              ]),
            ),
            if (!selecting)
              PopupMenuButton<String>(
                tooltip: tr('Seçenekler'),
                icon: Icon(Icons.more_vert_rounded, color: muted),
                onSelected: onMenu,
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'edit', child: ListTile(leading: const Icon(Icons.edit_outlined), title: Text(tr('Düzenle')))),
                  PopupMenuItem(value: 'move', child: ListTile(leading: const Icon(Icons.drive_file_move_outline), title: Text(tr('Klasöre taşı')))),
                  if (folder != null)
                    PopupMenuItem(value: 'out', child: ListTile(leading: const Icon(Icons.folder_off_outlined), title: Text(tr('Klasörden çıkar')))),
                  if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty)
                    PopupMenuItem(
                      value: 'extract',
                      child: ListTile(leading: const Icon(Icons.document_scanner_outlined), title: Text(tr('Bu belgedeki soruları ayıkla'))),
                    ),
                  if (n.body.trim().length >= 40 || n.imageIds.isNotEmpty)
                    PopupMenuItem(
                      value: 'slides',
                      child: ListTile(leading: const Icon(Icons.slideshow_outlined), title: Text(tr('Bu belgeden sunum hazırla'))),
                    ),
                  PopupMenuItem(value: 'select', child: ListTile(leading: const Icon(Icons.checklist_rounded), title: Text(tr('Seç')))),
                  PopupMenuItem(
                    value: 'archive',
                    child: ListTile(
                      leading: Icon(n.archived ? Icons.unarchive_outlined : Icons.inventory_2_outlined),
                      title: Text(n.archived ? tr('Arşivden çıkar') : tr('Arşive kaldır')),
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    value: 'delete',
                    child: ListTile(
                      leading: const Icon(Icons.delete_outline_rounded, color: NColors.coral),
                      title: Text(tr('Sil'), style: const TextStyle(color: NColors.coral)),
                    ),
                  ),
                ],
              ),
          ]),
        ),
      ),
    );
  }
}

// ———————————————————————————— Kitapçıklar

class BookletsTab extends StatefulWidget {
  const BookletsTab({super.key});

  @override
  State<BookletsTab> createState() => _BookletsTabState();
}

class _BookletsTabState extends State<BookletsTab> with SelectableState<BookletsTab, String> {
  Future<void> _delete(Iterable<String> ids) async {
    final list = [for (final b in bank.booklets) if (ids.contains(b.id)) b];
    if (list.isEmpty) return;
    final store = StoreScope.of(context);
    final exams = {for (final b in list) ...b.examIds.where((id) => store.examById(id) != null)}.length;
    final ok = await confirmDelete(
      context,
      title: list.length == 1 ? tr('Kitapçık silinsin mi?') : tr('{0} kitapçık silinsin mi?', [list.length]),
      preview: [for (final b in list) b.name.isEmpty ? tr('Adsız kitapçık') : b.name],
      warnings: [tr('Kitapçıktaki soru sırası, A–H kitapçık düzeni ve sayfa ayarları')],
      keeps: [
        tr('Sorular soru bankasında kalır.'),
        if (exams > 0) tr('Bu kitapçıkla yapılan {0} sınav ve sonuçları kalır.', [exams]),
      ],
    );
    if (!ok || !mounted) return;
    final removed = bank.removeBooklets(list.map((b) => b.id));
    sel.end();
    showUndo(context, removed.length == 1 ? tr('Kitapçık silindi. Sorular bankada kalır.') : tr('{0} kitapçık silindi. Sorular bankada kalır.', [removed.length]),
        undo: () => bank.restoreBooklets(removed));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final store = StoreScope.of(context);
    final list = [...bank.booklets]..sort((a, b) => b.updated.compareTo(a.updated));
    final order = [for (final b in list) b.id];
    sel.prune(order);
    if (list.isEmpty) {
      return ListView(children: [
        BankEmpty(
          icon: Icons.auto_stories_outlined,
          title: tr('Soru kitapçığı oluşturun'),
          text: tr('Bankadan soruları elle ya da zorluk oranına göre otomatik seçin; A–H kitapçıklarını, cevap anahtarını ve optik okunabilir sınavı tek adımda hazırlayın.'),
          actions: [
            FilledButton.icon(
              onPressed: bank.questions.isEmpty ? null : () => BookletWizardScreen.open(context),
              icon: const Icon(Icons.auto_stories_rounded),
              label: Text(tr('Yeni kitapçık')),
            ),
          ],
        ),
        if (bank.questions.isEmpty)
          Center(child: Text(tr('Önce bankaya soru ekleyin.'), style: TextStyle(color: t.colorScheme.onSurface.withValues(alpha: 0.6)))),
      ]);
    }
    return SelectionKeys<String>(
      sel: sel,
      all: () => order,
      onDelete: () => _delete(sel.picked),
      bar: SelectionBar<String>(
          sel: sel, all: order, label: (n) => tr('{0} kitapçık seçildi', [n]), onDelete: () => _delete(sel.picked), margin: EdgeInsets.zero),
      child: Column(children: [
      if (!sel.active)
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Align(alignment: AlignmentDirectional.centerEnd, child: SelectButton(sel, label: tr('Seç ve sil'))),
        ),
      Expanded(child: ChunkedList(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
      itemCount: list.length,
      minItemWidth: 400,
      itemBuilder: (context, i) {
        final b = list[i];
        final picked = sel.has(b.id);
        final qs = [for (final id in b.questionIds) ?bank.questionById(id)];
        final diff = [for (final d in Difficulty.values) qs.where((q) => q.difficulty == d).length];
        final exams = b.examIds.where((id) => store.examById(id) != null).length;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: selectedShape(picked),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => sel.tap(b.id, order, () => BookletWizardScreen.open(context, booklet: b)),
            onLongPress: () => sel.longPress(b.id),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                if (sel.active) ...[SelectCheck(picked), const SizedBox(width: 12)],
                Container(
                  width: 54,
                  height: 68,
                  decoration: BoxDecoration(gradient: inkGradient, borderRadius: BorderRadius.circular(8)),
                  alignment: Alignment.center,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(b.options.bookletCount > 1 ? 'A–${letter(b.options.bookletCount - 1)}' : 'A',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                    Text('${qs.length}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                  ]),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(b.name.isEmpty ? tr('Adsız kitapçık') : b.name, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(
                      tr('{0} soru · {1} kitapçık · {2}', [qs.length, b.options.bookletCount, dmy(b.updated)]),
                      style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurface.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(height: 8),
                    DifficultyBar(counts: diff, height: 7),
                    if (exams > 0) ...[
                      const SizedBox(height: 8),
                      Pill(tr('{0} sınıfta sınav yapıldı', [exams]), icon: Icons.fact_check_outlined),
                    ],
                  ]),
                ),
                PopupMenuButton<String>(
                  onSelected: (v) {
                    if (v == 'copy') {
                      final now = DateTime.now();
                      bank.upsertBooklet(Booklet(
                        id: BankStore.newId('k'),
                        name: tr('{0} (kopya)', [b.name]),
                        questionIds: b.questionIds,
                        options: b.options,
                        created: now,
                        updated: now,
                      ));
                    }
                    if (v == 'select') sel.start(b.id);
                    if (v == 'race') RaceScreen.open(context, questionIds: b.questionIds, title: b.name);
                    if (v == 'delete') _delete([b.id]);
                  },
                  itemBuilder: (_) => [
                    if (b.questionIds.isNotEmpty) PopupMenuItem(value: 'race', child: Text(tr('Bu kitapçıkla yarışma başlat'))),
                    PopupMenuItem(value: 'copy', child: Text(tr('Kopyasını oluştur'))),
                    PopupMenuItem(value: 'select', child: Text(tr('Seç'))),
                    PopupMenuItem(value: 'delete', child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral))),
                  ],
                ),
              ]),
            ),
          ),
        );
      },
    )),
    ]),
    );
  }
}

/// Kolay / orta / zor oranı çubuğu.
class DifficultyBar extends StatelessWidget {
  final List<int> counts;
  final double height;
  const DifficultyBar({super.key, required this.counts, this.height = 10});

  @override
  Widget build(BuildContext context) {
    final total = counts.fold(0, (a, b) => a + b);
    if (total == 0) {
      return Container(height: height, decoration: BoxDecoration(color: NColors.gray.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(height)));
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final d in Difficulty.values)
            if (counts[d.index] > 0) Expanded(flex: counts[d.index], child: ColoredBox(color: difficultyColor(d))),
        ]),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String other) => trim().isEmpty ? other : this;
}

/// Notlar sekmesinde seçim modunun üst şeridi: kaç not seçili, Tümünü seç.
class _NoteSelectHead extends StatelessWidget {
  final MultiSelect<String> sel;
  final List<String> order;
  const _NoteSelectHead({required this.sel, required this.order});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final everything = sel.allOf(order);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Material(
        color: NColors.emerald.withValues(alpha: dark ? 0.18 : 0.10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: NColors.emerald.withValues(alpha: 0.45)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(2, 2, 6, 2),
          child: Row(children: [
            IconButton(tooltip: tr('Seçimi kapat (Esc)'), onPressed: sel.end, icon: const Icon(Icons.close_rounded)),
            Expanded(
              child: Text(
                sel.isEmpty ? tr('Notlara dokunarak seçin') : tr('{0} not seçildi', [sel.count]),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w800, color: t.colorScheme.onSurface),
              ),
            ),
            TextButton.icon(
              onPressed: order.isEmpty ? null : () => sel.toggleAll(order),
              icon: Icon(everything ? Icons.deselect_rounded : Icons.select_all_rounded, size: 20),
              label: Text(everything ? tr('Seçimi kaldır') : tr('Tümünü seç')),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Seçim modunda süzgeç çipleri yerine: "Tümünü seç · 10", "PDF · 10"…
/// Bir çipe dokunmak o gruptaki notların hepsini seçer (ya da bırakır).
class _NoteSelectChips extends StatelessWidget {
  final MultiSelect<String> sel;
  final List<BankNote> list;
  const _NoteSelectChips({required this.sel, required this.list});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final all = [for (final n in list) n.id];
    final types = [
      for (final o in NoteOrigin.values)
        if (list.any((n) => n.type == o)) o,
    ];
    final label = TextStyle(color: t.colorScheme.onSurface, fontWeight: FontWeight.w700);
    return ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), children: [
      FilterChip(
        avatar: Icon(sel.allOf(all) ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded, size: 18, color: NColors.emerald),
        showCheckmark: false,
        label: Text(tr('Tümünü seç · {0}', [all.length])),
        labelStyle: label,
        selected: sel.allOf(all),
        selectedColor: NColors.emerald.withValues(alpha: 0.22),
        onSelected: (_) => sel.toggleAll(all),
      ),
      if (types.length > 1)
        for (final o in types) ...[
          const SizedBox(width: 6),
          Builder(builder: (context) {
            final ids = [for (final n in list) if (n.type == o) n.id];
            final on = sel.allOf(ids);
            return FilterChip(
              avatar: Icon(on ? Icons.check_box_rounded : originIcon(o), size: 18, color: on ? NColors.emerald : originColor(o)),
              showCheckmark: false,
              tooltip: tr('{0} notlarının hepsini seç', [o.label]),
              label: Text('${o.label} · ${ids.length}'),
              labelStyle: label,
              selected: on,
              selectedColor: originColor(o).withValues(alpha: 0.2),
              onSelected: (_) => sel.toggleAll(ids),
            );
          }),
        ],
    ]);
  }
}

/// Seçili notlarla yapılacaklar: altta yüzen şerit. En üstte büyük
/// "Soru oluştur" düğmesi, altında kitapçık, sınav, sunum, PDF, taşı, sil…
class _NoteActionBar extends StatelessWidget {
  final int count;
  final bool archived;
  final ValueChanged<String> onAction;
  const _NoteActionBar({required this.count, required this.archived, required this.onAction});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final none = count == 0;
    final one = count == 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            backgroundColor: NColors.buttonBg(dark),
            foregroundColor: NColors.onGreen,
          ),
          onPressed: none ? null : () => onAction('questions'),
          icon: const Icon(Icons.auto_awesome_rounded),
          label: Text(none
              ? tr('Soru oluşturmak için not seçin')
              : one
                  ? tr('Seçili nottan soru oluştur')
                  : tr('Seçili {0} nottan soru oluştur', [count])),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: [
            _BarAction(Icons.auto_stories_rounded, tr('Kitapçık / sınav'), none ? null : () => onAction('booklet')),
            if (one) ...[
              _BarAction(Icons.route_rounded, tr('Konudan sınava'), () => onAction('exam')),
              _BarAction(Icons.slideshow_outlined, tr('Sunum'), () => onAction('slides')),
              _BarAction(Icons.content_cut_rounded, tr('Soruları ayıkla'), () => onAction('extract')),
            ],
            _BarAction(Icons.picture_as_pdf_outlined, tr('PDF föy'), none ? null : () => onAction('pdf')),
            _BarAction(Icons.drive_file_move_outline, tr('Klasöre taşı'), none ? null : () => onAction('move')),
            _BarAction(archived ? Icons.unarchive_outlined : Icons.inventory_2_outlined, archived ? tr('Arşivden çıkar') : tr('Arşive kaldır'),
                none ? null : () => onAction('archive')),
            _BarAction(Icons.ios_share_rounded, tr('Paylaş'), none ? null : () => onAction('share')),
            _BarAction(Icons.delete_outline_rounded, tr('Sil'), none ? null : () => onAction('delete'), color: NColors.coral),
          ]),
        ),
      ]),
    );
  }
}

class _BarAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? color;
  const _BarAction(this.icon, this.label, this.onTap, {this.color});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = onTap == null ? t.colorScheme.onSurface.withValues(alpha: 0.35) : (color ?? t.colorScheme.onSurface);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 72),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 22, color: c),
            const SizedBox(height: 3),
            Text(label, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: c)),
          ]),
        ),
      ),
    );
  }
}
