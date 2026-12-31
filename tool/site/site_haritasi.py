"""Yayına giden sitenin (build/site) site haritasını ve robots.txt dosyasını yazar.

Kullanım: python3 tool/site/site_haritasi.py build/site
Her sayfa için Türkçe adres ve var olan dil karşılıkları (hreflang) yazılır; adresler
cevir.py'nin canonical bağlantılarıyla aynıdır. Yönetim paneli, öğrenci sonuç sayfası
ve doğrulama dosyaları haritaya girmez.
"""
import os, sys, datetime
from xml.sax.saxutils import escape

SITE = 'https://www.neticeoptik.com'
DISLA = {'sonuc.html', 'duello.html'}
ONCELIK = {'index.html': '1.0', 'netice.html': '0.9', 'sinav.html': '0.9', 'netice-kolluk.html': '0.9', 'berrak.html': '0.8',
           'indir.html': '0.8', 'masaustu.html': '0.8', 'fiyatlar.html': '0.8',
           'optik-okuyucu.html': '0.9', 'optik-form.html': '0.9', 'sinav-hazirlik.html': '0.9', 'rehber.html': '0.8'}


def adres(dil, sayfa):
    return SITE + ('/' if dil == 'tr' else f'/{dil}/') + ('' if sayfa == 'index.html' else sayfa)


def main(kok):
    sayfalar = sorted(f for f in os.listdir(kok)
                      if f.endswith('.html') and not f.startswith('google') and f not in DISLA)
    diller = sorted(d for d in os.listdir(kok)
                    if len(d) == 2 and os.path.isdir(os.path.join(kok, d)) and d.isalpha() and d not in ('tr',))
    bugun = datetime.date.today().isoformat()
    sat = ['<?xml version="1.0" encoding="UTF-8"?>',
           '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">']
    for sayfa in sayfalar:
        var = ['tr'] + [d for d in diller if os.path.exists(os.path.join(kok, d, sayfa))]
        alt = ''.join(f'<xhtml:link rel="alternate" hreflang="{d}" href="{escape(adres(d, sayfa))}"/>' for d in var)
        alt += f'<xhtml:link rel="alternate" hreflang="x-default" href="{escape(adres("tr", sayfa))}"/>'
        for d in var:
            sat.append(f'<url><loc>{escape(adres(d, sayfa))}</loc><lastmod>{bugun}</lastmod>'
                       f'<priority>{ONCELIK.get(sayfa, "0.6")}</priority>{alt}</url>')
    sat.append('</urlset>')
    with open(os.path.join(kok, 'sitemap.xml'), 'w', encoding='utf-8') as f:
        f.write('\n'.join(sat) + '\n')
    with open(os.path.join(kok, 'robots.txt'), 'w', encoding='utf-8') as f:
        f.write('User-agent: *\nAllow: /\nDisallow: /yonetim/\n\nSitemap: ' + SITE + '/sitemap.xml\n')
    print(f'site haritası: {len(sayfalar)} sayfa, {len(diller) + 1} dil')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'build/site')
