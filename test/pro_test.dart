import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/pro.dart';
import 'package:netice/core/store.dart';

void main() {
  setUp(() => AppStore.proFreeOnThisPlatform = false);

  test('ilk kurulumda 30 günlük deneme başlar, sonra Pro kilitlenir', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('pro'));
    expect(s.inTrial, isTrue);
    expect(s.isPro, isTrue);
    expect(s.trialDaysLeft, 30);
    s.trialStart = DateTime.now().subtract(const Duration(days: 31));
    expect(s.isPro, isFalse);
    s.setSchool(const SchoolInfo(name: 'Okul', officialHeader: true));
    expect(s.reportSchool.official, isFalse, reason: 'resmi başlık Pro özelliği');
    s.confirmPro(proYearlyId);
    expect(s.isPro, isTrue);
    expect(s.reportSchool.official, isTrue);
  });

  test('abonelik yedek dosyasından gelmez', () async {
    final a = AppStore();
    await a.load(dir: Directory.systemTemp.createTempSync('proA'));
    a.confirmPro(proMonthlyId);
    final b = AppStore();
    await b.load(dir: Directory.systemTemp.createTempSync('proB'));
    await b.restoreBackup(a.exportBackup());
    expect(b.hasSubscription, isFalse);
  });

  test('deneme sonu ekranı bir kez, yalnız Pro alınmadıysa açılır', () async {
    final s = AppStore();
    final dir = Directory.systemTemp.createTempSync('proC');
    await s.load(dir: dir);
    s.noteTrialUse(ProFeature.studentCards.name);
    s.noteTrialUse(ProFeature.studentCards.name);
    expect(s.trialUsed, [ProFeature.studentCards.name]);
    expect(s.trialEndDue, isFalse, reason: 'deneme sürüyor');
    s.trialStart = DateTime.now().subtract(const Duration(days: 31));
    expect(s.trialEndDue, isTrue);
    s.noteTrialUse(ProFeature.termReport.name);
    expect(s.trialUsed, hasLength(1), reason: 'deneme bitince kayıt tutulmaz');
    s.markTrialEndSeen();
    expect(s.trialEndDue, isFalse);
    await s.save();
    final b = AppStore();
    await b.load(dir: dir);
    expect(b.trialEndSeen, isTrue);
    expect(b.trialUsed, [ProFeature.studentCards.name]);

    final c = AppStore();
    await c.load(dir: Directory.systemTemp.createTempSync('proD'));
    c.trialStart = DateTime.now().subtract(const Duration(days: 31));
    c.confirmPro(proYearlyId);
    expect(c.trialEndDue, isFalse, reason: 'abone görmez');
  });

  test('özet örnek verileri saymaz; yedek deneme durumunu değiştirmez', () async {
    final a = AppStore();
    await a.load(dir: Directory.systemTemp.createTempSync('proE'));
    expect(a.hasDemo, isTrue);
    expect(a.ownTotals, (sheets: 0, exams: 0, students: 0));
    a.trialEndSeen = true;
    a.trialUsed.add('mastery');
    final b = AppStore();
    await b.load(dir: Directory.systemTemp.createTempSync('proF'));
    await b.restoreBackup(a.exportBackup());
    expect(b.trialEndSeen, isFalse);
    expect(b.trialUsed, isEmpty);
  });
}
