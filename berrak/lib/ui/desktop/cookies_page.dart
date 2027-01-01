import 'package:material_ui/material_ui.dart';

import '../../core/app_state.dart';
import '../../core/cookies.dart';
import '../../core/format.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

/// Sitelerin çerezleri; hangi sitenin silineceğini kullanıcı seçer.
class CookiesPage extends StatefulWidget {
  final AppState s;
  const CookiesPage(this.s, {super.key});
  @override
  State<CookiesPage> createState() => _CookiesPageState();
}

class _CookiesPageState extends State<CookiesPage> {
  AppState get s => widget.s;
  String find = '';
  int only = 0, shown = 60; // only: 0 hepsi, 1 izleyiciler, 2 siteler

  Future<void> _clean() async {
    final chosen = [for (final x in s.cookies!.sites) if (s.cookieSelected.contains(x.name)) x];
    final sites = chosen.where((x) => !x.tracker).length;
    final ok = await confirm(context,
        title: '${count(chosen.length)} sitenin çerezleri silinsin mi?',
        lines: [
          if (sites > 0) '${count(sites)} sitede oturumunuz kapanır. Girerken şifrenizi yeniden yazmanız gerekebilir.'
          else 'Yalnız reklam ve izleme çerezleri seçili. Kullandığınız sitelerde oturumunuz açık kalır.',
          'Kayıtlı şifreleriniz ve tarayıcı geçmişiniz silinmez. Silinen çerez geri gelmez, site yeniden açılınca yenisi oluşur.',
        ],
        ok: 'Çerezleri sil', danger: sites > 0);
    if (!ok) return;
    final n = await s.cleanCookies();
    if (!mounted) return;
    toast(context, n > 0 ? '${count(n)} çerez silindi.' : 'Çerezler silinemedi. Tarayıcınız açık kalmış olabilir, kapatıp yeniden deneyin.');
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final r = s.cookies;
    final list = [
      for (final x in r?.sites ?? const <CookieSite>[])
        if ((only == 0 || (only == 1) == x.tracker) && x.name.contains(find.toLowerCase().trim())) x
    ];
    final picked = s.cookieSelected.length;
    return PageBody(
      bar: r == null || picked == 0
          ? null
          : ActionBar2(title: '${count(picked)} site seçili',
              sub: '${count(r.sites.where((x) => s.cookieSelected.contains(x.name)).fold(0, (a, b) => a + b.count))} çerez', actions: [
              OutlinedButton(onPressed: s.cookieBusy ? null : () => s.selectCookies(const []), child: const Text('Seçimi kaldır')),
              FilledButton.icon(onPressed: s.cookieBusy ? null : _clean, icon: const Icon(Icons.cookie_rounded, size: 20),
                  label: const Text('Çerezleri sil')),
            ]),
      children: [
        Heading('Çerezler', 'Sitelerin sizi tanımak için tarayıcınıza bıraktığı küçük kayıtlar.',
            trailing: r == null
                ? null
                : OutlinedButton.icon(onPressed: s.cookieBusy ? null : s.scanCookies,
                    icon: const Icon(Icons.refresh_rounded, size: 19), label: const Text('Yeniden bak'))),
        if (s.cookieBusy) const Padding(padding: EdgeInsets.only(bottom: 18), child: LinearProgressIndicator()),
        if (r == null && !s.cookieBusy)
          EmptyNote('cerez', Icons.cookie_rounded, 'Kimler çerez bırakmış?',
              'Yalnız site adları okunur, hiçbir şey silinmez. Önce tarayıcılarınızı kapatın.',
              action: FilledButton.icon(onPressed: s.scanCookies, icon: const Icon(Icons.search_rounded), label: const Text('Çerezlere bak'))),
        if (r != null) ...[
          if (r.open.isNotEmpty || r.failed.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Panel(
                color: c.goldSoft, padding: const EdgeInsets.all(18),
                child: Row(children: [
                  Icon(Icons.info_rounded, color: c.goldInk),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text([
                      if (r.open.isNotEmpty) '${r.open.join(', ')} açık olduğu için bakılmadı. Bütün pencerelerini kapatıp yeniden bakın.',
                      if (r.failed.isNotEmpty) '${r.failed.join(', ')} çerezleri okunamadı.',
                    ].join(' '), style: ts(14.5, c.ink, FontWeight.w600)),
                  ),
                ]),
              ),
            ),
          if (r.sites.isEmpty)
            EmptyNote('cerez', Icons.cookie_rounded, r.open.isEmpty ? 'Çerez yok' : 'Önce tarayıcıyı kapatın',
                r.open.isEmpty ? 'Tarayıcılarınızda kayıtlı çerez bulunmadı.' : 'Sonra "Yeniden bak" düğmesine basın.')
          else ...[
            Panel(
              color: c.emSoft, padding: const EdgeInsets.all(18),
              child: LayoutBuilder(builder: (_, b) {
                final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(r.trackers == 0 ? 'Bilinen reklam izleyicisi bulunmadı' : '${count(r.trackers)} reklam ve izleme adresi bulundu',
                      style: ts(17, c.ink, FontWeight.w800, 1.3)),
                  const SizedBox(height: 4),
                  Text('Bunları silmek oturumlarınızı kapatmaz. Çerezler çok az yer kaplar: amaç yer açmak değil, izlenmeyi azaltmaktır.',
                      style: ts(14, c.ink, FontWeight.w500)),
                ]);
                final go = FilledButton(
                    onPressed: r.trackers == 0 || s.cookieBusy ? null : () => s.selectCookies([for (final x in r.sites) if (x.tracker) x.name]),
                    child: const Text('İzleyicileri seç'));
                return b.maxWidth < 560
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: 14), go])
                    : Row(children: [
                        const Art('cerez', Icons.cookie_rounded, size: 74),
                        const SizedBox(width: 18),
                        Expanded(child: text),
                        const SizedBox(width: 16),
                        go,
                      ]);
              }),
            ),
            const SizedBox(height: 16),
            Wrap(spacing: 9, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
              for (final (i, t) in ['Hepsi (${count(r.sites.length)})', 'İzleyiciler (${count(r.trackers)})', 'Siteler (${count(r.sites.length - r.trackers)})'].indexed)
                Choice(t, only == i, () => setState(() {
                      only = i;
                      shown = 60;
                    })),
              SizedBox(
                width: 260,
                child: TextField(
                    onChanged: (v) => setState(() => find = v), style: ts(15, c.ink, FontWeight.w600),
                    decoration: const InputDecoration(hintText: 'Site ara', prefixIcon: Icon(Icons.search_rounded))),
              ),
            ]),
            const SizedBox(height: 16),
            if (list.isEmpty) const EmptyNote('cerez', Icons.cookie_rounded, 'Eşleşen site yok', 'Başka bir ad yazmayı deneyin.'),
            CardGrid(minWidth: 290, gap: 12, children: [for (final x in list.take(shown)) _site(c, x)]),
            if (list.length > shown)
              Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Center(child: OutlinedButton(
                    onPressed: () => setState(() => shown += 60), child: Text('Daha fazla göster (${count(list.length - shown)} site daha)'))),
              ),
          ],
        ],
      ],
    );
  }

  Widget _site(C c, CookieSite x) {
    final on = s.cookieSelected.contains(x.name);
    return Panel(
      selected: on, padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      onTap: s.cookieBusy ? null : () => s.toggleCookie(x.name),
      child: Row(children: [
        IconDisc(x.tracker ? Icons.visibility_rounded : Icons.language_rounded, size: 44,
            color: x.tracker ? c.goldInk : null, bg: x.tracker ? c.goldSoft : null),
        const SizedBox(width: 13),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(x.name, style: ts(15, c.ink, FontWeight.w800, 1.3)),
            Text('${count(x.count)} çerez · ${x.browsers.join(', ')}', style: ts(13, c.sub)),
            if (x.tracker) ...[const SizedBox(height: 6), Pill('Reklam ve izleme', color: c.goldInk, bg: c.goldSoft)],
          ]),
        ),
        Checkbox(value: on, semanticLabel: x.name, onChanged: s.cookieBusy ? null : (_) => s.toggleCookie(x.name)),
      ]),
    );
  }
}
