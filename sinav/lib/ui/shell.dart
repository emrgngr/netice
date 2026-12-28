import 'package:material_ui/material_ui.dart';

import '../ads/ad_admin_screen.dart';
import 'app_menu.dart';
import 'back_nav.dart';
import 'badge_toast.dart';
import 'hap_calisma_screen.dart';
import 'home_screen.dart';
import '../core/home_widget.dart';
import '../core/mevzuat_degisiklik.dart';
import '../core/yaris_hatirlatma.dart';
import 'bilgi_yarisi_screen.dart';
import 'kolluk_ana_sayfa.dart';
import 'netice_kolluk_screen.dart';
import '../core/flavor.dart';
import '../core/pro.dart';
import 'pro_deneme_sonu.dart';
import 'mevzuat_degisiklik_screen.dart';
import 'notebook_screen.dart';
import 'other_sites.dart';
import 'profile_screen.dart';
import 'scope.dart';
import 'social_links.dart';
import 'study_screen.dart';
import 'tests_screen.dart';
import 'theme.dart';
import 'update_ui.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Ana iskelet: telefonda alt menü, bilgisayarda/tablette geniş yan menü.
class Shell extends StatefulWidget {
  const Shell({super.key, this.initialTab = 0});

  /// Reklam yönetimindeki "Sayfada göster" için açılış sekmesi.
  final int initialTab;

  static void go(BuildContext context, int tab) {
    // Yan menü kendi bağlamından da çağırır (menü ve arama sonucu).
    final own = context is StatefulElement && context.state is _ShellState ? context.state as _ShellState : null;
    (own ?? context.findAncestorStateOfType<_ShellState>())?.go(tab);
  }

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> with WidgetsBindingObserver {
  late int tab = widget.initialTab;

  /// Gezilen sekmeler: geri tuşu önce bir önceki sekmeye döner (Netice'deki gibi).
  final _history = TabBackHistory();

  void go(int t) {
    if (t == tab) return;
    setState(() {
      _history.moved(tab, t);
      tab = t;
    });
  }

  /// Geri: önceki sekme; geçmiş yoksa ana sayfa; ana sayfadaysa uygulama kapanır.
  Widget _backScope(Widget child) => PopScope(
        canPop: _history.isEmpty && tab == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          setState(() => tab = _history.back() ?? 0);
        },
        child: child,
      );

  /// Pro denemesi bitince özet ekranı bir kez açılır; ana ekran öndeyken
  /// gösterilir, değilse sonraki değişiklikte ya da açılışta.
  void _proDeneme() {
    if (!SinavPro.instance.trialEndDue) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) maybeShowTrialEnd(context);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void dispose() {
    SinavPro.instance.removeListener(_proDeneme);
    DegisiklikService.instance.removeListener(_mevzuat);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SinavPro.instance.addListener(_proDeneme);
    DegisiklikService.instance.addListener(_mevzuat);
    WidgetsBinding.instance.addObserver(this);
    // Yeni sürüm ilk açıldığında "Bu sürümde yenilikler" (bir kez).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) maybeShowWhatsNew(context, ProgressScope.read(context)).then((_) => _proDeneme());
      // Ana ekrandaki "Hap kartı" widget'ından ya da bildirimden açıldıysa
      // doğrudan ilgili ekran.
      HomeWidget.dinle(_hedefeGit);
      YarisHatirlatma.dinle(_hedefeGit);
      if (mounted) YarisHatirlatma.guncelle(ProgressScope.read(context));
      _mevzuat();
    });
  }

  /// Hedefler: "hap", "yaris", "mevzuat:kimlik".
  void _hedefeGit(String hedef) {
    if (!mounted) return;
    if (hedef == 'hap') HapCalismaScreen.open(context);
    if (hedef == 'yaris') BilgiYarisiScreen.open(context);
    if (hedef.startsWith('mevzuat:')) MevzuatDegisiklikEkrani.openId(context, hedef.substring(8));
  }

  /// Uygulama açıkken gelen yeni değişiklik için kısa uyarı; ilk yüklemede kart
  /// yeterlidir. Telefon bildiriminin bildiği liste de burada tazelenir.
  Set<String>? _bilinenler;
  void _mevzuat() {
    final s = DegisiklikService.instance;
    if (!mounted || s.liste.isEmpty) return;
    final p = ProgressScope.read(context);
    MevzuatBildirim.guncelle(p);
    final onceki = _bilinenler;
    _bilinenler = {for (final d in s.liste) d.id};
    if (onceki == null) return;
    final yeni = s.okunmamis(p).where((d) => !onceki.contains(d.id)).firstOrNull;
    if (yeni == null) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 8),
      content: Text(tr('Mevzuat değişti: {0}', [yeni.baslik])),
      action: SnackBarAction(label: tr('Oku'), onPressed: () => _hedefeGit('mevzuat:${yeni.id}')),
    ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    // Uygulamadan çıkarken: bugün yarışıldıysa akşam bildirimi gelmesin.
    if (state == AppLifecycleState.paused) YarisHatirlatma.guncelle(ProgressScope.read(context));
    if (state != AppLifecycleState.resumed) return;
    DegisiklikService.instance.yenile();
    YarisHatirlatma.guncelle(ProgressScope.read(context));
    MevzuatBildirim.guncelle(ProgressScope.read(context));
  }

  // Netice Kolluk ayrı, niş bir uygulamadır: alt menü görev merkezlidir
  // (Ana sayfa, Mevzuat, Saha, Sınav, Profil); Netice Sınav'ın Çalış / Deneme /
  // Defter düzeni kullanılmaz.
  static List<(IconData, IconData, String)> get _items => AppFlavor.kolluk
      ? [
          (Icons.home_outlined, Icons.home_rounded, tr('Ana sayfa')),
          (Icons.gavel_outlined, Icons.gavel_rounded, tr('Mevzuat')),
          (Icons.local_police_outlined, Icons.local_police_rounded, tr('Saha')),
          (Icons.military_tech_outlined, Icons.military_tech_rounded, tr('Sınav')),
          (Icons.person_outline_rounded, Icons.person_rounded, tr('Profil')),
        ]
      : [
          (Icons.home_outlined, Icons.home_rounded, tr('Ana sayfa')),
          (Icons.layers_outlined, Icons.layers_rounded, tr('Çalış')),
          (Icons.timer_outlined, Icons.timer_rounded, tr('Deneme')),
          (Icons.sticky_note_2_outlined, Icons.sticky_note_2_rounded, tr('Defter')),
          (Icons.person_outline_rounded, Icons.person_rounded, tr('Profil')),
        ];

  Widget _page() => AppFlavor.kolluk
      ? switch (tab) {
          0 => const KollukAnaSayfa(),
          1 => NeticeKollukScreen(
              baslik: tr('Mevzuat'),
              sekme: KollukSekme.mevzuat,
              sekmeler: const [KollukSekme.mevzuat, KollukSekme.kutuphane, KollukSekme.anlatim, KollukSekme.sozluk]),
          2 => NeticeKollukScreen(
              baslik: tr('Saha'),
              sekme: KollukSekme.hatalar,
              sekmeler: const [KollukSekme.hatalar, KollukSekme.hap, KollukSekme.teskilat]),
          3 => NeticeKollukScreen(
              baslik: tr('Sınav ve kariyer'),
              sekme: KollukSekme.sinav,
              sekmeler: const [KollukSekme.sinav, KollukSekme.soru, KollukSekme.basla, KollukSekme.kariyer]),
          _ => const ProfileScreen(),
        }
      : switch (tab) {
          0 => const HomeScreen(),
          1 => const StudyScreen(),
          2 => const TestsScreen(),
          3 => const NotebookScreen(),
          _ => const ProfileScreen(),
        };

  /// Yanlış defteri rozeti hangi sekmede (Netice Kolluk'ta yok).
  static int get _defterSekmesi => AppFlavor.kolluk ? -1 : 3;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final body = SearchShortcuts(child: BadgeToastHost(child: KeyedSubtree(key: ValueKey(tab), child: _page())));
    final wrong = p.wrongBook.length;

    if (wide) {
      return _backScope(Scaffold(
        body: Row(children: [
          Container(
            width: 248,
            decoration: BoxDecoration(color: c.bg2, border: Border(right: BorderSide(color: c.line))),
            child: SafeArea(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                // Gizli yönetici hareketi (telefonda Profil altındaki logo): 4 sn içinde 5 dokunuş.
                const Padding(
                  padding: EdgeInsets.fromLTRB(22, 22, 22, 26),
                  child: Align(alignment: Alignment.centerLeft, child: SecretAdminTap(child: BrandLockup(height: 40))),
                ),
                // Kısa pencerede menü kendi içinde kayar.
                Expanded(
                  child: ListView(padding: EdgeInsets.zero, children: [
                    for (var i = 0; i < _items.length; i++)
                      _SideItem(
                        icon: tab == i ? _items[i].$2 : _items[i].$1,
                        label: _items[i].$3,
                        selected: tab == i,
                        badge: i == _defterSekmesi && wrong > 0 ? '$wrong' : null,
                        onTap: () => go(i),
                      ),
                    const SizedBox(height: 8),
                    _SideItem(icon: Icons.search_rounded, label: tr('Ara'), selected: false, badge: 'Ctrl F', onTap: () => SearchScreen.open(context)),
                    _SideItem(icon: Icons.menu_rounded, label: tr('Tüm menü'), selected: false, onTap: () => AppMenuDrawer.open(context)),
                    // Diğer sitelerimiz menünün en altında (Netice bilgisayar menüsündeki gibi).
                    if (AppFlavor.kolluk)
                      ListenableBuilder(
                        listenable: SinavPro.instance,
                        builder: (context, _) => OtherSitesMenu(
                          hidden: SinavPro.instance.paid,
                          padding: const EdgeInsets.fromLTRB(12, 18, 12, 4),
                        ),
                      ),
                  ]),
                ),
                const SocialLinks(showTitle: false, size: 32),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(children: [
                      Text('🔥', style: TextStyle(fontSize: 22, color: c.ink)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(tr('{0} günlük seri', [p.liveStreak]), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      ),
                    ]),
                  ),
                ),
              ]),
            ),
          ),
          Expanded(child: body),
        ]),
      ));
    }

    if (AppFlavor.kolluk) return _backScope(Scaffold(body: body, bottomNavigationBar: _KollukAltMenu(items: _items, tab: tab, onTap: go)));
    return _backScope(Scaffold(
      body: body,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: c.bg2, border: Border(top: BorderSide(color: c.line))),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 66,
            child: Row(children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => go(i),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Stack(clipBehavior: Clip.none, children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(color: tab == i ? c.accSoft : Colors.transparent, borderRadius: BorderRadius.circular(16)),
                          child: Icon(tab == i ? _items[i].$2 : _items[i].$1, color: tab == i ? c.accInk : c.mute, size: 24),
                        ),
                        if (i == _defterSekmesi && wrong > 0)
                          Positioned(
                            right: 6,
                            top: -2,
                            child: Container(width: 9, height: 9, decoration: BoxDecoration(color: c.acc, shape: BoxShape.circle)),
                          ),
                      ]),
                      const SizedBox(height: 3),
                      // Uzun dillerde (Almanca vb.) ad tek satıra sığacak kadar küçülür.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(_items[i].$3,
                              maxLines: 1,
                              style: TextStyle(fontSize: 11.5, fontWeight: tab == i ? FontWeight.w800 : FontWeight.w600, color: tab == i ? c.accInk : c.mute)),
                        ),
                      ),
                    ]),
                  ),
                ),
            ]),
          ),
        ),
      ),
    ));
  }
}

/// Netice Kolluk alt menüsü (Canva A taslağı): gece mavisi şerit, ince altın çizgi,
/// seçili sekme simgesi ve adıyla altın kapsül içinde.
class _KollukAltMenu extends StatelessWidget {
  final List<(IconData, IconData, String)> items;
  final int tab;
  final ValueChanged<int> onTap;
  const _KollukAltMenu({required this.items, required this.tab, required this.onTap});

  static const _altinAcik = Color(0xFFF6DC8C);
  static const _altin = Color(0xFFD9A93C);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF13214F), Color(0xFF0A1330)]),
        border: Border(top: BorderSide(color: _altin.withValues(alpha: .45))),
        boxShadow: [BoxShadow(color: const Color(0xFF070E2A).withValues(alpha: .25), blurRadius: 12, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: Row(children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: Semantics(
                  selected: tab == i,
                  button: true,
                  label: items[i].$3,
                  child: InkWell(
                    onTap: () => onTap(i),
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: tab == i ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [_altinAcik, _altin]) : null,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: tab == i ? [BoxShadow(color: _altin.withValues(alpha: .35), blurRadius: 10)] : null,
                        ),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Icon(tab == i ? items[i].$2 : items[i].$1, size: 23, color: tab == i ? const Color(0xFF2B1F05) : Colors.white.withValues(alpha: .72)),
                          const SizedBox(height: 2),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(items[i].$3,
                                maxLines: 1,
                                style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: tab == i ? FontWeight.w900 : FontWeight.w600,
                                    color: tab == i ? const Color(0xFF2B1F05) : Colors.white.withValues(alpha: .72))),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

class _SideItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final String? badge;
  final VoidCallback onTap;
  const _SideItem({required this.icon, required this.label, required this.selected, required this.onTap, this.badge});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: selected ? c.accSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(children: [
              Icon(icon, color: selected ? c.accInk : c.sub),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: TextStyle(fontWeight: selected ? FontWeight.w800 : FontWeight.w600, color: selected ? c.accInk : c.ink))),
              if (badge != null) Pill(badge!),
            ]),
          ),
        ),
      ),
    );
  }
}
