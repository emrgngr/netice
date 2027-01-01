"""Sitenin kendi reklam alanları betiğini (web-sitesi/reklam.js) her sayfaya ekler.

Yayından önce build/site altındaki tüm sayfalar (15 dil çevirileri dahil) taranır;
betiği olmayan sayfanın <head> bölümüne `<script src="/reklam.js" defer>` konur.
Reklamın hangi sayfada, nerede çıkacağına reklam.js ve yönetim paneli karar verir.
Atlananlar: yönetim paneli (yonetim/), öğrenci sonuç sayfası (sonuc.html),
Google doğrulama dosyaları (google*.html).

Kullanım: python3 tool/site/site_reklam.py build/site
"""
import os
import sys

KOD = '<script src="/reklam.js?v=4" defer></script>'

# Kurum sayfaları (kurumlar için bölüm) reklamsızdır.
KURUM = {'kurumlar.html', 'kitabe.html', 'kurum-yardim.html', 'surumler.html', 'oneri.html'}


def main(kok):
    eklenen = toplam = 0
    for d, _, dosyalar in os.walk(kok):
        if os.path.relpath(d, kok).split(os.sep)[0] == 'yonetim':
            continue
        for ad in dosyalar:
            if not ad.endswith('.html') or ad.startswith('google') or ad == 'sonuc.html' or ad in KURUM:
                continue
            yol = os.path.join(d, ad)
            s = open(yol, encoding='utf-8').read()
            if '</head>' not in s:
                continue
            toplam += 1
            if '/reklam.js' in s:
                continue
            s = s.replace('</head>', KOD + '\n</head>', 1)
            open(yol, 'w', encoding='utf-8').write(s)
            eklenen += 1
    print(f'Site reklam alanları: {toplam} sayfa, {eklenen} sayfaya eklendi.')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'build/site')
