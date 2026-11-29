import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/legal.dart';
import 'package:netice/core/updates.dart';

void main() {
  test('sürüm karşılaştırma', () {
    expect(compareVersions('1.0.1', '1.0.0'), 1);
    expect(compareVersions('1.0.0', '1.0.0'), 0);
    expect(compareVersions('1.2.10', '1.2.9'), 1);
    expect(compareVersions('1.0', '1.0.0'), 0);
    expect(compareVersions('1.0.0+12', '1.0.0'), 0);
    expect(compareVersions('0.9.9', '1.0.0'), -1);
  });

  test('yenilikler yalnız aradaki sürümlerden ve bu platformdan gelir', () {
    const notes = [
      ReleaseNote('1.0.2', [ReleaseItem('iki')]),
      ReleaseNote('1.0.1', [ReleaseItem('bir'), ReleaseItem('yalnız iPhone', {'ios'}), ReleaseItem('yalnız test', {'linux'})]),
      ReleaseNote('1.0.0', [ReleaseItem('ilk')]),
    ];
    final items = notesBetween('1.0.0', '1.0.2', notes).map((i) => i.text).toList();
    expect(items, ['iki', 'bir', 'yalnız test']);
    expect(notesBetween('1.0.2', '1.0.2', notes), isEmpty);
  });

  test('güncelleme uyarısı yalnız daha yeni sürümde', () {
    final u = UpdateService.instance;
    u.debugSetLatest(appVersion);
    expect(u.updateAvailable, isFalse);
    u.debugSetLatest('99.0.0');
    expect(u.updateAvailable, isTrue);
    u.debugSetLatest(null);
    expect(u.updateAvailable, isFalse);
  });

  test('Google Play güncelleme dedi: sürüm adı bilinmese de kart çıkar', () {
    final u = UpdateService.instance;
    u.debugSetLatest(null, playCode: 42);
    expect(u.updateAvailable, isTrue);
    expect(u.latestLabel, isNull);
    expect(u.dismissKey, 'play:42');
    u.debugSetLatest('99.0.0', playCode: 42);
    expect(u.dismissKey, '99.0.0');
    u.debugSetLatest(null);
  });

  test('sürüm dosyasındaki yenilikler dile göre okunur', () {
    final raw = {
      '9.0.1': [
        {'p': <String>[], 'tr': 'Türkçe', 'en': 'English', 'de': 'Deutsch'},
        {'p': ['linux'], 'tr': 'yalnız test'},
        {'p': ['ios'], 'tr': 'yalnız iPhone'},
      ],
      '9.0.2': [
        {'tr': 'iki'},
      ],
    };
    expect(parseRemoteNotes(raw, 'de')['9.0.1']!.first.text, 'Deutsch');
    expect(parseRemoteNotes(raw, 'ja')['9.0.1']!.first.text, 'English');
    expect(parseRemoteNotes(raw, 'tr')['9.0.2']!.single.text, 'iki');
    expect(parseRemoteNotes('bozuk', 'tr'), isEmpty);

    final u = UpdateService.instance;
    u.debugSetLatest('9.0.1', notes: parseRemoteNotes(raw, 'tr'));
    // 9.0.2 mağazada değil; iPhone maddesi bu platformda (linux) gösterilmez.
    expect(u.pendingNotes.map((i) => i.text), ['Türkçe', 'yalnız test']);
    u.debugSetLatest(null, notes: const {});
  });
}
