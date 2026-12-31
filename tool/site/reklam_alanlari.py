"""Uygulamalardaki reklam alanlarını Reklam Merkezi için web-sitesi/yonetim/alanlar.js'ye yazar.

Kaynak tek yerdedir: lib/core/ads.dart (Netice), sinav/lib/ads/ads.dart (Netice Sınav, Netice Kolluk)
ve berrak/lib/ads/ads.dart (Netice Berrak) içindeki AdPage ve AdPlacement listeleri. Uygulamaya yeni alan eklenince çalıştırın:

    python3 tool/site/reklam_alanlari.py            # dosyayı yazar
    python3 tool/site/reklam_alanlari.py --denetle  # dosya güncel mi (değilse hata verir)
"""
import json
import re
import sys
from pathlib import Path

KOK = Path(__file__).resolve().parents[2]
CIKTI = KOK / 'web-sitesi/yonetim/alanlar.js'
KAYNAK = {'netice': 'lib/core/ads.dart', 'sinav': 'sinav/lib/ads/ads.dart', 'berrak': 'berrak/lib/ads/ads.dart'}
BICIM = {'banner': 'serit', 'card': 'kart', 'fullscreen': 'tam_ekran', 'native': 'hap_kart'}
METIN = r"'((?:[^'\\]|\\.)*)'"


def coz(s):
    return re.sub(r'\\(.)', r'\1', s)


def oku(yol):
    kod = (KOK / yol).read_text(encoding='utf-8')
    enum = re.search(r'enum AdPage \{(.*?)final String key;', kod, re.S).group(1)
    sayfalar = {m[1]: coz(m[2]) for m in re.finditer(r"^\s*(\w+)\(" + METIN + r",\s*" + METIN + r"\)", enum, re.M)}
    desen = re.compile(r'AdPlacement\(\s*(\d+),\s*AdPage\.(\w+),\s*AdFormat\.(\w+),\s*' + METIN + r',\s*' + METIN + r',\s*[\d.]+,?\s*\)')
    alanlar = []
    for m in desen.finditer(kod):
        b = BICIM[m[3]]
        alanlar.append({'id': f'{sayfalar[m[2]]}/{b}', 'sayfa': sayfalar[m[2]], 'bicim': b, 'ad': coz(m[4]), 'aciklama': coz(m[5])})
    beklenen = len(re.findall(r'AdPlacement\(\s*\d+,', kod))
    if not alanlar or len(alanlar) != beklenen:
        sys.exit(f'{yol}: {beklenen} alandan {len(alanlar)} tanesi okunabildi')
    return alanlar


def main():
    veri = {k: oku(v) for k, v in KAYNAK.items()}
    metin = ('/* Kendiliğinden üretilir: python3 tool/site/reklam_alanlari.py. Elle değiştirmeyin. */\n'
             'globalThis.ReklamAlanlari = ' + json.dumps(veri, ensure_ascii=False, indent=1) + ';\n')
    if '--denetle' in sys.argv:
        if not CIKTI.exists() or CIKTI.read_text(encoding='utf-8') != metin:
            sys.exit('web-sitesi/yonetim/alanlar.js güncel değil: python3 tool/site/reklam_alanlari.py')
    else:
        CIKTI.write_text(metin, encoding='utf-8')
    print(', '.join(f'{k}: {len(v)} alan' for k, v in veri.items()))


main()
