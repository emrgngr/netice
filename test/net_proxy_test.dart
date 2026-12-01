import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/net_proxy.dart';

void main() {
  test('Windows vekil ayarı okunur', () {
    const on = '''
HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings
    ProxyEnable    REG_DWORD    0x1
    ProxyServer    REG_SZ    http=10.0.0.5:8080;https=10.0.0.5:8443
    ProxyOverride    REG_SZ    *.okul.local;<local>
''';
    final r = SystemProxy.parseRegQuery(on)!;
    expect(r.$1, '10.0.0.5:8443');
    expect(r.$2, ['*.okul.local', '<local>']);
    expect(SystemProxy.parseRegQuery(on.replaceFirst('0x1', '0x0')), isNull);
    expect(SystemProxy.parseRegQuery('    ProxyEnable    REG_DWORD    0x1\n    ProxyServer    REG_SZ    proxy:3128\n')!.$1,
        'proxy:3128');
  });

  test('kök sertifika listesi eklenir, kurulu olanlar hata vermez', () {
    final pem = File('assets/certs/mozilla_roots.pem').readAsStringSync();
    expect(RegExp('BEGIN CERTIFICATE').allMatches(pem).length, greaterThan(100));
    final ctx = SystemProxy.contextWithRoots(pem);
    expect(ctx, isNotNull);
  });
}
