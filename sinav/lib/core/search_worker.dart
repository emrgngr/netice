/// Soru bankası araması arka planda (ayrı isolate'te), hazır bir sözcük
/// dizini üzerinden yapılır. Eskiden her aramada 229.000 kayıt (66 milyon
/// harf) baştan taranıyordu ve ilk aramada tüm metin dönüştürülüyordu:
/// telefonda 4 saniyeyi buluyordu. Şimdi:
///
///  * Uygulama açılınca arka planda bir kez dizin kurulur (arayüz donmaz).
///  * Her sözcük için yalnız o sözcükle başlayan / onu içeren dizin girdileri
///    yoklanır; puanlama [scoreFolded] ile aynıdır (aynı sıralama).
///  * Hızlı cevap (hap + özet) da aynı yolla bulunur.
library;

import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'content.dart';
import 'mevzuat_kaynak.dart';
import 'models.dart';
import 'quick_answer.dart';
import 'search.dart';

// ---------------------------------------------------------------------------
// Kayıt sırası (iki isolate'te de aynı): her konu için konu, hapları, soruları.
// Hızlı cevap sırası: her konu için hapları, özet bölümleri.
// ---------------------------------------------------------------------------

class _Layout {
  final List<(Subject, Topic)> topics;
  final Int32List start; // içerik kaydı başlangıcı (konu başına)
  final Int32List qStart; // hızlı cevap kaydı başlangıcı
  final int count, qCount;

  _Layout._(this.topics, this.start, this.qStart, this.count, this.qCount);

  factory _Layout() {
    final ts = [
      for (final s in Content.subjects)
        for (final t in s.topics) (s, t),
    ];
    final st = Int32List(ts.length + 1), qs = Int32List(ts.length + 1);
    var n = 0, m = 0;
    for (var i = 0; i < ts.length; i++) {
      st[i] = n;
      qs[i] = m;
      final t = ts[i].$2;
      n += 1 + t.haps.length + t.questions.length;
      m += t.haps.length + t.summary.length;
    }
    st[ts.length] = n;
    qs[ts.length] = m;
    return _Layout._(ts, st, qs, n, m);
  }

  static _Layout? _i;
  static _Layout get i => _i ??= _Layout();

  static int _find(Int32List starts, int idx) {
    var lo = 0, hi = starts.length - 2;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (starts[mid] <= idx) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    return lo;
  }

  /// İçerik kaydının ana arama kaydı (arayüzdeki [SearchEntry] ile aynı alanlar).
  SearchEntry entry(int idx) {
    final ti = _find(start, idx);
    final (s, t) = topics[ti];
    var local = idx - start[ti];
    if (local == 0) return SearchEntry(SearchKind.topic, t.title, subtitle: s.name, keywords: t.mustKnow.join(' '), ref: t, boost: 1);
    local--;
    if (local < t.haps.length) {
      final h = t.haps[local];
      return SearchEntry(SearchKind.hap, h.front, subtitle: '${s.name} · ${t.title}', keywords: h.back, ref: (t, h));
    }
    final q = t.questions[local - t.haps.length];
    return SearchEntry(SearchKind.question, q.text, subtitle: '${s.name} · ${t.title}', keywords: q.options.join(' '), ref: q, boost: -1);
  }

  /// Hızlı cevap kaydı: (konu, parça).
  (Topic, QuickPart) quick(int idx) {
    final ti = _find(qStart, idx);
    final t = topics[ti].$2;
    final local = idx - qStart[ti];
    if (local < t.haps.length) {
      final h = t.haps[local];
      return (t, QuickPart(h.front, h.back));
    }
    final s = t.summary[local - t.haps.length];
    return (t, QuickPart(s.heading, s.body));
  }
}

// ---------------------------------------------------------------------------
// Sözcük dizini
// ---------------------------------------------------------------------------

// Bir sözcüğün kayıttaki yeri (bayraklar birleşebilir).
const _t0 = 1; // başlığın ilk sözcüğü
const _tw = 2; // başlıkta sonraki bir sözcük (boşluk, - ya da / sonrası)
const _kw = 4; // anahtar metinde sözcük başı (başta ya da boşluk sonrası)
const _kx = 8; // anahtar metinde - ya da / sonrası (yalnız "içinde geçer")

/// Dizin kurucu: metni katlarken aynı anda sözcüklere ayırır; var olan
/// sözcük için yeni dize oluşturmaz (kendi karma tablosu).
class _Builder {
  final tokens = <String>[];
  var _hashOf = Int32List(1 << 16);
  var _slots = Int32List(1 << 17)..fillRange(0, 1 << 17, -1);
  var _lastWho = Int32List(1 << 16);
  var _lastPos = Int32List(1 << 16);
  var _tok = Int32List(1 << 20), _who = Int32List(1 << 20);
  var _flg = Uint8List(1 << 20);
  var n = 0;
  var _buf = Uint16List(256);

  void _grow() {
    final size = _slots.length * 2;
    final slots = Int32List(size)..fillRange(0, size, -1);
    for (var id = 0; id < tokens.length; id++) {
      var i = _hashOf[id] & (size - 1);
      while (slots[i] >= 0) {
        i = (i + 1) & (size - 1);
      }
      slots[i] = id;
    }
    _slots = slots;
  }

  int _id(int len) {
    final b = _buf;
    var h = 0x811C9DC5;
    for (var i = 0; i < len; i++) {
      h = ((h ^ b[i]) * 0x01000193) & 0x3FFFFFFF;
    }
    final mask = _slots.length - 1;
    var i = h & mask;
    while (true) {
      final id = _slots[i];
      if (id < 0) break;
      if (_hashOf[id] == h) {
        final t = tokens[id];
        if (t.length == len) {
          var j = 0;
          while (j < len && t.codeUnitAt(j) == b[j]) {
            j++;
          }
          if (j == len) return id;
        }
      }
      i = (i + 1) & mask;
    }
    final id = tokens.length;
    tokens.add(String.fromCharCodes(b, 0, len));
    if (id == _hashOf.length) {
      _hashOf = Int32List(id * 2)..setRange(0, id, _hashOf);
      _lastWho = Int32List(id * 2)..setRange(0, id, _lastWho);
      _lastPos = Int32List(id * 2)..setRange(0, id, _lastPos);
    }
    _hashOf[id] = h;
    _lastWho[id] = -1;
    _slots[i] = id;
    if (tokens.length * 2 > _slots.length) _grow();
    return id;
  }

  void _push(int tok, int who, int flag) {
    if (_lastWho[tok] == who) {
      _flg[_lastPos[tok]] |= flag;
      return;
    }
    if (n == _tok.length) {
      _tok = Int32List(n * 2)..setRange(0, n, _tok);
      _who = Int32List(n * 2)..setRange(0, n, _who);
      _flg = Uint8List(n * 2)..setRange(0, n, _flg);
    }
    _tok[n] = tok;
    _who[n] = who;
    _flg[n] = flag;
    _lastWho[tok] = who;
    _lastPos[tok] = n;
    n++;
  }

  /// Ham metni katlayıp sözcüklerini [who] kaydına ekler; katlanmış uzunluğu
  /// ([foldSearch] sonucunun uzunluğu) döndürür. Sıcak döngü: kapanış
  /// (closure) yok, her birim doğrudan işlenir.
  int scan(int who, String raw, bool title) {
    var len = 0; // katlanmış uzunluk
    var tl = 0; // geçerli sözcüğün uzunluğu
    var prev = 0; // sözcükten önceki: 0 başlangıç, 1 boşluk, 2 - ya da /
    var buf = _buf;
    final n = raw.length;
    for (var i = 0; i < n; i++) {
      final c = raw.codeUnitAt(i);
      int f;
      if (c < 128) {
        if (c == 32 || (c >= 9 && c <= 13)) {
          // boşluk: sözcük biter (başta ya da art arda boşluk sayılmaz)
          if (len > 0) {
            if (tl > 0) {
              _push(_id(tl), who, title ? (prev == 0 ? _t0 : _tw) : (prev == 2 ? _kx : _kw));
              tl = 0;
            }
            prev = 1;
            // katlanmış metinde tek boşluk; ardından boşluk olmayan gelirse sayılır
            _pendingSpace = true;
          }
          continue;
        }
        f = c >= 65 && c <= 90 ? c + 32 : c;
      } else {
        if (isFoldSpace(c)) {
          if (len > 0) {
            if (tl > 0) {
              _push(_id(tl), who, title ? (prev == 0 ? _t0 : _tw) : (prev == 2 ? _kx : _kw));
              tl = 0;
            }
            prev = 1;
            _pendingSpace = true;
          }
          continue;
        }
        f = foldUnit(c);
        if (f < 0) {
          final m = foldUnitString(c);
          if (_pendingSpace) {
            len++;
            _pendingSpace = false;
          }
          for (var j = 0; j < m.length; j++) {
            final u = m.codeUnitAt(j);
            if (u == 32 || u == 45 || u == 47) {
              if (tl > 0) {
                _push(_id(tl), who, title ? (prev == 0 ? _t0 : _tw) : (prev == 2 ? _kx : _kw));
                tl = 0;
              }
              prev = u == 32 ? 1 : 2;
            } else {
              if (tl == buf.length) _buf = buf = Uint16List(tl * 2)..setRange(0, tl, buf);
              buf[tl++] = u;
            }
          }
          len += m.length;
          continue;
        }
      }
      if (_pendingSpace) {
        len++;
        _pendingSpace = false;
      }
      len++;
      if (f == 45 || f == 47) {
        if (tl > 0) {
          _push(_id(tl), who, title ? (prev == 0 ? _t0 : _tw) : (prev == 2 ? _kx : _kw));
          tl = 0;
        }
        prev = 2;
        continue;
      }
      if (tl == buf.length) _buf = buf = Uint16List(tl * 2)..setRange(0, tl, buf);
      buf[tl++] = f;
    }
    if (tl > 0) _push(_id(tl), who, title ? (prev == 0 ? _t0 : _tw) : (prev == 2 ? _kx : _kw));
    _pendingSpace = false;
    return len;
  }

  var _pendingSpace = false;

  _Postings finish() {
    final nt = tokens.length;
    final off = Int32List(nt + 1);
    for (var i = 0; i < n; i++) {
      off[_tok[i] + 1]++;
    }
    for (var i = 0; i < nt; i++) {
      off[i + 1] += off[i];
    }
    final pos = Int32List.fromList(off.sublist(0, nt));
    final who = Int32List(n), flg = Uint8List(n);
    for (var i = 0; i < n; i++) {
      final p = pos[_tok[i]]++;
      who[p] = _who[i];
      flg[p] = _flg[i];
    }
    final order = List<int>.generate(nt, (i) => i)..sort((a, b) => tokens[a].compareTo(tokens[b]));
    _tok = Int32List(0);
    _who = Int32List(0);
    _flg = Uint8List(0);
    _slots = Int32List(0);
    return _Postings(tokens, Int32List.fromList(order), off, who, flg);
  }
}

class _Postings {
  final List<String> tokens;
  final Int32List sorted; // sözcük kimlikleri, alfabetik
  final Int32List off;
  final Int32List who;
  final Uint8List flg;
  _Postings(this.tokens, this.sorted, this.off, this.who, this.flg);

  /// [w] ile başlayan sözcükler (alfabetik sırada ikili arama).
  void prefix(String w, void Function(int tok) f) {
    var lo = 0, hi = sorted.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (tokens[sorted[mid]].compareTo(w) < 0) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    for (var i = lo; i < sorted.length; i++) {
      final id = sorted[i];
      if (!tokens[id].startsWith(w)) break;
      f(id);
    }
  }

  /// [w]'yi başta değil, içeride barındıran sözcükler.
  void inner(String w, void Function(int tok) f) {
    for (var id = 0; id < tokens.length; id++) {
      final s = tokens[id];
      if (s.length > w.length && s.indexOf(w, 1) > 0) f(id);
    }
  }
}

/// Bir kayıt kümesi için dizin: başlık + anahtar metin kayıt başına, alt yazı
/// (çoğu kayıtta konu adı, binlerce soruda aynı) grup başına tutulur.
class _Index {
  final int n;
  final Uint8List kind;
  final Float32List boost;
  final Int32List titleLen;
  final Int32List group;
  final _Postings main;
  final _Postings groups;
  final int groupCount;
  final String Function(int) titleOf;
  final Uint8List _wb;
  final Uint8List _gb;
  final Float32List _total;

  _Index(this.n, this.kind, this.boost, this.titleLen, this.group, this.main, this.groups, this.groupCount, this.titleOf)
    : _wb = Uint8List(n),
      _gb = Uint8List(groupCount),
      _total = Float32List(n);

  /// Puan ×2 (tamsayı): 10, 7, 5, 4, 3, 1.5 → 20, 14, 10, 8, 6, 3.
  static int _prefixScore(int f, bool long) {
    if (f & _t0 != 0) return 20;
    if (f & _tw != 0) return 14;
    if (f & _kw != 0) return 8;
    return long ? 3 : 0; // _kx
  }

  static int _innerScore(int f) => f & (_t0 | _tw) != 0 ? 10 : 3;

  // Alt yazı (grup) için: _kw → 3 puan (×2 = 6), _kx → 1.5.
  static int _gPrefix(int f, bool long) => f & _kw != 0 ? 6 : (long ? 3 : 0);

  /// En iyi sonuçlar: (kayıt, puan); her türden en çok [perKind], toplam [limit].
  List<(int, double)> search(List<String> rawWords, {int perKind = 8, int limit = 40}) {
    // Ayırıcı içeren sözcük ("1/2", "x-y") parçalarıyla aranır.
    final words = [for (final w in rawWords) ...w.split(RegExp(r'[ \-/]')).where((x) => x.isNotEmpty)];
    if (words.isEmpty) return const [];
    final total = _total, wb = _wb, gb = _gb;
    total.fillRange(0, n, 0);
    for (final w in words) {
      final long = w.length >= 4;
      wb.fillRange(0, n, 0);
      gb.fillRange(0, groupCount, 0);
      void addMain(int tok, bool pre) {
        final p = main;
        for (var i = p.off[tok], e = p.off[tok + 1]; i < e; i++) {
          final f = p.flg[i];
          final v = pre ? _prefixScore(f, long) : _innerScore(f);
          final who = p.who[i];
          if (v > wb[who]) wb[who] = v;
        }
      }

      void addGroup(int tok, bool pre) {
        final p = groups;
        for (var i = p.off[tok], e = p.off[tok + 1]; i < e; i++) {
          final v = pre ? _gPrefix(p.flg[i], long) : 3;
          final who = p.who[i];
          if (v > gb[who]) gb[who] = v;
        }
      }

      main.prefix(w, (t) => addMain(t, true));
      groups.prefix(w, (t) => addGroup(t, true));
      if (long) {
        main.inner(w, (t) => addMain(t, false));
        groups.inner(w, (t) => addGroup(t, false));
      }
      for (var i = 0; i < n; i++) {
        if (total[i] < 0) continue;
        var b = wb[i];
        final g = gb[group[i]];
        if (g > b) b = g;
        if (b == 0) {
          total[i] = -1;
        } else {
          total[i] += b;
        }
      }
    }
    final joined = words.join(' ');
    // Türe göre en iyi [perKind] kayıt.
    final best = <int, List<(int, double)>>{};
    for (var i = 0; i < n; i++) {
      final t = total[i];
      if (t <= 0) continue;
      var s = t / 2 + boost[i] - titleLen[i] / 200;
      if (titleLen[i] == joined.length && foldSearch(titleOf(i)) == joined) s += 6;
      final list = best[kind[i]] ??= [];
      if (list.length == perKind && list.last.$2 >= s) continue;
      var at = list.length;
      while (at > 0 && list[at - 1].$2 < s) {
        at--;
      }
      list.insert(at, (i, s));
      if (list.length > perKind) list.removeLast();
    }
    final out = [for (final l in best.values) ...l]
      ..sort((a, b) {
        final c = b.$2.compareTo(a.$2);
        return c != 0 ? c : a.$1.compareTo(b.$1);
      });
    return out.length > limit ? out.sublist(0, limit) : out;
  }

  static _Index build(
    int n,
    void Function(void Function(int kind, double boost, String title, String sub, String keywords) add) each,
    String Function(int) titleOf,
  ) {
    final b = _Builder(), gb = _Builder();
    final kind = Uint8List(n), boost = Float32List(n), tl = Int32List(n), group = Int32List(n);
    final groupIds = <String, int>{};
    var i = 0;
    each((k, bo, title, sub, keywords) {
      kind[i] = k;
      boost[i] = bo;
      final g = groupIds[sub];
      if (g == null) {
        final id = groupIds[sub] = groupIds.length;
        gb.scan(id, sub, false);
        group[i] = id;
      } else {
        group[i] = g;
      }
      tl[i] = b.scan(i, title, true);
      b.scan(i, keywords, false);
      i++;
    });
    return _Index(n, kind, boost, tl, group, b.finish(), gb.finish(), groupIds.length, titleOf);
  }
}

// ---------------------------------------------------------------------------
// İşçi isolate
// ---------------------------------------------------------------------------

class _Worker {
  late final _Index content;
  late final _Index quick;

  _Worker() {
    final l = _Layout.i;
    content = _Index.build(l.count, (add) {
      for (final (s, t) in l.topics) {
        final sub = '${s.name} · ${t.title}';
        add(SearchKind.topic.index, 1, t.title, s.name, t.mustKnow.join(' '));
        for (final h in t.haps) {
          add(SearchKind.hap.index, 0, h.front, sub, h.back);
        }
        for (final q in t.questions) {
          add(SearchKind.question.index, -1, q.text, sub, q.options.join(' '));
        }
      }
    }, (i) => l.entry(i).title);
    quick = _Index.build(l.qCount, (add) {
      for (final (_, t) in l.topics) {
        final boost = kanunlarOf(t.id).isEmpty ? 0.0 : 2.0;
        for (final h in t.haps) {
          add(SearchKind.hap.index, boost + (h.hot ? 1 : 0), h.front, t.title, h.back);
        }
        for (final s in t.summary) {
          add(SearchKind.topic.index, boost - .5, s.heading, t.title, s.body);
        }
      }
    }, (i) => l.quick(i).$2.heading);
  }

  /// [query] için (içerik sonuçları, hızlı cevap adayları).
  (List<(int, double)>, List<(int, double)>) run(String query, int perKind, int limit) {
    final words = searchWords(query);
    final hits = content.search(words, perKind: perKind, limit: limit);
    var q = const <(int, double)>[];
    if (words.isNotEmpty && words.join().length >= 4) {
      q = quick.search(words, perKind: 40, limit: 40);
      // Sözcükler yalnız açıklamanın içinde geçiyorsa güven düşük (quickAnswer ile aynı kural).
      if (q.isNotEmpty && q.first.$2 < 4 * words.length) q = const [];
    }
    return (hits, q);
  }

  static void main(SendPort out) {
    final inbox = ReceivePort();
    out.send(inbox.sendPort);
    final w = _Worker();
    out.send('hazir');
    inbox.listen((m) {
      final (id, query, perKind, limit) = m as (int, String, int, int);
      final (h, q) = w.run(query, perKind, limit);
      out.send((id, h, q));
    });
  }
}

/// Arama sonucu: içerik kayıtları ve (varsa) hızlı cevap.
class ContentSearchResult {
  final List<(SearchEntry, double)> hits;
  final QuickAnswer? quick;
  const ContentSearchResult(this.hits, this.quick);
}

/// Arayüzün kullandığı arka plan arama hizmeti.
class SearchWorker {
  SearchWorker._();
  static final instance = SearchWorker._();

  SendPort? _send;
  final _ready = Completer<void>();
  final _pending = <int, Completer<ContentSearchResult>>{};
  var _next = 0;
  bool _started = false;

  bool get ready => _ready.isCompleted;
  Future<void> get whenReady => _ready.future;

  /// Dizini arka planda kurmaya başlar (uygulama açılışında çağrılır).
  void start() {
    if (_started) return;
    _started = true;
    // Testlerde (flutter test) ayrı isolate yerine dizin burada, eşzamanlı kurulur:
    // sahte zamanlı widget testleri isolate mesajlarını beklemez.
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
      _local = _Worker();
      _ready.complete();
      return;
    }
    final port = ReceivePort();
    port.listen((m) {
      if (m is SendPort) {
        _send = m;
      } else if (m == 'hazir') {
        if (!_ready.isCompleted) _ready.complete();
      } else if (m case (int id, List h, List q)) {
        _pending.remove(id)?.complete(_resolve(h.cast<(int, double)>(), q.cast<(int, double)>()));
      }
    });
    Isolate.spawn(_Worker.main, port.sendPort, debugName: 'arama').catchError((Object e) {
      // Isolate açılamazsa (çok nadir) arama yine çalışsın: aynı dizin burada.
      _local ??= _Worker();
      if (!_ready.isCompleted) _ready.complete();
      return Isolate.current;
    });
  }

  _Worker? _local;

  /// Soru bankası, konular ve hap bilgilerde arar; hazır değilse dizini bekler.
  Future<ContentSearchResult> search(String query, {int perKind = 8, int limit = 48}) {
    start();
    if (!ready) return _ready.future.then((_) => search(query, perKind: perKind, limit: limit));
    final local = _local;
    if (local != null) {
      final (h, q) = local.run(query, perKind, limit);
      return Future.value(_resolve(h, q));
    }
    final id = _next++;
    final c = _pending[id] = Completer<ContentSearchResult>();
    _send!.send((id, query, perKind, limit));
    return c.future;
  }

  ContentSearchResult _resolve(List<(int, double)> h, List<(int, double)> q) {
    final l = _Layout.i;
    final hits = [for (final (i, s) in h) (l.entry(i), s)];
    QuickAnswer? quick;
    if (q.isNotEmpty) {
      final (topic, main) = l.quick(q.first.$1);
      {
        final more = <QuickPart>[];
        for (final (i, _) in q.skip(1)) {
          final (t, p) = l.quick(i);
          if (t.id != topic.id || p.text == main.text) continue;
          more.add(p);
          if (more.length == 2) break;
        }
        quick = QuickAnswer(topic, main, more);
      }
    }
    return ContentSearchResult(hits, quick);
  }
}
