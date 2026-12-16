#!/usr/bin/env python3
"""Tüm site sayfalarının altbilgisine "Diğer sitelerimiz" şeridini koyar.

Kullanım: python3 tool/site/diger_siteler.py web-sitesi
Şerit `<div class="wrap f-alt">` satırının hemen önüne girer; yeniden çalıştırınca
eskisini değiştirir (iki kez eklenmez). Site adları çevrilmez (translate="no"),
kısa açıklamalar yayında cevir.py ile 15 dile çevrilir.
Siteyi eklemek/çıkarmak için SITELER listesini düzenleyip betiği çalıştırın.
"""
import glob
import os
import re
import sys

SITELER = [
    # (adres, logo, ad, kısa açıklama)
    ('https://www.cooktatlihayat.com', 'img/diger/cooktatlihayat_yazi.png', 'Çook Tatlı Hayat',
     'Güncel haberler, ekonomi, borsa, sinema, gezi rehberi, yemek tarifleri'),
    ('https://www.sepetmix.com', 'img/diger/sepetmix_yazi.png', 'SepetMix',
     '200.000+ çeşit ürün, güvenli alışveriş'),
]

BAS, SON = '<!-- diger-siteler -->', '<!-- /diger-siteler -->'


def blok():
    kartlar = ''.join(
        f'<a class="f-site" href="{adres}/?utm_source=neticeoptik.com&amp;utm_medium=footer" target="_blank" rel="noopener">'
        f'<span class="f-site-logo"><img src="{logo}" alt="{ad}" translate="no" height="34" loading="lazy"></span>'
        f'<div class="f-site-acik">{acik}</div></a>'
        for adres, logo, ad, acik in SITELER)
    return (f'{BAS}<div class="wrap f-diger"><div class="f-baslik">Diğer sitelerimiz</div>'
            f'<div class="f-diger-liste">{kartlar}</div></div>{SON}\n  ')


def main(kok):
    yeni = blok()
    n = 0
    for yol in sorted(glob.glob(os.path.join(kok, '*.html'))):
        s = open(yol, encoding='utf-8').read()
        s2 = re.sub(re.escape(BAS) + r'.*?' + re.escape(SON) + r'\n\s*', '', s, flags=re.S)
        if '<div class="wrap f-alt">' not in s2:
            continue
        s2 = s2.replace('<div class="wrap f-alt">', yeni + '<div class="wrap f-alt">', 1)
        if s2 != s:
            open(yol, 'w', encoding='utf-8').write(s2)
            n += 1
    print(f'{n} sayfa güncellendi')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'web-sitesi')
