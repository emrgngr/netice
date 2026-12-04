import test from "node:test";
import assert from "node:assert/strict";
import worker, { weekOf, isRude, scrub, cleanNick, GROUP_SIZE } from "../src/index.js";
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

test("günlük yazma sınırı", async () => {
  const e = { DB: fakeD1(), DEVICE_DAILY_WRITES: "3" };
  for (let i = 0; i < 3; i++) assert.equal((await call(e, "POST", "/t/oda", { room: "genel", nick: "Ali", minutes: 1 })).status, 200);
  assert.equal((await call(e, "POST", "/t/oda", { room: "genel", nick: "Ali", minutes: 1 })).status, 429);
});
