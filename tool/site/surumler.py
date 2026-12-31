#!/usr/bin/env python3
"""Programların son sürümleri: web-sitesi/surumler.html (kalıcı adres: https://www.neticeoptik.com/surumler).

Programların içindeki karekod bu sayfayı #<program>-<sürüm> ekiyle açar (ör. #nizam-1.8.0): o program üste
gelir, sürüm karşılaştırılır (site.js değil, sayfanın kendi betiği). Adres değiştirilmez.

Kaynak: tool/site/surumler.json (proje klasöründeki ortak-surum/surumler.json dosyasının kopyası) ve
tool/site/istekler.json ("Siz istediniz, ekledik"): [{"kod":"nizam","surum":"1.8.0","metin":"…"}, …].
istekler.json'a YALNIZ kullanıcılardan gerçekten gelmiş ve eklenmiş öneriler yazılır; boşsa bölüm çıkmaz.
tool/site/surumler-uygulama.json: mağazalardaki Netice, Netice Sınav ve Netice Kolluk; yalnız mağazada yayında olan sürümler.
Kurum adı, kişi adı, kod düzeni ve lisans bilgisi yazılmaz. Kurulum dosyasına bağlantı verilmez.

Yeni sürüm: json'u kopyalayın, bu betiği ve menu.py'yi çalıştırın, yeni maddeleri ceviri/<dil>.json'a ekleyin.
Kullanım: python3 tool/site/surumler.py && python3 tool/site/menu.py web-sitesi
"""
import html
import json
import re
from pathlib import Path

BURASI = Path(__file__).resolve().parent
SITE = BURASI.parents[1] / 'web-sitesi'
BASLIK = 'Programınız güncel mi? Son sürümler | Netice'
ACIKLAMA = 'Netice, Netice Sınav, Netice Kolluk ve kurum programlarının son sürümleri, yenilikleri ve güncelleme adımları.'
AD = {'kitabe': 'Netice Kitabe', 'kunye': 'Netice Künye', 'mihman': 'Netice Mihman', 'nizam': 'Netice Nizam', 'ekip': 'Netice Ekip'}
SURUM_RE = re.compile(r'\d{1,4}(\.\d{1,4}){1,3}')
e = html.escape


def simge(kod):
    return 'img/simge.png' if kod == 'sinav' else f'img/kurum/{kod}_simge.png'


def ad(kod):
    return f'<span translate="no">{AD[kod]}</span>' if kod in AD else '<span translate="no">Netice</span> <span>(okul ve kurum kurulumu)</span>'


def tarih(t):
    y, a, g = t.split('-')
    return f'<time datetime="{t}" translate="no">{g}.{a}.{y}</time>'


def liste(maddeler):
    return '<ul class="ticks">' + ''.join(f'<li>{e(m)}</li>' for m in maddeler) + '</ul>' if maddeler else ''


def kart(p):
    k, son = p['kod'], p['kurum']
    if not SURUM_RE.fullmatch(son['surum']):
        raise SystemExit(f'{k}: sürüm okunamadı: {son["surum"]}')
    yeni = f'<h4>Bu sürümdeki yenilikler</h4>{liste(son["yenilikler"])}' if son.get('yenilikler') else ''
    eski = ''.join(f'<div class="sr-eski"><p><b translate="no">{e(o["surum"])}</b> · {tarih(o["tarih"])}</p>{liste(o.get("yenilikler"))}</div>'
                   for o in p.get('onceki', []))
    eski = f'<details><summary>Önceki sürümler</summary>{eski}</details>' if eski else ''
    return (f'<article class="sr-kart" id="{k}" data-son="{e(son["surum"])}"><div class="sr-bas"><img src="{simge(k)}" alt="" width="48" height="48">'
            f'<div><h3>{ad(k)}</h3><p class="muted">{tarih(son["tarih"])}</p></div><b class="sr-no" translate="no">{e(son["surum"])}</b></div>{yeni}{eski}</article>')


def uygulama(u):
    satir = ''
    for magaza, surum, adres in u['magazalar']:
        if surum and not SURUM_RE.fullmatch(surum):
            raise SystemExit(f'{u["kod"]}: sürüm okunamadı: {surum}')
        # sürüm numarası çeviri parçasının dışında durur: numara değişince yeniden çeviri gerekmez
        deger = f'<p class="sr-no" translate="no">{e(surum)}</p>' if surum else '<p>Mağazada görün</p>'
        satir += f'<li><p><a href="{e(adres)}" target="_blank" rel="noopener">{e(magaza)}</a></p>{deger}</li>'
    canli = {s for _, s, _ in u['magazalar'] if s}
    ilk, kalan = (u['surumler'][0], u['surumler'][1:]) if u['surumler'][0][0] in canli else (None, u['surumler'])
    yeni = f'<div class="sr-yeni"><h4>Bu sürümdeki yenilikler</h4><p translate="no">{e(ilk[0])}</p></div>{liste(ilk[1])}' if ilk else ''
    eski = ''.join(f'<div class="sr-eski"><p><b translate="no">{e(n)}</b></p>{liste(m)}</div>' for n, m in kalan)
    eski = f'<details><summary>{"Önceki sürümler" if ilk else "Sürüm notları"}</summary>{eski}</details>' if eski else ''
    return (f'<article class="sr-kart" id="{u["kod"]}"><div class="sr-bas"><img src="{u["simge"]}" alt="" width="48" height="48">'
            f'<div><h3><span translate="no">{e(u["ad"])}</span></h3><p class="muted">{e(u["tanim"])}</p></div></div><ul class="sr-magaza">{satir}</ul>{yeni}{eski}</article>')


def adimlar(m):
    return '<ol class="sr-adim">' + ''.join(f'<li>{e(x)}</li>' for x in m) + '</ol>'


BETIK = r"""(function () {
  'use strict';
  var RE = /^#(kitabe|kunye|mihman|nizam|ekip|sinav)-(\d{1,4}(?:\.\d{1,4}){1,3})$/;
  function $(s) { return document.querySelector(s); }
  function eski(a, b) { // a, b'den eski mi? Sayı sayı: 1.10.0 > 1.9.0
    a = a.split('.').map(Number); b = b.split('.').map(Number);
    for (var i = 0; i < 4; i++) { var x = a[i] || 0, y = b[i] || 0; if (x !== y) return x < y; }
    return false;
  }
  var dil = document.documentElement.lang || 'tr';
  document.querySelectorAll('main time').forEach(function (t) {
    try { t.textContent = new Date(t.getAttribute('datetime') + 'T12:00:00Z').toLocaleDateString(dil, { day: 'numeric', month: 'long', year: 'numeric' }); } catch (h) { }
  });
  function bak(ilk) {
    var m = RE.exec(location.hash), kart = m && document.getElementById(m[1]);
    if (!kart) return;
    var son = kart.getAttribute('data-son'), geri = eski(m[2], son), s = $('#sonuc');
    s.querySelector('img').src = kart.querySelector('img').getAttribute('src');
    var ad = s.querySelector('.sr-ad'); ad.textContent = '';
    kart.querySelector('h3').childNodes.forEach(function (n) { ad.appendChild(n.cloneNode(true)); });
    s.querySelector('.sr-siz').textContent = m[2];
    s.querySelector('.sr-son').textContent = son;
    s.classList.toggle('eski', geri);
    s.querySelector('.sr-var').hidden = !geri;
    s.querySelector('.sr-guncel').hidden = geri;
    s.querySelector('.sr-nasil').hidden = !geri;
    s.querySelector('.sr-nasil').setAttribute('href', m[1] === 'sinav' ? '#adimlar-sinav' : '#adimlar');
    s.hidden = false;
    $('#liste').insertBefore(kart, $('#liste').firstChild);
    if (!ilk) scrollTo(0, 0);
  }
  bak(true);
  addEventListener('hashchange', function () { bak(false); });
})();"""


def ana(v, istek, uyg):
    kartlar = '\n        '.join(kart(p) for p in v['programlar'])
    uygulamalar = '\n        '.join(uygulama(u) for u in uyg)
    sinav = next((x for x in v['programlar'] if x['kod'] == 'sinav'), None)
    ist = ''
    if istek:
        ist = ('\n  <section class="band alt" id="istekler">\n    <div class="wrap">\n      <div class="head"><h2>Siz istediniz, ekledik</h2></div>\n      <ul class="sr-istek">'
               + ''.join(f'<li><b>{ad(i["kod"])} <span translate="no">{e(i["surum"])}</span></b><p>{e(i["metin"])}</p></li>' for i in istek)
               + '</ul>\n    </div>\n  </section>')
    return f'''<main class="kurum surumler">
  <section class="band sr-ust">
    <div class="wrap">
      <h1>Programınız güncel mi?</h1>
      <div class="sr-sonuc" id="sonuc" role="status" hidden>
        <div class="sr-bas"><img src="img/simge.png" alt="" width="48" height="48"><div><p class="sr-ad"></p>
          <p class="sr-durum sr-var">Yeni sürüm var</p><p class="sr-durum sr-guncel">Sürümünüz güncel</p></div></div>
        <dl><div><dt>Sizdeki sürüm</dt><dd class="sr-siz" translate="no"></dd></div><div><dt>Son sürüm</dt><dd class="sr-son" translate="no"></dd></div></dl>
        <a class="btn primary sr-nasil" href="#adimlar">Nasıl güncellenir?</a>
      </div>
      <p class="lead">Programınızdaki sürüm numarasını aşağıdaki listeyle karşılaştırın. Numaranız aynıysa programınız günceldir.</p>
    </div>
  </section>
  <section class="band" id="uygulamalar">
    <div class="wrap">
      <div class="head"><h2>Uygulamalar</h2><p class="lead">Kullandığınız mağazanın satırına bakın. Mağazalar aynı sürümü farklı günlerde yayımlayabilir.</p></div>
      <div class="sr-liste">
        {uygulamalar}
      </div>
    </div>
  </section>
  <section class="band alt" id="son-surumler">
    <div class="wrap">
      <div class="head"><h2>Kurum programları</h2></div>
      <div class="sr-liste" id="liste">
        {kartlar}
      </div>
    </div>
  </section>{ist}
  <section class="band" id="adimlar">
    <div class="wrap">
      <div class="head"><h2>Nasıl güncellenir?</h2><p class="lead">Mağazadan kurduysanız güncelleme mağazadan kendiliğinden gelir. Kurulum dosyasıyla kurduysanız şu adımları izleyin.</p></div>
      <div class="sr-iki">
        <div><h3>Kurum programları</h3>{adimlar(v["adimlar"])}</div>
        {f'<div id="adimlar-sinav"><h3>Sınav programı</h3>{adimlar(v["adimlar_sinav"])}</div>' if sinav else ''}
      </div>
    </div>
  </section>
  <section class="band dark ku-son">
    <div class="wrap cta">
      <h2>Eksik gördüğünüz bir şey mi var?</h2>
      <p class="lead">Öneriniz ya da karşılaştığınız sorun sonraki sürümü geliştirmemize yardım eder.</p>
      <div class="row"><a class="btn primary" href="oneri.html">Öneri ya da sorun yazın</a></div>
    </div>
  </section>
</main>
<script>
{BETIK}
</script>'''


def kabuk(dosya, baslik, aciklama, icerik):
    """Baş, menü ve altbilgi ekip.html ile aynıdır."""
    s = (SITE / 'ekip.html').read_text(encoding='utf-8')
    s = re.sub(r'<title>.*?</title>', lambda _: f'<title>{baslik}</title>', s, count=1)
    s = re.sub(r'(<meta property="og:title" content=")[^"]*', lambda m: m[1] + baslik, s)
    s = re.sub(r'(<meta (?:name="description"|property="og:description") content=")[^"]*', lambda m: m[1] + aciklama, s)
    s = s.replace('neticeoptik.com/ekip.html"', f'neticeoptik.com/{dosya}"')
    s = re.sub(r'<main.*?</main>', lambda _: icerik, s, count=1, flags=re.S)
    (SITE / dosya).write_text(s, encoding='utf-8')


def main():
    v = json.loads((BURASI / 'surumler.json').read_text(encoding='utf-8'))
    istek = json.loads((BURASI / 'istekler.json').read_text(encoding='utf-8'))
    uyg = json.loads((BURASI / 'surumler-uygulama.json').read_text(encoding='utf-8'))['uygulamalar']
    kabuk('surumler.html', BASLIK, ACIKLAMA, ana(v, istek, uyg))
    print('surumler.html', len(uyg), 'uygulama,', len(v['programlar']), 'program,', len(istek), 'istek')


if __name__ == '__main__':
    main()
