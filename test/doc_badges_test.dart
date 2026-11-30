import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/doc_badges.dart';
import 'package:netice/core/legal.dart';
import 'package:netice/core/store.dart';

void main() {
  test('rozet ayarları kaydedilip geri okunur', () {
    const p = DocBadgePrefs(enabled: false, stores: {'app_store'}, upcoming: 'hide', qr: false, slogan: false, size: 'large', pages: 'last', style: 'band', align: 'center', forms: false, word: false);
    final q = DocBadgePrefs.fromJson(p.toJson());
    expect(q.toJson(), p.toJson());
    // Bilinmeyen değerler varsayılana döner.
    expect(DocBadgePrefs.fromJson({'size': 'dev', 'style': 'x'}).size, 'normal');
  });

  test('App Store ilk sırada; yakında olanlar gizlenebilir', () {
    expect(storeLinks.first.id, 'app_store');
    const hide = DocBadgePrefs(upcoming: 'hide');
    expect(hide.visibleStores.every((s) => s.live), isTrue);
    expect(const DocBadgePrefs().visibleStores.length, 4);
    expect(storeLinks.firstWhere((s) => s.id == 'mac_app_store').live, macAppStoreLive);
  });

  test('ücretsiz sürümde rozetler kapatılamaz, Pro\'da kapatılabilir', () {
    final store = AppStore()..setDocBadges(const DocBadgePrefs(enabled: false, forms: false));
    expect(store.adFree, isFalse);
    expect(store.docBadgesEffective.enabled, isTrue);
    expect(store.docBadgesEffective.forms, isTrue);
    expect(DocBadgePrefs.current.enabled, isTrue);
  });

  test('sayfa seçimi', () {
    expect(const DocBadgePrefs(pages: 'last').onPage(2, 3), isFalse);
    expect(const DocBadgePrefs(pages: 'last').onPage(3, 3), isTrue);
    expect(const DocBadgePrefs(pages: 'first').onPage(1, 3), isTrue);
  });
}
