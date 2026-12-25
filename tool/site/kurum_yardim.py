#!/usr/bin/env python3
"""Kurum programlarının (Netice Kitabe, Netice Künye) yardım sayfası: web-sitesi/kurum-yardim.html.

Kılavuz bağlantıları ve sıkça sorulan sorular tool/site/kurum_yardim/<dil>.json dosyalarından
yazılır. Dili sayfadaki düğmeler seçer (site.js); metinler elle çevrildiği için cevir.py bunlara
dokunmaz (translate="no").

Yeni dil: <dil>.json ekleyin, DILLER'e yazın.
Yeni kılavuz: PDF'yi web-sitesi/kilavuz-kurum/netice_<program>_kilavuzu_<dil>.pdf, kapağını
web-sitesi/img/kurum/kilavuz_<program>_<dil>.jpg olarak koyun. Kısa kılavuz varsa adı
netice_<program>_kisa_kilavuz_<dil>.pdf olur, kapak istemez. Sürüm değiştiyse SURUM'u güncelleyin.
Kullanım: python3 tool/site/kurum_yardim.py && python3 tool/site/menu.py web-sitesi
"""
import html
import json
import re
from pathlib import Path

DEPO = Path(__file__).resolve().parents[2]
SITE = DEPO / 'web-sitesi'
METIN = Path(__file__).resolve().parent / 'kurum_yardim'
DILLER = ['tr', 'en', 'fr', 'ar', 'az', 'ru', 'es', 'de', 'id', 'pt', 'zh', 'hi', 'ur', 'fa', 'uz']
PROGRAM = [('kitabe', 'Netice Kitabe'), ('kunye', 'Netice Künye')]
SURUM = {'kitabe': '2.6', 'kunye': '3.8'}
SAGDAN = {'ar', 'ur', 'fa'}
BASLIK = 'Netice Kitabe ve Netice Künye · Kılavuzlar ve sıkça sorulan sorular'
ACIKLAMA = ('Netice Kitabe ve Netice Künye kullanma kılavuzları (PDF) ve sıkça sorulan sorular: internetsiz '
            'çalışma, kayıtların yeri, kendi adınız ve logonuz, yedekleme, diller.')
e = html.escape


def pdf(program, dil):
    return SITE / 'kilavuz-kurum' / f'netice_{program}_kilavuzu_{dil}.pdf'


def kisa_pdf(program, dil):
    return SITE / 'kilavuz-kurum' / f'netice_{program}_kisa_kilavuz_{dil}.pdf'


def dugme(yol, ad, dil, ana):
    boy = max(1, round(yol.stat().st_size / 1e6))
    return (f'<a class="btn {"primary" if ana else "ghost"}" href="kilavuz-kurum/{yol.name}" target="_blank" rel="noopener">'
            f'<span lang="{dil}">{e(ad)}</span>&nbsp;<span dir="ltr">(PDF, {boy} MB)</span></a>')


def kap(dil, ic, sinif='yd-dil'):
    """Tek dildeki parça; Türkçe dışındakiler betik seçene kadar gizlidir."""
    yon = 'rtl' if dil in SAGDAN else 'ltr'
    gizli = '' if dil == 'tr' else ' hidden'
    return f'<div class="{sinif}" data-yd="{dil}" lang="{dil}" dir="{yon}"{gizli}>{ic}</div>'


def kilavuz(program, ad, dil, m, adlar):
    var = [d for d in DILLER if pdf(program, d).exists()]
    ilk = dil if dil in var else 'en'
    yol = f'kilavuz-kurum/{pdf(program, ilk).name}'
    if len(var) == len(DILLER):  # her dilde varsa yalnız seçilen dilinki gösterilir
        var = [dil]
    kisa = kisa_pdf(program, dil).exists()
    dugmeler = [dugme(pdf(program, d), adlar[d], d, d == ilk and (dil in var or not kisa))
                for d in sorted(var, key=lambda d: d != ilk)]
    if kisa:  # sayfanın dilinde ayrıntılı kılavuz yoksa kısa kılavuz öne geçer
        dugmeler.insert(1 if dil in var else 0, dugme(kisa_pdf(program, dil), m['kisa'], dil, dil not in var))
    metin_not = m['kisanotu'] if kisa else '' if dil in var else m['dilnotu']
    eksik = f'<p class="ku-not">{e(metin_not)}</p>' if metin_not else ''
    return (f'<div class="kilavuz-kart"><a class="kapak" href="{yol}" target="_blank" rel="noopener">'
            f'<img src="img/kurum/kilavuz_{program}_{ilk}.jpg" alt="{ad}: {e(m["kilavuz"])}" width="513" height="725" loading="lazy"></a>'
            f'<div class="stack"><h2>{ad}: {e(m["kilavuz"])}</h2><p class="lead">{e(m[program])}</p>'
            f'<p class="muted">{e(m["surum"])} {SURUM[program]}</p><div class="row">{"".join(dugmeler)}</div>{eksik}</div></div>')


def sorular(program, ad, m):
    ic = ''.join(f'<details><summary>{e(s)}</summary><p>{e(y)}</p></details>' for s, y in m[program + '_sss'])
    return f'<h3 class="faq-baslik">{ad}: {e(m["sss"])}</h3><div class="faq">{ic}</div>'


def ana(metin):
    adlar = {d: metin[d]['ad'] for d in DILLER}
    chip = ''.join(f'<button type="button" class="chip" data-yd-sec="{d}" lang="{d}" aria-pressed="{str(d == "tr").lower()}">'
                   f'{e(adlar[d])}</button>' for d in DILLER)
    ust = '\n        '.join(kap(d, f'<h1>{e(metin[d]["baslik"])}</h1><p class="lead">{e(metin[d]["giris"])}</p>') for d in DILLER)
    bolum = ''
    for i, (p, ad) in enumerate(PROGRAM):
        ic = '\n      '.join(kap(d, kilavuz(p, ad, d, metin[d], adlar) + sorular(p, ad, metin[d])) for d in DILLER)
        bolum += (f'\n  <section class="band{" alt" if i % 2 == 0 else ""}" id="{p}">\n    <div class="wrap" translate="no">\n      {ic}\n'
                  f'    </div>\n  </section>\n')
    son = '\n      '.join(kap(d, f'<h2>{e(metin[d]["yaz"])}</h2>', 'yd-dil yd-son') for d in DILLER)
    return f'''<main class="kurum yardim">
  <section class="band yd-ust">
    <div class="wrap" translate="no">
      <div class="head">
        {ust}
      </div>
      <div class="chips yd-secim" role="group" aria-label="Türkçe, English, Français, العربية">{chip}</div>
      <nav class="row yd-git" aria-label="Netice"><a class="btn ghost" href="#kitabe"><img src="img/kurum/kitabe_simge.png" alt="" width="28" height="28">Netice Kitabe</a><a class="btn ghost" href="#kunye"><img src="img/kurum/kunye_simge.png" alt="" width="28" height="28">Netice Künye</a></nav>
    </div>
  </section>
{bolum}
  <section class="band dark ku-son">
    <div class="wrap cta" translate="no">
      {son}
      <div class="row"><a class="btn primary" href="mailto:info@neticeoptik.com?subject=Netice%20Kitabe%20%2F%20Netice%20K%C3%BCnye">info@neticeoptik.com</a><a class="btn ghost" href="https://wa.me/905558259585" target="_blank" rel="noopener">WhatsApp</a></div>
    </div>
  </section>
</main>'''


def main():
    metin = {d: json.loads((METIN / f'{d}.json').read_text(encoding='utf-8')) for d in DILLER}
    # Baş, menü ve altbilgi kitabe.html ile aynıdır.
    s = (SITE / 'kitabe.html').read_text(encoding='utf-8')
    s = re.sub(r'<title>.*?</title>', f'<title>{BASLIK}</title>', s, count=1)
    s = re.sub(r'(<meta property="og:title" content=")[^"]*', lambda m: m[1] + BASLIK, s)
    s = re.sub(r'(<meta (?:name="description"|property="og:description") content=")[^"]*', lambda m: m[1] + ACIKLAMA, s)
    s = s.replace('neticeoptik.com/kitabe.html"', 'neticeoptik.com/kurum-yardim.html"')
    s = re.sub(r'<main.*?</main>', lambda _: ana(metin), s, count=1, flags=re.S)
    (SITE / 'kurum-yardim.html').write_text(s, encoding='utf-8')
    print('kurum-yardim.html', len(DILLER), 'dil')


if __name__ == '__main__':
    main()
