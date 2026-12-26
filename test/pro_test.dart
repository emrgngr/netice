import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/pro.dart';
import 'package:netice/core/store.dart';

void main() {
  setUp(() => AppStore.proFreeOnThisPlatform = false);

  test('30 günlük deneme ilk gerçek sınavla başlar, sonra Pro kilitlenir', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('pro'));
    // Yalnız örnek veriler var: Pro açık, süre işlemiyor.
    expect(s.exams, isNotEmpty);
    expect(s.trialWaiting, isTrue);
    expect(s.trialStart, isNull);
    expect(s.isPro, isTrue);
    expect(s.trialDaysLeft, 30);
    s.exams.add(Exam(id: 'e1', name: 'Deneme', className: '9-A', date: DateTime.now(), choiceCount: 4, questions: const []));
    s.commit();
    expect(s.trialWaiting, isFalse);
    expect(s.trialStart, isNotNull);
    expect(s.trialDaysLeft, 30);
    s.trialStart = DateTime.now().subtract(const Duration(days: 29));
    expect(s.isPro, isTrue);
    s.trialStart = DateTime.now().subtract(const Duration(days: 31));
    expect(s.isPro, isFalse);
    s.setSchool(const SchoolInfo(name: 'Okul', officialHeader: true));
    expect(s.reportSchool.official, isFalse, reason: 'resmi başlık Pro özelliği');
    s.confirmPro(proYearlyId);
    expect(s.isPro, isTrue);
    expect(s.reportSchool.official, isTrue);
  });

  test('hiç sınav eklenmezse deneme 30 gün sonra kendiliğinden başlar', () {
    final s = AppStore()..installedAt = DateTime.now().subtract(const Duration(days: 40));
    expect(s.trialWaiting, isFalse);
    expect(s.trialDaysLeft, 20);
    s.installedAt = DateTime.now().subtract(const Duration(days: 61));
    expect(s.isPro, isFalse);
  });

  test('son 3 günde kart, bitince bir kez tam ekran özet çıkar', () {
    final s = AppStore()..trialStart = DateTime.now().subtract(const Duration(days: 20));
    expect(s.trialEndingSoon, isFalse);
    expect(s.trialEndDue, isFalse);
    s.noteTrialUse('termReport');
    s.noteTrialUse('termReport');
    expect(s.trialUsed, ['termReport']);
    s.trialStart = DateTime.now().subtract(const Duration(days: 28));
    expect(s.trialEndingSoon, isTrue);
    s.dismissTrialNotice();
    expect(s.trialEndingSoon, isFalse);
    s.trialStart = DateTime.now().subtract(const Duration(days: 31));
    expect(s.trialEndingSoon, isFalse);
    expect(s.trialEndDue, isTrue);
    s.markTrialEndSeen();
    expect(s.trialEndDue, isFalse);
    s.trialNoticeSeen = 0;
    s.trialStart = DateTime.now().subtract(const Duration(days: 61));
    expect(s.trialEndDue, isFalse, reason: 'çoktan bitmiş deneme için ekran açılmaz');
    s.trialStart = DateTime.now().subtract(const Duration(days: 31));
    s.confirmPro(proYearlyId);
    expect(s.trialEndDue, isFalse, reason: 'abone görmez');
  });

  test('deneme bilgisi kaydedilir, yedekten gelmez', () async {
    final dir = Directory.systemTemp.createTempSync('proD');
    final a = AppStore();
    await a.load(dir: dir);
    a.trialStart = DateTime(2026, 1, 1);
    a.trialUsed.add('termReport');
    await a.save();
    final a2 = AppStore();
    await a2.load(dir: dir);
    expect(a2.trialStart, DateTime(2026, 1, 1));
    expect(a2.trialUsed, ['termReport']);
    final b = AppStore();
    await b.load(dir: Directory.systemTemp.createTempSync('proE'));
    await b.restoreBackup(a.exportBackup());
    expect(b.trialStart, isNull);
    expect(b.trialUsed, isEmpty);
    expect(b.inTrial, isTrue);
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
}
