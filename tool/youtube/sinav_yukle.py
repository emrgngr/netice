#!/usr/bin/env python3
"""Netice Sınav rehber videolarını aynı YouTube kanalına (@neticeoptik) yükler.

Kullanıcı kararı (2026-12-08): Türkçede rehber (bölümlü) + 17 bölüm + 30 sn Short;
diğer 14 dilde rehber + 30 sn Short. Toplam 47 video.
Kaynak: 'sinav-rehber' sürümü (sinav_<dil>_<rehber|bölüm|30sn>_<yatay|dikey>.mp4).
Listeler: her dil "Netice Sınav · <dil> · ..." (Türkçe kanaldaki "Netice Sınav" listesi),
Shorts hepsi tek listede "Netice Sınav Shorts".

Kota ve kimlik yukle.py ile ortak (YOUTUBE_TOKEN). Netice'nin yüklemesiyle aynı gün
çalıştırılacaksa --en-fazla ile kalan günlük hakkı aşmayın; kanal günde ~70 yüklemede durdu.

  sinav_yukle.py --durum sinav_youtube_durum.json [--diller tr,en] [--gorunurluk public]
  sinav_yukle.py --plan
"""
import argparse
import json
import os
import shutil
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import yukle as Y  # noqa: E402

ROOT = Y.ROOT
TAG = 'sinav-rehber'
M = json.load(open(f'{ROOT}/tool/sinav_sosyal/metinler.json', encoding='utf-8'))
SITE = 'https://www.neticeoptik.com/sinav'


def senaryo(dil):
    return json.load(open(f'{ROOT}/tool/sinav_video/senaryo_{dil}.json', encoding='utf-8'))


def plan(dil):
    out = [(f'sinav_{dil}_rehber', 'rehber', f'sinav_{dil}_rehber_yatay.mp4', 'sinav')]
    if dil == 'tr':
        for b in senaryo(dil)['bolumler']:
            out.append((f"sinav_{dil}_{b['id']}", 'bolum', f"sinav_{dil}_{b['id']}_yatay.mp4", 'sinav'))
    out.append((f'sinav_{dil}_kisa', 'kisa', f'sinav_{dil}_30sn_dikey.mp4', 'sinav_shorts'))
    return out


def etiketler(dil):
    tags = ['Netice Sınav', 'Netice'] + [h.lstrip('#') for h in M[dil]['etiketler'].split()]
    out, n = [], 0
    for x in dict.fromkeys(tags):
        if n + len(x) + 3 > 480:
            break
        out.append(x)
        n += len(x) + 3
    return out


def alt(dil, durum):
    m = M[dil]
    s = []
    u = liste_url(durum, dil)
    if u:
        s += [m['liste_link'], f'▶️ {u}', '']
    s += [f"📲 {m['indir']} {SITE}", '🌐 www.neticeoptik.com', '✉️ info@neticeoptik.com', '', m['etiketler']]
    return '\n'.join(s)


def liste_url(durum, dil):
    pid = durum['listeler'].get(f'sinav_{dil}')
    return f'https://www.youtube.com/playlist?list={pid}' if pid else ''


def metadata(kaynak, durum, dil, tur, ad, anahtar):
    m = M[dil]
    if tur == 'rehber':
        bol = open(kaynak.indir(TAG, f'sinav_{dil}_youtube_bolumleri_yatay.txt'), encoding='utf-8').read().strip()
        a = f"{m['aciklama']}\n\n{m['bolumler_baslik']}\n{bol}\n\n{alt(dil, durum)}"
        return m['rehber'], a, kaynak.indir(TAG, ad)
    if tur == 'bolum':
        bid = anahtar.split('_', 2)[2]
        b = next(x for x in senaryo(dil)['bolumler'] if x['id'] == bid)
        return m['bolum'].format(baslik=b['baslik']), f"{m['aciklama']}\n\n{alt(dil, durum)}", kaynak.indir(TAG, ad)
    return '🎯 ' + m['kisa'], f"{m['aciklama']}\n\n{alt(dil, durum)} #Shorts", kaynak.indir(TAG, ad)


def liste(yt, durum, dil, ad, gizlilik):
    k = ad if ad == 'sinav_shorts' else f'sinav_{dil}'
    if k in durum['listeler']:
        return durum['listeler'][k]
    m = M[dil]
    if ad == 'sinav_shorts':
        baslik, aciklama, yd = 'Netice Sınav Shorts', M['tr']['liste_aciklama'], 'tr'
    else:
        baslik, aciklama, yd = m['liste'], m['liste_aciklama'], m['yt_dil']
    mevcut = Y.mevcut_listeler(yt, durum)
    var = mevcut.get(baslik.casefold())
    if not var and dil == 'tr' and ad == 'sinav':
        # Kanalda elle açılmış "Netice Sınav | 60+ Sınav ..." listesi varsa Türkçe videolar oraya.
        var = next((i for t, i in mevcut.items() if t.startswith('netice sınav |')), None)
    if var:
        durum['listeler'][k] = var
        return var
    r = Y.cagir(yt.playlists().insert(part='snippet,status', body={
        'snippet': {'title': Y.temizle(baslik, 150), 'description': Y.temizle(aciklama + '\n\n🌐 ' + SITE, 5000),
                    'defaultLanguage': yd},
        'status': {'privacyStatus': gizlilik}}))
    durum['listeler'][k] = r['id']
    return r['id']


def yukle_video(yt, dosya, baslik, aciklama, dil, gizlilik, tags):
    yd = M[dil]['yt_dil']
    Y.METIN.setdefault(dil, {})['yt_dil'] = yd
    return Y.yukle_video(yt, dosya, baslik, aciklama, dil, gizlilik, tags)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--durum', default='sinav_youtube_durum.json')
    ap.add_argument('--diller', default=','.join(Y.SIRA))
    ap.add_argument('--gorunurluk', default='public', choices=['private', 'unlisted', 'public'])
    ap.add_argument('--en-fazla', type=int, default=60)
    ap.add_argument('--plan', action='store_true')
    ap.add_argument('--onizle', action='store_true', help='başlık/açıklamaları yazdır, yükleme yok')
    a = ap.parse_args()
    diller = [d for d in (x.strip() for x in a.diller.split(',')) if d]
    for d in diller:
        if d not in M:
            sys.exit(f'bilinmeyen dil: {d}')
    if a.plan:
        n = 0
        for d in diller:
            for x in plan(d):
                print(d, *x)
                n += 1
        print('toplam', n)
        return
    durum = json.load(open(a.durum, encoding='utf-8')) if os.path.exists(a.durum) else {}
    durum.setdefault('videolar', {})
    durum.setdefault('listeler', {})
    durum.pop('son_hata', None)
    kaynak = Y.Kaynak()
    if a.onizle:
        for d in diller:
            for k, tur, ad, ls in plan(d):
                b, ac, _ = metadata(_Sahte(kaynak), durum, d, tur, ad, k)
                print(f'=== {k}\n{Y.temizle(b, 100)}\n{ac}\n')
        shutil.rmtree(kaynak.tmp, ignore_errors=True)
        return
    yt = Y.servis()
    yuklenen = 0
    try:
        for d in diller:
            tags = etiketler(d)
            for k, *_ in plan(d):
                if k in durum['videolar']:
                    Y.listeye_ekle(yt, durum, k)
            for k, tur, ad, ls in plan(d):
                if k in durum['videolar']:
                    continue
                if yuklenen >= a.en_fazla:
                    raise Y.KotaBitti(f'bu çalışmanın sınırı ({a.en_fazla}) doldu')
                pid = liste(yt, durum, d, ls, a.gorunurluk)
                Y.kaydet(durum, a.durum)
                baslik, aciklama, dosya = metadata(kaynak, durum, d, tur, ad, k)
                print(f'yükleniyor: {k} · {baslik} ({os.path.getsize(dosya) >> 20} MB)', flush=True)
                vid = yukle_video(yt, dosya, baslik, aciklama, d, a.gorunurluk, tags)
                yuklenen += 1
                durum['videolar'][k] = {'id': vid, 'liste': pid, 'gizlilik': a.gorunurluk,
                                        'baslik': baslik, 'url': f'https://youtu.be/{vid}'}
                Y.kaydet(durum, a.durum)
                print(f'  -> https://youtu.be/{vid}', flush=True)
                kaynak.sil(dosya)
                Y.listeye_ekle(yt, durum, k)
                Y.kaydet(durum, a.durum)
    except Y.KotaBitti as e:
        durum['son_hata'] = 'kota/sınır: ' + str(e)[:300]
        print('DURDU (sonraki çalışmada devam):', e)
    finally:
        Y.kaydet(durum, a.durum)
        shutil.rmtree(kaynak.tmp, ignore_errors=True)
        for d in diller:
            ks = [k for k, *_ in plan(d)]
            print(d, f"{sum(k in durum['videolar'] for k in ks)}/{len(ks)}", liste_url(durum, d))


class _Sahte:
    """Önizlemede video indirmez; yalnız bölüm metnini indirir."""

    def __init__(self, k):
        self.k = k

    def indir(self, tag, ad):
        return self.k.indir(tag, ad) if ad.endswith('.txt') else ad


if __name__ == '__main__':
    main()
