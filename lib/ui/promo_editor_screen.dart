import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ad_admin.dart';
import '../core/promo.dart';
import 'promo_card.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';

/// Reklam yönetimi > Ayarlar > "Öneri kartını düzenle": ana sayfadaki ürün
/// öneri kartının içeriği tamamen buradan yönetilir. Mağaza adı ve adresi,
/// ürünler (ad, açıklama, fiyat, satış bağlantısı, görsel), sırası ve kartta
/// kaç ürün görüneceği seçilir. "Değişiklikleri yayınla"ya basılınca reklam
/// listesiyle birlikte herkese gider; uygulama güncellemesi gerekmez.
class PromoEditorScreen extends StatefulWidget {
  /// Ekran görüntüleri ve testler için: hazır liste yüklenmeden başlar.
  final PromoFeed? initial;
  const PromoEditorScreen({super.key, this.initial});

  @override
  State<PromoEditorScreen> createState() => _PromoEditorScreenState();
}

class _PromoEditorScreenState extends State<PromoEditorScreen> {
  final _admin = AdAdmin.instance;
  late PromoFeed _feed;
  late int _count;
  late bool _shuffle;
  late final TextEditingController _store;
  late final TextEditingController _url;

  @override
  void initState() {
    super.initState();
    final s = _admin.settings;
    _feed = s.promo ?? widget.initial ?? PromoService.instance.feed;
    _count = s.promoCount;
    _shuffle = s.promoShuffle;
    _store = TextEditingController(text: _feed.store);
    _url = TextEditingController(text: _feed.url);
    if (s.promo == null && widget.initial == null) {
      // Panelden hiç düzenlenmediyse uygulamayla gelen liste başlangıç olur.
      PromoService.instance.load().then((f) {
        if (!mounted || _admin.settings.promo != null) return;
        setState(() {
          _feed = f;
          _store.text = f.store;
          _url.text = f.url;
        });
      });
    }
  }

  @override
  void dispose() {
    _store.dispose();
    _url.dispose();
    super.dispose();
  }

  static String _https(String v) {
    final t = v.trim();
    if (t.isEmpty) return t;
    return t.startsWith('http://') ? 'https://${t.substring(7)}' : (t.startsWith('https://') ? t : 'https://$t');
  }

  /// Her değişiklik taslağa yazılır; yayınlanana kadar yalnız bu cihazda kalır.
  void _commit({PromoFeed? feed, int? count, bool? shuffle}) {
    setState(() {
      _feed = feed ?? _feed;
      _count = count ?? _count;
      _shuffle = shuffle ?? _shuffle;
      if (_count > _feed.items.length) _count = 0;
    });
    _admin.setSettings(_admin.settings.copyWith(promo: _feed, promoCount: _count, promoShuffle: _shuffle));
  }

  void _setItems(List<PromoItem> items) => _commit(feed: _feed.copyWith(items: items));

  void _move(int from, int to) {
    final l = [..._feed.items];
    l.insert(to, l.removeAt(from));
    _setItems(l);
  }

  Future<void> _remove(int i) async {
    final it = _feed.items[i];
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Ürün kaldırılsın mı?'),
        content: Text('"${it.title}" öneri kartından çıkarılacak.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Vazgeç')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Kaldır')),
        ],
      ),
    );
    if (ok != true) return;
    _setItems([..._feed.items]..removeAt(i));
  }

  Future<void> _edit([int? index]) async {
    final res = await Navigator.of(context).push<PromoItem>(
      MaterialPageRoute(builder: (_) => PromoItemEditor(item: index == null ? null : _feed.items[index])),
    );
    if (res == null) return;
    final l = [..._feed.items];
    if (index == null) {
      l.add(res);
    } else {
      l[index] = res;
    }
    _setItems(l);
  }

  Future<void> _reset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hazır listeye dönülsün mü?'),
        content: const Text(
          'Panelde yaptığınız ürün listesi silinir; kartta uygulamayla gelen hazır ürünler görünür. '
          'Yayınlayınca herkes için geçerli olur.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Vazgeç')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hazır listeye dön')),
        ],
      ),
    );
    if (ok != true) return;
    _admin.setSettings(_admin.settings.copyWith(clearPromo: true, promoCount: 0, promoShuffle: false));
    final f = await PromoService.instance.load();
    if (!mounted) return;
    setState(() {
      _feed = f;
      _count = 0;
      _shuffle = false;
      _store.text = f.store;
      _url.text = f.url;
    });
    toast(context, 'Hazır listeye dönüldü. Herkese göndermek için "Değişiklikleri yayınla"ya basın.');
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    TextStyle sub() => TextStyle(color: muted, fontSize: 12.5, height: 1.35);
    const bold = TextStyle(fontWeight: FontWeight.w700);
    final items = _feed.items;
    final n = items.length;
    final shown = _count == 0 ? n : _count;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Öneri kartı'),
        actions: [
          if (_admin.settings.promo != null)
            IconButton(tooltip: 'Hazır listeye dön', onPressed: _reset, icon: const Icon(Icons.restart_alt_rounded)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ürün ekle'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          Text(
            'Ana sayfadaki "Önerilen" kartında ne görüneceğini buradan siz belirlersiniz. '
            'Değişiklikler bu cihazda taslak olarak durur; Reklam yönetiminde "Değişiklikleri yayınla"ya '
            'basınca tüm kullanıcılarda görünür.',
            style: sub(),
          ),
          const SizedBox(height: 12),
          const Text('Önizleme', style: bold),
          const SizedBox(height: 8),
          PromoCard(key: ValueKey('${_feed.hashCode}-$_count-$_shuffle'), feed: _feed, count: _count, shuffle: _shuffle),
          SectionTitle('Mağaza'),
          RoundedPanel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _store,
                    decoration: const InputDecoration(
                      labelText: 'Kartın başlığı (mağaza adı)',
                      hintText: 'SepetMix',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => _commit(feed: _feed.copyWith(store: v.trim().isEmpty ? 'SepetMix' : v.trim())),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _url,
                    keyboardType: TextInputType.url,
                    decoration: const InputDecoration(
                      labelText: 'Mağaza adresi',
                      hintText: 'https://www.sepetmix.com',
                      helperText: 'Ürün yokken kart bu adrese gider.',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) {
                      final u = _https(v);
                      if (u.isNotEmpty) _commit(feed: _feed.copyWith(url: u));
                    },
                  ),
                ],
              ),
            ),
          ),
          SectionTitle('Kartta kaç ürün görünsün?'),
          RoundedPanel(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton.filledTonal(
                        key: const ValueKey('oneri-azalt'),
                        tooltip: 'Azalt',
                        onPressed: n == 0 || shown <= 1 ? null : () => _commit(count: shown - 1),
                        icon: const Icon(Icons.remove_rounded),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              '$shown',
                              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                            ),
                            Text(
                              n == 0 ? 'ürün yok' : (_count == 0 ? 'hepsi ($n ürün)' : '$n üründen'),
                              style: sub(),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        key: const ValueKey('oneri-artir'),
                        tooltip: 'Artır',
                        onPressed: shown >= n ? null : () => _commit(count: shown + 1 >= n ? 0 : shown + 1),
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ürün eklemek için sağ alttaki "Ürün ekle"ye basın. Sayı listeden azsa kartta '
                    'yalnız o kadar ürün çıkar.',
                    style: sub(),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Her açılışta farklı ürünler', style: bold),
                    subtitle: Text(
                      'Açıkken listeden sırayla farklı ürünler gösterilir; kapalıyken her zaman ilk $shown ürün.',
                      style: sub(),
                    ),
                    value: _shuffle,
                    onChanged: _count == 0 ? null : (v) => _commit(shuffle: v),
                  ),
                ],
              ),
            ),
          ),
          SectionTitle('Ürünler ($n)'),
          if (n == 0)
            RoundedPanel(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Henüz ürün yok. Kartta "${_feed.store} mağazasını keşfedin" yazar ve mağaza adresine gider.',
                  style: sub(),
                ),
              ),
            )
          else
            RoundedPanel(
              child: Column(
                children: [
                  for (final (i, it) in items.indexed) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      contentPadding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox.square(
                          dimension: 52,
                          child: it.image == null
                              ? Container(
                                  color: NColors.emerald.withValues(alpha: 0.08),
                                  child: const Icon(Icons.shopping_bag_outlined, color: NColors.emerald),
                                )
                              : promoImage(it.image!, () => const Icon(Icons.broken_image_outlined)),
                        ),
                      ),
                      title: Text(
                        '${i + 1}. ${it.title}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: _count > 0 && i >= _count && !_shuffle ? muted : null,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            [
                              if (it.price.isNotEmpty) it.price,
                              Uri.tryParse(it.url)?.host ?? it.url,
                            ].join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: sub(),
                          ),
                          if (_count > 0 && i >= _count && !_shuffle)
                            Text('Kartta görünmüyor (sayıyı artırın)', style: sub().copyWith(fontStyle: FontStyle.italic)),
                          Row(
                            children: [
                              IconButton(
                                tooltip: 'Yukarı',
                                visualDensity: VisualDensity.compact,
                                onPressed: i == 0 ? null : () => _move(i, i - 1),
                                icon: const Icon(Icons.arrow_upward_rounded, size: 20),
                              ),
                              IconButton(
                                tooltip: 'Aşağı',
                                visualDensity: VisualDensity.compact,
                                onPressed: i == n - 1 ? null : () => _move(i, i + 1),
                                icon: const Icon(Icons.arrow_downward_rounded, size: 20),
                              ),
                              IconButton(
                                tooltip: 'Düzenle',
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _edit(i),
                                icon: const Icon(Icons.edit_outlined, size: 20),
                              ),
                              IconButton(
                                tooltip: 'Kaldır',
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _remove(i),
                                icon: const Icon(Icons.delete_outline_rounded, size: 20, color: NColors.coral),
                              ),
                            ],
                          ),
                        ],
                      ),
                      onTap: () => _edit(i),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Tek ürünü ekleme/düzenleme sayfası.
class PromoItemEditor extends StatefulWidget {
  final PromoItem? item;
  const PromoItemEditor({super.key, this.item});

  @override
  State<PromoItemEditor> createState() => _PromoItemEditorState();
}

class _PromoItemEditorState extends State<PromoItemEditor> {
  late final _title = TextEditingController(text: widget.item?.title ?? '');
  late final _subtitle = TextEditingController(text: widget.item?.subtitle ?? '');
  late final _price = TextEditingController(text: widget.item?.price ?? '');
  late final _url = TextEditingController(text: widget.item?.url ?? '');
  late final _imageUrl = TextEditingController(
    text: (widget.item?.image ?? '').startsWith('https://') ? widget.item!.image! : '',
  );
  late String? _image = widget.item?.image;
  String? _error;

  @override
  void dispose() {
    for (final c in [_title, _subtitle, _price, _url, _imageUrl]) {
      c.dispose();
    }
    super.dispose();
  }

  static bool get _mobile => Platform.isAndroid || Platform.isIOS;

  Future<void> _pick() async {
    try {
      String? name;
      List<int>? bytes;
      if (_mobile) {
        final f = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          maxWidth: 1200,
          maxHeight: 1200,
          imageQuality: 88,
          requestFullMetadata: false,
        );
        if (f == null) return;
        name = f.name;
        bytes = await f.readAsBytes();
      } else {
        final files = await FilePicker.pickFiles(
          dialogTitle: 'Ürün görseli',
          type: FileType.custom,
          allowedExtensions: const ['jpg', 'jpeg', 'png', 'webp'],
        );
        if (files.isEmpty) return;
        name = files.first.name;
        bytes = await files.first.readAsBytes();
      }
      if (bytes.length > AdAdmin.maxImageBytes) {
        if (mounted) toast(context, 'Görsel 5 MB\'tan büyük olamaz.');
        return;
      }
      final path = await AdAdmin.instance.importBytes(bytes, name, 'oneri');
      if (!mounted) return;
      setState(() {
        _image = path;
        _imageUrl.clear();
      });
    } catch (e) {
      if (mounted) toast(context, 'Görsel seçilemedi: $e');
    }
  }

  void _save() {
    final title = _title.text.trim();
    final url = _PromoEditorScreenState._https(_url.text);
    if (title.isEmpty) return setState(() => _error = 'Ürün adını yazın.');
    if (url.isEmpty || Uri.tryParse(url)?.host.isEmpty != false) {
      return setState(() => _error = 'Satış bağlantısını yazın (ör. https://www.sepetmix.com/...).');
    }
    final typed = _PromoEditorScreenState._https(_imageUrl.text);
    final image = typed.isNotEmpty ? typed : _image;
    Navigator.pop(
      context,
      PromoItem(title: title, subtitle: _subtitle.text.trim(), price: _price.text.trim(), url: url, image: image),
    );
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final preview = PromoItem(
      title: _title.text.trim().isEmpty ? 'Ürün adı' : _title.text.trim(),
      subtitle: _subtitle.text.trim(),
      price: _price.text.trim(),
      url: 'https://example.com',
      image: _PromoEditorScreenState._https(_imageUrl.text).isNotEmpty ? _PromoEditorScreenState._https(_imageUrl.text) : _image,
    );
    InputDecoration deco(String label, {String? hint, String? helper}) =>
        InputDecoration(labelText: label, hintText: hint, helperText: helper, border: const OutlineInputBorder());
    return Scaffold(
      appBar: AppBar(title: Text(widget.item == null ? 'Ürün ekle' : 'Ürünü düzenle')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                width: 160,
                height: 128,
                child: preview.image == null
                    ? Container(
                        color: NColors.emerald.withValues(alpha: 0.08),
                        child: const Icon(Icons.add_photo_alternate_outlined, color: NColors.emerald, size: 40),
                      )
                    : promoImage(preview.image!, () => const Icon(Icons.broken_image_outlined)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              FilledButton.icon(
                onPressed: _pick,
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(_mobile ? 'Galeriden görsel seç' : 'Görsel seç'),
              ),
              if (_image != null || _imageUrl.text.isNotEmpty)
                OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _image = null;
                    _imageUrl.clear();
                  }),
                  icon: const Icon(Icons.hide_image_outlined),
                  label: const Text('Görseli kaldır'),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Kare görsel en iyisidir (ör. 800×800). JPG, PNG ya da WEBP, en çok 5 MB.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 12.5),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _title,
            decoration: deco('Ürün adı *', hint: 'Magic Patch 25\'li Ağrı Bandı'),
            onChanged: (_) => setState(() => _error = null),
          ),
          const SizedBox(height: 10),
          TextField(controller: _subtitle, decoration: deco('Kısa açıklama (isteğe bağlı)')),
          const SizedBox(height: 10),
          TextField(controller: _price, decoration: deco('Fiyat (isteğe bağlı)', hint: '299 TL'), onChanged: (_) => setState(() {})),
          const SizedBox(height: 10),
          TextField(
            controller: _url,
            keyboardType: TextInputType.url,
            decoration: deco('Satış bağlantısı *', hint: 'https://www.sepetmix.com/...', helper: 'Ürüne dokununca açılacak sayfa.'),
            onChanged: (_) => setState(() => _error = null),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _imageUrl,
            keyboardType: TextInputType.url,
            decoration: deco(
              'ya da görsel adresi (isteğe bağlı)',
              hint: 'https://…/urun.jpg',
              helper: 'Görsel seçmek yerine internetteki bir görselin adresini de yazabilirsiniz.',
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: const TextStyle(color: NColors.coral, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
            label: Text(widget.item == null ? 'Ekle' : 'Kaydet'),
          ),
        ],
      ),
    );
  }
}
