#!/usr/bin/env python3
"""Netice videolarını YouTube kanalına yükler (YouTube Data API v3).

Ne yükler (dil başına 19 video):
  * Netice Akademi tam video (Netice_Akademi_<dil>.mp4, bölüm zamanlarıyla)
  * Netice Akademi 14 bölüm (Netice_Akademi_YouTube_<dil>.zip içindeki mp4 + hazır başlık/açıklama)
  * Tanıtım: yatay 16:9, dikey 9:16, 15 sn ve 30 sn dikey reklam (Shorts)
Her dil için iki oynatma listesi: "Netice Akademi · <dil>" ve "Netice tanıtım videoları · <dil>".

Kota: yükleme günde 100 video (ayrı kova), liste/güncelleme işlemleri günde 10.000 birim.
Durum dosyası (anahtar -> video kimliği) her işten sonra saklanır; iş kota bitince
durur, sonraki çalışmada kaldığı yerden devam eder. Aynı video iki kez yüklenmez.

Kimlik: YOUTUBE_TOKEN ortam değişkeni, JSON {"client_id","client_secret","refresh_token"}.

Kullanım:
  yukle.py --durum youtube_durum.json --diller tr --gorunurluk unlisted [--en-fazla 95]
  yukle.py --durum youtube_durum.json --diller tr --yayinla      (yüklenenleri herkese açık yap)
  yukle.py --plan --diller tr                                     (yalnız listeyi göster)
"""
import argparse
import json
import os
import re
import shutil
import sys
import tempfile
import time
import urllib.request
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REPO = os.environ.get('GITHUB_REPOSITORY', 'emrgngr/netice')
DL = f'https://github.com/{REPO}/releases/download'
SIRA = ['tr', 'en', 'de', 'es', 'fr', 'it', 'pt', 'ru', 'ar', 'az', 'id', 'hi', 'ja', 'ko', 'zh']
METIN = json.load(open(f'{ROOT}/tool/youtube/metinler.json', encoding='utf-8'))
EGITIM = 27  # YouTube kategori: Eğitim


def akademi(dil):
    return json.load(open(f'{ROOT}/tool/video/akademi_{dil}.json', encoding='utf-8'))


def temizle(s, n):
    """YouTube başlık/açıklamada < > kabul etmez; uzunluk sınırı."""
    s = s.replace('<', '‹').replace('>', '›').strip()
    if n == 100 and len(s) > 100:
        s = s[:99].rstrip() + '…'
    while len(s.encode('utf-8')) > n:
        s = s[:-1]
    return s


def etiketler(dil):
    t = akademi(dil)['sunum']
    tags = ['Netice', 'Netice Akademi'] + [h.lstrip('#') for h in t['yt_etiketler'].split() if h.startswith('#')]
    out, n = [], 0
    for x in dict.fromkeys(tags):
        if n + len(x) + 3 > 480:
            break
        out.append(x)
        n += len(x) + 3
    return out


def alt_bilgi(dil):
    t = akademi(dil)['sunum']
    return '\n'.join([f"📲 {t['yt_indir']}", '🌐 www.neticeoptik.com', '✉️ info@neticeoptik.com', '',
                      t['yt_tanim'], '', t['yt_etiketler']])


def plan(dil):
    """Bu dilin videoları, sırayla: (anahtar, tür, kaynak, liste)."""
    out = [(f'akademi_{dil}_00', 'akademi_tam', ('netice-akademi', f'Netice_Akademi_{dil}.mp4'), 'akademi')]
    for no in range(1, 15):
        out.append((f'akademi_{dil}_{no:02d}', 'akademi_bolum', ('zip', no), 'akademi'))
    for tur, ad, ls in (('yatay', f'egitim_{dil}.mp4', 'tanitim'), ('dikey', f'egitim_{dil}_dikey.mp4', 'tanitim'),
                        ('r15', f'egitim_{dil}_reklam15_dikey.mp4', 'shorts'),
                        ('r30', f'egitim_{dil}_reklam30_dikey.mp4', 'shorts')):
        out.append((f'tanitim_{dil}_{tur}', tur, ('egitim-videolari', ad), ls))
    return out


class Kaynak:
    """Release dosyalarını indirir; Akademi YouTube zip'ini dil başına bir kez açar."""

    def __init__(self):
        self.tmp = tempfile.mkdtemp(prefix='yt_')
        self.zipler = {}

    def indir(self, tag, ad):
        p = f'{self.tmp}/{ad}'
        if not os.path.exists(p):
            for i in range(4):
                try:
                    with urllib.request.urlopen(f'{DL}/{tag}/{urllib.request.quote(ad)}', timeout=120) as r, open(p, 'wb') as f:
                        shutil.copyfileobj(r, f, 1 << 20)
                    break
                except Exception as e:  # noqa: BLE001
                    print('indirme yeniden:', ad, e)
                    time.sleep(10 * (i + 1))
            else:
                raise RuntimeError(f'indirilemedi: {tag}/{ad}')
        return p

    def zip(self, dil):
        if dil not in self.zipler:
            p = self.indir('netice-akademi', f'Netice_Akademi_YouTube_{dil}.zip')
            d = f'{self.tmp}/zip_{dil}'
            with zipfile.ZipFile(p) as z:
                z.extractall(d)
            os.remove(p)
            root = os.path.join(d, os.listdir(d)[0])
            self.zipler[dil] = root
        return self.zipler[dil]

    def sil(self, p):
        if p.startswith(self.tmp) and os.path.exists(p) and '/zip_' not in p:
            os.remove(p)


def bolum_metni(kok, no, dil):
    txt = next(f for f in sorted(os.listdir(kok)) if f.startswith(f'{no:02d}_') and f.endswith('.txt'))
    s = open(f'{kok}/{txt}', encoding='utf-8').read()
    t = akademi(dil)['sunum']
    m = re.match(rf"{re.escape(t['yt_baslik_etiket'])}:\n(.*?)\n\n{re.escape(t['yt_aciklama_etiket'])}:\n(.*)", s, re.S)
    if not m:
        raise RuntimeError(f'metin okunamadı: {txt}')
    return m.group(1).strip(), m.group(2).strip(), f'{kok}/{txt[:-4]}.mp4'


def tam_metni(kok, dil):
    t = akademi(dil)['sunum']
    s = open(f'{kok}/00_README.txt', encoding='utf-8').read()
    alt = s.split(t['yt_tam'], 1)[1].strip()
    baslik, aciklama = alt.split('\n', 1)
    return baslik.strip(), aciklama.strip()


def liste_url(durum, dil, ad):
    pid = durum['listeler'].get(f'{ad}_{dil}')
    return f'https://www.youtube.com/playlist?list={pid}' if pid else ''


def metadata(kaynak, durum, dil, anahtar, tur, src):
    """(başlık, açıklama, dosya yolu)"""
    m = METIN[dil]
    if tur == 'akademi_bolum':
        b, a, p = bolum_metni(kaynak.zip(dil), src[1], dil)
        u = liste_url(durum, dil, 'akademi')
        if u:
            a = a.replace(alt_bilgi(dil).split('\n')[0], f'▶️ {u}\n\n' + alt_bilgi(dil).split('\n')[0], 1)
        return '🎓 ' + b, a, p
    if tur == 'akademi_tam':
        b, a = tam_metni(kaynak.zip(dil), dil)
        u = liste_url(durum, dil, 'akademi')
        ek = f"{m['tam_bolumler']}\n▶️ {u}\n\n" if u else ''
        return '🎓 ' + b, f'{a}\n\n{ek}{alt_bilgi(dil)}', kaynak.indir(*src)
    b = m[tur]
    u = liste_url(durum, dil, 'akademi')
    ek = f"\n\n{m['akademi_link']}\n▶️ {u}" if u else ''
    a = f"{m['aciklama']}{ek}\n\n{alt_bilgi(dil)}"
    if tur in ('r15', 'r30'):
        a += ' #Shorts'
        b = '🎯 ' + b
    return b, a, kaynak.indir(*src)


# ---------------------------------------------------------------- YouTube

class KotaBitti(Exception):
    pass


def servis():
    from google.oauth2.credentials import Credentials
    from googleapiclient.discovery import build
    k = json.loads(os.environ['YOUTUBE_TOKEN'])
    cred = Credentials(None, refresh_token=k['refresh_token'], client_id=k['client_id'],
                       client_secret=k['client_secret'], token_uri='https://oauth2.googleapis.com/token')
    return build('youtube', 'v3', credentials=cred, cache_discovery=False)


def cagir(istek):
    from googleapiclient.errors import HttpError
    for i in range(5):
        try:
            return istek.execute()
        except HttpError as e:
            s = str(e)
            if 'quotaExceeded' in s or 'uploadLimitExceeded' in s or ('rateLimitExceeded' in s and i == 4):
                raise KotaBitti(s) from e
            if e.resp.status in (500, 502, 503, 504) or 'rateLimitExceeded' in s:
                time.sleep(15 * (i + 1))
                continue
            raise
    raise RuntimeError('istek başarısız')


def yukle_video(yt, dosya, baslik, aciklama, dil, gizlilik, tags):
    from googleapiclient.errors import HttpError
    from googleapiclient.http import MediaFileUpload
    yd = METIN[dil]['yt_dil']
    body = {
        'snippet': {'title': temizle(baslik, 100), 'description': temizle(aciklama, 5000), 'tags': tags,
                    'categoryId': str(EGITIM), 'defaultLanguage': yd, 'defaultAudioLanguage': yd},
        'status': {'privacyStatus': gizlilik, 'selfDeclaredMadeForKids': False, 'embeddable': True,
                   'license': 'youtube'},
    }
    media = MediaFileUpload(dosya, mimetype='video/mp4', chunksize=32 << 20, resumable=True)
    req = yt.videos().insert(part='snippet,status', body=body, media_body=media, notifySubscribers=False)
    resp, hata = None, 0
    while resp is None:
        try:
            st, resp = req.next_chunk()
        except HttpError as e:
            s = str(e)
            if 'quotaExceeded' in s or 'uploadLimitExceeded' in s:
                raise KotaBitti(s) from e
            if e.resp.status in (500, 502, 503, 504) and hata < 8:
                hata += 1
                time.sleep(10 * hata)
                continue
            raise
        except (ConnectionError, TimeoutError, OSError):
            if hata >= 8:
                raise
            hata += 1
            time.sleep(10 * hata)
    return resp['id']


def liste_basligi(dil, ad):
    m = METIN[dil]
    if ad == 'akademi':
        return m['liste_akademi'], akademi(dil)['sunum']['yt_tam_aciklama']
    if ad == 'shorts':
        return f"Netice Shorts · {m['dil']}", m['liste_tanitim_aciklama']
    return m['liste_tanitim'], m['liste_tanitim_aciklama']


def mevcut_listeler(yt, durum):
    """Kanalda zaten olan oynatma listeleri (başlık -> kimlik); aynı adlı liste yeniden açılmaz."""
    if '_mevcut' not in durum:
        out, tok = {}, None
        while True:
            r = cagir(yt.playlists().list(part='snippet', mine=True, maxResults=50, pageToken=tok))
            out.update({i['snippet']['title'].strip().casefold(): i['id'] for i in r.get('items', [])})
            tok = r.get('nextPageToken')
            if not tok:
                break
        durum['_mevcut'] = out
    return durum['_mevcut']


def liste(yt, durum, dil, ad, gizlilik):
    k = f'{ad}_{dil}'
    if k in durum['listeler']:
        return durum['listeler'][k]
    m = METIN[dil]
    baslik, aciklama = liste_basligi(dil, ad)
    var = mevcut_listeler(yt, durum).get(temizle(baslik, 150).casefold())
    if var:
        durum['listeler'][k] = var
        return var
    aciklama += '\n\n🌐 www.neticeoptik.com'
    r = cagir(yt.playlists().insert(part='snippet,status', body={
        'snippet': {'title': temizle(baslik, 150), 'description': temizle(aciklama, 5000),
                    'defaultLanguage': m['yt_dil']},
        'status': {'privacyStatus': gizlilik}}))
    durum['listeler'][k] = r['id']
    return r['id']


def listeye_ekle(yt, durum, anahtar):
    v = durum['videolar'][anahtar]
    if v.get('liste_ogesi'):
        return
    from googleapiclient.errors import HttpError
    for i in range(6):
        try:
            r = cagir(yt.playlistItems().insert(part='snippet', body={'snippet': {
                'playlistId': v['liste'],
                'resourceId': {'kind': 'youtube#video', 'videoId': v['id']}}}))
            v['liste_ogesi'] = r['id']
            return
        except HttpError as e:
            # Yeni yüklenen video birkaç saniye "bulunamadı" dönebilir; sonraki çalışmada da tamamlanır.
            if 'videoNotFound' not in str(e):
                raise
            time.sleep(20 * (i + 1))
    print('listeye eklenemedi (sonra denenecek):', anahtar)


# ---------------------------------------------------------------- ana akış

def kaydet(durum, yol):
    durum = {k: v for k, v in durum.items() if not k.startswith('_')}
    durum['guncellendi'] = time.strftime('%Y-%m-%d %H:%M:%S UTC', time.gmtime())
    tmp = yol + '.tmp'
    json.dump(durum, open(tmp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    os.replace(tmp, yol)


def ozet(durum, diller, yol):
    satir = ['# YouTube yükleme durumu', '',
             '| Dil | Yüklenen | Herkese açık | Akademi | Tanıtım | Shorts |', '|---|---|---|---|---|---|']
    for d in diller:
        ks = [k for k, *_ in plan(d)]
        y = [k for k in ks if k in durum['videolar']]
        a = [k for k in y if durum['videolar'][k].get('gizlilik') == 'public']
        satir.append(f"| {d} | {len(y)}/{len(ks)} | {len(a)} | {liste_url(durum, d, 'akademi') or '-'} | "
                     f"{liste_url(durum, d, 'tanitim') or '-'} | {liste_url(durum, d, 'shorts') or '-'} |")
    if durum.get('son_hata'):
        satir += ['', f"Son hata: {durum['son_hata']}"]
    s = '\n'.join(satir) + '\n'
    print(s)
    if yol:
        open(yol, 'a', encoding='utf-8').write(s)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--durum', default='youtube_durum.json')
    ap.add_argument('--diller', default=','.join(SIRA))
    ap.add_argument('--gorunurluk', default='unlisted', choices=['private', 'unlisted', 'public'])
    ap.add_argument('--en-fazla', type=int, default=95)
    ap.add_argument('--yayinla', action='store_true', help='yüklenenleri herkese açık yap')
    ap.add_argument('--plan', action='store_true')
    ap.add_argument('--ozet')
    a = ap.parse_args()
    diller = [d for d in (x.strip() for x in a.diller.split(',')) if d]
    for d in diller:
        if d not in METIN:
            sys.exit(f'bilinmeyen dil: {d}')

    if a.plan:
        for d in diller:
            for k, tur, src, ls in plan(d):
                print(d, k, tur, src, ls)
        return

    durum = json.load(open(a.durum, encoding='utf-8')) if os.path.exists(a.durum) else {}
    durum.setdefault('videolar', {})
    durum.setdefault('listeler', {})
    durum.pop('son_hata', None)
    yt = servis()
    kaynak = Kaynak()
    yuklenen = 0
    try:
        if a.yayinla:
            for d in diller:
                for ad in ('akademi', 'tanitim', 'shorts'):
                    pid = durum['listeler'].get(f'{ad}_{d}')
                    if pid and durum.get('liste_acik', {}).get(pid) != 'public':
                        cagir(yt.playlists().update(part='snippet,status', body={
                            'id': pid, 'snippet': cagir(yt.playlists().list(part='snippet', id=pid))['items'][0]['snippet'],
                            'status': {'privacyStatus': 'public'}}))
                        durum.setdefault('liste_acik', {})[pid] = 'public'
                for k, *_ in plan(d):
                    v = durum['videolar'].get(k)
                    if v and v.get('gizlilik') != 'public':
                        cagir(yt.videos().update(part='status', body={'id': v['id'], 'status': {
                            'privacyStatus': 'public', 'selfDeclaredMadeForKids': False,
                            'embeddable': True, 'license': 'youtube'}}))
                        v['gizlilik'] = 'public'
                        print('herkese açık:', k)
                kaydet(durum, a.durum)
            return

        for d in diller:
            tags = etiketler(d)
            # Önce eksik liste öğelerini tamamla (önceki çalışmada kota bitmiş olabilir).
            for k, *_ in plan(d):
                if k in durum['videolar']:
                    listeye_ekle(yt, durum, k)
            for k, tur, src, ls in plan(d):
                if k in durum['videolar']:
                    continue
                if yuklenen >= a.en_fazla:
                    raise KotaBitti(f'bu çalışmanın sınırı ({a.en_fazla}) doldu')
                pid = liste(yt, durum, d, ls, a.gorunurluk)
                kaydet(durum, a.durum)
                baslik, aciklama, dosya = metadata(kaynak, durum, d, k, tur, src)
                print(f'yükleniyor: {k} · {baslik} ({os.path.getsize(dosya) >> 20} MB)', flush=True)
                vid = yukle_video(yt, dosya, baslik, aciklama, d, a.gorunurluk, tags)
                yuklenen += 1
                durum['videolar'][k] = {'id': vid, 'liste': pid, 'gizlilik': a.gorunurluk,
                                        'baslik': baslik, 'url': f'https://youtu.be/{vid}'}
                kaydet(durum, a.durum)
                print(f'  -> https://youtu.be/{vid}', flush=True)
                kaynak.sil(dosya)
                listeye_ekle(yt, durum, k)
                kaydet(durum, a.durum)
            if d in kaynak.zipler:
                shutil.rmtree(os.path.dirname(kaynak.zipler.pop(d)), ignore_errors=True)
    except KotaBitti as e:
        durum['son_hata'] = 'kota/sınır: ' + str(e)[:300]
        print('DURDU (sonraki çalışmada devam):', e)
    finally:
        kaydet(durum, a.durum)
        ozet(durum, diller, a.ozet)
        shutil.rmtree(kaynak.tmp, ignore_errors=True)


if __name__ == '__main__':
    main()
