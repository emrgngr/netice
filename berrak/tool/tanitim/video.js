// Netice Berrak tanıtım ve kullanım videoları.
//   node tool/tanitim/video.js <tanitim|bilgisayar|telefon> <yatay|dikey> <ekranlar> <sesler> <acilis kareleri> <çıktı.mp4> [--kare=sn,sn]
// ekranlar: tool/tanitim/ekranlar_test.dart, sesler: berrak-ses.yml (berrak-sesleri sürümü),
// acilis: tool/acilis_video_test.dart EN/BOY/GECE. --kare: video yerine tek kareler (denetim).
//   --goruntu=<eski.mp4>: yalnız sesi yeniler. --tarz=neseli|umut|merak ya da --muzik=<dosya>: fon müziği.
const { chromium } = require('playwright'), fs = require('fs'), path = require('path'), os = require('os');
const { execFileSync, spawn, spawnSync } = require('child_process');
const [tur, yon, E, S, A, cikti] = process.argv.slice(2).map((x, i) => (i > 1 && !x.startsWith('--') ? path.resolve(x) : x));
const secenek = (ad) => (process.argv.find((x) => x.startsWith(`--${ad}=`)) || '').slice(ad.length + 3);
const kareler = secenek('kare'), kok = path.resolve(__dirname, '../..');
const dikey = yon === 'dikey', W = dikey ? 1080 : 1920, H = dikey ? 1920 : 1080, FPS = 30;
const N = JSON.parse(fs.readFileSync(path.join(E, 'nokta.json'))), metin = JSON.parse(fs.readFileSync(path.join(__dirname, 'senaryo.json')))[tur];
const sure = (f) => +execFileSync('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', f]);

// Sahneler: g = ekranlar [başlangıç (0–1), ad]; k = kamera [zaman, nokta, yakınlık]; f = imleç [zaman, nokta, bas]; r = rozet [zaman, yazı].
const pc = (baslik, g, k, f, r) => ({ tip: 'pc', baslik, g, k, f, r }), tel = (baslik, g, k, f, r) => ({ tip: 'tel', baslik, g, k, f, r });
const orta = [.5, .5], tam = dikey ? 1.25 : 1; // tam: ekranın boyu bütün görünür
const SAHNE = {
  t1: { tip: 'dolu' }, t2: { tip: 'soru' },
  t3: pc('Neyin yer kapladığını görün', [[0, 'pc_ana']], [[0, orta, 1], [.45, N.halka, 1.7], [1, N.halka, 1.8]], [[.45, orta], [.8, N.tara, 1]]),
  t4: pc('Önbelleği tek tuşla temizleyin', [[0, 'pc_onbellek'], [.42, 'pc_onbellek_onay'], [.7, 'pc_tertemiz']], [[0, orta, 1], [.3, N.kart_chrome, 1.35], [.45, orta, 1.3], [.66, orta, 1.3], [.8, [.6, .3], 1.2], [1, [.6, .3], 1.2]], [[0, orta], [.36, N.temizle, 1], [.62, N.onayla, 1]], [.76, '3,8 GB yer açıldı']),
  t5: pc('Aynı dosyaları bulun', [[0, 'pc_ayni'], [.55, 'pc_ayni_secili']], [[0, orta, 1], [.35, [.75, .8], 1.4], [1, [.75, .85], 1.4]], [[0, orta], [.5, N.fazla, 1]], [.7, 'Bir kopya hep kalır']),
  t6: pc('Yanlış mı oldu? Geri alın', [[0, 'pc_kutu'], [.45, 'pc_kutu_secili']], [[0, orta, 1], [.3, N.kutu_dosya, 1.5], [.5, N.kutu_dosya, 1.5], [.7, [.75, .5], tam], [1, [.75, .5], tam]], [[0, orta], [.4, N.kutu_dosya, 1], [.8, N.geri, 1]]),
  t10: pc('İzleyen çerezleri silin', [[0, 'pc_cerez'], [.5, 'pc_cerez_secili']], [[0, orta, 1], [.38, N.izleyici, 1.5], [.52, N.izleyici, 1.5], [.72, [.6, .5], 1.25], [1, [.6, .5], 1.25]], [[0, orta], [.46, N.izleyici, 1]], [.7, 'Oturumlarınız açık kalır']),
  t11: pc('Çöp belgeleri ayıklayın', [[0, 'pc_buyuk'], [.28, 'pc_cop']], [[0, [.6, .5], 1.15], [.5, [.62, .8], 1.45], [1, [.62, .8], 1.45]], [[0, orta], [.24, N['sekme_Çöp belgeler'], 1], [.7, N.cop_dosya]]),
  t12: pc('Daha çok yer için öneriler', [[0, 'pc_sonuc'], [.35, 'pc_oneri']], [[0, orta, 1], [.5, [.6, .5], 1.25], [1, [.6, .5], 1.3]], [[0, orta], [.6, [.6, .55]]]),
  t7: { tip: 'ikitel', baslik: 'Telefonunuzda da yanınızda', g: ['tel_bulanik', 'tel_kucult_secili'] },
  t8: { tip: 'rapor', baslik: 'Kurumunuz için hazır rapor' }, t9: { tip: 'son' },
  k1: pc('1. Genel bakımı başlatın', [[0, 'pc_ana']], [[0, orta, 1], [.4, N.halka, 1.5], [1, N.tara, 1.6]], [[.4, orta], [.85, N.tara, 1]]),
  k2: pc('2. Gereksizleri seçin', [[0, 'pc_onbellek']], [[0, orta, 1], [.35, N.kart_chrome, 1.4], [.62, N.kart_chrome, 1.4], [.76, N.kart_edge, 1.6], [1, N.kart_edge, 1.6]], [[.2, orta], [.5, N.kart_chrome], [.8, N.kart_edge]]),
  k3: pc('3. Temizleyin', [[0, 'pc_onbellek'], [.4, 'pc_onbellek_onay'], [.7, 'pc_tertemiz']], [[0, orta, 1], [.3, N.temizle, 1.4], [.46, orta, 1.3], [.66, orta, 1.3], [.8, [.6, .3], 1.2], [1, [.6, .3], 1.2]], [[0, orta], [.34, N.temizle, 1], [.6, N.onayla, 1]], [.76, '3,8 GB yer açıldı']),
  k9: pc('4. İzleyen çerezleri silin', [[0, 'pc_cerez'], [.42, 'pc_cerez_secili']], [[0, orta, 1], [.32, N.izleyici, 1.5], [.45, N.izleyici, 1.5], [.62, [.6, .5], 1.25], [1, [.75, .8], 1.3]], [[0, orta], [.39, N.izleyici, 1], [.92, N.cerez_sil, 1]], [.66, 'Oturumlarınız açık kalır']),
  k10: pc('8. Programları yönetin', [[0, 'pc_programlar'], [.48, 'pc_baslangic']], [[0, orta, 1], [.25, N.kaldir, 1.4], [.42, N.kaldir, 1.4], [.52, orta, 1], [.75, N.anahtar, 1.5], [1, N.anahtar, 1.5]], [[0, orta], [.32, N.kaldir, 1], [.8, N.anahtar, 1]]),
  k11: pc('10. Bakımı zamanlayın', [[0, 'pc_bakim'], [.36, 'pc_bakim_acik']], [[0, orta, 1], [.28, N.hafta, 1.7], [1, N.hafta, 1.7]], [[0, orta], [.33, N.hafta, 1]], [.72, 'Kendiliğinden silmez']),
  k4: pc('5. Dosyalarıma bakın', [[0, 'pc_sonuc'], [.18, 'pc_buyuk'], [.56, 'pc_cop'], [.78, 'pc_bos']], [[0, orta, 1], [.4, [.6, .6], 1.3], [1, [.6, .6], 1.3]], [[0, orta], [.15, N.menu_dosyalar, 1], [.34, N['sekme_Büyük dosyalar']], [.44, N['sekme_Eski indirilenler']], [.54, N['sekme_Çöp belgeler'], 1], [.76, N['sekme_Boş klasörler'], 1]]),
  k5: pc('6. Fazla kopyaları kaldırın', [[0, 'pc_ayni'], [.4, 'pc_ayni_secili']], [[0, orta, 1], [.3, [.75, .75], 1.4], [1, [.75, .85], 1.4]], [[0, orta], [.37, N.fazla, 1], [.85, N.tasi, 1]], [.5, 'Bir kopya hep kalır']),
  k6: pc('7. Yanlış olanı geri alın', [[0, 'pc_kutu'], [.65, 'pc_kutu_secili']], [[0, orta, 1], [.35, N.kutu_dosya, 1.5], [.68, N.kutu_dosya, 1.5], [.82, [.75, .5], tam], [1, [.75, .5], tam]], [[.3, orta], [.62, N.kutu_dosya, 1], [.88, N.geri, 1]]),
  k7: pc('9. Raporunuzu alın', [[0, 'pc_rapor'], [.55, 'pc_ayarlar']], [[0, orta, 1], [.3, N.pdf, 1.4], [.5, N.pdf, 1.4], [.62, orta, 1], [.8, N.kurum, 1.5], [1, N.kurum, 1.5]], [[0, orta], [.15, N.donem, 1], [.4, N.pdf, 1], [.75, N.kurum]]),
  k8: { tip: 'son' },
  m1: tel('1. Tarayın', [[0, 'tel_ana']], [[0, orta, 1], [1, orta, 1]], [[.2, [.5, .7]], [.6, N.t_tara, 1]]),
  m2: tel('2. Sonuçlara bakın', [[0, 'tel_sonuc'], [.3, 'tel_kartlar']], [[0, orta, 1], [1, orta, 1]], [[0, [.5, .75]], [.4, N.t_benzer], [.65, N.t_video]]),
  m3: tel('3. Benzerleri seçin', [[0, 'tel_benzer'], [.68, 'tel_benzer_secili']], [[0, orta, 1], [1, orta, 1]], [[.1, orta], [.3, [.16, .36]], [.65, N.t_oneri, 1]], [.78, '241 MB seçildi']),
  m4: tel('4. Silin', [[0, 'tel_benzer_secili']], [[0, orta, 1], [1, orta, 1]], [[0, orta], [.25, N.t_sil, 1]], [.6, '30 gün geri alınabilir']),
  m7: tel('5. Kaydırarak ayıklayın', [[0, 'tel_kaydir'], [.3, 'tel_deste'], [.48, 'tel_deste_sag'], [.68, 'tel_deste_sol']], [[0, orta, 1], [1, orta, 1]], [[.04, [.5, .7]], [.24, [.25, .5], 1], [.42, orta], [.52, [.74, .5]], [.64, orta], [.74, [.24, .5]]]),
  m8: tel('7. Videoları küçültün', [[0, 'tel_kucult_secili'], [.45, 'tel_kucultuldu']], [[0, orta, 1], [1, orta, 1]], [[0, [.5, .6]], [.38, N.t_kucult, 1], [.9, N.t_eski, 1]], [.6, '2,1 GB kazanç']),
  m9: tel('8. Bir daha dolmasın', [[0, 'tel_rehber']], [[0, orta, 1], [1, orta, 1]], [[.1, [.5, .75]], [.5, [.45, .37]], [.85, [.45, .71]]]),
  m5: tel('6. Büyük videolar', [[0, 'tel_video']], [[0, orta, 1], [1, orta, 1]], [[0, [.5, .6]], [.4, [.16, .15], 1]]),
  m6: { tip: 'son' },
};
// Zaman çizelgesi
let z = .35;
const plan = metin.map((m, i) => { const ses = sure(path.join(S, m.id + '.mp3')), son = i === metin.length - 1, b = i ? z - .3 : 0, x = { ...SAHNE[m.id], id: m.id, metin: m.metin, ses0: z, ses, b }; z += ses + (son ? 2.2 : .55); x.e = z; return x; });
const TOPLAM = z, im = (n) => `file://${E}/${n}.png`, ciz = (n) => `file://${kok}/assets/cizim/${n}.webp`;
const acilis = fs.readdirSync(A).filter((x) => x.endsWith('.png')).length;
const font = [500, 600, 700, 800].map((w) => `@font-face{font-family:J;font-weight:${w};src:url(file://${kok}/assets/fonts/PlusJakartaSans_${{ 500: '500Medium', 600: '600SemiBold', 700: '700Bold', 800: '800ExtraBold' }[w]}.ttf)}`).join('');
const css = `${font}*{box-sizing:border-box;margin:0}body{width:${W}px;height:${H}px;overflow:hidden;background:#062C22;font-family:J;color:#0F1B3D}
.s{position:absolute;inset:0;overflow:hidden}.acik{background:radial-gradient(circle at 80% 10%,#E3F3EC,#F6F4EE 55%)}.koyu{background:linear-gradient(150deg,#0F6B52,#062C22 75%);color:#fff}.gece{background:linear-gradient(150deg,#1B2747,#0A1126 75%);color:#fff}
.bas{position:absolute;font-weight:800;letter-spacing:-.02em;line-height:1.12;${dikey ? 'left:60px;right:60px;top:170px;font-size:74px;text-align:center' : 'left:80px;width:470px;top:330px;font-size:62px'}}
.mrk{position:absolute;display:flex;align-items:center;gap:16px;font-weight:800;${dikey ? 'left:0;right:0;justify-content:center;top:84px;font-size:32px' : 'left:80px;top:90px;font-size:30px'}}.mrk img{width:${dikey ? 62 : 60}px}.mrk em{font-style:normal;color:#047857;letter-spacing:.2em;font-size:.62em;display:block}
.cer{position:absolute;overflow:hidden;background:#fff;box-shadow:0 40px 90px #0f1b3d33,0 0 0 1px #0f1b3d14;border-radius:30px}.cer.t{border-radius:58px;border:12px solid #0F1B3D}.ic{position:absolute;left:0;top:0;transform-origin:0 0}.ic img{position:absolute;left:0;top:0;width:100%;height:100%}
.imlec{position:absolute;left:0;top:0;width:58px;filter:drop-shadow(0 6px 8px #0006)}.dalga{position:absolute;border-radius:50%;border:6px solid #C2410C;transform:translate(-50%,-50%)}
.roz{position:absolute;background:#047857;color:#fff;font-weight:800;border-radius:60px;padding:.55em 1.1em;font-size:${dikey ? 46 : 38}px;white-space:nowrap;box-shadow:0 18px 40px #04785766}
.alt{position:absolute;left:50%;transform:translateX(-50%);${dikey ? 'bottom:250px;width:940px;font-size:47px' : 'bottom:44px;width:1500px;font-size:42px'};text-align:center;font-weight:700;line-height:1.3;text-wrap:balance}.alt span{display:inline-block;background:#062C22ee;color:#fff;border-radius:26px;padding:.4em .9em}
.pen{position:absolute;background:#fff;color:#0F1B3D;border-radius:34px;box-shadow:0 50px 120px #0009;padding:${dikey ? 56 : 52}px;width:${dikey ? 860 : 900}px;left:50%;top:44%;font-weight:600;font-size:34px}.pen h1{font-size:${dikey ? 60 : 58}px;color:#C62828;font-weight:800;margin-bottom:14px}.cub{height:34px;border-radius:20px;background:#ECE7DA;margin:34px 0 12px;overflow:hidden}.cub i{display:block;height:100%;background:#C62828;border-radius:20px}
.dos{position:absolute;background:#ffffff14;border:2px solid #ffffff26;border-radius:24px;padding:22px 28px;font-weight:700;font-size:${dikey ? 32 : 30}px;white-space:nowrap}.soru{position:absolute;left:0;right:0;text-align:center;top:${dikey ? 34 : 24}%;font-weight:800;font-size:${dikey ? 420 : 400}px;color:#E9C46A;line-height:1}
.url{position:absolute;left:0;right:0;text-align:center;color:#fff;font-weight:700;font-size:${dikey ? 46 : 40}px;bottom:${dikey ? 470 : 190}px}`;
const html = `<!doctype html><meta charset="utf-8"><style>${css}</style><body></body>`;

function sayfa({ plan, W, H, dikey, yol, acilis, simge }) {
  const $ = (h, k) => { const d = document.createElement('div'); d.innerHTML = h; const e = d.firstElementChild; (k || document.body).appendChild(e); return e; };
  const kis = (x, a = 0, b = 1) => Math.min(b, Math.max(a, x)), yum = (x) => { x = kis(x); return x * x * (3 - 2 * x); }, geri = (x) => { x = kis(x); const c = 1.7; return 1 + (c + 1) * (x - 1) ** 3 + c * (x - 1) ** 2; };
  const ara = (l, u) => { let i = 0; while (i < l.length - 1 && u >= l[i + 1][0]) i++; const a = l[i], b = l[i + 1] || a, t = b === a ? 0 : yum((u - a[0]) / (b[0] - a[0])); return [a[1][0] + (b[1][0] - a[1][0]) * t, a[1][1] + (b[1][1] - a[1][1]) * t, (a[2] || 1) + ((b[2] || 1) - (a[2] || 1)) * t]; };
  const mrk = `<div class="mrk"><img src="${simge}"><div>Netice<em>BERRAK</em></div></div>`;
  const CW = dikey ? 980 : 1240, CH = dikey ? 1010 : 784, CX = dikey ? 50 : 610, CY = dikey ? 390 : 100;
  const TH = dikey ? 1160 : 830, TW = Math.round(TH * 412 / 860);
  // Altyazı: cümle parçaları, sese göre uzunluk oranıyla ilerler.
  const parcala = (m) => m.split(/(?<=[.?!:;]) /).flatMap((c) => { // uzun cümle eşit parçalara bölünür, tek kelime artmaz
    const n = Math.ceil(c.length / 62), hedef = c.length / n, o = ['']; if (n === 1) return [c];
    for (const w of c.split(' ')) { const p = o[o.length - 1]; if (p && o.length < n && (p + ' ' + w).length > hedef + (/,$/.test(p) ? -14 : 4)) o.push(w); else o[o.length - 1] = p ? p + ' ' + w : w; }
    return o; });
  const alt = $('<div class="alt"><span></span></div>');
  for (const s of plan) {
    const ls = parcala(s.metin), top = ls.join('').length; let c = 0; s.alt = ls.map((l) => { const a = c / top; c += l.length; return [a, l]; });
    const koyu = { dolu: 'gece', soru: 'gece', son: 'koyu', ikitel: 'koyu' }[s.tip] || 'acik'; s.el = $(`<div class="s ${koyu}"></div>`);
    if (s.baslik) { $(koyu === 'acik' ? mrk : mrk.replace('<em>', '<em style="color:#5CF5BC">'), s.el); s.bas = $(`<div class="bas">${s.baslik}</div>`, s.el); }
    if (s.tip === 'pc' || s.tip === 'tel') {
      const t = s.tip === 'tel', cw = t ? TW : CW, ch = t ? TH : CH, cx = t ? (W - TW) / 2 : CX, cy = t ? 330 : CY;
      s.kap = $(`<div class="cer ${t ? 't' : ''}" style="left:${cx}px;top:${cy}px;width:${cw}px;height:${ch}px"><div class="ic">${s.g.map((g) => `<img src="${yol}${g[1]}.png">`).join('')}</div></div>`, s.el);
      s.iw = t ? cw - 24 : cw; s.ih = t ? ch - 24 : ch; s.en = Math.max(s.iw, s.ih * (t ? 412 / 860 : 1360 / 860)); s.boy = s.en * (t ? 860 / 412 : 860 / 1360); s.kx = cx + (t ? 12 : 0); s.ky = cy + (t ? 12 : 0);
      if (dikey && !t) s.k = s.k.map(([a, p, z], i) => [a, i === 0 ? [.42, .5] : p, i === 0 ? 1 : z * .8]);
      s.dal = $('<div class="dalga"></div>', s.el);
      s.iml = $(t ? '<svg class="imlec" style="width:84px" viewBox="0 0 40 40"><circle cx="20" cy="20" r="15" fill="#C2410C" fill-opacity=".35" stroke="#fff" stroke-width="3"/></svg>' : '<svg class="imlec" viewBox="0 0 24 24"><path d="M4 2l15 11.5-6.8 1 3.8 7-3 1.5-3.7-7.2L4 20z" fill="#0F1B3D" stroke="#fff" stroke-width="1.6"/></svg>', s.el); s.tel = t;
      if (s.r) s.roz = $(`<div class="roz">✓ ${s.r[1]}</div>`, s.el);
    }
    if (s.tip === 'ikitel') s.tl = s.g.map((g, i) => { const h = dikey ? 1010 : 850, w = h * 412 / 860; return $(`<div class="cer t" style="width:${w}px;height:${h}px;left:${dikey ? (W - 2 * w - 30) / 2 + i * (w + 30) : 720 + i * (w + 90)}px;top:${dikey ? 400 : 60}px"><img src="${yol}${g}.png" style="width:100%"></div>`, s.el); });
    if (s.tip === 'rapor') { const w = dikey ? 760 : 640; s.kap = $(`<div class="cer" style="width:${w}px;height:${w * (dikey ? 1.36 : 1.32)}px;left:${dikey ? (W - w) / 2 : 900}px;top:${dikey ? 380 : 60}px;border-radius:20px"><img src="${yol}rapor_pdf.png" style="width:100%"></div>`, s.el); }
    if (s.tip === 'dolu') s.pen = $('<div class="pen"><h1>Disk dolu</h1>Dosya kaydedilemedi. Yer açıp yeniden deneyin.<div class="cub"><i></i></div><div style="display:flex;justify-content:space-between;color:#55606F"><b class="yz"></b><span>476 GB</span></div></div>', s.el);
    if (s.tip === 'soru') { s.sr = $('<div class="soru">?</div>', s.el); s.ds = ['fotoğraflar.zip', 'Yeni klasör (3)', 'tez_son_SON.docx', 'kurulum.exe', 'Video 0412.mp4', 'cache_data', 'Tören (1).jpg', 'yedek_eski.rar'].map((n, i) => { const e = $(`<div class="dos">${n}</div>`, s.el), y = dikey ? [230, 370, 520, 700, 980, 1120, 1260, 1390][i] : [110, 230, 390, 560, 130, 300, 470, 640][i], x = dikey ? [70, 620, 90, 690, 60, 640, 120, 600][i] : [130, 420, 110, 330, 1480, 1300, 1500, 1330][i]; e.style.left = x + 'px'; e.style.top = y + 'px'; return e; }); }
    if (s.tip === 'son') { s.im = $('<img style="position:absolute;inset:0;width:100%;height:100%">', s.el); s.url = $('<div class="url">www.neticeoptik.com</div>', s.el); s.kare = {}; }
  }
  document.body.appendChild(alt); const alts = alt.firstElementChild;
  window.hazir = async () => { await document.fonts.ready; for (const s of plan) if (s.tip === 'son') for (let i = 0; i < acilis; i++) { const m = new Image(); m.src = `${yol}acilis/${String(i).padStart(4, '0')}.png`; await m.decode(); s.kare[i] = m; } await Promise.all([...document.images].filter((i) => i.src).map((i) => i.decode())); };
  window.ciz = async (t) => {
    let yazi = '';
    for (const [n, s] of plan.entries()) {
      const son = n === plan.length - 1, gor = t >= s.b && (son || t < plan[n + 1].b + .35); s.el.style.display = gor ? '' : 'none'; if (!gor) continue;
      const l = t - s.b, D = s.ses0 + s.ses - s.b, u = kis(l / D); s.el.style.opacity = n ? yum(l / .35) : 1;
      if (t >= s.ses0 - .05 && t < s.ses0 + s.ses + .25) { const v = (t - s.ses0) / s.ses; for (const [a, x] of s.alt) if (v >= a - .01) yazi = x; }
      if (s.bas) { s.bas.style.opacity = yum((l - .15) / .4); s.bas.style.transform = `translateY(${(1 - yum((l - .15) / .5)) * 30}px)`; }
      if (s.kap) { const g = yum(l / .6); s.kap.style.transform = `translateY(${(1 - g) * 70}px)`; }
      if (s.iml) {
        const [fx, fy, z] = ara(s.k, u), w = s.en * z, h = s.boy * z, x = kis(s.iw / 2 - fx * w, s.iw - w, 0), y = kis(s.ih / 2 - fy * h, s.ih - h, 0), ic = s.kap.firstElementChild;
        ic.style.cssText = `width:${w}px;height:${h}px;transform:translate(${x}px,${y}px)`;
        [...ic.children].forEach((e, i) => { e.style.opacity = i ? yum((u - s.g[i][0]) * D / .22) : 1; });
        const [px, py] = ara(s.f, u), X = s.kx + x + px * w, Y = s.ky + y + py * h, o = s.tel ? 42 : 8, ic2 = X > s.kx && X < s.kx + s.iw && Y > s.ky && Y < s.ky + s.ih;
        s.iml.style.opacity = ic2 ? yum((u - s.f[0][0]) * D / .3) : 0; let bas = 1; s.dal.style.opacity = 0;
        for (const f of s.f) if (f[2]) { const d = (u - f[0]) * D; if (d > -.1 && d < .12) bas = .84; if (d >= 0 && d < .5 && ic2) { s.dal.style.cssText = `left:${X}px;top:${Y}px;width:${30 + d * 220}px;height:${30 + d * 220}px;opacity:${1 - d / .5}`; } }
        s.iml.style.transform = `translate(${X - o}px,${Y - (s.tel ? 42 : 6)}px) scale(${bas})`;
        if (s.roz) { const q = geri((u - s.r[0]) * D / .45); s.roz.style.cssText = `left:${s.kx + s.iw / 2}px;top:${s.ky + s.ih * (s.tel ? .52 : .7)}px;opacity:${kis((u - s.r[0]) * D / .15)};transform:translate(-50%,-50%) scale(${q})`; }
      }
      if (s.tl) s.tl.forEach((e, i) => { const g = geri((l - .1 - i * .22) / .7); e.style.transform = `translateY(${(1 - g) * 260 + Math.sin(t * 1.3 + i * 2) * 7}px) rotate(${i ? 1.5 : -1.5}deg)`; e.style.opacity = kis((l - .1 - i * .22) / .3); });
      if (s.pen) { const q = geri((l - .1) / .5), v = .9 + .099 * yum((l - .5) / 2.2); s.pen.style.transform = `translate(-50%,-50%) scale(${.8 + .2 * q})`; s.pen.style.opacity = kis(l / .2); s.pen.querySelector('i').style.width = v * 100 + '%'; s.pen.querySelector('.yz').textContent = `%${Math.round(v * 100)} dolu`; }
      if (s.sr) { s.sr.style.transform = `scale(${geri((l - .3) / .6)}) rotate(${Math.sin(t * 2) * 4}deg)`; s.ds.forEach((e, i) => { e.style.opacity = kis((l - i * .12) / .3); e.style.transform = `translateY(${Math.sin(t * 1.4 + i) * 14}px) rotate(${(i % 3 - 1) * 3}deg)`; }); }
      if (s.kare) { const i = Math.min(acilis - 1, Math.floor(l * 30)); if (s.im.src !== s.kare[i].src) { s.im.src = s.kare[i].src; await s.im.decode(); } s.url.style.opacity = yum((l - 2.5) / .5); }
    }
    alt.style.display = yazi ? '' : 'none'; if (alts.textContent !== yazi) alts.textContent = yazi;
    await new Promise((r) => requestAnimationFrame(r));
  };
}

// Ses: anlatım + konuşurken kısılan özgün fon müziği (muzik.py). Son akor videoyla birlikte söner.
function sesle(goruntu) {
  const ses = plan.flatMap((s) => ['-i', path.join(S, s.id + '.mp3')]); let m = secenek('muzik'); const gecici = !m;
  if (gecici) { m = path.join(os.tmpdir(), `fon_${process.pid}.wav`); execFileSync('python3', [path.join(__dirname, 'muzik.py'), m, TOPLAM.toFixed(3), secenek('tarz') || 'umut'], { stdio: 'inherit' }); }
  // Anlatım sahne sahne -16 LUFS'a eşitlenir, sıkıştırılıp öne alınır. Müzik konuşurken yaklaşık 20 dB altta kalır, arada biraz açılır.
  const duzey = (f) => +/"input_i" : "(-?[\d.]+)"/.exec(spawnSync('ffmpeg', ['-hide_banner', '-i', f, '-af', 'loudnorm=print_format=json', '-f', 'null', '-'], { encoding: 'utf8' }).stderr)[1];
  const kazanc = (f, hedef) => `volume=${(hedef - duzey(f)).toFixed(2)}dB`;
  const fl = plan.map((s, i) => `[${i + 2}:a]aresample=48000,aformat=channel_layouts=stereo,${kazanc(path.join(S, s.id + '.mp3'), -16)},adelay=${Math.round(s.ses0 * 1000)}:all=1[a${i}]`).join(';') + `;${plan.map((_, i) => `[a${i}]`).join('')}amix=inputs=${plan.length}:normalize=0,highpass=f=80,equalizer=f=3000:t=q:w=1.2:g=2.5,acompressor=threshold=0.1:ratio=3:attack=8:release=160:makeup=1.9,apad,atrim=0:${TOPLAM},asplit[v1][v2];[1:a]aresample=48000,${kazanc(m, -27)},equalizer=f=2500:t=q:w=1:g=-4,apad,atrim=0:${TOPLAM}[m];[m][v1]sidechaincompress=threshold=0.02:ratio=4:attack=60:release=600[md];[v2][md]amix=inputs=2:normalize=0,volume=4.3dB,alimiter=limit=0.84:level=0:attack=4:release=60,aresample=48000[o]`;
  execFileSync('ffmpeg', ['-y', '-loglevel', 'error', ...goruntu, '-i', m, ...ses, '-filter_complex', fl, '-map', '0:v', '-map', '[o]', '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-t', String(TOPLAM), '-movflags', '+faststart', cikti], { stdio: 'inherit' });
  if (gecici) fs.unlinkSync(m);
}

(async () => {
  if (secenek('goruntu')) { sesle(['-i', secenek('goruntu')]); console.log(cikti, TOPLAM.toFixed(1) + ' sn'); return; }
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'berrak')); fs.symlinkSync(A, path.join(E, 'acilis_' + process.pid));
  const b = await chromium.launch({ args: ['--allow-file-access-from-files'] }), bag = path.join(E, 'acilis_' + process.pid);
  const ac = async () => { const p = await b.newPage({ viewport: { width: W, height: H } }), f = path.join(tmp, 'v.html'); p.on('pageerror', (e) => { console.error(e); process.exit(1); }); fs.writeFileSync(f, html); await p.goto('file://' + f);
    await p.evaluate(`(${sayfa.toString().replace('${yol}acilis/', '${yol}' + path.basename(bag) + '/')})(${JSON.stringify({ plan, W, H, dikey, yol: `file://${E}/`, acilis, simge: `file://${kok}/assets/brand/simge.png` })})`); await p.evaluate('hazir()'); return p; };
  try {
    if (kareler) { const p = await ac(); for (const t of kareler === 'hepsi' ? plan.flatMap((s) => [s.ses0 + s.ses * .3, s.ses0 + s.ses * .82]) : kareler.split(',').map(Number)) { await p.evaluate(`ciz(${t})`); await p.screenshot({ path: `${cikti}_${t.toFixed(1).padStart(5, '0')}.jpg`, type: 'jpeg', quality: 80 }); } return; }
    const n = Math.round(TOPLAM * FPS), PAR = 2;
    // Her sayfa kendi payını sırayla çizer, parçalar sonunda birleşir.
    await Promise.all(Array.from({ length: PAR }, async (_, i) => {
      const p = await ac(), a = Math.floor(n * i / PAR), z2 = Math.floor(n * (i + 1) / PAR);
      const ff = spawn('ffmpeg', ['-y', '-loglevel', 'error', '-f', 'image2pipe', '-c:v', 'mjpeg', '-framerate', FPS, '-i', '-', '-vf', 'scale=in_range=pc:out_range=tv:out_color_matrix=bt709,format=yuv420p', '-c:v', 'libx264', '-profile:v', 'high', '-preset', 'medium', '-crf', '18', '-colorspace', 'bt709', '-color_primaries', 'bt709', '-color_trc', 'bt709', '-color_range', 'tv', path.join(tmp, i + '.mp4')], { stdio: ['pipe', 'inherit', 'inherit'] });
      for (let k = a; k < z2; k++) { await p.evaluate(`ciz(${k / FPS})`); if (!ff.stdin.write(await p.screenshot({ type: 'jpeg', quality: 95 }))) await new Promise((r) => ff.stdin.once('drain', r)); }
      ff.stdin.end(); await new Promise((r, x) => ff.on('close', (c) => (c ? x(new Error('ffmpeg ' + c)) : r()))); await p.close();
    }));
    fs.writeFileSync(path.join(tmp, 'l.txt'), Array.from({ length: PAR }, (_, i) => `file '${i}.mp4'`).join('\n'));
    sesle(['-f', 'concat', '-i', path.join(tmp, 'l.txt')]);
    console.log(cikti, TOPLAM.toFixed(1) + ' sn');
  } finally { await b.close(); fs.rmSync(tmp, { recursive: true, force: true }); fs.unlinkSync(bag); }
})();
