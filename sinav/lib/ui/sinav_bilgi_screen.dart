import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/kolluk_sartlar.dart';
import '../core/models.dart';
import '../core/sinav_mevzuat.dart';
import '../l10n/l10n.dart';
import 'kolluk_duyuru_screen.dart';
import 'kolluk_kutuphane_screen.dart';
import 'question_bank_screen.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

/// "2,5" (Türkçe ondalık), tam sayılar kuyruksuz.
String _sayi(num v) => v == v.roundToDouble() ? '${v.round()}' : v.toString().replaceAll('.', ',');

String birimMetni(num v, Birim b) => switch (b) {
      Birim.soru => tr('{0} soru', [_sayi(v)]),
      Birim.yuzde => '%${_sayi(v)}',
      Birim.puan => tr('{0} puan', [_sayi(v)]),
      Birim.gorev => tr('{0} görev', [_sayi(v)]),
      Birim.dakika => tr('{0} dakika', [_sayi(v)]),
    };

String turMetni(DagilimTablosu t) => switch (t.tur) {
      DagilimTuru.mevzuat => tr('Yönetmelikte yazılı'),
      DagilimTuru.kilavuz => tr('Resmî kaynaktan'),
      DagilimTuru.yaklasik => tr('Resmî değil, yaklaşık'),
    };

/// Satırın çalışılacak konuları (bu uygulamada bulunanlar).
List<Topic> satirKonulari(DagilimSatiri s) => [
      for (final id in s.konular) ?Content.topic(id),
      for (final d in s.dersler) ...Content.ders(d)?.topics ?? const <Topic>[],
    ];

class _TurRozeti extends StatelessWidget {
  final DagilimTablosu t;
  const _TurRozeti(this.t);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final resmi = t.tur != DagilimTuru.yaklasik;
    return Pill(turMetni(t), bg: resmi ? c.emSoft : c.accSoft, fg: resmi ? c.em : c.accInk);
  }
}

/// Bölüm adı, sayı ve payı gösteren çubuk. Konusu varsa dokununca konular açılır.
class _Satir extends StatelessWidget {
  final DagilimSatiri s;
  final DagilimTablosu t;
  final num enBuyuk;
  const _Satir({required this.s, required this.t, required this.enBuyuk});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final konular = satirKonulari(s);
    final n = s.sayi;
    final soru = n != null && t.birim == Birim.yuzde && t.soru != null ? ' · ${tr('{0} soru', [_sayi(n * t.soru! / 100)])}' : '';
    return InkWell(
      onTap: konular.isEmpty ? null : () => _konulariAc(context, s, konular),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr(s.bolum), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.3)),
              if (konular.isNotEmpty)
                Text(tr('{0} konu · {1} soruluk banka', [konular.length, fmtInt(konular.fold(0, (a, x) => a + x.questions.length))]), style: TextStyle(color: c.sub, fontSize: 12)),
              if (n != null) ...[
                const SizedBox(height: 6),
                Bar(value: enBuyuk == 0 ? 0 : n / enBuyuk, height: 6, color: c.btn),
              ],
            ]),
          ),
          const SizedBox(width: 12),
          if (n != null) Text('${birimMetni(n, t.birim)}$soru', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900, fontSize: 14.5)),
          if (konular.isNotEmpty) Icon(Icons.chevron_right_rounded, color: c.mute, size: 20),
        ]),
      ),
    );
  }
}

void _konulariAc(BuildContext context, DagilimSatiri s, List<Topic> konular) {
  final nav = Navigator.of(context);
  if (konular.length == 1) {
    nav.push(MaterialPageRoute(builder: (_) => TopicScreen(topic: konular.first)));
    return;
  }
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.c.bg,
    builder: (ctx) {
      final c = ctx.c;
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: .7,
        maxChildSize: .95,
        builder: (_, ctrl) => ListView(controller: ctrl, padding: const EdgeInsets.fromLTRB(18, 18, 18, 30), children: [
          Text(tr(s.bolum), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 20)),
          const SizedBox(height: 4),
          Text(tr('Bu bölüm için çalışılacak konular'), style: TextStyle(color: c.sub)),
          const SizedBox(height: 12),
          TileGrid(children: [
            for (final t in konular)
              FeatureTile(
                icon: Icons.menu_book_outlined,
                title: t.title,
                text: tr('{0} soru', [fmtInt(t.questions.length)]),
                onTap: () {
                  Navigator.pop(ctx);
                  nav.push(MaterialPageRoute(builder: (_) => TopicScreen(topic: t)));
                },
              ),
          ]),
        ]),
      );
    },
  );
}

num _enBuyuk(DagilimTablosu t) => t.satirlar.fold<num>(0, (a, s) => (s.sayi ?? 0) > a ? s.sayi! : a);

String _toplam(DagilimTablosu t) => [
      if (t.soru != null) tr('{0} soru', [t.soru!]),
      if (t.dakika != null) tr('{0} dakika', [t.dakika!]),
    ].join(' · ');

/// Sınavın kendi sayfasındaki bilgi kartı: soru dağılımının özeti ve dayanak.
/// Dokununca [SinavBilgiScreen] açılır.
class SinavBilgiKarti extends StatelessWidget {
  final String examId;
  const SinavBilgiKarti({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    final m = sinavMevzuati(examId);
    if (m == null) return const SizedBox.shrink();
    final c = context.c;
    final t = m.tablolar.firstOrNull;
    final ilk = [...?t?.satirlar];
    if (t != null && ilk.any((s) => s.sayi != null)) ilk.sort((a, b) => (b.sayi ?? -1).compareTo(a.sayi ?? -1));
    final kalan = ilk.length - 6;
    return SCard(
      key: ValueKey('sinav-bilgi-$examId'),
      onTap: () => SinavBilgiScreen.open(context, examId),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.fact_check_outlined, color: c.accInk),
          const SizedBox(width: 10),
          Expanded(child: Text(tr('Hangi konudan kaç soru?'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16.5))),
          Icon(Icons.chevron_right_rounded, color: c.mute),
        ]),
        if (t != null) ...[
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
            _TurRozeti(t),
            if (_toplam(t).isNotEmpty) Text(_toplam(t), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700, fontSize: 13)),
          ]),
          if (t.baslik.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(tr(t.baslik), style: TextStyle(color: c.sub, fontSize: 13, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final s in ilk.take(6))
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: c.bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: c.line)),
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: tr(s.bolum), style: TextStyle(color: c.ink, fontWeight: FontWeight.w600)),
                  if (s.sayi != null) TextSpan(text: '  ${t.birim == Birim.yuzde && t.soru != null ? tr('{0} soru', [_sayi(s.sayi! * t.soru! / 100)]) : birimMetni(s.sayi!, t.birim)}', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900)),
                ]), style: const TextStyle(fontSize: 13)),
              ),
            if (kalan > 0)
              Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(tr('+{0} bölüm daha', [kalan]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700, fontSize: 13))),
          ]),
        ],
        const SizedBox(height: 10),
        Text(tr('Yasal dayanak ve konu konu dağılım için dokun.'), style: TextStyle(color: c.sub, fontSize: 12.5)),
      ]),
    );
  }
}

/// Sınav bilgi kartının tamamı: dağılım tabloları, yasal dayanak, resmî sayfa.
class SinavBilgiScreen extends StatelessWidget {
  final String examId;
  const SinavBilgiScreen({super.key, required this.examId});

  static void open(BuildContext context, String examId) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => SinavBilgiScreen(examId: examId)));

  static void _ac(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final e = Content.exam(examId);
    final m = sinavMevzuati(examId);
    if (m == null) return Scaffold(appBar: AppBar(title: Text(tr('Sınav bilgi kartı'))));
    final dayanaklar = [...m.dayanaklar, ...ilgiliMetinler(examId)];
    final yaklasik = m.tablolar.any((t) => t.tur == DagilimTuru.yaklasik);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sınav bilgi kartı'), maxLines: 2)),
      body: PageBody(max: 900, children: [
        SCard(
          gradient: heroGradient(c),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr(e.name), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21, height: 1.2)),
            const SizedBox(height: 6),
            Text(tr('Sınavı yapan kurum: {0}', [m.kurum]), style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.4)),
          ]),
        ),
        for (final t in m.tablolar) ...[
          SectionTitle(t.baslik.isEmpty ? tr('Konulara göre soru dağılımı') : tr(t.baslik)),
          SCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                _TurRozeti(t),
                if (_toplam(t).isNotEmpty) Text(_toplam(t), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
                if (t.dayanak.isNotEmpty) Text(t.dayanak, style: TextStyle(color: c.sub, fontSize: 12.5)),
              ]),
              const SizedBox(height: 6),
              for (final s in t.satirlar) _Satir(s: s, t: t, enBuyuk: _enBuyuk(t)),
            ]),
          ),
        ],
        if (yaklasik || m.not.isNotEmpty) ...[
          const SizedBox(height: 12),
          SCard(
            color: c.accSoft,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.info_outline_rounded, color: c.accInk),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  [
                    if (m.not.isNotEmpty) tr(m.not),
                    if (yaklasik) tr('"Resmî değil, yaklaşık" yazan tablolar resmî belgeden alınmadı. Kesin sayı için kurumun güncel kılavuzuna bak.'),
                  ].join('\n\n'),
                  style: TextStyle(color: c.ink, height: 1.4),
                ),
              ),
            ]),
          ),
        ],
        if (dayanaklar.isNotEmpty) ...[
          SectionTitle(tr('Yasal dayanak')),
          TileGrid(children: [
            for (final d in dayanaklar)
              FeatureTile(
                icon: Icons.gavel_rounded,
                title: d.madde.isEmpty ? d.ad : '${d.ad} ${d.madde}',
                text: d.konu.isEmpty ? tr('Resmî metni oku') : tr(d.konu),
                textLines: 6,
                onTap: () => d.kutuphane.isNotEmpty ? KollukMevzuatScreen.openId(context, d.kutuphane, maddeNo: d.maddeNo) : _ac(d.url),
              ),
          ]),
        ],
        SectionTitle(tr('Devam et')),
        TileGrid(children: [
          if (Content.questionCount(examId) > 0)
            FeatureTile(
              icon: Icons.quiz_outlined,
              title: tr('Soru bankası'),
              text: tr('Bu sınavın {0} sorusu; derse ve konuya göre süz', [fmtInt(Content.questionCount(examId))]),
              onTap: () => QuestionBankScreen.open(context, examId: examId),
            ),
          if (sinavSartlari(examId) != null)
            FeatureTile(
              icon: Icons.how_to_reg_outlined,
              title: tr('Başvuru şartları'),
              text: tr('Yaş, öğrenim, boy-kilo ve diğer şartlar; resmî ilan bağlantısıyla'),
              onTap: () => KollukSartScreen.open(context, examId),
            ),
          FeatureTile(icon: Icons.open_in_new_rounded, title: tr('Resmî sayfa'), text: tr('Güncel kılavuz ve duyurular: {0}', [m.kurum]), onTap: () => _ac(m.url)),
        ]),
      ]),
    );
  }
}
