#!/usr/bin/env python3
"""Netice müzik arşivi: telifsiz klasik müzik kayıtlarını hazırlar.

Besteler kamu malı olsa da kaydın (icranın) da serbest olması gerekir. Bu
betik her eser için Wikimedia Commons'ta arama yapar, yalnızca dosyanın
KENDİ lisansı "Public domain" ya da "CC0" olanları kabul eder (CC BY, CC BY-SA
ve diğerleri reddedilir), seçilen kaydı indirip MP3'e çevirir ve kaynak ile
lisansı muzik.json ve KAYNAKLAR.md dosyalarına yazar.

Çıktı: build/muzik/ (GitHub Actions bunu "muzik-arsivi" sürümüne yükler,
uygulama dosyaları oradan akışla çalar ya da isteğe bağlı indirir).

Kullanım: python3 tool/muzik/hazirla.py [--yalniz-liste]
"""
import json
import os
import re
import subprocess
import sys
import time
import urllib.parse
import urllib.request

API = 'https://commons.wikimedia.org/w/api.php'
UA = 'NeticeMusicBuilder/1.0 (https://github.com/emrgngr/netice)'
OUT = 'build/muzik'

# Eserler: kimlik, ad, besteci, arama sorguları (sırayla denenir),
# kabul edilen süre aralığı (saniye) ve dosya adında aranacak sözcükler.
ESERLER = json.load(open(os.path.join(os.path.dirname(__file__), 'eserler.json'), encoding='utf-8'))

KABUL = ('public domain', 'cc0', 'pd')


def api(**params):
    params.update(format='json', formatversion='2')
    url = API + '?' + urllib.parse.urlencode(params)
    for i in range(5):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': UA})
            with urllib.request.urlopen(req, timeout=60) as r:
                return json.load(r)
        except Exception as e:  # ağ hatası: biraz bekleyip yeniden dene
            print('  api hatası:', e, file=sys.stderr)
            time.sleep(3 * (i + 1))
    return {}


def temiz(html):
    """extmetadata alanlarındaki HTML'i düz metne çevirir."""
    t = re.sub(r'<[^>]+>', '', html or '')
    t = t.replace('&nbsp;', ' ').replace('&amp;', '&').replace('&quot;', '"').replace('&#039;', "'")
    return re.sub(r'\s+', ' ', t).strip()


def lisans_uygun(meta):
    ad = temiz(meta.get('LicenseShortName', {}).get('value', '')).lower()
    if not ad:
        return False, ad
    # "CC BY", "CC BY-SA", "GFDL" vb. atıf/paylaşım şartı olanlar reddedilir.
    if re.search(r'\bby\b|gfdl|gpl|fal|art libre|sa\b', ad):
        return False, ad
    return ad.startswith(KABUL), ad


def sure(info):
    for m in info.get('metadata') or []:
        if m.get('name') in ('length', 'playtime_seconds', 'duration'):
            try:
                return float(m['value'])
            except (TypeError, ValueError):
                pass
    return 0.0


def baslikla(baslik):
    """Tam dosya adıyla tek kayıt (aramadan)."""
    r = api(action='query', titles=baslik, prop='imageinfo',
            iiprop='url|size|mime|extmetadata|metadata',
            iiextmetadatafilter='LicenseShortName|LicenseUrl|Artist|Credit|UsageTerms|ImageDescription')
    return [p for p in (r.get('query') or {}).get('pages') or [] if p.get('imageinfo')]


def adaylar(sorgu):
    r = api(action='query', generator='search', gsrnamespace=6, gsrlimit=30,
            gsrsearch=sorgu + ' filetype:audio', prop='imageinfo',
            iiprop='url|size|mime|extmetadata|metadata',
            iiextmetadatafilter='LicenseShortName|LicenseUrl|Artist|Credit|UsageTerms|ImageDescription')
    return (r.get('query') or {}).get('pages') or []


def sec(eser, tani=None):
    """Uygun adayları puana göre sıralı döndürür (aynı dosya bir kez).
    [tani] listesi verilirse elenen adaylar ve nedenleri eklenir."""
    goruldu = {}
    for sorgu in eser.get('sorgular') or [None]:
        for p in (baslikla(eser['baslik']) if eser.get('baslik') else adaylar(sorgu)):
            ii = (p.get('imageinfo') or [{}])[0]
            if not ii or p['title'] in goruldu:
                continue
            meta = ii.get('extmetadata') or {}
            uygun, lisans = lisans_uygun(meta)
            baslik = p['title']
            s = sure(ii)
            if tani is not None:
                tani.append(f"{baslik} | {lisans or '?'} | {int(s)} sn | {ii.get('mime')}")
            if not uygun:
                continue
            if not str(ii.get('mime', '')).startswith(('audio/ogg', 'audio/mpeg', 'audio/flac', 'audio/x-flac', 'audio/wav',
                                                        'audio/x-wav', 'audio/webm', 'application/ogg', 'video/ogg', 'video/webm')):
                continue
            if not (eser.get('min', 90) <= s <= eser.get('max', 600)):
                continue
            ad = baslik.lower()
            aciklama = temiz(meta.get('ImageDescription', {}).get('value', '')).lower()
            # Her zorunlu öğe "a|b" biçiminde seçenek içerebilir; biri yeterli.
            if any(not any(k in ad or (eser.get('aciklamada') and k in aciklama) for k in z.lower().split('|'))
                   for z in eser.get('zorunlu', [])):
                continue
            if any(k.lower() in ad for k in eser.get('yasak', [])):
                continue
            puan = sum(3 for k in eser.get('tercih', []) if k.lower() in ad)
            if 'musopen' in ad or 'musopen' in temiz(meta.get('Credit', {}).get('value', '')).lower():
                puan += 2
            if (ii.get('size') or 0) > 40_000_000:
                puan -= 5
            goruldu[baslik] = (puan, -abs(s - eser.get('ideal', 240)), baslik, ii, meta, lisans, s)
    return sorted(goruldu.values(), key=lambda a: a[:2], reverse=True)


def dosyadan_ad(baslik):
    """'File:Tanburi Cemil Bey - Kürdili Hicazkâr Taksim.ogg' -> okunur ad."""
    ad = re.sub(r'^File:', '', baslik)
    ad = re.sub(r'\.(ogg|oga|mp3|flac|wav|webm)$', '', ad, flags=re.I)
    return ad.replace('_', ' ').strip()


def indir(url, yol):
    for i in range(5):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': UA})
            with urllib.request.urlopen(req, timeout=300) as r, open(yol, 'wb') as f:
                while True:
                    b = r.read(1 << 16)
                    if not b:
                        break
                    f.write(b)
            return True
        except Exception as e:
            print('  indirme hatası:', e, file=sys.stderr)
            time.sleep(5 * (i + 1))
    return False


def hazirla_parca(kayit, ii, yalniz_liste):
    if yalniz_liste:
        return True
    uzanti = os.path.splitext(urllib.parse.urlparse(ii['url']).path)[1] or '.ogg'
    ham = os.path.join('build/muzik_ham', kayit['id'] + uzanti)
    if not indir(ii['url'], ham):
        print('  indirilemedi, atlandı')
        return False
    hedef = os.path.join(OUT, kayit['dosya'])
    # Arka plan müziği: stereo 112 kbps MP3, ses düzeyi eşitlenmiş ve
    # sessiz başlangıç/bitiş kırpılmış. MP3 tüm platformlarda çalar.
    r = subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', ham, '-vn', '-ac', '2', '-ar', '44100',
                        '-af', 'silenceremove=start_periods=1:start_threshold=-55dB,areverse,'
                               'silenceremove=start_periods=1:start_threshold=-55dB,areverse,'
                               'loudnorm=I=-20:TP=-2:LRA=14',
                        '-b:a', '112k', '-map_metadata', '-1',
                        '-metadata', f"title={kayit['ad']}", '-metadata', f"artist={kayit['besteci']}",
                        hedef])
    if r.returncode != 0 or not os.path.exists(hedef):
        print('  dönüştürülemedi, atlandı')
        return False
    kayit['boyut'] = os.path.getsize(hedef)
    return True


def main():
    yalniz_liste = '--yalniz-liste' in sys.argv
    os.makedirs(OUT, exist_ok=True)
    os.makedirs('build/muzik_ham', exist_ok=True)
    parcalar = []
    kullanilan = set()
    for e in ESERLER:
        print('•', e['ad'], '-', e['besteci'])
        if e.get('kesif'):
            # Keşif: yalnız uygun (PD/CC0, süresi uygun) adayları listeler, seçmez.
            for a in sec(e):
                print(f"    keşif: {a[2]} | {a[5]} | {int(a[6])} sn | {temiz(a[4].get('Artist', {}).get('value', ''))[:60]}")
            continue
        tani = []
        secilenler = [a for a in sec(e, tani) if a[2] not in kullanilan][:e.get('adet', 1)]
        kullanilan.update(a[2] for a in secilenler)
        if not secilenler:
            print('  UYGUN KAYIT YOK (yalnız Public domain / CC0 kabul edilir), atlandı')
            for t in tani[:25]:
                print('    aday:', t)
            continue
        for sira, s in enumerate(secilenler):
            _, _, baslik, ii, meta, lisans, saniye = s
            kimlik = e['id'] if sira == 0 else f"{e['id']}_{sira + 1}"
            sanatci = temiz(meta.get('Artist', {}).get('value', '')) or temiz(meta.get('Credit', {}).get('value', ''))
            print(f'  seçildi: {baslik} | {lisans} | {int(saniye)} sn | {sanatci[:80]}')
            kayit = {
                'id': kimlik,
                'ad': dosyadan_ad(baslik) if e.get('ad_dosyadan') else e['ad'],
                'besteci': e['besteci'],
                'tur': e.get('tur', 'bati'),
                'icra': sanatci[:120],
                'lisans': temiz(meta.get('LicenseShortName', {}).get('value', '')),
                'lisansAdresi': temiz(meta.get('LicenseUrl', {}).get('value', '')),
                'kaynak': ii.get('descriptionurl') or ('https://commons.wikimedia.org/wiki/' + urllib.parse.quote(baslik.replace(' ', '_'))),
                'dosya': kimlik + '.mp3',
                'sure': int(round(saniye)),
            }
            if hazirla_parca(kayit, ii, yalniz_liste):
                parcalar.append(kayit)

    if not parcalar:
        sys.exit('Hiç parça hazırlanamadı')
    liste = {'surum': int(time.time()), 'parcalar': parcalar}
    with open(os.path.join(OUT, 'muzik.json'), 'w', encoding='utf-8') as f:
        json.dump(liste, f, ensure_ascii=False, indent=1)
    with open(os.path.join(OUT, 'KAYNAKLAR.md'), 'w', encoding='utf-8') as f:
        f.write('# Netice müzik arşivi: kaynaklar ve lisanslar\n\n')
        f.write('Tüm besteler kamu malıdır. Kayıtların her biri Wikimedia Commons\'ta '
                '"Public domain" ya da "CC0" lisansıyla yayımlanmıştır; atıf şartı yoktur, '
                'yine de kaynaklar aşağıda belirtilmiştir.\n\n')
        f.write('| Eser | Besteci | Tür | İcra | Lisans | Kaynak |\n|---|---|---|---|---|---|\n')
        for p in parcalar:
            f.write(f"| {p['ad']} | {p['besteci']} | {'Türk müziği' if p['tur'] == 'turk' else 'Batı klasik'} | {p['icra'] or '-'} | {p['lisans']} | {p['kaynak']} |\n")
    toplam = sum(p.get('boyut', 0) for p in parcalar)
    print(f'\n{len(parcalar)}/{len(ESERLER)} parça hazır, toplam {toplam / 1e6:.1f} MB')


if __name__ == '__main__':
    main()
