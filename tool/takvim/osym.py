#!/usr/bin/env python3
"""ÖSYM sınav takvimi izleyici: Netice Sınav'daki sınav tarihlerini resmî takvimden günceller.

osym.gov.tr "Sınav Takvimi" sayfasındaki tabloları okur; her satırdan sınav adı,
sınav tarihi, başvuru dönemi, geç başvuru ve sonuç tarihini çıkarır; adları
uygulamadaki sınav kimliklerine eşler (kpss_lisans, yks_tyt, ales...). Bir
sınavın birden çok oturumu varsa (ALES/1, ALES/2...) bugünden sonraki ilk
oturum alınır. Sonuç reklamlar dalında surum/sinav_takvimi.json'a yazılır;
uygulama geri sayımı ve başvuru hatırlatıcısını buradan günceller, tarih
değişince bilgi kartı gösterir.

  python3 tool/takvim/osym.py --cikti d/surum/sinav_takvimi.json --ozet "$GITHUB_STEP_SUMMARY"
  python3 tool/takvim/osym.py --dosya takvim.html --dok   # sayfadaki tabloları yazdırır

Yalnız standart kütüphane kullanır. Sayfa açılamazsa ya da hiç tarih bulunamazsa
önceki dosya korunur ve çalışma başarısız sayılmaz (iş özetinde yazılır).
"""
import argparse
import datetime
import html
import html.parser
import json
import os
import re
import sys
import urllib.request

KAYNAK = 'https://www.osym.gov.tr/Sayfa/SinavTakvimi'
# Sayfa adresi değişirse sırayla denenir.
YEDEK = ['https://www.osym.gov.tr/TR,8797/takvim.html']
UA = ('Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/124.0 Safari/537.36')

AYLAR = {'ocak': 1, 'şubat': 2, 'subat': 2, 'mart': 3, 'nisan': 4, 'mayıs': 5, 'mayis': 5, 'haziran': 6,
         'temmuz': 7, 'ağustos': 8, 'agustos': 8, 'eylül': 9, 'eylul': 9, 'ekim': 10, 'kasım': 11,
         'kasim': 11, 'aralık': 12, 'aralik': 12}

YDS_DILLERI = ['almanca', 'fransizca', 'arapca', 'rusca', 'arnavutca', 'bosnakca', 'cince', 'danimarkaca', 'ermenice',
               'gurcuce', 'hollandaca', 'japonca', 'korece', 'lehce', 'macarca', 'portekizce', 'rumence', 'sirpca',
               'ukraynaca', 'farsca', 'yunanca', 'bulgarca']


# ÖABT branşları (lib/core/content.dart'taki oabt_* sınavları).
OABT = ['oabt_' + b for b in (
    'turkce', 'ilk_matematik', 'fen', 'sosyal', 'edebiyat', 'tarih', 'cografya', 'lise_matematik',
    'fizik', 'kimya', 'biyoloji', 'din', 'imam_hatip', 'ingilizce', 'almanca', 'arapca', 'rehberlik',
    'sinif', 'okul_oncesi', 'beden', 'bilisim', 'ozel_egitim', 'muzik', 'gorsel', 'felsefe')]


def kucuk(s):
    """Türkçe küçük harf + sadeleştirme (İ→i, I→ı)."""
    s = s.replace('İ', 'i').replace('I', 'ı').lower()
    return re.sub(r'\s+', ' ', s).strip()


def eslestir(ad):
    """ÖSYM sınav adı → uygulamadaki sınav kimlikleri (boş: ilgilenmiyoruz)."""
    a = kucuk(ad)
    if 'özyes' in a or 'özel yetenek' in a or 'yerleştirme' in a:
        return []  # yetenek sınavı ve tercih/yerleştirme dönemleri sınav değildir
    if 'meb-ags' in a or 'akademi giriş sınavı' in a:
        # ÖABT 2026'dan beri MEB-AGS kapsamında yapılır: 2026'da tek satır (AGS + ÖABT),
        # 2027'den beri ayrı satırlar ("MEB-AGS" ve "MEB-AGS-ÖABT"). kpss_oabt = MEB-AGS.
        if 'meb-ags-öabt' in a:
            return list(OABT)
        if 'öabt' in a or 'alan bilgisi' in a:
            return ['kpss_oabt'] + OABT
        return ['kpss_oabt']
    if 'e-yds' in a or 'e-yökdil' in a or 'e-ydus' in a:
        return []  # her ay yapılan elektronik oturumlar: geri sayıma uygun değil
    if re.search(r'\bekpss\b', a):
        return ['ekpss']
    if 'kpss' in a:
        if 'öabt' in a or 'öğretmenlik alan' in a:
            return list(OABT)
        if 'ortaöğretim' in a:
            return ['kpss_ortaogretim']
        if 'ön lisans' in a or 'önlisans' in a:
            return ['kpss_onlisans']
        if 'din hizmetleri' in a or 'dhbt' in a:
            return []
        # 2027'den beri GY-GK oturumu "KPSS A Grubu (Genel Yetenek-Genel Kültür)" adıyla.
        if 'genel yetenek' in a or 'genel kültür' in a:
            return ['kpss_lisans']
        if 'a grubu' in a or 'alan bilgisi' in a:
            return ['kpss_a']
        if 'lisans' in a:
            return ['kpss_lisans']
        return []
    if re.search(r'\byks\b', a) or 'yükseköğretim kurumları sınavı' in a:
        ydt = ['yks_ydt'] + [f'ydt_{d}' for d in ('almanca', 'fransizca', 'arapca', 'rusca')]
        if '(tyt)' in a or 'temel yeterlilik' in a:
            return ['yks_tyt']
        if '(ayt)' in a or 'alan yeterlilik' in a:
            return ['yks_ayt']
        if '(ydt)' in a or 'yabancı dil testi' in a:
            return ydt
        return ['yks_tyt', 'yks_ayt', 'yks_ydt'] + [f'ydt_{d}' for d in ('almanca', 'fransizca', 'arapca', 'rusca')]
    if re.search(r'\bmsü\b', a) or 'millî savunma üniversitesi' in a or 'milli savunma üniversitesi' in a:
        return ['guv_msu']
    if re.search(r'\bales\b', a):
        return ['ales']
    if re.search(r'\bdgs\b', a) or 'dikey geçiş' in a:
        return ['dgs']
    if re.search(r'\byökdil\b', a):
        return ['yokdil'] + [f'yokdil_{d}' for d in ('almanca', 'fransizca', 'arapca', 'rusca')]
    if re.search(r'\byds\b', a) or 'yabancı dil bilgisi seviye' in a:
        return ['yds'] + [f'yds_{d}' for d in YDS_DILLERI]
    if re.search(r'\bhmgs\b', a) or 'hâkim ve savcı' in a or 'hakim ve savcı' in a:
        return ['hmgs']
    if re.search(r'\btus\b', a) or 'tıpta uzmanlık' in a:
        return ['tus']
    if re.search(r'\bdus\b', a) or 'diş hekimliğinde uzmanlık' in a:
        return ['dus']
    return []


_SAYI = re.compile(r'(\d{1,2})[./](\d{1,2})[./](\d{4})')
_YAZI = re.compile(r'(\d{1,2})(?:\s*[-–]\s*\d{1,2})?\s+(' + '|'.join(AYLAR) + r')\s+(\d{4})', re.I)


def tarihler(metin):
    """Hücredeki tarihler, sırasıyla (yyyy-mm-dd). "20-21 Haziran 2027" → 20 Haziran."""
    out = []
    for m in _SAYI.finditer(metin):
        try:
            out.append((m.start(), datetime.date(int(m.group(3)), int(m.group(2)), int(m.group(1)))))
        except ValueError:
            pass
    t = kucuk(metin)
    for m in _YAZI.finditer(t):
        try:
            out.append((m.start(), datetime.date(int(m.group(3)), AYLAR[m.group(2).lower()], int(m.group(1)))))
        except ValueError:
            pass
    out.sort()
    return [d.isoformat() for _, d in out]


class _Tablo(html.parser.HTMLParser):
    """Sayfadaki tüm <table> satırlarını hücre metinleriyle toplar."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.tablolar, self._t, self._s, self._h = [], None, None, None

    def handle_starttag(self, tag, attrs):
        if tag == 'table':
            self._t = []
        elif tag == 'tr' and self._t is not None:
            self._s = []
        elif tag in ('td', 'th') and self._s is not None:
            self._h = []
        elif tag == 'br' and self._h is not None:
            self._h.append(' ')

    def handle_endtag(self, tag):
        if tag in ('td', 'th') and self._h is not None and self._s is not None:
            self._s.append(re.sub(r'\s+', ' ', ''.join(self._h)).strip())
            self._h = None
        elif tag == 'tr' and self._s is not None and self._t is not None:
            if any(self._s):
                self._t.append(self._s)
            self._s = None
        elif tag == 'table' and self._t is not None:
            if self._t:
                self.tablolar.append(self._t)
            self._t = None

    def handle_data(self, data):
        if self._h is not None:
            self._h.append(data)


def tablolar(belge):
    p = _Tablo()
    p.feed(belge)
    return p.tablolar


def _sutunlar(baslik):
    """Başlık satırından sütun görevleri: ad, sinav, basvuru, gec, sonuc."""
    g = {}
    for i, h in enumerate(baslik):
        k = kucuk(h)
        if 'ön başvuru' in k:
            continue  # ön başvuru ve sonucu (GUY gibi) asıl başvuru değildir
        if 'geç' in k:
            g.setdefault('gec', i)
        elif 'başvuru' in k:
            g.setdefault('basvuru', i)
        elif 'sonuç' in k:
            g.setdefault('sonuc', i)
        elif 'sınav tarihi' in k or k in ('tarih', 'sınav günü'):
            g.setdefault('sinav', i)
        elif 'sınav' in k or 'ad' in k:
            g.setdefault('ad', i)
    return g


def satirlar(belge):
    """Tablolardan {ad, sinav, basvuru[2], gec, sonuc} satırları."""
    out = []
    for t in tablolar(belge):
        g = None
        for r in t:
            if g is None or not any(tarihler(c) for c in r):
                gg = _sutunlar(r)
                if 'sinav' in gg or 'basvuru' in gg:
                    g = gg
                    continue
            if not any(tarihler(c) for c in r):
                continue
            if g:
                def hucre(k):
                    i = g.get(k)
                    return r[i] if i is not None and i < len(r) else ''
                ad = hucre('ad') or next((c for c in r if c and not tarihler(c)), '')
                sinav = tarihler(hucre('sinav'))
                basvuru = tarihler(hucre('basvuru'))
                gec = tarihler(hucre('gec'))
                sonuc = tarihler(hucre('sonuc'))
            else:
                # Başlıksız tablo: ad + sırayla sınav, başvuru (2), geç, sonuç.
                ad = next((c for c in r if c and not tarihler(c)), '')
                hucreler = [tarihler(c) for c in r if tarihler(c)]
                sinav = hucreler[0] if hucreler else []
                basvuru = hucreler[1] if len(hucreler) > 1 else []
                gec = hucreler[2] if len(hucreler) > 2 else []
                sonuc = hucreler[3] if len(hucreler) > 3 else []
            if ad and sinav:
                out.append({'ad': ad, 'sinav': sinav[0], 'basvuru': basvuru[:2], 'gec': gec[0] if gec else '', 'sonuc': sonuc[0] if sonuc else ''})
    return out


def takvim(satirlar_, bugun):
    """Sınav kimliği → bugünden sonraki ilk oturum."""
    out = {}
    for s in sorted(satirlar_, key=lambda x: x['sinav']):
        if s['sinav'] < bugun:
            continue
        for k in eslestir(s['ad']):
            if k not in out:
                out[k] = {'ad': s['ad'], 'tarih': s['sinav'], 'basvuru': s['basvuru'], 'gec': s['gec'], 'sonuc': s['sonuc']}
    return out


def degisenler(eski, yeni):
    """Tarihi ya da başvurusu değişen sınavlar (yeni eklenenler dahil, kaldırılanlar hariç)."""
    out = []
    for k, v in sorted(yeni.items()):
        o = eski.get(k)
        if o is None or o.get('tarih') != v['tarih'] or o.get('basvuru') != v['basvuru']:
            out.append(k)
    return out


def getir(url, zaman=30):
    req = urllib.request.Request(url, headers={'User-Agent': UA, 'Accept-Language': 'tr-TR,tr;q=0.9'})
    with urllib.request.urlopen(req, timeout=zaman) as r:
        veri = r.read()
        cs = r.headers.get_content_charset() or 'utf-8'
    try:
        return veri.decode(cs)
    except (LookupError, UnicodeDecodeError):
        return veri.decode('utf-8', 'replace')


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument('--cikti', help='surum/sinav_takvimi.json')
    ap.add_argument('--ozet', help='GitHub iş özeti dosyası')
    ap.add_argument('--dosya', help='sayfa yerine yerel HTML')
    ap.add_argument('--url', default=KAYNAK)
    ap.add_argument('--dok', action='store_true', help='tabloları yazdır')
    ap.add_argument('--bugun', default=datetime.date.today().isoformat())
    a = ap.parse_args(argv)

    def ozet(s):
        print(s)
        if a.ozet:
            with open(a.ozet, 'a', encoding='utf-8') as f:
                f.write(s + '\n')

    try:
        if a.dosya:
            belge = open(a.dosya, encoding='utf-8').read()
        else:
            belge, hata = None, None
            for u in [a.url] + [y for y in YEDEK if y != a.url]:
                try:
                    belge = getir(u)
                    a.url = u
                    break
                except Exception as e:  # noqa: BLE001
                    hata = f'{u}: {e}'
            if belge is None:
                raise RuntimeError(hata)
    except Exception as e:  # noqa: BLE001
        ozet(f'::warning::ÖSYM takvimi açılamadı: {e}')
        return 0
    if a.dok:
        print(f'--- adres {a.url} ({len(belge)} karakter)')
        for l in sorted(set(re.findall(r'(?:href|src)=["\']([^"\']+)["\']', belge))):
            if re.search(r'pdf|takvim|api|json|ajax', l, re.I):
                print('bağlantı:', l)
        print(re.sub(r'\s+', ' ', re.sub(r'<[^>]+>', ' ', belge))[:4000])
        for i, t in enumerate(tablolar(belge)):
            print(f'--- tablo {i} ({len(t)} satır)')
            for r in t[:80]:
                print(' | '.join(r)[:300])
    rows = satirlar(belge)
    yeni = takvim(rows, a.bugun)
    ozet(f'### ÖSYM sınav takvimi\n{len(rows)} satır okundu, {len(yeni)} sınava tarih eşlendi.')
    if not yeni:
        ozet('::warning::Hiç tarih eşlenemedi; sayfa yapısı değişmiş olabilir. Önceki dosya korundu.')
        return 0
    eski = {}
    if a.cikti and os.path.exists(a.cikti):
        try:
            eski = json.load(open(a.cikti, encoding='utf-8')).get('sinavlar', {})
        except Exception:  # noqa: BLE001
            eski = {}
    # Takvimden düşen ama tarihi henüz geçmemiş sınavlar korunur (sayfa bir sonraki yıla geçerken).
    for k, v in eski.items():
        if k not in yeni and v.get('tarih', '') >= a.bugun:
            yeni[k] = v
    dg = degisenler(eski, yeni)
    for k in dg:
        v = yeni[k]
        ozet(f'- {k}: {v["tarih"]} (başvuru {" – ".join(v["basvuru"]) or "-"}) · {v["ad"]}')
    if a.cikti:
        simdi = datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0).isoformat()
        onceki = {}
        if os.path.exists(a.cikti):
            try:
                onceki = json.load(open(a.cikti, encoding='utf-8'))
            except Exception:  # noqa: BLE001
                onceki = {}
        veri = {
            'kaynak': a.url,
            'son_kontrol': simdi,
            'son_degisim': simdi if dg else onceki.get('son_degisim', simdi),
            # Uygulama kartı bu sürüm değişince gösterir.
            'surum': (onceki.get('surum', 0) + 1) if dg else onceki.get('surum', 1),
            'degisenler': dg if dg else onceki.get('degisenler', []),
            'sinavlar': dict(sorted(yeni.items())),
        }
        os.makedirs(os.path.dirname(a.cikti) or '.', exist_ok=True)
        with open(a.cikti, 'w', encoding='utf-8') as f:
            json.dump(veri, f, ensure_ascii=False, indent=1)
            f.write('\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
