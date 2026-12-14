import 'dart:math' as math;

import 'package:flutter/widgets.dart' show StringCharacters;

import 'models.dart';

/// Canlı yarışma (arkadaşlarla, Kahoot tarzı): kuran cihaz soruyu gösterir,
/// aynı Wi-Fi'daki arkadaşlar telefonlarının tarayıcısından (karekod) katılır.
/// Herkes soruyu aynı anda görür; doğru ve hızlı cevap çok puan alır, her
/// sorudan sonra sıralama görünür, sonda herkes yanlışlarını gözden geçirir.
///
/// Sunucu ya da hesap gerekmez: oyun kuranın cihazında yaşar (live_race_server).
enum LivePhase { lobby, question, reveal, board, podium }

class LiveAnswer {
  final int choice;
  final int ms; // soru açıldıktan kaç ms sonra
  final int points;
  const LiveAnswer(this.choice, this.ms, this.points);
}

class LivePlayer {
  final String id;
  final String token;
  final String nick;
  final String avatar; // emoji
  final bool host;
  int score = 0;
  int streak = 0;
  int bestStreak = 0;
  final Map<int, LiveAnswer> answers = {};
  DateTime seen = DateTime.now();

  /// Son sorudan önceki sıra (sıralamada yukarı/aşağı ok için).
  int prevRank = 0;

  LivePlayer({required this.id, required this.token, required this.nick, required this.avatar, this.host = false});

  int get correct => answers.values.where((a) => a.points > 0).length;
}

/// Puan: doğru cevap 500–1000 arası (hızlı olan çok alır) + seri bonusu
/// (üst üste 2. doğrudan başlayarak +100, en çok +500). Yanlış/boş 0.
int livePoints({required bool correct, required int ms, required int limitMs, required int streakBefore}) {
  if (!correct) return 0;
  final f = (ms / math.max(1, limitMs)).clamp(0.0, 1.0);
  final base = (1000 * (1 - f / 2)).round();
  final bonus = math.min(streakBefore, 5) * 100;
  return base + bonus;
}

class LiveRace {
  final List<Question> questions;
  final int seconds; // soru başına süre
  final String title;
  final int maxPlayers;
  final String pin;

  LivePhase phase = LivePhase.lobby;
  int index = -1;
  DateTime? _qStart;

  /// Sahibinin ekranında süreyi durdurma (ör. ara verme).
  final List<LivePlayer> players = [];

  /// Kuranın da yarışıp yarışmadığı.
  LivePlayer? hostPlayer;

  final math.Random _rnd;

  LiveRace({required this.questions, required this.seconds, required this.title, this.maxPlayers = 100, math.Random? random})
      : _rnd = random ?? math.Random.secure(),
        pin = (100000 + (random ?? math.Random.secure()).nextInt(900000)).toString();

  static const avatars = ['🦊', '🐼', '🐯', '🦁', '🐸', '🐵', '🐧', '🦉', '🐙', '🦄', '🐝', '🐢', '🐬', '🦋', '🐨', '🐰', '🐻', '🐲', '🚀', '⚡', '🌟', '🍀', '🎯', '🔥'];

  Question? get current => index >= 0 && index < questions.length ? questions[index] : null;
  int get limitMs => seconds * 1000;

  /// Sorunun bitmesine kalan ms (soru açık değilse 0).
  int leftMs([DateTime? now]) {
    if (phase != LivePhase.question || _qStart == null) return 0;
    return math.max(0, limitMs - (now ?? DateTime.now()).difference(_qStart!).inMilliseconds);
  }

  String _token() => List.generate(24, (_) => 'abcdefghijkmnopqrstuvwxyz23456789'[_rnd.nextInt(33)]).join();

  static String cleanNick(String s) {
    final t = s.replaceAll(RegExp(r'[\u0000-\u001F<>]'), '').trim();
    return t.characters.length > 18 ? t.characters.take(18).toString() : t;
  }

  /// Katılım. Hata: 'pin', 'name', 'taken', 'full', 'started'.
  (LivePlayer?, String?) join({required String pin, required String nick, String avatar = '', String? token}) {
    if (token != null) {
      final old = byToken(token);
      if (old != null) return (old, null); // sayfa yenilendi
    }
    if (pin.replaceAll(RegExp(r'\D'), '') != this.pin) return (null, 'pin');
    if (phase != LivePhase.lobby) return (null, 'started');
    final n = cleanNick(nick);
    if (n.isEmpty) return (null, 'name');
    if (players.any((p) => p.nick.toLowerCase() == n.toLowerCase())) return (null, 'taken');
    if (players.length >= maxPlayers) return (null, 'full');
    final av = avatars.contains(avatar) ? avatar : avatars[players.length % avatars.length];
    final p = LivePlayer(id: 'p${players.length + 1}', token: _token(), nick: n, avatar: av);
    players.add(p);
    return (p, null);
  }

  /// Kuran da yarışır (kendi ekranından cevaplar).
  LivePlayer addHost(String nick, String avatar) {
    final p = LivePlayer(id: 'host', token: _token(), nick: cleanNick(nick).isEmpty ? 'Ben' : cleanNick(nick), avatar: avatars.contains(avatar) ? avatar : '⭐', host: true);
    players.insert(0, p);
    return hostPlayer = p;
  }

  void kick(String id) => players.removeWhere((p) => p.id == id && !p.host);

  LivePlayer? byToken(String? t) {
    if (t == null || t.isEmpty) return null;
    for (final p in players) {
      if (p.token == t) return p;
    }
    return null;
  }

  void start([DateTime? now]) {
    if (questions.isEmpty) return;
    index = 0;
    _open(now);
  }

  void _open(DateTime? now) {
    final r = ranking();
    for (var k = 0; k < r.length; k++) {
      r[k].prevRank = k + 1;
    }
    phase = LivePhase.question;
    _qStart = now ?? DateTime.now();
  }

  /// Cevap: puan döner; geçersizse null.
  int? answer(LivePlayer p, int choice, [DateTime? now]) {
    final q = current;
    if (q == null || phase != LivePhase.question || p.answers.containsKey(index)) return null;
    if (choice < 0 || choice >= q.options.length) return null;
    final ms = (now ?? DateTime.now()).difference(_qStart!).inMilliseconds;
    if (ms > limitMs + 400) return null; // süre doldu (küçük ağ payı)
    final ok = choice == q.answer;
    final pts = livePoints(correct: ok, ms: ms, limitMs: limitMs, streakBefore: p.streak);
    p.answers[index] = LiveAnswer(choice, ms, pts);
    p.score += pts;
    if (ok) {
      p.streak++;
      p.bestStreak = math.max(p.bestStreak, p.streak);
    } else {
      p.streak = 0;
    }
    return pts;
  }

  int get answeredCount => players.where((p) => p.answers.containsKey(index)).length;
  bool get allAnswered => players.isNotEmpty && answeredCount >= players.length;

  /// Süre doldu ya da herkes cevapladı: doğru cevap görünür.
  void reveal() {
    if (phase != LivePhase.question) return;
    for (final p in players) {
      if (!p.answers.containsKey(index)) p.streak = 0; // boş bırakınca seri biter
    }
    phase = LivePhase.reveal;
  }

  void board() {
    if (phase == LivePhase.reveal) phase = LivePhase.board;
  }

  bool get isLast => index >= questions.length - 1;

  void next([DateTime? now]) {
    if (phase == LivePhase.question) reveal();
    if (isLast) {
      phase = LivePhase.podium;
      return;
    }
    index++;
    _open(now);
  }

  void finishNow() {
    if (phase == LivePhase.question) reveal();
    phase = LivePhase.podium;
  }

  /// Puan sırası; eşitlikte toplam cevap süresi kısa olan önde.
  List<LivePlayer> ranking() {
    int time(LivePlayer p) => p.answers.values.fold(0, (a, b) => a + b.ms);
    return [...players]..sort((a, b) {
        final s = b.score.compareTo(a.score);
        return s != 0 ? s : time(a).compareTo(time(b));
      });
  }

  int rankOf(LivePlayer p) => ranking().indexOf(p) + 1;

  /// Şık başına cevap sayısı (açıklama ekranındaki sütunlar).
  List<int> distribution() {
    final q = current;
    if (q == null) return const [];
    final d = List.filled(q.options.length, 0);
    for (final p in players) {
      final a = p.answers[index];
      if (a != null && a.choice < d.length) d[a.choice]++;
    }
    return d;
  }

  /// Oyuncunun tarayıcısına giden durum (yalnız kendi bilgisi + ilk 5).
  Map<String, Object?> stateFor(LivePlayer me) {
    final q = current;
    final mine = me.answers[index];
    final rank = rankOf(me);
    final open = phase == LivePhase.question || phase == LivePhase.reveal;
    return {
      'phase': phase.name,
      'title': title,
      'i': index,
      'n': questions.length,
      'sec': seconds,
      'left': leftMs(),
      'players': players.length,
      'me': {'nick': me.nick, 'av': me.avatar, 'score': me.score, 'rank': rank, 'streak': me.streak, 'prev': me.prevRank},
      if (open && q != null) 'q': {'text': q.text, 'opts': q.options},
      if (mine != null) 'mine': {'c': mine.choice, 'pts': mine.points},
      if (phase == LivePhase.reveal || phase == LivePhase.board) ...{
        'answer': q?.answer,
        'answered': mine != null,
      },
      if (phase == LivePhase.board || phase == LivePhase.podium)
        'top': [
          for (final p in ranking().take(5)) {'nick': p.nick, 'av': p.avatar, 'score': p.score}
        ],
      if (phase == LivePhase.lobby)
        'lobby': [
          for (final p in players.take(60)) {'nick': p.nick, 'av': p.avatar}
        ],
      if (phase == LivePhase.podium) ...{
        'correct': me.correct,
        'best': me.bestStreak,
        'review': [
          for (var k = 0; k < questions.length; k++)
            if ((me.answers[k]?.points ?? 0) == 0)
              {
                'i': k + 1,
                'text': questions[k].text,
                'opts': questions[k].options,
                'answer': questions[k].answer,
                'mine': me.answers[k]?.choice,
                'exp': questions[k].explanation,
              }
        ],
      },
    };
  }
}
