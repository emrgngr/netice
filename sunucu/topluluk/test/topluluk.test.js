import test from "node:test";
import assert from "node:assert/strict";
import worker, { weekOf, isRude, scrub, cleanNick, GROUP_SIZE } from "../src/index.js";
import { raceMatch, raceScore, raceStart, raceDaySubmit } from "../src/index.js";
import { fakeD1 } from "./d1.js";

const env = () => ({ DB: fakeD1() });
const call = async (e, method, path, body, { device = "cihaz-0001", owner } = {}) => {
  const headers = { "content-type": "application/json", "x-netice-app": "netice-sinav-1", "x-netice-device": device };
  if (owner) headers["x-netice-owner"] = owner;
  const res = await worker.fetch(new Request(`https://x.dev${path}`, { method, headers, body: body ? JSON.stringify(body) : undefined }), e);
  return { status: res.status, data: await res.json() };
};

test("hafta anahtarı: Türkiye saatiyle pazartesi başlar", () => {
  // 2026-12-06 Pazar 22:00 TR → 49. hafta; 2026-12-06 21:30 UTC = 7 Aralık 00:30 TR → 50. hafta
  assert.equal(weekOf(Date.UTC(2026, 11, 6, 19, 0)).key, "2026-W49");
  assert.equal(weekOf(Date.UTC(2026, 11, 6, 21, 30)).key, "2026-W50");
  assert.equal(weekOf(Date.UTC(2027, 0, 1, 12)).key, "2026-W53");
});

test("süzgeç: küfür, bağlantı, telefon", () => {
  assert.ok(isRude("sen bir gerizekalısın gerizekalı"));
  assert.ok(!isRude("malzeme ve mal varlığı aptalca bir hata"));
  assert.equal(scrub("bak www.site.com ve a@b.com ara 0532 123 45 67"), "bak … ve … ara …");
  assert.throws(() => cleanNick("x"));
  assert.equal(cleanNick("  Ayşe  K. "), "Ayşe K.");
});

test("kimlik ve uygulama anahtarı", async () => {
  const e = env();
  const r = await worker.fetch(new Request("https://x.dev/t/lig", { method: "POST", body: "{}" }), e);
  assert.equal(r.status, 403);
  assert.equal((await call(e, "POST", "/t/lig", { exam: "kpss", nick: "Ali", xp: 1 }, { device: "x" })).data.error, "bad_device");
});

test("lig: 30 kişilik gruplar, sıralama, kendi satırım", async () => {
  const e = env();
  for (let i = 0; i < GROUP_SIZE + 3; i++) {
    const r = await call(e, "POST", "/t/lig", { exam: "kpss_lisans", nick: `Oyuncu ${i}`, xp: i * 10 }, { device: `cihaz-${String(i).padStart(4, "0")}` });
    assert.equal(r.status, 200);
  }
  const last = await call(e, "POST", "/t/lig", { exam: "kpss_lisans", nick: "Oyuncu 32", xp: 5 }, { device: "cihaz-0032" });
  assert.equal(last.data.players.length, 3); // 31., 32., 33. oyuncu ikinci grupta
  assert.equal(last.data.players.find((p) => p.me).xp, 320); // puan düşmez (en yüksek kalır)
  const first = await call(e, "POST", "/t/lig", { exam: "kpss_lisans", nick: "Oyuncu 0", xp: 1000 }, { device: "cihaz-0000" });
  assert.equal(first.data.players.length, GROUP_SIZE);
  assert.equal(first.data.players[0].nick, "Oyuncu 0");
  assert.equal(first.data.tier, 0);
});

test("lig: ilk 5 üst lige çıkar, son 5 iner", async () => {
  const e = env();
  const w1 = Date.UTC(2026, 11, 2, 12);
  const { league } = await import("../src/index.js");
  for (let i = 0; i < 12; i++) await league(e, `cihaz-${i}xxxxx`, { exam: "yds", nick: `N${i}`, xp: 100 + i }, w1);
  const w2 = w1 + 7 * 86400000;
  const top = await league(e, "cihaz-11xxxxx", { exam: "yds", nick: "N11", xp: 0 }, w2);
  assert.equal(top.tier, 1);
  const mid = await league(e, "cihaz-5xxxxx", { exam: "yds", nick: "N5", xp: 0 }, w2);
  assert.equal(mid.tier, 0);
});

test("Türkiye geneli deneme: haftada bir sonuç, sıralama ve dağılım", async () => {
  const e = env();
  const nets = [30, 50, 70, 50];
  let r;
  for (let i = 0; i < nets.length; i++) {
    r = await call(e, "POST", "/t/deneme", { exam: "kpss_lisans", nick: `K${i}`, net: nets[i], total: 120, seconds: 6000 - i }, { device: `deneme-${i}aaaa` });
  }
  assert.equal(r.data.rank, 2); // 70 önde; aynı nette daha kısa süre önde
  assert.equal(r.data.count, 4);
  const again = await call(e, "POST", "/t/deneme", { exam: "kpss_lisans", nick: "K0", net: 120, total: 120, seconds: 10 }, { device: "deneme-0aaaa" });
  assert.equal(again.data.net, 30); // ilk sonuç geçerli
  const g = await call(e, "GET", "/t/deneme?exam=kpss_lisans");
  assert.equal(g.data.count, 4);
  assert.equal(g.data.histogram.reduce((a, b) => a + b, 0), 4);
});

test("çalışma odası: odadakiler ve çıkış", async () => {
  const e = env();
  await call(e, "POST", "/t/oda", { room: "genel-kpss", nick: "Ece", minutes: 25 }, { device: "oda-0001" });
  const r = await call(e, "POST", "/t/oda", { room: "genel-kpss", nick: "Can", minutes: 50 }, { device: "oda-0002" });
  assert.equal(r.data.count, 2);
  assert.ok(r.data.people.find((p) => p.me).left >= 49);
  const out = await call(e, "POST", "/t/oda", { room: "genel-kpss", nick: "Can", leave: true }, { device: "oda-0002" });
  assert.equal(out.data.count, 1);
});

test("grup: kur, katıl, özet, öğretmen panosu, ödev, kurum ligi", async () => {
  const e = env();
  const k = await call(e, "POST", "/t/grup/kur", { name: "12-A Fen", exam: "yks_tyt", join: false }, { device: "ogretmen-01" });
  assert.equal(k.status, 200);
  const { code, ownerKey } = k.data;
  assert.match(code, /^[A-Z2-9]{6}$/);
  for (let i = 0; i < 3; i++) {
    const d = `ogrenci-0${i}aa`;
    await call(e, "POST", "/t/grup/katil", { code: code.toLowerCase(), nick: `Öğrenci ${i}`, share: i !== 2 }, { device: d });
    await call(e, "POST", "/t/grup/guncelle", { codes: [code], xp: 100 * (i + 1), stats: { minutes: 90, weak: ["Paragraf"], days: [1, 2, 3] } }, { device: d });
    await call(e, "POST", "/t/deneme", { exam: "yks_tyt", nick: `Öğrenci ${i}`, net: 60 + i, total: 120, seconds: 9000 }, { device: d });
  }
  const m = await call(e, "GET", `/t/grup?code=${code}`, null, { device: "ogrenci-00aa" });
  assert.equal(m.data.members.length, 3);
  assert.equal(m.data.members[0].xp, 300);
  assert.equal(m.data.members[0].stats, undefined); // öğrenci ayrıntı görmez
  const stranger = await call(e, "GET", `/t/grup?code=${code}`, null, { device: "yabanci-0001" });
  assert.equal(stranger.status, 403);
  const t = await call(e, "GET", `/t/grup?code=${code}`, null, { device: "ogretmen-01", owner: ownerKey });
  assert.equal(t.data.owner, true);
  assert.equal(t.data.members.find((x) => x.nick === "Öğrenci 0").stats.weak[0], "Paragraf");
  assert.equal(t.data.members.find((x) => x.nick === "Öğrenci 2").private, true);
  assert.equal((await call(e, "POST", "/t/grup/gorev", { code, task: "Bu hafta 200 paragraf sorusu" }, { device: "ogrenci-00aa" })).status, 403);
  assert.equal((await call(e, "POST", "/t/grup/gorev", { code, task: "Bu hafta 200 paragraf sorusu" }, { device: "ogretmen-01", owner: ownerKey })).status, 200);
  assert.equal((await call(e, "GET", `/t/grup?code=${code}`, null, { device: "ogrenci-01aa" })).data.task, "Bu hafta 200 paragraf sorusu");
  const kl = await call(e, "GET", "/t/kurumlar?exam=yks_tyt");
  assert.equal(kl.data.groups[0].name, "12-A Fen");
  assert.equal(kl.data.groups[0].avg, 61);
  await call(e, "POST", "/t/grup/cikar", { code, nick: "Öğrenci 1" }, { device: "ogretmen-01", owner: ownerKey });
  assert.equal((await call(e, "GET", `/t/grup?code=${code}`, null, { device: "ogrenci-00aa" })).data.members.length, 2);
});

test("tartışma: yaz, beğen, 3 bildirimle gizlenir, küfür reddedilir", async () => {
  const e = env();
  const a = await call(e, "POST", "/t/yorum", { q: "kpss_tarih_q12", nick: "Zeynep", text: "Önce şıkları eledim, sonra tarih sırasına baktım." }, { device: "yorum-0001" });
  assert.equal(a.status, 200);
  const b = await call(e, "POST", "/t/yorum", { q: "kpss_tarih_q12", nick: "Mert", text: "Ben de böyle çözdüm www.reklam.com" }, { device: "yorum-0002" });
  assert.equal(b.data.text, "Ben de böyle çözdüm …");
  assert.equal((await call(e, "POST", "/t/yorum", { q: "kpss_tarih_q12", nick: "Kötü", text: "siktir git" }, { device: "yorum-0003" })).data.error, "rude");
  await call(e, "POST", "/t/yorum/begen", { id: b.data.id }, { device: "yorum-0001" });
  await call(e, "POST", "/t/yorum/begen", { id: b.data.id }, { device: "yorum-0001" }); // ikinci beğeni sayılmaz
  let list = await call(e, "GET", "/t/yorum?q=kpss_tarih_q12", null, { device: "yorum-0001" });
  assert.equal(list.data.comments[0].id, b.data.id);
  assert.equal(list.data.comments[0].likes, 1);
  assert.equal(list.data.comments[0].liked, true);
  for (let i = 0; i < 3; i++) await call(e, "POST", "/t/yorum/bildir", { id: b.data.id }, { device: `bildiren-${i}aaa` });
  list = await call(e, "GET", "/t/yorum?q=kpss_tarih_q12");
  assert.equal(list.data.comments.length, 1);
  const story = await call(e, "POST", "/t/yorum", { q: "hikaye:kpss_lisans", nick: "Elif", text: "Her gün 2 saat, 6 ayda 85 puan aldım." }, { device: "yorum-0001" });
  assert.equal(story.status, 200);
});

test("Meydan: yeniden eskiye, cevaplar, engelleme anahtarı, silinince cevaplar da gider", async () => {
  const e = env();
  const q = "meydan:sinav-tr:genel";
  const yaz = (d, text, key = q) => call(e, "POST", "/t/yorum", { q: key, nick: `N ${d.slice(-1)}`, text }, { device: d });
  const a = await yaz("meydan-0001", "İlk gönderi");
  const b = await yaz("meydan-0002", "İkinci gönderi");
  await call(e, "POST", "/t/yorum/begen", { id: a.data.id }, { device: "meydan-0002" }); // beğeni sırayı değiştirmez
  assert.equal((await yaz("meydan-0002", "Katılıyorum", `cevap:${a.data.id}`)).status, 200);
  await yaz("meydan-0001", "Teşekkürler", `cevap:${a.data.id}`);
  const list = (await call(e, "GET", `/t/yorum?q=${q}`, null, { device: "meydan-0001" })).data.comments;
  assert.deepEqual(list.map((x) => [x.id, x.replies, x.mine]), [[b.data.id, 0, false], [a.data.id, 2, true]]);
  assert.match(list[0].who, /^[0-9a-f]{16}$/);
  assert.ok(!JSON.stringify(list).includes("meydan-0002")); // cihaz kimliği sızmaz
  const older = (await call(e, "GET", `/t/yorum?q=${q}&before=${b.data.id}`)).data.comments;
  assert.deepEqual(older.map((x) => x.id), [a.data.id]);
  const r = (await call(e, "GET", `/t/yorum?q=cevap:${a.data.id}`)).data.comments;
  assert.deepEqual(r.map((x) => x.text), ["Katılıyorum", "Teşekkürler"]);
  assert.equal(r[0].who, list[0].who);
  assert.equal((await yaz("meydan-0001", "Cevaba cevap", `cevap:${r[0].id}`)).data.error, "no_comment");
  assert.equal((await yaz("meydan-0001", "Olmayan alan", "meydan:x")).data.error, "bad_question");
  await call(e, "POST", "/t/yorum/sil", { id: a.data.id }, { device: "meydan-0002" }); // başkası silemez
  assert.equal((await call(e, "GET", `/t/yorum?q=cevap:${a.data.id}`)).data.comments.length, 2);
  await call(e, "POST", "/t/yorum/sil", { id: a.data.id }, { device: "meydan-0001" });
  assert.equal((await call(e, "GET", `/t/yorum?q=cevap:${a.data.id}`)).data.comments.length, 0);
  for (let i = 0; i < 20; i++) await yaz("meydan-0009", `Gönderi ${i}`);
  assert.equal((await yaz("meydan-0009", "Bir tane daha")).data.error, "limit");
});

test("günlük yazma sınırı", async () => {
  const e = { DB: fakeD1(), DEVICE_DAILY_WRITES: "3" };
  for (let i = 0; i < 3; i++) assert.equal((await call(e, "POST", "/t/oda", { room: "genel", nick: "Ali", minutes: 1 })).status, 200);
  assert.equal((await call(e, "POST", "/t/oda", { room: "genel", nick: "Ali", minutes: 1 })).status, 429);
});

const qids = ["a1", "a2", "a3", "a4", "a5"];

test("yarış: günün sıralaması, ilk sonuç geçerli, puan sınırı", async () => {
  const e = env();
  const now = Date.UTC(2026, 11, 28, 18);
  const g = (d, score, day = "2026-12-28") => raceDaySubmit(e, d, { exam: "kolluk", nick: `N ${d.slice(-1)}`, day, score, correct: 8, total: 10, secs: 20 }, now);
  await g("yarisci-1", 900);
  await g("yarisci-2", 1400);
  const r = await g("yarisci-1", 2000);
  assert.equal(r.count, 2);
  assert.deepEqual([r.me.rank, r.me.score], [2, 900]);
  assert.equal(r.players[0].nick, "N 2");
  assert.equal((await g("yarisci-3", 999999)).me.score, 8 * 375); // 8 doğruyla alınabilecek en yüksek puan
  assert.equal((await g("yarisci-1", 500, "2026-12-26h")).count, 1); // hafta sonu ayrı
  await assert.rejects(g("yarisci-1", 500, "2026-12-20"), /day_over/);
  await assert.rejects(g("yarisci-1", 500, "dün"), /bad_day/);
});

test("yarış: hemen yarış eşleştirir; geç gelen aynı sorularla yarışır, kendisiyle eşleşmez", async () => {
  const e = env();
  const t0 = Date.UTC(2026, 11, 28, 18);
  const m = (d, now, bank = "b1", q = qids) => raceMatch(e, d, { exam: "kolluk", nick: `N ${d.slice(-1)}`, bank, qids: q, secs: 20 }, now);
  const a = await m("yarisci-1", t0);
  assert.equal(a.starts, t0 + 20000);
  const b = await m("yarisci-2", t0 + 5000, "b1", ["z1", "z2", "z3"]);
  assert.equal(b.code, a.code);
  assert.deepEqual(b.qids, qids); // yarışı açanın soruları
  assert.notEqual((await m("yarisci-3", t0 + 5000, "b2")).code, a.code); // başka soru bankası
  await assert.rejects(raceScore(e, "yarisci-1", { code: a.code, score: 200, correct: 1, done: 1 }, t0 + 9000), /not_started/);
  await raceScore(e, "yarisci-1", { code: a.code, score: 800, correct: 4, done: 5, finished: true }, t0 + 60000);
  await raceScore(e, "yarisci-1", { code: a.code, score: 1500, correct: 5, done: 5, finished: true }, t0 + 61000);
  const late = await m("yarisci-4", t0 + 24 * 3600000);
  assert.equal(late.code, a.code);
  assert.equal(late.players.find((x) => x.nick === "N 1").score, 800); // biten puan değişmez
  assert.notEqual((await m("yarisci-1", t0 + 24 * 3600000)).code, a.code);
  assert.notEqual((await m("yarisci-5", t0 + 49 * 3600000)).code, a.code); // 48 saat sonra kapanır
});

test("yarış: arkadaş odası, yalnız kuran başlatır", async () => {
  const e = env();
  const k = await call(e, "POST", "/t/yaris/kur", { exam: "kolluk", nick: "Kuran", qids, secs: 20 }, { device: "yarisci-1" });
  assert.equal(k.status, 200);
  assert.equal(k.data.host, true);
  assert.equal(k.data.starts, 0);
  const { code } = k.data;
  assert.equal((await call(e, "GET", `/t/yaris?code=${code}`, null, { device: "yabanci-1" })).status, 403);
  const j = await call(e, "POST", "/t/yaris/katil", { code: code.toLowerCase(), nick: "Konuk" }, { device: "yarisci-2" });
  assert.equal(j.data.players.length, 2);
  assert.equal((await call(e, "POST", "/t/yaris/basla", { code }, { device: "yarisci-2" })).data.error, "not_owner");
  const now = Date.now();
  const s = await raceStart(e, "yarisci-1", { code }, now);
  assert.equal(s.starts, now + 5000);
  assert.equal((await raceStart(e, "yarisci-1", { code }, now + 3000)).starts, now + 5000);
  const r = await raceScore(e, "yarisci-2", { code, score: 300, correct: 2, done: 2 }, now + 6000);
  assert.deepEqual([r.players[0].nick, r.players[0].done, r.players[0].finished], ["Konuk", 2, false]);
  assert.equal((await call(e, "POST", "/t/yaris/katil", { code: "AAAAAA", nick: "X Y" }, { device: "yarisci-2" })).data.error, "no_race");
});

test("yarış: öğretmen sınıfına yarış açar, yalnız üyeler girer", async () => {
  const e = env();
  const { code: grp, ownerKey } = (await call(e, "POST", "/t/grup/kur", { name: "9-A", exam: "kolluk", join: false }, { device: "ogretmen-1" })).data;
  await call(e, "POST", "/t/grup/katil", { code: grp, nick: "Ali K" }, { device: "ogrenci-1" });
  const body = { exam: "kolluk", group: grp, title: "PVSK yarışı", qids, secs: 30, hours: 24 };
  assert.equal((await call(e, "POST", "/t/yaris/kur", body, { device: "ogrenci-1" })).status, 403);
  const y = await call(e, "POST", "/t/yaris/kur", body, { device: "ogretmen-1", owner: ownerKey });
  assert.equal(y.status, 200);
  assert.equal(y.data.players.length, 0);
  const { code } = y.data;
  assert.equal((await call(e, "POST", "/t/yaris/katil", { code, nick: "Yabancı" }, { device: "yabanci-1" })).data.error, "not_member");
  assert.equal((await call(e, "POST", "/t/yaris/katil", { code, nick: "Ali K" }, { device: "ogrenci-1" })).status, 200);
  await call(e, "POST", "/t/yaris/puan", { code, score: 400, correct: 3, done: 5, finished: true }, { device: "ogrenci-1" });
  const g = (await call(e, "GET", `/t/grup?code=${grp}`, null, { device: "ogrenci-1" })).data;
  assert.deepEqual([g.races[0].title, g.races[0].count, g.races[0].finished, g.races[0].mine, g.races[0].open], ["PVSK yarışı", 5, 1, true, true]);
  assert.equal((await call(e, "GET", `/t/yaris?code=${code}`, null, { device: "ogretmen-1" })).data.players[0].score, 400);
});
