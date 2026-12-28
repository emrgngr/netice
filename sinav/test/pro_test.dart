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

  test('deneme: ilk çalışmaya kadar bekler, sonra süre işler', () {
    final t = DateTime(2026, 12, 1);
    final gun = SinavPro.trialLength.inDays;
    expect(gun, 14);
    pro.debugSet(installedAt: t, now: t.add(const Duration(days: 2)));
    expect(pro.trialWaiting, isTrue);
    expect(pro.isPro, isTrue);
    expect(pro.trialDaysLeft, gun);
    pro.beginTrial();
    expect(pro.trialWaiting, isFalse);
    expect(pro.trialBegan, t.add(const Duration(days: 2)));
    expect(pro.isPro, isTrue);
    // Denemede reklam çıkar; yalnız satın alınmış Pro reklamsızdır.
    expect(pro.adFree, isFalse);
    // Çalışılmazsa 7 gün sonra kendiliğinden başlar.
    pro.debugSet(installedAt: t, now: t.add(Duration(days: 7 + gun - 1)));
    expect(pro.trialWaiting, isFalse);
    expect(pro.trialDaysLeft, 1);
    pro.debugSet(installedAt: t, now: t.add(Duration(days: 7 + gun)));
    expect(pro.isPro, isFalse);
  });

  test('denemede yapay zekâ ve stüdyo hakkı ücretsizdeki kadardır', () {
    final t = DateTime(2026, 12, 1);
    pro.debugSet(trialStart: t, now: t.add(const Duration(days: 1)));
    expect(pro.isPro, isTrue);
    expect(pro.paid, isFalse);
    expect(pro.serverPlan, 'deneme');
    expect(pro.studioPlan, 'free');
    expect(pro.aiLimit, SinavPro.aiLimitFree);
    expect(pro.studioLimit, SinavPro.studioTrialFree);
    pro.debugSet(trialStart: t, now: t.add(SinavPro.trialLength));
    expect(pro.isPro, isFalse);
    expect(pro.serverPlan, 'free');
  });

  test('deneme kartı: açık, bitiyor; satın alanda çıkmaz', () {
    final t = DateTime(2026, 12, 1);
    pro.debugSet(trialStart: t, now: t.add(const Duration(days: 1)));
    expect(pro.trialNotice, 1);
    pro.dismissTrialNotice();
    expect(pro.trialNotice, 0);
    pro.debugSet(trialStart: t, now: t.add(SinavPro.trialLength - const Duration(days: 1)));
    expect(pro.trialNotice, 2);
    pro.debugSet(trialStart: t, now: t.add(SinavPro.trialLength + const Duration(days: 1)));
    expect(pro.trialNotice, 0);
    pro.debugSet(plan: ProPlan.yearly, trialStart: t);
    expect(pro.trialNotice, 0);
    expect(pro.inTrial, isFalse);
  });

  test('deneme yalnız satış açıkken ve eski abone olmayana verilir', () {
    pro.debugSet();
    pro.debugOpenTrial();
    expect(pro.isPro, isFalse, reason: 'satın alınamıyorsa deneme boşa gitmesin');
    pro.debugSet(sales: true, since: DateTime(2026, 1, 1));
    pro.debugOpenTrial();
    expect(pro.isPro, isFalse, reason: 'eski abone');
    pro.debugSet(sales: true);
    pro.debugOpenTrial();
    expect(pro.inTrial, isTrue);
    expect(pro.trialWaiting, isTrue);
    expect(pro.trialDaysLeft, 14);
  });

  test('deneme bitince ekran bir kez açılır; abone ve satışsız cihaz görmez', () {
    final t = DateTime(2027, 1, 1);
    final son = t.add(SinavPro.trialLength);
    pro.debugSet(sales: true, trialStart: t, now: son.subtract(const Duration(hours: 1)));
    expect(pro.trialEndDue, isFalse);
    pro.debugSet(sales: true, trialStart: t, now: son);
    expect(pro.trialEndDue, isTrue);
    pro.markTrialEndSeen();
    expect(pro.trialEndDue, isFalse);
    pro.debugSet(trialStart: t, now: son);
    expect(pro.trialEndDue, isFalse, reason: 'satış kapalı');
    pro.debugSet(sales: true, trialStart: t, now: son, plan: ProPlan.yearly, verifiedAt: son);
    expect(pro.trialEndDue, isFalse, reason: 'abone');
  });
}
