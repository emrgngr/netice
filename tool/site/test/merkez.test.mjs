// Reklam Merkezi kuralları: node --test tool/site/test/merkez.test.mjs
import test from 'node:test';
import assert from 'node:assert/strict';

await import('../../../web-sitesi/yonetim/alanlar.js');
await import('../../../web-sitesi/yonetim/merkez-cekirdek.js');
const C = globalThis.ReklamCekirdek;
const SITE = [
  { id: 'index_ust', sayfaAd: 'Ana sayfa', konumAd: 'Üst bant', aciklama: '', bicim: 'bant' },
  { id: 'tum_kose', sayfaAd: 'Tüm sayfalar', konumAd: 'Köşe', aciklama: '', bicim: 'kose' },
];
const P = C.projeler(globalThis.ReklamAlanlari, SITE);
const p = (id) => P.find((x) => x.id === id);

function kampanya(ek = {}) {
  const k = Object.assign(C.yeniKampanya(), {
    ad: 'Deneme', baglanti: 'https://www.sepetmix.com/', asil: [{ yol: 'x', en: 1280, boy: 720 }],
    hedefler: { netice: ['ana_sayfa/kart', 'sinav/kart', 'ana_sayfa/serit'], sinav: ['hap/hap_kart'], kolluk: ['konu/kart'], berrak: ['ana_sayfa/kart', 'kutu/serit'], site: ['index_ust'], sepetmix: ['vitrin', 'ust'], cook: ['34', '43', '19'] },
  }, ek);
  for (const o of C.gerekenOlculer(k, P)) k.dosya[o] = [`reklam/site_merkez/${k.id}_${o}_0.jpg`, `reklam/site_merkez/${k.id}_${o}_1.jpg`];
  return k;
}

test('kimlikler her projede ayrıdır ve kampanyaya geri bağlanır', () => {
  const k = kampanya();
  assert.match(k.id, C.KID);
  const idler = P.filter((x) => x.dosya).flatMap((x) => C.kayitlar(k, x).map((r) => r.id));
  assert.equal(new Set(idler).size, idler.length);
  for (const id of idler) { assert.equal(C.kampanyaKimligi(id), k.id); assert.match(id, /^[A-Za-z0-9_-]{1,38}$/); }
  assert.equal(C.kampanyaKimligi('rmxza8h5k'), null);
});

test('önerilen yerlerin hepsi gerçekten var ve kilitli değil', () => {
  const site = [...SITE, ...['index_alt', 'ozellikler_ust', 'indir_ust'].map((id) => ({ ...SITE[0], id }))];
  for (const x of C.projeler(globalThis.ReklamAlanlari, site)) for (const id of x.onerilen) assert.ok(C.alanBul(x, id) && !C.alanBul(x, id).kilit, `${x.id} ${id}`);
});

test('Türkçe reklam yalnız Türkiye hedefiyle gider', () => {
  for (const id of ['netice', 'sinav', 'kolluk', 'berrak', 'site']) for (const r of C.kayitlar(kampanya(), p(id))) { assert.deepEqual(r.diller, ['tr']); assert.deepEqual(r.ulkeler, ['TR']); }
  const [y] = C.kayitlar(kampanya({ dil: 'yabanci', diller: ['en'] }), p('netice'));
  assert.deepEqual(y.diller, ['en']); assert.equal(y.ulkeler, undefined);
});

test('uygulamada aynı biçimdeki yerler tek kayıtta toplanır', () => {
  const l = C.kayitlar(kampanya(), p('netice'));
  assert.deepEqual(l.map((r) => [r.bicim, r.sayfalar]), [['kart', ['ana_sayfa', 'sinav']], ['serit', ['ana_sayfa']]]);
  assert.ok(l[0].dosya.startsWith('https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/site_merkez/'));
});

test('kayan görseller her projenin kendi biçiminde yazılır', () => {
  const k = kampanya({ tur: 'slider', sure: 5 });
  const n = C.kayitlar(k, p('netice'))[0], s = C.kayitlar(k, p('site'))[0], m = C.kayitlar(k, p('sepetmix'))[0];
  assert.equal(n.gorseller.length, 2); assert.equal(n.dosya, n.gorseller[0]); assert.equal(n.sure, 5);
  assert.equal(s.slaytlar.length, 2); assert.ok(s.slaytlar[0].gorsel.startsWith('merkez/')); assert.ok(s.slaytlar[0].mobil);
  assert.equal(m.ekler.length, 1);
});

test('listedeki başka reklamlar, ayarlar ve tanınmayan alanlar korunur', () => {
  const k = kampanya();
  const canli = { surum: 2, sunucu: { proje: 'x' }, yeniSurum: { ios: '1' }, alanlar: { ust: { sure: 4 } }, reklamlar: [{ id: 'eski1', bilinmeyen: 7 }, { id: 'eski2' }] };
  const v1 = C.listeyeIsle(canli, p('sepetmix'), k);
  assert.deepEqual(v1.reklamlar.slice(0, 2), canli.reklamlar);
  assert.deepEqual([v1.sunucu, v1.yeniSurum, v1.alanlar], [canli.sunucu, canli.yeniSurum, canli.alanlar]);
  assert.equal(v1.reklamlar.length, 4);
  // Düzenleme: aynı kayıt güncellenir, projenin kendi panelinden eklenen ayar kalır, kaldırılan yer silinir.
  v1.reklamlar[2].siklik = 'her_acilis';
  const v2 = C.listeyeIsle(v1, p('sepetmix'), Object.assign({}, k, { ad: 'Yeni ad', aktif: false, hedefler: { sepetmix: ['vitrin'] } }));
  assert.equal(v2.reklamlar.length, 3);
  assert.deepEqual([v2.reklamlar[2].ad, v2.reklamlar[2].aktif, v2.reklamlar[2].siklik], ['Yeni ad', false, 'her_acilis']);
  // Silme: yalnız bu kampanya gider.
  assert.deepEqual(C.listeyeIsle(v2, p('sepetmix'), k, true).reklamlar, canli.reklamlar);
});

test('ölçü seçimi: yakın oran kırpılır, uzak oran sığdırılır, en uygun kaynak bulunur', () => {
  const asil = [{ en: 1280, boy: 720 }, { en: 1080, boy: 1920 }];
  assert.deepEqual(C.enUygun(asil, '16x9').mod, 'kirp');
  assert.equal(C.enUygun(asil, '9x16').kaynak, 1);
  assert.equal(C.enUygun(asil, '5x1').mod, 'sigdir');
  assert.equal(C.enUygun(asil, '5x1', { mod: 'kirp' }).mod, 'kirp');
});

test('video sınırları projeye göre denetlenir', () => {
  const k = kampanya({ tur: 'video', asil: [{ en: 1280, boy: 720, boyut: 22 * 1048576, saniye: 70 }] });
  const h = C.hataBul(k, P);
  assert.ok(h.some((x) => x.startsWith('neticeoptik.com') && x.includes('20 MB')));
  assert.ok(h.some((x) => x.startsWith('SepetMix') && x.includes('60 saniye')));
  assert.ok(!h.some((x) => x.startsWith('Netice Optik')));
});

test('slider: geçiş, süre ve görsel başına bağlantı her projeye kendi adıyla yazılır', () => {
  const k = kampanya({
    tur: 'slider', gecis: 'cevir', sure: 5, ortakGecis: true, gunler: [1, 5], saat: [8, 22], gunlukSinir: 3, oncelik: 'sik',
    asil: [{ yol: 'x', en: 1280, boy: 720, baglanti: 'https://a.com/1' }, { yol: 'y', en: 1280, boy: 720 }],
  });
  const n = C.kayitlar(k, p('netice'))[0];
  assert.deepEqual([n.gecis, n.sure, n.baglantilar, n.saat, n.gunler, n.gunlukSinir, n.oncelik], ['cevir', 5, ['https://a.com/1', ''], [8, 22], [1, 5], 3, 3]);
  const w = C.kayitlar(k, p('site'))[0];
  assert.deepEqual([w.gecis, w.sure, w.slaytlar[0].baglanti, w.slaytlar[1].baglanti, w.oncelik, w.siklik], ['cevir', 5, 'https://a.com/1', undefined, 4, 3]);
  // SepetMix'te çevirme yok, kaydırma oynar; geçiş yerin ayarıdır ve yalnız istenirse değişir.
  const canli = { alanlar: { vitrin: { gosterim: 'slider', efekt: 'solma', sure: 4, tekrar: 8 }, hesap: { efekt: 'solma' } }, reklamlar: [] };
  const v = C.listeyeIsle(canli, p('sepetmix'), k);
  assert.deepEqual(v.alanlar.vitrin, { gosterim: 'slider', efekt: 'kaydirma', sure: 5, tekrar: 8 });
  assert.deepEqual(v.alanlar.hesap, canli.alanlar.hesap);
  assert.deepEqual([v.reklamlar[0].baglanti, v.reklamlar[0].ekler[0].baglanti], ['https://a.com/1', k.baglanti]);
  assert.deepEqual(C.listeyeIsle(canli, p('sepetmix'), { ...k, ortakGecis: false }).alanlar, canli.alanlar);
});

test('video: her şekil için yerleşim, odak, ses ve SepetMix kutu oranı', () => {
  const k = kampanya({
    tur: 'video', ses: 'sesli', tekrar: false, zemin: '#0f6b52', asil: [{ yol: 'v', en: 1280, boy: 720, boyut: 1, saniye: 9 }],
    hedefler: { netice: ['ana_sayfa/kart', 'ana_sayfa/serit'], site: ['index_ust'], sepetmix: ['vitrin', 'ust', 'acilis'] },
    uyar: { '5x1': { mod: 'renkli' }, '26x10': { mod: 'kirp', odak: 'ust' } },
  });
  const [kart, serit] = C.kayitlar(k, p('netice'));
  assert.deepEqual([kart.videoYerlesim, kart.videoZemin, kart.sesli, kart.tekrar], ['doldur', undefined, true, false]);
  assert.deepEqual([serit.videoYerlesim, serit.videoZemin], ['renkli', '#0f6b52']);
  const w = C.kayitlar(k, p('site'))[0];
  assert.deepEqual([w.videoYerlesim, w.videoOdak, w.videoYerlesimMobil, w.sesDugmesi], ['doldur', 'ust', 'doldur', true]);
  const s = Object.fromEntries(C.kayitlar(k, p('sepetmix')).map((x) => [x.alan, x]));
  assert.deepEqual([s.vitrin.oran, s.vitrin.yerlesim, s.acilis.oran], ['16:9', undefined, '16:9']);
  assert.deepEqual([s.ust.oran, s.ust.yerlesim], [undefined, 'sigdir']);
});

test('toplu işlem: yalnız değişecek kampanyalar işlenir, ötekiler nedeniyle atlanır', () => {
  const k = kampanya();
  const once = JSON.stringify(k);
  assert.equal(C.topluUygula(k, 'durdur', null, P).k.aktif, false);
  assert.match(C.topluUygula(k, 'baslat', null, P).neden, /Zaten açık/);
  assert.equal(C.topluUygula(k, 'bitis', '2030-01-01', P).k.bitis, '2030-01-01');
  assert.match(C.topluUygula({ ...k, baslangic: '2030-02-01' }, 'bitis', '2030-01-01', P).neden, /Başlangıcı/);
  assert.match(C.topluUygula({ ...k, bitis: '2030-01-01', geriSayim: true }, 'bitis', '', P).neden, /Geri sayım/);
  const bos = { ...k, hedefler: { ...k.hedefler, sinav: [] } };
  const ekli = C.topluUygula(bos, 'ekle', 'sinav', P).k;
  assert.deepEqual(ekli.hedefler.sinav, p('sinav').onerilen);
  assert.match(C.topluUygula(ekli, 'ekle', 'sinav', P).neden, /zaten var/);
  assert.match(C.topluUygula({ ...bos, tanitilan: 'sinav' }, 'ekle', 'sinav', P).neden, /kendi reklamı/);
  assert.deepEqual(C.topluUygula(ekli, 'cikar', 'sinav', P).k.hedefler.sinav, []);
  assert.equal(JSON.stringify(k), once);
});

test('toplu liste: seçilmeyen kayıt değişmez, kilitli şerit başlatılmaz', () => {
  const v = { ayarlar: { a: 1 }, reklamlar: [{ id: 'a', bicim: 'kart', aktif: false, taslak: true }, { id: 'b', bicim: 'serit', aktif: false }, { id: 'c', bicim: 'kart', aktif: false }] };
  const y = C.topluListe(structuredClone(v), p('sinav'), ['a', 'b'], 'baslat');
  assert.deepEqual(y.reklamlar, [{ id: 'a', bicim: 'kart', aktif: true }, v.reklamlar[1], v.reklamlar[2]]);
  assert.deepEqual(y.ayarlar, v.ayarlar);
  assert.equal(C.topluListe(structuredClone(v), p('netice'), ['b'], 'baslat').reklamlar[1].aktif, true);
  assert.deepEqual(C.topluListe(structuredClone(v), p('sinav'), ['a', 'c'], 'sil').reklamlar.map((r) => r.id), ['b']);
  assert.equal(C.topluListe({ kampanyalar: [{ id: 'x', durum: 'aktif' }] }, p('site'), ['x'], 'durdur').kampanyalar[0].durum, 'durduruldu');
});

test('iki içerik: her yerde seçilen içerik görünür, kimlikler çakışmaz', () => {
  const k = kampanya();
  k.diger = { tur: 'video', asil: [{ yol: 'v', en: 1280, boy: 720, saniye: 10, boyut: 1000 }], uyar: {}, dosya: {}, imza: {}, poster: 'reklam/site_merkez/kapak.jpg', sure: 4, gecis: 'kaydir', ses: 'sessiz', zemin: '#000000', tekrar: true, yerler: { netice: ['sinav/kart'], sepetmix: ['ust'] } };
  const [bir, iki] = C.parcalar(k);
  assert.deepEqual(iki.hedefler.netice, ['sinav/kart']);
  assert.ok(!bir.hedefler.netice.includes('sinav/kart') && bir.hedefler.netice.includes('ana_sayfa/kart'));
  for (const o of C.gerekenOlculer(iki, P)) k.diger.dosya[o] = [`reklam/site_merkez/${k.id}_v.mp4`];
  const l = C.kayitlar(k, p('netice'));
  assert.deepEqual(l.map((r) => [r.bicim, r.tur, r.sayfalar]), [['kart', 'gorsel', ['ana_sayfa']], ['serit', 'gorsel', ['ana_sayfa']], ['kart', 'video', ['sinav']]]);
  const idler = P.filter((x) => x.dosya).flatMap((x) => C.kayitlar(k, x).map((r) => r.id));
  assert.equal(new Set(idler).size, idler.length);
  for (const id of idler) assert.equal(C.kampanyaKimligi(id), k.id);
});

test('aynı reklam ikinci kez yayınlanırken bulunur', () => {
  const x = { ...C.yeniKampanya(), ad: 'Netice Sınav', baglanti: 'https://a.com/', asil: [{ en: 10, boy: 5, boyut: 99 }], hedefler: { netice: ['ana_sayfa/kart'], cook: ['34'] }, sonuc: { netice: { ok: true }, cook: { ok: false } } };
  const y = (o) => ({ ...C.yeniKampanya(), id: 'omyyyyyyyyyy', ad: 'netice sınav ', baglanti: 'https://a.com', asil: [{ en: 1, boy: 1, boyut: 1 }], hedefler: { netice: ['ana_sayfa/kart', 'sinav/kart'] }, ...o });
  const bul = (o, l = [x]) => C.ikizBul(y(o), l, '2027-01-01');
  assert.deepEqual(bul().yerler, { netice: ['ana_sayfa/kart'] });
  assert.deepEqual(bul().olmayan, ['cook']);
  assert.ok(bul({ ad: 'başka', asil: x.asil }));
  assert.equal(bul({ ad: 'başka' }), null);
  assert.equal(bul({ hedefler: { netice: ['sinav/kart'] } }), null);
  assert.equal(bul({ id: x.id }), null);
  assert.equal(bul({ dil: 'yabanci', diller: ['en'] }), null);
  assert.equal(bul({}, [{ ...x, aktif: false }]), null);
  assert.equal(bul({ baslangic: '2027-03-01' }, [{ ...x, bitis: '2027-02-01' }]), null);
});

test('her yerin ölçüsü yazılır: site bandı telefonda 16:9', () => {
  const site = C.projeler(globalThis.ReklamAlanlari, SITE).find((x) => x.id === 'site');
  assert.deepEqual(C.yerOlculeri(site, site.alanlar.find((a) => a.bicim === 'bant')).slice(0, 2), [['Bilgisayar', '4x1'], ['Telefon', '16x9']]);
  for (const x of P) for (const a of x.alanlar) for (const [, o] of C.yerOlculeri(x, a)) assert.ok(C.OLCULER[o] && /^[\d,]+:\d+$/.test(C.oranYazi(o)), x.id + a.id);
});

test('Kolluk yerleri kendi sayfalarıyla anlatılır, sitede oluşmayan yerler listede yok', () => {
  assert.equal(C.alanBul(p('kolluk'), 'calis/serit').ad, 'Mevzuat · şerit');
  assert.equal(C.alanBul(p('sinav'), 'calis/serit').ad, 'Çalış · şerit');
  assert.equal(C.projeler(globalThis.ReklamAlanlari, [{ ...SITE[0], id: 'duello_ust', yok: true }]).find((x) => x.id === 'site').alanlar.length, 0);
});

test('toplu ekleme: her dosya kendi adı, bağlantısı ve kimliğiyle ayrı reklam olur', () => {
  const ortak = { ...C.yeniKampanya(), baglanti: 'https://ornek.com/', bitis: '2027-02-01', hedefler: { netice: ['ana_sayfa/kart'], sepetmix: ['vitrin'] } };
  const ogeler = Array.from({ length: C.TOPLU_SINIR }, (_, i) => ({ ad: 'R' + i, baglanti: i === 1 ? 'https://ayri.com/' : '', tur: i === 2 ? 'video' : 'gorsel', asil: [{ en: 1280, boy: 720, boyut: 1000, saniye: 10 }], uyar: i ? {} : { '16x9': { mod: 'sigdir' } } }));
  const l = C.topluKur(ortak, ogeler);
  assert.equal(new Set(l.map((k) => k.id)).size, C.TOPLU_SINIR);
  assert.deepEqual(l.slice(0, 3).map((k) => [k.ad, k.baglanti, k.tur, k.bitis]), [['R0', 'https://ornek.com/', 'gorsel', '2027-02-01'], ['R1', 'https://ayri.com/', 'gorsel', '2027-02-01'], ['R2', 'https://ornek.com/', 'video', '2027-02-01']]);
  l[0].hedefler.netice.push('x'); l[0].uyar['16x9'].mod = 'kirp';
  assert.deepEqual(l[1].hedefler.netice, ['ana_sayfa/kart']);
  assert.equal(ogeler[0].uyar['16x9'].mod, 'sigdir');
  assert.deepEqual(C.topluHata(ortak, ogeler, P), []);
  ogeler[1].baglanti = 'bozuk'; ogeler[2].asil[0].saniye = 90;
  const h = C.topluHata({ ...ortak, bitis: '2026-01-01', baslangic: '2026-02-01' }, ogeler, P);
  assert.equal(h.filter((x) => /Bitiş tarihi/.test(x)).length, 1);
  assert.ok(h.some((x) => x.startsWith('2. reklam (R1): Bağlantı')) && h.some((x) => x.startsWith('3. reklam (R2): SepetMix')) && h.length === 3);
  assert.deepEqual(C.topluHata({ ...ortak, hedefler: {} }, [], P), ['En az bir görsel ya da video seçin.', 'En az bir projede yer seçin.']);
});

test('istatistik dönemleri takvime göre gruplanır', () => {
  assert.equal(C.donemAnahtar('hafta', '2027-01-03'), '2026-12-28', 'pazar, bir önceki pazartesinin haftasındadır');
  assert.equal(C.donemAnahtar('hafta', '2026-12-28'), '2026-12-28');
  const g = { '2026-11-30': { g: 5, t: 1 }, '2026-12-28': { g: 10, t: 2 }, '2026-12-31': { g: 20, t: 3 }, '2027-01-01': { g: 40, t: 4 } };
  const son = (tip, n = 2) => C.donemDizi(g, tip, '2027-01-02', n).map((x) => [x.anahtar, x.g, x.t]);
  assert.deepEqual(son('gun'), [['2027-01-01', 40, 4], ['2027-01-02', 0, 0]]);
  assert.deepEqual(son('hafta'), [['2026-12-21', 0, 0], ['2026-12-28', 70, 9]]);
  assert.deepEqual(son('ay', 3), [['2026-11', 5, 1], ['2026-12', 30, 5], ['2027-01', 40, 4]]);
  assert.deepEqual(son('yil'), [['2026', 35, 6], ['2027', 40, 4]]);
  for (const d of C.DONEMLER) assert.equal(C.donemDizi(g, d.id, '2027-01-02').length, d.adet);
  assert.equal(C.donemAdi('hafta', '2026-12-28'), '28 Aralık 2026 – 3 Ocak 2027');
  assert.equal(C.donemAdi('hafta', '2026-12-14'), '14 Aralık – 20 Aralık 2026');
  assert.equal(C.donemAdi('ay', '2026-12'), 'Aralık 2026');
});

test('toplu eklemede her dosya boyutuna uyan yerlere gider', () => {
  const hedefler = Object.fromEntries(P.map((x) => [x.id, C.herOlcudenYer(x)]));
  for (const x of P) assert.ok(x.onerilen.every((id) => hedefler[x.id].includes(id) || C.alanBul(x, id)?.kilit !== ''), x.id);
  const k = { ...C.yeniKampanya(), boyutla: true, hedefler };
  const oge = (en, boy, tur = 'gorsel', yerler) => ({ ad: 'R', baglanti: '', tur, asil: [{ en, boy, boyut: 1000, saniye: 10 }], uyar: {}, yerler });
  const secili = (o, kk = k) => C.ogeOlculeri(kk, o, P).filter((x) => x.secili).map((x) => x.olcu);
  assert.deepEqual(secili(oge(1920, 1080)), ['16x9', '2x1']);
  assert.deepEqual(secili(oge(1200, 240)), ['5x1', '4x1']);
  assert.deepEqual(secili(oge(1080, 1920)), ['9x16']);
  assert.deepEqual(secili(oge(1080, 1080)), ['5x4', '4x5']);
  assert.deepEqual(secili(oge(1080, 1920, 'video')), ['9x16']);
  // Uyan yer yoksa en yakını; elle seçim her zaman üstündür.
  const kart = { ...k, hedefler: { netice: ['ana_sayfa/kart', 'ana_sayfa/serit'] } };
  assert.deepEqual(secili(oge(1080, 1920), kart), ['16x9']);
  assert.deepEqual(secili(oge(1080, 1920, 'gorsel', { '16x9': false, '5x1': true }), kart), ['5x1']);
  assert.deepEqual(secili(oge(1080, 1920), { ...kart, boyutla: false }), ['16x9', '5x1']);
  const [yatay, serit] = C.topluKur(kart, [oge(1280, 720), oge(1200, 240)], P);
  assert.deepEqual([yatay.hedefler.netice, serit.hedefler.netice], [['ana_sayfa/kart'], ['ana_sayfa/serit']]);
  assert.ok(!('boyutla' in yatay));
  assert.deepEqual(C.gerekenOlculer(serit, P), ['5x1']);
  const h = C.topluHata({ ...kart, baglanti: 'https://ornek.com/' }, [oge(1280, 720), oge(1200, 240, 'gorsel', { '5x1': false })], P);
  assert.deepEqual(h, ['2. reklam (R): En az bir projede yer seçin.']);
});

test('hazırlanan projeler reklam almaz, kimlikleri tanınır', () => {
  const dis = C.DIS_PROJELER, hepsi = P.concat(dis.filter((p) => !p.hazir));
  for (const p of dis.filter((x) => !x.hazir)) assert.ok(!P.some((x) => x.id === p.id), p.id);
  assert.equal(new Set(hepsi.map((p) => p.kod)).size, hepsi.length, 'kod harfleri benzersiz');
  for (const p of hepsi.filter((x) => x.tip !== 'cook')) assert.equal(C.kampanyaKimligi('omabcdefghij' + p.kod + 'k'), 'omabcdefghij', p.id);
});
