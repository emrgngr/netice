// Netice Berrak simgesi (Pırıltı). node ciz.js -> kaynak_*.png, sonra make_icons.py
const { chromium } = require('playwright');
const D=`<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#0A1E5C"/><stop offset="1" stop-color="#020A2E"/></linearGradient>
<radialGradient id="gl" cx=".45" cy=".4" r=".55"><stop offset="0" stop-color="#0E8F72" stop-opacity=".55"/><stop offset="1" stop-color="#0E8F72" stop-opacity="0"/></radialGradient>
<radialGradient id="p" cx=".35" cy=".28" r=".85"><stop offset="0" stop-color="#fff"/><stop offset=".55" stop-color="#EEE9DD"/><stop offset="1" stop-color="#B9B1A0"/></radialGradient>
<radialGradient id="e" cx=".35" cy=".25" r=".9"><stop offset="0" stop-color="#4FF0AE"/><stop offset=".5" stop-color="#12B878"/><stop offset="1" stop-color="#067049"/></radialGradient>
<radialGradient id="halo"><stop offset="0" stop-color="#3BF0AE" stop-opacity=".75"/><stop offset="1" stop-color="#19C58A" stop-opacity="0"/></radialGradient>
<linearGradient id="sw" x1="0" y1="1" x2="1" y2="0"><stop offset="0" stop-color="#19C58A" stop-opacity="0"/><stop offset=".6" stop-color="#19C58A"/><stop offset="1" stop-color="#8CFFD2"/></linearGradient>
<linearGradient id="dr" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#6FF3C2"/><stop offset=".5" stop-color="#14B67A"/><stop offset="1" stop-color="#056346"/></linearGradient>
<filter id="s" x="-50%" y="-50%" width="200%" height="200%"><feDropShadow dx="0" dy="3" stdDeviation="2.4" flood-color="#000824" flood-opacity=".55"/></filter></defs>`;
const G=[[1,0,0,2],[1,1,0,1],[1,0,1,1],[1,0,0,1]];const P=i=>46+i*36;
const pearl=(x,y,r=13,o=1)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="url(#p)" opacity="${o}" filter="url(#s)"/>`;
const ring=(x,y,r=11.5,o=1)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="none" stroke="#9DB9E6" stroke-width="2.6" opacity="${o}"/>`;
const ok=(x,y,r=14.5)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="url(#e)" filter="url(#s)"/><path d="M${x-r*.42} ${y+r*.02}L${x-r*.1} ${y+r*.36}L${x+r*.46} ${y-r*.34}" fill="none" stroke="#fff" stroke-width="${r*.24}" stroke-linecap="round" stroke-linejoin="round"/>`;
const cell=(x,y)=>{const v=G[y][x];return v==1?pearl(P(x),P(y)):v==2?ok(P(x),P(y)):ring(P(x),P(y));};
const all=f=>{let s='';for(let y=0;y<4;y++)for(let x=0;x<4;x++)s+=f(x,y);return s;};
const star=(x,y,R,f='#fff')=>`<path d="M${x} ${y-R}Q${x+R*.13} ${y-R*.13} ${x+R} ${y}Q${x+R*.13} ${y+R*.13} ${x} ${y+R}Q${x-R*.13} ${y+R*.13} ${x-R} ${y}Q${x-R*.13} ${y-R*.13} ${x} ${y-R}Z" fill="${f}"/>`;
const mark=all((x,y)=>G[y][x]==2?'':cell(x,y))+`<circle cx="154" cy="46" r="44" fill="url(#halo)"/>`+star(154,46,33,'#5CF5BC')+star(154,46,18,'#fff')+star(181,77,9,'#5CF5BC');
const icon=(rx,k)=>`<svg width="1024" height="1024" viewBox="0 0 200 200">${D}<rect width="200" height="200" rx="${rx}" fill="url(#bg)"/><rect width="200" height="200" rx="${rx}" fill="url(#gl)"/><g transform="translate(100 100) scale(${k}) translate(-103 -98)">${mark}</g></svg>`;
(async()=>{const b=await chromium.launch();const p=await b.newPage({viewport:{width:1024,height:1024}});
for(const[n,rx,k]of[['simge',45,.92],['kare',0,.9],['uyarlanabilir',0,.6]]){await p.setContent(`<body style="margin:0;background:transparent">${icon(rx,k)}`);await p.screenshot({path:`${__dirname}/kaynak_${n}.png`,omitBackground:true});}
await b.close();})();
