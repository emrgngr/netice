"""İnceleme gönderimi. gonderim.py durum|ekle|gonder|yeniden <programlar>
yeniden: reddedilen kalemi çözüldü işaretler ve yeniden yollar (kullanıcı onayıyla).
iptal: takılı gönderimi geri çeker (Invalid Binary sonrası); ardından bagla, ekle, gonder.
ekle: taslağa sürümü ve aboneliği koyar (geri alınabilir). gonder: taslakta ikisi de varsa Apple'a yollar (GERİ ALINMAZ, yalnız kullanıcı onayıyla)."""
import sys
import mac_imza as m
_call = m.call
def call(method, path, body=None, fatal=True):  # Apple bazen zaman aşımına uğrar; yalnız okumalar yeniden denenir
    for n in range(4):
        try: return _call(method, path, body, fatal)
        except OSError as e:
            if method != 'GET' or n == 3: raise
            print('  yeniden deneniyor', e)
m.call = call
IS, P = sys.argv[1], sys.argv[2:]
m.liste()  # paketlerin sertifikaları duruyor mu
def al(y): return (m.call('GET', y, fatal=False) or {}).get('data') or []
def kalemler(s):
    r = m.call('GET', f'/reviewSubmissions/{s}/items?include=appStoreVersion,subscriptionVersion,subscriptionGroupVersion&limit=20', fatal=False) or {}
    return [(k, v['data']['id'], i['attributes'].get('state')) for i in r.get('data', []) for k, v in i['relationships'].items() if isinstance(v.get('data'), dict)]
for k in P:
    A = m.call('GET', f'/apps?filter[bundleId]=com.netice.{k}')['data'][0]['id']; print('==', k)
    V = al(f'/apps/{A}/appStoreVersions?filter[platform]=MAC_OS&limit=1')[0]
    pk = m.call('GET', f"/appStoreVersions/{V['id']}/build", fatal=False) or {}
    print('  sürüm', V['attributes']['versionString'], V['attributes']['appStoreState'], V['attributes']['releaseType'], 'paket', ((pk.get('data') or {}).get('attributes') or {}).get('version'))
    istenen = [('appStoreVersion', 'appStoreVersions', V['id'])]
    for g in al(f'/apps/{A}/subscriptionGroups'):
        ab = al(f"/subscriptionGroups/{g['id']}/subscriptions")
        if ab and all(x['attributes']['state'] == 'APPROVED' for x in ab): print('  abonelik zaten onaylı, güncellemeye eklenmez'); continue
        gv = al(f"/subscriptionGroups/{g['id']}/versions"); print('  grup sürümü', [(x['id'], x['attributes']) for x in gv])
        istenen += [('subscriptionGroupVersion', 'subscriptionGroupVersions', x['id']) for x in gv[:1]]
        for s in al(f"/subscriptionGroups/{g['id']}/subscriptions"):
            sv = al(f"/subscriptions/{s['id']}/versions"); print('  abonelik', s['attributes']['productId'], s['attributes']['state'], [(x['id'], x['attributes']) for x in sv])
            istenen += [('subscriptionVersion', 'subscriptionVersions', x['id']) for x in sv[:1]]
    S = [s for s in al(f'/reviewSubmissions?filter[app]={A}&filter[platform]=MAC_OS') if s['attributes']['state'] not in ('COMPLETE', 'CANCELING')]
    if not S and IS == 'ekle':
        r = m.call('POST', '/reviewSubmissions', {'data': {'type': 'reviewSubmissions', 'attributes': {'platform': 'MAC_OS'}, 'relationships': {'app': {'data': {'type': 'apps', 'id': A}}}}}, fatal=False)
        S = [r['data']] if r else []
    if not S: print('  TASLAK YOK'); continue
    s = S[0]; var = kalemler(s['id'])
    if IS == 'ekle' and s['attributes']['state'] == 'READY_FOR_REVIEW':
        for ad, tur, i in istenen:
            if any(x[0] == ad for x in var): continue
            r = m.call('POST', '/reviewSubmissionItems', {'data': {'type': 'reviewSubmissionItems', 'relationships': {'reviewSubmission': {'data': {'type': 'reviewSubmissions', 'id': s['id']}}, ad: {'data': {'type': tur, 'id': i}}}}}, fatal=False)
            print('  EKLENDİ' if r else '  EKLENEMEDİ', ad)
        var = kalemler(s['id'])
    print('  gönderim', s['id'], s['attributes']['state'], 'kalemler', var)
    if IS == 'gonder':
        adlar = {x[0] for x in var}
        if s['attributes']['state'] != 'READY_FOR_REVIEW' or not {x[0] for x in istenen if x[0] != 'subscriptionGroupVersion'} <= adlar: print('  GÖNDERİLMEDİ, eksik'); continue
        r = m.call('PATCH', f"/reviewSubmissions/{s['id']}", {'data': {'type': 'reviewSubmissions', 'id': s['id'], 'attributes': {'submitted': True}}}, fatal=False)
        print('  GÖNDERİLDİ' if r else '  HATA', r and r['data']['attributes']['state'])
    if IS == 'iptal' and s['attributes']['state'] in ('WAITING_FOR_REVIEW', 'UNRESOLVED_ISSUES'):
        r = m.call('PATCH', f"/reviewSubmissions/{s['id']}", {'data': {'type': 'reviewSubmissions', 'id': s['id'], 'attributes': {'canceled': True}}}, fatal=False)
        print('  GERİ ÇEKİLDİ' if r else '  HATA', r and r['data']['attributes']['state'])
    if IS == 'yeniden':
        if s['attributes']['state'] != 'UNRESOLVED_ISSUES': print('  YOLLANMADI, durum uygun değil'); continue
        ok = True
        for i in al(f"/reviewSubmissions/{s['id']}/items"):
            if i['attributes']['state'] == 'REJECTED':
                r = m.call('PATCH', f"/reviewSubmissionItems/{i['id']}", {'data': {'type': 'reviewSubmissionItems', 'id': i['id'], 'attributes': {'resolved': True}}}, fatal=False)
                print('  ÇÖZÜLDÜ' if r else '  HATA', r and r['data']['attributes']['state']); ok = ok and bool(r)
        if not ok: continue
        r = m.call('PATCH', f"/reviewSubmissions/{s['id']}", {'data': {'type': 'reviewSubmissions', 'id': s['id'], 'attributes': {'submitted': True}}}, fatal=False)
        print('  GÖNDERİLDİ' if r else '  HATA', r and r['data']['attributes']['state'])
