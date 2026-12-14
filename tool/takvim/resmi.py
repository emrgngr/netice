#!/usr/bin/env python3
"""ÖSYM dışındaki resmî sınav tarihleri (MEB, College Board, JCQ, UPSC...): Netice Sınav takvimi.

tool/takvim/resmi_kaynaklar.json her sınavın tarihini, kurumunu ve kurumun resmî
sayfasını tutar. Bu betik:
  1. Her sınav için bugünden sonraki ilk oturumu seçer ve reklamlar dalındaki
     surum/resmi_takvim.json'a yazar (uygulama ÖSYM dosyasıyla birlikte okur).
     Tarih değişince 'surum' artar, uygulamada "Sınav takvimi güncellendi" kartı çıkar.
  2. Yıl boyunca sık yapılan sınavları (IELTS, TOEFL, ehliyet e-sınavı...) 'surekli'
     olarak yazar: uygulama tahmini tarih yerine resmî randevu sayfasını gösterir.
  3. Resmî sayfaları açar, sayfadaki tarihlerin izini tutar. İz değişirse (kurum yeni
     tarih ilan etmiş ya da değiştirmiş olabilir) ya da bir sınavın gelecek oturumu
     kalmadıysa --uyari dosyasına yazar; iş akışı bunu "Sınav takvimi kontrolü"
     konusuna (issue) ekler, kaynaklar dosyası elle güncellenir.

  python3 tool/takvim/resmi.py --cikti d/surum/resmi_takvim.json --ozet "$GITHUB_STEP_SUMMARY" --uyari uyari.md
  python3 tool/takvim/resmi.py --cikti x.json --sayfasiz   # sayfaları açmadan (deneme)

Yalnız standart kütüphane kullanır.
"""
import argparse
import datetime
import hashlib
import json
import os
import re
import sys
import urllib.request

KAYNAKLAR = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'resmi_kaynaklar.json')
UA = ('Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/124.0 Safari/537.36')

_AY = (r'(?:ocak|şubat|mart|nisan|mayıs|haziran|temmuz|ağustos|eylül|ekim|kasım|aralık|'
       r'jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|june?|july?|aug(?:ust)?|sep(?:tember)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?|'
       r'janvier|février|mars|avril|mai|juin|juillet|août|septembre|octobre|novembre|décembre|'
       r'gennaio|febbraio|marzo|aprile|maggio|giugno|luglio|agosto|settembre|ottobre|novembre|dicembre|'
       r'января|февраля|марта|апреля|мая|июня|июля|августа|сентября|октября|ноября|декабря)')
_TARIH = re.compile(
    r'\b\d{4}[-./]\d{1,2}[-./]\d{1,2}\b'            # 2027-06-13
    r'|\b\d{1,2}[./]\d{1,2}[./]\d{2,4}\b'           # 13.06.2027, 6/13/27
    r'|\b\d{1,2}\s+' + _AY + r'\.?,?\s+\d{4}\b'     # 13 Haziran 2027
    r'|\b' + _AY + r'\.?\s+\d{1,2},?\s+\d{4}\b'     # June 13, 2027
    r'|\d{4}\s*年\s*\d{1,2}\s*月\s*\d{1,2}\s*日'     # 2027年1月16日
    r'|\d{1,2}\s*月\s*\d{1,2}\s*日'                 # 1月16日
    r'|\d{4}\s*년\s*\d{1,2}\s*월\s*\d{1,2}\s*일',   # 2027년 11월 18일
    re.I)


def sonraki(oturumlar, bugun):
    """Bugünden sonraki (bugün dahil) ilk oturum; yoksa None."""
    for o in sorted(oturumlar, key=lambda x: x['tarih']):
        if o['tarih'] >= bugun:
            return o
    return None


def takvim(kaynak, bugun):
    """resmi_kaynaklar.json → (sinavlar, surekli, gecmis)."""
    out, gecmis = {}, []
    for k, v in kaynak.get('sinavlar', {}).items():
        o = sonraki(v.get('oturumlar', []), bugun)
        if o is None:
            gecmis.append(k)
            continue
        out[k] = {
            'ad': v.get('ad', ''),
            'tarih': o['tarih'],
            'basvuru': o.get('basvuru', []),
            'gec': o.get('gec', ''),
            'sonuc': o.get('sonuc', ''),
            'kurum': v['kurum'],
            'url': v['url'],
            'durum': v.get('durum', 'kesin'),
        }
    surekli = {k: {'kurum': v['kurum'], 'url': v['url']} for k, v in kaynak.get('surekli', {}).items()}
    return out, surekli, gecmis


def degisenler(eski, yeni):
    """Tarihi, başvurusu ya da durumu değişen sınavlar (yeni eklenenler dahil)."""
    return [k for k, v in sorted(yeni.items())
            if eski.get(k) is None or any(eski[k].get(x) != v.get(x) for x in ('tarih', 'basvuru', 'durum'))]


def metin(belge):
    belge = re.sub(r'(?is)<(script|style)[^>]*>.*?</\1>', ' ', belge)
    return re.sub(r'\s+', ' ', re.sub(r'<[^>]+>', ' ', belge))


def iz(belge):
    """Sayfadaki tarih ifadelerinin izi (sıra ve tekrar fark etmez)."""
    tarihler = sorted({re.sub(r'\s+', ' ', m.group(0).lower()) for m in _TARIH.finditer(metin(belge))})
    return hashlib.sha1('|'.join(tarihler).encode('utf-8')).hexdigest()[:16], len(tarihler)


def getir(url, zaman=25):
    req = urllib.request.Request(url, headers={'User-Agent': UA, 'Accept-Language': 'en,tr;q=0.8'})
    with urllib.request.urlopen(req, timeout=zaman) as r:
        veri = r.read(3_000_000)
        cs = r.headers.get_content_charset() or 'utf-8'
    try:
        return veri.decode(cs)
    except (LookupError, UnicodeDecodeError):
        return veri.decode('utf-8', 'replace')


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument('--cikti', required=True, help='surum/resmi_takvim.json')
    ap.add_argument('--kaynaklar', default=KAYNAKLAR)
    ap.add_argument('--ozet', help='GitHub iş özeti dosyası')
    ap.add_argument('--uyari', help='kontrol gereken sınavlar (markdown); yoksa oluşturulmaz')
    ap.add_argument('--bugun', default=datetime.date.today().isoformat())
    ap.add_argument('--sayfasiz', action='store_true', help='resmî sayfaları açma')
    a = ap.parse_args(argv)

    def ozet(s):
        print(s)
        if a.ozet:
            with open(a.ozet, 'a', encoding='utf-8') as f:
                f.write(s + '\n')

    kaynak = json.load(open(a.kaynaklar, encoding='utf-8'))
    yeni, surekli, gecmis = takvim(kaynak, a.bugun)
    onceki = {}
    if os.path.exists(a.cikti):
        try:
            onceki = json.load(open(a.cikti, encoding='utf-8'))
        except Exception:  # noqa: BLE001
            onceki = {}
    dg = degisenler(onceki.get('sinavlar', {}), yeni)
    ozet(f'### Diğer resmî sınav takvimleri\n{len(yeni)} sınavın resmî tarihi, {len(surekli)} sürekli sınav.')
    for k in dg:
        v = yeni[k]
        ozet(f'- {k}: {v["tarih"]} ({v["kurum"]}, {v["durum"]})')

    uyarilar = []
    for k in gecmis:
        v = kaynak['sinavlar'][k]
        uyarilar.append(f'- **{k}**: kayıtlı oturumların hepsi geçti; {v["kurum"]} yeni tarihi ilan ettiyse ekleyin: {v["url"]}')

    # Resmî sayfaların tarih izi.
    izler = dict(onceki.get('izler', {}))
    if not a.sayfasiz:
        adresler = {}
        for k, v in list(kaynak.get('sinavlar', {}).items()) + list(kaynak.get('surekli', {}).items()):
            adresler.setdefault(v['url'], []).append(k)
        for url, kimlikler in sorted(adresler.items()):
            try:
                h, n = iz(getir(url))
            except Exception as e:  # noqa: BLE001
                ozet(f'- açılamadı: {url} ({str(e)[:80]})')
                continue
            eski = izler.get(url)
            izler[url] = h
            if n and eski and eski != h and any(k in kaynak.get('sinavlar', {}) for k in kimlikler):
                uyarilar.append(f'- **{", ".join(kimlikler)}**: resmî sayfadaki tarihler değişti, kontrol edin: {url}')

    if uyarilar:
        ozet('::warning::Kontrol gereken sınav takvimleri var:\n' + '\n'.join(uyarilar))
        if a.uyari:
            with open(a.uyari, 'w', encoding='utf-8') as f:
                f.write(f'{a.bugun} denetimi (tool/takvim/resmi_kaynaklar.json elle güncellenir):\n\n' + '\n'.join(uyarilar) + '\n')

    simdi = datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0).isoformat()
    veri = {
        'son_kontrol': simdi,
        'son_degisim': simdi if dg else onceki.get('son_degisim', simdi),
        'surum': (onceki.get('surum', 0) + 1) if dg else onceki.get('surum', 1),
        'degisenler': dg if dg else onceki.get('degisenler', []),
        'dogrulandi': kaynak.get('dogrulandi', ''),
        'sinavlar': dict(sorted(yeni.items())),
        'surekli': dict(sorted(surekli.items())),
        'izler': dict(sorted(izler.items())),
    }
    os.makedirs(os.path.dirname(a.cikti) or '.', exist_ok=True)
    with open(a.cikti, 'w', encoding='utf-8') as f:
        json.dump(veri, f, ensure_ascii=False, indent=1)
        f.write('\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
