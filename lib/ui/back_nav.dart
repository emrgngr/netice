import 'package:flutter/gestures.dart' show PointerDeviceKind, kBackMouseButton;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Geri tuşu her yerde bir önceki sayfaya döner.
///
/// * Telefonda Android geri tuşu / geri hareketi zaten en üstteki sayfayı
///   kapatır; sekmeli ekranlarda (ana sayfa, sınav ekranı) [TabBackHistory]
///   önce bir önceki sekmeye döner.
/// * Masaüstünde (Windows, Mac) Esc, Alt+Sol ok (Mac'te Cmd+[ ) ve farenin
///   yan "geri" düğmesi aynı işi yapar.
class BackNav {
  BackNav._();

  /// Dil değişiminde uygulama yeniden kurulur; her kurulum kendi anahtarını
  /// ve gözlemcisini kullanır (eskisiyle karışmasın diye).
  static final _byLang = <String, BackNav>{};
  static BackNav of(String code) => _byLang.putIfAbsent(code, BackNav._);

  final navigatorKey = GlobalKey<NavigatorState>();
  final observer = _TopRouteObserver();

  /// Son geri işleminin zamanı. Bazı farelerde yan "geri" düğmesi Windows'ta
  /// hem fare tıklaması hem de "tarayıcı geri" tuşu olarak gelir; tek basış
  /// iki sayfa birden kapatıyordu (ör. işaretli kâğıttan öğrenci sayfası
  /// yerine sınıf listesine dönülüyordu). Kısa süre içindeki ikinci geri yok sayılır.
  DateTime? _lastBack;
  static const _gap = Duration(milliseconds: 450);

  bool _tooSoon() {
    final now = DateTime.now();
    final last = _lastBack;
    if (last != null && now.difference(last) < _gap) return true;
    _lastBack = now;
    return false;
  }

  /// Fare geri düğmesi: pencere/menü açıksa onu, değilse sayfayı kapatır.
  void _mouseBack() {
    final nav = navigatorKey.currentState;
    if (nav == null || _tooSoon()) return;
    nav.maybePop();
  }

  /// En üstte bir sayfa varsa (pencere ya da menü değil) onu kapatır.
  /// Pencereler kendi Esc davranışıyla kapanır.
  bool _backFromPage() {
    final nav = navigatorKey.currentState;
    final top = observer.top;
    if (nav == null || top == null || top is! PageRoute) return false;
    // Aynı basışın ikinci yankısı: tuşu yut, ikinci sayfayı kapatma.
    if (_tooSoon()) return true;
    nav.maybePop();
    return true;
  }

  static bool _isBackKey(KeyEvent e) {
    if (e is! KeyDownEvent) return false;
    final k = e.logicalKey;
    final hw = HardwareKeyboard.instance;
    if (k == LogicalKeyboardKey.escape && !hw.isAltPressed && !hw.isControlPressed && !hw.isMetaPressed) return true;
    if (k == LogicalKeyboardKey.browserBack || k == LogicalKeyboardKey.goBack) return true;
    if (k == LogicalKeyboardKey.arrowLeft && hw.isAltPressed) return true;
    if (k == LogicalKeyboardKey.bracketLeft && hw.isMetaPressed) return true;
    return false;
  }

  /// MaterialApp.builder içinde uygulamanın tamamını sarar.
  Widget wrap(Widget child) {
    return Listener(
      // Farenin yan "geri" düğmesi: pencere/menü açıksa onu, değilse sayfayı kapatır.
      onPointerDown: (e) {
        if (e.kind == PointerDeviceKind.mouse && (e.buttons & kBackMouseButton) != 0) _mouseBack();
      },
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, e) {
          if (!_isBackKey(e)) return KeyEventResult.ignored;
          return _backFromPage() ? KeyEventResult.handled : KeyEventResult.ignored;
        },
        child: child,
      ),
    );
  }
}

class _TopRouteObserver extends NavigatorObserver {
  final _stack = <Route<dynamic>>[];
  Route<dynamic>? get top => _stack.isEmpty ? null : _stack.last;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) => _stack.add(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _stack.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) => _stack.remove(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final i = oldRoute == null ? -1 : _stack.indexOf(oldRoute);
    if (newRoute == null) {
      if (i >= 0) _stack.removeAt(i);
    } else if (i >= 0) {
      _stack[i] = newRoute;
    } else {
      _stack.add(newRoute);
    }
  }
}

/// Sekmeli bir ekranda gezilen sekmeleri hatırlar; geri tuşu önce bir önceki
/// sekmeye döner, ilk sekmeye gelince ekran kapanır.
class TabBackHistory {
  final _visited = <int>[];

  bool get isEmpty => _visited.isEmpty;

  /// [from] sekmesinden [to] sekmesine geçildi.
  void moved(int from, int to) {
    if (from == to) return;
    // Aynı sekmeye dönüş döngüsü oluşmasın: "A → B → A" ise geçmiş A'da biter.
    final i = _visited.lastIndexOf(to);
    if (i >= 0) {
      _visited.removeRange(i, _visited.length);
    } else {
      _visited.add(from);
      if (_visited.length > 30) _visited.removeAt(0);
    }
  }

  /// Bir önceki sekme (yoksa null).
  int? back() => _visited.isEmpty ? null : _visited.removeLast();

  void clear() => _visited.clear();
}

/// [DefaultTabController] altındaki sekmelerde geri tuşu önce önceki sekmeye
/// döner. [enabled] false ise (ör. masaüstünde sınav listesinin yanındaki
/// bölme) hiçbir şey yapmaz.
class TabBackScope extends StatefulWidget {
  final Widget child;
  final bool enabled;
  const TabBackScope({super.key, required this.child, this.enabled = true});

  @override
  State<TabBackScope> createState() => _TabBackScopeState();
}

class _TabBackScopeState extends State<TabBackScope> {
  final _history = TabBackHistory();
  TabController? _ctrl;
  int _last = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final c = DefaultTabController.maybeOf(context);
    if (c != _ctrl) {
      _ctrl?.removeListener(_changed);
      _ctrl = c?..addListener(_changed);
      _last = c?.index ?? 0;
    }
  }

  @override
  void dispose() {
    _ctrl?.removeListener(_changed);
    super.dispose();
  }

  bool _going = false;

  void _changed() {
    final c = _ctrl!;
    if (c.indexIsChanging && !_going) return;
    if (c.index == _last) return;
    if (!_going) _history.moved(_last, c.index);
    _last = c.index;
    _going = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return PopScope(
      canPop: _history.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        final prev = _history.back();
        if (prev == null || _ctrl == null) return;
        _going = true;
        _ctrl!.animateTo(prev);
        setState(() {});
      },
      child: widget.child,
    );
  }
}
