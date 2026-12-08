// Sosyal medya post görselleri: node gen.js posts.json outdir [id,id]
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
const A = p => 'file://' + path.resolve(__dirname, 'assets', p);
// node gen.js <netice|sinav> <dil> <çıktı> [id,id]
const APP = process.argv[2], L = process.argv[3], out = process.argv[4];
const only = (process.argv[5] || '').split(',').filter(Boolean);
const base = JSON.parse(fs.readFileSync(path.join(__dirname, 'posts.json'), 'utf8'))[APP];
const TX = JSON.parse(fs.readFileSync(path.join(__dirname, 'texts', L + '.json'), 'utf8'));
const UI = TX.ui;
const SH = k => path.resolve(__dirname, 'shots', L, APP, k + '.png');
const posts = base.map(b => { const t = TX[APP][b.id]; return { app: APP, id: b.id, eyebrow: t.e, title: t.t, bullets: t.b, grid: t.g, stat: b.stat ? [t.v, t.s] : null, shot: b.shot && SH(b.shot), fan: b.fan && b.fan.map(SH) }; });
const NOTO = { ar: ['NotoSansArabic-Regular', 'NotoSansArabic-Bold'], zh: ['NotoSansSC-Regular'], ja: ['NotoSansJP-Regular'], ko: ['NotoSansKR-Regular'], hi: ['NotoSansDevanagari-Regular'] }[L] || ['NotoSans-Regular', 'NotoSans-Bold'];
const F = f => 'file://' + path.resolve(__dirname, '../../assets/pdf_fonts', f + '.ttf');
const SIZES = { kare: [1080, 1080], dikey: [1080, 1350], hikaye: [1080, 1920] };

const css = () => `
@font-face{font-family:J;src:url(${A('PlusJakartaSans_400Regular.ttf')});font-weight:400}
@font-face{font-family:J;src:url(${A('PlusJakartaSans_500Medium.ttf')});font-weight:500}
@font-face{font-family:J;src:url(${A('PlusJakartaSans_600SemiBold.ttf')});font-weight:600}
@font-face{font-family:J;src:url(${A('PlusJakartaSans_700Bold.ttf')});font-weight:700}
@font-face{font-family:J;src:url(${A('PlusJakartaSans_800ExtraBold.ttf')});font-weight:800}
${NOTO.map(f => `@font-face{font-family:N;src:url(${F(f)});font-weight:${/Bold/.test(f) ? 700 : 400}}`).join('')}
*{margin:0;padding:0;box-sizing:border-box}
${L === 'ko' ? 'h1,li,.grid div,.stat span{word-break:keep-all}' : ''}
body{font-family:J,N;color:#fff;overflow:hidden}
.c{position:relative;overflow:hidden;background:#0A1430}
.bg{position:absolute;inset:0;background:
 radial-gradient(900px 700px at 105% -5%, rgba(16,185,129,.38), transparent 60%),
 radial-gradient(800px 800px at -15% 110%, rgba(59,91,219,.35), transparent 60%),
 linear-gradient(160deg,#0B1636 0%,#0A1430 55%,#071027 100%)}
.sinav .bg{background:
 radial-gradient(900px 700px at 105% -5%, rgba(16,185,129,.40), transparent 60%),
 radial-gradient(800px 800px at -15% 110%, rgba(236,72,153,.22), transparent 60%),
 linear-gradient(160deg,#0B1636 0%,#0A1430 55%,#071027 100%)}
.dots{position:absolute;inset:0;opacity:.07;background-image:radial-gradient(circle,#fff 0 7px,transparent 8px);background-size:54px 54px;
 -webkit-mask-image:linear-gradient(120deg,transparent 20%,#000 70%)}
.hdr{position:absolute;left:64px;right:64px;top:56px;display:flex;align-items:center;justify-content:space-between}
.logo{display:flex;align-items:center;gap:18px}
.logo img{width:78px;height:78px;border-radius:20px;box-shadow:0 6px 20px rgba(0,0,0,.35)}
.wm{display:flex;flex-direction:column;line-height:1}
.wm b{font-size:44px;font-weight:800;letter-spacing:-.5px}
.wm i{font-style:normal;font-size:19px;font-weight:800;letter-spacing:9px;color:#34D399;margin-top:6px}
.site{font-size:26px;font-weight:600;color:#E2E8F0;padding:12px 22px;border:2px solid rgba(255,255,255,.18);border-radius:40px;background:rgba(255,255,255,.05)}
.pill{display:inline-block;background:#059669;color:#fff;font-weight:700;font-size:26px;padding:10px 24px;border-radius:40px;letter-spacing:.3px}
.num{display:inline-block;margin-inline-start:12px;color:#94A3B8;font-weight:600;font-size:24px}
h1{font-weight:800;letter-spacing:-1.2px;line-height:1.06;margin-top:26px}
h1 em{font-style:normal;color:#34D399}
ul{list-style:none;margin-top:30px}
li{display:flex;gap:16px;align-items:flex-start;font-weight:500;color:#E5EAF3;line-height:1.28;margin-bottom:18px}
li:before{content:"";flex:none;width:36px;height:36px;margin-top:1px;border-radius:50%;background:#059669 url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'><path d='M6 12.5l4 4 8-9' fill='none' stroke='white' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'/></svg>") center/24px no-repeat}
.phone{position:absolute;border-radius:54px;background:#05091A;padding:12px;box-shadow:0 30px 80px rgba(0,0,0,.55),0 0 0 2px rgba(255,255,255,.14) inset, 0 0 0 1px rgba(255,255,255,.08)}
.phone .scr{width:100%;height:100%;border-radius:43px;overflow:hidden;background:#fff;position:relative}
.phone .scr img{width:100%;height:100%;object-fit:cover;object-position:top;display:block}
.phone .isl{position:absolute;top:22px;left:50%;transform:translateX(-50%);width:110px;height:30px;border-radius:20px;background:#05091A;z-index:2}
.ftr{position:absolute;left:64px;right:64px;display:flex;align-items:center;justify-content:space-between;gap:24px}
.ftr .l{display:flex;flex-direction:column;gap:12px}
.cta{font-size:22px;font-weight:700;color:#CBD5E1;letter-spacing:.5px}
.cta b{color:#34D399}
.bdg{display:flex;gap:14px;align-items:flex-end}
.b{position:relative;display:flex;flex-direction:column;align-items:center;gap:6px}
.b img{height:54px;display:block}
.b small{font-size:15px;font-weight:600;color:#94A3B8}
.b .soon{position:absolute;top:-14px;right:-8px;background:#F59E0B;color:#fff;font-weight:800;font-size:14px;padding:4px 10px;border-radius:20px;letter-spacing:.5px}
.qr{display:flex;align-items:center;gap:14px}
.qr img{flex:none;width:108px;height:108px;border-radius:14px;background:#fff;padding:6px}
.qr span{font-size:17px;font-weight:600;color:#CBD5E1;line-height:1.3;text-align:right}
.qr span b{display:block;color:#fff;font-size:22px}
.slogan{position:absolute;left:64px;right:64px;color:#34D399;font-weight:700;font-size:26px;letter-spacing:.2px}
.line{position:absolute;left:64px;right:64px;height:2px;background:rgba(255,255,255,.14)}
.stat{position:absolute;background:#fff;color:#0B1636;border-radius:28px;padding:20px 28px;box-shadow:0 20px 50px rgba(0,0,0,.4)}
.stat b{display:block;font-size:54px;font-weight:800;letter-spacing:-1.5px;line-height:1}
.stat span{display:block;font-size:22px;font-weight:700;color:#059669;margin-top:6px}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-top:30px}
.grid div{background:rgba(255,255,255,.06);border:1.5px solid rgba(255,255,255,.12);border-radius:20px;padding:var(--gp,16px) 18px;font-weight:600;font-size:var(--gf,22px);line-height:1.25;color:#E5EAF3;display:flex;gap:12px;align-items:center}
.grid div i{flex:none;font-style:normal;width:34px;height:34px;border-radius:50%;background:#059669;color:#fff;font-weight:800;font-size:17px;display:flex;align-items:center;justify-content:center}
`;

function logo(app) {
  return `<div class="logo"><img src="${A('netice_icon_rounded_1024.png')}"><div class="wm"><b>Netice</b>${app === 'sinav' ? '<i>SINAV</i>' : ''}</div></div>`;
}
function badges(app) {
  const s = app === 'sinav';
  const one = (img, cap, soon) => `<div class="b">${soon ? '<span class="soon">' + UI.soon + '</span>' : ''}<img src="${A(img)}"><small>${cap}</small></div>`;
  return `<div class="bdg">${one(`app_store_${L}.svg`, UI.apple, s)}${one(`google_play_${L}_c.png`, 'Android', true)}${one(`microsoft_${L}.svg`, 'Windows', s)}</div>`;
}
function footer(app, top) {
  const s = app === 'sinav';
  return `<div class="ftr" style="top:${top}px"><div class="l"><div class="cta">${s ? UI.cta_s + ' · <b>neticeoptik.com/sinav</b>' : UI.cta_n + ' · <b>www.neticeoptik.com</b>'}</div>${badges(app)}</div>
  <div class="qr"><span><b>${UI.qr}</b>${s ? 'neticeoptik.com/sinav' : 'neticeoptik.com'}</span><img src="${A(s ? 'qr_sinav.png' : 'qr_netice.png')}"></div></div>`;
}
const T = t => t.replace(/\*(.+?)\*/g, '<em>$1</em>');

function phone(shot, x, y, h, ratio) {
  const w = Math.round(h * ratio);
  return `<div class="phone" style="left:${x}px;top:${y}px;width:${w}px;height:${h}px"><div class="scr"><img src="file://${shot}"></div></div>`;
}

function html(p, fmt, idx, total) {
  const [W, H] = SIZES[fmt];
  const ratio = 0.462;
  const sl = p.app === 'sinav' ? UI.slogan_s : UI.slogan_n;
  const site = p.app === 'sinav' ? 'neticeoptik.com/sinav' : 'www.neticeoptik.com';
  const num = fmt === 'dikey' && total ? `<span class="num">${idx} / ${total}</span>` : '';
  let body = '';
  const bl = (fs, mw0) => { const mw = (!p.grid && fmt === "dikey") ? 510 : mw0; return p.grid
    ? `<div class="grid" style="max-width:${mw}px;${fmt==='dikey'?'--gp:26px;--gf:25px':fmt==='hikaye'?'--gp:30px;--gf:27px':''}">${p.grid.map((g, i) => `<div><i>${i + 1}</i>${g}</div>`).join('')}</div>`
    : `<ul style="font-size:${fs}px;max-width:${mw}px">${p.bullets.map(b => `<li>${b}</li>`).join('')}</ul>`; };
  const stat = (x, y) => p.stat ? `<div class="stat" style="left:${x}px;top:${y}px"><b>${p.stat[0]}</b><span>${p.stat[1]}</span></div>` : '';
  if (fmt === 'kare') {
    body = `<div id="tx" style="position:absolute;left:64px;top:180px;width:${p.grid ? 952 : 560}px"><span class="pill">${p.eyebrow}</span>${num}<h1 style="font-size:${p.titleSize?.kare || 56}px">${T(p.title)}</h1>${bl(25, p.grid ? 952 : 560)}</div>`
      + (p.grid ? '' : phone(p.shot, 660, 168, 700, ratio) + stat(64, 730))
      + `<div class="line" style="top:900px"></div>` + footer(p.app, 920);
  } else if (fmt === 'dikey') {
    body = `<div id="tx" style="position:absolute;left:64px;top:190px;width:${p.grid ? 952 : 510}px"><span class="pill">${p.eyebrow}</span>${num}<h1 style="font-size:${p.titleSize?.dikey || 64}px">${T(p.title)}</h1>${bl(27, p.grid ? 952 : 560)}</div>`
      + (p.grid ? `<div class="slogan" style="top:1060px;font-size:34px">${sl}</div>` : phone(p.shot, 596, 200, 900, ratio) + stat(64, 940))
      + `<div class="line" style="top:1150px"></div>` + footer(p.app, 1172);
  } else {
    const fan = (p.fan || []).map((f, i) => i === 1 ? '' : phone(f, [222, 0, 672][i], 1040, 400, ratio)).join('') + (p.fan && p.fan[1] ? phone(p.fan[1], 540 - Math.round(440 * ratio / 2), 1010, 440, ratio) : '');
    body = `<div id="tx" style="position:absolute;left:72px;right:72px;top:230px"><span class="pill">${p.eyebrow}</span><h1 style="font-size:${p.titleSize?.hikaye || 74}px">${T(p.title)}</h1>${p.grid ? bl(26, 936) : bl(30, 936)}</div>`
      + (p.grid ? fan : phone(p.shot, 540 - Math.round(760 * ratio / 2), 700, 760, ratio) + stat(72, 1250))
      + `<div class="line" style="top:1490px"></div>` + footer(p.app, 1510)
      + `<div class="slogan" style="top:1690px;text-align:center">${sl}</div>`;
  }
  const hdr = `<div class="hdr">${logo(p.app)}<div class="site">${site}</div></div>`;
  const slog = fmt === 'hikaye' ? '' : '';
  return `<!doctype html><html lang="${L}" dir="${L === 'ar' ? 'rtl' : 'ltr'}"><head><meta charset="utf-8"><style>${css()}</style></head><body>
  <div class="c ${p.app}" style="width:${W}px;height:${H}px"><div class="bg"></div><div class="dots"></div>${hdr}${body}${slog}</div></body></html>`;
}

(async () => {
  const b = await chromium.launch();
  const pg = await b.newPage();
  const list = posts.filter(p => !only.length || only.includes(p.id));
  for (const p of list) {
    const idx = posts.indexOf(p) + 1;
    for (const fmt of p.formats || Object.keys(SIZES)) {
      const [W, H] = SIZES[fmt];
      await pg.setViewportSize({ width: W, height: H });
      const tmp = path.join(__dirname, '_t.html'); fs.writeFileSync(tmp, html(p, fmt, idx, posts.length)); await pg.goto('file://' + tmp, { waitUntil: 'load' });
      await pg.evaluate(() => document.fonts.ready);
      const lim = { kare: p.grid ? 890 : p.stat ? 720 : 890, dikey: p.grid ? 1050 : p.stat ? 930 : 1140, hikaye: p.grid ? 1000 : 690 }[fmt];
      const bot = await pg.evaluate((lim) => {
        const tx = document.getElementById('tx'), h1 = tx.querySelector('h1'), list = tx.querySelector('ul,.grid');
        const fs = el => parseFloat(getComputedStyle(el).fontSize);
        for (let i = 0; i < 40 && tx.getBoundingClientRect().bottom > lim; i++) {
          if (fs(h1) > 38) h1.style.fontSize = (fs(h1) - 2) + 'px';
          if (list) { const f = list.classList.contains('grid') ? parseFloat(getComputedStyle(list).getPropertyValue('--gf')) || 22 : fs(list);
            if (f > 19) { if (list.classList.contains('grid')) { list.style.setProperty('--gf', (f - 1) + 'px'); const gp = parseFloat(getComputedStyle(list).getPropertyValue('--gp')) || 16; if (gp > 10) list.style.setProperty('--gp', (gp - 2) + 'px'); } else list.style.fontSize = (f - 1) + 'px'; } }
        }
        return tx.getBoundingClientRect().bottom;
      }, lim);
      if (bot > lim) console.log(`TASMA ${L} ${APP} ${fmt} ${p.id} ${Math.round(bot)}>${lim}`);
      fs.mkdirSync(path.join(out, fmt), { recursive: true });
      await pg.screenshot({ path: path.join(out, fmt, `${String(idx).padStart(2, '0')}_${p.id}.png`) });
    }
  }
  await b.close();
})();
