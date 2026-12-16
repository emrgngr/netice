#!/usr/bin/env python3
"""Netice Kolluk "Kolluk kütüphanesi" verisini resmî metinlerden üretir.

  python3 tool/mevzuat/metin_getir.py --liste tool/mevzuat/kolluk_liste.json --cikti /tmp/mt
  python3 tool/mevzuat/kutuphane.py --metin /tmp/mt [--ek <klasör>]

--ek: resmî veritabanında olmayan metinler (ör. genelge OCR'ları, <id>.txt).

Çıktı: sinav/assets/kolluk_kutuphane/kutuphane.json.gz (elle değiştirme; yeniden üret).
Her mevzuat: künye (ad, sayı, tür, grup, kabul, Resmî Gazete tarihi/sayısı, metnin
alındığı gün, resmî bağlantı), bölüm başlıkları ve maddeler (no, başlık, metin,
değişiklik dipnotları). Metin resmî metnin kendisidir; yalnız satır kırılmaları
düzeltilir. Arama dizini uygulamada açılışta kurulur (lib/core/kolluk_kutuphane.dart).
Yalnız standart kütüphane.
"""
import argparse
import datetime
import gzip
import json
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
LISTE = os.path.join(ROOT, 'tool', 'mevzuat', 'kolluk_liste.json')
KANUNLAR = os.path.join(ROOT, 'tool', 'mevzuat', 'kanunlar.json')
CIKTI = os.path.join(ROOT, 'sinav', 'assets', 'kolluk_kutuphane', 'kutuphane.json.gz')

MADDE = re.compile(
    r'^(?:(EK|Ek|ek)\s+)?(?:(GEÇİCİ|Geçici|geçici)\s+)?(?:MADDE|Madde|madde)\s+'
    r'(\d+(?:\s*/\s*[A-ZÇĞİÖŞÜa-zçğıöşü])?(?:\s*-\s*[A-ZÇĞİÖŞÜ])?)\s*(?:\[\d+\]\s*)*[-–—:]\s*',
    re.U)
# "Ek Madde 1 -", "Geçici Madde 2 -", "MADDE 25/A -"; eski kanunlarda "Madde 1 -".
YAPI = re.compile(
    r'^((?:BİRİNCİ|İKİNCİ|ÜÇÜNCÜ|DÖRDÜNCÜ|BEŞİNCİ|ALTINCI|YEDİNCİ|SEKİZİNCİ|DOKUZUNCU|ONUNCU|'
    r'ON|YİRMİ|OTUZ|KIRK|ELLİ|ALTMIŞ|YETMİŞ|SEKSEN|DOKSAN|BİR|İKİ|ÜÇ|DÖRT|BEŞ|ALTI|YEDİ|SEKİZ|DOKUZ|'
    r'Birinci|İkinci|Üçüncü|Dördüncü|Beşinci|Altıncı|Yedinci|Sekizinci|Dokuzuncu|Onuncu|EK|Ek|GEÇİCİ|Geçici|'
    r'\d+\s*(?:inci|ıncı|uncu|üncü|nci|ncı|ncu|ncü)?\.?|[IVXLC]+\.?)\s*)+'
    r'(KISIM|BÖLÜM|KİTAP|AYIRIM|FASIL|Kısım|Bölüm|Kitap|Ayırım|Fasıl)\b.*$'
    r'|^(KISIM|BÖLÜM|KİTAP|FASIL)\s*[-:–]?\s*([\dIVXLC]+|[A-ZÇĞİÖŞÜ])\b.{0,80}$', re.U)
KUNYE = re.compile(r'^(Kanun Numarası|Kabul Tarihi|Yayımlandığı|Yayımlandığı Düstur|Bakanlar Kurulu|Karar Sayısı|'
                   r'Karar Tarihi|Cumhurbaşkanlığı Kararnamesi|Resmî Gazete|Resmi Gazete|Yönetmeliğin Yayımlandığı|'
                   r'Kararname Numarası|Kararnamenin Yayımlandığı|Tertip|Sayı)\b', re.U)
# Genelgeler resmî veritabanında eksik ya da yanlış künyeli; Resmî Gazete'deki asılları
# (--ek klasöründeki metinler) kullanılır.
OZEL = {
    'km_genelge_bahis': {'kisa': 'Genelge 2025/18', 'rg': '2025-11-01', 'rgSayi': '33064', 'no': '2025/18',
                         'url': 'https://www.resmigazete.gov.tr/eskiler/2025/11/20251101.htm'},
    'km_genelge_akaryakit': {'kisa': 'Genelge 2021/22', 'rg': '2021-11-06', 'rgSayi': '31651', 'no': '2021/22',
                             'url': 'https://www.resmigazete.gov.tr/eskiler/2021/11/20211106.htm'},
    'km_mit': {'url': 'https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=2937&MevzuatTur=1&MevzuatTertip=5'},
    'km_genelge_vize': {'kisa': 'Genelge 2019/19', 'rg': '2019-09-18', 'rgSayi': '30892', 'no': '2019/19',
                        'url': 'https://www.resmigazete.gov.tr/eskiler/2019/09/20190918.htm'},
}
DIPNOT = re.compile(r'^\[(\d+)\]\s*(.*)$', re.S)
ISARET = re.compile(r'^(\(\d+\)|[a-zçğıöşü]{1,2}\)|\d+\)|\d+\.|[A-ZÇĞİÖŞÜ]\)|[IVX]+\s*[-–)]|-|•|\*)')
DIPREF = re.compile(r'\[\d+\]')
TARIH = re.compile(r'(\d{1,2})\s*/\s*(\d{1,2})\s*/\s*(\d{4})')


def paragraflar(txt):
    txt = txt.replace('\xa0', ' ').replace('\r', '').replace('﻿', '')
    out = []
    for p in re.split(r'\n\s*\n', txt):
        p = re.sub(r'\s+', ' ', p).strip()
        if p and p not in ('-', '_'):
            out.append(p)
    return out


def baslik_gibi(p):
    if len(p) > 140 or len(p) < 2:
        return False
    # Sonundaki dipnot işareti ("… bir kat artırılır.[41]") cümleyi başlık gibi göstermesin
    # (TCK m. 86/3'ün son cümlesi bu yüzden sonraki maddenin başlığına karışıyordu).
    p = re.sub(r'(\[\d+\])+$', '', p).rstrip()
    if p.endswith(('.', ';', ',')) and not YAPI.match(p):
        return False
    if p.endswith(':') and len(p) > 40:
        return False
    if KUNYE.match(p):
        return False
    if MADDE.match(p) or DIPNOT.match(p) or ISARET.match(p):
        return False
    if not (p[0].isupper() or p[0] in '“"'):
        return False
    if re.fullmatch(r'[\d\s.,/%-]+', p):
        return False
    return True


def tarih(s):
    m = TARIH.search(s or '')
    if not m:
        return None
    try:
        return datetime.date(int(m.group(3)), int(m.group(2)), int(m.group(1))).isoformat()
    except ValueError:
        return None


def ayristir(txt):
    ps = paragraflar(txt)
    # Dipnotlar: sondaki "[1] ..." ile başlayan blok.
    dip_bas = None
    for i in range(len(ps) - 1, -1, -1):
        if re.match(r'^\[1\]\s', ps[i]):
            dip_bas = i
            break
    dipnot = {}
    if dip_bas is not None:
        son = None
        for p in ps[dip_bas:]:
            m = DIPNOT.match(p)
            if m:
                son = m.group(1)
                dipnot[son] = m.group(2).strip()
            elif son:
                dipnot[son] += ' ' + p
        ps = ps[:dip_bas]

    basliklar = [i for i, p in enumerate(ps) if MADDE.match(p)]
    kunye = {}
    # Künye: ilk maddeden önceki "Kanun Numarası : 2559" türü satırlar.
    ilk = basliklar[0] if basliklar else len(ps)
    for i in range(min(ilk, 30)):
        p = ps[i]
        if p.startswith('Kanun Numarası') or p.startswith('Kararname Numarası'):
            m = re.search(r'(\d+)', p)
            if m:
                kunye['no'] = m.group(1)
        elif p.startswith('Kabul Tarihi'):
            kunye['kabul'] = tarih(p)
        elif 'Resmî Gazete' in p or 'Resmi Gazete' in p:
            if tarih(p):
                kunye.setdefault('rg', tarih(p))
                m = re.search(r'Sayı\s*:?\s*(\d+)', p)
                if m:
                    kunye.setdefault('rgSayi', m.group(1))

    # Her maddenin önündeki başlık bloğu (yapı başlıkları + madde başlığı).
    blok = {}
    for i in basliklar:
        j = i - 1
        while j >= 0 and i - j <= 8 and baslik_gibi(ps[j]) and not MADDE.match(ps[j]):
            j -= 1
        blok[i] = j + 1

    bolumler = []  # [başlık, düzey]
    maddeler = []
    giris = []
    bolum = -1
    genel_ref = []
    for k, i in enumerate(basliklar):
        bas = blok[i]
        if k == 0:
            for p in ps[:bas]:
                if not KUNYE.match(p):
                    giris.append(p)
            genel_ref = re.findall(r'\[(\d+)\]', ' '.join(ps[:i]))
        satirlar = [DIPREF.sub('', x).strip().rstrip(':').strip() for x in ps[bas:i]]
        if k == 0:
            # Belgenin adı gibi ilk satırlar madde başlığı değildir.
            yapi = next((x for x, s in enumerate(satirlar) if YAPI.match(s)), None)
            if yapi is not None:
                giris.extend(satirlar[:yapi])
                satirlar = satirlar[yapi:]
            elif len(satirlar) > 1:
                giris.extend(satirlar[:-1])
                satirlar = satirlar[-1:]
            if satirlar and len(satirlar) == 1 and satirlar[0].isupper() and len(satirlar[0]) > 25:
                giris.extend(satirlar)
                satirlar = []
        madde_baslik = ''
        x = 0
        while x < len(satirlar):
            s = satirlar[x]
            if YAPI.match(s):
                ad = s
                if x + 1 < len(satirlar) and not YAPI.match(satirlar[x + 1]) and (
                        x + 1 < len(satirlar) - 1 or satirlar[x + 1].isupper() or len(satirlar) - x > 2):
                    ad += ' · ' + satirlar[x + 1]
                    x += 1
                duzey = 0 if re.search(r'KISIM|KİTAP|Kısım|Kitap', s) else 1
                bolumler.append([ad, duzey])
                bolum = len(bolumler) - 1
            elif x == len(satirlar) - 1:
                madde_baslik = s
            else:
                # Yapı kelimesi olmayan üst başlık ("Genel Hükümler" gibi): bölüm say.
                if s.isupper() or (x + 1 < len(satirlar) - 1):
                    bolumler.append([s, 1])
                    bolum = len(bolumler) - 1
                else:
                    madde_baslik = (madde_baslik + ' ' + s).strip()
            x += 1
        son = basliklar[k + 1] if k + 1 < len(basliklar) else len(ps)
        bitis = blok[son] if son in blok else son
        m = MADDE.match(ps[i])
        no = re.sub(r'\s+', '', m.group(3))
        govde = [ps[i][m.end():].strip()] + ps[i + 1:bitis]
        govde = [g for g in govde if g]
        metin = '\n'.join(govde)
        tur = 1 if m.group(1) else (2 if m.group(2) else 0)
        refs = sorted({r for r in re.findall(r'\[(\d+)\]', ps[i - 1] if madde_baslik else '') + re.findall(r'\[(\d+)\]', metin)} & set(dipnot), key=int)
        kayit = {'n': no, 'b': madde_baslik, 'x': metin}
        if tur:
            kayit['k'] = tur
        if bolum >= 0:
            kayit['s'] = bolum
        if refs:
            kayit['d'] = [[int(r), dipnot[r]] for r in refs]
        if re.match(r'^\(?\s*(Mülga|İptal|Mülgâ)', metin, re.I):
            kayit['m'] = 1
        maddeler.append(kayit)
    if not basliklar:
        # Maddesiz metin (genelge): her paragraf ayrı birim, aranabilsin.
        govde = [p for p in ps if not KUNYE.match(p)]
        genel_ref = re.findall(r'\[(\d+)\]', ' '.join(ps))
        bas = 1 if govde and (govde[0].isupper() or len(govde[0]) < 120) else 0
        giris = govde[:bas]
        for n, p in enumerate(govde[bas:], 1):
            maddeler.append({'n': str(n), 'b': '', 'x': p, 'k': 3})
    kunye['dn'] = [[int(r), dipnot[r]] for r in sorted(set(genel_ref) & set(dipnot), key=int)]
    giris = [DIPREF.sub('', g).strip() for g in giris]
    return kunye, giris, bolumler, maddeler, dipnot


def main(argv=None):
    a = argparse.ArgumentParser()
    a.add_argument('--metin', required=True)
    a.add_argument('--ek', help="resmî veritabanında olmayan metinler (<id>.txt)")
    a.add_argument('--cikti', default=CIKTI)
    a = a.parse_args(argv)
    liste = json.load(open(LISTE, encoding='utf-8'))['liste']
    kanunlar = {k['id']: k for k in json.load(open(KANUNLAR, encoding='utf-8')).get('kanunlar', [])}
    manifest = {}
    mp = os.path.join(a.metin, 'manifest.json')
    if os.path.exists(mp):
        manifest = json.load(open(mp, encoding='utf-8'))
    out = []
    eksik = []
    for k in liste:
        yol = os.path.join(a.metin, k['id'] + '.txt')
        ek = os.path.join(a.ek, k['id'] + '.txt') if a.ek else None
        if ek and os.path.exists(ek) and (k['id'] in OZEL or not os.path.exists(yol)):
            yol = ek
        if not os.path.exists(yol):
            eksik.append(k['id'])
            continue
        txt = open(yol, encoding='utf-8').read()
        kunye, giris, bolumler, maddeler, dipnot = ayristir(txt)
        man = manifest.get(k['id'], {})
        sec = man.get('secilen') or {}
        kn = next((x for x in kanunlar.values() if k['id'] in x.get('konular', []) or (sec.get('mevzuatId') and x.get('mid') == sec.get('mevzuatId'))), {})
        url = sec.get('url') or k.get('url') or kn.get('url') or ''
        if not url and k.get('no') and k.get('tur') == 'KANUN':
            url = f"https://www.mevzuat.gov.tr/mevzuat?MevzuatNo={k['no']}&MevzuatTur=1&MevzuatTertip=5"
        rg = sec.get('resmiGazeteTarihi') or ''
        kayit = {
            'id': k['id'],
            'ad': k['ad'],
            'kisa': k.get('kisa') or kn.get('kisa') or '',
            'no': str(k.get('no') or kunye.get('no') or ''),
            'tur': k.get('tur', ''),
            'grup': k.get('grup', ''),
            'konu': k.get('konu') or k['id'],
            'kabul': kunye.get('kabul'),
            'rg': (rg[:10] if rg else None) or kunye.get('rg') or k.get('rg'),
            'rgSayi': str(sec.get('resmiGazeteSayisi') or kunye.get('rgSayi') or k.get('rgSayi') or ''),
            'gun': man.get('tarih', '')[:10] or k.get('gun') or datetime.date.today().isoformat(),
            'url': url,
            'g': giris,
            'dn': kunye.get('dn'),
            's': bolumler,
            'm': maddeler,
        }
        tn = re.search(r'MevzuatTur=(\d+)', url or '')
        if tn:
            kayit['tur'] = {'1': 'KANUN', '21': 'CB_YONETMELIK', '19': 'CB_KARARNAME', '4': 'KHK', '2': 'TUZUK'}.get(tn.group(1), 'YONETMELIK')
            n = re.search(r'MevzuatNo=(\d+)', url)
            if kayit['tur'] == 'KANUN' and n and not kayit.get('no'):
                kayit['no'] = n.group(1)
        if k['id'] in OZEL:
            kayit.update(OZEL[k['id']])
            if yol == ek:
                kayit['gun'] = datetime.date.fromtimestamp(os.path.getmtime(yol)).isoformat()
        kayit = {x: y for x, y in kayit.items() if y not in (None, '', [])}
        out.append(kayit)
    veri = {'surum': 1, 'uretildi': datetime.date.today().isoformat(), 'mevzuat': out}
    os.makedirs(os.path.dirname(a.cikti), exist_ok=True)
    ham = json.dumps(veri, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    with open(a.cikti, 'wb') as f:
        f.write(gzip.compress(ham, 9, mtime=0))
    madde = sum(len(x.get('m', [])) for x in out)
    print(f'{len(out)} mevzuat, {madde} madde, {len(ham)/1e6:.1f} MB metin → {os.path.getsize(a.cikti)/1e6:.1f} MB')
    if eksik:
        print('EKSİK:', ', '.join(eksik), file=sys.stderr)
    return 0


if __name__ == '__main__':
    sys.exit(main())
