import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../widgets.dart';
import 'phone_lists.dart';

/// Başka uygulamaların kendi ayarından yapılan işler. Telefon, bir temizlik
/// uygulamasının başka uygulamanın verisine dokunmasına izin vermez.
class GuidePage extends StatelessWidget {
  const GuidePage({super.key});

  static List<(IconData, String, String, List<String>)> steps({required bool ios}) => [
        ios
            ? (Icons.cookie_rounded, 'Safari çerezleri ve site verileri', 'Sitelerdeki oturumlarınız kapanır.',
                ['Ayarlar', 'Uygulamalar', 'Safari', 'Geçmişi ve Web Sitesi Verilerini Sil'])
            : (Icons.cookie_rounded, 'Chrome çerezleri ve önbelleği', 'Çerezleri işaretlerseniz sitelerdeki oturumlarınız kapanır. Yalnız "önbelleğe alınmış resimler"i seçerseniz kapanmaz.',
                ['Chrome', 'Üç nokta', 'Ayarlar', 'Gizlilik ve güvenlik', 'Tarama verilerini sil']),
        if (!ios)
          (Icons.language_rounded, 'Samsung İnternet çerezleri', 'Çerezleri işaretlerseniz sitelerdeki oturumlarınız kapanır.',
              ['Samsung İnternet', 'Menü', 'Ayarlar', 'Kişisel tarama verileri', 'Tarama verilerini sil']),
        (Icons.forum_rounded, 'WhatsApp kendiliğinden indirmesin', 'Gruplardan gelen her video telefona inmez, yalnız dokunduğunuz iner.',
            ['WhatsApp', 'Ayarlar', 'Depolama ve veriler', 'Otomatik medya indirme']),
        (Icons.storage_rounded, 'WhatsApp\'ın büyük dosyaları', 'Sohbet sohbet ne kadar yer kapladığını gösterir.',
            ['WhatsApp', 'Ayarlar', 'Depolama ve veriler', 'Depolama alanını yönet']),
        (Icons.send_rounded, 'Telegram önbelleği', 'Dosyalar Telegram\'da durur, gerekince yeniden iner.',
            ['Telegram', 'Ayarlar', 'Veri ve depolama', 'Depolama kullanımı']),
        ios
            ? (Icons.cloud_done_rounded, 'Fotoğrafların küçüğü telefonda kalsın', 'Özgünleri iCloud\'da durur. iCloud alanınızın yetmesi gerekir.',
                ['Ayarlar', 'Adınız', 'iCloud', 'Fotoğraflar', 'iPhone Saklama Alanını Optimize Et'])
            : (Icons.cloud_done_rounded, 'Yedeklenmiş fotoğrafları telefondan kaldırın', 'Google Fotoğraflar\'a yedeklenmiş olanlar bulutta kalır. Önce yedeğin bittiğinden emin olun.',
                ['Google Fotoğraflar', 'Profil resminiz', 'Bu cihazda yer aç']),
        (Icons.movie_filter_rounded, 'Kamerayı 4K yerine 1080p yapın', 'Yeni çekilen videolar çok daha az yer kaplar.',
            ios ? ['Ayarlar', 'Kamera', 'Video Kaydı'] : ['Kamera', 'Ayarlar', 'Video boyutu']),
      ];

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    return Scaffold(
      appBar: phoneBar(context, 'Bir daha dolmasın', 'Birer dakikalık ayarlar', () => Navigator.of(context).pop()),
      body: SafeArea(
        top: false,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
          Panel(
            color: c.emSoft, padding: const EdgeInsets.all(16),
            child: Row(children: [
              const Art('oneri', Icons.lightbulb_rounded, size: 70),
              const SizedBox(width: 14),
              Expanded(
                child: Text('Bunları telefon güvenliği gereği yalnız siz yapabilirsiniz. Menü adları telefonunuza ve sürüme göre biraz değişebilir.',
                    style: ts(14, c.ink, FontWeight.w600)),
              ),
            ]),
          ),
          const SizedBox(height: 14),
          for (final (icon, title, text, path) in steps(ios: Platform.isIOS))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Panel(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    IconDisc(icon, size: 44),
                    const SizedBox(width: 13),
                    Expanded(child: Text(title, style: ts(16, c.ink, FontWeight.w800, 1.3))),
                  ]),
                  const SizedBox(height: 9),
                  Text(text, style: ts(14, c.sub)),
                  const SizedBox(height: 12),
                  Wrap(spacing: 4, runSpacing: 7, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    for (final (i, s) in path.indexed) ...[
                      if (i > 0) Icon(Icons.chevron_right_rounded, size: 18, color: c.sub),
                      Pill(s),
                    ],
                  ]),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}
