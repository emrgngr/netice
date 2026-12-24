"""AAB'yi Google Play kapalı test kanalına yükler ve incelemeye gönderir.

python3 kapali_test_yukle.py <paket> <aab_yolu>
Ortam: PLAY_SERVICE_ACCOUNT_JSON. Kanal: "alpha" (Kapalı test - Alpha); yoksa ilk kapalı kanal.
"""
import json
import os
import sys

import requests
from google.auth.transport.requests import AuthorizedSession
from google.oauth2 import service_account

API = 'https://androidpublisher.googleapis.com/androidpublisher/v3/applications'
UP = 'https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications'
NOT_TR = os.environ.get('NOT_TR', 'Yeni yazı tipi seçenekleri, iyileştirmeler ve hata düzeltmeleri.')
NOT_EN = os.environ.get('NOT_EN', 'New font options, improvements and bug fixes.')


def main(paket, aab):
    cred = service_account.Credentials.from_service_account_info(
        json.loads(os.environ['PLAY_SERVICE_ACCOUNT_JSON']), scopes=['https://www.googleapis.com/auth/androidpublisher'])
    s = AuthorizedSession(cred)

    def ok(r):
        if r.status_code >= 300:
            sys.exit(f'{r.request.method} {r.url} → {r.status_code}: {r.text[:1500]}')
        return r.json() if r.text else {}

    edit = ok(s.post(f'{API}/{paket}/edits'))['id']
    tracks = ok(s.get(f'{API}/{paket}/edits/{edit}/tracks'))['tracks']
    for t in tracks:
        print('KANAL', t['track'], [(r.get('name'), r.get('status'), r.get('versionCodes')) for r in t.get('releases', [])])
    names = [t['track'] for t in tracks]
    track = os.environ.get('KANAL') or ('alpha' if 'alpha' in names else next(n for n in names if n not in ('production', 'internal', 'beta')))
    size = os.path.getsize(aab)
    init = s.post(f'{UP}/{paket}/edits/{edit}/bundles?uploadType=resumable',
                  headers={'X-Upload-Content-Type': 'application/octet-stream', 'X-Upload-Content-Length': str(size)})
    if init.status_code >= 300:
        sys.exit(f'yükleme başlatılamadı {init.status_code}: {init.text[:800]}')
    loc = init.headers['Location']
    with open(aab, 'rb') as f:
        r = s.put(loc, data=f, headers={'Content-Type': 'application/octet-stream', 'Content-Length': str(size)}, timeout=3600)
    vc = ok(r)['versionCode']
    print('YUKLENDI versionCode', vc)
    body = {'track': track, 'releases': [{'versionCodes': [str(vc)], 'status': 'completed',
            'releaseNotes': [{'language': 'tr-TR', 'text': NOT_TR}, {'language': 'en-US', 'text': NOT_EN}]}]}
    r = s.put(f'{API}/{paket}/edits/{edit}/tracks/{track}', json=body)
    if r.status_code >= 300:
        print('not dilleriyle olmadı, yalnız tr-TR:', r.text[:400])
        body['releases'][0]['releaseNotes'] = [{'language': 'tr-TR', 'text': NOT_TR}]
        ok(s.put(f'{API}/{paket}/edits/{edit}/tracks/{track}', json=body))
    c = s.post(f'{API}/{paket}/edits/{edit}:commit')
    if c.status_code >= 300 and 'changesNotSentForReview' in c.text:
        c = s.post(f'{API}/{paket}/edits/{edit}:commit?changesNotSentForReview=true')
    ok(c)
    print('SONUC', paket, track, vc, 'gönderildi')
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        open(os.environ['GITHUB_STEP_SUMMARY'], 'a').write(f'- {paket}: {track} kanalına sürüm kodu {vc} yüklendi.\n')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
