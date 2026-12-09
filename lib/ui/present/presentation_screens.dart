// Ders sunumu ekranları: belgeden sunum hazırlama, şablon seçme, slaytları
// düzenleme, sunma (tam ekran, sunan görünümü) ve dışa aktarma (PDF,
// PowerPoint, görseller).

import 'dart:async';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../bank/ai_questions.dart';
import '../../bank/bank_models.dart';
import '../../bank/bank_store.dart';
import '../../bank/presentation.dart';
import '../../core/fonts.dart';
import '../../core/pro.dart' show ProFeature;
import '../../l10n/l10n.dart';
import '../../main.dart' show StoreScope;
import '../../reports/presentation_export.dart';
import '../bank/image_tools.dart' show pickBankImage;
import '../bank/note_original.dart' show notePageImages;
import '../bank/section_select.dart';
import '../common_exam_ui.dart' show saveOrShareBytes;
import '../font_settings.dart' show FontPicker, prepareFont;
import '../pro_screen.dart' show ProBadge, requirePro;
import '../race_screen.dart';
import '../theme.dart';
import '../widgets.dart';
import 'slide_theme.dart';
import 'slide_view.dart';
import '../sheet.dart';

BankStore get _bank => BankStore.instance;
Uint8List? _img(String? id) => _bank.imageBytes(id);

/// Sunumun önizleme kartı (listelerde ve seçicilerde).
class DeckThumb extends StatelessWidget {
  final Deck deck;
  final DeckSlide? slide;
  final int number;
  final double radius;
  const DeckThumb({super.key, required this.deck, this.slide, this.number = 1, this.radius = 12});

  @override
  Widget build(BuildContext context) {
    final vis = deck.visible;
    final s = slide ?? (vis.isEmpty ? const DeckSlide(kind: SlideKind.cover) : vis.first);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: IgnorePointer(
        child: SlideView(deck: deck, slide: s, number: number, total: vis.length, theme: SlideView.themeOf(deck), image: _img),
      ),
    );
  }
}

// ———————————————————————————— Hazırlama

class DeckSetupScreen extends StatefulWidget {
  final BankNote note;
  const DeckSetupScreen({super.key, required this.note});

  static Future<void> open(BuildContext context, BankNote n) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DeckSetupScreen(note: n)));

  @override
  State<DeckSetupScreen> createState() => _DeckSetupScreenState();
}

class _DeckSetupScreenState extends State<DeckSetupScreen> {
  bool _ai = true;
  DeckStyle _style = DeckStyle.hap;
  double _count = 12;
  double _questions = 2;
  bool _notes = true;
  bool _kids = false;
  bool _academic = true;
  String _theme = 'ferah';
  final _audience = TextEditingController();
  bool _busy = false;
  String? _error;

  /// Yapay zekâ yolu hata verdiyse ve belgede yazı varsa internetsiz yol önerilir.
  bool _offerOffline = false;

  BankNote get n => widget.note;

  /// Belgenin bölümleri (bölünmüş belgede parçalar, tek notta başlıklar).
  late final List<(String, BankNote)> _units = _bank.noteUnits(n);
  late final bool _splitDoc = _bank.docParts(n).length >= 2;

  /// Sunum belgenin tamamından mı, seçilen bölümlerden mi.
  late bool _whole = !_splitDoc;
  late Set<int> _sel = {if (_splitDoc) _units.indexWhere((u) => u.$2.id == n.id)}..remove(-1);

  bool get _hasUnits => _units.length >= 2;

  /// Belgenin adı (bölünmüş belgede bölüm adı olmadan).
  String get _docName => _splitDoc ? (n.docSection?.$1 ?? n.displayTitle) : n.displayTitle;

  List<int> get _chosen => !_hasUnits || _whole ? [for (var i = 0; i < _units.length; i++) i] : ([..._sel]..sort());

  /// Sunumun hazırlanacağı metin: tamamı ya da seçilen bölümler, belge sırasıyla.
  BankNote get src {
    if (!_hasUnits) return n;
    final idx = _chosen;
    if (idx.length == _units.length) return _splitDoc ? _bank.wholeOf([for (final u in _units) u.$2]) : n;
    final title = idx.length == 1
        ? '$_docName · ${_units[idx.first].$1}'
        : tr('{0} · {1}–{2}. bölümler', [_docName, idx.first + 1, idx.last + 1]);
    return _bank.joinUnits(n, [for (final i in idx) _units[i].$2], title: title).copyWith(title: title);
  }

  /// Bu belgeye bağlı, çoktan seçmeli bankadaki sorular (internetsiz yolda kontrol sorusu olur).
  List<BankQuestion> get _noteQuestions {
    final ids = _splitDoc ? {for (final i in _chosen) _units[i].$2.id} : {n.id};
    return [
      for (final q in _bank.questions)
        if (ids.contains(q.noteId) && q.type == QuestionType.multiple && q.correct.length == 1 && q.choices.length >= 2 && q.correct.first < 5) q,
    ];
  }

  @override
  void dispose() {
    _audience.dispose();
    super.dispose();
  }

  /// İnternetsiz ("Başlıklardan") sunum: belgenin başlık ve maddeleri + bankadaki kontrol soruları.
  List<DeckSlide> _offlineSlides(DeckOptions o) {
    final content = slidesFromText(src.body, o: o);
    // Kontrol soruları: bu belgeden bankaya eklenmiş sorular.
    final qs = _noteQuestions.take(o.questions).toList();
    if (qs.isNotEmpty) {
      final at = content.isNotEmpty && content.last.kind == SlideKind.summary ? content.length - 1 : content.length;
      content.insertAll(at, [
        for (final q in qs)
          DeckSlide(
            kind: SlideKind.question,
            title: tr('Kontrol sorusu'),
            text: q.text,
            choices: q.choices.take(5).toList(),
            answer: q.correct.first,
            explanation: q.solution,
          ),
      ]);
    }
    if (content.isEmpty) {
      throw AiException(tr('Bu belgede sunuma dönüşecek yazı bulunamadı. Taranmış belgeler için "Yapay zekâyla" yolunu seçin.'));
    }
    return content;
  }

  Future<void> _make() async {
    if (_busy) return;
    if (_hasUnits && !_whole && _sel.isEmpty) {
      setState(() => _error = tr('Sunum için en az bir bölüm seçin.'));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _offerOffline = false;
    });
    final o = DeckOptions(
      style: _style,
      count: _count.round(),
      questions: _questions.round(),
      notes: _notes,
      kids: _kids,
      academic: _academic && !_kids,
      audience: _audience.text.trim(),
    );
    final src = this.src;
    try {
      var title = src.displayTitle;
      var subtitle = [n.subject, n.grade, n.topic].where((s) => s.trim().isNotEmpty).join(' · ');
      List<DeckSlide> content;
      String? fellBack;
      if (_ai) {
        final store = StoreScope.of(context);
        final tier = AiUsage.tierOf(store);
        final usage = AiUsage.instance;
        await usage.load();
        if (!mounted) return;
        if (!usage.consent) {
          final ok = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(tr('Yapay zekâyla sunum')),
              content: Text(
                tr('Belgenin yazısı ve en fazla 6 sayfası sunum hazırlamak için Netice sunucusuna gönderilir; orada saklanmaz. Öğrenci bilgisi gönderilmez.'),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
                FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kabul ediyorum'))),
              ],
            ),
          );
          if (ok != true) return;
          usage.giveConsent();
        }
        // Yazısı az olan (taranmış PDF) belgede orijinalin ilk sayfaları da gönderilir;
        // fotoğraf notlarının görselleri generateAiDeck içinde eklenir.
        final pages = src.body.trim().length < 400 ? await notePageImages(n) : const <Uint8List>[];
        if (!mounted) return;
        try {
          final d = await generateAiDeck(src, o, usage: usage, tier: tier, pageImages: pages);
          if (d.title.isNotEmpty) title = d.title;
          if (d.subtitle.isNotEmpty) subtitle = d.subtitle;
          content = d.slides;
          if (content.isEmpty) {
            throw AiServiceException(d.problem.isNotEmpty ? d.problem : tr('Sunum hazırlanamadı. Biraz sonra yeniden deneyin.'));
          }
        } on AiServiceException catch (e) {
          // Hizmet yanıt vermediyse ve belgede yazı varsa sunumu yine de başlıklardan hazırla.
          try {
            content = _offlineSlides(o);
          } on AiException {
            throw e;
          }
          fellBack = e.message;
        }
      } else {
        content = _offlineSlides(o);
      }
      if (!mounted) return;
      final store = StoreScope.of(context);
      final logo = _bank.logos.isNotEmpty && store.isPro ? DeckLogo.institution : DeckLogo.netice;
      final d = newDeck(
        name: title,
        subtitle: subtitle,
        author: store.school.name,
        noteId: n.id,
        content: content,
        themeId: _theme,
        logo: logo,
        logoId: logo == DeckLogo.institution ? (_bank.defaultLogoId ?? _bank.logos.first.imageId) : null,
      );
      _bank.upsertDeck(d);
      if (fellBack != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 8),
            content: Text('${tr('Yapay zekâ hizmeti şu an yanıt vermedi; sunum belgenin başlıklarından hazırlandı.')}\n$fellBack'),
          ),
        );
      }
      await Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => DeckEditorScreen(deckId: d.id)));
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _offerOffline = _ai && this.src.body.trim().length >= 40;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.65);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final noteQs = _noteQuestions.length;
    final preview = Deck(
      id: 'p',
      name: n.displayTitle,
      subtitle: [n.subject, n.grade].where((s) => s.isNotEmpty).join(' · '),
      themeId: _theme,
      created: DateTime(2026),
      updated: DateTime(2026),
      slides: const [DeckSlide(kind: SlideKind.cover)],
    );

    Widget head(String s) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Text(s, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
    );
    Widget way(bool ai, IconData icon, String title, String sub) {
      final on = _ai == ai;
      return Expanded(
        child: Card(
          margin: const EdgeInsets.all(4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: on ? NColors.emerald : t.colorScheme.outlineVariant, width: on ? 2 : 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => setState(() => _ai = ai),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: on ? NColors.emerald : muted),
                      const Spacer(),
                      if (on) const Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 20),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(sub, style: TextStyle(fontSize: 12.5, color: muted)),
                ],
              ),
            ),
          ),
        ),
      );
    }

    Widget scope(bool whole, IconData icon, String title, String sub) {
      final on = _whole == whole;
      return Expanded(
        child: Card(
          margin: const EdgeInsets.all(4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: on ? NColors.emerald : t.colorScheme.outlineVariant, width: on ? 2 : 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => setState(() => _whole = whole),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(icon, color: on ? NColors.emerald : muted),
                  const Spacer(),
                  if (on) const Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 20),
                ]),
                const SizedBox(height: 10),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(sub, style: TextStyle(fontSize: 12.5, color: muted)),
              ]),
            ),
          ),
        ),
      );
    }

    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_hasUnits) ...[
          head(tr('Sunum neyi kapsasın?')),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              scope(true, Icons.description_outlined, tr('Belgenin tamamı'), tr('{0} bölümün hepsi tek sunumda.', [_units.length])),
              scope(false, Icons.checklist_rounded, tr('Seçtiğim bölümler'),
                  _sel.isEmpty ? tr('Bir ya da birkaç bölüm, bir aralık…') : tr('{0} bölüm seçili', [_sel.length])),
            ]),
          ),
          if (!_whole)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: SectionSelector(
                titles: [for (final u in _units) u.$1],
                details: [for (final u in _units) tr('{0} karakter', [u.$2.body.length])],
                selected: _sel,
                onChanged: (s) => setState(() {
                  _sel = s;
                  _error = null;
                }),
              ),
            ),
        ],
        head(tr('Nasıl hazırlansın?')),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            way(
              true,
              Icons.auto_awesome_rounded,
              tr('Yapay zekâyla'),
              tr('Belgenin en can alıcı yerlerini seçer, hap bilgi ve özet yazar. İnternet gerekir; 5 slayt 1 soru hakkı.'),
            ),
            way(
              false,
              Icons.format_list_bulleted_rounded,
              tr('Başlıklardan (internetsiz)'),
              tr('Belgedeki başlıklar, maddeler, tanımlar ve sayılar cihazda slayta dönüşür.'),
            ),
          ],
        ),
        head(tr('Sunum biçimi')),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in DeckStyle.values)
              ChoiceChip(
                avatar: Icon(switch (s) {
                  DeckStyle.hap => Icons.bolt_rounded,
                  DeckStyle.ozet => Icons.summarize_outlined,
                  DeckStyle.anlatim => Icons.co_present_outlined,
                  DeckStyle.tekrar => Icons.replay_rounded,
                }, size: 18),
                label: Text(s.label),
                selected: _style == s,
                onSelected: (_) => setState(() => _style = s),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
          child: Text(_style.hint, style: TextStyle(color: muted, fontSize: 13)),
        ),
        head(tr('Anlatım dili')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ChoiceChip(
            avatar: const Icon(Icons.school_outlined, size: 18),
            label: Text(tr('Akademik ve profesyonel')),
            selected: _academic && !_kids,
            onSelected: _kids ? null : (_) => setState(() => _academic = true),
          ),
          ChoiceChip(
            avatar: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
            label: Text(tr('Sade ve anlaşılır')),
            selected: !_academic || _kids,
            onSelected: _kids ? null : (_) => setState(() => _academic = false),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
          child: Text(
            _kids
                ? tr('Çocuklara uygun dil açıkken sunum çok sade yazılır.')
                : _academic
                ? tr('Resmî, nesnel ve terim yerinde kullanılan bir dil; kanun ve yönetmeliklerde madde numaralarıyla.')
                : tr('Günlük, kısa ve kolay anlaşılır cümleler.'),
            style: TextStyle(color: muted, fontSize: 12.5),
          ),
        ),
        head(tr('Slayt sayısı: {0}', [_count.round()])),
        Slider(
          value: _count,
          min: DeckOptions.minCount.toDouble(),
          max: DeckOptions.maxCount.toDouble(),
          divisions: DeckOptions.maxCount - DeckOptions.minCount,
          label: '${_count.round()}',
          onChanged: (v) => setState(() => _count = v),
        ),
        head(tr('Kontrol sorusu: {0}', [_questions.round()])),
        Slider(
          value: _questions,
          max: DeckOptions.maxQuestions.toDouble(),
          divisions: DeckOptions.maxQuestions,
          label: '${_questions.round()}',
          onChanged: (v) => setState(() => _questions = v),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            _ai
                ? tr('Sorular sunumun içine, ilgili konudan sonra yerleşir. Sunarken cevabı tek dokunuşla açarsınız ya da yarışmaya çevirirsiniz.')
                : noteQs == 0
                ? tr('İnternetsiz yolda kontrol soruları bu belgeden bankaya eklenmiş sorulardan gelir; henüz yok.')
                : tr('Bu belgeden bankaya eklenmiş {0} soru var; kontrol sorusu olarak kullanılır.', [noteQs]),
            style: TextStyle(color: muted, fontSize: 12.5),
          ),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          value: _notes,
          onChanged: _ai ? (v) => setState(() => _notes = v) : null,
          title: Text(tr('Sunan notları yazılsın')),
          subtitle: Text(tr('Her slayt için ne anlatacağınız; sunarken yalnız sizin ekranınızda görünür.')),
        ),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          value: _kids,
          onChanged: _ai ? (v) => setState(() => _kids = v) : null,
          title: Text(tr('Çocuklara uygun dil')),
          subtitle: Text(tr('İlkokul için kısa satırlar ve çok basit kelimeler.')),
        ),
        if (_ai)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
            child: TextField(
              controller: _audience,
              decoration: InputDecoration(
                labelText: tr('Dinleyiciler (isteğe bağlı)'),
                hintText: tr('ör. 9. sınıf, polis akademisi 1. sınıf, yetişkin kursiyerler'),
              ),
            ),
          ),
      ],
    );

    final themeBox = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        head(tr('Şablon')),
        DeckThumb(deck: preview, radius: 14),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(SlideTheme.byId(_theme).name, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            TextButton.icon(
              onPressed: () async {
                final id = await pickSlideTheme(context, preview);
                if (id != null) setState(() => _theme = id);
              },
              icon: const Icon(Icons.palette_outlined),
              label: Text(tr('Şablonları gör ({0})', [SlideTheme.all.length])),
            ),
          ],
        ),
        SizedBox(
          height: 74,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final th in SlideTheme.all)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => setState(() => _theme = th.id),
                    child: Container(
                      width: 112,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _theme == th.id ? NColors.emerald : Colors.transparent, width: 2.5),
                      ),
                      child: DeckThumb(
                        deck: Deck(id: 'p', name: preview.name, themeId: th.id, created: preview.created, updated: preview.updated),
                        radius: 7,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(tr('Renk, yazı tipi, logo ve slayt oranı sunum hazırlandıktan sonra da değişir.'), style: TextStyle(color: muted, fontSize: 12.5)),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(title: Text(tr('Sunum hazırla'))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                      leading: const Icon(Icons.description_outlined),
                      title: Text(_hasUnits ? _docName : n.displayTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Text(
                        tr('Sunum bu belgenin en önemli yerlerinden hazırlanır: hap bilgiler, tanımlar, karşılaştırmalar, sayılar, uyarılar ve özet.'),
                      ),
                    ),
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 6, child: form),
                          const SizedBox(width: 28),
                          Expanded(flex: 5, child: themeBox),
                        ],
                      )
                    else ...[
                      form,
                      themeBox,
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hata, uzun sayfanın en altında gözden kaçmasın diye düğmenin hemen üstünde görünür.
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: NColors.readable(NColors.coral, dark: Theme.of(context).brightness == Brightness.dark),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              // Hak dolduysa ya da hizmet yanıt vermediyse sunum yine de internetsiz hazırlanabilir.
              if (_error != null && _offerOffline)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                    onPressed: _busy
                        ? null
                        : () {
                            setState(() => _ai = false);
                            _make();
                          },
                    icon: const Icon(Icons.format_list_bulleted_rounded),
                    label: Text(tr('Başlıklardan (internetsiz)')),
                  ),
                ),
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
                onPressed: _busy ? null : _make,
                icon: _busy
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white))
                    : const Icon(Icons.slideshow_rounded),
                label: Text(_busy ? tr('Sunum hazırlanıyor…') : tr('Sunumu hazırla')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Şablon seçici: tüm şablonlar, kullanım süzgeciyle; sunumun kapağı her şablonda gösterilir.
Future<String?> pickSlideTheme(BuildContext context, Deck deck) => showSheet<String>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (ctx) => _ThemeSheet(deck: deck),
);

class _ThemeSheet extends StatefulWidget {
  final Deck deck;
  const _ThemeSheet({required this.deck});
  @override
  State<_ThemeSheet> createState() => _ThemeSheetState();
}

class _ThemeSheetState extends State<_ThemeSheet> {
  SlideUse? _use;
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 1200
        ? 4
        : w >= 800
        ? 3
        : 2;
    final list = [
      for (final th in SlideTheme.all)
        if (_use == null || th.uses.contains(_use)) th,
    ];
    final cover = widget.deck.slides.isEmpty ? const DeckSlide(kind: SlideKind.cover) : widget.deck.slides.first;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.86,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(tr('Şablon seçin'), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                ),
                Text(tr('{0} şablon', [list.length])),
              ],
            ),
          ),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(label: Text(tr('Tümü')), selected: _use == null, onSelected: (_) => setState(() => _use = null)),
                ),
                for (final u in SlideUse.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(label: Text(u.label), selected: _use == u, onSelected: (_) => setState(() => _use = u)),
                  ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cols, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: 1.24),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final th = list[i];
                final on = th.id == widget.deck.themeId;
                final d = widget.deck.copyWith(themeId: th.id, clearAccent: true, font: '');
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => Navigator.pop(context, th.id),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: on ? NColors.emerald : Colors.transparent, width: 3),
                        ),
                        child: DeckThumb(deck: d, slide: cover, radius: 10),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(th.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          ),
                          if (on) const Icon(Icons.check_circle_rounded, color: NColors.emerald, size: 18),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ———————————————————————————— Düzenleyici

class DeckEditorScreen extends StatefulWidget {
  final String deckId;
  const DeckEditorScreen({super.key, required this.deckId});

  static Future<void> open(BuildContext context, String id) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DeckEditorScreen(deckId: id)));

  @override
  State<DeckEditorScreen> createState() => _DeckEditorScreenState();
}

class _DeckEditorScreenState extends State<DeckEditorScreen> {
  int _sel = 0;

  Deck? get deck => _bank.deckById(widget.deckId);

  void _save(Deck d) => _bank.upsertDeck(d.copyWith());

  void _setSlides(List<DeckSlide> s) => _save(deck!.copyWith(slides: s));

  Future<void> _editSlide(int i) async {
    final d = deck!;
    final r = await Navigator.of(context).push<DeckSlide>(
      MaterialPageRoute(
        builder: (_) => SlideEditScreen(deck: d, index: i),
      ),
    );
    if (r == null) return;
    final list = [...deck!.slides]..[i] = r;
    _setSlides(list);
  }

  Future<void> _addSlide() async {
    final kind = await showSheet<SlideKind>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(tr('Slayt ekle'), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              for (final k in SlideKind.values)
                if (k != SlideKind.cover) ListTile(leading: Icon(slideKindIcon(k)), title: Text(k.label), onTap: () => Navigator.pop(ctx, k)),
            ],
          ),
        ),
      ),
    );
    if (kind == null) return;
    final d = deck!;
    final at = (_sel + 1).clamp(1, d.slides.length);
    final s = DeckSlide(
      kind: kind,
      title: switch (kind) {
        SlideKind.keyFact => tr('Hap bilgi'),
        SlideKind.remember => tr('Unutma!'),
        SlideKind.summary => tr('Özet'),
        SlideKind.question => tr('Kontrol sorusu'),
        _ => '',
      },
    );
    _setSlides([...d.slides]..insert(at, s));
    setState(() => _sel = at);
    await _editSlide(at);
  }

  void _slideMenu(int i, String v) {
    final d = deck!;
    final list = [...d.slides];
    switch (v) {
      case 'edit':
        _editSlide(i);
      case 'dup':
        list.insert(i + 1, list[i].copyWith());
        _setSlides(list);
      case 'hide':
        list[i] = list[i].copyWith(hidden: !list[i].hidden);
        _setSlides(list);
      case 'up':
        if (i > 0) {
          list.insert(i - 1, list.removeAt(i));
          _setSlides(list);
          setState(() => _sel = i - 1);
        }
      case 'down':
        if (i < list.length - 1) {
          list.insert(i + 1, list.removeAt(i));
          _setSlides(list);
          setState(() => _sel = i + 1);
        }
      case 'delete':
        final removed = list.removeAt(i);
        _setSlides(list);
        setState(() => _sel = _sel.clamp(0, list.length - 1));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(tr('Slayt silindi.')),
            persist: false, // "Geri al" düğmesi olsa da birkaç saniye sonra kaybolsun.
            action: SnackBarAction(label: tr('Geri al'), onPressed: () => _setSlides([...deck!.slides]..insert(i.clamp(0, deck!.slides.length), removed))),
          ),
        );
    }
  }

  Future<void> _rename() async {
    final d = deck!;
    final c = TextEditingController(text: d.name);
    final r = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Sunumun adı')),
        content: TextField(controller: c, autofocus: true, onSubmitted: (v) => Navigator.pop(ctx, v)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (r != null && r.trim().isNotEmpty) _save(d.copyWith(name: r.trim()));
  }

  Future<void> _race() async {
    final d = deck!;
    final qs = [
      for (final s in d.visible)
        if (s.kind == SlideKind.question && s.answer >= 0 && s.answer < s.choices.length && s.choices.length >= 2) s,
    ];
    if (qs.isEmpty) {
      toast(context, tr('Bu sunumda kontrol sorusu yok. Önce "Kontrol sorusu" slaytı ekleyin.'));
      return;
    }
    final note = _bank.noteById(d.noteId);
    final now = DateTime.now();
    // Aynı soru bankada zaten varsa (sunumdan daha önce yarışma kurulduysa) yeniden eklenmez.
    String key(String text, List<String> choices, int answer) => [text.trim(), ...choices.map((c) => c.trim()), '$answer'].join('\u0001');
    final have = <String, BankQuestion>{
      for (final q in _bank.questions)
        if (q.type == QuestionType.multiple && q.correct.length == 1) key(q.text, q.choices, q.correct.first): q,
    };
    final reuse = <BankQuestion>[];
    final fresh = <BankQuestion>[];
    for (final s in qs) {
      final text = stripEmphasis(s.text);
      final choices = [for (final c in s.choices) stripEmphasis(c)];
      final old = have[key(text, choices, s.answer)];
      if (old != null) {
        reuse.add(old);
        continue;
      }
      fresh.add(
        BankQuestion(
          id: BankStore.newId('q'),
          subject: note?.subject ?? '',
          grade: note?.grade ?? '',
          topic: note?.topic ?? '',
          type: QuestionType.multiple,
          text: stripEmphasis(s.text),
          choices: [for (final c in s.choices) stripEmphasis(c)],
          choiceCount: s.choices.length,
          correct: {s.answer},
          solution: s.explanation,
          noteId: note?.id,
          tags: [tr('sunum')],
          source: d.name,
          created: now,
          updated: now,
        ),
      );
    }
    if (fresh.isNotEmpty) _bank.addQuestions(fresh);
    final ids = {
      for (final q in [...reuse, ...fresh]) q.id,
    };
    await RaceScreen.open(context, questionIds: [...ids], title: d.name);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _bank,
      builder: (context, _) {
        final d = deck;
        if (d == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(tr('Sunum bulunamadı.'))),
          );
        }
        final wide = MediaQuery.sizeOf(context).width >= 900;
        _sel = _sel.clamp(0, d.slides.length - 1);
        final vis = d.visible;
        int numberOf(DeckSlide s) => vis.indexOf(s) + 1;

        Widget tile(int i, {bool compact = false}) {
          final s = d.slides[i];
          final on = i == _sel;
          return Padding(
            key: ValueKey('s$i${s.hashCode}'),
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 26,
                  child: Text(
                    '${i + 1}',
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => wide ? setState(() => _sel = i) : _editSlide(i),
                    onDoubleTap: () => _editSlide(i),
                    child: Opacity(
                      opacity: s.hidden ? 0.35 : 1,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: on && wide ? NColors.emerald : Colors.transparent, width: 2.5),
                        ),
                        child: Stack(
                          children: [
                            DeckThumb(deck: d, slide: s, number: s.hidden ? 0 : numberOf(s), radius: 9),
                            if (s.hidden) const Positioned(right: 6, top: 6, child: Icon(Icons.visibility_off_rounded, size: 18)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: tr('Seçenekler'),
                  onSelected: (v) => _slideMenu(i, v),
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'edit', child: Text(tr('Düzenle'))),
                    PopupMenuItem(value: 'dup', child: Text(tr('Çoğalt'))),
                    PopupMenuItem(value: 'hide', child: Text(s.hidden ? tr('Göster') : tr('Gizle'))),
                    if (i > 0) PopupMenuItem(value: 'up', child: Text(tr('Yukarı taşı'))),
                    if (i < d.slides.length - 1) PopupMenuItem(value: 'down', child: Text(tr('Aşağı taşı'))),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral)),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        final list = ReorderableListView.builder(
          buildDefaultDragHandles: true,
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: d.slides.length,
          onReorderItem: (a, b) {
            final l = [...d.slides];
            l.insert(b, l.removeAt(a));
            _setSlides(l);
            setState(() => _sel = b);
          },
          itemBuilder: (_, i) => tile(i),
        );

        final current = d.slides.isEmpty ? null : d.slides[_sel];
        return Scaffold(
          appBar: AppBar(
            title: InkWell(
              onTap: _rename,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(tr('{0} slayt · {1}', [vis.length, SlideTheme.byId(d.themeId).name]), style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            actions: [
              IconButton(tooltip: tr('Tasarım'), icon: const Icon(Icons.palette_outlined), onPressed: () => showDeckDesign(context, d.id)),
              IconButton(tooltip: tr('Dışa aktar'), icon: const Icon(Icons.ios_share_rounded), onPressed: () => showDeckExport(context, d)),
              PopupMenuButton<String>(
                tooltip: tr('Diğer'),
                onSelected: (v) {
                  switch (v) {
                    case 'race':
                      _race();
                    case 'rename':
                      _rename();
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'race',
                    child: ListTile(leading: const Icon(Icons.emoji_events_outlined), title: Text(tr('Kontrol sorularıyla yarışma başlat'))),
                  ),
                  PopupMenuItem(
                    value: 'rename',
                    child: ListTile(leading: const Icon(Icons.edit_outlined), title: Text(tr('Adını değiştir'))),
                  ),
                ],
              ),
              const SizedBox(width: 6),
            ],
          ),
          floatingActionButton: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton.extended(heroTag: 'deck-add', onPressed: _addSlide, icon: const Icon(Icons.add_rounded), label: Text(tr('Slayt ekle'))),
              const SizedBox(width: 12),
              FloatingActionButton.extended(
                heroTag: 'deck-play',
                backgroundColor: NColors.buttonBg(Theme.of(context).brightness == Brightness.dark),
                foregroundColor: Colors.white,
                onPressed: vis.isEmpty ? null : () => DeckPresentScreen.open(context, d, start: current == null || current.hidden ? 0 : vis.indexOf(current)),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(tr('Sun')),
              ),
            ],
          ),
          body: !wide || current == null
              ? list
              : Row(
                  children: [
                    SizedBox(width: 300, child: list),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(28, 24, 28, 120),
                        children: [
                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1000),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 30, offset: const Offset(0, 12))],
                                    ),
                                    child: DeckThumb(deck: d, slide: current, number: numberOf(current), radius: 16),
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    children: [
                                      Chip(avatar: Icon(slideKindIcon(current.kind), size: 18), label: Text(current.kind.label)),
                                      const Spacer(),
                                      FilledButton.tonalIcon(
                                        onPressed: () => _editSlide(_sel),
                                        icon: const Icon(Icons.edit_outlined),
                                        label: Text(tr('Bu slaytı düzenle')),
                                      ),
                                    ],
                                  ),
                                  if (current.notes.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Text(tr('Sunan notları'), style: const TextStyle(fontWeight: FontWeight.w800)),
                                    const SizedBox(height: 4),
                                    Text(current.notes),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

IconData slideKindIcon(SlideKind k) => switch (k) {
  SlideKind.cover => Icons.title_rounded,
  SlideKind.section => Icons.bookmark_outline_rounded,
  SlideKind.bullets => Icons.format_list_bulleted_rounded,
  SlideKind.keyFact => Icons.bolt_rounded,
  SlideKind.definition => Icons.menu_book_outlined,
  SlideKind.compare => Icons.compare_arrows_rounded,
  SlideKind.stats => Icons.pin_outlined,
  SlideKind.steps => Icons.timeline_rounded,
  SlideKind.remember => Icons.priority_high_rounded,
  SlideKind.quote => Icons.format_quote_rounded,
  SlideKind.example => Icons.edit_note_rounded,
  SlideKind.question => Icons.help_outline_rounded,
  SlideKind.image => Icons.image_outlined,
  SlideKind.summary => Icons.checklist_rounded,
  SlideKind.end => Icons.flag_outlined,
  SlideKind.timeline => Icons.view_timeline_outlined,
  SlideKind.chart => Icons.bar_chart_rounded,
  SlideKind.conceptMap => Icons.hub_outlined,
  SlideKind.cycle => Icons.autorenew_rounded,
};

// ———————————————————————————— Slayt düzenleme

class SlideEditScreen extends StatefulWidget {
  final Deck deck;
  final int index;
  const SlideEditScreen({super.key, required this.deck, required this.index});
  @override
  State<SlideEditScreen> createState() => _SlideEditScreenState();
}

class _SlideEditScreenState extends State<SlideEditScreen> {
  late DeckSlide s = widget.deck.slides[widget.index];
  late final _title = TextEditingController(text: s.title);
  late final _text = TextEditingController(text: s.text);
  late final _term = TextEditingController(text: s.term);
  late final _points = TextEditingController(text: s.points.join('\n'));
  late final _lt = TextEditingController(text: s.left.title);
  late final _lp = TextEditingController(text: s.left.points.join('\n'));
  late final _rt = TextEditingController(text: s.right.title);
  late final _rp = TextEditingController(text: s.right.points.join('\n'));
  late final _stats = TextEditingController(text: s.stats.map((x) => '${x.value} | ${x.label}').join('\n'));
  late final _choices = TextEditingController(text: s.choices.join('\n'));
  late final _expl = TextEditingController(text: s.explanation);
  late final _notes = TextEditingController(text: s.notes);
  late final _source = TextEditingController(text: s.source);

  List<String> _lines(TextEditingController c) => [
    for (final l in c.text.split('\n'))
      if (l.trim().isNotEmpty) l.trim(),
  ];

  DeckSlide get _current => s.copyWith(
    title: _title.text.trim(),
    text: _text.text.trim(),
    term: _term.text.trim(),
    points: _lines(_points),
    left: SlideColumn(title: _lt.text.trim(), points: _lines(_lp)),
    right: SlideColumn(title: _rt.text.trim(), points: _lines(_rp)),
    stats: [for (final l in _lines(_stats)) SlideStat(l.split('|').first.trim(), l.contains('|') ? l.substring(l.indexOf('|') + 1).trim() : '')],
    choices: _lines(_choices),
    answer: s.kind == SlideKind.question ? s.answer.clamp(0, (_lines(_choices).length - 1).clamp(0, 4)) : -1,
    explanation: _expl.text.trim(),
    notes: _notes.text.trim(),
    source: _source.text.trim(),
  );

  @override
  void dispose() {
    for (final c in [_title, _text, _term, _points, _lt, _lp, _rt, _rp, _stats, _choices, _expl, _notes, _source]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final k = s.kind;
    final cur = _current;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    Widget field(TextEditingController c, String label, {int lines = 1, String? hint}) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        minLines: lines,
        maxLines: lines == 1 ? 1 : lines + 6,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText: label, hintText: hint, alignLabelWithHint: lines > 1),
      ),
    );
    final hasTitle = k != SlideKind.definition && k != SlideKind.quote;
    final hasText = const {
      SlideKind.cover,
      SlideKind.section,
      SlideKind.keyFact,
      SlideKind.definition,
      SlideKind.remember,
      SlideKind.quote,
      SlideKind.example,
      SlideKind.question,
      SlideKind.image,
      SlideKind.end,
      SlideKind.chart,
    }.contains(k);
    final hasPoints = const {SlideKind.bullets, SlideKind.steps, SlideKind.summary, SlideKind.example, SlideKind.conceptMap, SlideKind.cycle}.contains(k);
    final choices = _lines(_choices);

    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<SlideKind>(
          initialValue: k,
          decoration: InputDecoration(labelText: tr('Slayt türü')),
          items: [
            for (final x in SlideKind.values)
              DropdownMenuItem(
                value: x,
                child: Row(children: [Icon(slideKindIcon(x), size: 18), const SizedBox(width: 10), Text(x.label)]),
              ),
          ],
          onChanged: (v) => setState(() => s = _current.copyWith(kind: v)),
        ),
        const SizedBox(height: 12),
        Text(
          tr('İpucu: vurgulamak istediğiniz kelimeyi **çift yıldız** arasına yazın.'),
          style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65)),
        ),
        const SizedBox(height: 12),
        if (hasTitle) field(_title, tr('Başlık')),
        if (k == SlideKind.definition) field(_term, tr('Kavram')),
        if (k == SlideKind.conceptMap) field(_term, tr('Merkez kavram')),
        if (hasText)
          field(_text, switch (k) {
            SlideKind.question => tr('Soru'),
            SlideKind.definition => tr('Tanım'),
            SlideKind.image => tr('Açıklama'),
            SlideKind.chart => tr('Grafik açıklaması (ör. ölçü birimi)'),
            SlideKind.cover || SlideKind.section || SlideKind.end => tr('Alt yazı'),
            _ => tr('Metin'),
          }, lines: 3),
        if (hasPoints)
          field(
            _points,
            switch (k) {
              SlideKind.example => tr('Çözüm adımları (her satır bir adım)'),
              SlideKind.conceptMap => tr('İlişkili kavramlar (her satır: kavram: ilişki)'),
              SlideKind.cycle => tr('Evreler (her satır bir evre; sonuncusu ilkine döner)'),
              _ => tr('Maddeler (her satır bir madde)'),
            },
            lines: 5,
          ),
        if (k == SlideKind.compare) ...[
          field(_lt, tr('Sol sütun başlığı')),
          field(_lp, tr('Sol sütun maddeleri (her satır bir madde)'), lines: 4),
          field(_rt, tr('Sağ sütun başlığı')),
          field(_rp, tr('Sağ sütun maddeleri (her satır bir madde)'), lines: 4),
        ],
        if (k == SlideKind.stats) field(_stats, tr('Sayılar (her satır: değer | açıklama)'), lines: 4, hint: '1665 | Robert Hooke hücreyi gözlemledi'),
        if (k == SlideKind.timeline) field(_stats, tr('Olaylar (her satır: tarih | olay)'), lines: 5, hint: '1665 | Robert Hooke hücreyi gözlemledi'),
        if (k == SlideKind.chart) field(_stats, tr('Veriler (her satır: sayı | kategori)'), lines: 5, hint: '%42 | Kentsel nüfus'),
        if (k == SlideKind.question) ...[
          field(_choices, tr('Şıklar (her satır bir şık, en çok 5)'), lines: 4),
          if (choices.length >= 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(tr('Doğru şık:')),
                  for (var i = 0; i < choices.length && i < 5; i++)
                    ChoiceChip(
                      label: Text(String.fromCharCode(65 + i)),
                      selected: s.answer == i,
                      onSelected: (_) => setState(() => s = _current.copyWith(answer: i)),
                    ),
                ],
              ),
            ),
          field(_expl, tr('Açıklama (cevap açılınca görünür)'), lines: 2),
        ],
        if (k == SlideKind.image)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: OutlinedButton.icon(
              onPressed: () async {
                final b = await pickBankImage(context);
                if (b == null) return;
                final id = await _bank.saveImage(b);
                setState(() => s = _current.copyWith(imageId: id));
              },
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: Text(s.imageId == null ? tr('Görsel seç') : tr('Görseli değiştir')),
            ),
          ),
        field(_notes, tr('Sunan notları (yalnız sizin ekranınızda)'), lines: 3),
        field(_source, tr('Belgedeki yeri (başlık ya da sayfa)')),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: s.hidden,
          onChanged: (v) => setState(() => s = _current.copyWith(hidden: v)),
          title: Text(tr('Bu slaytı gizle')),
          subtitle: Text(tr('Gizli slayt sunumda ve çıktıda atlanır.')),
        ),
      ],
    );

    final preview = DeckThumb(deck: widget.deck, slide: cur, number: widget.index + 1, radius: 14);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('Slaytı düzenle')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, _current), child: Text(tr('Kaydet'))),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(padding: const EdgeInsets.all(24), child: preview),
                  ),
                  Expanded(
                    flex: 4,
                    child: ListView(padding: const EdgeInsets.fromLTRB(8, 24, 24, 40), children: [form]),
                  ),
                ],
              )
            : ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 40), children: [preview, const SizedBox(height: 18), form]),
      ),
    );
  }
}

// ———————————————————————————— Tasarım

Future<void> showDeckDesign(BuildContext context, String id) => showSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _DesignSheet(deckId: id),
);

class _DesignSheet extends StatefulWidget {
  final String deckId;
  const _DesignSheet({required this.deckId});
  @override
  State<_DesignSheet> createState() => _DesignSheetState();
}

class _DesignSheetState extends State<_DesignSheet> {
  Deck get d => _bank.deckById(widget.deckId)!;
  void _set(Deck x) => setState(() => _bank.upsertDeck(x));

  late final _author = TextEditingController(text: d.author);
  late final _subtitle = TextEditingController(text: d.subtitle);

  @override
  void dispose() {
    _author.dispose();
    _subtitle.dispose();
    super.dispose();
  }

  Future<void> _logo(DeckLogo l) async {
    if (l != DeckLogo.netice && !await requirePro(context, ProFeature.presentationLogo)) return;
    if (!mounted) return;
    if (l == DeckLogo.institution && _bank.logos.isEmpty) {
      toast(context, tr('Önce Kütüphane › Logolar\'a kurum logonuzu ekleyin.'));
      return;
    }
    _set(d.copyWith(logo: l, logoId: l == DeckLogo.institution ? (d.logoId ?? _bank.defaultLogoId ?? _bank.logos.first.imageId) : null));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final pro = StoreScope.of(context).isPro;
    final deck = d;
    final theme = SlideTheme.byId(deck.themeId);
    Widget head(String s) => Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 8),
      child: Text(s, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
    );
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.9,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
        children: [
          Text(tr('Tasarım'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: DeckThumb(deck: deck),
          ),
          head(tr('Şablon')),
          Row(
            children: [
              Expanded(
                child: Text(theme.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              FilledButton.tonalIcon(
                onPressed: () async {
                  final id = await pickSlideTheme(context, deck);
                  if (id != null) _set(d.copyWith(themeId: id));
                },
                icon: const Icon(Icons.dashboard_customize_outlined),
                label: Text(tr('Şablon değiştir')),
              ),
            ],
          ),
          head(tr('Vurgu rengi')),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(label: Text(tr('Şablonun rengi')), selected: deck.accent == null, onSelected: (_) => _set(d.copyWith(clearAccent: true))),
              for (final c in slideAccents)
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => _set(d.copyWith(accent: c)),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Color(c),
                      shape: BoxShape.circle,
                      border: Border.all(color: deck.accent == c ? t.colorScheme.onSurface : t.colorScheme.outlineVariant, width: deck.accent == c ? 3 : 1),
                    ),
                  ),
                ),
            ],
          ),
          head(tr('Yazı tipi')),
          FontPicker(
            selected: deck.font,
            extra: ('', tr('Şablonun yazı tipi')),
            onSelected: (k) async {
              if (k.isNotEmpty && !await prepareFont(context, AppFont.of(k))) return;
              _set(d.copyWith(font: k));
            },
          ),
          head(tr('Slayt oranı')),
          Wrap(
            spacing: 8,
            children: [
              for (final r in DeckRatio.values)
                ChoiceChip(
                  label: Text(switch (r) {
                    DeckRatio.wide => tr('{0} geniş', [r.label]),
                    DeckRatio.standard => tr('{0} klasik', [r.label]),
                    DeckRatio.square => tr('{0} kare', [r.label]),
                    DeckRatio.portrait => tr('{0} dikey (telefon)', [r.label]),
                  }),
                  selected: deck.ratio == r,
                  onSelected: (_) => _set(d.copyWith(ratio: r)),
                ),
            ],
          ),
          head(tr('Logo')),
          RadioGroup<DeckLogo>(
            groupValue: deck.logo,
            onChanged: (v) => v == null ? null : _logo(v),
            child: Column(
              children: [
                RadioListTile(contentPadding: EdgeInsets.zero, value: DeckLogo.netice, title: Text(tr('Küçük Netice logosu'))),
                RadioListTile(
                  contentPadding: EdgeInsets.zero,
                  value: DeckLogo.institution,
                  title: Row(
                    children: [
                      Flexible(child: Text(tr('Kurumumun logosu'))),
                      if (!pro) const Padding(padding: EdgeInsets.only(left: 8), child: ProBadge()),
                    ],
                  ),
                  subtitle: Text(tr('Kütüphane › Logolar\'daki logo')),
                ),
                RadioListTile(
                  contentPadding: EdgeInsets.zero,
                  value: DeckLogo.none,
                  title: Row(
                    children: [
                      Flexible(child: Text(tr('Logo yok'))),
                      if (!pro) const Padding(padding: EdgeInsets.only(left: 8), child: ProBadge()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (deck.logo == DeckLogo.institution && _bank.logos.length > 1)
            Wrap(
              spacing: 8,
              children: [
                for (final l in _bank.logos)
                  ChoiceChip(
                    label: Text(l.name),
                    selected: deck.logoId == l.imageId,
                    onSelected: (_) => _set(d.copyWith(logoId: l.imageId)),
                  ),
              ],
            ),
          head(tr('Kapak')),
          TextField(
            controller: _subtitle,
            decoration: InputDecoration(labelText: tr('Alt başlık')),
            onChanged: (v) => _bank.upsertDeck(d.copyWith(subtitle: v.trim())),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _author,
            decoration: InputDecoration(labelText: tr('Kurum ya da sunan kişi')),
            onChanged: (v) => _bank.upsertDeck(d.copyWith(author: v.trim())),
          ),
          const SizedBox(height: 6),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: deck.numbers,
            onChanged: (v) => _set(d.copyWith(numbers: v)),
            title: Text(tr('Slayt numarası')),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: deck.showSource,
            onChanged: (v) => _set(d.copyWith(showSource: v)),
            title: Text(tr('Belgedeki yeri altta göster')),
            subtitle: Text(tr('Her slaydın belgenin hangi bölümünden geldiği')),
          ),
        ],
      ),
    );
  }
}

// ———————————————————————————— Dışa aktarma

Future<void> showDeckExport(BuildContext context, Deck d) async {
  var reveal = true;
  final choice = await showSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(tr('Dışa aktar'), style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text(tr('Slaytlar ekrandaki görünümüyle kaydedilir.')),
              ),
              for (final l in DeckPdfLayout.values)
                ListTile(leading: const Icon(Icons.picture_as_pdf_outlined), title: Text('PDF · ${l.label}'), onTap: () => Navigator.pop(ctx, 'pdf:${l.name}')),
              ListTile(
                leading: const Icon(Icons.slideshow_outlined),
                title: Text(tr('PowerPoint (.pptx)')),
                subtitle: Text(tr('Her slayt bir sayfa; sunan notları PowerPoint\'in not bölümünde.')),
                onTap: () => Navigator.pop(ctx, 'pptx'),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(tr('Görseller (PNG, ZIP)')),
                subtitle: Text(tr('Akıllı tahtaya, sosyal medyaya ya da ödeve eklemek için.')),
                onTap: () => Navigator.pop(ctx, 'png'),
              ),
              SwitchListTile(value: reveal, onChanged: (v) => set(() => reveal = v), title: Text(tr('Kontrol sorularının cevabı görünsün'))),
            ],
          ),
        ),
      ),
    ),
  );
  if (choice == null || !context.mounted) return;
  final progress = ValueNotifier<(int, int)>((0, d.visible.length));
  final nav = Navigator.of(context);
  unawaited(
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: ValueListenableBuilder(
          valueListenable: progress,
          builder: (_, p, _) => Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 20),
              Expanded(child: Text(tr('Slaytlar hazırlanıyor… {0} / {1}', [p.$1, p.$2]))),
            ],
          ),
        ),
      ),
    ),
  );
  Uint8List bytes;
  String name;
  String mime;
  try {
    final imgs = await renderDeck(d, image: _img, reveal: reveal, progress: (a, b) => progress.value = (a, b));
    final base = d.name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '').trim();
    if (choice == 'pptx') {
      bytes = deckPptx(d, imgs);
      name = '$base.pptx';
      mime = 'application/vnd.openxmlformats-officedocument.presentationml.presentation';
    } else if (choice == 'png') {
      final a = Archive();
      for (final (i, b) in imgs.indexed) {
        a.add(ArchiveFile('${(i + 1).toString().padLeft(2, '0')}.png', b.length, b));
      }
      bytes = Uint8List.fromList(ZipEncoder().encode(a));
      name = '$base.zip';
      mime = 'application/zip';
    } else {
      final layout = DeckPdfLayout.values.byName(choice.substring(4));
      bytes = await deckPdf(d, imgs, layout: layout);
      name = '$base.pdf';
      mime = 'application/pdf';
    }
  } finally {
    nav.pop();
    progress.dispose();
  }
  if (!context.mounted) return;
  await saveOrShareBytes(context, fileName: name, bytes: bytes, mimeType: mime, message: d.name);
}

// ———————————————————————————— Sunma

class DeckPresentScreen extends StatefulWidget {
  final Deck deck;
  final int start;
  const DeckPresentScreen({super.key, required this.deck, this.start = 0});

  static Future<void> open(BuildContext context, Deck d, {int start = 0}) => Navigator.of(context).push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => DeckPresentScreen(deck: d, start: start),
    ),
  );

  @override
  State<DeckPresentScreen> createState() => _DeckPresentScreenState();
}

class _DeckPresentScreenState extends State<DeckPresentScreen> {
  late int _i = widget.start.clamp(0, widget.deck.visible.length - 1);
  final _revealed = <int>{};
  bool _bars = true;
  bool _presenter = false;
  bool _black = false;
  final _watch = Stopwatch()..start();
  Timer? _tick;
  Timer? _hide;
  final _focus = FocusNode();

  List<DeckSlide> get vis => widget.deck.visible;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _presenter) setState(() {});
    });
    _autoHide();
  }

  @override
  void dispose() {
    _tick?.cancel();
    _hide?.cancel();
    _focus.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _autoHide() {
    _hide?.cancel();
    _hide = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _bars = false);
    });
  }

  void _go(int d) {
    final s = vis[_i];
    // Soruda ilk "ileri" cevabı açar.
    if (d > 0 && s.kind == SlideKind.question && !_revealed.contains(_i)) {
      setState(() => _revealed.add(_i));
      return;
    }
    setState(() {
      _black = false;
      _i = (_i + d).clamp(0, vis.length - 1);
    });
  }

  KeyEventResult _key(FocusNode _, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.arrowRight ||
        k == LogicalKeyboardKey.space ||
        k == LogicalKeyboardKey.pageDown ||
        k == LogicalKeyboardKey.enter ||
        k == LogicalKeyboardKey.arrowDown) {
      _go(1);
    } else if (k == LogicalKeyboardKey.arrowLeft || k == LogicalKeyboardKey.pageUp || k == LogicalKeyboardKey.backspace || k == LogicalKeyboardKey.arrowUp) {
      _go(-1);
    } else if (k == LogicalKeyboardKey.home) {
      setState(() => _i = 0);
    } else if (k == LogicalKeyboardKey.end) {
      setState(() => _i = vis.length - 1);
    } else if (k == LogicalKeyboardKey.keyB || k == LogicalKeyboardKey.period) {
      setState(() => _black = !_black);
    } else if (k == LogicalKeyboardKey.keyN || k == LogicalKeyboardKey.keyP) {
      setState(() => _presenter = !_presenter);
    } else if (k == LogicalKeyboardKey.keyA) {
      setState(() => _revealed.contains(_i) ? _revealed.remove(_i) : _revealed.add(_i));
    } else if (k == LogicalKeyboardKey.escape) {
      Navigator.maybePop(context);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  Widget _slide(int i) => SlideView(
    deck: widget.deck,
    slide: vis[i],
    number: i + 1,
    total: vis.length,
    theme: SlideView.themeOf(widget.deck),
    image: _img,
    reveal: _revealed.contains(i),
  );

  Future<void> _overview() async {
    final i = await showDialog<int>(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: const Color(0xFF0B0F1A),
        child: Column(
          children: [
            AppBar(backgroundColor: Colors.transparent, foregroundColor: Colors.white, title: Text(tr('Tüm slaytlar'))),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 320,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: widget.deck.ratio.value,
                ),
                itemCount: vis.length,
                itemBuilder: (_, k) => InkWell(
                  onTap: () => Navigator.pop(ctx, k),
                  child: Container(
                    decoration: BoxDecoration(border: Border.all(color: k == _i ? NColors.emerald : Colors.transparent, width: 3)),
                    child: IgnorePointer(child: _slide(k)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (i != null) setState(() => _i = i);
  }

  String _time(Duration d) => '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final s = vis[_i];
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final main = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (e) {
        final w = MediaQuery.sizeOf(context).width;
        setState(() => _bars = true);
        _autoHide();
        if (e.globalPosition.dx > w * 0.6) _go(1);
        if (e.globalPosition.dx < w * 0.25) _go(-1);
      },
      onHorizontalDragEnd: (e) {
        final v = e.primaryVelocity ?? 0;
        if (v < -200) _go(1);
        if (v > 200) _go(-1);
      },
      child: Center(child: _black ? const SizedBox.expand() : _slide(_i)),
    );

    final presenter = Row(
      children: [
        Expanded(
          flex: 7,
          child: Padding(padding: const EdgeInsets.all(16), child: main),
        ),
        Expanded(
          flex: 4,
          child: Container(
            color: const Color(0xFF111827),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.timer_outlined, color: Colors.white70),
                    const SizedBox(width: 8),
                    Text(
                      _time(_watch.elapsed),
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()]),
                    ),
                    const Spacer(),
                    Text('${_i + 1} / ${vis.length}', style: const TextStyle(color: Colors.white70, fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  tr('Sıradaki'),
                  style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                if (_i + 1 < vis.length) IgnorePointer(child: _slide(_i + 1)) else Text(tr('Son slayt'), style: const TextStyle(color: Colors.white54)),
                const SizedBox(height: 18),
                Text(
                  tr('Sunan notları'),
                  style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      [
                        if (s.notes.isNotEmpty) s.notes,
                        if (s.kind == SlideKind.question && s.answer >= 0 && s.answer < s.choices.length)
                          '${tr('Doğru cevap')}: ${String.fromCharCode(65 + s.answer)}) ${stripEmphasis(s.choices[s.answer])}',
                      ].join('\n\n').ifEmpty(tr('Bu slayt için not yok.')),
                      style: const TextStyle(color: Colors.white, fontSize: 20, height: 1.45),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    Widget btn(IconData i, String tip, VoidCallback f, {bool on = false}) => IconButton(
      tooltip: tip,
      onPressed: () {
        f();
        _autoHide();
      },
      icon: Icon(i, color: on ? NColors.emerald : Colors.white),
    );

    return Focus(
      autofocus: true,
      focusNode: _focus,
      onKeyEvent: _key,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: MouseRegion(
          onHover: (_) {
            if (!_bars) setState(() => _bars = true);
            _autoHide();
          },
          child: Stack(
            children: [
              Positioned.fill(child: _presenter && wide ? presenter : main),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                left: 0,
                right: 0,
                bottom: _bars ? 0 : -90,
                child: SafeArea(
                  top: false,
                  child: Center(
                    child: Container(
                      margin: const EdgeInsets.all(12),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.72), borderRadius: BorderRadius.circular(999)),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            btn(Icons.close_rounded, tr('Kapat'), () => Navigator.maybePop(context)),
                            btn(Icons.chevron_left_rounded, tr('Önceki'), () => _go(-1)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '${_i + 1} / ${vis.length}',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                              ),
                            ),
                            btn(Icons.chevron_right_rounded, tr('Sonraki'), () => _go(1)),
                            if (s.kind == SlideKind.question)
                              btn(
                                Icons.visibility_outlined,
                                tr('Cevabı göster'),
                                () => setState(() => _revealed.contains(_i) ? _revealed.remove(_i) : _revealed.add(_i)),
                                on: _revealed.contains(_i),
                              ),
                            btn(Icons.grid_view_rounded, tr('Tüm slaytlar'), _overview),
                            if (wide) btn(Icons.speaker_notes_outlined, tr('Sunan görünümü'), () => setState(() => _presenter = !_presenter), on: _presenter),
                            btn(Icons.dark_mode_outlined, tr('Ekranı karart'), () => setState(() => _black = !_black), on: _black),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}

// ———————————————————————————— Kütüphane › Sunumlar

class DecksTab extends StatelessWidget {
  const DecksTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _bank,
      builder: (context, _) {
        final list = _bank.decks;
        final t = Theme.of(context);
        if (list.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.slideshow_rounded, size: 64, color: t.colorScheme.primary),
                  const SizedBox(height: 14),
                  Text(tr('Henüz sunum yok'), style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(
                    tr(
                      'Notlar sekmesinde bir belgenin menüsünden "Bu belgeden sunum hazırla"yı seçin. Hap bilgi, özet, derste anlatım ya da sınav öncesi tekrar sunumu birkaç saniyede hazır.',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }
        final w = MediaQuery.sizeOf(context).width;
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: w >= 1200
                ? 4
                : w >= 760
                ? 3
                : w >= 480
                ? 2
                : 1,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.3,
          ),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final d = list[i];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => DeckEditorScreen.open(context, d.id),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DeckThumb(deck: d, radius: 12),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.w800),
                            ),
                            Text(tr('{0} slayt · {1}', [d.visible.length, SlideTheme.byId(d.themeId).name]), style: t.textTheme.bodySmall),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: tr('Sun'),
                        onPressed: d.visible.isEmpty ? null : () => DeckPresentScreen.open(context, d),
                        icon: const Icon(Icons.play_circle_outline_rounded),
                      ),
                      PopupMenuButton<String>(
                        tooltip: tr('Seçenekler'),
                        onSelected: (v) async {
                          switch (v) {
                            case 'export':
                              await showDeckExport(context, d);
                            case 'copy':
                              final now = DateTime.now();
                              _bank.upsertDeck(
                                Deck.fromJson({
                                  ...d.toJson(),
                                  'id': BankStore.newId('d'),
                                  'name': tr('{0} (kopya)', [d.name]),
                                  'created': now.toIso8601String(),
                                  'updated': now.toIso8601String(),
                                }),
                              );
                            case 'delete':
                              final removed = _bank.removeDecks([d.id]);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(tr('Sunum silindi.')),
                                  persist: false, // "Geri al" düğmesi olsa da birkaç saniye sonra kaybolsun.
                                  action: SnackBarAction(label: tr('Geri al'), onPressed: () => _bank.restoreDecks(removed)),
                                ),
                              );
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: 'export', child: Text(tr('Dışa aktar'))),
                          PopupMenuItem(value: 'copy', child: Text(tr('Kopyasını oluştur'))),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
