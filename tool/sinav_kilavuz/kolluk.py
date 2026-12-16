"""Netice Kolluk kılavuzu: kilavuz_tr.json'daki 'kolluk' yapısını tam bölüm listesine çevirir.

'ref' ile Netice Sınav kılavuzundaki bölüm, konu ya da SSS aynen alınır; böylece çevirileri de
(sinav/assets/l10n) hazır gelir. Yalnız Netice Kolluk'a özgü metinler yeni çeviri ister.
"""
import copy


def cozumle(veri):
    """{'bolumler': [...], 'sss': [...]} döndürür (Netice Sınav kılavuzuyla aynı biçim)."""
    k = veri['kolluk']
    bolum = {b['id']: b for b in veri['bolumler']}
    konu = {}
    for b in veri['bolumler']:
        for x in b['konular']:
            konu.setdefault(x['baslik'], x)
    sss = {f['s']: f for f in veri['sss']}

    def konu_al(x):
        if 'ref' in x:
            if x['ref'] not in konu:
                raise SystemExit(f'kolluk kılavuzu: konu bulunamadı: {x["ref"]}')
            return copy.deepcopy(konu[x['ref']])
        return copy.deepcopy(x)

    bolumler = []
    for b in k['bolumler']:
        if 'ref' in b:
            if b['ref'] not in bolum:
                raise SystemExit(f'kolluk kılavuzu: bölüm bulunamadı: {b["ref"]}')
            y = copy.deepcopy(bolum[b['ref']])
            for a in ('baslik', 'giris', 'simge', 'video'):
                if a in b:
                    y[a] = b[a]
            cikar = set(b.get('cikar', []))
            eksik = cikar - {x['baslik'] for x in y['konular']}
            if eksik:
                raise SystemExit(f'kolluk kılavuzu: çıkarılacak konu yok: {sorted(eksik)}')
            y['konular'] = [konu_al(x) for x in b.get('basa', [])] + [x for x in y['konular'] if x['baslik'] not in cikar]
        else:
            y = copy.deepcopy(b)
            y['konular'] = [konu_al(x) for x in b['konular']]
        bolumler.append(y)
    s = []
    for f in k['sss']:
        if 'ref' in f:
            if f['ref'] not in sss:
                raise SystemExit(f'kolluk kılavuzu: SSS bulunamadı: {f["ref"]}')
            s.append(copy.deepcopy(sss[f['ref']]))
        else:
            s.append(copy.deepcopy(f))
    return {'bolumler': bolumler, 'sss': s}


def ekran_adlari(e):
    """'kolluk:tel_03_akademi|tel_96_netice_kolluk' -> ('tel_03_akademi', 'tel_96_netice_kolluk')."""
    if not e or not e.startswith('kolluk:'):
        return None, e
    a, _, b = e[len('kolluk:'):].partition('|')
    return a, (b or None)
