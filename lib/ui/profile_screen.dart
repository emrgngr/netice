import 'package:material_ui/material_ui.dart';
import '../core/pro.dart';
import '../core/store.dart';

import '../main.dart';
import 'account_card.dart';
import 'admin_panel_screen.dart';
import 'common_exam_ui.dart';
import 'invite_screen.dart';
import 'lan_sync_screen.dart';
import 'license_screen.dart';
import 'pro_screen.dart';
import 'results_inbox_screen.dart';
import 'school_screen.dart';
import 'service_cards.dart';
import 'download_links.dart';
import 'section_icons.dart';
import 'illustrations.dart';
import 'theme.dart';
import 'why_screen.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';
import '../core/ads.dart';
import 'ad_slot.dart';
import 'sample_reports_screen.dart';
import 'music_screen.dart';

/// Profil sekmesi: öğretmen kimliği, Netice Pro durumu, Google hesabı ve
/// yedek, okul bilgileri tek yerde.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final school = store.school;
    final email = store.googleEmail;
    final name = [store.googleName, school.teacher]
        .whereType<String>()
        .map((s) => s.trim())
        .firstWhere((s) => s.isNotEmpty, orElse: () => tr('Öğretmen'));

    final hero = HeroPanel(art: IllustrationKind.school, 
          child: Row(children: [
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: emeraldGradient,
                border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 2),
              ),
              child: Text(name.characters.first.toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Flexible(
                    child: Text(name,
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  ),
                  if (store.isPro) ...[const SizedBox(width: 8), const ProBadge()],
                ]),
                const SizedBox(height: 4),
                Text(email ?? tr('Google hesabı bağlı değil'),
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
                if (!school.isEmpty) ...[
                  const SizedBox(height: 2),
                  Text(school.name,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 12.5)),
                ],
              ]),
            ),
          ]),
        );
    final proSub = store.hasLicense
        ? tr('Kurum lisansıyla etkin: {0}', [store.license!.institution])
        : store.hasSubscription
            ? tr('Aboneliğiniz etkin. Teşekkürler!')
            : store.subscriptionOnOtherDevice
                ? tr('Pro başka bir cihazda açık · buraya almak için dokunun')
                : store.hasBonusPro
                    ? tr('Davet ödülü Pro: {0} tarihine kadar', [L10n.date(store.bonusProUntil!)])
                    : store.hasTermPass
                        ? tr('Sınav dönemi paketi: {0} tarihine kadar', [L10n.date(store.termPassUntil!)])
                        : store.inTrial
                            ? (store.trialWaiting
                                ? tr('{0} günlük deneme ilk sınavınızla başlar', [store.trialDaysLeft])
                                : tr('Ücretsiz deneme: {0} gün kaldı', [store.trialDaysLeft]))
                            : AppStore.proFreeOnThisPlatform
                                ? tr('Bilgisayar sürümünde Pro özellikleri şimdilik açık')
                                : tr('Dönem raporu, karne, veliye gönderme ve daha fazlası');
    void push(Widget w, {bool dialog = false}) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => w, fullscreenDialog: dialog));
    // Telefon ve bilgisayarda aynı düzen: yuvarlak hizmet kartları ızgarası
    // (telefonda iki sütun); ince uzun satır kutuları yok.
    {
      return Scaffold(
        appBar: AppBar(title: FitText(tr('Profil'), maxLines: 2)),
        body: LayoutBuilder(builder: (context, c) {
          final cols = serviceColumns(c.maxWidth - 32);
          return ListView(padding: EdgeInsets.fromLTRB(16, 8, 16, 40 + MediaQuery.paddingOf(context).bottom), children: [
            hero,
            const AdSlot.card(AdPage.profile, padding: EdgeInsets.only(top: 14)),
            SectionTitle(tr('Netice Pro')),
            ServiceGrid(columns: cols, children: [
              ServiceCard(section: Section.pro, title: tr('Netice Pro'), subtitle: proSub, hero: true,
                  onTap: () => push(const ProScreen(), dialog: true)),
              if (!ProService.salesDisabled)
                ServiceCard(icon: Icons.card_giftcard_rounded, color: NColors.deepEmerald, title: tr('Arkadaşını davet et'),
                    subtitle: tr('Arkadaşınıza %15 indirim, size 1 ay ek Pro'), onTap: () => push(const InviteScreen())),
              ServiceCard(section: Section.why, title: tr('Neden Netice?'),
                  subtitle: tr('Benzer uygulamalarla özellik ve fiyat karşılaştırması'), onTap: () => push(const WhyNeticeScreen())),
              ServiceCard(section: Section.samples, title: tr('Örnek raporlar'),
                  subtitle: tr('Netice\'nin hazırladığı tüm raporları örnekleriyle görün'), onTap: () => push(const SampleReportsScreen())),
              ServiceCard(icon: Icons.qr_code_2_rounded, color: NColors.deepEmerald, title: tr('Sonuçlarım'),
                  subtitle: tr('Öğrenci ve veli: karekodlu sonuç kartını okutun, sonuç bu cihazda açılır'),
                  onTap: () => push(const ResultsInboxScreen())),
              ServiceCard(section: Section.music, title: tr('Müzik'),
                  subtitle: tr('Ünlü bestecilerin telifsiz eserleri: çalışırken arka planda dinleyin'),
                  onTap: () => push(const MusicScreen())),
            ]),
            SectionTitle(tr('Kurum')),
            ServiceGrid(columns: cols, children: [
              ServiceCard(section: Section.school, title: tr('Kurum bilgileri'),
                  subtitle: school.isEmpty ? tr('Raporlarda resmi başlık için girin') : school.name,
                  onTap: () => push(const SchoolScreen())),
              ServiceCard(icon: Icons.apartment_rounded, color: const Color(0xFFB7791F), title: tr('Kurum lisansı'),
                  subtitle: store.hasLicense
                      ? tr('{0} · {1} gün kaldı', [store.license!.institution, store.license!.daysLeft(DateTime.now())])
                      : tr('Kurum kodunu girin ya da kurumunuz için bilgi alın'),
                  onTap: () => push(const LicenseScreen())),
              ServiceCard(icon: Icons.dashboard_customize_rounded, color: const Color(0xFF4F46E5), title: tr('Yönetici paneli'),
                  subtitle: tr('Tüm şubeler, ortak sınavlar ve destek gereken öğrenciler'),
                  onTap: () => AdminPanelScreen.open(context)),
              ServiceCard(icon: Icons.move_to_inbox_rounded, color: const Color(0xFF0369A1), title: tr('Ortak sınav dosyası aç'),
                  subtitle: tr('Başka öğretmenden gelen sınav veya sonuç dosyası'), onTap: () => importNeticeFile(context)),
              ServiceCard(icon: Icons.wifi_rounded, color: const Color(0xFF0E7490), title: tr('Wi-Fi ile ortak sınav al'),
                  subtitle: tr('Aynı ağdaki öğretmenden, internetsiz ve dosyasız'), onTap: () => openLanSync(context)),
            ]),
            SectionTitle(tr('Netice\'yi indirin')),
            const RoundedPanel(child: DownloadLinksPanel()),
            SectionTitle(tr('Hesap')),
            const RoundedPanel(child: AccountCard()),
          ]);
        }),
      );
    }
  }
}
