#!/usr/bin/env python3
"""Mevzuat değişikliğini kendiliğinden bulur ve uygulamalara duyurur.

İzlenenler: Kolluk kütüphanesindeki bütün metinler (kolluk_liste.json), Netice
Sınav'ın dayandığı mevzuat (kanunlar.json) ve Netice'nin eğitim mevzuatı
(netice_liste.json).

  python3 tool/mevzuat/otomatik.py --d d [--ozet "$GITHUB_STEP_SUMMARY"] [--issue-ac]
  python3 tool/mevzuat/otomatik.py --d d --birlestir     # yalnız duyuru listesini kur

d: reklamlar dalının kopyası. Yazılanlar:
  surum/mevzuat_metin/<id>.json   değişen (ya da kütüphanede olmayan) metnin son hâli
  surum/mevzuat_metin/dizin.json  uygulamanın kütüphaneyi tazelemesi için {id: gün}
  surum/mevzuat_otomatik.json     kendiliğinden üretilen duyurular
  surum/mevzuat_degisiklik.json   uygulamaların okuduğu liste (elle + kendiliğinden)
  surum/mevzuat_izleme.json       "son kontrol" ve "değişti" bilgisi

Duyurudaki "önce" ve "şimdi" resmî metnin kendi cümleleridir; yapay zekâ
kullanılmaz. Yanlış haber gitmesin diye:
  - dipnot numarası, noktalama ve boşluk farkı değişiklik sayılmaz;
  - iki resmî kaynaktan (Adalet Bakanlığı servisi, mevzuat.gov.tr) yenisi alınır,
    elimizdekinden eski metin yok sayılır;
  - fark ikinci bir indirmede de aynen görülmelidir;
  - metnin büyük bölümü birden değişmiş ya da kaybolmuşsa duyurulmaz, issue açılır.
Yalnız standart kütüphane kullanır.
"""
import argparse
import concurrent.futures
import datetime
import difflib
import gzip
import json
import os
import re
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import izle  # noqa: E402
import kutuphane  # noqa: E402

KOK = os.path.dirname(os.path.abspath(__file__))
SINAV = os.path.join(KOK, '..', '..', 'sinav')
EL_LISTESI = os.path.join(SINAV, 'assets', 'mevzuat_degisiklik', 'degisiklikler.json')
EN_COK_KAYIT = 60
SAKLA_GUN = 365
EN_COK_MADDE = 25
EN_UZUN = 1500


# --- izlenecekler ----------------------------------------------------------

def _oku(yol, yoksa=None):
    try:
        with open(yol, encoding='utf-8') as f:
            return json.load(f)
    except FileNotFoundError:
        return yoksa


def _yaz(yol, veri, girinti=None):
    os.makedirs(os.path.dirname(os.path.abspath(yol)), exist_ok=True)
    with open(yol, 'w', encoding='utf-8') as f:
        json.dump(veri, f, ensure_ascii=False, indent=girinti, separators=None if girinti else (',', ':'))
        f.write('\n')


def konu_kimlikleri():
    """Uygulamada gerçekten bulunan konu kimlikleri."""
    dizin = os.path.join(SINAV, 'lib', 'content')
    out = set()
    for ad in os.listdir(dizin):
        if ad.endswith('.g.dart'):
            with open(os.path.join(dizin, ad), encoding='utf-8') as f:
                out |= set(re.findall(r"^\s*Topic\(id: '(\w+)'", f.read(), re.M))
    return out


def izlenecekler():
    """[{id, ad, kisa, no, tur, tertip, mid, url, kut, konular, uygulamalar, izle}].
    Aynı metin birden çok listede varsa tek kayıttır."""
    with gzip.open(kutuphane.CIKTI) as f:
        kut = {m['id']: m for m in json.loads(f.read())['mevzuat']}
    liste = {k['id']: k for k in _oku(kutuphane.LISTE)['liste']}
    out, yer = [], {}
    for id_, m in kut.items():
        e = re.search(r'MevzuatNo=(\d+)&MevzuatTur=(\d+)&MevzuatTertip=(\d+)', m.get('url') or '')
        if not e:  # genelgeler: sonradan değişmez, resmî metni taranmış sayfadır
            continue
        k = {'id': id_, 'ad': m['ad'], 'kisa': m.get('kisa', ''), 'no': int(e[1]), 'tur': int(e[2]), 'tertip': int(e[3]),
             'mid': liste.get(id_, {}).get('mid'), 'kut': m, 'konular': {m.get('konu') or id_, id_}, 'uygulamalar': {'kolluk'}, 'izle': []}
        out.append(k)
        yer[k['no'], k['tur']] = k

    def ekle(x, uygulama, onek=''):
        k = yer.get((x['no'], x['tur']))
        if k is None:
            k = {'id': onek + x['id'], 'ad': x['ad'], 'kisa': x.get('kisa', ''), 'no': x['no'], 'tur': x['tur'], 'tertip': x['tertip'],
                 'mid': x.get('mid'), 'kut': None, 'konular': set(), 'uygulamalar': set(), 'izle': []}
            out.append(k)
            yer[k['no'], k['tur']] = k
        k['mid'] = k['mid'] or x.get('mid')
        k['kisa'] = k['kisa'] or x.get('kisa', '')
        k['uygulamalar'].add(uygulama)
        return k

    for x in izle.kanunlari_oku():
        k = ekle(x, 'sinav', 'snv_')
        k['konular'] |= set(x.get('konular', []))
        k['izle'].append(x)
    net = _oku(os.path.join(KOK, 'netice_liste.json'))
    for x in net['liste']:
        ekle(x, 'netice')
    for a in net['ayrica']:
        no, tur = map(int, a.split('/'))
        yer[no, tur]['uygulamalar'].add('netice')
    var = konu_kimlikleri()
    for k in out:
        k['konular'] &= var
        # Uygulamada konusu yoksa Netice Sınav'da kimseyi ilgilendirmez.
        if not k['konular']:
            k['uygulamalar'].discard('sinav')
    return out


# --- karşılaştırma ---------------------------------------------------------

# Sayfa ve dipnot numaraları: "[49]" ya da biçimi bozulmuş "(…)44", "yararlandırılmayan,50", "geçirilir. 116".
_DIP = [re.compile(r'\[\d+\]'),
        re.compile(r'^\s*\d{1,4}(?:-\d{1,2})?\s*$', re.M),  # taranmış metinde sayfa numarası
        re.compile(r'(?<=\.)\(\d{1,2}\)\s*$', re.M),  # "yürütür.(1)"
        re.compile(r'(?<=\))\s?\d{1,3}(?=\s|$)', re.M),
        re.compile(r'(?<=[^\W\d_][.,;:])\s?\d{1,3}$', re.M),
        re.compile(r'(?<=[^\W\d_][.,;:])\d{1,3}(?=\s)'),
        re.compile(r'(?<=[a-zçğıöşü])\d{1,3}(?=[\s.,;:]|$)', re.M)]
# Metnin sonundaki "değişiklik getiren mevzuatın yürürlük tarihleri" çizelgesi.
_CIZELGE = re.compile(
    r'^[^\n]*(?:EK\s+VE\s+DEĞİŞİKLİK(?:LER)?\s+GETİREN|DEĞİŞİKLİK\s+(?:GETİREN|YAPAN)|YÜRÜRLÜĞE\s+GİRİŞ\s+TARİH'
    r'|Yönetmeliğin\s+Yayımlandığı\s+Resm|Yönetmelikte\s+Değişiklik\s+Yapan|Tüzüğün\s+Yayımlandığı).*', re.S | re.M | re.I)


# Ekli tablonun altındaki dipnotlar: "(3) 5/12/2026 tarihli ve 33451 sayılı … değiştirilmiştir."
_EKDIP = re.compile(r'^\s*(?:\(?\d{1,3}\)?\s*\d{1,2}/\d{1,2}/\d{4}\s+tarihli ve \d+\s*(?:-\d+\s*)?sayılı[^\n]*|Ekleri için tıklayınız\W*)$', re.M)


def sade(s):
    """Dipnot numarası, noktalama, boşluk ve büyük/küçük harf farkı gider."""
    for r in _DIP:
        s = r.sub('', s)
    s = s.replace('İ', 'i').replace('I', 'ı').lower()
    for a, b in (('â', 'a'), ('î', 'i'), ('û', 'u')):
        s = s.replace(a, b)
    # "1.250" ile "12.50" ayrı kalsın: rakamlar arası nokta/virgül korunur.
    return re.sub(r'(?<!\d)[\W_]+|[\W_]+(?!\d)', '', s)


def govde(s):
    return _CIZELGE.sub('', s).rstrip()


def maddeler(m):
    """{(tür, no): [başlık, metin]}. Aynı numara yinelenirse metinler birleşir."""
    out = {}
    L = m.get('m', [])
    for i, x in enumerate(L):
        metin = govde(x['x']) if i >= len(L) - 3 else x['x']
        k = (x.get('k', 0), x['n'])
        # Son maddenin ("… yürütür.") altındaki tablo ve cetveller maddenin parçası değildir.
        son = re.search(r'yürütür\.[^\n]*\n', metin) if i >= len(L) - 3 else None
        if son and k[0] == 0:
            ek = out.setdefault((4, 'ek'), ['Ekli tablo ve listeler', ''])
            ek[1] += _EKDIP.sub('', metin[son.end():])
            metin = metin[:son.end()].rstrip()
        if k in out:
            out[k][1] += '\n' + metin
        else:
            out[k] = [x.get('b', ''), metin]
    return out


def _tum(m):
    return '\n'.join([x['x'] for x in m.get('m', [])] + [d[1] for x in m.get('m', []) for d in x.get('d', [])]
                     + [d[1] for d in m.get('dn') or []] + (m.get('g') or []))


def tarihler(s, bugun):
    """Metindeki değişiklik notlarının ve çizelgenin tarihleri."""
    out = set()
    for g, a, y in re.findall(r'(?<!\d)(\d{1,2})[/.](\d{1,2})[/.]((?:19|20)\d\d)(?!\d)', s):
        try:
            t = datetime.date(int(y), int(a), int(g))
        except ValueError:
            continue
        if t <= bugun + datetime.timedelta(days=370):
            out.add(t.isoformat())
    return out


def not_tarihleri(m, bugun):
    """Yalnız değişiklik notları ve son çizelge: metnin hangi güne kadar işlendiği."""
    s = _tum(m)
    parca = re.findall(r'\((?:[^()]{0,60}?)(?:Değişik|Ek|Mülga|İptal|Yeniden)[^()]{0,120}\)', s, re.I)
    c = _CIZELGE.search(s)
    return tarihler('\n'.join(parca) + ('\n' + c[0] if c else ''), bugun)


def _yazim_mi(eski, yeni, butun):
    """Yalnız yazım yanlışı mı düzeltilmiş ("kararnamemeler" → "kararnameler")?
    Hece yinelemesi dışında hiçbir kelime farkı yazım sayılmaz."""
    a, b = re.findall(r'\w+', eski.lower()), re.findall(r'\w+', yeni.lower())
    if len(a) != len(b):
        return False
    f = [(x, y) for x, y in zip(a, b) if x != y]
    tek = lambda w: re.sub(r'(..+?)\1+', r'\1', w)  # noqa: E731
    return 0 < len(f) <= 2 and all(not re.search(r'\d', x + y) and tek(x) == tek(y) and butun.count(x) == 1 for x, y in f)


def _bol(metin):
    return [p for p in metin.split('\n') if sade(p)]


def _kes(s):
    s = s.strip()
    if len(s) <= EN_UZUN:
        return s
    k = s[:EN_UZUN]
    son = max(k.rfind('. '), k.rfind('.\n'), k.rfind(';\n'), k.rfind(',\n'))
    return k[:son + 1 if son > EN_UZUN // 2 else k.rfind(' ')].rstrip() + '\n(Devamı resmî metinde.)'


def _temiz(s):
    """Okunacak metin: dipnot işaretleri gider."""
    return re.sub(r'[ \t]+', ' ', _DIP[0].sub('', s)).strip()


def etiket(tur, no):
    return {1: f'ek m. {no}', 2: f'geçici m. {no}', 3: f'paragraf {no}', 4: 'ekli tablo'}.get(tur, f'm. {no}')


def fark(eski, yeni):
    """[(tür, no, durum, başlık, önce, şimdi)]; durum: degisti, eklendi, kalkti, yazim."""
    a, b = maddeler(eski), maddeler(yeni)
    butun = re.findall(r'\w+', _tum(eski).lower())
    out = []
    for k in list(b) + [k for k in a if k not in b]:
        ea, yb = a.get(k), b.get(k)
        if ea is None:
            if sade(yb[1]):
                out.append((*k, 'eklendi', yb[0], '', _temiz(yb[1])))
            continue
        if yb is None:
            if sade(ea[1]):
                out.append((*k, 'kalkti', ea[0], _temiz(ea[1]), ''))
            continue
        if sade(ea[1]) == sade(yb[1]):
            continue
        A, B = _bol(ea[1]), _bol(yb[1])
        o, s = [], []
        for op, i, j, x, y in difflib.SequenceMatcher(None, [sade(p) for p in A], [sade(p) for p in B], autojunk=False).get_opcodes():
            if op != 'equal':
                o += A[i:j]
                s += B[x:y]
        o, s = _temiz('\n'.join(o)), _temiz('\n'.join(s))
        if sade(o) == sade(s):  # yalnız satır bölünmesi farklı
            continue
        if k[0] == 4 and not s and len(o) < 200:  # tablodan yalnız bir başlık ya da not düşmüş
            continue
        mulga = re.match(r'\W*(Mülga|İptal)', yb[1], re.I) and not re.match(r'\W*(Mülga|İptal)', ea[1], re.I)
        durum = 'kalkti' if mulga else ('yazim' if _yazim_mi(o, s, butun) else 'degisti')
        out.append((*k, durum, yb[0] or ea[0], o, s))
    return out


def supheli(eski, yeni, farklar, bugun):
    """Duyurulmaması gereken farkın nedeni; yoksa ''."""
    ae, ay = maddeler(eski), maddeler(yeni)
    if len(ay) < len(ae) * .8:
        return f'madde sayısı {len(ae)} iken {len(ay)} oldu'
    be, by = (sum(len(x[1]) for x in m.values()) for m in (ae, ay))
    if by < be * .7:
        return 'metin çok kısaldı'
    if not by or re.search('\ufffd{2}', _tum(yeni)):
        return 'metin okunamadı'
    yeni_not = not_tarihleri(yeni, bugun) - not_tarihleri(eski, bugun)
    n = len([f for f in farklar if f[2] != 'yazim'])
    if not yeni_not and (n > max(8, len(ae) // 4) or any(f[2] == 'kalkti' for f in farklar)):
        return f'{n} madde farklı ama metinde yeni değişiklik notu yok'
    return ''


def gecikmis_mi(eski, yeni, bugun, ilk):
    """Fark yeni bir değişiklik değil de elimizdeki metnin zaten eski kalmış
    olması mı? (Kütüphanenin alındığı kaynak bazı yönetmeliklerde aylarca geriden
    geliyordu.) Böyle metin sessizce tazelenir, "değişti" diye duyurulmaz."""
    t = not_tarihleri(yeni, bugun) - not_tarihleri(eski, bugun)
    if not t or not eski.get('gun'):
        return False
    sinir = datetime.date.fromisoformat(eski['gun'][:10]) - datetime.timedelta(days=45 if ilk else 200)
    return max(t) < sinir.isoformat()


def eski_metin_mi(eski, yeni, bugun):
    """Kaynak, elimizdekinden eski bir metin mi veriyor?"""
    a, b = not_tarihleri(eski, bugun), not_tarihleri(yeni, bugun)
    return bool(a) and (not b or max(b) < max(a))


# --- duyuru ----------------------------------------------------------------

def degistiren(eski, yeni):
    """Değişikliği yapan: "7599 sayılı Kanun" ya da "33346 sayılı Resmî Gazete"; bulunamazsa ''."""
    a, b = _tum(eski), _tum(yeni)
    kan = lambda s: set(re.findall(r'\d{4}\s*[-–]\s*(\d{4})\s*/\s*\d+', s))  # noqa: E731
    y = sorted(kan(b) - kan(a))
    if y:
        return ' ve '.join(y[:3]) + ' sayılı Kanun' + ('lar' if len(y) > 1 else '')
    rg = lambda s: set(re.findall(r'RG\s*[-–]\s*\d{1,2}/\d{1,2}/\d{4}\s*[-–]\s*(\d{5})', s))  # noqa: E731
    y = sorted(rg(b) - rg(a))
    return f'{y[-1]} sayılı Resmî Gazete' if y else ''


def yururluk(eski, yeni, bugun):
    """Çizelgeye eklenen satırın yürürlük günü ya da Resmî Gazete günü; tek bir
    gün kesin değilse None (uydurulmaz)."""
    ca, cb = (_CIZELGE.search(_tum(m)) for m in (eski, yeni))
    if ca and cb:
        t = tarihler(cb[0], bugun) - tarihler(ca[0], bugun)
        if len(t) == 1:
            return t.pop()
    rg = lambda m: tarihler('\n'.join(re.findall(r'RG\s*[-–]\s*[\d/]+', _tum(m))), bugun)  # noqa: E731
    t = rg(yeni) - rg(eski)
    return t.pop() if len(t) == 1 else None


def _say(L):
    if len(L) > 4:
        return ', '.join(L[:3]) + f' ve {len(L) - 3} madde daha'
    return ', '.join(L[:-1]) + ' ve ' + L[-1] if len(L) > 1 else L[0]


def duyuru(k, eski, yeni, farklar, gun):
    ad = k['kisa'] or k['ad']
    g = {d: [etiket(f[0], f[1]) for f in farklar if f[2] == d] for d in ('degisti', 'eklendi', 'kalkti')}
    par = [_say(g[d]) + ' ' + s for d, s in (('degisti', 'değişti'), ('eklendi', 'eklendi'), ('kalkti', 'yürürlükten kalktı')) if g[d]]
    kanun = degistiren(eski, yeni)
    bugun = datetime.date.fromisoformat(gun)
    yur = yururluk(eski, yeni, bugun)
    asil = [f for f in farklar if f[2] != 'yazim']
    ozet = f"{k['ad']}: " + ', '.join(par) + '.'
    if kanun:
        ozet += f" Değişiklik {kanun}'de yayımlandı." if kanun.endswith('Gazete') else f' Değişikliği yapan: {kanun}.'
    ozet += ' Aşağıdaki cümleler resmî metinden aynen alınmıştır.'
    if len(asil) > EN_COK_MADDE:
        ozet += f' İlk {EN_COK_MADDE} madde gösteriliyor; tamamı resmî metinde.'
    M = []
    for tur, no, durum, baslik, once, simdi in asil[:EN_COK_MADDE]:
        if not simdi:
            simdi = 'Bu madde resmî metinden çıkarıldı.' if durum == 'kalkti' else 'Yukarıdaki bölüm metinden çıkarıldı.'
        m = {'ad': f"{ad} {etiket(tur, no)}", 'konu': baslik or {'eklendi': 'Yeni madde', 'kalkti': 'Kalkan madde'}.get(durum, ''),
             'eski': _kes(once), 'yeni': _kes(simdi)}
        if k['kut'] and tur != 4:
            # Eski sürümler "kanun/no" alanlarıyla kendi (eski) metnini açardı; bunları
            # yalnız metnini internetten tazeleyen sürümler okur.
            m |= {'kutuphane': k['id'], 'madde': no, 'maddeTur': tur}
        M.append(m)
    d = {'id': f"oto-{gun}-{k['id'].replace('_', '-')}"[:60], 'otomatik': True, 'tespit': gun}
    if yur:
        d['yururluk'] = yur
    return d | {'kanun': kanun, 'baslik': f'{ad} değişti', 'kisa': f"{ad}: " + ', '.join(par) + '.', 'ozet': ozet,
                'uygulamalar': sorted(k['uygulamalar']), 'konular': sorted(k['konular']), 'maddeler': M, 'kaynak': izle.adres(k)}


def birlestir(d, el=EL_LISTESI):
    """Uygulamaların okuduğu liste: elle yazılanlar + kendiliğinden bulunanlar."""
    liste = _oku(el)
    oto = (_oku(os.path.join(d, 'surum', 'mevzuat_otomatik.json')) or {}).get('degisiklikler', [])
    ids = {x['id'] for x in liste['degisiklikler']}
    liste['degisiklikler'] = [x for x in oto if x['id'] not in ids] + liste['degisiklikler']
    _yaz(os.path.join(d, 'surum', 'mevzuat_degisiklik.json'), liste, 1)
    return len(liste['degisiklikler'])


# --- indirme ---------------------------------------------------------------

_gov_sira = threading.Semaphore(3)


def _bedesten(k):
    for i in range(2):
        ok, metin, _ = izle.bedesten_getir(k)
        if ok:
            return metin
        time.sleep(2)
    return ''


def _gov(k):
    with _gov_sira:
        kod, s, _ = izle.getir(izle.iframe_adresi(k))
        time.sleep(1)
    metin = izle.metin_cikar(s) if kod == 200 else ''
    return metin if izle.kanun_metni_mi(metin) else ''


KAYNAK = {'bedesten': _bedesten, 'mevzuat.gov.tr': _gov}


def kayda_cevir(k, metin, gun):
    """Kütüphane biçiminde kayıt (künye eldekinden, metin yeniden)."""
    _, giris, bolumler, md, _ = kutuphane.ayristir(metin)
    kunye, *_ = kutuphane.ayristir(metin)
    taban = {x: y for x, y in (k['kut'] or {'id': k['id'], 'ad': k['ad'], 'kisa': k['kisa'], 'no': str(k['no']), 'url': izle.adres(k)}).items()
             if x not in ('g', 'dn', 's', 'm')}
    taban |= {'gun': gun, 'g': giris, 'dn': kunye.get('dn'), 's': bolumler, 'm': md}
    return {x: y for x, y in taban.items() if y not in (None, '', [])}


def denetle(k, eski, gun, kaynaklar=None, ilk=False):
    """{'durum': ayni|ilk|degisti|tazelendi|eski|supheli|yok, 'yeni', 'farklar', 'neden', 'kaynak'}"""
    kaynaklar = kaynaklar or KAYNAK
    bugun = datetime.date.fromisoformat(gun)
    adaylar = []
    for ad, f in kaynaklar.items():
        metin = f(k)
        if metin:
            r = kayda_cevir(k, metin, gun)
            if r.get('m'):
                adaylar.append((max(not_tarihleri(r, bugun), default=''), ad, r))
    if not adaylar:
        return {'durum': 'yok', 'neden': 'iki kaynak da açılamadı'}
    en = max(a[0] for a in adaylar)
    guncel = [a for a in adaylar if a[0] == en]
    if eski is None:
        return {'durum': 'ilk', 'yeni': guncel[0][2], 'kaynak': guncel[0][1]}
    sonuc = None
    for _, ad, yeni in guncel:
        if eski_metin_mi(eski, yeni, bugun):
            r = {'durum': 'eski', 'neden': 'kaynak elimizdekinden eski metin veriyor', 'kaynak': ad}
        else:
            f = fark(eski, yeni)
            if not f:
                return {'durum': 'ayni', 'kaynak': ad}  # güncel kaynaklardan biri aynıysa değişiklik yoktur
            neden = supheli(eski, yeni, f, bugun)
            r = {'durum': 'supheli' if neden else ('tazelendi' if gecikmis_mi(eski, yeni, bugun, ilk) else 'degisti'), 'neden': neden, 'yeni': yeni, 'farklar': f, 'kaynak': ad}
        if sonuc is None or (sonuc['durum'] in ('eski', 'supheli') and r['durum'] in ('degisti', 'tazelendi')):
            sonuc = r
    if sonuc['durum'] in ('degisti', 'tazelendi'):
        tekrar = kaynaklar[sonuc['kaynak']](k)
        if not tekrar or fark(sonuc['yeni'], kayda_cevir(k, tekrar, gun)):
            return {'durum': 'yok', 'neden': 'ikinci indirme ilkini doğrulamadı', 'kaynak': sonuc['kaynak']}
    return sonuc


# --- ana -------------------------------------------------------------------

def _issue(k, neden, gun):
    k2 = {**k, 'ad': k['ad'] + ' (duyurulmadı)', 'konular': sorted(k['konular'])}
    izle.issue_ac(k2, {'son_degisim': gun, 'hash': neden})


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--d', required=True, help='reklamlar dalının kopyası')
    ap.add_argument('--ozet')
    ap.add_argument('--issue-ac', action='store_true')
    ap.add_argument('--birlestir', action='store_true', help='denetleme; yalnız duyuru listesini yeniden kur')
    ap.add_argument('--yalniz', default='', help='virgülle kimlikler (deneme)')
    a = ap.parse_args(argv)
    if a.birlestir:
        print(birlestir(a.d), 'duyuru')
        return 0
    gun = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=3))).date().isoformat()
    S = os.path.join(a.d, 'surum')
    metin_yolu = lambda i: os.path.join(S, 'mevzuat_metin', i + '.json')  # noqa: E731
    liste = [k for k in izlenecekler() if not a.yalniz or k['id'] in a.yalniz.split(',')]
    izleme = izle.durumu_oku(os.path.join(S, 'mevzuat_izleme.json'))
    dizin = _oku(metin_yolu('dizin')) or {}
    oto = _oku(os.path.join(S, 'mevzuat_otomatik.json')) or {'surum': 1, 'degisiklikler': []}
    denetlenen = set(oto.get('denetlenen', []))  # en az bir kez sorunsuz karşılaştırılanlar

    def is_(k):
        e = _oku(metin_yolu(k['id']))
        # Uygulamayla gelen kütüphane yenilendiyse o esas alınır.
        if k['kut'] and (e is None or e.get('gun', '') < k['kut'].get('gun', '')):
            e = k['kut']
        try:
            return k, e, denetle(k, e, gun, ilk=k['id'] not in denetlenen)
        except Exception as x:  # noqa: BLE001  tek metin bütün denetimi durdurmasın
            return k, e, {'durum': 'yok', 'neden': f'{type(x).__name__}: {x}'[:200]}

    say, satir, yeni_duyuru = {}, [], []
    with concurrent.futures.ThreadPoolExecutor(6) as havuz:
        for k, eski, r in havuz.map(is_, liste):
            du = r['durum']
            degisti = False
            if du in ('ayni', 'ilk', 'degisti', 'tazelendi'):
                denetlenen.add(k['id'])
            if du in ('ilk', 'degisti', 'tazelendi'):
                _yaz(metin_yolu(k['id']), r['yeni'])
                if k['kut']:
                    dizin[k['id']] = gun
            if du == 'degisti':
                asil = [f for f in r['farklar'] if f[2] != 'yazim']
                if asil:
                    degisti = True
                    y = duyuru(k, eski, r['yeni'], r['farklar'], gun)
                    # Aynı gün ikinci değişiklik: yeni kimlik, yoksa bildirim çıkmaz.
                    if any(x['id'] == y['id'] for x in oto['degisiklikler']):
                        y['id'] = y['id'][:57] + '-2'
                    yeni_duyuru.append(y)
                    if a.issue_ac and k['konular']:
                        izle.issue_ac({**k, 'konular': sorted(k['konular'])}, {'son_degisim': gun, 'hash': 'otomatik duyuruldu'})
                else:
                    du = 'yazim'
            if du == 'tazelendi' and a.issue_ac and k['konular']:
                izle.issue_ac({**k, 'konular': sorted(k['konular'])}, {'son_degisim': gun, 'hash': 'metin gecikmişti'})
            if du == 'supheli' and a.issue_ac:
                _issue(k, r['neden'], gun)
            say[du] = say.get(du, 0) + 1
            if du not in ('ayni', 'ilk'):
                satir.append(f"- **{du}** {k['ad']} ({k['id']}) {r.get('neden', '')}"
                             + (': ' + ', '.join(etiket(f[0], f[1]) for f in r['farklar'][:12]) if r.get('farklar') else ''))
            print(f"{k['id']:28} {du:8} {r.get('kaynak', '')} {r.get('neden', '')}", flush=True)
            for x in k['izle']:
                o = izleme.get(x['id']) or {}
                # Eski düzende (yontem yok) dipnot kaymaları da "değişti" sayılıyordu.
                sd = gun if degisti else (o.get('son_degisim') if o.get('yontem') == 2 else None)
                izleme[x['id']] = {'ad': x['ad'], 'url': izle.adres(x), 'son_kontrol': o.get('son_kontrol') if du == 'yok' else gun,
                                   'son_degisim': sd, 'url_ok': du != 'yok', 'yontem': 2, 'kaynak': r.get('kaynak') or o.get('kaynak')}

    sinir = (datetime.date.fromisoformat(gun) - datetime.timedelta(days=SAKLA_GUN)).isoformat()
    oto['degisiklikler'] = [x for x in yeni_duyuru + oto['degisiklikler'] if x['tespit'] >= sinir][:max(EN_COK_KAYIT, len(yeni_duyuru))]
    oto['denetlenen'] = sorted(denetlenen)
    _yaz(os.path.join(S, 'mevzuat_otomatik.json'), oto, 1)
    _yaz(metin_yolu('dizin'), dizin, 1)
    _yaz(os.path.join(S, 'mevzuat_izleme.json'), dict(sorted(izleme.items())), 1)
    birlestir(a.d)
    md = [f'## Mevzuat denetimi ({gun})', '', f'{len(liste)} metin · ' + ' · '.join(f'{x}: {y}' for x, y in sorted(say.items())), '', *satir, '']
    if yeni_duyuru:
        md += ['### Duyurulanlar', ''] + [f"- {x['kisa']}" for x in yeni_duyuru] + ['']
    print('\n'.join(md))
    if a.ozet:
        with open(a.ozet, 'a', encoding='utf-8') as f:
            f.write('\n'.join(md) + '\n')
    # Kaynakların çoğu açılmadıysa sessiz kalma: iş kırmızı olsun ki fark edilsin.
    return 1 if say.get('yok', 0) > len(liste) * .5 else 0


if __name__ == '__main__':
    sys.exit(main())
