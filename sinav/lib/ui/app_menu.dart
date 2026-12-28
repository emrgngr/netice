/// Hamburger menü ve hızlı arama.
///
/// [appMenu] uygulamadaki her bölümün tek listesidir: menü (çekmece) bunu
/// gruplar hâlinde gösterir, arama da aynı listeyi konular, hap bilgiler,
/// sorular, sınavlar ve notlarla birlikte tarar. Yeni bir ekran eklenince
/// buraya da eklenir; menü ve arama kendiliğinden günceller.
library;

import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/library.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/pro.dart';
import '../core/quick_answer.dart';
import '../core/kolluk_kutuphane.dart';
import '../core/kolluk_sozluk.dart';
import '../core/kolluk_tutanak.dart';
import '../core/kolluk_vaka.dart' show kollukVakalari;
import '../core/search.dart';
import '../core/search_suggest.dart';
import '../core/search_worker.dart';
import '../core/vocab.dart';
import '../l10n/l10n.dart';
import 'ai_screens.dart';
import 'solve_screen.dart';
import 'calendar_screen.dart';
import 'collection_screen.dart';
import 'community_screens.dart';
import 'daily_pack_screen.dart';
import 'duel_screen.dart';
import 'live_race_screen.dart';
import 'exam_day_screen.dart';
import 'exam_editor.dart';
import 'exam_picker.dart';
import 'focus_screen.dart';
import 'guide_screens.dart';
import 'hap_calisma_screen.dart';
import 'hap_screen.dart';
import 'help_screen.dart';
import 'library_screen.dart';
import 'mevzuat_screen.dart';
import 'pro_screen.dart';
import 'question_bank_screen.dart';
import 'quiz_screen.dart';
import 'report.dart';
import 'bilgi_yarisi_screen.dart';
import 'scope.dart';
import 'score_screen.dart';
import 'kolluk_duyuru_screen.dart';
import 'kolluk_vaka_screen.dart';
import 'kolluk_kutuphane_screen.dart';
import 'kolluk_rehber_screen.dart';
import 'kolluk_logo.dart';
import 'mevzuat_degisiklik_screen.dart';
import 'netice_kolluk_screen.dart';
import 'security_screen.dart';
import 'share_card.dart';
import 'shell.dart';
import 'other_sites.dart';
import 'social_links.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'tools_screen.dart';
import 'topic_screen.dart';
import 'widgets.dart';
import 'word_games_screen.dart';
import 'kolluk_ana_sayfa.dart';
import 'kolluk_araclar.dart';
import 'kolluk_aday_kontrol_screen.dart';
import 'notebook_screen.dart';
import 'tests_screen.dart';
import '../core/flavor.dart';

/// Menüdeki tek satır.
class MenuEntry {
  final IconData icon;
  final String title;
  final String subtitle;

  /// Başlıkta yazmayan ama aranan sözcükler.
  final String keywords;
  final void Function(BuildContext context) open;
  const MenuEntry(this.icon, this.title, this.subtitle, this.open, {this.keywords = ''});
}

class MenuGroup {
  final IconData icon;
  final String title;
  final List<MenuEntry> items;
  const MenuGroup(this.icon, this.title, this.items);
}

/// Başlık büyük harfi: Türkçe ve Azerbaycancada i → İ, ı → I.
String _upper(String s) => const {'tr', 'az'}.contains(L10n.code) ? s.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase() : s.toUpperCase();

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
void Function(BuildContext) _to(Widget w) => (c) => _push(c, w);
void Function(BuildContext) _tab(int i) => (c) => Shell.go(c, i);

/// Uygulamadaki her şey, gruplu.
List<MenuGroup> appMenu(BuildContext context) {
  if (AppFlavor.kolluk) return _kollukMenu(context);
  final p = ProgressScope.read(context);
  final examId = p.activeExam;
  final groups = <MenuGroup>[
    MenuGroup(Icons.home_rounded, tr('Ana bölümler'), [
      MenuEntry(Icons.home_outlined, tr('Ana sayfa'), tr('Geri sayım, günlük hedef, kısayollar'), _tab(0), keywords: 'anasayfa giriş'),
      AppFlavor.kolluk
          ? MenuEntry(Icons.local_police_outlined, tr('Akademi'), tr('Teşkilatlar, mevzuat, ders anlatımı, hap bilgi, sık hatalar, soru bankası, sözlük'), _tab(1),
              keywords: 'kolluk akademi mevzuat ders konu özet')
          : MenuEntry(Icons.layers_outlined, tr('Çalış'), tr('Dersler, konu özetleri ve hap bilgiler'), _tab(1), keywords: 'ders konu özet'),
      MenuEntry(Icons.timer_outlined, tr('Deneme'), tr('Süreli denemeler ve konu testleri'), _tab(2), keywords: 'test sınav'),
      MenuEntry(Icons.sticky_note_2_outlined, tr('Defter'), tr('Yanlış defteri, işaretlediklerin, notların'), _tab(3), keywords: 'yanlış hata işaret'),
      MenuEntry(Icons.person_outline_rounded, tr('Profil ve ayarlar'), tr('Sınavlarım, hedef, dil, görünüm, yazı boyutu'), _tab(4),
          keywords: 'ayar dil tema gece gündüz yazı boyutu takma ad hedef'),
    ]),
    // Üç ana kategori menünün başında: Ulusal sınavlar, Uluslararası sınavlar ve
    // Netice Kolluk. Sınav satırı o grubu Sınavlarım listesinde açar.
    for (final s in Content.sectionsFor(L10n.code).where((s) => s.key != 'diger'))
      MenuGroup(sectionIcon(s.key), tr(s.title), [
        for (final g in s.groups)
          MenuEntry(s.key == 'ulusal' ? Icons.flag_outlined : Icons.public_rounded, groupTitle(g), g.exams.map((e) => e.name).join(', '),
              (c) => ExamPicker.open(c, focus: g.key),
              keywords: '${tr(s.title)} ${g.exams.map((e) => '${e.name} ${e.id}').join(' ')}'),
        if (s.key == 'uluslararasi')
          MenuEntry(Icons.travel_explore_rounded, tr('Diğer ülkelerin sınavları'), tr('Ülke ülke tüm sınavlar'), (c) => ExamPicker.open(c, focus: 'diger'),
              keywords: 'ülke yurt dışı'),
      ]),
    // Netice Kolluk: kolluğu ilgilendiren her şey (mevzuat, anlatım, hap, soru bankası, sözlük, kariyer).
    MenuGroup(Icons.local_police_rounded, tr('Netice Kolluk'), [
      MenuEntry(Icons.local_police_rounded, tr('Netice Kolluk'), tr('Teşkilatlar, mevzuat, ders anlatımı, hap bilgi, sık hatalar, soru bankası, sözlük'), (c) => NeticeKollukScreen.open(c),
          keywords: 'kolluk polis jandarma bekçi sahil güvenlik özel güvenlik gümrük infaz askerî tsk polis akademisi'),
      MenuEntry(Icons.account_tree_outlined, tr('Kolluk teşkilatları'), tr('Genel, yardımcı ve özel kolluk; görev alanı, yetkiler, mevzuat'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.teskilat), keywords: 'teşkilat emniyet jandarma sahil güvenlik bekçi korucu gümrük muhafaza orman zabıta infaz mit sınır'),
      MenuEntry(Icons.rule_rounded, tr('Sık yapılan hatalar ve doğru bilinen yanlışlar'), tr('Sahada ve masada en çok yapılan hatalar, doğrusu ve dayanağı'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.hatalar), keywords: 'hata yanlış doğru bilinen yanlış saha masa fezleke tutanak resmî yazı arama gözaltı müdafi'),
      MenuEntry(Icons.gavel_rounded, tr('Kolluk mevzuatı'), tr('8 bölüm: teşkilat, ceza, kamu düzeni, yabancılar, trafik, personel, askerî, yönetmelikler'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.mevzuat), keywords: 'kanun yönetmelik yönerge pvsk cmk tck 2559 resmî metin'),
      // Vitrin: tam kütüphane ve saha araçları yalnız Netice Kolluk uygulamasında.
      MenuEntry(Icons.download_rounded, tr("Netice Kolluk'u indir"), tr('Saha araçları, tercüman, tutanaklar ve tam mevzuat kütüphanesi ayrı uygulamada'),
          (_) => KollukIndirKarti.indir(),
          keywords: 'kütüphane saha tercüman tutanak kontrol listesi senaryo uygulama indir mağaza'),
      MenuEntry(Icons.menu_book_rounded, tr('Kolluk ders anlatımları'), tr('Konu konu, madde madde anlatım'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.anlatim), keywords: 'konu anlatım ders'),
      MenuEntry(Icons.medication_outlined, tr('Kolluk hap bilgileri'), tr('Sık çıkanlar, süreler ve sayılar, saha kartları'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.hap), keywords: 'hap kart süre gözaltı saha'),
      MenuEntry(Icons.inventory_2_outlined, tr('Kolluk soru bankası'), tr('Karma test, 50 soruluk prova, kanun numarası testi'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.soru), keywords: 'soru test deneme prova'),
      MenuEntry(Icons.translate_rounded, tr('Kolluk sözlüğü'), tr('Kavramlar, tanım ve dayanak maddesi'),
          (c) => NeticeKollukScreen.open(c, sekme: KollukSekme.sozluk), keywords: 'terim kavram tanım suçüstü şüpheli'),
      MenuEntry(Icons.published_with_changes_rounded, tr('Mevzuat değişiklikleri'), tr('Ne değişti, önce nasıldı, şimdi nasıl; maddenin tam metni'), (c) => MevzuatDegisiklikListesi.open(c),
          keywords: 'mevzuat değişiklik yeni kanun güncelleme resmî gazete 7593 7574 7589 7599 bildirim'),
      MenuEntry(Icons.campaign_outlined, tr('Resmî duyurular ve ilanlar'), tr('EGM, Polis Akademisi, Jandarma, JSGA, Sahil Güvenlik, MSB, ÖSYM'),
          (c) => KollukDuyuruScreen.open(c), keywords: 'duyuru haber ilan alım temin başvuru sonuç egm polis akademisi jandarma jsga msb msü ösym sahil güvenlik'),
      MenuEntry(Icons.rule_rounded, tr('Kolluk sınav şartları'), tr('Yaş, öğrenim, sağlık; resmî metinden, madde dayanaklı'),
          (c) => KollukDuyuruScreen.open(c, sekme: 1), keywords: 'şart başvuru şartı yaş sınırı öğrenim kpss harp okulu bekçi polis amirleri'),
      MenuEntry(Icons.how_to_reg_outlined, tr('Kolluk sınavlarına uygun muyum?'), tr('Doğum tarihi ve öğrenime göre başvurabileceğin sınavlar'),
          (c) => KollukDuyuruScreen.open(c, sekme: 2), keywords: 'uygun muyum yaş hesapla yaş sınırı doğum tarihi başvurabilir miyim polis jandarma asker uzman çavuş'),
      MenuEntry(Icons.table_chart_outlined, tr('Kolluk sınavları karşılaştırma'), tr('Yaş, öğrenim, sınav ve süreç yan yana'),
          (c) => KollukKarsilastirScreen.open(c), keywords: 'karşılaştır tablo polis jandarma msü astsubay bekçi itfaiye infaz'),
      MenuEntry(Icons.local_police_outlined, tr('Kolluk rehberi'), tr('Görevine göre mevzuat, saha kartları, süreler, resmî metin'), _to(const KollukRehberiScreen()),
          keywords: 'kolluk polis jandarma bekçi sahil güvenlik özel güvenlik gümrük infaz mevzuat kanun yönetmelik gözaltı arama ifade saha rehber'),
      MenuEntry(Icons.shield_outlined, tr('Güvenlik merkezi'), tr('Polis, jandarma, sahil güvenlik ve TSK sınavları'), _to(const SecurityScreen()),
          keywords: 'polis jandarma asker bekçi güvenlik askerî'),
      MenuEntry(Icons.directions_run_rounded, tr('Fiziki yeterlilik'), tr('Parkur kronometresi, haftalık plan, gelişim'), _to(const FitnessScreen()),
          keywords: 'kronometre spor parkur'),
      MenuEntry(Icons.record_voice_over_outlined, tr('Mülakat provası'), tr('Sesli soru, düşünme ve cevap süresi, öz puan'), _to(const InterviewScreen()),
          keywords: 'mülakat sözlü'),
      MenuEntry(Icons.schedule_rounded, tr('Nöbet modu'), tr('Vardiyana göre çalışma saati, 5 dk mini test'), _to(const ShiftScreen()), keywords: 'vardiya'),
      MenuEntry(Icons.military_tech_outlined, tr('Terfi ve sınav takvimi'), tr('Terfi, kurs, başvuru tarihlerin ve hatırlatıcılar'),
          _to(const PersonalDatesScreen()), keywords: 'terfi rütbe'),
      MenuEntry(Icons.gavel_rounded, tr('Güncel mevzuat'), tr('Kanunların resmî metni: mevzuat.gov.tr'), _to(const MevzuatScreen()),
          keywords: 'kanun yönetmelik mevzuat'),
    ]),
    MenuGroup(Icons.menu_book_rounded, tr('Çalış'), [
      MenuEntry(Icons.bolt_rounded, tr('Günlük 5 dakika'), tr('3 soru, 3 hap bilgi, 1 tekrar'), _to(const DailyPackScreen()), keywords: 'günlük paket seri'),
      MenuEntry(Icons.emoji_events_outlined, tr('Bilgi yarışması'), tr('Hap bilgilerle süreye karşı yarış, puanını paylaş'),
          _to(const BilgiYarisiScreen()), keywords: 'yarışma quiz bilgi yarışı günün yarışı joker puan hap'),
      MenuEntry(Icons.forum_rounded, tr('Meydan'), tr('Meslektaşlarınla fikir paylaş, soru sor'), _to(const MeydanScreen()), keywords: 'sohbet yorum forum paylaş soru sor mesaj öneri'),
      MenuEntry(Icons.style_outlined, tr('Hap kart çalışması'), tr('Kaydırarak çalış: her gün yeni kartlar, aralıklı tekrar, Keşfet akışı'),
          _to(const HapCalismaScreen()), keywords: 'hap kart flashcard tekrar ezber günlük keşfet'),
      MenuEntry(Icons.medication_outlined, tr('Hap bilgi'), tr('Dokun, çevir: "Biliyorum" ya da "Tekrar et"'),
          (c) => _push(c, HapScreen(title: tr('Hap bilgi'), haps: Content.hapsOf(examId))), keywords: 'kart flashcard'),
      MenuEntry(Icons.headphones_rounded, tr('Kütüphane ve podcast'), tr('Notların, özetlerin ve dinlediğin konular'), _to(const LibraryScreen()),
          keywords: 'podcast dinle ses not özet çıkar dosya pdf'),
      MenuEntry(Icons.picture_as_pdf_outlined, tr('PDF çıktısı al'), tr('Sınav, konu, test ve hap bilgileri PDF olarak yazdır ya da paylaş'),
          (c) => PdfExport.exam(c, examId), keywords: 'pdf yazdır çıktı paylaş indir kaydet kitapçık kağıt print'),
      MenuEntry(Icons.slow_motion_video_rounded, tr('Kısa anlatımlar'), tr('60 saniyede "Sınavda çıkar" kartları'), _to(const ShortLessonsScreen())),
      MenuEntry(Icons.hexagon_outlined, tr('Konu haritası'), tr('Konuları tek tek fethet'), _to(const ConquerScreen())),
      MenuEntry(Icons.collections_bookmark_outlined, tr('Hap koleksiyonu'), tr('Kartları topla, parlakları bul'), _to(const CollectionScreen())),
      MenuEntry(Icons.spellcheck_rounded, tr('Kelime oyunları'),
          Vocab.forExam(examId) ? tr('Eşleştir, hızlı seçim, okunuş') : tr('Dil sınavları için akademik kelimeler'), _to(const WordGamesScreen()),
          keywords: 'kelime ingilizce yds'),
      MenuEntry(Icons.center_focus_strong_outlined, tr('Odak modu'), tr('Odak modunu aç, kimlerin çalıştığını gör'), _to(const FocusScreen()),
          keywords: 'pomodoro birlikte çalış'),
      MenuEntry(Icons.auto_awesome_rounded, tr('Haftalık plan'), tr('Zayıf konularına göre 7 günlük plan'), _to(const WeeklyPlanScreen()),
          keywords: 'yapay zeka program'),
    ]),
    MenuGroup(Icons.quiz_rounded, tr('Soru ve deneme'), [
      MenuEntry(Icons.inventory_2_outlined, tr('Soru bankası'), tr('Sınava, derse, konuya göre tüm sorular; süzgeç ve arama'),
          _to(const QuestionBankScreen()), keywords: 'soru bankası test çöz konu ders zorluk çözmediklerim'),
      MenuEntry(Icons.timer_outlined, tr('Denemeler'), tr('Süreli deneme, net ve puan'), _tab(2), keywords: 'deneme sınavı'),
      MenuEntry(Icons.person_search_outlined, tr('Benim sınavım'), tr('Yalnız yanlış yaptığın konulardan; soru sayısını sen seç'), openMyExam),
      MenuEntry(Icons.error_outline_rounded, tr('Yanlış defteri'), tr('Yanlışlarını tekrar çöz'), _tab(3), keywords: 'yanlış hata'),
      MenuEntry(Icons.route_rounded, tr('Çözüm defteri'), tr('Adım adım çözüm yolları, hata türlerin, ipuçları'), _to(const SolutionBookScreen()),
          keywords: 'çözüm yolu adım adım ipucu öğretmen anlatım nasıl çözülür'),
      MenuEntry(Icons.document_scanner_outlined, tr('Fotoğraftan soru'), tr('Çözemediğin soruyu çek, adım adım öğren'), _to(const PhotoSolveScreen()),
          keywords: 'kamera foto yapay zeka'),
      MenuEntry(Icons.history_edu_outlined, tr('Resmî çıkmış sorular'), tr('ÖSYM ve MEB\'in yayımladığı kitapçıklar'), _to(const OfficialPapersScreen()),
          keywords: 'çıkmış soru ösym meb'),
      MenuEntry(Icons.verified_outlined, tr('Sorularımız nasıl hazırlanır'), tr('Özgün soru, dayanak ve denetim'), _to(const QuestionMethodScreen()),
          keywords: 'dayanak kaynak'),
      MenuEntry(Icons.copyright_outlined, tr('Açık kaynaklar ve lisanslar'), tr('Açık lisanslı soru kaynakları ve atıflar'), _to(const OpenSourcesScreen()),
          keywords: 'lisans kaynak gsm8k mit açık'),
      MenuEntry(Icons.flag_outlined, tr('Bildirdiklerim'), tr('Hata bildirdiğin sorular'), _to(const MyReportsScreen()), keywords: 'hata bildir'),
    ]),
    MenuGroup(Icons.event_note_rounded, tr('Sınav ve puan'), [
      MenuEntry(Icons.event_note_outlined, tr('Sınav takvimi'), tr('ÖSYM, MEB ve diğer kurumların resmî tarihleri'), _to(const CalendarScreen()),
          keywords: 'tarih başvuru geri sayım ösym hatırlatıcı'),
      MenuEntry(Icons.school_outlined, tr('Sınavlarım'), tr('Sınav ekle, çıkar ya da değiştir'), ExamEditor.open, keywords: 'sınav seç değiştir'),
      MenuEntry(Icons.backpack_outlined, tr('Sınav günü kontrol listesi'), tr('Kimlik, giriş belgesi, bina, kalkış saati'), _to(const ExamDayScreen())),
      MenuEntry(Icons.calculate_outlined, tr('Puan hesaplama'), tr('Netlerini yaz, tahmini puanını gör'), _to(const ScoreScreen()), keywords: 'net puan hesap'),
      MenuEntry(Icons.fact_check_outlined, tr('Cevap kontrolü'), tr('Sınav sonrası anahtarla karşılaştır'), _to(const ScoreScreen(tab: 1)),
          keywords: 'cevap anahtarı'),
      MenuEntry(Icons.map_outlined, tr('Kadro ve tercih rehberi'), tr('Tercih adımları, il il tercih listem'), _to(const PreferenceGuideScreen()),
          keywords: 'tercih kadro atama'),
    ]),
    MenuGroup(Icons.groups_rounded, tr('Yarış ve topluluk'), [
      MenuEntry(Icons.sports_esports_rounded, tr('Canlı yarışma'), tr('Arkadaşlarınla aynı anda yarış: karekodla katıl, hız puanı, sıralama'),
          _to(const LiveRaceSetupScreen()), keywords: 'yarışma kahoot quiz canlı oyun arkadaş sınıf wifi karekod pin'),
      MenuEntry(Icons.sports_kabaddi_outlined, tr('Düello'), tr('Arkadaşınla aynı soruları çöz'), _to(const DuelScreen()), keywords: 'kod arkadaş'),
      MenuEntry(Icons.emoji_events_outlined, tr('Haftalık lig'), tr('30 kişilik ligde yarış, üst lige çık'), _to(const LeagueScreen())),
      MenuEntry(Icons.public_rounded, tr('Türkiye geneli deneme'), tr('Herkes aynı soruları çözer, gerçek sıralama'), _to(const NationalMockScreen())),
      MenuEntry(Icons.diversity_3_rounded, tr('Topluluk'), tr('Lig, Türkiye geneli deneme, gruplar'), _to(const CommunityScreen())),
      MenuEntry(Icons.forum_rounded, tr('Meydan'), tr('Fikir paylaş, soru sor, cevap ver'), _to(const MeydanScreen()), keywords: 'sohbet yorum forum paylaş soru sor mesaj öneri'),
      MenuEntry(Icons.school_outlined, tr('Sınıf ve kurs grupları'), tr('Kodla katıl; öğretmen panosu ve ödev'), _to(const GroupsScreen()),
          keywords: 'öğretmen ödev sınıf'),
      MenuEntry(Icons.apartment_rounded, tr('Kurum ligi'), tr('Dershaneler ve sınıflar arası deneme ligi'), _to(const InstitutionsScreen())),
      MenuEntry(Icons.auto_stories_outlined, tr('Başarı hikâyeleri'), tr('Kazananlar nasıl çalıştı?'), _to(const StoriesScreen())),
    ]),
    MenuGroup(Icons.ios_share_rounded, tr('Paylaş'), [
      MenuEntry(Icons.family_restroom_outlined, tr('Haftalık özet'), tr('Veline ya da öğretmenine gönder'), (c) => ShareCardScreen.open(c, ShareKind.weekly),
          keywords: 'veli rapor'),
      MenuEntry(Icons.local_fire_department_outlined, tr('Seri kartı'), tr('Serini hikâyende paylaş'), (c) => ShareCardScreen.open(c, ShareKind.streak)),
    ]),
    MenuGroup(Icons.tune_rounded, tr('Ayarlar ve yardım'), [
      MenuEntry(Icons.menu_book_outlined, tr('Kullanım kılavuzu'), tr('Bölüm bölüm anlatım, PDF ve sık sorulanlar'), (c) => HelpScreen.open(c),
          keywords: 'yardım kılavuz nasıl kullanılır pdf sss destek'),
      MenuEntry(Icons.play_circle_outline_rounded, tr('Video rehber'), tr('Her bölüm için sesli video; indir ve paylaş'), (c) => HelpScreen.open(c, tab: 1),
          keywords: 'video izle tanıtım rehber paylaş instagram youtube'),
      MenuEntry(Icons.workspace_premium_outlined, tr('Netice Sınav Pro'), tr('Reklamsız, daha çok yapay zekâ, stüdyo sesli podcast'), _to(const ProScreen()),
          keywords: 'pro abonelik reklamsız satın'),
      MenuEntry(Icons.text_fields_rounded, tr('Okuma ve ses'), tr('Yazı tipi, satır aralığı, okuma hızı'), _to(const ReadingSettingsScreen()),
          keywords: 'yazı tipi font ses hız'),
      MenuEntry(Icons.apps_rounded, tr('Tüm araçlar'), tr('Araçların hepsi tek sayfada'), _to(const ToolsScreen())),
      MenuEntry(Icons.mail_outline_rounded, tr('Bize yaz'), 'info@neticeoptik.com',
          (_) => launchUrl(Uri.parse('mailto:info@neticeoptik.com?subject=Netice%20S%C4%B1nav')), keywords: 'destek iletişim e-posta'),
      MenuEntry(Icons.language_rounded, tr('Web sitesi'), 'www.neticeoptik.com/sinav',
          (_) => launchUrl(Uri.parse('https://www.neticeoptik.com/sinav'), mode: LaunchMode.externalApplication)),
    ]),
    neticeAilesiGrubu(),
  ];
  return groups;
}

/// Ailenin öbür uygulamaları; sayfalarında bütün mağaza bağlantıları vardır.
MenuGroup neticeAilesiGrubu() {
  void Function(BuildContext) ac(String adres) => (_) => launchUrl(Uri.parse(adres), mode: LaunchMode.externalApplication);
  return MenuGroup(Icons.hub_rounded, tr('Netice ailesi'), [
    MenuEntry(Icons.document_scanner_outlined, 'Netice', tr('Öğretmenler için: optik form okuma, sınav hazırlama ve analiz'), ac('https://www.neticeoptik.com/'), keywords: 'öğretmen optik form okuyucu'),
    if (AppFlavor.kolluk)
      MenuEntry(Icons.school_outlined, 'Netice Sınav', tr('Öğrenciler için: konu anlatımı, soru bankası ve denemeler'), ac('https://www.neticeoptik.com/sinav'), keywords: 'kpss yks lgs öğrenci')
    else
      MenuEntry(Icons.local_police_outlined, 'Netice Kolluk', tr('Kolluk personeli ve adayları için: mevzuat, tutanak ve sınav'), ac(AppFlavor.kollukSayfasi), keywords: 'polis jandarma bekçi'),
  ]);
}

/// Netice Kolluk uygulamasının menüsü: yalnız kolluk personeli için. Öğrenci
/// sınavlarına özgü bölümler (ulusal/uluslararası sınavlar, lig, veli, tercih,
/// kelime oyunları, ÖSYM çıkmış soruları…) burada yer almaz.
List<MenuGroup> _kollukMenu(BuildContext context) {
  void Function(BuildContext) sekme(KollukSekme s) => (c) => NeticeKollukScreen.open(c, sekme: s);
  return <MenuGroup>[
    MenuGroup(Icons.home_rounded, tr('Ana bölümler'), [
      MenuEntry(Icons.home_outlined, tr('Ana sayfa'), tr('Görevim, hızlı cevap, saha kartları, duyurular'), _tab(0), keywords: 'anasayfa giriş görev'),
      MenuEntry(Icons.gavel_outlined, tr('Mevzuat'), tr('Kanun, yönetmelik, ders anlatımı, sözlük'), _tab(1), keywords: 'kanun yönetmelik mevzuat'),
      MenuEntry(Icons.local_police_outlined, tr('Saha'), tr('Sık hatalar, hap bilgiler, teşkilatlar'), _tab(2), keywords: 'saha görev hata'),
      MenuEntry(Icons.military_tech_outlined, tr('Sınav ve kariyer'), tr('Soru bankası, provalar, görev yolu, terfi'), _tab(3), keywords: 'sınav terfi soru test'),
      MenuEntry(Icons.person_outline_rounded, tr('Profil ve ayarlar'), tr('Görevim, dil, görünüm, yazı boyutu'), _tab(4),
          keywords: 'ayar dil tema gece gündüz yazı boyutu takma ad'),
    ]),
    MenuGroup(Icons.local_police_rounded, tr('Sahada'), [
      MenuEntry(Icons.bolt_rounded, tr('Hızlı cevap ve kolluk rehberi'), tr('Soru yaz, dayanak maddesiyle kısa cevap al; internetsiz'), _to(const KollukRehberiScreen()),
          keywords: 'rehber hızlı cevap ara gözaltı arama ifade'),
      for (final (i, ad, aciklama, ac) in kollukSahaAraclari())
        MenuEntry(i, ad, aciklama, ac,
            keywords: ad == tr('Suç ve vaka rehberi')
                ? 'suç vaka soruşturma delil olay yeri ifade ilk müdahale yaralama hırsızlık tehdit hakaret aile içi şiddet uyuşturucu dolandırıcılık trafik kazası silah yağma cinsel istismar bilişim'
                : 'araç hesap süre tutanak kontrol listesi'),
      MenuEntry(Icons.grid_view_rounded, tr('Saha kartları'), tr('Durdurma, yakalama, gözaltı, arama ve diğer durumlar'), _to(const KollukSahaKartlariScreen()),
          keywords: 'saha kartı durdurma yakalama gözaltı arama'),
      MenuEntry(Icons.hourglass_bottom_rounded, tr('Süreler ve sayılar'), tr('Gözaltı, itiraz, ruhsat, disiplin… bütün süreler'), _to(const KollukSureScreen()),
          keywords: 'süre gün saat sayı'),
      MenuEntry(Icons.rule_rounded, tr('Sık yapılan hatalar ve doğru bilinen yanlışlar'), tr('Sahada ve masada en çok yapılan hatalar, doğrusu ve dayanağı'),
          sekme(KollukSekme.hatalar), keywords: 'hata yanlış saha masa fezleke tutanak'),
      MenuEntry(Icons.emoji_events_outlined, tr('Bilgi yarışması'), tr('Hap bilgilerle süreye karşı yarış, puanını paylaş'),
          _to(const BilgiYarisiScreen()), keywords: 'yarışma quiz bilgi yarışı günün yarışı joker puan hap'),
      MenuEntry(Icons.style_outlined, tr('Hap kart çalışması'), tr('Kaydırarak çalış: her gün yeni kartlar, aralıklı tekrar, Keşfet akışı'),
          _to(const HapCalismaScreen()), keywords: 'hap kart flashcard tekrar ezber günlük keşfet madde'),
      MenuEntry(Icons.medication_outlined, tr('Hap bilgiler'), tr('Madde kartları, sık çıkanlar'), sekme(KollukSekme.hap), keywords: 'hap kart madde'),
      MenuEntry(Icons.account_tree_outlined, tr('Kolluk teşkilatları'), tr('Genel, yardımcı ve özel kolluk; görev alanı, yetkiler'), sekme(KollukSekme.teskilat),
          keywords: 'teşkilat emniyet jandarma sahil güvenlik bekçi gümrük infaz'),
      MenuEntry(Icons.schedule_rounded, tr('Nöbet modu'), tr('Vardiyana göre çalışma saati, 5 dk mini test'), _to(const ShiftScreen()), keywords: 'vardiya nöbet'),
      MenuEntry(Icons.badge_outlined, tr('Görevimi değiştir'), tr('Polis, jandarma, bekçi, sahil güvenlik ve diğerleri'), gorevSec, keywords: 'görev rol birim'),
    ]),
    MenuGroup(Icons.gavel_rounded, tr('Mevzuat'), [
      MenuEntry(Icons.gavel_rounded, tr('Kolluk mevzuatı'), tr('Teşkilat, ceza, kamu düzeni, yabancılar, trafik, personel, askerî'), sekme(KollukSekme.mevzuat),
          keywords: 'kanun yönetmelik yönerge pvsk cmk tck 2559'),
      MenuEntry(Icons.local_library_rounded, tr('Mevzuat kütüphanesi'), tr('Bütün resmî metinler madde madde; her kelimede anında arama'), sekme(KollukSekme.kutuphane),
          keywords: 'kütüphane tam metin madde genelge resmî gazete'),
      MenuEntry(Icons.menu_book_rounded, tr('Ders anlatımları'), tr('Konu konu, madde madde anlatım'), sekme(KollukSekme.anlatim), keywords: 'konu anlatım ders'),
      MenuEntry(Icons.translate_rounded, tr('Kolluk sözlüğü'), tr('Kavramlar, tanım ve dayanak maddesi'), sekme(KollukSekme.sozluk), keywords: 'terim kavram tanım'),
      MenuEntry(Icons.public_rounded, tr('Güncel resmî metin'), tr('Kanunların güncel hâli: mevzuat.gov.tr'), _to(const MevzuatScreen()), keywords: 'mevzuat.gov.tr güncel'),
      MenuEntry(Icons.headphones_rounded, tr('Notlarım ve podcast'), tr('Kendi notların, özetler, dinlediğin konular'), _to(const LibraryScreen()),
          keywords: 'podcast dinle ses not özet pdf'),
      MenuEntry(Icons.picture_as_pdf_outlined, tr('PDF çıktısı al'), tr('Konu, test ve hap bilgileri PDF olarak yazdır ya da paylaş'),
          (c) => PdfExport.exam(c, ProgressScope.read(c).activeExam), keywords: 'pdf yazdır çıktı paylaş indir kaydet önizle'),
    ]),
    MenuGroup(Icons.military_tech_rounded, tr('Sınav, terfi ve kariyer'), [
      MenuEntry(Icons.inventory_2_outlined, tr('Kolluk soru bankası'), tr('Karma test, 50 soruluk prova, kanun numarası testi'), sekme(KollukSekme.soru),
          keywords: 'soru test prova'),
      MenuEntry(Icons.manage_search_rounded, tr('Tüm sorular'), tr('Derse, konuya göre süzgeç ve arama'), _to(const QuestionBankScreen()), keywords: 'soru bankası süzgeç'),
      MenuEntry(Icons.timer_outlined, tr('Denemeler'), tr('Süreli deneme, net ve puan'), _to(const TestsScreen()), keywords: 'deneme sınavı'),
      MenuEntry(Icons.error_outline_rounded, tr('Yanlış defteri'), tr('Yanlışlarını tekrar çöz'), _to(const NotebookScreen()), keywords: 'yanlış hata defter'),
      MenuEntry(Icons.person_search_outlined, tr('Benim sınavım'), tr('Yalnız yanlış yaptığın konulardan; soru sayısını sen seç'), openMyExam),
      MenuEntry(Icons.bolt_outlined, tr('Günlük 5 dakika'), tr('3 soru, 3 hap bilgi, 1 tekrar'), _to(const DailyPackScreen()), keywords: 'günlük seri'),
      MenuEntry(Icons.flag_rounded, tr('Görev yolu'), tr('Görevine göre sıralı konular ve ilerleme'), sekme(KollukSekme.basla), keywords: 'yol rol görev'),
      MenuEntry(Icons.military_tech_outlined, tr('Terfi ve sınav takvimi'), tr('Terfi, kurs, başvuru tarihlerin ve hatırlatıcılar'), _to(const PersonalDatesScreen()),
          keywords: 'terfi rütbe takvim'),
      MenuEntry(Icons.work_outline_rounded, tr('Kariyer'), tr('Kolluk sınavları, şartlar, fiziki yeterlilik, mülakat'), sekme(KollukSekme.kariyer), keywords: 'kariyer'),
      MenuEntry(Icons.rule_rounded, tr('Kolluk sınav şartları'), tr('Yaş, öğrenim, sağlık; resmî metinden'), (c) => KollukDuyuruScreen.open(c, sekme: 1),
          keywords: 'şart yaş sınırı öğrenim'),
      MenuEntry(Icons.how_to_reg_outlined, tr('Kolluk sınavlarına uygun muyum?'), tr('Doğum tarihi ve öğrenime göre'), (c) => KollukDuyuruScreen.open(c, sekme: 2),
          keywords: 'uygun muyum yaş hesapla'),
      MenuEntry(Icons.table_chart_outlined, tr('Kolluk sınavları karşılaştırma'), tr('Yaş, öğrenim, sınav ve süreç yan yana'), (c) => KollukKarsilastirScreen.open(c),
          keywords: 'karşılaştır tablo'),
      MenuEntry(Icons.monitor_weight_outlined, tr('Aday ön kontrolü'), tr('Boy-kilo hesabı ve renk görme ön testi'), (c) => KollukAdayKontrolScreen.open(c),
          keywords: 'boy kilo vki renk körlüğü görme aday'),
      MenuEntry(Icons.directions_run_rounded, tr('Fiziki yeterlilik'), tr('Parkur kronometresi, haftalık plan, gelişim'), _to(const FitnessScreen()), keywords: 'parkur spor'),
      MenuEntry(Icons.record_voice_over_outlined, tr('Mülakat provası'), tr('Sesli soru, düşünme ve cevap süresi'), _to(const InterviewScreen()), keywords: 'mülakat sözlü'),
      MenuEntry(Icons.school_outlined, tr('Kolluk sınavlarım'), tr('Hazırlandığın sınavı seç'), ExamEditor.open, keywords: 'sınav seç'),
      MenuEntry(Icons.route_rounded, tr('Çözüm defteri'), tr('Adım adım çözüm yolları, hata türlerin'), _to(const SolutionBookScreen()), keywords: 'çözüm yolu'),
    ]),
    MenuGroup(Icons.campaign_rounded, tr('Duyurular'), [
      MenuEntry(Icons.published_with_changes_rounded, tr('Mevzuat değişiklikleri'), tr('Ne değişti, önce nasıldı, şimdi nasıl; maddenin tam metni'), (c) => MevzuatDegisiklikListesi.open(c),
          keywords: 'mevzuat değişiklik yeni kanun güncelleme resmî gazete 7593 7574 7589 7599 bildirim'),
      MenuEntry(Icons.campaign_outlined, tr('Resmî duyurular ve ilanlar'), tr('EGM, Polis Akademisi, Jandarma, JSGA, Sahil Güvenlik, MSB'), (c) => KollukDuyuruScreen.open(c),
          keywords: 'duyuru haber ilan alım başvuru sonuç'),
    ]),
    MenuGroup(Icons.groups_rounded, tr('Meslektaşlarla'), [
      if (AppFlavor.canliYarismaKurabilir)
        MenuEntry(Icons.sports_esports_rounded, tr('Birim içi yarışma'), tr('Eğitimde, kursta aynı anda yarışın: karekodla katıl, sıralama'),
            _to(const LiveRaceSetupScreen()), keywords: 'yarışma canlı eğitim kurs karekod'),
      MenuEntry(Icons.sports_kabaddi_outlined, tr('Düello'), tr('Meslektaşınla aynı soruları çöz'), _to(const DuelScreen()), keywords: 'kod arkadaş'),
      MenuEntry(Icons.local_fire_department_outlined, tr('Seri kartı'), tr('Serini paylaş'), (c) => ShareCardScreen.open(c, ShareKind.streak)),
    ]),
    MenuGroup(Icons.tune_rounded, tr('Ayarlar ve yardım'), [
      MenuEntry(Icons.workspace_premium_outlined, tr('Neden Netice Kolluk?'), tr('Benzer uygulamalarla karşılaştırma'), NedenNeticeKollukScreen.open,
          keywords: 'karşılaştır rakip fark'),
      MenuEntry(Icons.menu_book_outlined, tr('Kullanım kılavuzu'), tr('Bölüm bölüm anlatım, PDF ve sık sorulanlar'), (c) => HelpScreen.open(c), keywords: 'yardım kılavuz'),
      MenuEntry(Icons.play_circle_outline_rounded, tr('Video rehber'), tr('Her bölüm için sesli video'), (c) => HelpScreen.open(c, tab: 1), keywords: 'video'),
      MenuEntry(Icons.workspace_premium_outlined, tr('Netice Kolluk Pro'), tr('Reklamsız, daha çok yapay zekâ, stüdyo sesli podcast'), _to(const ProScreen()),
          keywords: 'pro abonelik reklamsız'),
      MenuEntry(Icons.text_fields_rounded, tr('Okuma ve ses'), tr('Yazı tipi, satır aralığı, okuma hızı'), _to(const ReadingSettingsScreen()), keywords: 'yazı tipi'),
      MenuEntry(Icons.verified_outlined, tr('Sorularımız nasıl hazırlanır'), tr('Özgün soru, dayanak ve denetim'), _to(const QuestionMethodScreen()), keywords: 'dayanak'),
      MenuEntry(Icons.flag_outlined, tr('Bildirdiklerim'), tr('Hata bildirdiğin sorular'), _to(const MyReportsScreen()), keywords: 'hata bildir'),
      MenuEntry(Icons.mail_outline_rounded, tr('Bize yaz'), 'info@neticeoptik.com',
          (_) => launchUrl(Uri.parse('mailto:info@neticeoptik.com?subject=Netice%20Kolluk')), keywords: 'destek iletişim e-posta'),
      MenuEntry(Icons.language_rounded, tr('Web sitesi'), 'www.neticeoptik.com/netice-kolluk',
          (_) => launchUrl(Uri.parse(AppFlavor.websiteUrl), mode: LaunchMode.externalApplication)),
    ]),
    neticeAilesiGrubu(),
  ];
}

// ---------------------------------------------------------------------------
// Arama dizini
// ---------------------------------------------------------------------------

/// Ekranın kendi küçük dizini: özellikler, notlar ve sınavlar. Konu, hap ve
/// soru bankası (229.000+ kayıt) arka plandaki [SearchWorker] dizininde aranır.
List<SearchEntry> searchIndex(BuildContext context) => [
      for (final g in appMenu(context))
        for (final m in g.items) SearchEntry(SearchKind.feature, m.title, subtitle: m.subtitle, keywords: '${g.title} ${m.keywords}', ref: m, boost: 3),
      for (final n in Library.instance.notes) SearchEntry(SearchKind.note, n.title, subtitle: n.file, keywords: n.body.length > 4000 ? n.body.substring(0, 4000) : n.body, ref: n),
      for (final e in Content.exams) SearchEntry(SearchKind.exam, e.name, subtitle: tr(e.detail), keywords: '${e.group} ${tr(e.group)} ${e.id} ${Content.regionNames[e.region] ?? ''}', ref: e, boost: 2),
      // Netice Kolluk: suç ve vaka rehberi ile tutanak taslakları da anında bulunur.
      if (AppFlavor.kolluk) ...[
        for (final v in kollukVakalari)
          SearchEntry(SearchKind.feature, v.ad, subtitle: tr('Suç ve vaka rehberi · {0}', [v.kategori]), keywords: '${v.anahtar} ${v.ozet} suç vaka olay delil',
              ref: MenuEntry(Icons.manage_search_rounded, v.ad, v.ozet, (c) => _push(c, KollukVakaDetay(id: v.id))), boost: 4),
        for (final t in kollukTutanaklari())
          SearchEntry(SearchKind.feature, t.ad, subtitle: tr('Tutanak taslağı · {0}', [t.kategori]), keywords: 'tutanak ${t.dayanak}',
              ref: MenuEntry(Icons.description_outlined, t.ad, t.kategori, (c) => kollukTutanakAc(c, t.id)), boost: 2),
      ],
    ];

void openSearchResult(BuildContext context, SearchEntry e) {
  final p = ProgressScope.read(context);
  switch (e.ref) {
    case MenuEntry m:
      m.open(context);
    case Exam x:
      p.setActiveExam(x.id);
      Shell.go(context, 0);
    case Topic t:
      _push(context, TopicScreen(topic: t));
    case (Topic t, Hap h):
      _push(context, HapScreen(title: t.title, haps: [h, ...t.haps.where((o) => o != h)]));
    case Question q:
      final ok = validQuestions([q]);
      if (ok.isEmpty) return;
      _push(context, QuizScreen(title: tr('Arama'), examId: p.activeExam, questions: ok, mode: QuizMode.practice));
    case LibraryNote _:
      _push(context, const LibraryScreen());
  }
}

/// Ctrl+F (Mac'te Cmd+F) ya da / ile aramayı açar.
class SearchShortcuts extends StatelessWidget {
  final Widget child;
  const SearchShortcuts({super.key, required this.child});

  @override
  Widget build(BuildContext context) => CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyF, control: true): () => SearchScreen.open(context),
          const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () => SearchScreen.open(context),
          const SingleActivator(LogicalKeyboardKey.keyK, control: true): () => SearchScreen.open(context),
        },
        child: Focus(autofocus: true, child: child),
      );
}

/// Ana sayfada her zaman görünen arama kutusu (dokununca arama açılır).
class SearchBox extends StatelessWidget {
  const SearchBox({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final desktop = MediaQuery.sizeOf(context).width >= 900;
    return Material(
      color: c.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: c.line)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => SearchScreen.open(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(children: [
            Icon(Icons.search_rounded, color: c.sub),
            const SizedBox(width: 12),
            Expanded(
              child: Text(tr('Konu, soru, hap bilgi ya da özellik ara'), style: TextStyle(color: c.mute, fontSize: 15)),
            ),
            if (desktop) _Key('Ctrl F'),
          ]),
        ),
      ),
    );
  }
}

class _Key extends StatelessWidget {
  final String text;
  const _Key(this.text);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: c.bg2, borderRadius: BorderRadius.circular(8), border: Border.all(color: c.line)),
      child: Text(text, style: TextStyle(color: c.sub, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}

/// Hamburger düğmesi: menüyü açar.
class MenuButton extends StatelessWidget {
  const MenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Tooltip(
      message: tr('Menü'),
      child: Material(
        color: c.card,
        shape: CircleBorder(side: BorderSide(color: c.line)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => AppMenuDrawer.open(context),
          child: SizedBox.square(dimension: 46, child: Icon(Icons.menu_rounded, color: c.ink)),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Menü (çekmece)
// ---------------------------------------------------------------------------

class AppMenuDrawer extends StatefulWidget {
  /// Menüyü açan sayfanın bağlamı: seçilen bölüm buradan açılır (sekme geçişi için).
  final BuildContext origin;
  const AppMenuDrawer({super.key, required this.origin});

  /// Telefonda soldan açılan çekmece; geniş ekranda da aynı (yan menünün üstüne).
  static Future<void> open(BuildContext context) => showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: tr('Kapat'),
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 220),
        pageBuilder: (_, _, _) => Align(alignment: Alignment.centerLeft, child: AppMenuDrawer(origin: context)),
        transitionBuilder: (_, a, _, child) => SlideTransition(
          position: Tween(begin: const Offset(-1, 0), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
          child: child,
        ),
      );

  @override
  State<AppMenuDrawer> createState() => _AppMenuDrawerState();
}

class _AppMenuDrawerState extends State<AppMenuDrawer> {
  final _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  void _go(MenuEntry m) {
    Navigator.pop(context);
    if (widget.origin.mounted) m.open(widget.origin);
  }

  void _search(String t) {
    Navigator.pop(context);
    if (widget.origin.mounted) SearchScreen.open(widget.origin, query: t);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final w = MediaQuery.sizeOf(context).width;
    final groups = appMenu(context);
    final words = searchWords(_q.text);
    bool match(MenuGroup g, MenuEntry m) =>
        words.isEmpty || SearchEntry(SearchKind.feature, m.title, subtitle: m.subtitle, keywords: '${g.title} ${m.keywords}').score(words) != null;
    final shown = [
      for (final g in groups)
        if (g.items.any((m) => match(g, m))) (g, [for (final m in g.items) if (match(g, m)) m]),
    ];
    return Material(
      color: c.bg,
      elevation: 8,
      child: SizedBox(
        width: w < 420 ? w * .88 : 380,
        height: double.infinity,
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 8, 8),
              child: Row(children: [
                const BrandLockup(height: 34),
                const Spacer(),
                IconButton(tooltip: tr('Kapat'), onPressed: () => Navigator.pop(context), icon: Icon(Icons.close_rounded, color: c.ink)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                controller: _q,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.search,
                onSubmitted: _search,
                style: TextStyle(color: c.ink),
                decoration: InputDecoration(
                  hintText: tr('Menüde ara'), hintMaxLines: 8,
                  prefixIcon: Icon(Icons.search_rounded, color: c.sub),
                  filled: true,
                  fillColor: c.card,
                  isDense: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: c.line)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: c.line)),
                ),
              ),
            ),
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(8, 0, 8, 16), children: [
                if (_q.text.trim().isNotEmpty)
                  ListTile(
                    leading: Icon(Icons.manage_search_rounded, color: c.accInk),
                    title: Text(tr('"{0}" için konu, soru ve notlarda ara', [_q.text.trim()]), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700)),
                    onTap: () => _search(_q.text),
                  ),
                if (_q.text.trim().isEmpty && !AppFlavor.kolluk) _Kategoriler(onOpen: (go) {
                  Navigator.pop(context);
                  if (widget.origin.mounted) go(widget.origin);
                }),
                for (final (g, items) in shown) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 14, 12, 4),
                    child: Row(children: [
                      Icon(g.icon, size: 16, color: c.mute),
                      const SizedBox(width: 8),
                      Text(_upper(g.title), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8)),
                    ]),
                  ),
                  for (final m in items)
                    ListTile(
                      dense: true,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      leading: Icon(m.icon, color: c.accInk),
                      title: Text(m.title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 14.5)),
                      subtitle: Text(m.subtitle, style: TextStyle(color: c.sub, fontSize: 12.5)),
                      onTap: () => _go(m),
                    ),
                ],
                if (shown.isEmpty && _q.text.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(tr('Menüde bulunamadı. Yukarıdan konu ve sorularda ara.'), style: TextStyle(color: c.sub)),
                  ),
                // Diğer sitelerimiz (Çook Tatlı Hayat, SepetMix); Pro alınınca yok, denemede görünür.
                if (_q.text.trim().isEmpty) OtherSitesMenu(hidden: SinavPro.instance.paid),
                const SizedBox(height: 12),
                const SocialLinks(showTitle: false, size: 30),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Menünün başındaki üç ana kategori: Ulusal sınavlar, Uluslararası sınavlar,
/// Netice Kolluk.
class _Kategoriler extends StatelessWidget {
  final void Function(void Function(BuildContext) go) onOpen;
  const _Kategoriler({required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final sections = {for (final s in Content.sectionsFor(L10n.code)) s.key: s};
    int count(String k) => sections[k]?.groups.fold<int>(0, (n, g) => n + g.exams.length) ?? 0;
    final items = <(Key, IconData, String, String, void Function(BuildContext))>[
      (const ValueKey('kat-ulusal'), Icons.flag_rounded, tr('Ulusal sınavlar'), tr('{0} sınav', [count('ulusal')]), (c) => ExamPicker.open(c, focus: 'ulusal')),
      (const ValueKey('kat-uluslararasi'), Icons.public_rounded, tr('Uluslararası sınavlar'), tr('{0} sınav', [count('uluslararasi')]),
          (c) => ExamPicker.open(c, focus: 'uluslararasi')),
      (const ValueKey('kat-kolluk'), Icons.local_police_rounded, tr('Netice Kolluk'), tr('Mevzuat, soru, sözlük'), (c) => NeticeKollukScreen.open(c)),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
          child: Text(_upper(tr('Sınav kategorileri')), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8)),
        ),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final (i, it) in items.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Material(
                key: it.$1,
                color: i == 2 ? c.btn : c.card,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: i == 2 ? c.btn : c.line)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => onOpen(it.$5),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (i == 2)
                        const KollukLogo(size: 30)
                      else
                        // Premium 3B görsel (Canva); yüklenemezse eski simge.
                        Image.asset('assets/cizim/${i == 0 ? 'ulusal' : 'uluslararasi'}.webp',
                            width: 30, height: 30, errorBuilder: (_, _, _) => Icon(it.$2, color: c.accInk, size: 26)),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 36,
                        child: FitText(it.$3,
                            style: TextStyle(color: i == 2 ? Colors.white : c.ink, fontWeight: FontWeight.w800, fontSize: 12.5, height: 1.25)),
                      ),
                      const SizedBox(height: 2),
                      Text(it.$4,
                          style: TextStyle(color: i == 2 ? Colors.white.withValues(alpha: .9) : c.sub, fontSize: 11.5)),
                    ]),
                  ),
                ),
              ),
            ),
          ],
        ]),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Arama ekranı
// ---------------------------------------------------------------------------

class SearchScreen extends StatefulWidget {
  final String query;

  /// Aramayı açan sayfa: sonuç buradan açılır (sekme geçişi için).
  final BuildContext? origin;
  const SearchScreen({super.key, this.query = '', this.origin});

  static bool _open = false;

  static Future<void> open(BuildContext context, {String query = ''}) async {
    if (_open) return;
    _open = true;
    try {
      await Navigator.of(context).push(MaterialPageRoute(builder: (_) => SearchScreen(query: query, origin: context)));
    } finally {
      _open = false;
    }
  }

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final _q = TextEditingController(text: widget.query);
  final _field = FocusNode();
  List<SearchEntry>? _index;
  List<SearchEntry> _results = const [];
  List<Suggestion> _sugs = const [];
  String? _ghost; // yazılanın soluk görünen devamı
  QuickAnswer? _quick;
  int _sel = 0;

  SearchSuggest get _s => SearchSuggest.instance;

  @override
  void initState() {
    super.initState();
    _s.load().then((_) {
      if (mounted) _run();
    });
    // Netice Kolluk: resmî metinlerde tam metin arama (kütüphane hazır olunca sonuçlar yenilenir).
    if (AppFlavor.kolluk) {
      final k = KollukKutuphane.instance;
      if (!k.hazir) {
        k.hazirla().then((_) {
          if (mounted && _index != null) _run();
        });
      }
    }
  }

  /// Netice Kolluk: sorgunun geçtiği BÜTÜN mevzuat maddeleri (milisaniyeler içinde).
  KAramaSonucu? _mevzuat;
  int _ustSayi = 0;

  KAramaSonucu? _mevzuatAra(String text) {
    if (!AppFlavor.kolluk || text.trim().length < 2) return null;
    final k = KollukKutuphane.instance;
    if (!k.hazir) return null;
    final r = k.ara(text);
    return r.isabetler.isEmpty ? null : r;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_index == null) {
      _index = searchIndex(context);
      // Uygulamanın kendi adları da öneri olur (arayüz dilinde).
      _s.addExtra([
        for (final g in appMenu(context))
          for (final m in g.items) (m.title, SuggestKind.feature, 30.0),
        for (final e in Content.exams) (e.name, SuggestKind.exam, 24.0),
        for (final t in kollukSozluk) (t.terim, SuggestKind.term, 22.0),
      ]);
      _run();
    }
  }

  @override
  void dispose() {
    SearchScreen._open = false;
    _q.dispose();
    _field.dispose();
    super.dispose();
  }

  // Son aramanın numarası: eski sorguların geç gelen sonucu yok sayılır.
  int _gen = 0;

  /// Soru bankası dizini henüz hazırlanıyorsa (uygulama yeni açıldıysa) true.
  bool _waiting = false;

  void _run() {
    final text = _q.text;
    final gen = ++_gen;
    final words = searchWords(text);
    final local = [for (final e in runSearch(_index!, text, perKind: 8, limit: 48)) (e, e.score(words) ?? 0)];
    final sugs = _s.suggest(text, limit: 8);
    final worker = SearchWorker.instance;
    final mevzuat = _mevzuatAra(text);
    void show(List<(SearchEntry, double)> hits, QuickAnswer? quick) {
      final all = [...local, ...hits]..sort((a, b) => b.$2.compareTo(a.$2));
      // Netice Kolluk: önce en iyi özellik/vaka eşleşmeleri, hemen ardından resmî metindeki maddeler.
      final ust = [for (final (e, sc) in all.take(3)) if (e.kind == SearchKind.feature && sc >= 10) e];
      _results = [...ust, for (final (e, _) in all.take(48)) if (!ust.contains(e)) e];
      _ustSayi = ust.length;
      _quick = quick;
      _sugs = sugs;
      _ghost = SearchSuggest.completionOf(text, sugs);
      _sel = 0;
    }

    if (words.isEmpty) {
      setState(() {
        _waiting = false;
        show(const [], null);
        _mevzuat = null;
      });
      return;
    }
    // Dizin hazırsa sonuç milisaniyeler içinde gelir; ekran o zaman bir kez
    // yenilenir (titreme olmaz). Hazır değilse yerel sonuçlar hemen gösterilir.
    if (!worker.ready) {
      setState(() {
        _waiting = true;
        show(const [], null);
        _mevzuat = mevzuat;
      });
    } else {
      setState(() {
        _sugs = sugs;
        _ghost = SearchSuggest.completionOf(text, sugs);
        // Mevzuat sonuçları soru bankasını beklemez: harf yazılır yazılmaz görünür.
        _mevzuat = mevzuat;
        if (_ustSayi > _results.length) _ustSayi = _results.length;
      });
    }
    worker.search(text, perKind: 8, limit: 48).then((r) {
      if (!mounted || gen != _gen) return;
      setState(() {
        _waiting = false;
        show(r.hits, r.quick);
        _mevzuat = mevzuat;
      });
    });
  }

  /// Öneriyi kutuya yazar ve arar.
  void _use(String text, {bool record = true}) {
    _q.value = TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
    if (record) _s.record(text);
    _run();
    _field.requestFocus();
  }

  /// Soluk görünen devamı kabul eder (Tab, → ya da tamamla düğmesi).
  bool _acceptGhost() {
    final g = _ghost;
    if (g == null) return false;
    final t = _q.text + g;
    _q.value = TextEditingValue(text: t, selection: TextSelection.collapsed(offset: t.length));
    _run();
    return true;
  }

  void _pick(SearchEntry e) {
    final o = widget.origin;
    _s.record(_q.text.trim().length >= 3 ? _q.text : e.title);
    Navigator.pop(context);
    if (o != null && o.mounted) openSearchResult(o, e);
  }

  /// Arama sayfasını kapatıp açan sayfada [go] çalıştırır.
  void _go(void Function(BuildContext) go) {
    final o = widget.origin;
    Navigator.pop(context);
    if (o != null && o.mounted) go(o);
  }

  KeyEventResult _key(FocusNode _, KeyEvent ev) {
    if (ev is! KeyDownEvent && ev is! KeyRepeatEvent) return KeyEventResult.ignored;
    final k = ev.logicalKey;
    if (k == LogicalKeyboardKey.tab && _ghost != null) {
      _acceptGhost();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowRight && _ghost != null && _q.selection.isCollapsed && _q.selection.baseOffset == _q.text.length) {
      _acceptGhost();
      return KeyEventResult.handled;
    }
    if (_results.isNotEmpty && (k == LogicalKeyboardKey.arrowDown || k == LogicalKeyboardKey.arrowUp)) {
      setState(() => _sel = (_sel + (k == LogicalKeyboardKey.arrowDown ? 1 : -1)) % _results.length);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.escape) {
      Navigator.pop(context);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  static String _kindName(SearchKind k) => switch (k) {
        SearchKind.feature => tr('Özellikler'),
        SearchKind.exam => tr('Sınavlar'),
        SearchKind.topic => tr('Konular'),
        SearchKind.hap => tr('Hap bilgiler'),
        SearchKind.question => tr('Sorular'),
        SearchKind.note => tr('Notlarım'),
        SearchKind.madde => tr('Mevzuat maddeleri'),
      };

  static IconData _kindIcon(SearchKind k) => switch (k) {
        SearchKind.feature => Icons.apps_rounded,
        SearchKind.exam => Icons.school_outlined,
        SearchKind.topic => Icons.menu_book_outlined,
        SearchKind.hap => Icons.medication_outlined,
        SearchKind.question => Icons.quiz_outlined,
        SearchKind.note => Icons.sticky_note_2_outlined,
        SearchKind.madde => Icons.gavel_rounded,
      };

  static IconData _sugIcon(SuggestKind k) => switch (k) {
        SuggestKind.recent => Icons.history_rounded,
        SuggestKind.topic => Icons.menu_book_outlined,
        SuggestKind.subject => Icons.class_outlined,
        SuggestKind.hap => Icons.medication_outlined,
        SuggestKind.phrase => Icons.search_rounded,
        SuggestKind.feature => Icons.apps_rounded,
        SuggestKind.exam => Icons.school_outlined,
        SuggestKind.term => Icons.gavel_rounded,
      };

  /// Öneri satırı: yazılan kısım normal, tamamlanan kısım kalın (arama motorlarındaki gibi).
  Widget _sugRow(Suggestion s) {
    final c = context.c;
    final q = foldSearch(_q.text);
    final base = TextStyle(color: c.ink, fontSize: 15.5);
    final pre = s.folded.startsWith(q) && foldSearch(s.text.substring(0, math.min(_q.text.trim().length, s.text.length))) == q
        ? _q.text.trim().length
        : 0;
    return InkWell(
      onTap: () => _use(s.text),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(children: [
          Icon(_sugIcon(s.kind), size: 20, color: s.kind == SuggestKind.recent ? c.accInk : c.sub),
          const SizedBox(width: 14),
          Expanded(
            child: Text.rich(
              TextSpan(children: [
                TextSpan(text: s.text.substring(0, pre), style: base),
                TextSpan(text: s.text.substring(pre), style: base.copyWith(fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
          Tooltip(
            message: tr('Kutuya al'),
            child: InkWell(
              borderRadius: BorderRadius.circular(99),
              onTap: () => _use('${s.text} ', record: false),
              child: Padding(padding: const EdgeInsets.all(6), child: Icon(Icons.north_west_rounded, size: 18, color: c.mute)),
            ),
          ),
        ]),
      ),
    );
  }

  /// Kutu boşken: son aramalar ve sık arananlar.
  Widget _start() {
    final c = context.c;
    final p = ProgressScope.read(context);
    final recent = _s.recent;
    // Etkin sınavın en çok sorulan konuları + herkesin sık aradıkları.
    final topTopics = [...Content.topicsOf(p.activeExam)]..sort((a, b) => b.questions.length.compareTo(a.questions.length));
    final popular = <String>{
      for (final t in topTopics.take(6)) t.title,
      for (final s in [tr('İfade alma'), tr('Gözaltı süresi'), tr('Anayasa'), tr('Paragraf'), tr('Podcast'), tr('Puan hesaplama'), tr('Sınav takvimi'), tr('Düello'), tr('Mülakat'), tr('PDF çıktısı al')]) s,
    };
    Widget chip(String s, {IconData? icon, VoidCallback? onDelete}) => InputChip(
          avatar: icon == null ? null : Icon(icon, size: 18, color: c.accInk),
          label: Text(s),
          onPressed: () => _use(s),
          onDeleted: onDelete,
          deleteIcon: onDelete == null ? null : const Icon(Icons.close_rounded, size: 16),
        );
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text(tr('Ne arıyorsun?'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
      const SizedBox(height: 6),
      Text(tr('Yazmaya başla: sık sorulan kelimeler, ifadeler ve konular anında önerilir. Tab ya da → ile tamamla. İnternet gerekmez.'),
          style: TextStyle(color: c.sub)),
      if (recent.isNotEmpty) ...[
        const SizedBox(height: 18),
        Row(children: [
          Expanded(child: Text(_upper(tr('Son aramaların')), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8))),
          TextButton(onPressed: () => setState(_s.clearHistory), child: Text(tr('Temizle'))),
        ]),
        const SizedBox(height: 4),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final r in recent) chip(r, icon: Icons.history_rounded, onDelete: () => setState(() => _s.removeRecent(r))),
        ]),
      ],
      const SizedBox(height: 18),
      Text(_upper(tr('Sık arananlar')), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [for (final s in popular) chip(s, icon: Icons.trending_up_rounded)]),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final empty = _q.text.trim().isEmpty;
    final fieldStyle = TextStyle(color: c.ink, fontSize: 17);
    final rows = <Widget>[];
    SearchKind? last;
    // Netice Kolluk: güçlü özellik eşleşmelerinden hemen sonra, yazılan ifadenin geçtiği bütün mevzuat.
    final mevzuatYeri = _mevzuat == null ? -1 : math.min(_ustSayi, _results.length);
    for (var i = 0; i <= _results.length; i++) {
      if (i == mevzuatYeri) {
        rows.add(KollukAramaPaneli(sonuc: _mevzuat!, git: _go));
        last = null;
      }
      if (i == _results.length) break;
      final e = _results[i];
      if (e.kind != last) {
        last = e.kind;
        rows.add(Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Text(_upper(_kindName(e.kind)), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8)),
        ));
      }
      final icon = e.ref is MenuEntry ? (e.ref as MenuEntry).icon : _kindIcon(e.kind);
      rows.add(ListTile(
        selected: i == _sel,
        selectedTileColor: c.accSoft,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: Icon(icon, color: c.accInk),
        title: Text(e.title, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
        subtitle: e.subtitle.isEmpty
            ? null
            : Text(e.subtitle, style: TextStyle(color: c.sub, fontSize: 12.5)),
        onTap: () => _pick(e),
      ));
    }
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        titleSpacing: 0,
        title: Focus(
          onKeyEvent: _key,
          child: Stack(alignment: AlignmentDirectional.centerStart, children: [
            // Önerinin devamı yazılanın hemen arkasında soluk görünür.
            if (_ghost != null)
              IgnorePointer(
                child: Text.rich(
                  TextSpan(children: [
                    TextSpan(text: _q.text, style: fieldStyle.copyWith(color: Colors.transparent)),
                    TextSpan(text: _ghost, style: fieldStyle.copyWith(color: c.mute)),
                  ]),
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  softWrap: false,
                ),
              ),
            TextField(
              controller: _q,
              focusNode: _field,
              autofocus: true,
              onChanged: (_) => _run(),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) {
                if (_results.isNotEmpty) {
                  _pick(_results[_sel]);
                } else if (_q.text.trim().isNotEmpty) {
                  _s.record(_q.text);
                }
              },
              style: fieldStyle,
              decoration: InputDecoration(
                hintText: tr('Konu, soru, hap bilgi ya da özellik ara'), hintMaxLines: 8,
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintStyle: TextStyle(color: c.mute),
              ),
            ),
          ]),
        ),
        actions: [
          if (_ghost != null)
            IconButton(
              tooltip: tr('Tamamla'),
              onPressed: _acceptGhost,
              icon: const Icon(Icons.keyboard_tab_rounded),
            ),
          if (!empty)
            IconButton(
              tooltip: tr('Temizle'),
              onPressed: () {
                _q.clear();
                _run();
              },
              icon: const Icon(Icons.close_rounded),
            ),
        ],
      ),
      body: empty
          ? _start()
          : _results.isEmpty && _quick == null && _sugs.isEmpty && _mevzuat == null && !_waiting
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(tr('"{0}" için sonuç yok. Başka bir sözcük dene.', [_q.text.trim()]),
                        textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
                  ),
                )
              : ListView(padding: const EdgeInsets.fromLTRB(8, 0, 8, 24), children: [
                  // Öneriler: yazmaya başlayınca en sık sorulan ifadeler, konular ve kendi aramaların.
                  if (_sugs.isNotEmpty) ...[
                    for (final s in _sugs.take(_results.isEmpty ? 8 : 5)) _sugRow(s),
                    Divider(color: c.line, height: 12),
                  ],
                  if (_waiting)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                      child: Row(children: [
                        const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                        const SizedBox(width: 10),
                        Expanded(child: Text(tr('Soru bankası hazırlanıyor…'), style: TextStyle(color: c.sub))),
                      ]),
                    ),
                  if (_quick case final q?)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 12, 8, 4),
                      child: QuickAnswerCard(
                        answer: q,
                        onTopic: () => _go((c) => _push(c, TopicScreen(topic: q.topic))),
                        onQuiz: () => _go((c) {
                          final qs = validQuestions(q.topic.questions);
                          if (qs.isEmpty) return;
                          _push(c, QuizScreen(title: q.topic.title, examId: ProgressScope.read(c).activeExam, questions: qs, mode: QuizMode.practice));
                        }),
                      ),
                    ),
                  ...rows,
                ]),
    );
  }
}


/// Aramanın üstündeki "Hızlı cevap" kartı: kısa bilgi, dayanak, resmî metnin
/// güncellik tarihi ve resmî kaynak bağlantısı; konuya ve sorulara geçiş.
class QuickAnswerCard extends StatelessWidget {
  final QuickAnswer answer;
  final VoidCallback onTopic;
  final VoidCallback onQuiz;
  const QuickAnswerCard({super.key, required this.answer, required this.onTopic, required this.onQuiz});

  static String _tarih(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final a = answer;
    final ks = a.kanunlar;
    final kaynak = ks.isNotEmpty ? ks.map((k) => k.ad).join(', ') : (a.topic.source ?? a.topic.title);
    final gun = ks.map((k) => k.metinGunu).whereType<DateTime>().fold<DateTime?>(null, (m, d) => m == null || d.isBefore(m) ? d : m);
    Widget part(QuickPart p, {bool main = false}) => Padding(
          padding: EdgeInsets.only(top: main ? 6 : 10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.heading, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: main ? 16 : 14)),
            const SizedBox(height: 3),
            Text(p.text, style: TextStyle(color: main ? c.ink : c.sub, fontSize: main ? 14.5 : 13.5, height: 1.4)),
          ]),
        );
    return SCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.bolt_rounded, color: c.accInk, size: 20),
          const SizedBox(width: 6),
          Text(tr('Hızlı cevap'), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 13, letterSpacing: .4)),
          const Spacer(),
          Flexible(child: Text(a.topic.title, style: TextStyle(color: c.mute, fontSize: 12))),
        ]),
        part(a.main, main: true),
        for (final p in a.more) part(p),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: c.bg2, borderRadius: BorderRadius.circular(12)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Kaynak: {0}', [kaynak]), style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
            if (gun != null) ...[
              const SizedBox(height: 2),
              Text(tr('Resmî metne göre güncellendi: {0}', [_tarih(gun)]), style: TextStyle(color: c.sub, fontSize: 12.5)),
            ],
          ]),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          FilledButton.icon(
            onPressed: onTopic,
            style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
            icon: const Icon(Icons.menu_book_outlined, size: 18),
            label: Text(tr('Konunun tamamı')),
          ),
          OutlinedButton.icon(onPressed: onQuiz, icon: const Icon(Icons.quiz_outlined, size: 18), label: Text(tr('Soru çöz'))),
          if (ks.isNotEmpty)
            OutlinedButton.icon(
              onPressed: () => ks.length == 1 ? openKanun(ks.first) : MevzuatScreen.open(context, topicId: a.topic.id),
              icon: const Icon(Icons.gavel_rounded, size: 18),
              label: Text(tr('Resmî metin')),
            ),
        ]),
      ]),
    );
  }
}
