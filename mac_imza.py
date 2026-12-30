"""Mac App Store imzası için App Store Connect API ile geçici sertifikalar ve profil.

python3 tool/mac_imza.py kontrol   -> anahtar, paket kimliği ve App Store kaydını denetler
python3 tool/mac_imza.py hazirla   -> build/imza-mac/ altında anahtar, 2 sertifika, profil
python3 tool/mac_imza.py runner    -> macOS Runner hedefinin Release ayarını elle imzaya çevirir
python3 tool/mac_imza.py temizle   -> bu çalışmada oluşturulan profil ve sertifikaları siler

iPhone'daki gibi (tool/ios_imza.py) her çalışma kendi sertifikalarını oluşturur,
yükleme bitince siler; hesaptaki diğer sertifikalara dokunulmaz. Mac App Store
için iki sertifika gerekir: uygulamayı imzalayan "Apple Distribution" ve .pkg
kurulum paketini imzalayan "Mac Installer Distribution".

Gerekenler: ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_PATH, APPLE_TEAM_ID.
"""
import base64
import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.request

import jwt

BUNDLE = os.environ.get('BUNDLE', 'com.netice.netice')  # Netice Sınav/Kolluk: BUNDLE ortam değişkeni
API = 'https://api.appstoreconnect.apple.com/v1'
OUT = 'build/imza-mac'
STATE = os.path.join(OUT, 'durum.json')


def token():
    key = open(os.environ['ASC_KEY_PATH']).read()
    now = int(time.time())
    return jwt.encode({'iss': os.environ['ASC_ISSUER_ID'].strip(), 'iat': now, 'exp': now + 900,
                       'aud': 'appstoreconnect-v1'}, key, algorithm='ES256',
                      headers={'kid': os.environ['ASC_KEY_ID'].strip(), 'typ': 'JWT'})


def call(method, path, body=None, fatal=True):
    req = urllib.request.Request(API + path, method=method,
                                 data=json.dumps(body).encode() if body is not None else None,
                                 headers={'Authorization': 'Bearer ' + token(), 'Content-Type': 'application/json'})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            raw = r.read()
            return json.loads(raw) if raw else {}
    except urllib.error.HTTPError as e:
        msg = f'Apple {method} {path} → {e.code}: {e.read().decode()[:1200]}'
        if fatal:
            sys.exit(msg)
        print(msg)
        return None


def summary(text):
    print(text)
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        with open(os.environ['GITHUB_STEP_SUMMARY'], 'a') as f:
            f.write(text + '\n')


def kontrol():
    """Paket kimliği Mac'i kapsıyor mu, App Store kaydında macOS var mı?"""
    bids = call('GET', f'/bundleIds?filter[identifier]={BUNDLE}')['data']
    bid = next(b for b in bids if b['attributes']['identifier'] == BUNDLE)
    summary(f'- Paket kimliği {BUNDLE}: platform **{bid["attributes"]["platform"]}**')
    apps = call('GET', f'/apps?filter[bundleId]={BUNDLE}')['data']
    if not apps:
        summary('- App Store kaydı bulunamadı.')
        return
    app = apps[0]
    summary(f'- App Store kaydı: {app["attributes"]["name"]} (id {app["id"]})')
    vers = call('GET', f'/apps/{app["id"]}/appStoreVersions?limit=50', fatal=False) or {'data': []}
    for v in vers['data']:
        a = v['attributes']
        summary(f'  - {a["platform"]} {a["versionString"]}: {a.get("appStoreState") or a.get("appVersionState")}')
    mac = [v for v in vers['data'] if v['attributes']['platform'] == 'MAC_OS']
    # Mac'te sürüm yoksa ya da hepsi yayında/kapalıysa yeni sürüm açılır (güncelleme).
    if not mac or all((v['attributes'].get('appStoreState') in ('READY_FOR_SALE', 'REPLACED_WITH_NEW_VERSION', 'REMOVED_FROM_SALE')) for v in mac):
        want = os.environ.get('MAC_VERSION', '').strip()
        if want:
            r = call('POST', '/appStoreVersions', {'data': {'type': 'appStoreVersions',
                     'attributes': {'platform': 'MAC_OS', 'versionString': want},
                     'relationships': {'app': {'data': {'type': 'apps', 'id': app['id']}}}}}, fatal=False)
            if r:
                summary(f'- macOS {want} sürümü App Store kaydına eklendi.')
            else:
                summary('- macOS sürümü API ile eklenemedi: App Store Connect\'te elle "macOS" platformu eklenmeli.')


def hazirla():
    os.makedirs(OUT, exist_ok=True)
    liste()
    key, csr = f'{OUT}/imza.key', f'{OUT}/imza.csr'
    subprocess.run(['openssl', 'req', '-new', '-newkey', 'rsa:2048', '-nodes', '-keyout', key, '-out', csr,
                    '-subj', '/CN=Netice Mac CI/C=TR'], check=True, capture_output=True)
    csr_text = ''.join(l for l in open(csr).read().splitlines() if 'CERTIFICATE REQUEST' not in l)
    state = {'certificates': []}
    for kind, fname in (('DISTRIBUTION', 'uygulama'), ('MAC_INSTALLER_DISTRIBUTION', 'kurulum')):
        # iPhone iş akışı aynı anda çalışıyorsa sertifika sınırı dolu olabilir (409): bekle, yeniden dene.
        if kind == 'DISTRIBUTION':  # İki ortak sertifika sınırı doluysa (biri incelemedeki programların) yalnız Mac'e özel tür denenir; sınırı ayrıdır.
            if sum(c['attributes']['certificateType'] == kind for c in call('GET', '/certificates?limit=200')['data']) >= 2: kind = 'MAC_APP_DISTRIBUTION'
        for attempt in range(4):
            r = call('POST', '/certificates', {'data': {'type': 'certificates', 'attributes': {
                'certificateType': kind, 'csrContent': csr_text}}}, fatal=attempt == 3)
            if r:
                break
            print('Sertifika sınırı dolu, 60 sn sonra yeniden denenecek…')
            time.sleep(60)
        cert = r['data']
        state['certificates'].append(cert['id'])
        json.dump(state, open(STATE, 'w'))
        open(f'{OUT}/{fname}.cer', 'wb').write(base64.b64decode(cert['attributes']['certificateContent']))
        print(kind, 'sertifikası:', cert['attributes'].get('name'))

    state['profiles'] = []
    for bundle in os.environ['BUNDLES'].split():
        bid = call('GET', f'/bundleIds?filter[identifier]={bundle}')['data']
        bid = next(b for b in bid if b['attributes']['identifier'] == bundle)['id']
        name = f'Netice Mac CI {bundle} {os.environ.get("GITHUB_RUN_ID", int(time.time()))}'
        prof = call('POST', '/profiles', {'data': {'type': 'profiles', 'attributes': {'name': name, 'profileType': 'MAC_APP_STORE'},
                                                   'relationships': {
                                                       'bundleId': {'data': {'type': 'bundleIds', 'id': bid}},
                                                       'certificates': {'data': [{'type': 'certificates', 'id': state['certificates'][0]}]}}}})['data']
        state['profiles'].append(prof['id'])
        json.dump(state, open(STATE, 'w'))
        open(f'{OUT}/{bundle}.provisionprofile', 'wb').write(base64.b64decode(prof['attributes']['profileContent']))
        print('Profil hazır:', name)


def liste():
    for c in call('GET', '/certificates?limit=200')['data']:
        a = c['attributes']; print('SERTİFİKA', c['id'], a['certificateType'], a.get('displayName'), a['expirationDate'][:10])


def temizle():
    if not os.path.exists(STATE):
        return
    state = json.load(open(STATE))
    items = [('profiles', p) for p in state.get('profiles', [])] + \
            [('certificates', c) for c in state.get('certificates', [])]
    for kind, ident in items:
        req = urllib.request.Request(f'{API}/{kind}/{ident}', method='DELETE',
                                     headers={'Authorization': 'Bearer ' + token()})
        try:
            urllib.request.urlopen(req, timeout=60)
            print(kind, ident, 'silindi')
        except urllib.error.HTTPError as e:
            print(kind, ident, 'silinemedi:', e.code, e.read().decode()[:300])


if __name__ == '__main__':
    {'kontrol': kontrol, 'hazirla': hazirla, 'temizle': temizle, 'liste': liste}[sys.argv[1]]()
