import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../main.dart' show StoreScope;
import 'section_icons.dart';
import 'theme.dart';
import 'widgets.dart' show SectionTitle;

/// Hizmet kartlarını eşit yükseklikte satırlara dizen ızgara. Uzun çeviriler
/// (ör. Almanca) satırı uzatır; aynı satırdaki kartlar birlikte uzar.
class ServiceGrid extends StatelessWidget {
  final int columns;
  final List<Widget> children;
  final double gap;
  const ServiceGrid({super.key, required this.columns, required this.children, this.gap = 14});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var r = 0; r < children.length; r += columns) ...[
          if (r > 0) SizedBox(height: gap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < columns; c++) ...[
                  if (c > 0) SizedBox(width: gap),
                  Expanded(child: r + c < children.length ? children[r + c] : const SizedBox()),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Panodaki hizmet kartı: büyük yuvarlatılmış köşeler, köşede bölüm renginde
/// yumuşak bir daire, üstte simge, altta başlık, açıklama ve yuvarlak ok.
/// [hero] kart lacivert degrade zemin üstünde beyaz yazıyla öne çıkar.
class ServiceCard extends StatefulWidget {
  final Section? section;
  /// [section] yerine serbest simge ve renk (ayarlar, profil gibi bölüm dışı kartlar).
  final IconData? icon;
  final Color? color;
  final String title;
  final String subtitle;
  final Color? accent;
  final VoidCallback onTap;
  final bool hero;
  /// Ok dairesinin yanında küçük ek düğmeler (ör. paylaş, indir).
  final List<Widget> actions;
  const ServiceCard({
    super.key,
    this.section,
    this.icon,
    this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.accent,
    this.hero = false,
    this.actions = const [],
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final hero = widget.hero;
    final style = widget.section?.style ??
        SectionStyle(widget.icon ?? Icons.circle, Color.lerp(widget.color ?? NColors.emerald, Colors.white, 0.25)!,
            widget.color ?? NColors.emerald);
    final accent = widget.accent ?? style.deep;
    final fg = hero ? Colors.white : t.colorScheme.onSurface;
    final sub = hero ? const Color(0xFFC9D2EE) : t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.62);
    final radius = BorderRadius.circular(NDesign.current.radius + 4);
    // Yeşil/koyu dolgulu ok dairesinde simge daima beyaz.
    final arrowBg = hero ? NColors.deepEmerald : accent;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: (hero ? NColors.ink : accent).withValues(alpha: dark ? 0.0 : (_hover ? 0.20 : 0.10) * (NDesign.current.shadow == 0 ? 0.25 : NDesign.current.shadow)),
              blurRadius: _hover ? 26 : 18,
              offset: Offset(0, _hover ? 12 : 8),
            ),
          ],
        ),
        child: Material(
          color: hero ? Colors.transparent : t.cardTheme.color ?? t.colorScheme.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: hero
                ? BorderSide.none
                : BorderSide(color: _hover ? accent.withValues(alpha: 0.55) : t.colorScheme.outlineVariant),
          ),
          child: Ink(
            decoration: hero ? BoxDecoration(gradient: NDesign.heroGradient(dark), borderRadius: radius) : null,
            child: InkWell(
              onTap: widget.onTap,
              child: Stack(
                children: [
                  // Köşedeki yumuşak daireler: kartı düz bir kutu olmaktan çıkarır.
                  PositionedDirectional(
                    top: -46,
                    end: -46,
                    child: Container(
                      width: 128,
                      height: 128,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: hero
                            ? Colors.white.withValues(alpha: 0.07)
                            : accent.withValues(alpha: dark ? 0.20 : (_hover ? 0.14 : 0.09)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        widget.section != null
                            ? SectionIcon(widget.section!, size: 46)
                            : GlossyIcon(style.icon, style.light, style.deep, size: 46),
                        const SizedBox(height: 14),
                        Text(
                          widget.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 15, height: 1.25),
                        ),
                        if (widget.subtitle.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            widget.subtitle,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: sub, fontSize: 12.5, height: 1.35),
                          ),
                        ],
                        const SizedBox(height: 12),
                        const Spacer(),
                        Row(children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: _hover ? 40 : 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: _hover || hero ? arrowBg : arrowBg.withValues(alpha: dark ? 0.55 : 0.12),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 17,
                            color: _hover || hero ? Colors.white : (dark ? Colors.white : accent),
                          ),
                        ),
                        if (widget.actions.isNotEmpty) ...[
                          const Spacer(),
                          IconTheme.merge(
                            data: IconThemeData(color: hero ? Colors.white : t.colorScheme.onSurface.withValues(alpha: 0.75), size: 20),
                            child: Row(mainAxisSize: MainAxisSize.min, children: widget.actions),
                          ),
                        ],
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


/// Geniş pencere mi? (yan menü hariç içerik genişliği yeterliyse kartlar yan yana dizilir.)
bool wideLayout(BuildContext context) => MediaQuery.sizeOf(context).width >= 1100;

/// Hizmet ızgarasının sütun sayısı, içerik genişliğine göre.
int serviceColumns(double width) => width >= 1150 ? 4 : width >= 820 ? 3 : 2;

/// Başlıklı bölümleri geniş ekranda iki sütuna dizer (ince uzun satırlar yerine
/// yan yana yuvarlatılmış kartlar). Dar ekranda alt alta durur.
class CardSections extends StatelessWidget {
  final List<(String, Widget)> sections;
  /// Panele sarılmayacak bölümler (içeriği zaten kart ızgarası olanlar).
  final Set<int> bare;
  const CardSections({super.key, required this.sections, this.bare = const {}});

  @override
  Widget build(BuildContext context) {
    Widget sec((String, Widget) s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(s.$1),
          bare.contains(sections.indexOf(s)) ? s.$2 : RoundedPanel(child: s.$2),
        ]);
    return LayoutBuilder(builder: (context, c) {
      if (c.maxWidth < 900) {
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [for (final s in sections) sec(s)]);
      }
      // Sırayı koruyarak iki sütuna böl: soldakiler önce, sağdakiler sonra okunur.
      final half = (sections.length + 1) ~/ 2;
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [for (final s in sections.take(half)) sec(s)])),
        const SizedBox(width: 20),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [for (final s in sections.skip(half)) sec(s)])),
      ]);
    });
  }
}

/// Büyük köşeli, yumuşak gölgeli panel; içindeki satırlar tek bir kartta toplanır.
class RoundedPanel extends StatelessWidget {
  final Widget child;
  const RoundedPanel({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final r = BorderRadius.circular(NDesign.current.radius + 2);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: [if (!dark && NDesign.current.shadow > 0) BoxShadow(color: NColors.ink.withValues(alpha: 0.07), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Material(
        color: t.cardTheme.color ?? t.colorScheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: r, side: BorderSide(color: t.colorScheme.outlineVariant)),
        child: Theme(
          // İçteki Card'lar panelle birleşsin: ayrı kutu, gölge ve kenar olmasın.
          data: t.copyWith(cardTheme: t.cardTheme.copyWith(elevation: 0, shape: const RoundedRectangleBorder())),
          child: child,
        ),
      ),
    );
  }
}

/// Bölüm başlığı (SectionTitle) ve altındaki kartlardan oluşan bir liste.
/// Dar ekranda olduğu gibi alt alta; geniş ekranda her başlık altındaki
/// öğeler tek bir yuvarlatılmış panelde toplanıp iki sütuna dizilir.
/// Listenin sonundaki [GestureDetector] / [Center] gibi altbilgiler panelin dışında kalır.
class SectionedList extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final List<Widget> children;
  const SectionedList({super.key, required this.padding, required this.children});

  @override
  Widget build(BuildContext context) {
    if (!wideLayout(context) && NDesign.current.lists == 'rows') return ListView(padding: padding, children: children);
    final lead = <Widget>[];
    final sections = <(String, List<Widget>)>[];
    final footer = <Widget>[];
    for (final w in children) {
      if (w is SectionTitle) {
        sections.add((w.text, []));
      } else if (sections.isEmpty) {
        lead.add(w);
      } else if (w is GestureDetector || footer.isNotEmpty) {
        footer.add(w);
      } else {
        sections.last.$2.add(w);
      }
    }
    // Kart aralarındaki boşluklar panelde ayraç olur; sondaki boşluklar atılır.
    Widget body(List<Widget> ws) {
      final items = [for (final w in ws) if (!(w is SizedBox && w.child == null)) w];
      while (items.isNotEmpty && items.last is SizedBox) {
        items.removeLast();
      }
      // Kartlar panelle birleşir (aralarında ince çizgi); açıklama, alan ve
      // düğme gibi diğer öğeler kenardan içeride durur.
      final out = <Widget>[];
      for (final (i, w) in items.indexed) {
        final card = w is Card;
        if (card && i > 0 && items[i - 1] is Card) out.add(const Divider(height: 1));
        final first = i == 0;
        final last = i == items.length - 1;
        out.add(card ? w : Padding(padding: EdgeInsets.fromLTRB(16, first ? 14 : 6, 16, last ? 14 : 6), child: w));
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: out);
    }

    // Kart ızgarası içeren bölümler panele sarılmaz (kart içinde kart olmasın).
    bool isGrid(Widget w) => w is FeatureGrid || w is ActionTiles || w is ServiceGrid || w is AutoGrid;
    final kept = [for (final s in sections) if (s.$2.isNotEmpty) s];
    final bare = <int>{
      for (final (i, s) in kept.indexed)
        if (s.$2.any(isGrid)) i,
    };
    return ListView(padding: padding, children: [
      ...lead,
      CardSections(bare: bare, sections: [
        for (final (i, s) in kept.indexed)
          (s.$1, bare.contains(i) ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: s.$2) : body(s.$2)),
      ]),
      if (footer.isNotEmpty) const SizedBox(height: 8),
      ...footer.where((w) => w is! SizedBox),
    ]);
  }
}

/// Geniş ekranda öğeleri iki sütuna sırayla (soldan sağa) dağıtır; dar ekranda alt alta.
class TwoColumns extends StatelessWidget {
  final bool wide;
  final List<Widget> children;
  const TwoColumns({super.key, required this.wide, required this.children});

  @override
  Widget build(BuildContext context) {
    if (!wide) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
    Widget col(int r) => Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (var i = r; i < children.length; i += 2) children[i],
        ]));
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [col(0), col(1)]);
  }
}

/// Analiz ve rapor sayfaları için masaüstü düzeni: başlıklı bölümler geniş
/// pencerede iki sütunda yan yana durur; tam genişlikte, ince uzun kutular
/// oluşmaz. İlk başlıktan önceki öğeler (özet paneli gibi) ve
/// `SectionTitle(full: true)` bölümleri tüm genişliği kaplar. Dar ekranda
/// (telefon) sayfa eskisi gibi alt alta akar.
class PanelBoard extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final List<Widget> children;
  final ScrollController? controller;
  /// Bu genişliğin altında tek sütun.
  final double minWide;
  const PanelBoard({super.key, required this.padding, required this.children, this.controller, this.minWide = 760});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      if (c.maxWidth < minWide) return ListView(controller: controller, padding: padding, children: children);
      final lead = <Widget>[];
      final sections = <(SectionTitle, List<Widget>)>[];
      for (final w in children) {
        if (w is SectionTitle) {
          sections.add((w, []));
        } else if (sections.isEmpty) {
          lead.add(w);
        } else {
          sections.last.$2.add(w);
        }
      }
      Widget sec((SectionTitle, List<Widget>) s) =>
          Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [s.$1, ...s.$2]);
      // Ardışık yarım bölümler iki sütuna dağılır; tam genişlikteki bölüm araya girer.
      final out = <Widget>[...lead];
      var group = <(SectionTitle, List<Widget>)>[];
      void flush() {
        if (group.isEmpty) return;
        if (group.length == 1) {
          out.add(sec(group.single));
        } else {
          // Her bölüm o an daha kısa olan sütuna yerleşir (gerçek yüksekliğe göre).
          out.add(Masonry(gap: 20, children: [for (final s in group) sec(s)]));
        }
        group = [];
      }

      for (final s in sections) {
        if (s.$1.full) {
          flush();
          out.add(sec(s));
        } else {
          group.add(s);
        }
      }
      flush();
      return ListView(controller: controller, padding: padding, children: out);
    });
  }
}

/// Kartları genişliğe göre yan yana dizer (ör. öğrenci ve soru kartları).
/// Dar ekranda alt alta, aralarında [gap] boşlukla durur.
class AutoGrid extends StatelessWidget {
  final double minItemWidth;
  final double gap;
  final List<Widget> children;
  const AutoGrid({super.key, required this.children, this.minItemWidth = 300, this.gap = 12});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = (c.maxWidth + gap) ~/ (minItemWidth + gap);
      if (cols <= 1) {
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, w) in children.indexed) ...[if (i > 0) SizedBox(height: gap), w],
        ]);
      }
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(spacing: gap, runSpacing: gap, children: [for (final ch in children) SizedBox(width: w, child: ch)]);
    });
  }
}

/// İki sütunlu duvar düzeni: her öğe, o ana kadar daha kısa kalan sütunun altına
/// eklenir; böylece sütunlardan biri uzun, diğeri boş kalmaz.
class Masonry extends MultiChildRenderObjectWidget {
  final double gap;
  const Masonry({super.key, required this.gap, required super.children});

  @override
  RenderObject createRenderObject(BuildContext context) => RenderMasonry(gap);

  @override
  void updateRenderObject(BuildContext context, RenderMasonry renderObject) => renderObject.gap = gap;
}

class _MasonryData extends ContainerBoxParentData<RenderBox> {}

/// [Masonry] düzeninin çizim nesnesi.
class RenderMasonry extends RenderBox
    with ContainerRenderObjectMixin<RenderBox, _MasonryData>, RenderBoxContainerDefaultsMixin<RenderBox, _MasonryData> {
  RenderMasonry(this._gap);
  double _gap;
  set gap(double v) {
    if (v == _gap) return;
    _gap = v;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _MasonryData) child.parentData = _MasonryData();
  }

  @override
  void performLayout() {
    final w = constraints.maxWidth;
    final colW = (w - _gap) / 2;
    final heights = [0.0, 0.0];
    var child = firstChild;
    while (child != null) {
      child.layout(BoxConstraints.tightFor(width: colW), parentUsesSize: true);
      final c = heights[0] <= heights[1] ? 0 : 1;
      (child.parentData as _MasonryData).offset = Offset(c == 0 ? 0 : colW + _gap, heights[c]);
      heights[c] += child.size.height;
      child = childAfter(child);
    }
    size = constraints.constrain(Size(w, heights[0] > heights[1] ? heights[0] : heights[1]));
  }

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}

/// Satır listesi (ListTile'lar): telefonda tek kartta alt alta; geniş pencerede
/// her satır ayrı yuvarlak kart olarak yan yana dizilir (ince uzun satır olmaz).
class TileGrid extends StatelessWidget {
  final List<Widget> tiles;
  final double minItemWidth;
  const TileGrid({super.key, required this.tiles, this.minItemWidth = 300});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      if (c.maxWidth < 760 || !StoreScope.of(context).studentGrid) {
        return Card(clipBehavior: Clip.antiAlias, child: Column(children: tiles));
      }
      return AutoGrid(minItemWidth: minItemWidth, children: [
        for (final tile in tiles)
          Card(clipBehavior: Clip.antiAlias, child: Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: tile)),
      ]);
    });
  }
}

/// Uzun listeler için ListView.builder yerine: telefonda alt alta; geniş
/// pencerede öğeler sütunlara bölünür, kartlar yan yana durur. [header] i.
/// öğeden önce tam genişlikte bir başlık (ör. ders adı) döndürebilir.
class ChunkedList extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Widget? Function(BuildContext context, int index)? header;
  final Widget? top;
  final double minItemWidth;
  final double gap;
  const ChunkedList({
    super.key,
    required this.padding,
    required this.itemCount,
    required this.itemBuilder,
    this.header,
    this.top,
    this.minItemWidth = 420,
    this.gap = 12,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final inner = c.maxWidth - padding.horizontal;
      final cols = c.maxWidth < 760 ? 1 : ((inner + gap) ~/ (minItemWidth + gap)).clamp(1, 4);
      // Satırlar: (başlık, öğe sıraları)
      final rows = <(Widget?, List<int>)>[];
      for (var i = 0; i < itemCount; i++) {
        final h = header?.call(context, i);
        if (h != null || rows.isEmpty || rows.last.$2.length >= cols) rows.add((h, []));
        rows.last.$2.add(i);
      }
      final extra = top == null ? 0 : 1;
      return ListView.builder(
        padding: padding,
        itemCount: rows.length + extra,
        itemBuilder: (context, r) {
          if (top != null && r == 0) return top!;
          final (h, idx) = rows[r - extra];
          final row = cols == 1
              ? itemBuilder(context, idx.single)
              : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (var k = 0; k < cols; k++) ...[
                    if (k > 0) SizedBox(width: gap),
                    Expanded(child: k < idx.length ? itemBuilder(context, idx[k]) : const SizedBox()),
                  ],
                ]);
          return h == null ? row : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [h, row]);
        },
      );
    });
  }
}


/// Öğrenci listeleri için görünüm seçici: yatay (yan yana kartlar) ya da
/// dikey (alt alta liste). Seçim kaydedilir ve tüm öğrenci listelerine uyar.
/// Yalnız geniş pencerede görünür; telefonda liste zaten dikeydir.
class LayoutToggle extends StatelessWidget {
  const LayoutToggle({super.key});

  @override
  Widget build(BuildContext context) {
    if (!wideLayout(context)) return const SizedBox.shrink();
    final store = StoreScope.of(context);
    return SegmentedButton<bool>(
      showSelectedIcon: false,
      style: const ButtonStyle(visualDensity: VisualDensity.compact),
      segments: [
        ButtonSegment(value: true, icon: const Icon(Icons.grid_view_rounded, size: 18), label: Text(tr('Yatay')), tooltip: tr('Yan yana kartlar')),
        ButtonSegment(value: false, icon: const Icon(Icons.view_agenda_outlined, size: 18), label: Text(tr('Dikey')), tooltip: tr('Alt alta liste')),
      ],
      selected: {store.studentGrid},
      onSelectionChanged: (v) => store.setStudentGrid(v.first),
    );
  }
}

/// [ActionTiles] içindeki bir işlem: simge, kısa ad, dokunma.
class TileAction {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  /// Simge rengi (verilmezse sıradaki uyumlu renk).
  final Color? color;
  /// Öne çıkan işlem: dolu yeşil kart, yazı ve simge beyaz.
  final bool primary;
  const TileAction(this.icon, this.label, this.onTap, {this.color, this.primary = false});
}

/// Alt alta dizilmiş hap düğmeler yerine yuvarlak işlem kartları ızgarası.
/// Telefonda iki, geniş ekranda genişliğe göre daha çok sütun. Her kartta
/// renkli parlak simge ve altında kısa ad bulunur; aynı satırdaki kartlar
/// birlikte uzar. [onDark] lacivert kahraman paneli içinde cam görünümlü
/// kartlar (yazı beyaz) çizer.
class ActionTiles extends StatelessWidget {
  final List<TileAction> items;
  final bool onDark;
  final double minItemWidth;
  final int maxColumns;
  final double gap;
  /// Sık kartlar: simge ve ad ortada, telefonda üç sütun (çok işlemli paneller).
  final bool compact;
  const ActionTiles({super.key, required this.items, this.onDark = false, this.minItemWidth = 150, this.maxColumns = 6, this.gap = 10, this.compact = false});

  static const palette = [
    Color(0xFF10B981), Color(0xFF6C7FD8), Color(0xFFF59E0B), Color(0xFF8B5CF6),
    Color(0xFF0EA5E9), Color(0xFFEC4899), Color(0xFF14B8A6), Color(0xFFEF6C4D),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final min = compact ? 100.0 : minItemWidth;
      final cols = ((c.maxWidth + gap) ~/ (min + gap)).clamp(compact ? 3 : 2, maxColumns);
      return ServiceGrid(
        columns: cols,
        gap: gap,
        children: [for (final (i, a) in items.indexed) _ActionTile(a, a.color ?? palette[i % palette.length], onDark, compact)],
      );
    });
  }
}

class _ActionTile extends StatefulWidget {
  final TileAction item;
  final Color color;
  final bool onDark;
  final bool compact;
  const _ActionTile(this.item, this.color, this.onDark, this.compact);

  @override
  State<_ActionTile> createState() => _ActionTileState();
}

class _ActionTileState extends State<_ActionTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final a = widget.item;
    final primary = a.primary && !widget.onDark;
    final radius = BorderRadius.circular(NDesign.current.radius - 6);
    final Color bg;
    final Color fg;
    final BorderSide side;
    if (widget.onDark) {
      bg = Colors.white.withValues(alpha: _hover ? 0.18 : 0.11);
      fg = Colors.white;
      side = BorderSide(color: Colors.white.withValues(alpha: 0.16));
    } else if (primary) {
      bg = NColors.buttonBg(dark);
      fg = Colors.white;
      side = BorderSide.none;
    } else {
      bg = t.cardTheme.color ?? t.colorScheme.surface;
      fg = t.colorScheme.onSurface;
      side = BorderSide(color: _hover ? widget.color.withValues(alpha: 0.6) : t.colorScheme.outlineVariant);
    }
    final Widget icon = widget.onDark || primary
        ? Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(12)),
            child: Icon(a.icon, size: 21, color: Colors.white),
          )
        : GlossyIcon(a.icon, Color.lerp(widget.color, Colors.white, 0.25)!, widget.color, size: 38);
    return MouseRegion(
      cursor: a.onTap == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            if (!dark && !widget.onDark && NDesign.current.shadow > 0)
              BoxShadow(
                color: (primary ? NColors.emerald : widget.color).withValues(alpha: _hover ? 0.20 : 0.09),
                blurRadius: _hover ? 20 : 14,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Material(
          color: bg,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: radius, side: side),
          child: InkWell(
            onTap: a.onTap,
            child: Opacity(
              opacity: a.onTap == null ? 0.5 : 1,
              child: Padding(
                padding: widget.compact ? const EdgeInsets.fromLTRB(5, 12, 5, 12) : const EdgeInsets.fromLTRB(14, 14, 12, 14),
                child: Column(
                    crossAxisAlignment: widget.compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    children: [
                      icon,
                      SizedBox(height: widget.compact ? 8 : 10),
                      Text(a.label,
                          maxLines: widget.compact ? 4 : 3,
                          textAlign: widget.compact ? TextAlign.center : TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: fg, fontWeight: FontWeight.w700, fontSize: widget.compact ? 12 : 13.5, height: 1.25)),
                    ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Özellik / bilgi kartı ızgarası (ince uzun satır listesi yerine): her kartta
/// renkli parlak simge, kalın başlık ve kısa açıklama. Telefonda iki sütun.
class FeatureGrid extends StatelessWidget {
  final List<(IconData, String, String)> items;
  final List<Color>? colors;
  final bool onDark;
  final double minItemWidth;
  final VoidCallback? Function(int index)? onTap;
  const FeatureGrid({super.key, required this.items, this.colors, this.onDark = false, this.minItemWidth = 160, this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final radius = BorderRadius.circular(NDesign.current.radius - 6);
    return LayoutBuilder(builder: (context, c) {
      final cols = ((c.maxWidth + 10) ~/ (minItemWidth + 10)).clamp(2, 4);
      return ServiceGrid(columns: cols, gap: 10, children: [
        for (final (i, (icon, title, sub)) in items.indexed)
          Builder(builder: (context) {
            final color = (colors ?? ActionTiles.palette)[i % (colors ?? ActionTiles.palette).length];
            final tap = onTap?.call(i);
            return DecoratedBox(
              decoration: BoxDecoration(borderRadius: radius, boxShadow: [
                if (!dark && !onDark && NDesign.current.shadow > 0)
                  BoxShadow(color: color.withValues(alpha: 0.08), blurRadius: 14, offset: const Offset(0, 6)),
              ]),
              child: Material(
                color: onDark ? Colors.white.withValues(alpha: 0.08) : t.cardTheme.color ?? t.colorScheme.surface,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                    borderRadius: radius,
                    side: BorderSide(color: onDark ? Colors.white.withValues(alpha: 0.14) : t.colorScheme.outlineVariant)),
                child: InkWell(
                  onTap: tap,
                  child: Stack(children: [
                    PositionedDirectional(
                      top: -34,
                      end: -34,
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: color.withValues(alpha: onDark ? 0.16 : (dark ? 0.18 : 0.08))),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        GlossyIcon(icon, Color.lerp(color, Colors.white, 0.25)!, color, size: 38),
                        const SizedBox(height: 10),
                        Text(title,
                            style: TextStyle(
                                color: onDark ? Colors.white : t.colorScheme.onSurface,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                height: 1.25)),
                        if (sub.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(sub,
                              style: TextStyle(
                                  color: onDark
                                      ? const Color(0xFFC9D2EE)
                                      : t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.62),
                                  fontSize: 12,
                                  height: 1.35)),
                        ],
                      ]),
                    ),
                  ]),
                ),
              ),
            );
          }),
      ]);
    });
  }
}
