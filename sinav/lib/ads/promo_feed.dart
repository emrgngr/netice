// Netice'deki öneri kartı veri modelinin Netice Sınav karşılığı. Liste
// Reklam yönetimi > Ayarlar > "Öneri kartını düzenle"den girilir ve reklam
// listesiyle (reklam/<sinav|kolluk>_reklamlar.json) birlikte yayınlanır.

/// Öneri kartındaki bir ürün.
class PromoItem {
  final String title;
  final String subtitle;
  final String price;
  final String url;
  final String? image;
  const PromoItem({required this.title, this.subtitle = '', this.price = '', required this.url, this.image});

  factory PromoItem.fromJson(Map<String, dynamic> j) => PromoItem(
        title: '${j['title'] ?? ''}',
        subtitle: '${j['subtitle'] ?? ''}',
        price: '${j['price'] ?? ''}',
        url: '${j['url'] ?? ''}',
        image: (j['image'] as String?)?.isEmpty ?? true ? null : j['image'] as String,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        if (subtitle.isNotEmpty) 'subtitle': subtitle,
        if (price.isNotEmpty) 'price': price,
        'url': url,
        if (image != null && image!.isNotEmpty) 'image': image,
      };

  PromoItem copyWith({String? title, String? subtitle, String? price, String? url, String? image, bool clearImage = false}) =>
      PromoItem(
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
        price: price ?? this.price,
        url: url ?? this.url,
        image: clearImage ? null : (image ?? this.image),
      );

  /// Görsel bu cihazdaki bir dosya mı (henüz yayınlanmamış)?
  bool get hasLocalImage => image != null && !image!.startsWith('https://');
}

class PromoFeed {
  final String store;
  final String url;
  final List<PromoItem> items;
  const PromoFeed({required this.store, required this.url, this.items = const []});

  static const fallback = PromoFeed(store: 'SepetMix', url: 'https://www.sepetmix.com');

  factory PromoFeed.fromJson(Map<String, dynamic> j) => PromoFeed(
        store: '${j['store'] ?? fallback.store}',
        url: '${j['url'] ?? fallback.url}',
        items: [
          for (final e in (j['items'] as List? ?? const []))
            if (e is Map) PromoItem.fromJson(e.cast<String, dynamic>()),
        ].where((i) => i.title.isNotEmpty && i.url.startsWith('https://')).toList(),
      );

  Map<String, dynamic> toJson() => {
        'store': store,
        'url': url,
        'items': [for (final i in items) i.toJson()],
      };

  PromoFeed copyWith({String? store, String? url, List<PromoItem>? items}) =>
      PromoFeed(store: store ?? this.store, url: url ?? this.url, items: items ?? this.items);

  /// Kartta gösterilecek ürünler: [count] 0 ise hepsi; azsa [shuffle] açıkken
  /// her açılışta listeden sırayla farklı bir dilim, kapalıyken ilk [count] ürün.
  List<PromoItem> visible(int count, {bool shuffle = false, int seed = 0}) {
    if (count <= 0 || count >= items.length) return items;
    if (!shuffle) return items.take(count).toList();
    final start = seed % items.length;
    return [for (var k = 0; k < count; k++) items[(start + k) % items.length]];
  }

  /// Mağazaya giden bağlantıya kaynak etiketi ekler (kişisel bilgi içermez).
  static Uri tagged(String url) {
    final u = Uri.parse(url);
    return u.replace(queryParameters: {...u.queryParameters, 'utm_source': 'netice_sinav', 'utm_medium': 'app'});
  }
}
