// Yabancı dillerdeki tanıtım görselleri: node tool/yabanci_reklam/uret.js <çıktı klasörü> [dil,dil]
// Her dil × tanıtım için kart (1280×720) ve şerit (1200×240) PNG üretir; yayinla.py WebP'ye çevirir.
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
const R = path.resolve(__dirname, '../..');
const out = process.argv[2];
const T = JSON.parse(fs.readFileSync(path.join(__dirname, 'metinler.json'), 'utf8'));
const diller = process.argv[3] ? process.argv[3].split(',') : Object.keys(T);
const u = p => 'file://' + path.join(R, p);
const NOTO = { ar: 'NotoSansArabic', zh: 'NotoSansSC', ja: 'NotoSansJP', ko: 'NotoSansKR', hi: 'NotoSansDevanagari' };
// Yazısız çizim ve marka (simge + ad)
const N = ['assets/icon/netice_icon_rounded_1024.png', 'Netice'];
const S = ['sinav/assets/brand/sinav_simge_yuvarlak_1024.png', 'Netice Sınav'];
const TANITIM = {
  netice: ['scan', N], yz: ['guide', N], pro: ['trophy', N], sinav: ['sinavlar', S],
  duello: ['yarisma', S], davet: ['school', N], davet_sinav: ['students', S],
};
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');

function html(dil, id, serit) {
  const t = T[dil][id], [cizim, [simge, ad]] = TANITIM[id];
  const [W, H] = serit ? [1200, 240] : [1280, 720];
  const f = NOTO[dil] || 'NotoSans';
  // Kalın dosyası olmayan yazı tiplerini tarayıcı kendisi kalınlaştırır.
  const kalin = fs.existsSync(path.join(R, `assets/pdf_fonts/${f}-Bold.ttf`));
  return `<!doctype html><html lang="${dil}" dir="${dil === 'ar' ? 'rtl' : 'ltr'}"><meta charset="utf-8"><style>
@font-face{font-family:J;src:url(${u('assets/fonts/PlusJakartaSans_800ExtraBold.ttf')});font-weight:800}
@font-face{font-family:J;src:url(${u('assets/fonts/PlusJakartaSans_600SemiBold.ttf')});font-weight:600}
@font-face{font-family:N;src:url(${u(`assets/pdf_fonts/${f}-Regular.ttf`)});font-weight:${kalin ? 600 : 400}}
${kalin ? `@font-face{font-family:N;src:url(${u(`assets/pdf_fonts/${f}-Bold.ttf`)});font-weight:800}` : ''}
*{margin:0;box-sizing:border-box}
body{width:${W}px;height:${H}px;overflow:hidden;position:relative;color:#fff;font-family:J,N,'Noto Sans CJK SC',sans-serif;
 background:radial-gradient(circle at ${dil === 'ar' ? '22%' : '78%'} 45%,#0b8f68 0,#056046 38%,#033d2f 100%);${dil === 'ko' ? 'word-break:keep-all;' : dil === 'ja' ? 'word-break:auto-phrase;' : ''}}
h1,p{text-wrap:balance}b,h1,.d{font-weight:800} p{font-weight:600}
.cerceve{position:absolute;inset:${serit ? 7 : 16}px;border:2px solid rgba(212,166,60,.55);border-radius:${serit ? 18 : 34}px}
.art{position:absolute;filter:drop-shadow(0 18px 26px rgba(0,0,0,.4))}
.marka{display:flex;align-items:center;gap:14px}
.d{display:inline-block;white-space:nowrap;background:#022c22;border:2.5px solid #d4a63c;border-radius:99px}
.kart .art{width:530px;height:530px;top:95px;inset-inline-end:54px}
.kart .m{position:absolute;inset-inline-start:72px;top:84px;bottom:64px;width:606px;display:flex;flex-direction:column;justify-content:center;align-items:flex-start}
.kart .marka{font-size:38px;margin-bottom:26px}.kart .marka img{width:68px}
.kart h1{line-height:1.14;letter-spacing:-.5px}.kart p{line-height:1.32;margin-top:20px}
.kart .d{font-size:36px;padding:16px 38px;margin-top:34px}
.serit .art{width:206px;height:206px;top:17px;inset-inline-end:58px}
.serit .m{position:absolute;inset-inline-start:46px;top:66px;bottom:44px;width:var(--g);display:flex;flex-direction:column;justify-content:center}
.serit .marka{display:none}
.serit h1{line-height:1.15;white-space:nowrap}.serit p{line-height:1.2;margin-top:7px}
.serit .d{position:absolute;inset-inline-end:286px;bottom:46px;font-size:28px;padding:10px 24px}
${dil === 'ar' || dil === 'hi' ? 'h1{letter-spacing:0!important}' : ''}
</style><body class="${serit ? 'serit' : 'kart'}"><div class="cerceve"></div>
<img class="art" src="${u(`web-sitesi/img/canva/${cizim}.webp`)}">
<div class="m"><div class="marka"><img src="${u(simge)}"><b>${ad}</b></div><h1>${esc(t.b)}</h1><p>${esc(t.a)}</p>${serit ? '' : `<span class="d">${esc(t.d)}</span>`}</div>
${serit ? `<span class="d">${esc(t.d)}</span>` : ''}</body></html>`;
}

(async () => {
  fs.mkdirSync(out, { recursive: true });
  const b = await chromium.launch();
  const p = await b.newPage();
  const tmp = path.join(out, '_sayfa.html');
  for (const dil of diller) for (const id of Object.keys(TANITIM)) for (const serit of [false, true]) {
    await p.setViewportSize(serit ? { width: 1200, height: 240 } : { width: 1280, height: 720 });
    fs.writeFileSync(tmp, html(dil, id, serit));
    await p.goto('file://' + path.resolve(tmp));
    const sorun = await p.evaluate(async serit => {
      await document.fonts.ready;
      const q = s => document.querySelector(s), h = q('h1'), a = q('p'), m = q('.m');
      const satir = e => Math.round(e.offsetHeight / parseFloat(getComputedStyle(e).lineHeight));
      const w = serit ? 1200 - 46 - 286 - q('.d').offsetWidth - 26 : m.clientWidth;
      if (serit) document.body.style.setProperty('--g', w + 'px');
      // Yazı alana sığana kadar küçülür; alt yazı telefonda okunur boyda kalır.
      const [enb, enk, altb, altk, hs] = serit ? [50, 30, 31, 25, 1] : [78, 48, 40, 34, 3];
      for (let k = enb; k >= enk; k--) for (let j = altb; j >= altk; j--) {
        h.style.fontSize = k + 'px'; a.style.fontSize = j + 'px';
        if (h.scrollWidth <= w && a.scrollWidth <= w && satir(h) <= hs && satir(a) <= 2 && m.scrollHeight <= m.clientHeight &&
          h.offsetHeight + a.offsetHeight + 7 <= m.clientHeight) return 0;
      }
      return 1;
    }, serit);
    if (sorun) console.log('TASMA', dil, id, serit ? 'serit' : 'kart');
    await p.screenshot({ path: path.join(out, `${id}_${serit ? 'serit' : 'kart'}_${dil}.png`) });
  }
  fs.unlinkSync(tmp);
  await b.close();
})();
