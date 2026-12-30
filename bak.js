'use strict';
// bak.js <program> <çıktı klasörü>: açık programa uzaktan bakar; örnek kurumu kurar, sayfaları görüntüye alır, birkaç şeyi dener.
const fs = require('node:fs'), [, , key, out] = process.argv, sleep = ms => new Promise(r => setTimeout(r, ms));
const HEAD = { kitabe: 'x-kitabe', kunye: 'x-kunye', mihman: 'x-ziyaretci', nizam: 'x-nobet', ekip: 'x-personel' }[key];
const KIND = { kunye: 'school', mihman: 'office' }[key];
(async () => {
  let page; for (let i = 0; i < 20 && !page; i++) { page = await fetch('http://127.0.0.1:9333/json').then(r => r.json()).then(l => l.find(p => p.type === 'page')).catch(() => null); if (!page) await sleep(1000); }
  if (!page) throw new Error('sayfa yok'); const ws = new WebSocket(page.webSocketDebuggerUrl); await new Promise((ok, no) => { ws.onopen = ok; ws.onerror = no; });
  let n = 0; const wait = new Map(); ws.onmessage = e => { const m = JSON.parse(e.data); if (m.id) { wait.get(m.id)?.(m); wait.delete(m.id); } else if (m.method === 'Runtime.exceptionThrown') console.log('SAYFA HATASI', m.params.exceptionDetails.text, m.params.exceptionDetails.exception?.description?.slice(0, 300)); };
  const cdp = (method, params = {}) => new Promise(ok => { wait.set(++n, ok); ws.send(JSON.stringify({ id: n, method, params })); }), js = async x => { const r = await cdp('Runtime.evaluate', { expression: x, awaitPromise: true, returnByValue: true }); return r.result?.exceptionDetails ? 'HATA ' + r.result.exceptionDetails.exception?.description : r.result?.result?.value; };
  const pic = async name => { const r = await cdp('Page.captureScreenshot', { format: 'jpeg', quality: 55 }); fs.writeFileSync(`${out}/${name}.jpg`, Buffer.from(r.result.data, 'base64')); };
  await cdp('Runtime.enable'); await sleep(9000); await pic('1-acilis');
  const post = (p, b) => js(`fetch('/api/${p}', { method: 'POST', headers: { 'content-type': 'application/json', '${HEAD}': '1' }, body: ${JSON.stringify(JSON.stringify(b))} }).then(async r => r.status + ' ' + (await r.text()).slice(0, 200))`);
  console.log('kurulum', (await post('setup', { institution: 'Örnek Kurum', username: 'deneme', full_name: 'Deneme Kişi', password: 'uzun-sifre-1', lang: 'tr', country: 'TR', ...(KIND && { kind: KIND }) }))?.replace(/"[^"]*(code|recovery|secret)[^"]*":"[^"]*"/g, ''));
  await cdp('Page.reload'); await sleep(7000); await pic('2-ana'); await js(`location.hash = '#/settings/licence'`); await sleep(6000); await pic('3-lisans');
  console.log('lisans', await js(`document.body.innerText.slice(0, 1500)`));
  await js(`location.hash = '#/settings/${key === 'kitabe' ? 'backups' : key === 'mihman' || key === 'nizam' ? 'data' : 'backups'}'`); await sleep(3000); await pic('4-yedek');
  console.log('ikinci klasör', await js(`(() => { const i = document.querySelector('input[name=backup_mirror]'); return i ? [i.readOnly, i.placeholder].join() : 'yok'; })()`));
  console.log('pdf', await js(`typeof window.desktop`)); console.log('hesap satırı', await js(`fetch('/api/start').then(r => r.text()).then(t => t.length)`)); ws.close();
})().catch(e => { console.log('bak.js:', e.message || e); }).finally(() => process.exit());
