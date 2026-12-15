import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/search_suggest.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('yazmaya başlayınca sık geçen ifade ve konular önerilir', () async {
    final s = SearchSuggest.instance;
    await s.load();
    final g = s.suggest('gözal');
    expect(g, isNotEmpty);
    expect(g.every((x) => x.folded.contains('gozal')), isTrue);
    // Devamı kutuda soluk görünür.
    final c = SearchSuggest.completionOf('gözal', g);
    expect(c, isNotNull);
    expect(('gözal$c').toLowerCase().startsWith('gözal'), isTrue);

    // Sözcük sözcük eşleşme: "ifade a" → "ifade alma".
    expect(s.suggest('ifade a').map((x) => x.text.toLowerCase()), contains('ifade alma'));
    // Boşlukla biten sorgu sözcüğü bitmiş sayar: "gözaltı " → "gözaltına" önerilmez.
    expect(s.suggest('gözaltı ').map((x) => x.folded), isNot(contains('gozaltina')));
  });

  test('kullanıcının aramaları önde çıkar', () async {
    final s = SearchSuggest.instance;
    await s.load();
    s.record('Tanzimat Fermanı');
    s.record('Tanzimat Fermanı');
    expect(s.suggest('tanz').first.text, 'Tanzimat Fermanı');
    expect(s.recent.first, 'Tanzimat Fermanı');
  });
}
