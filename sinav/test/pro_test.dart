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

  test('deneme: satış kapalıyken başlamaz, açılınca 14 gün', () {
    pro.debugSet();
    pro.debugStartTrial();
    expect(pro.trialStart, isNull, reason: 'satın alınamıyorsa deneme başlamaz');
    pro.debugSet(sales: true);
    pro.debugStartTrial();
    expect(pro.inTrial, isTrue);
    expect(pro.trialWelcomePending, isTrue);
    expect(pro.trialDaysLeft, 14);
  });

  test('deneme: Pro açık ama maliyetli haklar ücretsiz sınırda', () {
    final t = DateTime(2027, 1, 1);
    pro.debugSet(sales: true, trialStart: t, now: t.add(const Duration(days: 5)));
    expect(pro.isPro, isTrue);
    expect(pro.adFree, isTrue);
    expect(pro.hasPlan, isFalse);
    expect(pro.serverPlan, 'deneme');
    expect(pro.aiLimit, SinavPro.aiLimitFree);
    expect(pro.studioLimit, SinavPro.studioTrialFree);
    expect(pro.trialDaysLeft, 9);
    expect(pro.trialEndDue, isFalse);
  });

  test('deneme bitince ekran bir kez açılır; abone ve satışsız cihaz görmez', () {
    final t = DateTime(2027, 1, 1);
    final son = t.add(const Duration(days: 14));
    pro.debugSet(sales: true, trialStart: t, now: son);
    expect(pro.isPro, isFalse);
    expect(pro.serverPlan, 'free');
    expect(pro.trialEndDue, isTrue);
    pro.markTrialEndSeen();
    expect(pro.trialEndDue, isFalse);
    pro.debugSet(trialStart: t, now: son);
    expect(pro.trialEndDue, isFalse, reason: 'satış kapalı');
    pro.debugSet(sales: true, trialStart: t, now: son, plan: ProPlan.yearly, verifiedAt: son);
    expect(pro.trialEndDue, isFalse, reason: 'abone');
    pro.debugSet(sales: true, since: t);
    pro.debugStartTrial();
    expect(pro.trialStart, isNull, reason: 'eski aboneye deneme verilmez');
  });
}
