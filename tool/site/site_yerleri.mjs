// Reklam Merkezi önizlemesi: neticeoptik.com'un her reklam yerinin ekranını ve reklamın yerini kaydeder.
//   node tool/site/site_yerleri.mjs <tel|pc>   → build/yer_site/, sonra python3 tool/site/reklam_yerleri.py
import fs from 'node:fs';
import http from 'node:http';
import path from 'node:path';
import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');

const PC = process.argv[2] === 'pc', on = PC ? 'site_pc' : 'site_tel', W = PC ? 1440 : 412, H = PC ? 900 : 892;
const KOK = path.resolve('web-sitesi'), CIKTI = 'build/yer_site', TUR = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.css': 'text/css', '.svg': 'image/svg+xml', '.png': 'image/png', '.webp': 'image/webp', '.jpg': 'image/jpeg' };
fs.mkdirSync(CIKTI, { recursive: true });
const svg = (w, h) => 'data:image/svg+xml,' + encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><rect width="${w}" height="${h}" fill="#DDE5E1"/></svg>`);
const sunucu = http.createServer((q, s) => {
  const f = path.join(KOK, decodeURIComponent(new URL(q.url, 'http://x').pathname));
  if (!f.startsWith(KOK) || !fs.existsSync(f) || fs.statSync(f).isDirectory()) { s.writeHead(404); return s.end(); }
  let b = fs.readFileSync(f);
  if (f.endsWith('.html')) b = String(b).replace('</head>', '<script src="/reklam.js" defer></script></head>'); // yayında tool/site/site_reklam.py ekler
  s.writeHead(200, { 'content-type': TUR[path.extname(f)] || 'application/octet-stream' });
  s.end(b);
}).listen(0);
const adres = `http://localhost:${sunucu.address().port}`, br = await chromium.launch(), yer = {};
const c = await br.newContext({ viewport: { width: W, height: H }, deviceScaleFactor: PC ? 1 : 1.6, isMobile: !PC, hasTouch: !PC, locale: 'tr-TR', reducedMotion: 'reduce' });
await c.route((u) => u.origin !== adres && u.protocol !== 'data:', (r) => r.abort());
const p = await c.newPage();
await p.goto(adres + '/index.html');
const alanlar = await p.evaluate(() => window.NeticeReklam.ALANLAR.map((a) => ({ id: a.id, sayfa: a.sayfa, bicim: a.bicim })));
for (const a of alanlar) {
  const [w, h] = a.bicim === 'kose' ? [1280, 720] : a.bicim === 'serit' ? [1200, 240] : PC ? [1200, 300] : [1280, 720];
  await p.evaluate(([id, g]) => { sessionStorage.clear(); sessionStorage.setItem('netice_reklam_onizle', JSON.stringify({ id: 'onizleme', durum: 'aktif', tur: 'gorsel', gorsel: g, ad: '', alanlar: [id], diller: [], ulkeler: [], cihaz: 'hepsi', gunler: [] })); }, [a.id, svg(w, h)]);
  await p.goto(`${adres}/${a.sayfa === '*' ? 'index' : a.sayfa}.html?reklam-onizle=1`);
  await p.addStyleTag({ content: '.cerez{display:none!important}' });
  await p.waitForTimeout(a.bicim === 'kose' ? 3500 : 500);
  const e = p.locator('.nr-reklam').first();
  if (!(await e.count()) || !(await e.isVisible())) { console.log('yok:', a.id); continue; }
  if (a.sayfa !== '*') await e.evaluate((x) => x.scrollIntoView({ block: 'center', behavior: 'instant' }));
  await p.waitForTimeout(700);
  const b = await e.boundingBox();
  await p.screenshot({ path: `${CIKTI}/${on}_${a.id}.png` });
  yer[a.id] = [b.x / W, b.y / H, b.width / W, b.height / H];
}
fs.writeFileSync(`${CIKTI}/${on}.json`, JSON.stringify(yer));
console.log(on, Object.keys(yer).length);
await br.close();
sunucu.close();
