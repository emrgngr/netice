import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/official_calendar.dart';
import '../core/pro.dart';
import '../core/progress.dart';
import 'daily_pack_screen.dart';
import 'duel_screen.dart';
import 'live_race_screen.dart';
import 'exam_day_screen.dart';
import 'exam_editor.dart';
import 'exam_picker.dart';
import 'focus_screen.dart';
import 'hap_calisma_screen.dart';
import 'hap_screen.dart';
import 'library_screen.dart';
import 'pro_deger_ui.dart';
import 'pro_kilit.dart';
import 'pro_screen.dart';
import 'promo_card.dart';
import 'question_bank_screen.dart';
import 'quiz_screen.dart';
import 'app_menu.dart';
import 'calendar_screen.dart';
import 'community_screens.dart';
import 'collection_screen.dart';
import 'score_screen.dart';
import 'tools_screen.dart';
import 'bilgi_yarisi_screen.dart';
import 'scope.dart';
import 'kolluk_rehber_screen.dart';
import 'netice_kolluk_screen.dart';
import 'security_screen.dart';
import 'shell.dart';
import 'soru_sayisi.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'update_ui.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Sıradaki konu: okunmamış ilk konu; hepsi okunduysa en zayıf konu.
  static Topic? nextTopic(Progress p) {
    final topics = Content.topicsOf(p.activeExam);
    if (topics.isEmpty) return null;
    return topics.where((t) => !p.readTopics.contains(t.id)).firstOrNull ??
        p.weakTopics(p.activeExam).firstOrNull ??
        topics.first;
  }

  static Hap? hapOfDay(String examId) {
    final haps = Content.hapsOf(examId);
    if (haps.isEmpty) return null;
    final d = DateTime.now();
    final n = DateTime(d.year, d.month, d.day).difference(DateTime(2026)).inDays;
    final hot = haps.where((h) => h.hot).toList();
    final pool = hot.isNotEmpty ? hot : haps;
    return pool[n % pool.length];
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final exam = p.exam;
    final hap = hapOfDay(exam.id);
    final weak = p.weakTopics(exam.id);

    final left = <Widget>[
      // Yeni sürüm ve mevzuat değişikliği kartları (yoksa yer kaplamaz).
      const UpdateBanner(),
      const ProDenemeKarti(),
      const ProGecisKarti(),
      const MevzuatBanner(),
      const OfficialCalendarBanner(),
      _Hero(p: p),
      const SizedBox(height: 16),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: _StreakCard(p: p)),
          const SizedBox(width: 12),
          Expanded(child: _PackCard(p: p)),
        ]),
      ),
      const SizedBox(height: 18),
      const BilgiYarisiKarti(),
      const SizedBox(height: 12),
      const MeydanKarti(),
      const SizedBox(height: 18),
      _QuickGrid(p: p),
      const SizedBox(height: 18),
      const HapCalismaKarti(),
      if (hap != null) ...[
        const SizedBox(height: 12),
        _HapOfDay(hap: hap),
      ],
    ];
    final applyId = p.exams.where((id) => p.applyDaysLeft(id) != null).firstOrNull;
    final right = <Widget>[
      if (applyId != null) ...[
        SCard(
          color: c.warn.withValues(alpha: .14),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CalendarScreen())),
          child: Row(children: [
            Icon(Icons.how_to_reg_outlined, color: c.warn),
            const SizedBox(width: 12),
            Expanded(
              child: Text(tr('{0} başvurusunun bitmesine {1} gün kaldı.', [Content.exam(applyId).name, p.applyDaysLeft(applyId)!]),
                  style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            ),
            Icon(Icons.chevron_right_rounded, color: c.mute),
          ]),
        ),
        const SizedBox(height: 12),
      ],
      _TargetCard(p: p),
      if (weak.isNotEmpty) ...[
        SectionTitle(tr('Zayıf konu radarı'), action: tr('Teste başla'), onAction: () => _weakTest(context, p, weak)),
        TileGrid(phone: 2, wide: 3, minTile: 130, children: [for (final t in weak) _WeakRow(topic: t, rate: p.topicRate(t.id)!)]),
      ],
      SectionTitle(tr('Sınavlarım'), action: tr('Düzenle'), onAction: () => ExamEditor.open(context)),
      _ExamGrid(p: p),
      const SizedBox(height: 12),
      TileGrid(phone: 2, wide: 2, minTile: 130, children: [
        FeatureTile(
          icon: Icons.backpack_outlined,
          tint: c.em,
          title: tr('Sınav günü kontrol listesi'),
          text: tr('Kimlik, giriş belgesi, bina, kalkış saati'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ExamDayScreen())),
        ),
        FeatureTile(
          icon: Icons.event_note_outlined,
          title: tr('Sınav takvimi'),
          text: tr('Sınav, başvuru ve hatırlatıcılar'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CalendarScreen())),
        ),
      ]),
      const AdSlot.card(AdPage.home, padding: EdgeInsets.only(top: 14)),
      const PromoCard(),
    ];

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.home),
      body: SafeArea(
        child: wide
            ? ListView(padding: const EdgeInsets.fromLTRB(28, 18, 28, 32), children: [
                _Header(p: p, wide: true),
                const SizedBox(height: 16),
                const SearchBox(),
                const SizedBox(height: 18),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 6, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left)),
                  const SizedBox(width: 24),
                  Expanded(flex: 5, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right)),
                ]),
              ])
            : PageBody(children: [_Header(p: p, wide: false), const SizedBox(height: 14), const SearchBox(), const SizedBox(height: 14), ...left, ...right]),
      ),
    );
  }

  static Future<void> _weakTest(BuildContext context, Progress p, List<Topic> weak) async {
    final havuz = validQuestions([for (final t in weak) ...t.questions])..shuffle();
    final n = await soruSayisiSor(context, title: tr('Zayıf konular testi'), enFazla: havuz.length, varsayilan: 20);
    if (n == null || !context.mounted) return;
    final qs = havuz.take(n).toList();
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => QuizScreen(title: tr('Zayıf konular testi'), examId: p.activeExam, questions: qs, mode: QuizMode.practice),
    ));
  }
}

class _Header extends StatelessWidget {
  final Progress p;
  final bool wide;
  const _Header({required this.p, required this.wide});

  Widget _proRozet(BuildContext context) {
    final pro = SinavPro.instance;
    return Tooltip(
      message: pro.inTrial ? tr('Pro deneme: {0} gün', [pro.trialDaysLeft]) : tr('Netice Sınav Pro'),
      child: InkWell(
        borderRadius: BorderRadius.circular(40),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
        // Telefonda yer dar: kalan gün deneme kartında ve Pro ekranında yazar.
        child: pro.paid || !wide ? const ProRozet(size: 11) : ProRozet(size: 11, text: tr('Pro deneme: {0} gün', [pro.trialDaysLeft])),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final hour = DateTime.now().hour;
    final greet = hour < 6 ? tr('İyi geceler') : hour < 12 ? tr('Günaydın') : hour < 18 ? tr('İyi günler') : tr('İyi akşamlar');
    return Row(children: [
      // Hamburger menü: uygulamadaki her şey, gruplu.
      const MenuButton(),
      const SizedBox(width: 12),
      if (!wide) const BrandLockup(height: 38),
      if (wide)
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.nickname.isEmpty ? greet : '$greet, ${p.nickname}', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('Bugün küçük bir adım, sınav günü büyük fark.'), style: TextStyle(color: c.sub)),
          ]),
        )
      else
        // Dar telefonda rozet kalan boşluğa sığacak kadar küçülür.
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: SinavPro.instance.isPro ? FittedBox(fit: BoxFit.scaleDown, child: _proRozet(context)) : null,
          ),
        ),
      if (wide && SinavPro.instance.isPro) _proRozet(context),
      if (SinavPro.instance.isPro) const SizedBox(width: 8),
      _RoundButton(icon: Icons.swap_horiz_rounded, tooltip: tr('Sınav değiştir'), onTap: () => ExamPicker.open(context)),
      const SizedBox(width: 8),
      _RoundButton(icon: Icons.person_outline_rounded, tooltip: tr('Profil'), onTap: () => Shell.go(context, 4)),
    ]);
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  const _RoundButton({required this.icon, required this.tooltip, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: c.card,
        shape: CircleBorder(side: BorderSide(color: c.line)),
        child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox.square(dimension: 46, child: Icon(icon, color: c.ink))),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final Progress p;
  const _Hero({required this.p});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final exam = p.exam;
    final days = p.daysLeft(exam.id);
    final date = p.examDate(exam.id);
    final est = p.examDateEstimated(exam.id);
    final done = p.today.answered;
    final next = HomeScreen.nextTopic(p);
    return SCard(
      gradient: heroGradient(c),
      art: 'exams',
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      radius: 26,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(exam.name.toUpperCase(),
                  style: TextStyle(color: Colors.white.withValues(alpha: .78), fontSize: 12.5, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
              const SizedBox(height: 8),
              Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                Text('$days', style: const TextStyle(color: Colors.white, fontSize: 46, fontWeight: FontWeight.w800, height: 1)),
                const SizedBox(width: 6),
                Text(tr('gün'), style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 6),
              InkWell(
                onTap: () => ExamPicker.pickDate(context, exam.id),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Flexible(
                    child: Text(
                        est
                            ? (OfficialCalendar.instance.continuousOf(exam.id) != null
                                ? tr('Sınav tarihini gir (randevuna göre)')
                                : tr('Tahmini tarih: {0}', [fmtDate(date)]))
                            : tr('Sınav günü: {0}', [fmtDate(date)]),
                        style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 13.5)),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.edit_calendar_outlined, size: 15, color: Colors.white.withValues(alpha: .7)),
                ]),
              ),
            ]),
          ),
          Ring(
            value: done / p.dailyGoal,
            size: 104,
            stroke: 10,
            color: c.acc2,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text.rich(TextSpan(children: [
                TextSpan(text: '$done', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                TextSpan(text: '/${p.dailyGoal}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white.withValues(alpha: .75))),
              ])),
              Text(tr('soru'), style: TextStyle(fontSize: 11.5, color: Colors.white.withValues(alpha: .75))),
            ]),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: Text(
              next == null
                  ? tr('Bu sınavın içeriği yakında geliyor. Geri sayım, hedef ve odak modu şimdiden çalışıyor.')
                  : tr('Bugün: {0} · {1} hap bilgi · {2} soru', [next.title, next.haps.length, validQuestions(next.questions).length]),
              style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.35, fontWeight: FontWeight.w500),
            ),
          ),
          if (next != null) ...[
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: next))),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(tr('Devam et')),
            ),
          ],
        ]),
      ]),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final Progress p;
  const _StreakCard({required this.p});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final week = p.lastWeek();
    final streak = p.liveStreak;
    return SCard(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('🔥', style: TextStyle(fontSize: 22)),
          const SizedBox(width: 6),
          Expanded(child: Text(tr('{0} gün', [streak]), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink))),
        ]),
        const SizedBox(height: 2),
        Text(p.streakAtRisk ? tr('Bugün 1 konu çalış, seri sürsün.') : tr('Seri sürüyor'),
            style: TextStyle(fontSize: 12.5, color: p.streakAtRisk ? c.accInk : c.sub, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (final d in week)
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(color: d.active ? c.em : c.line, shape: BoxShape.circle),
            ),
        ]),
        const SizedBox(height: 8),
        Text(tr('❄️ {0} dondurma hakkı', [p.freezesLeft]), style: TextStyle(fontSize: 12, color: c.mute, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

class _PackCard extends StatelessWidget {
  final Progress p;
  const _PackCard({required this.p});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final done = p.dailyPacks.contains(dayKey(DateTime.now()));
    final available = Content.exam(p.activeExam).hasContent;
    return SCard(
      padding: const EdgeInsets.all(14),
      color: done ? c.emSoft : null,
      onTap: available ? () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DailyPackScreen())) : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(done ? Icons.check_circle_rounded : Icons.bolt_rounded, color: done ? c.em : c.accInk, size: 24),
          const SizedBox(width: 6),
          Expanded(child: Text(tr('5 dakika'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink))),
        ]),
        const SizedBox(height: 2),
        Text(done ? tr('Bugünkü paket bitti') : tr('Günlük paket'), style: TextStyle(fontSize: 12.5, color: c.sub, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Text(tr('1 hap bilgi · 3 soru · 1 tekrar'), style: TextStyle(fontSize: 12, color: c.mute, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text(done ? tr('Yarın yenisi gelir') : tr('Başlamak için dokun'), style: TextStyle(fontSize: 12, color: done ? c.em : c.accInk, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class _QuickGrid extends StatelessWidget {
  final Progress p;
  const _QuickGrid({required this.p});

  @override
  Widget build(BuildContext context) {
    void push(Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
    final items = [
      if (p.exam.group == 'Güvenlik') QuickTile(icon: Icons.local_police_rounded, label: tr('Netice\nKolluk'), onTap: () => push(const NeticeKollukScreen())),
      if (p.exam.group == 'Güvenlik') QuickTile(icon: Icons.local_police_outlined, label: tr('Kolluk\nrehberi'), onTap: () => push(const KollukRehberiScreen())),
      if (p.exam.group == 'Güvenlik') QuickTile(icon: Icons.shield_outlined, label: tr('Güvenlik\nmerkezi'), onTap: () => push(const SecurityScreen())),
      QuickTile(icon: Icons.menu_book_outlined, label: tr('Konu\nözetleri'), onTap: () => Shell.go(context, 1)),
      QuickTile(icon: Icons.style_outlined, label: tr('Hap\nkartları'), onTap: () => push(const HapCalismaScreen())),
      QuickTile(icon: Icons.emoji_objects_outlined, label: tr('Bilgi\nyarışması'), onTap: () => push(const BilgiYarisiScreen())),
      QuickTile(icon: Icons.inventory_2_outlined, label: tr('Soru\nbankası'), onTap: () => push(const QuestionBankScreen())),
      QuickTile(icon: Icons.timer_outlined, label: tr('Deneme'), onTap: () => Shell.go(context, 2)),
      QuickTile(
        icon: Icons.sticky_note_2_outlined,
        label: tr('Yanlış\ndefteri'),
        badge: p.wrongBook.isEmpty ? null : '${p.wrongBook.length}',
        onTap: () => Shell.go(context, 3),
      ),
      QuickTile(icon: Icons.center_focus_strong_outlined, label: tr('Odak\nmodu'), onTap: () => push(const FocusScreen())),
      QuickTile(icon: Icons.sports_esports_rounded, label: tr('Canlı\nyarışma'), onTap: () => push(const LiveRaceSetupScreen())),
      QuickTile(icon: Icons.sports_kabaddi_outlined, label: tr('Düello'), onTap: () => push(const DuelScreen())),
      QuickTile(icon: Icons.emoji_events_outlined, label: tr('Haftalık\nlig'), onTap: () => push(const LeagueScreen())),
      QuickTile(icon: Icons.public_rounded, label: tr('Türkiye\ngeneli'), onTap: () => push(const NationalMockScreen())),
      QuickTile(icon: Icons.diversity_3_rounded, label: tr('Topluluk'), onTap: () => push(const CommunityScreen())),
      QuickTile(icon: Icons.backpack_outlined, label: tr('Sınav\ngünü'), onTap: () => push(const ExamDayScreen())),
      QuickTile(icon: Icons.headphones_rounded, label: tr('Podcast'), onTap: () => push(const LibraryScreen())),
      QuickTile(icon: Icons.calculate_outlined, label: tr('Puan\nhesapla'), onTap: () => push(const ScoreScreen())),
      QuickTile(icon: Icons.event_note_outlined, label: tr('Sınav\ntakvimi'), onTap: () => push(const CalendarScreen())),
      QuickTile(icon: Icons.hexagon_outlined, label: tr('Konu\nharitası'), onTap: () => push(const ConquerScreen())),
      QuickTile(icon: Icons.apps_rounded, label: tr('Tüm\naraçlar'), onTap: () => push(const ToolsScreen())),
    ];
    return LayoutBuilder(builder: (context, box) {
      final cols = box.maxWidth > 560 ? 6 : 4;
      return Wrap(
        runSpacing: 10,
        children: [for (final w in items) SizedBox(width: box.maxWidth / cols, child: w)],
      );
    });
  }
}

class _HapOfDay extends StatelessWidget {
  final Hap hap;
  const _HapOfDay({required this.hap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      color: c.accSoft,
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HapScreen(title: tr('Günün hap bilgisi'), haps: [hap]))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: c.acc, borderRadius: BorderRadius.circular(14)),
          child: Icon(Icons.auto_awesome, color: c.dark ? const Color(0xFF08102A) : Colors.white),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(hap.hot ? tr('GÜNÜN HAP BİLGİSİ · SINAVDA ÇIKAR') : tr('GÜNÜN HAP BİLGİSİ'),
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: .8, color: c.accInk)),
            const SizedBox(height: 6),
            Text(hap.front, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: c.ink, height: 1.35)),
            const SizedBox(height: 6),
            Text(hap.back, style: TextStyle(fontSize: 14, color: c.sub, height: 1.35)),
          ]),
        ),
      ]),
    );
  }
}

class _TargetCard extends StatelessWidget {
  final Progress p;
  const _TargetCard({required this.p});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final target = p.targets[p.activeExam];
    final now = p.recentPercent(p.activeExam);
    return SCard(
      onTap: () => ExamPicker.pickTarget(context, p.activeExam),
      child: Row(children: [
        Ring(
          value: target == null || now == null ? 0 : now / target,
          size: 64,
          stroke: 7,
          color: c.em,
          track: c.line,
          child: Text(now == null ? '–' : '%${now.round()}', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 14)),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(target == null ? tr('Hedefini belirle') : tr('Hedefim: %{0} başarı', [target]), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
            const SizedBox(height: 4),
            Text(
              target == null
                  ? tr('Hedef koyunca her denemede ne kadar yaklaştığını görürsün.')
                  : now == null
                      ? tr('İlk denemeni çöz, hedefe uzaklığını görelim.')
                      : now >= target
                          ? tr('Son denemelerde hedefin üstündesin. Böyle devam!')
                          : tr('Hedefe {0} puan kaldı.', [(target - now).round()]),
              style: TextStyle(color: c.sub, fontSize: 13, height: 1.35),
            ),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: c.mute),
      ]),
    );
  }
}

class _WeakRow extends StatelessWidget {
  final Topic topic;
  final double rate;
  const _WeakRow({required this.topic, required this.rate});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = Content.subjectOfTopic(topic.id);
    return FeatureTile(
      icon: Icons.radar_rounded,
      tint: c.bad,
      title: topic.title,
      text: s?.name ?? '',
      trailing: '%${(rate * 100).round()}',
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: topic))),
    );
  }
}

class _ExamGrid extends StatelessWidget {
  final Progress p;
  const _ExamGrid({required this.p});

  /// Karttaki ✕: sınavı kaldırır, altta "Geri al" çıkar.
  void _remove(BuildContext context, String id) {
    final at = p.exams.indexOf(id);
    final wasActive = p.activeExam == id;
    if (!p.removeExam(id)) return;
    final m = ScaffoldMessenger.of(context);
    m.hideCurrentSnackBar();
    m.showSnackBar(SnackBar(
      content: Text(tr('{0} kaldırıldı', [Content.exam(id).name])),
      action: SnackBarAction(
        label: tr('Geri al'),
        onPressed: () {
          p.addExam(id, at: at);
          if (wasActive) p.setActiveExam(id);
        },
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final one = p.exams.length == 1;
    return LayoutBuilder(builder: (context, box) {
      final w = (box.maxWidth - 12) / 2;
      return Wrap(spacing: 12, runSpacing: 12, children: [
        for (final id in p.exams)
          SizedBox(
            width: w,
            child: SCard(
              padding: const EdgeInsets.fromLTRB(14, 8, 6, 14),
              color: id == p.activeExam ? c.accSoft : null,
              onTap: () => p.setActiveExam(id),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Text(Content.exam(id).name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  ),
                  Text(tr('{0} g', [p.daysLeft(id)]), style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c.accInk)),
                  if (!one)
                    IconButton(
                      tooltip: tr('Kaldır'),
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                      padding: EdgeInsets.zero,
                      onPressed: () => _remove(context, id),
                      icon: Icon(Icons.close_rounded, size: 18, color: c.sub),
                    )
                  else
                    const SizedBox(width: 8, height: 34),
                ]),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Bar(value: p.examProgress(id)),
                    const SizedBox(height: 6),
                    Text(Content.exam(id).hasContent ? tr('%{0} tamamlandı', [(p.examProgress(id) * 100).round()]) : tr('İçerik yakında'),
                        style: TextStyle(fontSize: 12, color: c.sub)),
                  ]),
                ),
              ]),
            ),
          ),
        // Tek dokunuşla sınav ekleme: düzenleme ekranı arama kutusu açık gelir.
        SizedBox(
          width: w,
          child: SCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 22),
            color: c.card,
            onTap: () => ExamEditor.open(context, search: true),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(color: c.btn, shape: BoxShape.circle),
                child: const Icon(Icons.add_rounded, size: 20, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Flexible(child: Text(tr('Sınav ekle'), style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk))),
            ]),
          ),
        ),
      ]);
    });
  }
}
