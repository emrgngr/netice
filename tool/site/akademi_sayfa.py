"""web-sitesi/akademi.html'i Netice Akademi senaryosundan (tool/video/akademi_tr.json) üretir.

python3 tool/site/akademi_sayfa.py

Her bölüm bir kart: video (video/tr/akademi_NN.mp4, site-akademi.yml hazırlar),
bölüm adı ve "bu bölümde" maddeleri. Bölüm adları ve maddeler sayfada
data-akademi-ad / data-akademi-liste ile işaretlenir; tool/site/cevir.py diğer
dillerde bunları o dilin senaryosundan (akademi_<dil>.json) doldurur, böylece
sitedeki adlar videodaki seslendirmeyle birebir aynı olur.
"""
import html
import json
import os
import re

KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SITE = os.path.join(KOK, 'web-sitesi')


def main():
    d = json.load(open(os.path.join(KOK, 'tool', 'video', 'akademi_tr.json'), encoding='utf-8'))
    bolumler = d['bolumler']
    sablon = open(os.path.join(SITE, 'ornek-raporlar.html'), encoding='utf-8').read()
    bas = sablon[:sablon.index('<main>')]
    son = sablon[sablon.index('</main>') + len('</main>'):]
    bas = re.sub(r'<title>.*?</title>', '<title>Netice Akademi: bölüm bölüm video eğitim · Netice</title>', bas)
    bas = re.sub(r'<meta name="description" content="[^"]*">',
                 '<meta name="description" content="Netice Akademi: uygulamayı ve bilgisayar programını baştan sona, '
                 f'{len(bolumler)} kısa bölümde, kendi dilinizde anlatan ücretsiz video eğitim. Kurulumdan optik okumaya, '
                 'raporlardan dönem sonuna ve yarışmaya kadar her adım.">', bas)
    bas = bas.replace(' aria-current="page"', '')
    bas = bas.replace('<a href="akademi.html">', '<a href="akademi.html" aria-current="page">', 1)

    e = html.escape
    kartlar = []
    for b in bolumler:
        no = int(b['no'])
        nn = f'{no:02d}'
        simge = b.get('simge') or 'start'
        if not os.path.exists(os.path.join(SITE, 'img', 'bolum', f'{simge}.png')):
            simge = 'start'
        maddeler = ''.join(f'<li>{e(m)}</li>' for m in b.get('ogrenecekler', []))
        kartlar.append(f'''      <article class="card ak-bolum" id="bolum-{no}">
        <div class="vframe"><video data-akademi="{nn}" controls playsinline preload="none" poster="video/tr/akademi_{nn}.jpg"><source src="video/tr/akademi_{nn}.mp4" type="video/mp4"></video></div>
        <div class="ak-ust"><img class="ikon" src="img/bolum/{simge}.png" alt="" width="44" height="44" aria-hidden="true"><span class="ak-no">Bölüm {no}</span></div>
        <h2 class="ak-ad" data-akademi-ad="{no}" translate="no">{e(b['ad'])}</h2>
        <ul class="ticks" data-akademi-liste="{no}" translate="no">{maddeler}</ul>
      </article>''')
    menu = ''.join(f'<a class="chip" href="#bolum-{int(b["no"])}" style="text-decoration:none">'
                   f'<span class="ak-chip-no">{int(b["no"])}</span><span data-akademi-ad="{int(b["no"])}" translate="no">{e(b["ad"])}</span></a>'
                   for b in bolumler)
    govde = f'''<main>
  <section class="band" style="padding-bottom:24px">
    <div class="wrap head" style="margin-bottom:0">
      <span class="eyebrow">Netice Akademi</span>
      <h1>Netice'yi baştan sona, bölüm bölüm izleyin</h1>
      <p class="lead">Telefondaki uygulamayı ve bilgisayar programını hiç bilmeyen biri için hazırlanmış ücretsiz video eğitim. {len(bolumler)} kısa bölümün her biri tek bir konuyu anlatır; istediğiniz bölümden başlayabilirsiniz. Videolar sayfanın dilinde seslendirilmiştir: dili değiştirdiğinizde videolar da o dilde açılır.</p>
      <div class="chips ak-menu" style="margin-top:8px">{menu}</div>
    </div>
  </section>

  <section class="band alt">
    <div class="wrap">
      <div class="ak-izgara">
{chr(10).join(kartlar)}
      </div>
      <div class="card" style="margin-top:28px;text-align:center;justify-items:center">
        <h2>Uygulamanın içinde de var</h2>
        <p>Aynı videolar Netice'de Video rehber bölümünde de durur. Bilgisayar programında internetsiz izlemek için paket olarak indirilebilir.</p>
        <div class="row" style="justify-content:center"><a class="btn primary" href="indir.html">Ücretsiz indir</a><a class="btn ghost" href="ornek-raporlar.html#kilavuz">Kullanım kılavuzu (PDF)</a></div>
      </div>
    </div>
  </section>
</main>'''
    open(os.path.join(SITE, 'akademi.html'), 'w', encoding='utf-8').write(bas + govde + son)
    print('web-sitesi/akademi.html', len(bolumler), 'bölüm')


if __name__ == '__main__':
    main()
