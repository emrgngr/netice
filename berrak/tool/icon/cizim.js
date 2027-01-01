// Canva'da olmayan 3B görünümlü çizim: node tool/icon/cizim.js <çıktı klasörü>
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
  kaydir: `<g opacity=".55" transform="rotate(-9 256 256) translate(-46 10) scale(.94)">${slab(120, 118, 232, 290, 34, 'gd')}</g>
<g transform="rotate(8 256 256) translate(20 -14)">${slab(120, 108, 240, 300, 36, 'iv')}<g transform="translate(17 -8) scale(.86)">${photo}</g><rect x="140" y="312" width="130" height="16" rx="8" fill="url(#g)"/><rect x="140" y="340" width="84" height="16" rx="8" fill="url(#au)"/></g>
<g filter="url(#t)"><path d="M150 420Q262 478 384 424" fill="none" stroke="url(#au)" stroke-width="26" stroke-linecap="round"/><path d="M356 382l62 26-40 54Z" fill="url(#au)" stroke="#DDAF4C" stroke-width="10" stroke-linejoin="round"/></g>`,
  ayni: `<g transform="translate(52 -34) scale(.9)">${slab(104, 128, 312, 282, 34, 'iv')}${photo}</g>
<g transform="translate(-22 62) scale(.9)">${slab(104, 128, 312, 282, 34, 'iv')}${photo}<path d="M126 172a16 16 0 0 1 16-16H290L126 330Z" fill="url(#gl)"/></g>
<g filter="url(#t)"><circle cx="410" cy="404" r="54" fill="url(#au)"/><circle cx="410" cy="404" r="43" fill="url(#g)"/><path d="M388 393h44M388 416h44" stroke="#fff" stroke-width="12" stroke-linecap="round"/></g>`,
  bulanik: `<filter id="b"><feGaussianBlur stdDeviation="11"/></filter><g transform="rotate(-6 256 256) translate(-26 -22)">${slab(104, 128, 312, 282, 34, 'iv')}<clipPath id="c2"><rect x="126" y="156" width="268" height="186" rx="16"/></clipPath><g clip-path="url(#c2)"><g filter="url(#b)">${photo}</g></g><rect x="126" y="360" width="120" height="16" rx="8" fill="url(#au)"/></g>
<g filter="url(#s)"><path d="M392 392l58 62" stroke="url(#gd)" stroke-width="36" stroke-linecap="round"/><circle cx="336" cy="330" r="88" fill="none" stroke="url(#au)" stroke-width="22"/><circle cx="336" cy="330" r="77" fill="#E3F6EE" fill-opacity=".72"/><path d="M286 300a58 58 0 0 1 48-30" fill="none" stroke="#fff" stroke-width="13" stroke-linecap="round"/></g>`,
  sohbet: `<g filter="url(#s)"><path transform="translate(6 14)" d="M110 78H402a56 56 0 0 1 56 56V314a56 56 0 0 1-56 56H236L142 446V370H110a56 56 0 0 1-56-56V134a56 56 0 0 1 56-56Z" fill="#7A5313"/><path d="M110 78H402a56 56 0 0 1 56 56V314a56 56 0 0 1-56 56H236L142 446V370H110a56 56 0 0 1-56-56V134a56 56 0 0 1 56-56Z" fill="url(#au)"/></g>
<path d="M112 89H400a47 47 0 0 1 47 47V312a47 47 0 0 1-47 47H232L153 422V359H112a47 47 0 0 1-47-47V136a47 47 0 0 1 47-47Z" fill="url(#g)"/><path d="M65 136a47 47 0 0 1 47-47H400L65 312Z" fill="url(#gl)"/>
<g transform="translate(34 6) scale(.86)">${photo}</g>${star(436, 96, 40)}`,
  uygulama: `${[[78, 92, 'g'], [78, 270, 'iv'], [256, 270, 'g']].map(([x, y, f]) => slab(x, y, 156, 156, 40, f)).join('')}
<g fill="none" stroke="url(#iv)" stroke-width="17" stroke-linecap="round" stroke-linejoin="round"><path d="M126 190v-32M156 190v-52M186 190v-20" /><path d="M304 350l24 24 42-48"/></g><circle cx="156" cy="348" r="32" fill="url(#g)"/>
<g transform="rotate(14 350 130) translate(22 -30)">${slab(270, 78, 150, 150, 40, 'au')}<path d="M323 131l44 44M367 131l-44 44" stroke="#5B3C08" stroke-width="17" stroke-linecap="round"/></g>`,
  durum: `<g transform="rotate(-7 256 256) translate(-24 0)">${slab(148, 46, 216, 416, 46, 'gd')}<rect x="170" y="70" width="172" height="368" rx="28" fill="url(#g)"/><path d="M170 98a28 28 0 0 1 28-28H342L170 330Z" fill="url(#gl)"/>
<rect x="224" y="82" width="64" height="15" rx="8" fill="#032A20"/><path filter="url(#t)" d="M182 262h34l20-52 34 104 22-52h38" fill="none" stroke="url(#au)" stroke-width="15" stroke-linecap="round" stroke-linejoin="round"/><rect x="198" y="350" width="116" height="16" rx="8" fill="url(#iv)"/><rect x="198" y="380" width="76" height="16" rx="8" fill="url(#iv)"/></g>
<g filter="url(#s)"><circle cx="386" cy="366" r="84" fill="url(#au)"/><circle cx="386" cy="366" r="69" fill="url(#iv)"/></g><path d="M340 384a48 48 0 0 1 92 0" fill="none" stroke="url(#g)" stroke-width="16" stroke-linecap="round"/><path d="M386 384l24-38" stroke="#96681A" stroke-width="12" stroke-linecap="round"/><circle cx="386" cy="386" r="12" fill="url(#au)"/>`,
  harita: `<g transform="rotate(-6 256 256)">${slab(62, 82, 388, 344, 46, 'gd')}${[[86, 106, 186, 176, 'g'], [86, 296, 186, 106, 'au'], [286, 106, 140, 104, 'iv'], [286, 224, 140, 84, 'g'], [286, 322, 64, 80, 'iv'], [364, 322, 62, 80, 'au']].map(([x, y, w, h, f]) => `<rect filter="url(#t)" x="${x}" y="${y}" width="${w}" height="${h}" rx="18" fill="url(#${f})"/>`).join('')}<path d="M71 128a38 38 0 0 1 38-37H400L71 330Z" fill="url(#gl)" opacity=".5"/></g>${star(436, 92, 38)}`,
  baslangic: `<g transform="rotate(38 256 256) translate(0 -14)"><path filter="url(#t)" d="M218 392q38 96 38 96t38-96Z" fill="url(#au)"/><g filter="url(#s)"><path d="M186 268l-62 72v72l74-36ZM326 268l62 72v72l-74-36Z" fill="url(#au)"/><path d="M256 34Q358 128 330 384H182Q154 128 256 34Z" fill="url(#iv)"/><path d="M256 34Q311 85 327 164H185Q201 85 256 34Z" fill="url(#g)"/><path d="M188 330H324l-10 62H198Z" fill="url(#gd)"/></g><circle filter="url(#t)" cx="256" cy="232" r="43" fill="url(#au)"/><circle cx="256" cy="232" r="31" fill="url(#g)"/><path d="M236 220a22 22 0 0 1 18-12" stroke="#fff" stroke-width="8" stroke-linecap="round" fill="none"/></g>${star(104, 112, 38)}${star(424, 398, 30)}`,
  cerez: `<g transform="rotate(-8 256 256)"><g filter="url(#s)"><path transform="translate(6 14)" d="M256 62a194 194 0 1 0 194 194 70 70 0 0 1-82-82 70 70 0 0 1-112-112Z" fill="#7A5313"/><path d="M256 62a194 194 0 1 0 194 194 70 70 0 0 1-82-82 70 70 0 0 1-112-112Z" fill="url(#au)"/></g><path d="M244 92a170 170 0 1 0 176 184 88 88 0 0 1-82-84 88 88 0 0 1-94-100Z" fill="url(#iv)" opacity=".42"/>
${[[180, 190, 30], [150, 300, 24], [252, 272, 34], [226, 388, 25], [340, 330, 29], [318, 418, 16]].map(([x, y, r]) => `<g filter="url(#t)"><circle cx="${x}" cy="${y}" r="${r}" fill="url(#g)"/><circle cx="${x - r * .3}" cy="${y - r * .35}" r="${r * .28}" fill="#fff" opacity=".5"/></g>`).join('')}</g>
<circle filter="url(#t)" cx="404" cy="92" r="19" fill="url(#au)"/><circle filter="url(#t)" cx="452" cy="146" r="12" fill="url(#g)"/>${star(352, 62, 30)}`,
  cop: `<g transform="rotate(-10 256 200) translate(-10 -6)">${slab(150, 40, 190, 230, 26, 'iv')}<rect x="182" y="82" width="112" height="15" rx="7" fill="url(#g)"/><rect x="182" y="112" width="126" height="13" rx="6" fill="#CFC4A6"/><rect x="182" y="138" width="90" height="13" rx="6" fill="#CFC4A6"/></g>
<g transform="rotate(13 300 200) translate(50 10)">${slab(190, 70, 150, 200, 24, 'au')}<path d="M265 110v62m-26-24l26 27 26-27" fill="none" stroke="#5B3C08" stroke-width="15" stroke-linecap="round" stroke-linejoin="round"/></g>
<g filter="url(#s)"><path transform="translate(5 12)" d="M104 218H408L378 440a34 34 0 0 1-34 30H168a34 34 0 0 1-34-30Z" fill="#7A5313"/><path d="M104 218H408L378 440a34 34 0 0 1-34 30H168a34 34 0 0 1-34-30Z" fill="url(#au)"/></g><path d="M118 230H394L367 436a24 24 0 0 1-24 21H169a24 24 0 0 1-24-21Z" fill="url(#g)"/><path d="M118 230H394L140 400Z" fill="url(#gl)"/>
<g stroke="url(#iv)" stroke-width="17" stroke-linecap="round"><path d="M200 282l10 120M256 282v120M312 282l-10 120"/></g><rect filter="url(#t)" x="86" y="200" width="340" height="38" rx="19" fill="url(#au)"/>`,
  oneri: `<g filter="url(#s)"><path transform="translate(5 12)" d="M256 44a146 146 0 0 1 84 265q-18 14-20 37H192q-2-23-20-37A146 146 0 0 1 256 44Z" fill="#7A5313"/><path d="M256 44a146 146 0 0 1 84 265q-18 14-20 37H192q-2-23-20-37A146 146 0 0 1 256 44Z" fill="url(#au)"/></g><path d="M256 58a132 132 0 0 1 76 240q-22 15-24 36H204q-2-21-24-36A132 132 0 0 1 256 58Z" fill="url(#g)"/><path d="M150 236A120 120 0 0 1 300 80L170 290Z" fill="url(#gl)"/>
<rect filter="url(#t)" x="186" y="352" width="140" height="32" rx="16" fill="url(#iv)"/><rect filter="url(#t)" x="196" y="392" width="120" height="30" rx="15" fill="url(#au)"/><path d="M222 430h68q-6 34-34 34t-34-34Z" fill="url(#gd)"/>${star(256, 190, 74)}${star(434, 110, 34)}${star(78, 130, 26)}${star(424, 320, 24, 'pe')}`,
  kucult: `<g transform="rotate(-5 256 256)">${slab(56, 96, 330, 250, 42, 'gd')}<path d="M65 140a34 34 0 0 1 34-35H350L65 300Z" fill="url(#gl)"/>${[0, 1, 2, 3, 4].map(i => `<rect x="${88 + i * 56}" y="118" width="34" height="20" rx="7" fill="url(#iv)"/><rect x="${88 + i * 56}" y="304" width="34" height="20" rx="7" fill="url(#iv)"/>`).join('')}
<path d="M196 262L124 190M196 262v-52M196 262h-52" fill="none" stroke="url(#au)" stroke-width="18" stroke-linecap="round" stroke-linejoin="round" filter="url(#t)"/></g>
<g transform="rotate(5 370 350)">${slab(238, 268, 220, 168, 34, 'g')}<path d="M247 300a26 26 0 0 1 26-23H420L247 400Z" fill="url(#gl)"/><g filter="url(#t)"><circle cx="348" cy="352" r="44" fill="url(#au)"/><path d="M336 330v44q0 7 6 3l34-22q5-3 0-7l-34-21q-6-4-6 3Z" fill="url(#iv)"/></g></g>${star(430, 130, 42)}`,
};
(async () => {
  const b = await chromium.launch(), p = await b.newPage({ viewport: { width: 512, height: 512 } });
  for (const [n, s] of Object.entries(art)) {
    await p.setContent(`<body style="margin:0"><svg width="512" height="512" viewBox="0 0 512 512">${defs}${s}</svg>`);
    await p.screenshot({ path: `${process.argv[2]}/${n}.png`, omitBackground: true });
  }
  await b.close();
})();
