"""App Store sürümlerinin durumunu gösterir; istenirse hazır sürümü incelemeye gönderir.

python3 tool/magaza_gonder.py durum
python3 tool/magaza_gonder.py sure30 <IOS|MAC_OS> <sürüm>   (Türkçe açıklamadaki "İlk 14 gün" metnini 30 yapar)
python3 tool/magaza_gonder.py gonder <IOS|MAC_OS> <sürüm>

Uygulama BUNDLE ortam değişkeniyle seçilir. "gonder" yalnız adı verilen sürümü,
düzenlenebilir durumdaysa ve derlemesi bağlıysa gönderir. Fiyat ve ürünlere
dokunmaz.
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mac_imza import BUNDLE, call, summary  # noqa: E402

HAZIR = ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'READY_FOR_REVIEW')


def uygulama():
    d = call('GET', f'/apps?filter[bundleId]={BUNDLE}')['data']
    if not d:
        sys.exit(f'App Store kaydı yok: {BUNDLE}')
    return d[0]['id']


def surumler(aid, platform):
    return call('GET', f'/apps/{aid}/appStoreVersions?filter[platform]={platform}&limit=6')['data']


def gonderimler(aid, platform):
    return call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]={platform}&limit=6')['data']


def durum():
    aid = uygulama()
    summary(f'## {BUNDLE}')
    for p in ('IOS', 'MAC_OS'):
        for v in surumler(aid, p):
            a = v['attributes']
            b = call('GET', f'/appStoreVersions/{v["id"]}/build', fatal=False)
            no = (b or {}).get('data') and b['data']['attributes']['version']
            summary(f'- {p} {a["versionString"]}: {a.get("appStoreState")}, derleme {no}, yayın {a.get("releaseType")}')
            if a.get('appStoreState') in HAZIR:
                for l in call('GET', f'/appStoreVersions/{v["id"]}/appStoreVersionLocalizations?limit=50')['data']:
                    x = l['attributes']
                    print('  ', x['locale'], '| yenilik:', x.get('whatsNew'), '| açıklama sonu:', (x.get('description') or '')[-420:])
        for s in gonderimler(aid, p):
            print('  gönderim', p, s['attributes'].get('state'), s['attributes'].get('submittedDate'))


def gonder(platform, surum):
    aid = uygulama()
    v = next((x for x in surumler(aid, platform) if x['attributes']['versionString'] == surum), None)
    if v is None or v['attributes'].get('appStoreState') not in HAZIR:
        sys.exit(f'{platform} {surum} gönderilebilir durumda değil: {v and v["attributes"].get("appStoreState")}')
    if not (call('GET', f'/appStoreVersions/{v["id"]}/build', fatal=False) or {}).get('data'):
        sys.exit('Sürüme derleme bağlı değil.')
    s = next((x for x in gonderimler(aid, platform) if x['attributes'].get('state') == 'READY_FOR_REVIEW'), None)
    if s is None:
        s = call('POST', '/reviewSubmissions', {'data': {'type': 'reviewSubmissions', 'attributes': {'platform': platform},
                 'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}})['data']
    if not call('GET', f'/reviewSubmissions/{s["id"]}/items?limit=20')['data']:
        call('POST', '/reviewSubmissionItems', {'data': {'type': 'reviewSubmissionItems', 'relationships': {
            'reviewSubmission': {'data': {'type': 'reviewSubmissions', 'id': s['id']}},
            'appStoreVersion': {'data': {'type': 'appStoreVersions', 'id': v['id']}}}}})
    call('PATCH', f'/reviewSubmissions/{s["id"]}', {'data': {'type': 'reviewSubmissions', 'id': s['id'],
         'attributes': {'submitted': True}}})
    time.sleep(10)
    son = call('GET', f'/appStoreVersions/{v["id"]}')['data']['attributes'].get('appStoreState')
    summary(f'- {platform} {surum} incelemeye gönderildi, durum: {son}')


def sure30(platform, surum):
    aid = uygulama()
    v = next((x for x in surumler(aid, platform) if x['attributes']['versionString'] == surum), None)
    if v is None or v['attributes'].get('appStoreState') not in HAZIR:
        sys.exit(f'{platform} {surum} düzenlenebilir değil.')
    for l in call('GET', f'/appStoreVersions/{v["id"]}/appStoreVersionLocalizations?limit=50')['data']:
        eski = l['attributes'].get('description') or ''
        yeni = eski.replace('İlk 14 gün', 'İlk 30 gün')
        if yeni != eski:
            call('PATCH', f'/appStoreVersionLocalizations/{l["id"]}', {'data': {'type': 'appStoreVersionLocalizations',
                 'id': l['id'], 'attributes': {'description': yeni}}})
        son = call('GET', f'/appStoreVersionLocalizations/{l["id"]}')['data']['attributes'].get('description') or ''
        if '14 gün' in son or '30 gün' not in son:
            sys.exit(f'Açıklama beklenen gibi değil: {l["attributes"]["locale"]}')
        summary(f'- {platform} {surum} {l["attributes"]["locale"]}: açıklamada 30 gün yazıyor')


if __name__ == '__main__':
    if sys.argv[1:2] == ['gonder']:
        gonder(sys.argv[2], sys.argv[3])
    elif sys.argv[1:2] == ['sure30']:
        sure30(sys.argv[2], sys.argv[3])
    else:
        durum()
