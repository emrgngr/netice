import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/pro.dart';

void main() {
  final pro = SinavPro.instance;
  tearDown(() => pro.debugSet());

  test('ücretsiz: reklam var, 60 hak, satış kapalı', () {
    pro.debugSet();
    expect(pro.isPro, isFalse);
    expect(pro.adFree, isFalse);
    expect(pro.serverPlan, 'free');
    expect(pro.aiLimit, 60);
    expect(pro.salesOpen, isFalse);
  });

  test('Pro planları', () {
    pro.debugSet(plan: ProPlan.yearly);
    expect(pro.adFree, isTrue);
    expect(pro.serverPlan, 'pro');
    expect(pro.aiLimit, 200);
    pro.debugSet(plan: ProPlan.aiYearly);
    expect(pro.serverPlan, 'pro_yz');
    expect(pro.aiLimit, 600);
    expect(ProPlan.byProduct('netice_sinav_pro_aylik'), ProPlan.monthly);
  });

  test('doğrulama 40 günden eskiyse Pro kapanır', () {
    final t = DateTime(2026, 1, 1);
    pro.debugSet(plan: ProPlan.monthly, verifiedAt: t, now: t.add(const Duration(days: 39)));
    expect(pro.isPro, isTrue);
    pro.debugSet(plan: ProPlan.monthly, verifiedAt: t, now: t.add(const Duration(days: 41)));
    expect(pro.isPro, isFalse);
  });

  test('satış anahtarı', () {
    pro.debugSet(sales: true);
    expect(pro.salesOpen, isTrue);
    expect(ProPlan.yearly.fallbackPrice, contains('349'));
  });
}
