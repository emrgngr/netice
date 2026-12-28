// Netice Sınav topluluk sunucusu (Cloudflare Worker + Durable Object SQLite).
//
// Hesap yoktur: uygulama rastgele bir cihaz kimliği (x-netice-device) ve kullanıcının
// seçtiği takma adı gönderir. Ad, e-posta, telefon gibi kişisel bilgi tutulmaz.
//
//   POST /t/lig            haftalık lig: puanı yaz, kendi 30 kişilik grubunu al
//   POST /t/deneme         Türkiye geneli deneme sonucu (haftada bir) → sıralama
//   GET  /t/deneme         haftanın deneme istatistiği
//   POST /t/oda            çalışma odası: "çalışıyorum" sinyali → odadakiler
//   POST /t/grup/kur       sınıf/kurs grubu kur (öğretmen anahtarı döner)
//   POST /t/grup/katil     koda katıl;  POST /t/grup/ayril  gruptan çık
//   POST /t/grup/guncelle  üyenin haftalık özeti (izin verdiyse ayrıntı)
//   GET  /t/grup?code=     grup sıralaması; x-netice-owner ile öğretmen panosu
//   POST /t/grup/gorev     öğretmen: haftalık ödev;  POST /t/grup/cikar  üyeyi çıkar
//   GET  /t/kurumlar       kurum ligi: grupların haftalık deneme ortalaması
//   POST /t/yaris/gun      günün (ya da hafta sonunun) bilgi yarışı sonucu → Türkiye sıralaması
//   GET  /t/yaris/gun      o günün sıralaması
//   POST /t/yaris/eslesme  "hemen yarış": açık yarışa gir ya da yenisini aç
//   POST /t/yaris/kur      kodlu arkadaş odası; grup koduyla (öğretmen) sınıf yarışı
//   POST /t/yaris/katil, /t/yaris/basla, /t/yaris/puan;  GET /t/yaris?code=
//   GET  /t/yorum?q=       soru altı tartışma (ve "hikaye:<sınav>" başarı hikâyeleri)
//                          "meydan:<alan>:<konu>" gönderileri yeniden eskiye (before= ile devamı),
//                          "cevap:<gönderi>" cevapları eskiden yeniye gelir
//   POST /t/yorum, /t/yorum/begen, /t/yorum/bildir, /t/yorum/sil

export const APP_KEY = "netice-sinav-1";
export const GROUP_SIZE = 30;
export const TIERS = 5; // Bronz, Gümüş, Altın, Platin, Elmas
export const MOVE = 5; // hafta sonunda üst lige çıkan / alta inen sayı
const HIDE_AT = 3; // bu kadar bildirimle yorum gizlenir

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-methods": "GET, POST, OPTIONS",
  "access-control-allow-headers": "content-type, x-netice-app, x-netice-device, x-netice-owner",
};

export class ApiError extends Error {
  constructor(code, status = 400) {
    super(code);
    this.code = code;
    this.status = status;
  }
}

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), { status, headers: { "content-type": "application/json; charset=utf-8", ...CORS } });

// ---------------------------------------------------------------------------
// Zaman: hafta Türkiye saatine göre pazartesi 00:00'da başlar.

const TR_OFFSET = 3 * 3600 * 1000;

/** ISO hafta anahtarı ("2026-W49") ve haftanın bitişi (ms). */
export function weekOf(now = Date.now()) {
  const d = new Date(now + TR_OFFSET);
  const day = (d.getUTCDay() + 6) % 7; // pazartesi 0
  const monday = Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), d.getUTCDate() - day);
  const thursday = new Date(monday + 3 * 86400000);
  const year = thursday.getUTCFullYear();
  const jan4 = Date.UTC(year, 0, 4);
  const jan4day = (new Date(jan4).getUTCDay() + 6) % 7;
  const week1 = jan4 - jan4day * 86400000;
  const n = Math.round((monday - week1) / (7 * 86400000)) + 1;
  return { key: `${year}-W${String(n).padStart(2, "0")}`, ends: monday + 7 * 86400000 - TR_OFFSET };
}

export const prevWeek = (now = Date.now()) => weekOf(now - 7 * 86400000).key;
const dayKey = (now = Date.now()) => new Date(now + TR_OFFSET).toISOString().slice(0, 10);

// ---------------------------------------------------------------------------
// Doğrulama ve içerik süzgeci

const BAD = [
  "amk", "aq", "orospu", "piç", "sik", "sikerim", "siktir", "yarrak", "göt", "ibne", "pezevenk", "kahpe", "şerefsiz", "serefsiz",
  "gerizekalı", "oç", "fuck", "shit", "bitch", "cunt", "whore", "nigger", "faggot",
];
const fold = (s) =>
  s
    .toLocaleLowerCase("tr")
    .replace(/[ıi̇]/g, "i")
    .replace(/[^a-zçğöşü0-9\s]/g, " ");

/** Küfür/hakaret içeriyor mu (kelime bazında). */
export function isRude(text) {
  const words = new Set(fold(text).split(/\s+/).filter(Boolean));
  return BAD.some((b) => words.has(fold(b).trim()));
}

/** Bağlantı, e-posta ve telefon numaralarını çıkarır (kişisel bilgi ve reklam önlemi). */
export function scrub(text) {
  return text
    .replace(/https?:\/\/\S+|www\.\S+/gi, "…")
    .replace(/\b[\w.+-]+@[\w-]+\.[\w.]+\b/g, "…")
    .replace(/(\+?\d[\d\s().-]{8,}\d)/g, "…")
    .replace(/@\w{3,}/g, "…");
}

export function cleanNick(v) {
  const s = typeof v === "string" ? v.replace(/\s+/g, " ").trim().slice(0, 20) : "";
  if (s.length < 2 || !/^[\p{L}\p{N} ._-]+$/u.test(s) || isRude(s)) throw new ApiError("bad_nick");
  return s;
}

export function cleanText(v, min, max) {
  const s = typeof v === "string" ? scrub(v.replace(/[\u0000-\u0009\u000b-\u001f]/g, "").trim()).slice(0, max) : "";
  if (s.length < min) throw new ApiError("too_short");
  if (isRude(s)) throw new ApiError("rude");
  return s;
}

const cleanExam = (v) => {
  if (typeof v !== "string" || !/^[a-z0-9_]{2,40}$/.test(v)) throw new ApiError("bad_exam");
  return v;
};
const cleanCode = (v) => {
  const s = typeof v === "string" ? v.trim().toUpperCase() : "";
  if (!/^[A-Z2-9]{6}$/.test(s)) throw new ApiError("bad_code");
  return s;
};
const int = (v, min, max) => Math.max(min, Math.min(max, Math.round(Number(v) || 0)));

async function sha(text) {
  const b = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, "0")).join("");
}

function randomCode(len, alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789") {
  const a = new Uint8Array(len);
  crypto.getRandomValues(a);
  return [...a].map((x) => alphabet[x % alphabet.length]).join("");
}

// ---------------------------------------------------------------------------
// Yazma sınırı (kötüye kullanım önlemi)

async function countWrite(env, device, ip, now) {
  const day = dayKey(now);
  const dev = `d:${device}:${day}`;
  const ipk = `i:${ip}:${day}`;
  const up = "INSERT INTO hits (key, n) VALUES (?1, 1) ON CONFLICT(key) DO UPDATE SET n = n + 1 RETURNING n";
  const [a, b] = await env.DB.batch([env.DB.prepare(up).bind(dev), env.DB.prepare(up).bind(ipk)]);
  const nd = a.results?.[0]?.n ?? 0;
  const ni = b.results?.[0]?.n ?? 0;
  if (nd > (Number(env.DEVICE_DAILY_WRITES) || 400) || ni > (Number(env.IP_DAILY_WRITES) || 3000)) throw new ApiError("limit", 429);
}

// ---------------------------------------------------------------------------
// Lig

export async function league(env, device, body, now = Date.now()) {
  const exam = cleanExam(body.exam);
  const nick = cleanNick(body.nick);
  const xp = int(body.xp, 0, 20000);
  const { key: week, ends } = weekOf(now);
  const db = env.DB;
  let me = await db.prepare("SELECT tier, grp FROM weekly WHERE week = ?1 AND exam = ?2 AND device = ?3").bind(week, exam, device).first();
  if (me) {
    await db.prepare("UPDATE weekly SET xp = MAX(xp, ?4), nick = ?5, updated = ?6 WHERE week = ?1 AND exam = ?2 AND device = ?3").bind(week, exam, device, xp, nick, now).run();
  } else {
    // Geçen haftaki sıraya göre lig: ilk 5 üst lige çıkar, son 5 iner.
    let tier = 0;
    const pw = prevWeek(now);
    const prev = await db.prepare("SELECT tier, grp, xp FROM weekly WHERE week = ?1 AND exam = ?2 AND device = ?3").bind(pw, exam, device).first();
    if (prev) {
      const r = await db
        .prepare("SELECT COUNT(*) AS n, SUM(CASE WHEN xp > ?5 THEN 1 ELSE 0 END) AS above FROM weekly WHERE week = ?1 AND exam = ?2 AND tier = ?3 AND grp = ?4")
        .bind(pw, exam, prev.tier, prev.grp, prev.xp)
        .first();
      const rank = (r?.above ?? 0) + 1;
      const n = r?.n ?? 1;
      tier = prev.tier;
      if (rank <= MOVE && prev.xp > 0) tier = Math.min(TIERS - 1, tier + 1);
      else if (n >= 2 * MOVE && rank > n - MOVE) tier = Math.max(0, tier - 1);
    }
    const open = await db
      .prepare("SELECT grp, COUNT(*) AS n FROM weekly WHERE week = ?1 AND exam = ?2 AND tier = ?3 GROUP BY grp HAVING n < ?4 ORDER BY grp LIMIT 1")
      .bind(week, exam, tier, GROUP_SIZE)
      .first();
    let grp = open?.grp;
    if (grp === undefined || grp === null) {
      const mx = await db.prepare("SELECT MAX(grp) AS g FROM weekly WHERE week = ?1 AND exam = ?2 AND tier = ?3").bind(week, exam, tier).first();
      grp = mx?.g === null || mx?.g === undefined ? 0 : mx.g + 1;
    }
    await db
      .prepare("INSERT OR IGNORE INTO weekly (week, exam, device, nick, xp, tier, grp, updated) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8)")
      .bind(week, exam, device, nick, xp, tier, grp, now)
      .run();
    me = { tier, grp };
  }
  const { results } = await db
    .prepare("SELECT device, nick, xp FROM weekly WHERE week = ?1 AND exam = ?2 AND tier = ?3 AND grp = ?4 ORDER BY xp DESC, updated ASC LIMIT ?5")
    .bind(week, exam, me.tier, me.grp, GROUP_SIZE + 5)
    .all();
  return {
    week,
    ends,
    tier: me.tier,
    up: me.tier < TIERS - 1 ? MOVE : 0,
    down: me.tier > 0 ? MOVE : 0,
    players: results.map((r) => ({ nick: r.nick, xp: r.xp, me: r.device === device })),
  };
}

// ---------------------------------------------------------------------------
// Türkiye geneli deneme

async function mockStats(env, week, exam) {
  const s = await env.DB.prepare("SELECT COUNT(*) AS n, AVG(net) AS avg, MAX(net) AS best, MAX(total) AS total FROM mock WHERE week = ?1 AND exam = ?2").bind(week, exam).first();
  const { results } = await env.DB
    .prepare("SELECT CAST(MIN(9, MAX(0, net * 10 / MAX(total, 1))) AS INTEGER) AS b, COUNT(*) AS n FROM mock WHERE week = ?1 AND exam = ?2 GROUP BY b")
    .bind(week, exam)
    .all();
  const hist = Array(10).fill(0);
  for (const r of results) hist[r.b] = r.n;
  return { count: s?.n ?? 0, avg: s?.avg ?? 0, best: s?.best ?? 0, total: s?.total ?? 0, histogram: hist };
}

export async function mockSubmit(env, device, body, now = Date.now()) {
  const exam = cleanExam(body.exam);
  const nick = cleanNick(body.nick);
  const total = int(body.total, 1, 300);
  const net = Math.max(-total, Math.min(total, Number(body.net) || 0));
  const seconds = int(body.seconds, 0, 6 * 3600);
  const { key: week, ends } = weekOf(now);
  // Saat dilimi farkı için bir gün pay: önceki/sonraki haftanın anahtarı da kabul edilir.
  if (body.week && ![week, weekOf(now - 86400000).key, weekOf(now + 86400000).key].includes(body.week)) throw new ApiError("week_over");
  await env.DB
    .prepare("INSERT OR IGNORE INTO mock (week, exam, device, nick, net, total, seconds, created) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8)")
    .bind(week, exam, device, nick, Math.round(net * 100) / 100, total, seconds, now)
    .run();
  const mine = await env.DB.prepare("SELECT net, seconds FROM mock WHERE week = ?1 AND exam = ?2 AND device = ?3").bind(week, exam, device).first();
  const above = await env.DB
    .prepare("SELECT COUNT(*) AS n FROM mock WHERE week = ?1 AND exam = ?2 AND (net > ?3 OR (net = ?3 AND seconds < ?4))")
    .bind(week, exam, mine.net, mine.seconds)
    .first();
  const stats = await mockStats(env, week, exam);
  const rank = (above?.n ?? 0) + 1;
  return { week, ends, net: mine.net, rank, percentile: stats.count ? Math.round((100 * (stats.count - rank + 1)) / stats.count) : 100, ...stats };
}

export async function mockGet(env, device, url, now = Date.now()) {
  const exam = cleanExam(url.searchParams.get("exam"));
  const { key: week, ends } = weekOf(now);
  const mine = device ? await env.DB.prepare("SELECT net FROM mock WHERE week = ?1 AND exam = ?2 AND device = ?3").bind(week, exam, device).first() : null;
  return { week, ends, done: !!mine, ...(await mockStats(env, week, exam)) };
}

// ---------------------------------------------------------------------------
// Çalışma odası

export async function roomPing(env, device, body, now = Date.now()) {
  const room = typeof body.room === "string" && /^[a-z0-9_:-]{2,60}$/i.test(body.room) ? body.room.toLowerCase() : null;
  if (!room) throw new ApiError("bad_room");
  const nick = cleanNick(body.nick);
  const leave = body.leave === true;
  if (leave) {
    await env.DB.prepare("DELETE FROM room WHERE room = ?1 AND device = ?2").bind(room, device).run();
  } else {
    const until = now + int(body.minutes, 1, 180) * 60000;
    await env.DB
      .prepare("INSERT INTO room (room, device, nick, at, until) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLICT(room, device) DO UPDATE SET nick = ?3, at = ?4, until = ?5")
      .bind(room, device, nick, now, until)
      .run();
  }
  // Ara sıra eski kayıtları temizle.
  if (Math.random() < 0.05) await env.DB.prepare("DELETE FROM room WHERE at < ?1").bind(now - 3600000).run();
  const { results } = await env.DB
    .prepare("SELECT device, nick, until FROM room WHERE room = ?1 AND at > ?2 ORDER BY at DESC LIMIT 60")
    .bind(room, now - 150000)
    .all();
  const all = await env.DB.prepare("SELECT COUNT(*) AS n FROM room WHERE at > ?1").bind(now - 150000).first();
  return {
    room,
    count: results.length,
    everywhere: all?.n ?? 0,
    people: results.map((r) => ({ nick: r.nick, left: Math.max(0, Math.round((r.until - now) / 60000)), me: r.device === device })),
  };
}

// ---------------------------------------------------------------------------
// Gruplar, öğretmen panosu, kurum ligi

async function ownerOf(env, code, request) {
  const key = request.headers.get("x-netice-owner") || "";
  if (!key) return false;
  const g = await env.DB.prepare("SELECT owner FROM groups WHERE code = ?1").bind(code).first();
  return !!g && g.owner === (await sha(key));
}

export async function groupCreate(env, device, body, now = Date.now()) {
  const name = cleanText(body.name, 2, 40);
  const exam = cleanExam(body.exam);
  const owner = randomCode(24);
  let code;
  for (let i = 0; i < 6; i++) {
    code = randomCode(6);
    const r = await env.DB
      .prepare("INSERT OR IGNORE INTO groups (code, name, exam, owner, created) VALUES (?1, ?2, ?3, ?4, ?5)")
      .bind(code, name, exam, await sha(owner), now)
      .run();
    if (r.meta?.changes) break;
    code = null;
  }
  if (!code) throw new ApiError("busy", 503);
  if (body.join !== false && body.nick) await groupJoin(env, device, { code, nick: body.nick }, now);
  return { code, ownerKey: owner, name, exam };
}

export async function groupJoin(env, device, body, now = Date.now()) {
  const code = cleanCode(body.code);
  const nick = cleanNick(body.nick);
  const g = await env.DB.prepare("SELECT code, name, exam FROM groups WHERE code = ?1").bind(code).first();
  if (!g) throw new ApiError("no_group", 404);
  const n = await env.DB.prepare("SELECT COUNT(*) AS n FROM members WHERE code = ?1").bind(code).first();
  if ((n?.n ?? 0) >= 500) throw new ApiError("group_full");
  await env.DB
    .prepare("INSERT INTO members (code, device, nick, share, joined) VALUES (?1, ?2, ?3, ?4, ?5) ON CONFLICT(code, device) DO UPDATE SET nick = ?3, share = ?4")
    .bind(code, device, nick, body.share === false ? 0 : 1, now)
    .run();
  return { code, name: g.name, exam: g.exam };
}

export async function groupLeave(env, device, body) {
  const code = cleanCode(body.code);
  await env.DB.prepare("DELETE FROM members WHERE code = ?1 AND device = ?2").bind(code, device).run();
  return { ok: true };
}

/** Üyenin haftalık özeti; [codes] üye olduğu gruplar. */
export async function groupUpdate(env, device, body, now = Date.now()) {
  const codes = (Array.isArray(body.codes) ? body.codes : []).slice(0, 10).map(cleanCode);
  const xp = int(body.xp, 0, 20000);
  const st = body.stats && typeof body.stats === "object" ? body.stats : {};
  const stats = JSON.stringify({
    minutes: int(st.minutes, 0, 10000),
    answered: int(st.answered, 0, 100000),
    correct: int(st.correct, 0, 100000),
    streak: int(st.streak, 0, 10000),
    topics: int(st.topics, 0, 10000),
    weak: (Array.isArray(st.weak) ? st.weak : []).slice(0, 5).map((w) => (typeof w === "string" ? w.slice(0, 80) : "")).filter(Boolean),
    days: (Array.isArray(st.days) ? st.days : []).slice(0, 7).map((d) => int(d, 0, 2000)),
  });
  const week = weekOf(now).key;
  if (codes.length) {
    await env.DB.batch(codes.map((c) => env.DB.prepare("UPDATE members SET xp = ?3, stats = ?4, week = ?5 WHERE code = ?1 AND device = ?2").bind(c, device, xp, stats, week)));
  }
  return { ok: true };
}

export async function groupGet(env, device, url, request, now = Date.now()) {
  const code = cleanCode(url.searchParams.get("code"));
  const g = await env.DB.prepare("SELECT code, name, exam, task, task_at FROM groups WHERE code = ?1").bind(code).first();
  if (!g) throw new ApiError("no_group", 404);
  const owner = await ownerOf(env, code, request);
  const { key: week } = weekOf(now);
  const { results } = await env.DB
    .prepare(
      "SELECT m.device, m.nick, m.share, m.stats, CASE WHEN m.week = ?2 THEN m.xp ELSE 0 END AS xp, k.net AS net FROM members m LEFT JOIN mock k ON k.device = m.device AND k.week = ?2 AND k.exam = ?3 WHERE m.code = ?1 ORDER BY xp DESC LIMIT 500",
    )
    .bind(code, week, g.exam)
    .all();
  const isMember = results.some((r) => r.device === device);
  if (!isMember && !owner) throw new ApiError("not_member", 403);
  const races = await env.DB
    .prepare(
      "SELECT r.code, r.title, r.secs, r.qids, r.starts, r.ends, (SELECT COUNT(*) FROM racers x WHERE x.code = r.code AND x.finished = 1) AS n, (SELECT finished FROM racers y WHERE y.code = r.code AND y.device = ?2) AS mine FROM races r WHERE r.grp = ?1 ORDER BY r.created DESC LIMIT 5",
    )
    .bind(code, device)
    .all();
  const nets = results.filter((r) => r.net !== null && r.net !== undefined).map((r) => r.net);
  return {
    code,
    name: g.name,
    exam: g.exam,
    task: g.task,
    taskAt: g.task_at,
    owner,
    week,
    mockAvg: nets.length ? nets.reduce((a, b) => a + b, 0) / nets.length : null,
    mockCount: nets.length,
    races: races.results.map((r) => ({ code: r.code, title: r.title, secs: r.secs, count: JSON.parse(r.qids).length, ends: r.ends, open: r.ends > now, finished: r.n, mine: !!r.mine })),
    members: results.map((r) => {
      const m = { nick: r.nick, xp: r.xp, me: r.device === device, net: r.net ?? null };
      if (owner && r.share) m.stats = JSON.parse(r.stats || "{}");
      if (owner && !r.share) m.private = true;
      return m;
    }),
  };
}

export async function groupTask(env, device, body, request, now = Date.now()) {
  const code = cleanCode(body.code);
  if (!(await ownerOf(env, code, request))) throw new ApiError("not_owner", 403);
  const task = typeof body.task === "string" && body.task.trim() === "" ? "" : cleanText(body.task, 2, 400);
  await env.DB.prepare("UPDATE groups SET task = ?2, task_at = ?3 WHERE code = ?1").bind(code, task, now).run();
  return { ok: true };
}

export async function groupKick(env, device, body, request) {
  const code = cleanCode(body.code);
  if (!(await ownerOf(env, code, request))) throw new ApiError("not_owner", 403);
  const nick = typeof body.nick === "string" ? body.nick : "";
  await env.DB.prepare("DELETE FROM members WHERE code = ?1 AND nick = ?2").bind(code, nick).run();
  return { ok: true };
}

/** Kurum ligi: haftanın Türkiye geneli denemesini en az 3 üyesi çözen gruplar, ortalama nete göre. */
export async function institutions(env, url, now = Date.now()) {
  const exam = cleanExam(url.searchParams.get("exam"));
  const { key: week, ends } = weekOf(now);
  const { results } = await env.DB
    .prepare(
      "SELECT g.code, g.name, COUNT(k.device) AS n, AVG(k.net) AS avg FROM groups g JOIN members m ON m.code = g.code JOIN mock k ON k.device = m.device AND k.week = ?1 AND k.exam = ?2 WHERE g.exam = ?2 GROUP BY g.code HAVING n >= 3 ORDER BY avg DESC LIMIT 50",
    )
    .bind(week, exam)
    .all();
  return { week, ends, groups: results.map((r) => ({ name: r.name, members: r.n, avg: Math.round(r.avg * 100) / 100 })) };
}

// ---------------------------------------------------------------------------
// Bilgi yarışması: günün sıralaması, hemen yarış, arkadaş odası, sınıf yarışı.
// Sorular uygulamadadır; sunucu yalnız soru kimliklerini ve puanları tutar.

const PUBLIC_SEATS = 8;
const PUBLIC_WAIT = 20000; // rakip bekleme süresi
const COUNTDOWN = 5000;
const HOUR = 3600000;

/** Bir soruda alınabilecek en yüksek puan (uygulamadaki puan kuralı, +10 sn joker dahil). */
const maxPoint = (secs) => Math.floor(((100 + 5 * (secs + 10)) * 15) / 10);

const cleanQids = (v) => {
  const list = [...new Set(Array.isArray(v) ? v : [])];
  if (list.length < 3 || list.length > 50) throw new ApiError("bad_race");
  return list.map(cleanQ);
};
const cleanBank = (v) => (typeof v === "string" && /^[a-z0-9]{1,16}$/.test(v) ? v : "");
const cleanSecs = (v) => (Number(v) === 0 ? 0 : int(v, 5, 120));

/** Gün anahtarı "2026-12-28", hafta sonu yarışı "2026-12-26h" (cumartesinin tarihi). */
function cleanDay(v, now) {
  const m = typeof v === "string" ? /^(\d{4}-\d{2}-\d{2})(h?)$/.exec(v) : null;
  const t = m ? Date.parse(`${m[1]}T00:00:00Z`) : NaN;
  if (!Number.isFinite(t)) throw new ApiError("bad_day");
  const age = (now + TR_OFFSET - t) / 86400000;
  if (age < -1 || age > (m[2] ? 4 : 2)) throw new ApiError("day_over");
  return v;
}

async function dayBoard(env, device, day, exam) {
  const { results } = await env.DB
    .prepare("SELECT device, nick, score, correct, total FROM race_day WHERE day = ?1 AND exam = ?2 ORDER BY score DESC, created ASC LIMIT 50")
    .bind(day, exam)
    .all();
  const n = await env.DB.prepare("SELECT COUNT(*) AS n FROM race_day WHERE day = ?1 AND exam = ?2").bind(day, exam).first();
  const mine = await env.DB.prepare("SELECT nick, score, correct, total, created FROM race_day WHERE day = ?1 AND exam = ?2 AND device = ?3").bind(day, exam, device).first();
  let me = null;
  if (mine) {
    const above = await env.DB
      .prepare("SELECT COUNT(*) AS n FROM race_day WHERE day = ?1 AND exam = ?2 AND (score > ?3 OR (score = ?3 AND created < ?4))")
      .bind(day, exam, mine.score, mine.created)
      .first();
    me = { rank: (above?.n ?? 0) + 1, nick: mine.nick, score: mine.score, correct: mine.correct, total: mine.total };
  }
  return { day, count: n?.n ?? 0, me, players: results.map((r) => ({ nick: r.nick, score: r.score, correct: r.correct, total: r.total, me: r.device === device })) };
}

export async function raceDaySubmit(env, device, body, now = Date.now()) {
  const exam = cleanExam(body.exam);
  const nick = cleanNick(body.nick);
  const day = cleanDay(body.day, now);
  const total = int(body.total, 1, 50);
  const correct = int(body.correct, 0, total);
  const score = int(body.score, 0, correct * maxPoint(cleanSecs(body.secs)));
  await env.DB
    .prepare("INSERT OR IGNORE INTO race_day (day, exam, device, nick, score, correct, total, created) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8)")
    .bind(day, exam, device, nick, score, correct, total, now)
    .run();
  if (Math.random() < 0.02) await env.DB.prepare("DELETE FROM race_day WHERE created < ?1").bind(now - 40 * 86400000).run();
  return dayBoard(env, device, day, exam);
}

export async function raceDayGet(env, device, url, now = Date.now()) {
  return dayBoard(env, device, cleanDay(url.searchParams.get("day"), now), cleanExam(url.searchParams.get("exam")));
}

const raceOf = async (env, code) => {
  const r = await env.DB.prepare("SELECT * FROM races WHERE code = ?1").bind(code).first();
  if (!r) throw new ApiError("no_race", 404);
  return r;
};

/** Yarışın durumu ve sıralaması. Sunucu saati de gider: cihaz saati yanlış olsa da geri sayım doğru işler. */
async function raceState(env, device, code, now) {
  const r = await raceOf(env, code);
  const { results } = await env.DB.prepare("SELECT device, nick, score, correct, done, finished FROM racers WHERE code = ?1 ORDER BY score DESC, at ASC, joined ASC LIMIT 200").bind(code).all();
  const n = await env.DB.prepare("SELECT COUNT(*) AS n FROM racers WHERE code = ?1").bind(code).first();
  return {
    code,
    kind: r.kind,
    exam: r.exam,
    title: r.title,
    qids: JSON.parse(r.qids),
    secs: r.secs,
    host: r.owner === device,
    starts: r.starts,
    ends: r.ends,
    now,
    count: n?.n ?? 0,
    players: results.map((x) => ({ nick: x.nick, score: x.score, correct: x.correct, done: x.done, finished: !!x.finished, me: x.device === device })),
  };
}

async function raceInsert(env, r, now) {
  if (Math.random() < 0.02) {
    await env.DB.prepare("DELETE FROM racers WHERE code IN (SELECT code FROM races WHERE ends < ?1)").bind(now - 14 * 86400000).run();
    await env.DB.prepare("DELETE FROM races WHERE ends < ?1").bind(now - 14 * 86400000).run();
  }
  for (let i = 0; i < 6; i++) {
    const code = randomCode(6);
    const q = await env.DB
      .prepare("INSERT OR IGNORE INTO races (code, kind, exam, bank, grp, title, qids, secs, owner, starts, ends, created) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12)")
      .bind(code, r.kind, r.exam, r.bank ?? "", r.grp ?? "", r.title ?? "", JSON.stringify(r.qids), r.secs, r.owner, r.starts, r.ends, now)
      .run();
    if (q.meta?.changes) return code;
  }
  throw new ApiError("busy", 503);
}

const racerAdd = (env, code, device, nick, now) =>
  env.DB
    .prepare("INSERT INTO racers (code, device, nick, joined, at) VALUES (?1, ?2, ?3, ?4, ?4) ON CONFLICT(code, device) DO UPDATE SET nick = ?3")
    .bind(code, device, nick, now)
    .run();

/** Hemen yarış: önce rakip bekleyen, yoksa son iki günde oynanmış ve yeri olan yarış; o da yoksa yeni yarış. */
export async function raceMatch(env, device, body, now = Date.now()) {
  const exam = cleanExam(body.exam);
  const nick = cleanNick(body.nick);
  const bank = cleanBank(body.bank);
  const qids = cleanQids(body.qids);
  const secs = cleanSecs(body.secs);
  const open = await env.DB
    .prepare(
      "SELECT r.code, (SELECT COUNT(*) FROM racers x WHERE x.code = r.code) AS n FROM races r WHERE r.kind = 'acik' AND r.exam = ?1 AND r.bank = ?2 AND r.ends > ?3 AND NOT EXISTS (SELECT 1 FROM racers y WHERE y.code = r.code AND y.device = ?4) AND n < ?5 AND n > 0 ORDER BY CASE WHEN r.starts > ?6 THEN 0 ELSE 1 END, r.created DESC LIMIT 1",
    )
    .bind(exam, bank, now, device, PUBLIC_SEATS, now + 1500)
    .first();
  const code = open?.code ?? (await raceInsert(env, { kind: "acik", exam, bank, qids, secs, owner: device, starts: now + PUBLIC_WAIT, ends: now + 48 * HOUR }, now));
  await racerAdd(env, code, device, nick, now);
  return raceState(env, device, code, now);
}

export async function raceCreate(env, device, body, request, now = Date.now()) {
  const exam = cleanExam(body.exam);
  const qids = cleanQids(body.qids);
  const secs = cleanSecs(body.secs);
  const title = typeof body.title === "string" && body.title.trim() ? cleanText(body.title, 2, 60) : "";
  if (body.group) {
    const grp = cleanCode(body.group);
    if (!(await ownerOf(env, grp, request))) throw new ApiError("not_owner", 403);
    const code = await raceInsert(env, { kind: "sinif", exam, grp, title, qids, secs, owner: device, starts: now, ends: now + int(body.hours, 1, 14 * 24) * HOUR }, now);
    return raceState(env, device, code, now);
  }
  const nick = cleanNick(body.nick);
  const code = await raceInsert(env, { kind: "oda", exam, title, qids, secs, owner: device, starts: 0, ends: now + 24 * HOUR }, now);
  await racerAdd(env, code, device, nick, now);
  return raceState(env, device, code, now);
}

export async function raceJoin(env, device, body, now = Date.now()) {
  const code = cleanCode(body.code);
  const nick = cleanNick(body.nick);
  const r = await raceOf(env, code);
  const mine = await env.DB.prepare("SELECT done FROM racers WHERE code = ?1 AND device = ?2").bind(code, device).first();
  if (!mine) {
    if (r.ends <= now) throw new ApiError("race_over");
    if (r.kind === "sinif") {
      const m = await env.DB.prepare("SELECT nick FROM members WHERE code = ?1 AND device = ?2").bind(r.grp, device).first();
      if (!m) throw new ApiError("not_member", 403);
    }
    const n = await env.DB.prepare("SELECT COUNT(*) AS n FROM racers WHERE code = ?1").bind(code).first();
    if ((n?.n ?? 0) >= (r.kind === "acik" ? PUBLIC_SEATS : r.kind === "oda" ? 100 : 500)) throw new ApiError("race_full");
  }
  await racerAdd(env, code, device, nick, now);
  return raceState(env, device, code, now);
}

export async function raceStart(env, device, body, now = Date.now()) {
  const code = cleanCode(body.code);
  const r = await raceOf(env, code);
  if (r.owner !== device) throw new ApiError("not_owner", 403);
  if (!r.starts) await env.DB.prepare("UPDATE races SET starts = ?2 WHERE code = ?1").bind(code, now + COUNTDOWN).run();
  return raceState(env, device, code, now);
}

/** Yarış sürerken her cevapta, bitince [finished] ile. Biten yarışın puanı değişmez. */
export async function raceScore(env, device, body, now = Date.now()) {
  const code = cleanCode(body.code);
  const r = await raceOf(env, code);
  if (!r.starts || r.starts > now + 1500) throw new ApiError("not_started");
  // Süre dolmadan başlayan bitirebilsin diye bir saat pay.
  if (r.ends + HOUR < now) throw new ApiError("race_over");
  const total = JSON.parse(r.qids).length;
  const done = int(body.done, 0, total);
  const correct = int(body.correct, 0, done);
  const score = int(body.score, 0, correct * maxPoint(r.secs));
  await env.DB
    .prepare("UPDATE racers SET score = ?3, correct = ?4, done = ?5, finished = ?6, at = ?7 WHERE code = ?1 AND device = ?2 AND finished = 0 AND done <= ?5")
    .bind(code, device, score, correct, done, body.finished === true ? 1 : 0, now)
    .run();
  return raceState(env, device, code, now);
}

/** Sıralamayı yarışın üyeleri ve sınıf yarışını açan öğretmen görür. */
export async function raceGet(env, device, url, now = Date.now()) {
  const code = cleanCode(url.searchParams.get("code"));
  const s = await raceState(env, device, code, now);
  if (!s.host) {
    const me = await env.DB.prepare("SELECT 1 AS v FROM racers WHERE code = ?1 AND device = ?2").bind(code, device).first();
    if (!me) throw new ApiError("not_member", 403);
  }
  return s;
}

// ---------------------------------------------------------------------------
// Soru altı tartışma ve başarı hikâyeleri ("hikaye:<sınav>")

const cleanQ = (v) => {
  if (typeof v !== "string" || !/^[a-z0-9_:.-]{2,80}$/i.test(v)) throw new ApiError("bad_question");
  return v;
};

const MEYDAN_DAILY = 20; // bir cihazın Meydan'a günlük gönderi ve cevap sınırı
const isPost = (q) => q.startsWith("meydan:");
const isReply = (q) => q.startsWith("cevap:");

/** Engelleme için yazar anahtarı: cihaz kimliği başkasına hiç gönderilmez. */
const authorKey = async (device) => (await sha(`yazar:${device}`)).slice(0, 16);

export async function commentsGet(env, device, url) {
  const q = cleanQ(url.searchParams.get("q"));
  const before = int(url.searchParams.get("before"), 0, Number.MAX_SAFE_INTEGER) || Number.MAX_SAFE_INTEGER;
  const order = isPost(q) ? "c.id DESC" : isReply(q) ? "c.id ASC" : "c.likes DESC, c.created DESC";
  const { results } = await env.DB
    .prepare(
      `SELECT c.id, c.device, c.nick, c.text, c.created, c.likes, EXISTS(SELECT 1 FROM votes v WHERE v.cid = c.id AND v.device = ?2 AND v.kind = 'like') AS liked, (SELECT COUNT(*) FROM comments r WHERE r.qid = 'cevap:' || c.id AND r.hidden = 0) AS replies FROM comments c WHERE c.qid = ?1 AND c.hidden = 0 AND c.id < ?3 ORDER BY ${order} LIMIT ${isReply(q) ? 200 : 60}`,
    )
    .bind(q, device || "-", before)
    .all();
  const comments = await Promise.all(
    results.map(async (r) => ({
      id: r.id,
      nick: r.nick,
      text: r.text,
      created: r.created,
      likes: r.likes,
      liked: !!r.liked,
      mine: r.device === device,
      replies: r.replies,
      who: await authorKey(r.device),
    })),
  );
  return { q, comments };
}

export async function commentAdd(env, device, body, now = Date.now()) {
  const q = cleanQ(body.q);
  const story = q.startsWith("hikaye:");
  const board = isPost(q) || isReply(q);
  const nick = cleanNick(body.nick);
  const text = cleanText(body.text, 3, story || isPost(q) ? 1200 : 500);
  if (isPost(q) && !/^meydan:[a-z-]{2,24}:[a-z]{2,16}$/.test(q)) throw new ApiError("bad_question");
  if (isReply(q)) {
    const parent = /^cevap:(\d{1,15})$/.exec(q);
    const row = parent && (await env.DB.prepare("SELECT qid FROM comments WHERE id = ?1 AND hidden = 0").bind(Number(parent[1])).first());
    if (!row || !isPost(row.qid)) throw new ApiError("no_comment", 404);
  }
  if (board) {
    const day = await env.DB
      .prepare("SELECT COUNT(*) AS n FROM comments WHERE device = ?1 AND created > ?2 AND (qid LIKE 'meydan:%' OR qid LIKE 'cevap:%')")
      .bind(device, now - 86400000)
      .first();
    if ((day?.n ?? 0) >= MEYDAN_DAILY) throw new ApiError("limit", 429);
  } else {
    const mine = await env.DB.prepare("SELECT COUNT(*) AS n FROM comments WHERE qid = ?1 AND device = ?2").bind(q, device).first();
    if ((mine?.n ?? 0) >= (story ? 2 : 5)) throw new ApiError("too_many");
  }
  const r = await env.DB
    .prepare("INSERT INTO comments (qid, device, nick, text, created) VALUES (?1, ?2, ?3, ?4, ?5) RETURNING id")
    .bind(q, device, nick, text, now)
    .first();
  return { id: r.id, nick, text, created: now, likes: 0, liked: false, mine: true, replies: 0, who: await authorKey(device) };
}

export async function commentVote(env, device, body, kind) {
  const id = int(body.id, 1, Number.MAX_SAFE_INTEGER);
  const c = await env.DB.prepare("SELECT id, device FROM comments WHERE id = ?1").bind(id).first();
  if (!c) throw new ApiError("no_comment", 404);
  if (c.device === device) return { ok: true };
  const r = await env.DB.prepare("INSERT OR IGNORE INTO votes (cid, device, kind) VALUES (?1, ?2, ?3)").bind(id, device, kind).run();
  if (r.meta?.changes) {
    if (kind === "like") await env.DB.prepare("UPDATE comments SET likes = likes + 1 WHERE id = ?1").bind(id).run();
    else await env.DB.prepare("UPDATE comments SET reports = reports + 1, hidden = CASE WHEN reports + 1 >= ?2 THEN 1 ELSE hidden END WHERE id = ?1").bind(id, HIDE_AT).run();
  }
  return { ok: true };
}

export async function commentDelete(env, device, body) {
  const id = int(body.id, 1, Number.MAX_SAFE_INTEGER);
  const r = await env.DB.prepare("DELETE FROM comments WHERE id = ?1 AND device = ?2").bind(id, device).run();
  if (r.meta?.changes) await env.DB.prepare("DELETE FROM comments WHERE qid = ?1").bind(`cevap:${id}`).run();
  return { ok: true };
}

// ---------------------------------------------------------------------------

export async function route(request, env, now = Date.now()) {
  const url = new URL(request.url);
  if (request.method === "OPTIONS") return new Response(null, { headers: CORS });
  if (url.pathname === "/") return { ok: true, service: "netice-topluluk" };
  if (!url.pathname.startsWith("/t/")) throw new ApiError("not_found", 404);
  if (request.headers.get("x-netice-app") !== (env.APP_KEY || APP_KEY)) throw new ApiError("forbidden", 403);
  if (!env.DB) throw new ApiError("not_configured", 503);
  const device = request.headers.get("x-netice-device") || "";
  const validDevice = /^[A-Za-z0-9-]{8,64}$/.test(device);
  const p = url.pathname.slice(3);

  if (request.method === "GET") {
    if (p === "deneme") return mockGet(env, validDevice ? device : "", url, now);
    if (p === "grup") {
      if (!validDevice) throw new ApiError("bad_device");
      return groupGet(env, device, url, request, now);
    }
    if (p === "yaris" || p === "yaris/gun") {
      if (!validDevice) throw new ApiError("bad_device");
      return p === "yaris" ? raceGet(env, device, url, now) : raceDayGet(env, device, url, now);
    }
    if (p === "kurumlar") return institutions(env, url, now);
    if (p === "yorum") return commentsGet(env, validDevice ? device : "", url);
    throw new ApiError("not_found", 404);
  }
  if (request.method !== "POST") throw new ApiError("not_found", 404);
  if (!validDevice) throw new ApiError("bad_device");
  let body;
  try {
    body = await request.json();
  } catch {
    throw new ApiError("bad_request");
  }
  if (!body || typeof body !== "object") throw new ApiError("bad_request");
  await countWrite(env, device, request.headers.get("cf-connecting-ip") || "unknown", now);
  switch (p) {
    case "lig":
      return league(env, device, body, now);
    case "deneme":
      return mockSubmit(env, device, body, now);
    case "oda":
      return roomPing(env, device, body, now);
    case "grup/kur":
      return groupCreate(env, device, body, now);
    case "grup/katil":
      return groupJoin(env, device, body, now);
    case "grup/ayril":
      return groupLeave(env, device, body);
    case "grup/guncelle":
      return groupUpdate(env, device, body, now);
    case "grup/gorev":
      return groupTask(env, device, body, request, now);
    case "grup/cikar":
      return groupKick(env, device, body, request);
    case "yaris/gun":
      return raceDaySubmit(env, device, body, now);
    case "yaris/eslesme":
      return raceMatch(env, device, body, now);
    case "yaris/kur":
      return raceCreate(env, device, body, request, now);
    case "yaris/katil":
      return raceJoin(env, device, body, now);
    case "yaris/basla":
      return raceStart(env, device, body, now);
    case "yaris/puan":
      return raceScore(env, device, body, now);
    case "yorum":
      return commentAdd(env, device, body, now);
    case "yorum/begen":
      return commentVote(env, device, body, "like");
    case "yorum/bildir":
      return commentVote(env, device, body, "report");
    case "yorum/sil":
      return commentDelete(env, device, body);
  }
  throw new ApiError("not_found", 404);
}

/** İşi çalıştırır, sonucu ya da hatayı JSON yanıtına çevirir. */
export async function respond(fn) {
  try {
    const out = await fn();
    return out instanceof Response ? out : json(out);
  } catch (e) {
    if (e instanceof ApiError) return json({ error: e.code }, e.status);
    console.error("topluluk", String(e?.stack || e));
    return json({ error: "server" }, 500);
  }
}

/** Testlerde ve D1 ile: doğrudan çalışır (Cloudflare'de giriş src/worker.js). */
export default {
  fetch: (request, env) => respond(() => route(request, env)),
};
