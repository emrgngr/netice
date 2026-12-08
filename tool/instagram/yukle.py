#!/usr/bin/env python3
"""Netice dikey videolarını Instagram hesabına Reels olarak yükler (Instagram API, Instagram ile giriş).

Ne yükler:
  * Her dil: dikey tanıtım (egitim_<dil>_dikey.mp4), 15 sn ve 30 sn dikey reklam
  * Türkçe: Netice Akademi dikey 14 bölüm (netice-akademi-dikey sürümü)
  * Dikey tanıtımın profil kapağı o dilin kapak görseli (kapak_<dil>_hikaye.png)
  * --hikaye ile her dil için 2 hikâye: dil kapağı (görsel) + 30 sn reklam (video).
    Bunlar dil başına bir "Öne Çıkan" yapmak için; Öne Çıkan'ı API açamaz, telefondan
    eklenir (kapak olarak kapak_<dil>_kare.png seçilir).
Videolar GitHub sürüm adreslerinden Instagram'a adresle verilir (video_url); Instagram
adresten alamazsa dosya indirilip doğrudan gönderilir (upload_type=resumable).

Sıra: Instagram profilinde en son paylaşılan en üstte görünür. Bu yüzden önce Akademi
bölümleri sondan başa (14 → 1), en son tanıtım ve reklamlar paylaşılır; profilde üstte
reklamlar ve tanıtım, altında Akademi 1, 2, 3… sırasıyla görünür.

Sınır: 24 saatte 100 paylaşım (API). Betik her paylaşımdan önce kalan hakkı sorar,
hak bitince durur; durum dosyası (anahtar -> medya kimliği) sayesinde sonraki çalışma
kaldığı yerden sürer, aynı video iki kez paylaşılmaz.

Kimlik: INSTAGRAM_TOKEN ortam değişkeni (uzun ömürlü erişim belirteci, 60 gün).
--yenile verilirse belirteç yenilenir ve yenisi --token-dosya dosyasına yazılır.

Kullanım:
  yukle.py --plan --diller tr                          (yalnız listeyi ve metinleri göster)
  yukle.py --durum instagram_durum.json --diller tr [--en-fazla 20]
"""
import argparse
import json
import os
import re
import sys
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REPO = os.environ.get('GITHUB_REPOSITORY', 'emrgngr/netice')
DL = f'https://github.com/{REPO}/releases/download'
API = 'https://graph.instagram.com/' + os.environ.get('INSTAGRAM_API_SURUM', 'v23.0')
SIRA = ['tr', 'en', 'de', 'es', 'fr', 'it', 'pt', 'ru', 'ar', 'az', 'id', 'hi', 'ja', 'ko', 'zh']
METIN = json.load(open(f'{ROOT}/tool/instagram/metinler.json', encoding='utf-8'))
AKADEMI_DIKEY = {'tr'}  # netice-akademi-dikey sürümünde bölüm videosu olan diller
# Dil kapakları (tool/instagram/kapak/kapak_<dil>_<hikaye|kare>.png) herkese açık raw adresten verilir.
KAPAK_DAL = os.environ.get('INSTAGRAM_KAPAK_DAL', 'ilk-surum')


def kapak_url(dil, tur='hikaye'):
    return f'https://raw.githubusercontent.com/{REPO}/{KAPAK_DAL}/tool/instagram/kapak/kapak_{dil}_{tur}.png'


def akademi(dil):
    return json.load(open(f'{ROOT}/tool/video/akademi_{dil}.json', encoding='utf-8'))


def etiketler(dil, ek=()):
    """En fazla 30 hashtag (Instagram sınırı)."""
    t = [h for h in akademi(dil)['sunum']['yt_etiketler'].split() if h.startswith('#')]
    out = list(dict.fromkeys(['#Netice'] + t + list(ek) + ['#Reels']))
    return ' '.join(out[:30])


def alt_bilgi(dil, ek=()):
    m = METIN[dil]
    t = akademi(dil)['sunum']
    return '\n'.join([f"📲 {m['link']}", '🌐 www.neticeoptik.com', '', t['yt_tanim'], '', etiketler(dil, ek)])


def kirp(s):
    """Açıklama sınırı 2.200 karakter."""
    return s if len(s) <= 2200 else s[:2199].rstrip() + '…'


def plan(dil, hikaye=False):
    """Bu dilin videoları, paylaşım sırasıyla: (anahtar, tür, (sürüm, dosya), bölüm no)."""
    if hikaye:
        return [(f'hikaye_{dil}_kapak', 'hikaye_kapak', None, None),
                (f'hikaye_{dil}_video', 'hikaye_video', ('egitim-videolari', f'egitim_{dil}_reklam30_dikey.mp4'), None)]
    out = []
    if dil in AKADEMI_DIKEY:
        for no in range(14, 0, -1):
            out.append((f'akademi_{dil}_{no:02d}', 'akademi', ('netice-akademi-dikey', f'akademi_9x16_{dil}_{no:02d}.mp4'), no))
    for tur, ad in (('dikey', f'egitim_{dil}_dikey.mp4'), ('r30', f'egitim_{dil}_reklam30_dikey.mp4'),
                    ('r15', f'egitim_{dil}_reklam15_dikey.mp4')):
        out.append((f'tanitim_{dil}_{tur}', tur, ('egitim-videolari', ad), None))
    return out


def aciklama(dil, tur, no):
    m = METIN[dil]
    if tur.startswith('hikaye'):
        return ''  # hikâyede açıklama olmaz
    if tur == 'akademi':
        a = akademi(dil)
        t = a['sunum']
        b = next(x for x in a['bolumler'] if x['no'] == no)
        satir = [f"🎓 {a['ad']} {no}/14 · {b['ad']}", '', t['yt_giris'].format(no, b['ad'])]
        if b.get('ogrenecekler'):
            satir += ['', t['yt_ogrenecekler']] + [f'✅ {x}' for x in b['ogrenecekler']]
        satir += ['', m['akademi_seri'].format(14), '', alt_bilgi(dil, ['#NeticeAkademi'])]
        return kirp('\n'.join(satir))
    bas = ('🎯 ' if tur in ('r15', 'r30') else '📱 ') + m[tur]
    return kirp(f"{bas}\n\n{m['aciklama']}\n\n{alt_bilgi(dil)}")


# ---------------------------------------------------------------- Instagram

class HakBitti(Exception):
    pass


def istek(yontem, yol, veri=None, token=None, deneme=5):
    url = yol if yol.startswith('http') else f'{API}/{yol}'
    params = dict(veri or {})
    params['access_token'] = token
    q = urllib.parse.urlencode(params)
    for i in range(deneme):
        try:
            if yontem == 'GET':
                req = urllib.request.Request(f'{url}?{q}')
            else:
                req = urllib.request.Request(url, data=q.encode(), method='POST')
            with urllib.request.urlopen(req, timeout=120) as r:
                return json.loads(r.read())
        except urllib.error.HTTPError as e:
            govde = e.read().decode('utf-8', 'replace')
            try:
                hata = json.loads(govde).get('error', {})
            except ValueError:
                hata = {'message': govde[:300]}
            kod = hata.get('code')
            if kod in (4, 9, 17, 32, 613) or 'limit' in str(hata.get('message', '')).lower():
                raise HakBitti(hata.get('message')) from e
            if e.code >= 500 and i < deneme - 1:
                time.sleep(15 * (i + 1))
                continue
            raise RuntimeError(f"Instagram hatası {e.code}: {hata.get('message')} "
                               f"(kod {kod}/{hata.get('error_subcode')})") from e
        except (urllib.error.URLError, TimeoutError, ConnectionError) as e:
            if i == deneme - 1:
                raise
            time.sleep(15 * (i + 1))
    raise RuntimeError('istek başarısız')


def yenile(token):
    r = istek('GET', 'https://graph.instagram.com/refresh_access_token',
              {'grant_type': 'ig_refresh_token'}, token)
    return r['access_token'], r.get('expires_in')


def kalan_hak(ig, token):
    r = istek('GET', f'{ig}/content_publishing_limit', {'fields': 'quota_usage,config'}, token)
    d = (r.get('data') or [{}])[0]
    toplam = (d.get('config') or {}).get('quota_total', 100)
    return toplam - d.get('quota_usage', 0), toplam


def bekle(kap, token, sure=900):
    """Kap (container) hazır olana kadar bekler."""
    t0 = time.time()
    while time.time() - t0 < sure:
        r = istek('GET', kap, {'fields': 'status_code,status'}, token)
        s = r.get('status_code')
        if s == 'FINISHED':
            return
        if s in ('ERROR', 'EXPIRED'):
            raise RuntimeError(f"video işlenemedi: {r.get('status')}")
        time.sleep(20)
    raise RuntimeError('video işlenmesi zaman aşımına uğradı')


def dogrudan_gonder(ig, token, src, alanlar):
    """Adresten alınamazsa: dosyayı indirip Instagram'a doğrudan gönder."""
    tmp = tempfile.mkdtemp(prefix='ig_')
    p = f'{tmp}/{src[1]}'
    urllib.request.urlretrieve(f'{DL}/{src[0]}/{urllib.parse.quote(src[1])}', p)
    r = istek('POST', f'{ig}/media', dict(alanlar, upload_type='resumable'), token)
    kap, uri = r['id'], r['uri']
    boyut = os.path.getsize(p)
    with open(p, 'rb') as f:
        req = urllib.request.Request(uri, data=f.read(), method='POST', headers={
            'Authorization': f'OAuth {token}', 'offset': '0', 'file_size': str(boyut)})
    with urllib.request.urlopen(req, timeout=600) as resp:
        json.loads(resp.read())
    os.remove(p)
    return kap


def paylas(ig, token, dil, tur, src, metin):
    if tur == 'hikaye_kapak':
        alanlar = {'media_type': 'STORIES', 'image_url': kapak_url(dil)}
    elif tur == 'hikaye_video':
        alanlar = {'media_type': 'STORIES'}
    else:
        alanlar = {'media_type': 'REELS', 'caption': metin, 'share_to_feed': 'true'}
        if tur == 'dikey':
            alanlar['cover_url'] = kapak_url(dil)
    try:
        ek = {} if src is None else {'video_url': f'{DL}/{src[0]}/{urllib.parse.quote(src[1])}'}
        kap = istek('POST', f'{ig}/media', dict(alanlar, **ek), token)['id']
        bekle(kap, token)
    except RuntimeError as e:
        if src is None:
            raise
        print('  adresten alınamadı, doğrudan gönderiliyor:', e)
        kap = dogrudan_gonder(ig, token, src, alanlar)
        bekle(kap, token)
    r = istek('POST', f'{ig}/media_publish', {'creation_id': kap}, token)
    mid = r['id']
    link = istek('GET', mid, {'fields': 'permalink'}, token).get('permalink', '')
    return mid, link


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--diller', default='tr')
    ap.add_argument('--durum', default='instagram_durum.json')
    ap.add_argument('--en-fazla', type=int, default=95)
    ap.add_argument('--plan', action='store_true')
    ap.add_argument('--yenile', action='store_true')
    ap.add_argument('--hikaye', action='store_true', help='Öne Çıkanlar için dil başına 2 hikâye paylaş')
    ap.add_argument('--token-dosya')
    ap.add_argument('--ozet')
    a = ap.parse_args()
    diller = SIRA if a.diller == 'hepsi' else [d.strip() for d in a.diller.split(',') if d.strip()]

    if a.plan:
        for dil in diller:
            for anahtar, tur, src, no in plan(dil, a.hikaye):
                kaynak = f'{src[0]}/{src[1]}' if src else kapak_url(dil)
                ek = f'\n[profil kapağı: {kapak_url(dil)}]' if tur == 'dikey' else ''
                print(f'===== {anahtar}  ({kaynak}){ek}\n{aciklama(dil, tur, no)}\n')
        return

    token = os.environ.get('INSTAGRAM_TOKEN', '').strip()
    if not token:
        sys.exit('INSTAGRAM_TOKEN yok')
    if a.yenile:
        token, sure = yenile(token)
        if a.token_dosya:
            with open(a.token_dosya, 'w') as f:
                f.write(token)
        print(f'belirteç yenilendi ({(sure or 0) // 86400} gün geçerli)')
    ben = istek('GET', 'me', {'fields': 'user_id,username'}, token)
    ig = ben.get('user_id') or ben['id']
    print(f"hesap: @{ben.get('username')}")

    durum = json.load(open(a.durum)) if os.path.exists(a.durum) else {'medya': {}}
    yeni, hata = [], []
    try:
        for dil in diller:
            for anahtar, tur, src, no in plan(dil, a.hikaye):
                if anahtar in durum['medya']:
                    continue
                if len(yeni) >= a.en_fazla:
                    raise HakBitti('bu çalışmanın sınırı doldu')
                kalan, toplam = kalan_hak(ig, token)
                if kalan <= 0:
                    raise HakBitti(f'24 saatlik {toplam} paylaşım hakkı doldu')
                print(f'→ {anahtar} ({src[1] if src else "kapak"}), kalan hak {kalan}')
                try:
                    mid, link = paylas(ig, token, dil, tur, src, aciklama(dil, tur, no))
                except RuntimeError as e:
                    print('  HATA:', e)
                    hata.append((anahtar, str(e)))
                    continue
                durum['medya'][anahtar] = {'id': mid, 'link': link, 'tarih': time.strftime('%Y-%m-%d %H:%M')}
                json.dump(durum, open(a.durum, 'w'), ensure_ascii=False, indent=1)
                yeni.append((anahtar, link))
                print('  paylaşıldı:', link)
    except HakBitti as e:
        print('durdu:', e)
    if a.ozet:
        with open(a.ozet, 'w', encoding='utf-8') as f:
            f.write(f'## Instagram: {len(yeni)} yeni paylaşım\n\n')
            f.writelines(f'- {k}: {u}\n' for k, u in yeni)
            if hata:
                f.write('\n### Hatalar\n')
                f.writelines(f'- {k}: {h}\n' for k, h in hata)
    print(f'bitti: {len(yeni)} yeni, {len(hata)} hata, toplam {len(durum["medya"])}')
    if hata and not yeni:
        sys.exit(1)


if __name__ == '__main__':
    main()
