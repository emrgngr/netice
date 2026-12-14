// Canlı yarışma oyuncu sayfası uçtan uca: 3 tarayıcı (tr, en, ar) katılır,
// her aşamada ekran görüntüsü alır. Önce tool/yarisma_sunucu_test.dart çalışmalı.
// node tool/yarisma/oyuncu.js <çıktı klasörü>
const { chromium } = require('playwright');
const fs = require('fs');
const out = process.argv[2] || '/tmp/yarisma';
fs.mkdirSync(out, { recursive: true });
(async () => {
  let cfg;
  for (let k = 0; k < 120 && !cfg; k++) {
    try { cfg = JSON.parse(fs.readFileSync('/tmp/yarisma.json', 'utf8')); } catch (_) { await new Promise(r => setTimeout(r, 500)); }
  }
  const url = `http://127.0.0.1:${cfg.port}/?p=${cfg.pin}`;
  const browser = await chromium.launch();
  const players = [
    { lang: 'tr-TR', nick: 'Elif', pick: 'right', delay: 1200 },
    { lang: 'en-US', nick: 'Mark', pick: 'wrong', delay: 2500 },
    { lang: 'ar-SA', nick: 'سارة', pick: 'right', delay: 4000 },
  ];
  const pages = [];
  for (const p of players) {
    const ctx = await browser.newContext({ locale: p.lang, viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
    const page = await ctx.newPage();
    page.on('pageerror', e => console.log('HATA', p.nick, e.message));
    await page.goto(url);
    if (p.nick === 'Elif') await page.screenshot({ path: `${out}/1_katil_tr.png` });
    await page.fill('#nick', p.nick);
    await page.click('.av >> nth=5');
    await page.click('#go');
    await page.waitForSelector('.big');
    pages.push({ ...p, page });
  }
  await pages[0].page.waitForTimeout(800);
  await pages[0].page.screenshot({ path: `${out}/2_lobi_tr.png` });
  let shot = 0;
  for (let q = 0; q < 3; q++) {
    await Promise.all(pages.map(async (p, i) => {
      await p.page.waitForSelector('button.opt', { timeout: 30000 });
      if (q === 0 && i === 0) await p.page.screenshot({ path: `${out}/3_soru_tr.png` });
      if (q === 0 && i === 2) await p.page.screenshot({ path: `${out}/3_soru_ar.png` });
      await p.page.waitForTimeout(p.delay);
      // Doğru şıkkı bilmiyoruz: 'right' oyuncu ilk, 'wrong' oyuncu son şıkkı seçer.
      const n = await p.page.locator('button.opt').count();
      await p.page.click(`button.opt >> nth=${p.pick === 'right' ? 0 : n - 1}`);
      if (q === 0 && i === 0) await p.page.screenshot({ path: `${out}/4_bekle_tr.png` });
    }));
    await pages[0].page.waitForSelector('.res', { timeout: 30000 });
    await pages[0].page.waitForTimeout(300);
    if (q === 0) {
      await pages[0].page.screenshot({ path: `${out}/5_sonuc_tr.png` });
      await pages[1].page.screenshot({ path: `${out}/5_sonuc_en.png` });
      await pages[1].page.waitForSelector('h2', { timeout: 10000 });
      await pages[1].page.waitForTimeout(3200);
      await pages[1].page.screenshot({ path: `${out}/6_siralama_en.png`, fullPage: true });
    }
  }
  await pages[0].page.waitForSelector('.rv, .res.g .big', { timeout: 40000 });
  await pages[0].page.waitForTimeout(800);
  for (const p of pages) await p.page.screenshot({ path: `${out}/7_kursu_${p.lang.slice(0, 2)}.png`, fullPage: true });
  await browser.close();
  console.log('tamam');
})();
