#!/usr/bin/env python3
"""Kolluk mevzuatının resmî metinlerini indirir (CI'da çalışır).

  python3 tool/mevzuat/metin_getir.py --liste tool/mevzuat/kolluk_liste.json --cikti out

Her kayıt için önce Adalet Bakanlığı mevzuat servisinde (bedesten.adalet.gov.tr,
mevzuat.gov.tr ile aynı veri) adla arar ve metni alır; olmazsa mevzuat.gov.tr
sayfasını dener. Çıktı: <cikti>/<id>.txt (düz metin) ve <cikti>/manifest.json
(künye: ad, no, tür, Resmî Gazete tarihi/sayısı, resmî bağlantı, uzunluk, hata).
Yalnız standart kütüphane.
"""
import argparse
import base64
import datetime
import html
import json
import os
import re
import sys
import time
import unicodedata
import urllib.error
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import izle  # noqa: E402  metin_cikar, getir

BEDESTEN = 'https://bedesten.adalet.gov.tr/mevzuat'
UA = izle.UA
TURLER = {
    'KANUN': ['KANUN'],
    'CB_KARARNAME': ['CB_KARARNAME'],
    'CB_YONETMELIK': ['CB_YONETMELIK', 'YONETMELIK'],
    'YONETMELIK': ['YONETMELIK', 'CB_YONETMELIK', 'KURUM_YONETMELIK'],
    'TUZUK': ['TUZUK'],
    'KHK': ['KHK'],
}


def post(yol, veri, zaman=60, deneme=3):
    govde = json.dumps(veri).encode()
    son = None
    for i in range(deneme):
        try:
            r = urllib.request.Request(BEDESTEN + yol, data=govde, method='POST', headers={
                'Content-Type': 'application/json; charset=utf-8',
                'Accept': 'application/json, text/plain, */*',
                'AdaletApplicationName': 'UyapMevzuat',
                'Origin': 'https://mevzuat.adalet.gov.tr',
                'Referer': 'https://mevzuat.adalet.gov.tr/',
                'User-Agent': UA,
            })
            with urllib.request.urlopen(r, timeout=zaman) as y:
                return json.loads(y.read().decode('utf-8'))
        except Exception as e:  # noqa: BLE001
            son = f'{type(e).__name__}: {e}'
            time.sleep(3 * (i + 1))
    raise RuntimeError(son)


def sade(s):
    s = (s or '').replace('İ', 'i').replace('I', 'ı')
    s = unicodedata.normalize('NFKC', s).casefold().replace('\u0307', '')
    s = s.replace('î', 'i').replace('â', 'a').replace('û', 'u')
    return re.sub(r'[^0-9a-zçğıöşü]+', ' ', s).strip()


def ara(ad, turler, sayfa=1):
    veri = {'data': {'pageSize': 20, 'pageNumber': sayfa, 'mevzuatAdi': ad,
                     'sortFields': ['RESMI_GAZETE_TARIHI'], 'sortDirection': 'desc'},
            'applicationName': 'UyapMevzuat', 'paging': True}
    if turler:
        veri['data']['mevzuatTurList'] = turler
    j = post('/searchDocuments', veri)
    d = j.get('data') or {}
    return d.get('mevzuatList') or [], j


def sec(adaylar, k):
    hedef = sade(k['ad'])
    no = (k.get('no') or '').strip()
    puanli = []
    for a in adaylar:
        ad = sade(a.get('mevzuatAdi', ''))
        p = 0
        if ad == hedef:
            p += 100
        elif hedef in ad or ad in hedef:
            p += 40 - min(30, abs(len(ad) - len(hedef)) // 3)
        if no and str(a.get('mevzuatNo', '')).strip() == no:
            p += 80
        if 'değişiklik' in a.get('mevzuatAdi', '').casefold():
            p -= 60
        puanli.append((p, a))
    puanli.sort(key=lambda x: -x[0])
    return puanli[0] if puanli and puanli[0][0] >= 40 else (None, None)


def icerik(mid):
    j = post('/getDocumentContent', {'data': {'documentType': 'MEVZUAT', 'id': str(mid)},
                                      'applicationName': 'UyapMevzuat'})
    d = j.get('data') or {}
    c = d.get('content') or ''
    mime = d.get('mimeType') or ''
    ham = base64.b64decode(c) if c else b''
    if 'html' in mime or ham[:200].lstrip().lower().startswith((b'<', b'\xef\xbb\xbf<')):
        metin = izle.metin_cikar(ham.decode('utf-8', 'replace'))
    else:
        metin = ham.decode('utf-8', 'replace')
    return metin, mime, len(ham)


def gov_dogrudan(k, url=''):
    # Servisin seçtiği kaydın resmî adresi (MevzuatNo/Tur/Tertip) varsa onu kullan:
    # yönetmelik, tüzük ve CB yönetmeliklerinde de çalışır.
    m = re.search(r'MevzuatNo=(\d+)&MevzuatTur=(\d+)&MevzuatTertip=(\d+)', url or '')
    if m:
        no, tur, tertipler = m.group(1), m.group(2), (int(m.group(3)),)
    elif k.get('no') and k.get('tur') == 'KANUN':
        no, tur, tertipler = k['no'], 1, (5, 3, 4, 2)
    else:
        return None, 'no yok'
    hata = ''
    for tertip in tertipler:
        kk = {'no': no, 'tur': tur, 'tertip': tertip}
        try:
            ok, metin, hata = izle.kanun_getir(kk, bekle=1.0)
        except Exception as e:  # noqa: BLE001
            ok, metin, hata = False, '', str(e)
        if ok and metin:
            return (metin, tertip), ''
    return None, hata


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument('--liste', required=True)
    ap.add_argument('--cikti', required=True)
    ap.add_argument('--yalniz', default='', help='virgülle kimlikler')
    a = ap.parse_args(argv)
    os.makedirs(a.cikti, exist_ok=True)
    liste = json.load(open(a.liste, encoding='utf-8'))['liste']
    if a.yalniz:
        s = set(a.yalniz.split(','))
        liste = [k for k in liste if k['id'] in s]
    manifest = {}
    probe_yazildi = False
    for k in liste:
        kayit = {'ad': k['ad'], 'grup': k.get('grup', ''), 'istenen_no': k.get('no', ''),
                 'tarih': datetime.date.today().isoformat()}
        try:
            if k.get('mid'):
                adaylar, ham = [{'mevzuatId': k['mid'], 'mevzuatAdi': k['ad']}], {}
            else:
                adaylar, ham = ara(k['ad'], [])
            if not adaylar:
                adaylar, ham = ara(k['ad'], [])
            if not probe_yazildi:
                json.dump(ham, open(os.path.join(a.cikti, '_probe.json'), 'w', encoding='utf-8'),
                          ensure_ascii=False, indent=1)
                probe_yazildi = True
            kayit['adaylar'] = [{x: c.get(x) for x in ('mevzuatId', 'mevzuatAdi', 'mevzuatNo',
                                                        'resmiGazeteTarihi', 'resmiGazeteSayisi',
                                                        'mevzuatTur', 'mevzuatTertip', 'url')}
                                for c in adaylar[:8]]
            p, secilen = (100, adaylar[0]) if k.get('mid') else sec(adaylar, k)
            if k.get('mid'):
                # Kimlikle alınan metnin künyesi (Resmî Gazete, resmî bağlantı) için adla da ara.
                try:
                    for x in ara(k['ad'], [])[0]:
                        if str(x.get('mevzuatId')) == str(k['mid']):
                            secilen = {**x, **secilen}
                            break
                except Exception:  # noqa: BLE001
                    pass
            if secilen:
                kayit['secilen'] = {x: secilen.get(x) for x in secilen if not isinstance(secilen.get(x), (list,))}
                kayit['puan'] = p
                metin, mime, boy = icerik(secilen['mevzuatId'])
                kayit.update(kaynak='bedesten', mime=mime, ham_boy=boy)
                if len(metin) > 300:
                    open(os.path.join(a.cikti, k['id'] + '.txt'), 'w', encoding='utf-8').write(metin)
                    kayit['uzunluk'] = len(metin)
        except Exception as e:  # noqa: BLE001
            kayit['hata_bedesten'] = f'{type(e).__name__}: {e}'
        if not kayit.get('uzunluk'):
            # Servis bazı metinlerde içerik vermiyor (404): mevzuat.gov.tr'den al.
            sonuc, hata = gov_dogrudan(k, (kayit.get('secilen') or {}).get('url') or '')
            if sonuc:
                metin, tertip = sonuc
                open(os.path.join(a.cikti, k['id'] + '.txt'), 'w', encoding='utf-8').write(metin)
                kayit.update(kaynak='mevzuat.gov.tr', tertip=tertip, uzunluk=len(metin))
            else:
                kayit['hata_gov'] = hata
        manifest[k['id']] = kayit
        print(k['id'], kayit.get('kaynak', '-'), kayit.get('uzunluk', 0),
              (kayit.get('secilen') or {}).get('mevzuatAdi', ''), kayit.get('hata_bedesten', ''), flush=True)
        time.sleep(1.0)
    json.dump(manifest, open(os.path.join(a.cikti, 'manifest.json'), 'w', encoding='utf-8'),
              ensure_ascii=False, indent=1)
    tamam = sum(1 for v in manifest.values() if v.get('uzunluk'))
    print(f'{tamam}/{len(manifest)} metin indirildi')


if __name__ == '__main__':
    main()
