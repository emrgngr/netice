#!/usr/bin/env python3
"""YouTube izni (bir kez): Google'ın "cihaz kodu" akışıyla yenileme belirteci alır.

Gerekli: Google Cloud'da "TV ve Sınırlı Girişli cihazlar" türünde OAuth istemcisi.
  izin.py <client_secret.json ya da client_id> [client_secret] [--cikti dosya]
Ekranda bir kod çıkar; kanal hesabıyla https://www.google.com/device adresinde girilir.
Sonunda YOUTUBE_TOKEN gizli değişkenine yapıştırılacak tek satırlık JSON yazılır.
"""
import json
import sys
import time
import urllib.parse
import urllib.request

SCOPE = 'https://www.googleapis.com/auth/youtube'


def post(url, data):
    req = urllib.request.Request(url, urllib.parse.urlencode(data).encode())
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        return json.load(e)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    cikti = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--cikti=')), None)
    if args[0].endswith('.json'):
        j = json.load(open(args[0]))
        j = j.get('installed') or j.get('web') or j
        cid, sec = j['client_id'], j['client_secret']
    else:
        cid, sec = args[0], args[1]
    r = post('https://oauth2.googleapis.com/device/code', {'client_id': cid, 'scope': SCOPE})
    if 'device_code' not in r:
        sys.exit(f'hata: {r}')
    print(f"KOD: {r['user_code']}  ADRES: {r['verification_url']}  (süre {r['expires_in'] // 60} dk)", flush=True)
    bekle = r.get('interval', 5)
    son = time.time() + r['expires_in']
    while time.time() < son:
        time.sleep(bekle)
        t = post('https://oauth2.googleapis.com/token', {
            'client_id': cid, 'client_secret': sec, 'device_code': r['device_code'],
            'grant_type': 'urn:ietf:params:oauth:grant-type:device_code'})
        if 'refresh_token' in t:
            tok = json.dumps({'client_id': cid, 'client_secret': sec, 'refresh_token': t['refresh_token']})
            # Kanal adını doğrula.
            req = urllib.request.Request('https://www.googleapis.com/youtube/v3/channels?part=snippet&mine=true',
                                         headers={'Authorization': f"Bearer {t['access_token']}"})
            try:
                ch = json.load(urllib.request.urlopen(req, timeout=30))
                print('KANAL:', ', '.join(f"{c['snippet']['title']} ({c.get('snippet', {}).get('customUrl', '')})"
                                         for c in ch.get('items', [])) or 'kanal bulunamadı')
            except Exception as e:  # noqa: BLE001
                print('kanal okunamadı:', e)
            if cikti:
                open(cikti, 'w').write(tok + '\n')
                print('YAZILDI:', cikti)
            else:
                print(tok)
            return
        err = t.get('error')
        if err == 'slow_down':
            bekle += 5
        elif err != 'authorization_pending':
            sys.exit(f'hata: {t}')
    sys.exit('süre doldu')


if __name__ == '__main__':
    main()
