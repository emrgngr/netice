import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/official_exams.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import 'new_exam_screen.dart';
import 'theme.dart';
import 'widgets.dart';

/// Resmî siteyi tarayıcıda açar; açılamazsa adresi gösterip kopyalatır.
Future<void> openOfficialLink(BuildContext context, String url) async {
  final uri = Uri.parse(url);
  var ok = false;
  try {
    ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!ok) {
    try {
      ok = await launchUrl(uri);
    } catch (_) {}
  }
  if (ok || !context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    behavior: SnackBarBehavior.floating,
    content: Text('${tr('Bağlantı açılamadı.')} $url'),
    action: SnackBarAction(label: tr('Kopyala'), onPressed: () => Clipboard.setData(ClipboardData(text: url))),
  ));
}

/// "Bu konuyu MEBİ'de çalış": konu adını panoya kopyalar ve MEBİ'yi açar
/// (MEBİ'de konuya doğrudan bağlantı yok; öğrenci arama kutusuna yapıştırır).
Future<void> studyOnMebi(BuildContext context, String topic) async {
  await Clipboard.setData(ClipboardData(text: topic));
  if (!context.mounted) return;
  toast(context, tr('"{0}" kopyalandı. MEBİ açılınca arama kutusuna yapıştırın.', [topic]));
  await openOfficialLink(context, mebiUrl);
}

/// Zayıf konunun yanındaki küçük "MEBİ'de çalış" düğmesi. Yalnız Türkiye'deki
/// kurumlarda görünür.
class MebiStudyButton extends StatelessWidget {
  final String topic;
  final bool compact;
  const MebiStudyButton({super.key, required this.topic, this.compact = false});

  @override
  Widget build(BuildContext context) {
    if (!officialSourcesFor(StoreScope.of(context).school)) return const SizedBox.shrink();
    final tip = tr('Bu konuyu MEBİ\'de çalış');
    if (compact) {
      return IconButton(
        tooltip: tip,
        visualDensity: VisualDensity.compact,
        icon: const Icon(Icons.school_outlined, size: 20),
        onPressed: () => studyOnMebi(context, topic),
      );
    }
    return TextButton.icon(
      onPressed: () => studyOnMebi(context, topic),
      icon: const Icon(Icons.school_outlined, size: 18),
      label: Text(tip),
    );
  }
}

/// MEBİ ve ÖSYM denemeleri: hazır düzeni seçip kitapçığı resmî siteden indirir,
/// cevap anahtarını ekleyip formları basarsınız.
class OfficialExamScreen extends StatelessWidget {
  const OfficialExamScreen({super.key});

  static String _facts(OfficialExam e) {
    final rule = e.wrongsPerCorrect == 0 ? tr('Yanlış götürmez') : tr('{0} yanlış 1 doğruyu götürür', [e.wrongsPerCorrect]);
    return tr('{0} soru · {1} şık · {2}', [e.questions, e.choices, rule]);
  }

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OfficialExamScreen()));

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final all = officialExams();
    Widget tile(OfficialExam e) => Card(
          child: ListTile(
            leading: Container(
              width: 52,
              padding: const EdgeInsets.symmetric(vertical: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: NColors.deepEmerald, borderRadius: BorderRadius.circular(10)),
              child: Text(e.exam, style: const TextStyle(color: NColors.onGreen, fontWeight: FontWeight.w800, fontSize: 13)),
            ),
            title: Text(e.part.isEmpty ? e.exam : e.part, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text('${_facts(e)}\n${e.parts.map((p) => '${p.$1} ${p.$2}').join(' · ')}'),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => NewExamScreen(official: e))),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: FitText(tr('MEBİ / ÖSYM denemesi'), maxLines: 2)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.account_balance_rounded, color: NColors.deepEmerald),
                    const SizedBox(width: 10),
                    Expanded(child: Text(tr('Resmî denemeyi kâğıtta uygulayın'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                  ]),
                  const SizedBox(height: 10),
                  for (final (i, s) in [
                    tr('Sınav türünü seçin. Soru sayıları ve dersler hazır gelir.'),
                    tr('Kitapçığı ve cevap anahtarını MEBİ\'den ya da ÖSYM\'den indirin, kitapçığı basın.'),
                    tr('Cevap anahtarı PDF\'ini Netice\'ye ekleyin, optik formları basıp kâğıtları okutun.'),
                    tr('Ders ders net, sıralama ve konu raporları hazır. Zayıf konular için MEBİ önerilir.'),
                  ].indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        CircleAvatar(
                          radius: 11,
                          backgroundColor: NColors.deepEmerald,
                          child: Text('${i + 1}', style: const TextStyle(color: NColors.onGreen, fontSize: 12, fontWeight: FontWeight.w800)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(s)),
                      ]),
                    ),
                  const SizedBox(height: 6),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    OutlinedButton.icon(
                      onPressed: () => openOfficialLink(context, mebiUrl),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(tr('MEBİ\'yi aç')),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => openOfficialLink(context, 'https://www.osym.gov.tr/SinavGrubu/Menu/323'),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(tr('ÖSYM kitapçıkları')),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Text(
                    tr('Sorular MEB ve ÖSYM\'ye aittir; Netice onları kopyalamaz ve dağıtmaz. Kitapçığı resmî siteden indirip yalnız kendi sınıfınızda kullanın.'),
                    style: t.textTheme.bodySmall,
                  ),
                ]),
              ),
            ),
            SectionTitle(tr('MEB · LGS')),
            for (final e in all.where((e) => e.org == OfficialOrg.meb)) tile(e),
            SectionTitle(tr('ÖSYM · YKS ve KPSS')),
            for (final e in all.where((e) => e.org == OfficialOrg.osym && !isSplitForm(e))) tile(e),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
              child: Text(
                tr('TYT ve KPSS (120 soru) ile tüm AYT (160 soru) tek forma, daha küçük dairelerle basılır. Büyük daire isterseniz aşağıdaki iki forma bölünmüş hâllerini kullanın; her form ayrı sınav olarak okunur.'),
                style: t.textTheme.bodySmall,
              ),
            ),
            SectionTitle(tr('İki forma bölünmüş (büyük daireli)')),
            for (final e in all.where(isSplitForm)) tile(e),
          ]),
        ),
      ),
    );
  }
}

/// Yeni sınav ekranının üstündeki resmî deneme kartı: kaynak bağlantıları ve
/// ders dağılımı.
class OfficialExamBanner extends StatelessWidget {
  final OfficialExam exam;
  const OfficialExamBanner({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.account_balance_rounded, color: NColors.deepEmerald),
            const SizedBox(width: 10),
            Expanded(child: Text(exam.title, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 6),
          Text(exam.parts.map((p) => '${p.$1} ${p.$2}').join(' · '), style: t.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(
            tr('Kitapçığı ve cevap anahtarını resmî siteden indirin. Cevap anahtarı PDF\'ini aşağıdaki "Görselden / belgeden oku" ile ekleyin; her testin numaraları 1\'den başlasa da doğru derse yerleşir. Lütfen kontrol edin.'),
            style: t.textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (final s in exam.sources)
              OutlinedButton.icon(
                onPressed: () => openOfficialLink(context, s.url),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(tr('{0}\'den indir', [s.label])),
              ),
          ]),
        ]),
      ),
    );
  }
}
