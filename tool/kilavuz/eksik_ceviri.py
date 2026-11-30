"""Kılavuz çevirisinde eksik metinleri listeler ya da ekler.

python3 tool/kilavuz/eksik_ceviri.py liste <dil>          -> eksik Türkçe metinler (JSON listesi)
python3 tool/kilavuz/eksik_ceviri.py ekle <dil> <çeviri.json>  -> {"Türkçe": "çeviri"} ekler

Kısa düğme adları önce uygulamanın l10n/<dil>.json çevirisinden alınır; böylece
kılavuz ekran görüntüleriyle aynı adları kullanır. Artık kullanılmayan metinler silinir.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))
from icerik import BOLUMLER, SAYFALAR  # noqa: E402

KOK = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
SABIT = ['BÖLÜM', 'Kullanım kılavuzu', 'İpucu:', 'Sürüm', 'İletişim:', 'İçindekiler', 'Beş adımda ilk sınavınız',
         'Optik formu telefonla okuyun; puan, analiz, karne ve raporlar saniyeler içinde. '
         'Bu kılavuz, uygulamayı ilk açılıştan rapor almaya kadar adım adım anlatır.',
         'Öğrencileri\nekleyin', 'Sınavı\noluşturun', 'Formu\nyazdırın', 'Kâğıtları\nokutun', 'Raporu\nalın']


def gerekli():
    for _, a in BOLUMLER:
        yield a
    for s in SAYFALAR:
        yield s['baslik']
        giris, adimlar = s['giris'], s['adimlar']
        if 'adimlar_diger' in s:
            giris, adimlar = s['giris_diger'], s['adimlar_diger']
        yield giris
        for _, b, m in adimlar:
            yield b
            yield m
        if s.get('ipucu'):
            yield s['ipucu']
    yield from SABIT


def main():
    komut, dil = sys.argv[1], sys.argv[2]
    yol = os.path.join(os.path.dirname(__file__), 'ceviri', f'{dil}.json')
    out = json.load(open(yol, encoding='utf-8'))
    uyg = json.load(open(os.path.join(KOK, 'l10n', f'{dil}.json'), encoding='utf-8'))
    if komut == 'ekle':
        out.update(json.load(open(sys.argv[3], encoding='utf-8')))
    gerek = list(dict.fromkeys(gerekli()))
    eksik = []
    for k in gerek:
        if k not in out:
            if k in uyg:
                out[k] = uyg[k]
            else:
                eksik.append(k)
    if komut == 'liste':
        print(json.dumps(eksik, ensure_ascii=False, indent=1))
        return
    out = {k: v for k, v in out.items() if k in set(gerek)}
    json.dump(out, open(yol, 'w', encoding='utf-8'), ensure_ascii=False, indent=1, sort_keys=True)
    print(dil, len(out), 'metin', 'EKSİK:' if eksik else '', *eksik)


if __name__ == '__main__':
    main()
