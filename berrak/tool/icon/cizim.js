// Canva'da olmayan dört 3B görünümlü çizim: node tool/icon/cizim.js <çıktı klasörü>
const { chromium } = require('playwright');
const defs = `<defs>
<linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#1FA97F"/><stop offset=".45" stop-color="#0A7355"/><stop offset="1" stop-color="#04382A"/></linearGradient>
<linearGradient id="gd" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#0B5A44"/><stop offset="1" stop-color="#032A20"/></linearGradient>
<linearGradient id="au" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#FFEBB0"/><stop offset=".45" stop-color="#DDAF4C"/><stop offset="1" stop-color="#96681A"/></linearGradient>
<linearGradient id="iv" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFFFFF"/><stop offset="1" stop-color="#E9E1CC"/></linearGradient>
<linearGradient id="sky" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#8FD9C3"/><stop offset="1" stop-color="#F6EBCB"/></linearGradient>
<linearGradient id="gl" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".45"/><stop offset=".5" stop-color="#fff" stop-opacity="0"/></linearGradient>
<radialGradient id="pe" cx=".35" cy=".3" r=".8"><stop offset="0" stop-color="#fff"/><stop offset="1" stop-color="#CFC4A6"/></radialGradient>
<filter id="s" x="-30%" y="-30%" width="160%" height="170%"><feDropShadow dx="0" dy="16" stdDeviation="13" flood-color="#02241B" flood-opacity=".38"/></filter>
<filter id="t" x="-30%" y="-30%" width="160%" height="170%"><feDropShadow dx="0" dy="6" stdDeviation="5" flood-color="#02241B" flood-opacity=".4"/></filter></defs>`;
// kalınlığı olan levha: altta koyu altın kenar, üstte yüz, parlama
const slab = (x, y, w, h, r, fill) => `<g filter="url(#s)"><rect x="${x + 5}" y="${y + 13}" width="${w}" height="${h}" rx="${r}" fill="#7A5313"/>
<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${r}" fill="url(#au)"/></g>
<rect x="${x + 9}" y="${y + 9}" width="${w - 18}" height="${h - 18}" rx="${r - 8}" fill="url(#${fill})"/>`;
const star = (x, y, r, f = 'au') => `<path filter="url(#t)" fill="url(#${f})" d="M${x} ${y - r}Q${x + r * .16} ${y - r * .16} ${x + r} ${y}Q${x + r * .16} ${y + r * .16} ${x} ${y + r}Q${x - r * .16} ${y + r * .16} ${x - r} ${y}Q${x - r * .16} ${y - r * .16} ${x} ${y - r}Z"/>`;
const photo = `<clipPath id="c"><rect x="126" y="156" width="268" height="186" rx="16"/></clipPath><g clip-path="url(#c)"><rect x="126" y="156" width="268" height="186" fill="url(#sky)"/>
<circle cx="330" cy="206" r="25" fill="url(#au)"/><path d="M110 350L200 226 262 306 304 262 410 350Z" fill="url(#g)"/><path d="M110 350Q220 284 410 330V360H110Z" fill="url(#gd)"/></g>`;
const art = {
  onbellek: `<g transform="rotate(-7 256 256)">${slab(66, 104, 372, 290, 40, 'g')}
<path d="M75 153a40 40 0 0 1 32-40h290a40 40 0 0 1 32 40v18H75Z" fill="url(#gd)"/>
${[112, 142, 172].map(x => `<circle cx="${x}" cy="142" r="10" fill="url(#${x == 112 ? 'au' : 'pe'})"/>`).join('')}
<rect x="204" y="130" width="198" height="24" rx="12" fill="url(#iv)"/>
<path d="M75 171H429V240Q250 250 75 372Z" fill="url(#gl)"/>
${[[118, 334, 15], [156, 300, 11], [170, 350, 18], [214, 322, 13], [228, 362, 10], [126, 288, 8]].map(([x, y, r]) => `<circle filter="url(#t)" cx="${x}" cy="${y}" r="${r}" fill="url(#pe)"/>`).join('')}</g>
${star(322, 276, 104)}${star(416, 402, 44)}${star(424, 104, 34)}`,
  foto: `<g transform="rotate(11 256 256) translate(34 -26)">${slab(104, 128, 312, 282, 34, 'iv')}<rect x="126" y="156" width="268" height="186" rx="16" fill="url(#gd)"/></g>
<g transform="rotate(-6 256 256) translate(-18 16)">${slab(104, 128, 312, 282, 34, 'iv')}${photo}<path d="M126 172a16 16 0 0 1 16-16H290L126 330Z" fill="url(#gl)"/>
<rect x="126" y="360" width="120" height="16" rx="8" fill="url(#au)"/></g>
<g filter="url(#t)"><circle cx="404" cy="398" r="52" fill="url(#au)"/><circle cx="404" cy="398" r="42" fill="url(#g)"/><path d="M382 399l16 16 29-32" fill="none" stroke="#fff" stroke-width="11" stroke-linecap="round" stroke-linejoin="round"/></g>`,
  ekran: `<g transform="rotate(-8 256 256)">${slab(148, 46, 216, 416, 46, 'gd')}<rect x="170" y="70" width="172" height="368" rx="28" fill="url(#g)"/>
<path d="M170 98a28 28 0 0 1 28-28H342L170 330Z" fill="url(#gl)"/><rect x="224" y="82" width="64" height="15" rx="8" fill="#032A20"/>
<rect x="196" y="126" width="120" height="82" rx="16" fill="url(#iv)"/><rect x="196" y="226" width="52" height="52" rx="14" fill="url(#au)"/><rect x="264" y="226" width="52" height="52" rx="14" fill="url(#iv)"/>
<rect x="196" y="298" width="120" height="16" rx="8" fill="url(#iv)"/><rect x="196" y="326" width="80" height="16" rx="8" fill="url(#iv)"/></g>
<g fill="none" stroke="url(#au)" stroke-width="20" stroke-linecap="round" stroke-linejoin="round" filter="url(#t)"><path d="M86 178v-62h62"/><path d="M426 178v-62h-62"/><path d="M86 344v62h62"/><path d="M426 344v62h-62"/></g>`,
  film: `<g transform="rotate(-6 256 256)">${slab(64, 112, 384, 280, 48, 'g')}<path d="M73 160a40 40 0 0 1 40-39H400L73 340Z" fill="url(#gl)"/>
${[0, 1, 2, 3, 4, 5].map(i => `<rect x="${98 + i * 55}" y="138" width="34" height="22" rx="7" fill="url(#iv)"/><rect x="${98 + i * 55}" y="344" width="34" height="22" rx="7" fill="url(#iv)"/>`).join('')}
<g filter="url(#t)"><circle cx="256" cy="252" r="70" fill="url(#au)"/><circle cx="256" cy="252" r="58" fill="url(#gd)"/><path d="M238 220v64q0 9 8 4l50-31q7-5 0-10l-50-31q-8-5-8 4Z" fill="url(#iv)"/></g></g>${star(428, 118, 36)}`,
};
(async () => {
  const b = await chromium.launch(), p = await b.newPage({ viewport: { width: 512, height: 512 } });
  for (const [n, s] of Object.entries(art)) {
    await p.setContent(`<body style="margin:0"><svg width="512" height="512" viewBox="0 0 512 512">${defs}${s}</svg>`);
    await p.screenshot({ path: `${process.argv[2]}/${n}.png`, omitBackground: true });
  }
  await b.close();
})();
