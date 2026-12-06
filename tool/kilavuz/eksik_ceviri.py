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
        if s.get('diller') == ['tr']:
            continue  # yalnız Türkçe sayfa: çeviri gerekmez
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
    # kilavuz_pdf.py'de doğrudan T('...') ile çevrilen metinler (kapak, alt bilgi, içindekiler...).
    import ast
    agac = ast.parse(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'kilavuz_pdf.py'), encoding='utf-8').read())
    for n in ast.walk(agac):
        if (isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id == 'T' and n.args
                and isinstance(n.args[0], ast.Constant) and isinstance(n.args[0].value, str)):
            yield n.args[0].value
    # Döngüyle çevrilenler: arka kapak kartları ve özellik etiketleri. kilavuz_pdf içe aktarılmaz
    # (reportlab ve build/ ekran görüntüleri gerekir); liste kaynaktan okunur.
    for n in agac.body:
        if isinstance(n, ast.Assign) and any(getattr(t, 'id', '') == 'ARKA_KARTLAR' for t in n.targets):
            for _, baslik, metin in ast.literal_eval(n.value):
                yield baslik
                yield metin
    yield from ('Telefonla optik okuma', 'Otomatik analiz ve karne', 'İnternetsiz çalışır', 'Kayıt gerekmez')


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
