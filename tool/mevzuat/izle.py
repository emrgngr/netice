#!/usr/bin/env python3
"""mevzuat.gov.tr izleyici: Netice Sınav'ın dayandığı kanunlar değişti mi?

kanunlar.json'daki her kanunun mevzuat.gov.tr sayfasını açar, görünen kanun
metnini çıkarır (HTML atılır, boşluklar sadeleştirilir), sha256 özetini alır ve
önceki durumla (reklamlar dalında surum/mevzuat_izleme.json) karşılaştırır.

  python3 tool/mevzuat/izle.py --durum d/surum/mevzuat_izleme.json \
      --ozet "$GITHUB_STEP_SUMMARY" --degisenler degisen.json [--issue-ac]
  python3 tool/mevzuat/izle.py --dart-yaz   # Dart listesini kanunlar.json'dan üretir

Durum dosyası: {kimlik: {hash, son_kontrol, son_degisim, url_ok, ...}}.
Bir adres açılmazsa ya da kanun metni bulunamazsa url_ok false olur, eski
özet korunur ve iş özetinde belirtilir; çalışma başarısız sayılmaz.
Yalnız standart kütüphane kullanır.
"""
import argparse
import base64
import datetime
import hashlib
import html
import html.parser
import json
import os
import re
import subprocess
import sys
import time
import unicodedata
import urllib.error
import urllib.request

KOK = os.path.dirname(os.path.abspath(__file__))
KANUNLAR = os.path.join(KOK, 'kanunlar.json')
DART = os.path.join(KOK, '..', '..', 'sinav', 'lib', 'core', 'mevzuat_kaynak.dart')

SITE = 'https://www.mevzuat.gov.tr'
# Sıradan bir tarayıcı kimliği; kişisel bilgi içermez.
UA = ('Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/124.0 Safari/537.36')
BEKLE = 2.0  # istekler arası saniye
EN_AZ_METIN = 400  # bundan kısa metin "kanun metni yok" sayılır


def adres(k, tertip=None):
    return (f"{SITE}/mevzuat?MevzuatNo={k['no']}&MevzuatTur={k['tur']}"
            f"&MevzuatTertip={k['tertip'] if tertip is None else tertip}")


def iframe_adresi(k, tertip=None):
    return (f"{SITE}/anasayfa/MevzuatFihristDetayIframe?MevzuatTur={k['tur']}"
            f"&MevzuatNo={k['no']}&MevzuatTertip={k['tertip'] if tertip is None else tertip}")


# --- metin çıkarma ve özet -------------------------------------------------

_ATLA = {'script', 'style', 'noscript', 'head', 'template', 'svg', 'button', 'select', 'nav', 'footer'}
_BLOK = {'p', 'div', 'br', 'li', 'tr', 'td', 'th', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6',
         'table', 'section', 'article', 'blockquote', 'pre', 'ul', 'ol'}


class _Metin(html.parser.HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.parca = []
        self.derin = 0

    def handle_starttag(self, tag, attrs):
        if tag in _ATLA:
            self.derin += 1
        elif tag in _BLOK:
            self.parca.append('\n')

    def handle_startendtag(self, tag, attrs):
        if tag in _BLOK:
            self.parca.append('\n')

    def handle_endtag(self, tag):
        if tag in _ATLA:
            self.derin = max(0, self.derin - 1)
        elif tag in _BLOK:
            self.parca.append('\n')

    def handle_data(self, data):
        if not self.derin:
            self.parca.append(data)


def metin_cikar(belge):
    """HTML'den görünen metin (etiketler, betikler, stiller atılır)."""
    p = _Metin()
    try:
        p.feed(belge)
        p.close()
    except Exception:  # bozuk HTML: elde edilen kadarı
        pass
    return html.unescape(''.join(p.parca))


_GORUNMEZ = dict.fromkeys(map(ord, '​‌‍⁠﻿­'), None)


def sadelestir(metin):
    """Biçim farklarını yok sayar: NFC, görünmez karakterler atılır, tüm
    boşluk dizileri (satır sonları dahil) tek boşluk olur."""
    metin = unicodedata.normalize('NFC', metin).translate(_GORUNMEZ)
    metin = metin.replace(' ', ' ')
    return re.sub(r'\s+', ' ', metin).strip()


def ozet(metin):
    return hashlib.sha256(sadelestir(metin).encode('utf-8')).hexdigest()


def kanun_metni_mi(metin):
    """Kanun metni gibi mi: yeterince uzun ve "Madde 1" içeriyor."""
    s = sadelestir(metin)
    return len(s) >= EN_AZ_METIN and re.search(r'madde\s*1\b', s, re.I) is not None


# --- ağ --------------------------------------------------------------------

def _coz(veri, ctype):
    m = re.search(r'charset=([\w-]+)', ctype or '', re.I) or \
        re.search(rb'charset=["\']?([\w-]+)', veri[:4096], re.I)
    kod = m.group(1) if m else 'utf-8'
    if isinstance(kod, bytes):
        kod = kod.decode('ascii', 'ignore')
    try:
        return veri.decode(kod, errors='replace')
    except LookupError:
        return veri.decode('utf-8', errors='replace')


def getir(url, zaman=25):
    """(durum kodu, metin, hata) döndürür; hiçbir zaman istisna atmaz."""
    req = urllib.request.Request(url, headers={
        'User-Agent': UA,
        'Accept': 'text/html,application/xhtml+xml;q=0.9,*/*;q=0.8',
        'Accept-Language': 'tr-TR,tr;q=0.9',
    })
    try:
        with urllib.request.urlopen(req, timeout=zaman) as r:
            return r.status, _coz(r.read(), r.headers.get('Content-Type')), ''
    except urllib.error.HTTPError as e:
        return e.code, '', f'HTTP {e.code}'
    except Exception as e:  # ağ, SSL, zaman aşımı
        return 0, '', f'{type(e).__name__}: {e}'[:200]


def _iframe_bul(belge):
    m = re.search(r'<iframe[^>]+src=["\']([^"\']*MevzuatFihristDetayIframe[^"\']*)["\']', belge, re.I)
    if not m:
        return None
    u = html.unescape(m.group(1))
    return u if u.startswith('http') else SITE + ('' if u.startswith('/') else '/') + u


def kanun_getir(k, tertip=None, bekle=BEKLE, _getir=getir, _uyu=time.sleep):
    """Bir kanunun metnini getirir: (url_ok, metin, hata)."""
    kod, sayfa, hata = _getir(adres(k, tertip))
    if kod != 200:
        return False, '', hata or f'HTTP {kod}'
    # Kanun metni sayfaya iframe ile gömülü; varsa onu, yoksa bilinen adresi dene.
    _uyu(bekle)
    kod2, ic, hata2 = _getir(_iframe_bul(sayfa) or iframe_adresi(k, tertip))
    if kod2 == 200 and kanun_metni_mi(metin_cikar(ic)):
        return True, metin_cikar(ic), ''
    if kanun_metni_mi(metin_cikar(sayfa)):
        return True, metin_cikar(sayfa), ''
    return False, '', 'kanun metni bulunamadı' + (f' (iframe: {hata2 or kod2})' if kod2 != 200 else '')


BEDESTEN = 'https://bedesten.adalet.gov.tr/mevzuat/getDocumentContent'


def _bedesten_post(govde, zaman=60):
    req = urllib.request.Request(BEDESTEN, data=json.dumps(govde).encode(), method='POST', headers={
        'Content-Type': 'application/json; charset=utf-8',
        'Accept': 'application/json, text/plain, */*',
        'AdaletApplicationName': 'UyapMevzuat',
        'Origin': 'https://mevzuat.adalet.gov.tr',
        'Referer': 'https://mevzuat.adalet.gov.tr/',
        'User-Agent': UA,
    })
    with urllib.request.urlopen(req, timeout=zaman) as r:
        return json.loads(r.read().decode('utf-8'))


def bedesten_getir(k, _post=_bedesten_post):
    """Adalet Bakanlığı mevzuat servisinden (mevzuat.gov.tr ile aynı veri)
    metni getirir: (ok, metin, hata). Kimlik (mid) yoksa (False, '', '')."""
    if not k.get('mid'):
        return False, '', ''
    try:
        j = _post({'data': {'documentType': 'MEVZUAT', 'id': str(k['mid'])}, 'applicationName': 'UyapMevzuat'})
        icerik = ((j or {}).get('data') or {}).get('content') or ''
        metin = metin_cikar(base64.b64decode(icerik).decode('utf-8', 'replace')) if icerik else ''
    except Exception as e:  # ağ, JSON, base64
        return False, '', f'bedesten: {type(e).__name__}: {e}'[:200]
    if kanun_metni_mi(metin):
        return True, metin, ''
    return False, '', 'bedesten: metin bulunamadı'


def metin_getir(k, bekle=BEKLE):
    """Önce Adalet Bakanlığı servisi (mid varsa), olmazsa mevzuat.gov.tr.
    (ok, metin, hata, kaynak) döndürür."""
    ok, metin, hata = bedesten_getir(k)
    if ok:
        return True, metin, '', 'bedesten'
    ok2, metin2, hata2 = kanun_getir(k, bekle=bekle)
    return ok2, metin2, '; '.join(h for h in (hata, hata2) if h), 'mevzuat.gov.tr'


# --- durum -----------------------------------------------------------------

def kanunlari_oku(yol=KANUNLAR):
    with open(yol, encoding='utf-8') as f:
        return json.load(f)['kanunlar']


def durumu_oku(yol):
    try:
        with open(yol, encoding='utf-8') as f:
            d = json.load(f)
        return d if isinstance(d, dict) else {}
    except (OSError, ValueError):
        return {}


def guncelle(onceki, k, url_ok, metin, bugun, hata='', tertip_onerisi=None, kaynak=None):
    """Bir kanunun yeni durum kaydı ve değişip değişmediği."""
    eski = onceki if isinstance(onceki, dict) else {}
    yeni = {
        'ad': k['ad'],
        'url': adres(k),
        'hash': eski.get('hash'),
        'son_kontrol': bugun,
        'son_degisim': eski.get('son_degisim'),
        'url_ok': bool(url_ok),
    }
    if hata:
        yeni['hata'] = hata
    if tertip_onerisi is not None:
        yeni['tertip_onerisi'] = tertip_onerisi
    degisti = False
    if kaynak:
        yeni['kaynak'] = kaynak
    if url_ok:
        h = ozet(metin)
        # Kaynak değişince (mevzuat.gov.tr -> Adalet servisi) metin biçimi farklı
        # olabilir: bu ilk karşılaştırma değişiklik sayılmaz.
        onceki_kaynak = eski.get('kaynak') or 'mevzuat.gov.tr'
        ayni_kaynak = kaynak is None or onceki_kaynak == kaynak
        if eski.get('hash') and eski['hash'] != h and ayni_kaynak:
            degisti = True
            yeni['son_degisim'] = bugun
        yeni['hash'] = h
    return yeni, degisti


def issue_govdesi(k, kayit):
    konular = ', '.join(f'`{t}`' for t in k.get('konular', [])) or '(yok)'
    return (
        f"mevzuat.gov.tr'deki **{k['ad']}** ({k['no']} sayılı) metni değişti "
        f"({kayit['son_degisim']} haftalık denetiminde fark edildi).\n\n"
        f"Resmî metin: {adres(k)}\n\n"
        f"İlgili konu kimlikleri: {konular}\n\n"
        "Yapılacaklar:\n"
        "- [ ] Değişikliği Resmî Gazete'den okuyun\n"
        "- [ ] Bu konulardaki soruları ve özetleri gözden geçirin\n"
        "- [ ] Gerekirse \"Mevzuat değişikliğini duyur\" (sinav-mevzuat-duyur.yml) iş akışıyla "
        "uygulamada mevzuat kartı yayınlayın; yanlışlaşan soruları `gecersiz` alanına yazın\n\n"
        f"_Otomatik: mevzuat-izle.yml · özet {str(kayit['hash'])[:12]}_\n"
    )


def issue_ac(k, kayit):
    baslik = f"Mevzuat değişti: {k['ad']}"
    try:
        acik = subprocess.run(['gh', 'issue', 'list', '--state', 'open', '--search', f'"{baslik}" in:title',
                               '--json', 'title'], capture_output=True, text=True, check=True).stdout
        if any(i.get('title') == baslik for i in json.loads(acik or '[]')):
            print(f'açık issue zaten var: {baslik}')
            return
        subprocess.run(['gh', 'issue', 'create', '--title', baslik, '--body', issue_govdesi(k, kayit)], check=True)
    except Exception as e:
        print(f'::warning::issue açılamadı ({baslik}): {e}')


# --- Dart listesi ------------------------------------------------------------

BAS, SON = '  // BEGIN kanunlar.json', '  // END kanunlar.json'


def _dstr(s):
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$') + "'"


def dart_listesi(kanunlar):
    satir = [BAS + ' (python3 tool/mevzuat/izle.py --dart-yaz ile üretilir; elle düzenlemeyin)']
    for k in kanunlar:
        konular = ', '.join(_dstr(t) for t in k.get('konular', []))
        satir.append(
            f"  Kanun(id: {_dstr(k['id'])}, ad: {_dstr(k['ad'])}, kisa: {_dstr(k.get('kisa', k['ad']))}, "
            f"no: {k['no']}, tur: {k['tur']}, tertip: {k['tertip']}, "
            f"{'dogrula: true, ' if k.get('dogrula') else ''}"
            f"{'mid: ' + _dstr(str(k['mid'])) + ', ' if k.get('mid') else ''}"
            f"{'metinTarihi: ' + _dstr(k['metin_tarihi']) + ', ' if k.get('metin_tarihi') else ''}"
            f"{'rg: ' + _dstr(k['rg']) + ', ' if k.get('rg') else ''}"
            f"konular: [{konular}]),")
    satir.append(SON)
    return '\n'.join(satir)


def dart_yaz(yol=DART, kanunlar=None):
    s = open(yol, encoding='utf-8').read()
    a, b = s.index(BAS), s.index(SON) + len(SON)
    a = s.rfind('\n', 0, a) + 1
    yeni = s[:a] + dart_listesi(kanunlar or kanunlari_oku()) + s[b:]
    if yeni != s:
        open(yol, 'w', encoding='utf-8').write(yeni)
    return yeni != s


# --- ana -------------------------------------------------------------------

def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--durum', help='surum/mevzuat_izleme.json yolu (okunur ve yazılır)')
    ap.add_argument('--ozet', help='Markdown iş özeti eklenecek dosya ($GITHUB_STEP_SUMMARY)')
    ap.add_argument('--degisenler', help='değişen kanunların JSON listesi yazılacak dosya')
    ap.add_argument('--issue-ac', action='store_true', help='değişen her kanun için gh ile issue aç')
    ap.add_argument('--dart-yaz', action='store_true', help='sinav/lib/core/mevzuat_kaynak.dart listesini üret')
    a = ap.parse_args(argv)

    if a.dart_yaz:
        print('Dart listesi güncellendi' if dart_yaz() else 'Dart listesi zaten güncel')
        return 0
    if not a.durum:
        ap.error('--durum gerekli')

    kanunlar = kanunlari_oku()
    durum = durumu_oku(a.durum)
    bugun = datetime.date.today().isoformat()
    yeni_durum, degisenler, sorunlu, oneriler = {}, [], [], []
    for i, k in enumerate(kanunlar):
        if i:
            time.sleep(BEKLE)
        ok, metin, hata, kaynak = metin_getir(k)
        oneri = None
        # Sunucu yanıt verdi ama metin yoksa (ağ hatası değil) tertip yanlış olabilir.
        if not ok and k.get('dogrula') and (hata.startswith('HTTP') or 'bulunamadı' in hata):
            # Tertip emin değil: diğerlerini dene, açılanı öner (kayıt değişmez).
            for t in (3, 5, 4, 2, 1):
                if t == k['tertip']:
                    continue
                time.sleep(BEKLE)
                ok2, _, _ = kanun_getir(k, tertip=t)
                if ok2:
                    oneri = t
                    oneriler.append((k, t))
                    break
        kayit, degisti = guncelle(durum.get(k['id']), k, ok, metin, bugun, hata, oneri, kaynak if ok else None)
        yeni_durum[k['id']] = kayit
        print(f"{k['id']:16} {'OK ' if ok else 'YOK'} {'DEĞİŞTİ' if degisti else ''} {hata}")
        if degisti:
            degisenler.append({'id': k['id'], 'ad': k['ad'], 'url': adres(k), 'konular': k.get('konular', []),
                               'eski_hash': (durum.get(k['id']) or {}).get('hash'), 'yeni_hash': kayit['hash']})
            if a.issue_ac:
                issue_ac(k, kayit)
        if not ok:
            sorunlu.append((k, hata))

    os.makedirs(os.path.dirname(os.path.abspath(a.durum)), exist_ok=True)
    with open(a.durum, 'w', encoding='utf-8') as f:
        json.dump(yeni_durum, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write('\n')
    if a.degisenler:
        with open(a.degisenler, 'w', encoding='utf-8') as f:
            json.dump(degisenler, f, ensure_ascii=False, indent=1)

    md = [f'## Mevzuat izleme ({bugun})', '',
          f'{len(kanunlar)} mevzuat denetlendi · {len(degisenler)} değişti · {len(sorunlu)} açılamadı', '']
    if degisenler:
        md += ['### Değişenler', ''] + [f"- [{d['ad']}]({d['url']}): {', '.join(d['konular'])}" for d in degisenler] + ['']
    if sorunlu:
        md += ['### Açılamayan / metni bulunamayan (url_ok: false)', '']
        md += [f"- [{k['ad']}]({adres(k)}): {h}" for k, h in sorunlu] + ['']
    if oneriler:
        md += ['### Tertip önerisi (kanunlar.json\'da düzeltin)', '']
        md += [f"- {k['ad']} ({k['no']}): tertip {k['tertip']} açılmadı, **{t}** açıldı" for k, t in oneriler] + ['']
    print('\n'.join(md))
    if a.ozet:
        with open(a.ozet, 'a', encoding='utf-8') as f:
            f.write('\n'.join(md) + '\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
