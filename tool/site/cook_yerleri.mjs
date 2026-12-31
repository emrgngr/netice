// Reklam Merkezi önizlemesi: Çook Tatlı Hayat'ın web uygulamasında her reklam yerini boş bir reklamla
// doldurur, ekranını ve reklamın yerini kaydeder. Yayındaki reklam listesi yalnız bu tarayıcıda değiştirilir.
//   node tool/site/cook_yerleri.mjs <tel|pc> [yer numaraları, virgülle]   → build/yer_cook/, sonra tool/site/reklam_yerleri.py
import fs from 'node:fs';
import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');

const PC = process.argv[2] === 'pc', on = PC ? 'cook_pc' : 'cook_tel', W = PC ? 1440 : 412, H = PC ? 900 : 892;
const sadece = (process.argv[3] || '').split(',').filter(Boolean);
const UYG = 'https://www.cooktatlihayat.com/uygulama/', CIKTI = 'build/yer_cook';
fs.mkdirSync(CIKTI, { recursive: true });
const dizin = `${CIKTI}/${on}.json`, yer = fs.existsSync(dizin) ? JSON.parse(fs.readFileSync(dizin)) : {};

const br = await chromium.launch(process.env.HTTPS_PROXY ? { proxy: { server: process.env.HTTPS_PROXY } } : {});
const ilk = await br.newPage({ ignoreHTTPSErrors: true });
const paket = ilk.waitForResponse((r) => /_expo\/static\/js\/web\/index-.*\.js/.test(r.url()), { timeout: 90000 });
await ilk.goto(UYG, { waitUntil: 'commit' });
let js = await (await paket).text();
await ilk.close();
// Uygulamanın kendi "Reklam alanları" listesi: hangi yer hangi sayfada.
const i = js.indexOf('y=e.SPOTS=['), SPOTS = new Function('e', js.slice(js.lastIndexOf('const ', i), js.indexOf('];function b(a)', i) + 1) + ';return y;')({});
const s0 = js.indexOf('e.AD_SLOTS={'), SLOT = new Function('return ' + js.slice(s0 + 11, js.indexOf('};const u=e.PAGE_AD_ROUTES') + 1))();
const git = js.match(/_r\(d\[\d+\]\)\.globalNav(?=\.push=)/)[0];
js = js.replace(git + '.push=', `globalThis.__nav=${git},${git}.push=`);

const bulReklam = (kaydir) => {
  const e = [...document.querySelectorAll('img,[style*="yer.svg"]')].filter((x) => /yer\.svg/.test(x.src || x.getAttribute('style')) && x.getBoundingClientRect().width > 40).pop();
  if (!e) return null;
  if (kaydir) e.scrollIntoView({ block: 'center' });
  const b = e.getBoundingClientRect();
  return [b.x, b.y, b.width, b.height];
};
async function bir(s) {
  const id = SLOT[s.slot].id, [w, h] = id === 43 ? [1200, 300] : id === 34 ? [1080, 860] : [1200, 400];
  const c = await br.newContext({ viewport: { width: W, height: H }, deviceScaleFactor: PC ? 1 : 1.6, isMobile: !PC, hasTouch: !PC, ignoreHTTPSErrors: true, locale: 'tr-TR', timezoneId: 'Europe/Istanbul' });
  await c.route('**/_expo/static/js/web/index-*.js', (r) => r.fulfill({ contentType: 'application/javascript', body: js }));
  await c.route('**/mobil-reklam.php*', (r) => r.fulfill({ headers: { 'access-control-allow-origin': '*' }, contentType: 'application/json', body: JSON.stringify([{ id: 'm999', alan: id, aktif: 1, resim: 'https://www.cooktatlihayat.com/yer.svg', link: '', gosterim: 'sabit', gecis: 1, sure: 3 }]) }));
  await c.route('**/yer.svg*', (r) => r.fulfill({ contentType: 'image/svg+xml', body: `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><rect width="${w}" height="${h}" fill="#DDE5E1"/></svg>` }));
  await c.route(/reklam-sayac/, (r) => r.abort()); // sayaç şişmesin
  if (s.slot === 'ramazan') await c.clock.install({ time: new Date('2027-02-20T12:00:00+03:00') }); // yalnız Ramazan ayında görünür
  const p = await c.newPage();
  try {
    await p.goto(UYG, { waitUntil: 'domcontentloaded', timeout: 60000 });
    await p.waitForFunction(() => globalThis.__nav?.push, null, { timeout: 60000 });
    const giris = p.getByText('Uygulamaya gir').first();
    await giris.click({ timeout: 9000 }).catch(() => {});
    await p.waitForTimeout(1500);
    if (s.go === 'menu') await p.evaluate(() => globalThis.__nav.menu?.());
    else if (s.go) await p.evaluate((g) => globalThis.__nav.push(g), s.go);
    await p.waitForTimeout(5000);
    let r = null;
    for (let t = 0; t < 14 && !r; t++) {
      r = await p.evaluate(bulReklam, true);
      if (r) break;
      await p.evaluate(() => { const e = [...document.querySelectorAll('div')].filter((x) => x.scrollHeight > x.clientHeight + 80 && /(auto|scroll)/.test(getComputedStyle(x).overflowY) && x.getBoundingClientRect().width > 200).pop(); if (e) e.scrollTop += 500; });
      await p.waitForTimeout(600);
    }
    await p.waitForTimeout(1200);
    const k = r && (await p.evaluate(bulReklam, false));
    if (k) { await p.screenshot({ path: `${CIKTI}/${on}_${id}.png` }); yer[id] = [k[0] / W, k[1] / H, k[2] / W, k[3] / H]; }
    console.log(id, s.slot, k ? k.map(Math.round).join(' ') : 'BULUNAMADI');
  } catch (e) { console.log(id, s.slot, 'HATA', e.message.split('\n')[0]); }
  await c.close();
}
const kuyruk = SPOTS.filter((s) => !sadece.length || sadece.includes(String(SLOT[s.slot].id)));
await Promise.all([0, 1].map(async () => { while (kuyruk.length) await bir(kuyruk.shift()); }));
fs.writeFileSync(dizin, JSON.stringify(yer));
await br.close();
