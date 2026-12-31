"""Google AdSense kodunu sitedeki her HTML sayfasının <head> bölümüne koyar.

Kaynak sayfalarda (web-sitesi/*.html) kod zaten var; bu betik yayından önce
build/site altındaki tüm sayfaları (15 dil çevirileri, Akademi ve sonradan
üretilen sayfalar dahil) tarar, kodu olmayana ekler. Google doğrulama
dosyaları (google*.html) ve reklam yönetim paneli (yonetim/) atlanır.

Kullanım: python3 tool/site/adsense.py build/site
"""
import os
import sys

YAYINCI = 'ca-pub-1366926624731215'
KOD = ('<script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client='
       + YAYINCI + '" crossorigin="anonymous"></script>')

# Kurum sayfaları (kurumlar için bölüm) reklamsızdır.
KURUM = {'kurumlar.html', 'kitabe.html', 'kurum-yardim.html', 'surumler.html', 'oneri.html'}


def main(kok):
    eklenen = toplam = 0
    for d, _, dosyalar in os.walk(kok):
        # Reklam yönetim paneli (yonetim/) kendi sayfamızdır; Google reklamı konmaz.
        if os.path.relpath(d, kok).split(os.sep)[0] == 'yonetim':
            continue
        for ad in dosyalar:
            if not ad.endswith('.html') or ad.startswith('google') or ad in KURUM:
                continue
            yol = os.path.join(d, ad)
            s = open(yol, encoding='utf-8').read()
            if '</head>' not in s:
                continue
            toplam += 1
            if YAYINCI in s:
                continue
            s = s.replace('</head>', KOD + '\n</head>', 1)
            open(yol, 'w', encoding='utf-8').write(s)
            eklenen += 1
    print(f'AdSense: {toplam} sayfa, {eklenen} sayfaya eklendi.')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'build/site')
