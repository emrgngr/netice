#!/usr/bin/env python3
"""Tüm site sayfalarının altbilgisine "Diğer sitelerimiz" alanını koyar.

Kullanım: python3 tool/site/diger_siteler.py web-sitesi
Bilgiler web-sitesi/diger-siteler.json dosyasından gelir (uygulamalar da aynı
dosyayı okur). Her site bir kart: solda en çok 10 görselli slider (oran 16:9 ya da 5:1 şerit;
şerit kartı tüm genişliği kaplar), sağda logo,
adres, kısa tanıtım, maddeler ve "Siteyi ziyaret et" düğmesi. Slider'ı
site.js çalıştırır (kendiliğinden geçiş, noktalar, oklar, kaydırma).

Alan `<div class="wrap f-alt">` satırının hemen önüne girer; yeniden
çalıştırınca eskisini değiştirir (iki kez eklenmez). Site adları ve adresler
çevrilmez (translate="no"); açıklamalar yayında cevir.py ile 15 dile çevrilir.
"""
import glob
import html
import json
import os
import re
import shutil
import sys

BAS, SON = '<!-- diger-siteler -->', '<!-- /diger-siteler -->'
EN_COK_GORSEL = 10  # aynı anda slider'da dönen (JSON 'gosterilen'); havuz sınırsız


def oku(kok):
    with open(os.path.join(kok, 'diger-siteler.json'), encoding='utf-8') as f:
        return json.load(f)['siteler']


def _e(s):
    return html.escape(str(s), quote=True)


def _utm(adres, kimlik):
    ayrac = '&' if '?' in adres else '?'
    return f'{adres}{ayrac}utm_source=neticeoptik.com&utm_medium=footer&utm_campaign=diger_{kimlik}'


def kart(s):
    kimlik, ad, adres = s['kimlik'], s['ad'], s['adres'].rstrip('/')
    git = _utm(adres + '/', kimlik)
    alan_adi = re.sub(r'^https?://', '', adres)
    havuz = s.get('gorseller', [])
    gosterilen = int(s.get('gosterilen') or EN_COK_GORSEL)
    gorseller = havuz[:gosterilen]
    # Görsellerin en/boy oranı: "16:9" (varsayılan) ya da şerit "5:1" (1200×240).
    oen, oboy = (int(x) for x in str(s.get('oran') or '16:9').split(':'))
    genis = oen / oboy > 2.2
    ig, iy = (1200, 1200 * oboy // oen)
    slaytlar = ''.join(
        f'<a class="ds-slayt" href="{_e(_utm(g.get("baglanti") or adres + "/", kimlik))}" target="_blank" rel="noopener"'
        f' aria-label="{_e(ad)} {i + 1}/{len(gorseller)}" tabindex="{0 if i == 0 else -1}">'
        f'<img src="{_e(g["src"])}" alt="{_e(g.get("alt") or ad)}" width="{ig}" height="{iy}"'
        f' loading="lazy" decoding="async" translate="no"></a>'
        for i, g in enumerate(gorseller))
    if not slaytlar:
        # Görsel yoksa: logolu yer tutucu (alan boş görünmesin).
        slaytlar = (f'<a class="ds-slayt ds-bos" href="{_e(git)}" target="_blank" rel="noopener">'
                    f'<img src="{_e(s["logo"])}" alt="{_e(ad)}" loading="lazy" translate="no"></a>')
    noktalar = ''
    oklar = ''
    if len(gorseller) > 1:
        noktalar = '<div class="ds-noktalar" role="tablist">' + ''.join(
            f'<button type="button" class="ds-nokta{" etkin" if i == 0 else ""}" aria-label="{i + 1}"></button>'
            for i in range(len(gorseller))) + '</div>'
        oklar = ('<button type="button" class="ds-ok ds-geri" aria-label="Önceki">‹</button>'
                 '<button type="button" class="ds-ok ds-ileri" aria-label="Sonraki">›</button>')
    # Havuz gösterilenden büyükse site.js her ziyarette rastgele seçer.
    havuz_attr = ''
    if len(havuz) > len(gorseller):
        liste = [[g['src'], _utm(g.get('baglanti') or adres + '/', kimlik)] for g in havuz]
        havuz_attr = f' data-havuz="{_e(json.dumps(liste, ensure_ascii=False, separators=(",", ":")))}"'
    maddeler = ''.join(f'<li>{_e(m)}</li>' for m in s.get('maddeler', []))
    return (
        f'<div class="ds-kart{" ds-genis" if genis else ""}" style="--ds-renk:{_e(s.get("renk", "#D4A63C"))};--ds-oran:{oen} / {oboy}">'
        f'<div class="ds-slider" aria-roledescription="carousel" aria-label="{_e(ad)}"{havuz_attr}>'
        f'<div class="ds-iz">{slaytlar}</div>{oklar}{noktalar}</div>'
        f'<div class="ds-bilgi">'
        f'<a class="ds-ust" href="{_e(git)}" target="_blank" rel="noopener">'
        f'<span class="ds-logo"><img src="{_e(s["logo"])}" alt="{_e(ad)}" height="30" loading="lazy" translate="no"></span>'
        f'<span class="ds-ad"><b translate="no">{_e(ad)}</b><small translate="no">{_e(alan_adi)}</small></span></a>'
        f'<p class="ds-acik">{_e(s.get("aciklama", ""))}</p>'
        f'<ul class="ds-maddeler">{maddeler}</ul>'
        f'<a class="ds-git" href="{_e(git)}" target="_blank" rel="noopener">Siteyi ziyaret et</a>'
        f'</div></div>')


def blok(siteler):
    kartlar = ''.join(kart(s) for s in siteler)
    return (f'{BAS}<div class="wrap f-diger"><div class="f-baslik">Diğer sitelerimiz</div>'
            f'<div class="f-diger-liste">{kartlar}</div></div>{SON}\n  ')


def main(kok):
    yeni = blok(oku(kok))
    n = 0
    for yol in sorted(glob.glob(os.path.join(kok, '*.html'))):
        if os.path.basename(yol) in ('kurumlar.html', 'kitabe.html', 'kurum-yardim.html', 'surumler.html', 'oneri.html'):  # kurum sayfalarında gösterilmez
            continue
        s = open(yol, encoding='utf-8').read()
        s2 = re.sub(re.escape(BAS) + r'.*?' + re.escape(SON) + r'\n\s*', '', s, flags=re.S)
        if '<div class="wrap f-alt">' not in s2:
            continue
        s2 = s2.replace('<div class="wrap f-alt">', yeni + '<div class="wrap f-alt">', 1)
        if s2 != s:
            open(yol, 'w', encoding='utf-8').write(s2)
            n += 1
    print(f'{n} sayfa güncellendi')
    uygulamalara_kopyala(kok)


def uygulamalara_kopyala(kok):
    """Uygulamaların internetsiz yedeği: JSON + logolar + her sitenin ilk 'gosterilen'
    (10) görseli assets/diger_siteler/ (Netice) ve sinav/assets/diger_siteler/ (Sınav,
    Kolluk). Gömülü JSON yalnız bu görselleri listeler; tüm havuzu uygulamalar
    siteden indirir."""
    depo = os.path.dirname(os.path.abspath(kok))
    with open(os.path.join(kok, 'diger-siteler.json'), encoding='utf-8') as f:
        veri = json.load(f)
    dosyalar = []
    for s in veri['siteler']:
        dosyalar.append(os.path.join(kok, s['logo']))
        s['gorseller'] = s.get('gorseller', [])[:int(s.get('gosterilen') or EN_COK_GORSEL)]
        dosyalar += [os.path.join(kok, g['src']) for g in s['gorseller']]
    metin = json.dumps(veri, ensure_ascii=False, indent=2) + '\n'
    for hedef in ('assets/diger_siteler', 'sinav/assets/diger_siteler'):
        h = os.path.join(depo, hedef)
        if not os.path.isdir(os.path.dirname(h)):
            continue
        os.makedirs(h, exist_ok=True)
        istenen = {os.path.basename(d) for d in dosyalar} | {'diger-siteler.json'}
        for eski in os.listdir(h):
            if eski not in istenen:
                os.remove(os.path.join(h, eski))
        for d in dosyalar:
            if os.path.exists(d):
                shutil.copy2(d, os.path.join(h, os.path.basename(d)))
        with open(os.path.join(h, 'diger-siteler.json'), 'w', encoding='utf-8') as f:
            f.write(metin)
        print(f'{hedef}: {len(istenen)} dosya')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'web-sitesi')
