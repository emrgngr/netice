"""Netice Sınav iPhone: işlenen derlemeyi reddedilen sürüme bağlar ve yeniden incelemeye gönderir.

python3 ../tool/../sinav/tool/apple/ios_yeniden_gonder.py <derleme_no>   (BUNDLE ortam değişkeniyle)
"""
import os
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', '..', '..', 'tool'))
from mac_imza import call, summary  # noqa: E402
from mac_magaza import app_id, versions  # noqa: E402

NOT = ('\n\nBuild {b}: fixed a possible crash right after launch (the launch sound player was '
       'released while still loading; the search index is now built after the launch animation).')


def main(build_no):
    aid = app_id()
    ios = versions(aid, 'IOS')
    ed = next((v for v in ios if v['attributes'].get('appStoreState') in ('REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY', 'PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED')), None)
    if ed is None:
        sys.exit('Düzenlenebilir iOS sürümü yok: ' + ', '.join(f"{v['attributes']['versionString']} {v['attributes'].get('appStoreState')}" for v in ios))
    vid = ed['id']
    summary(f"- iOS {ed['attributes']['versionString']}: {ed['attributes'].get('appStoreState')}")
    b = None
    for _ in range(60):
        bs = call('GET', f'/builds?filter[app]={aid}&filter[version]={build_no}&filter[preReleaseVersion.platform]=IOS&limit=5')['data']
        st = bs[0]['attributes']['processingState'] if bs else 'yok'
        print('derleme', build_no, st)
        if st == 'VALID':
            b = bs[0]
            break
        if st in ('FAILED', 'INVALID'):
            sys.exit('Apple derlemeyi reddetti: ' + st)
        time.sleep(30)
    if b is None:
        sys.exit('Derleme işlenmedi.')
    if b['attributes'].get('usesNonExemptEncryption') is None:
        call('PATCH', f"/builds/{b['id']}", {'data': {'type': 'builds', 'id': b['id'], 'attributes': {'usesNonExemptEncryption': False}}}, fatal=False)
    call('PATCH', f'/appStoreVersions/{vid}/relationships/build', {'data': {'type': 'builds', 'id': b['id']}})
    summary(f'- Derleme {build_no} bağlandı.')
    rd = call('GET', f'/appStoreVersions/{vid}/appStoreReviewDetail', fatal=False)
    if rd and rd.get('data'):
        notes = rd['data']['attributes'].get('notes') or ''
        add = NOT.format(b=build_no)
        if add.strip() not in notes:
            call('PATCH', f"/appStoreReviewDetails/{rd['data']['id']}", {'data': {'type': 'appStoreReviewDetails', 'id': rd['data']['id'],
                 'attributes': {'notes': (notes + add)[:4000]}}}, fatal=False)
            summary('- İnceleme notuna düzeltme açıklaması eklendi.')
    subs = call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]=IOS&limit=10')['data']
    for s in subs:
        print('gönderim', s['id'], s['attributes'].get('state'))
    sub = next((s for s in subs if s['attributes'].get('state') in ('UNRESOLVED_ISSUES', 'READY_FOR_REVIEW')), None)
    if sub is None:
        sys.exit('Yeniden gönderilecek iOS gönderimi bulunamadı.')
    for it in call('GET', f"/reviewSubmissions/{sub['id']}/items?limit=20")['data']:
        print('öğe', it['id'], it['attributes'])
        if it['attributes'].get('state') in ('REJECTED', 'UNRESOLVED_ISSUES') or it['attributes'].get('resolved') is False:
            call('PATCH', f"/reviewSubmissionItems/{it['id']}", {'data': {'type': 'reviewSubmissionItems', 'id': it['id'], 'attributes': {'resolved': True}}}, fatal=False)
    r = call('PATCH', f"/reviewSubmissions/{sub['id']}", {'data': {'type': 'reviewSubmissions', 'id': sub['id'], 'attributes': {'submitted': True}}}, fatal=False)
    time.sleep(10)
    v = call('GET', f'/appStoreVersions/{vid}')['data']['attributes'].get('appStoreState')
    summary(f'- Yeniden gönderim: {"tamam" if r is not None else "HATA"}; sürüm durumu {v}.')
    print('SONUC', v)


if __name__ == '__main__':
    main(sys.argv[1])
