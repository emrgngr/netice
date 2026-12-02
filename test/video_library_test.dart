import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/akademi_chapters.dart';
import 'package:netice/ui/video_guide_screen.dart';
import 'package:netice/ui/video_library_screen.dart';
import 'package:netice/ui/video_offline.dart';

void main() {
  test('telefon: dikey videoların tamamı', () {
    final items = videoItems(wide: false);
    expect(items.first.section, isNull);
    expect(items.last.section, VideoGuide.promo);
    expect(VideoGuide.urlFor('tr', null, false), endsWith('/rehber_tr.mp4'));
    expect(VideoGuide.urlFor('tr', 'scan', false), endsWith('/kilavuz_scan_tr.mp4'));
    expect(VideoGuide.urlFor('tr', VideoGuide.promo, false), endsWith('/egitim_tr_dikey.mp4'));
    expect(VideoOffline.all(wide: false).length, VideoGuide.sections.length + 3);
    // Yarışma başlat (Akademi 14. bölüm) telefonda da listelenir.
    expect(items.any((i) => i.section == VideoGuide.akademiPart(14)), isTrue);
    expect(VideoGuide.urlFor('tr', VideoGuide.akademiPart(14), false), endsWith('/netice-akademi/akademi_tr_14.mp4'));
  });

  test('bilgisayar: Akademi tamamı ve 14 bölümü, yatay videolar', () {
    final items = videoItems(wide: true);
    expect(items.first.section, VideoGuide.akademiFull);
    for (var n = 1; n <= 14; n++) {
      expect(items.any((i) => i.section == VideoGuide.akademiPart(n)), isTrue);
    }
    expect(VideoGuide.urlFor('tr', VideoGuide.akademiFull), endsWith('/netice-akademi/Netice_Akademi_tr.mp4'));
    expect(VideoGuide.urlFor('tr', 'akademi_06'), endsWith('/netice-akademi/akademi_tr_06.mp4'));
    // 15 dilin hepsinde kendi dilinde Akademi; bilinmeyen dilde İngilizcesi.
    expect(VideoGuide.urlFor('de', 'akademi_06'), endsWith('/akademi_de_06.mp4'));
    expect(VideoGuide.akademiLang('xx'), 'en');
    expect(VideoGuide.urlFor('tr', 'scan', true), endsWith('/akademi_tr_06.mp4'));
    expect(VideoGuide.urlFor('tr', null, true), endsWith('/site-videolari/tr_bilgisayar.mp4'));
    expect(VideoGuide.urlFor('tr', VideoGuide.promo, true), endsWith('/egitim-videolari/egitim_tr.mp4'));
    for (final l in VideoGuide.languages) {
      expect(akademiChapterNames[l]?.length, 14, reason: l);
    }
  });

  test('internetsiz paket: bilgisayarda Akademi paketi, telefonda rehber paketi', () {
    expect(VideoOffline.packageUrl('tr', wide: true), endsWith('/netice-akademi/bilgisayar_paket_tr.zip'));
    expect(VideoOffline.packageUrl('tr', wide: false), endsWith('/rehber-videolari/rehber_paket_tr.zip'));
    final names = [for (final s in VideoOffline.all(wide: true)) VideoGuide.urlFor('tr', s, true).split('/').last];
    expect(names, containsAll(['tr_bilgisayar.mp4', 'egitim_tr.mp4', 'akademi_tr_01.mp4', 'akademi_tr_13.mp4', 'akademi_tr_14.mp4']));
  });
}
