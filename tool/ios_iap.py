"""App Store Pro ürünlerini (abonelik + tek seferlik) denetler ve eksikleri açar.

python3 tool/ios_iap.py durum     # yalnız listeler
python3 tool/ios_iap.py olustur   # eksik ürünleri açar, fiyat/metin/görsel girer

Ürün kimlikleri uygulamadakiyle aynıdır (lib/core/pro.dart). Fiyat: ABD taban
fiyat + Türkiye için ayrı KDV dahil fiyat; diğer ülkeler ABD'den eşitlenir.
Ürünler iPhone ve Mac için ortaktır (aynı App Store kaydı). İlk ürünler bir
uygulama sürümüyle birlikte incelemeye gönderilir; onu kullanıcı yapar.
Tekrar çalıştırmak güvenlidir: var olanı yeniden açmaz, eksik kısmı tamamlar.
"""
import hashlib
import os
import sys
import urllib.request

sys.path.insert(0, os.path.dirname(__file__))
from mac_imza import call, summary  # noqa: E402
from mac_magaza import app_id  # noqa: E402

SHOT = os.path.join(os.path.dirname(__file__), 'magaza', 'app-store', 'iap_inceleme.png')
NOTE = ('Netice works without an account. Open the app > Pro (crown icon on the home screen) to see all '
        'products and buy. Pro unlocks term reports, report cards, sending to parents, Drive backup, '
        'advanced charts and a monthly quota of AI questions.')

GROUP = 'Netice Pro'
# kimlik, tür, süre, düzey, ABD $, Türkiye TL, {dil: (ad ≤30, açıklama ≤45)}
PRODUCTS = [
    ('netice_pro_yz_yillik', 'SUB', 'ONE_YEAR', 1, 49.99, 699, {
        'tr': ('Netice Pro + Yapay Zekâ', 'Tüm Pro özellikleri, ayda 300 YZ sorusu'),
        'en-US': ('Netice Pro + AI', 'All Pro features, 300 AI questions a month')}),
    ('netice_pro_yillik', 'SUB', 'ONE_YEAR', 2, 29.99, 399, {
        'tr': ('Netice Pro', 'Raporlar, karneler, ayda 50 YZ sorusu'),
        'en-US': ('Netice Pro', 'Reports, report cards, 50 AI questions/month')}),
    ('netice_donem_3ay', 'CONSUMABLE', None, None, 11.99, 119, {
        'tr': ('Sınav dönemi paketi (3 ay)', '90 gün Pro, tek seferlik, yenilenmez'),
        'en-US': ('Exam season pass (3 months)', '90 days of Pro, one-time, does not renew')}),
    ('netice_yz_200', 'CONSUMABLE', None, None, 4.99, 79, {
        'tr': ('200 yapay zekâ sorusu', 'Ek 200 soru hakkı, süresi dolmaz'),
        'en-US': ('200 AI questions', '200 extra AI question credits, never expire')}),
]


def all_pages(path):
    out = []
    while path:
        r = call('GET', path)
        out += r['data']
        nxt = r.get('links', {}).get('next')
        path = nxt.replace('https://api.appstoreconnect.apple.com/v1', '') if nxt else None
    return out


def nearest(points, target):
    """Hedef fiyata en yakın fiyat noktası (eşitse düşük olan)."""
    return min(points, key=lambda p: (abs(float(p['attributes']['customerPrice']) - target),
                                      float(p['attributes']['customerPrice'])))


def upload(kind, rel_type, rel_id):
    data = open(SHOT, 'rb').read()
    s = call('POST', f'/{kind}', {'data': {'type': kind,
             'attributes': {'fileName': 'netice_pro.png', 'fileSize': len(data)},
             'relationships': {rel_type: {'data': {'type': rel_type + 's' if not rel_type.endswith('V2') else 'inAppPurchases', 'id': rel_id}}}}})['data']
    for op in s['attributes']['uploadOperations']:
        req = urllib.request.Request(op['url'], data=data[op['offset']:op['offset'] + op['length']], method=op['method'],
                                     headers={h['name']: h['value'] for h in op.get('requestHeaders', [])})
        urllib.request.urlopen(req, timeout=120).read()
    call('PATCH', f'/{kind}/{s["id"]}', {'data': {'type': kind, 'id': s['id'],
         'attributes': {'uploaded': True, 'sourceFileChecksum': hashlib.md5(data).hexdigest()}}})


_TERR = []


def territories():
    if not _TERR:
        _TERR.extend(t['id'] for t in all_pages('/territories?limit=200'))
    return _TERR


# ---------------------------------------------------------------- abonelikler
def group(aid, create):
    gs = call('GET', f'/apps/{aid}/subscriptionGroups?limit=50')['data']
    g = next((x for x in gs if x['attributes']['referenceName'] == GROUP), gs[0] if gs else None)
    if g is None and create:
        g = call('POST', '/subscriptionGroups', {'data': {'type': 'subscriptionGroups',
                 'attributes': {'referenceName': GROUP},
                 'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}})['data']
        summary(f'- Abonelik grubu "{GROUP}" açıldı.')
    if g is not None and create:
        have = {l['attributes']['locale'] for l in call('GET', f'/subscriptionGroups/{g["id"]}/subscriptionGroupLocalizations')['data']}
        for loc in ('tr', 'en-US'):
            if loc not in have:
                call('POST', '/subscriptionGroupLocalizations', {'data': {'type': 'subscriptionGroupLocalizations',
                     'attributes': {'name': 'Netice Pro', 'locale': loc},
                     'relationships': {'subscriptionGroup': {'data': {'type': 'subscriptionGroups', 'id': g['id']}}}}}, fatal=False)
    return g


def subscription(g, pid, period, level, usd, tl, texts, create):
    subs = call('GET', f'/subscriptionGroups/{g["id"]}/subscriptions?limit=50')['data'] if g else []
    s = next((x for x in subs if x['attributes']['productId'] == pid), None)
    if s is None and create:
        s = call('POST', '/subscriptions', {'data': {'type': 'subscriptions',
                 'attributes': {'name': pid, 'productId': pid, 'subscriptionPeriod': period, 'groupLevel': level,
                                'reviewNote': NOTE, 'familySharable': False},
                 'relationships': {'group': {'data': {'type': 'subscriptionGroups', 'id': g['id']}}}}})['data']
        summary(f'- Abonelik {pid} açıldı.')
    if s is None:
        summary(f'- {pid}: YOK')
        return
    sid = s['id']
    if create:
        have = {l['attributes']['locale'] for l in call('GET', f'/subscriptions/{sid}/subscriptionLocalizations')['data']}
        for loc, (name, desc) in texts.items():
            if loc not in have:
                call('POST', '/subscriptionLocalizations', {'data': {'type': 'subscriptionLocalizations',
                     'attributes': {'name': name, 'description': desc, 'locale': loc},
                     'relationships': {'subscription': {'data': {'type': 'subscriptions', 'id': sid}}}}}, fatal=False)
        if True:  # varsa Apple 409 verir, sorun değil
            call('POST', '/subscriptionAvailabilities', {'data': {'type': 'subscriptionAvailabilities',
                 'attributes': {'availableInNewTerritories': True},
                 'relationships': {'subscription': {'data': {'type': 'subscriptions', 'id': sid}},
                                   'availableTerritories': {'data': [{'type': 'territories', 'id': t} for t in territories()]}}}},
                 fatal=False)
        prices = call('GET', f'/subscriptions/{sid}/prices?limit=1')['data']
        if not prices:
            us = nearest(all_pages(f'/subscriptions/{sid}/pricePoints?filter[territory]=USA&limit=200'), usd)
            eq = all_pages(f'/subscriptionPricePoints/{us["id"]}/equalizations?include=territory&limit=200')
            tr = nearest(all_pages(f'/subscriptions/{sid}/pricePoints?filter[territory]=TUR&limit=200'), tl)
            pts = [us] + [p for p in eq if p['relationships'].get('territory', {}).get('data', {}).get('id') != 'TUR'] + [tr]
            n = 0
            for p in pts:
                r = call('POST', '/subscriptionPrices', {'data': {'type': 'subscriptionPrices',
                         'attributes': {'preserveCurrentPrice': False},
                         'relationships': {'subscription': {'data': {'type': 'subscriptions', 'id': sid}},
                                           'subscriptionPricePoint': {'data': {'type': 'subscriptionPricePoints', 'id': p['id']}}}}},
                         fatal=False)
                n += r is not None
            summary(f'  - fiyat: {us["attributes"]["customerPrice"]} $, Türkiye {tr["attributes"]["customerPrice"]} TL ({n} ülke)')
        shot = call('GET', f'/subscriptions/{sid}/appStoreReviewScreenshot', fatal=False)
        if not shot or not shot.get('data'):
            upload('subscriptionAppStoreReviewScreenshots', 'subscription', sid)
    s = call('GET', f'/subscriptions/{sid}')['data']
    locs = [l['attributes']['locale'] + ':' + str(l['attributes'].get('state')) for l in call('GET', f'/subscriptions/{sid}/subscriptionLocalizations')['data']]
    pr = call('GET', f'/subscriptions/{sid}/prices?limit=200')['data']
    shot = call('GET', f'/subscriptions/{sid}/appStoreReviewScreenshot', fatal=False) or {}
    sd = shot.get('data') or {}
    av = call('GET', f'/subscriptions/{sid}/subscriptionAvailability', fatal=False) or {}
    summary(f'- {pid}: **{s["attributes"].get("state")}** · diller {locs} · fiyat {len(pr)} ülke · '
            f'görsel {(sd.get("attributes") or {}).get("assetDeliveryState")} · satış bölgesi {"var" if av.get("data") else "yok"}')


# ---------------------------------------------------------------- tek seferlik
def consumable(aid, pid, usd, tl, texts, create):
    iaps = call('GET', f'/apps/{aid}/inAppPurchasesV2?filter[productId]={pid}&limit=10')['data']
    p = iaps[0] if iaps else None
    if p is None and create:
        p = v2('POST', '/inAppPurchases', {'data': {'type': 'inAppPurchases',
               'attributes': {'name': pid, 'productId': pid, 'inAppPurchaseType': 'CONSUMABLE', 'reviewNote': NOTE},
               'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}})['data']
        summary(f'- Tek seferlik ürün {pid} açıldı.')
    if p is None:
        summary(f'- {pid}: YOK')
        return
    iid = p['id']
    if create:
        have = {l['attributes']['locale'] for l in v2('GET', f'/inAppPurchases/{iid}/inAppPurchaseLocalizations')['data']}
        for loc, (name, desc) in texts.items():
            if loc not in have:
                call('POST', '/inAppPurchaseLocalizations', {'data': {'type': 'inAppPurchaseLocalizations',
                     'attributes': {'name': name, 'description': desc, 'locale': loc},
                     'relationships': {'inAppPurchaseV2': {'data': {'type': 'inAppPurchases', 'id': iid}}}}}, fatal=False)
        call('POST', '/inAppPurchaseAvailabilities', {'data': {'type': 'inAppPurchaseAvailabilities',
             'attributes': {'availableInNewTerritories': True},
             'relationships': {'inAppPurchase': {'data': {'type': 'inAppPurchases', 'id': iid}},
                               'availableTerritories': {'data': [{'type': 'territories', 'id': t} for t in territories()]}}}},
             fatal=False)
        manual = call('GET', f'/inAppPurchasePriceSchedules/{iid}/manualPrices?limit=5', fatal=False)
        if not manual or not manual.get('data'):
            us = nearest(v2_pages(f'/inAppPurchases/{iid}/pricePoints?filter[territory]=USA&limit=200'), usd)
            tr = nearest(v2_pages(f'/inAppPurchases/{iid}/pricePoints?filter[territory]=TUR&limit=200'), tl)
            call('POST', '/inAppPurchasePriceSchedules', {
                'data': {'type': 'inAppPurchasePriceSchedules', 'relationships': {
                    'inAppPurchase': {'data': {'type': 'inAppPurchases', 'id': iid}},
                    'baseTerritory': {'data': {'type': 'territories', 'id': 'USA'}},
                    'manualPrices': {'data': [{'type': 'inAppPurchasePrices', 'id': '${us}'},
                                              {'type': 'inAppPurchasePrices', 'id': '${tr}'}]}}},
                'included': [
                    {'type': 'inAppPurchasePrices', 'id': '${us}', 'attributes': {'startDate': None},
                     'relationships': {'inAppPurchasePricePoint': {'data': {'type': 'inAppPurchasePricePoints', 'id': us['id']}}}},
                    {'type': 'inAppPurchasePrices', 'id': '${tr}', 'attributes': {'startDate': None},
                     'relationships': {'inAppPurchasePricePoint': {'data': {'type': 'inAppPurchasePricePoints', 'id': tr['id']}}}}]},
                fatal=False)
            summary(f'  - fiyat: {us["attributes"]["customerPrice"]} $, Türkiye {tr["attributes"]["customerPrice"]} TL')
        shot = v2('GET', f'/inAppPurchases/{iid}/appStoreReviewScreenshot', fatal=False)
        if not shot or not shot.get('data'):
            upload('inAppPurchaseAppStoreReviewScreenshots', 'inAppPurchaseV2', iid)
    p = v2('GET', f'/inAppPurchases/{iid}')['data']
    locs = [l['attributes']['locale'] + ':' + str(l['attributes'].get('state')) for l in v2('GET', f'/inAppPurchases/{iid}/inAppPurchaseLocalizations')['data']]
    manual = call('GET', f'/inAppPurchasePriceSchedules/{iid}/manualPrices?limit=5', fatal=False) or {'data': []}
    shot = v2('GET', f'/inAppPurchases/{iid}/appStoreReviewScreenshot', fatal=False) or {}
    sd = shot.get('data') or {}
    summary(f'- {pid}: **{p["attributes"].get("state")}** · diller {locs} · elle fiyat {len(manual["data"])} · '
            f'görsel {(sd.get("attributes") or {}).get("assetDeliveryState")}')


def v2(method, path, body=None, fatal=True):
    """inAppPurchases uç noktaları /v2 altında."""
    import mac_imza
    old = mac_imza.API
    mac_imza.API = old.replace('/v1', '/v2')
    try:
        return call(method, path, body, fatal)
    finally:
        mac_imza.API = old


def v2_pages(path):
    out = []
    while path:
        r = v2('GET', path) if path.startswith('/inAppPurchases') else call('GET', path)
        out += r['data']
        nxt = r.get('links', {}).get('next')
        path = nxt.split('/v1', 1)[-1].split('/v2', 1)[-1] if nxt else None
    return out


def v2call(method, path, body=None, fatal=False):
    import mac_imza
    old = mac_imza.API
    mac_imza.API = old.replace('/v1', '/v2')
    try:
        return call(method, path, body, fatal)
    finally:
        mac_imza.API = old


def group_to_draft(aid):
    """Abonelik grubunun sürümünü (subscriptionGroupVersion, API 4.4.1) açıp
    yerelleştirmelerini girer ve iOS taslak gönderimine ekler. Göndermez."""
    g = group(aid, False)
    gid = g['id']
    summary(f'- Grup id {gid}: {g["attributes"]}')
    vers = None
    for path in (f'/subscriptionGroups/{gid}/versions', f'/subscriptionGroups/{gid}/subscriptionGroupVersions'):
        r = call('GET', path, fatal=False)
        if r is not None:
            vers = r.get('data') or []
            summary(f'- {path}: {[(v["id"], v.get("attributes")) for v in vers]}')
            break
    ver = next((v for v in (vers or []) if (v.get('attributes') or {}).get('state') in (None, 'PREPARE_FOR_SUBMISSION', 'READY_FOR_REVIEW')), None)
    if ver is None:
        r = call('POST', '/subscriptionGroupVersions', {'data': {'type': 'subscriptionGroupVersions',
                 'relationships': {'subscriptionGroup': {'data': {'type': 'subscriptionGroups', 'id': gid}}}}}, fatal=False)
        ver = r['data'] if r else None
        summary(f'- Grup sürümü açıldı: {ver and ver["id"]} {ver and ver.get("attributes")}')
    if ver is None:
        return
    vid = ver['id']
    have = v2call('GET', f'/subscriptionGroupVersions/{vid}/localizations') or call('GET', f'/subscriptionGroupVersions/{vid}/localizations', fatal=False) or {}
    locs = {(l.get('attributes') or {}).get('locale') for l in have.get('data', [])}
    summary(f'- Grup sürümü dilleri: {locs}')
    for loc in ('tr', 'en-US'):
        if loc in locs:
            continue
        r = v2call('POST', '/subscriptionGroupLocalizations', {'data': {'type': 'subscriptionGroupLocalizations',
                   'attributes': {'name': 'Netice Pro', 'locale': loc},
                   'relationships': {'subscriptionGroupVersion': {'data': {'type': 'subscriptionGroupVersions', 'id': vid}}}}})
        summary(f'  - {loc}: {"eklendi" if r else "eklenemedi"}')
    subs = call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]=IOS&filter[state]=READY_FOR_REVIEW&include=items&limit=5')
    for d in subs['data']:
        summary(f'- Taslak {d["id"]}: {d["attributes"]} · öğe {len(d["relationships"].get("items", {}).get("data", []))}')
    for inc in subs.get('included', []):
        rel = {k: (v.get('data') or {}).get('type') for k, v in (inc.get('relationships') or {}).items() if isinstance(v, dict) and v.get('data')}
        summary(f'  - öğe {inc["id"]} {inc.get("attributes", {}).get("state")} {rel}')
    if not subs['data']:
        summary('- Taslak gönderim yok.')
        return
    sid = subs['data'][0]['id']
    r = call('POST', '/reviewSubmissionItems', {'data': {'type': 'reviewSubmissionItems', 'relationships': {
             'reviewSubmission': {'data': {'type': 'reviewSubmissions', 'id': sid}},
             'subscriptionGroupVersion': {'data': {'type': 'subscriptionGroupVersions', 'id': vid}}}}}, fatal=False)
    summary(f'- Grup taslağa {"EKLENDİ" if r else "eklenemedi"}.')


IOS_NOTE = ('No account or sign-in is required. Netice Pro is sold with in-app purchases in this version: open the app > Pro '
            '(crown icon on the home screen) to see the two yearly subscriptions (Netice Pro, Netice Pro + AI) and two one-time '
            'products (3-month exam pass, 200 AI questions). All Pro features are also unlocked for a 14-day free trial on first '
            'launch. To test optical reading: create an exam, tap "Print forms" on the exam screen to open the bubble sheet PDF, '
            'fill some bubbles (or display it on another screen) and scan it with the camera. Contact: info@neticeoptik.com')


def mac_ready(aid, want='1.0.24'):
    """Mac sürümünün açıklama ve inceleme notunu satış açık hale getirir, taslağa ekler (göndermez)."""
    from mac_magaza import TR, EN, MAC_NOTE
    vs = call('GET', f'/apps/{aid}/appStoreVersions?filter[platform]=MAC_OS&filter[versionString]={want}&include=build')
    v = vs['data'][0]
    vid = v['id']
    b = next((i for i in vs.get('included', []) if i['type'] == 'builds'), None)
    summary(f'- macOS {want}: {v["attributes"].get("appStoreState")} · derleme {b and b["attributes"].get("version")}')
    for l in call('GET', f'/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50')['data']:
        loc = l['attributes']['locale']
        text = TR if loc.startswith('tr') else EN
        r = call('PATCH', f'/appStoreVersionLocalizations/{l["id"]}', {'data': {'type': 'appStoreVersionLocalizations',
                 'id': l['id'], 'attributes': {'description': text['description']}}}, fatal=False)
        summary(f'  - açıklama {loc}: {"güncellendi" if r else "olmadı"}')
    cur = call('GET', f'/appStoreVersions/{vid}/appStoreReviewDetail', fatal=False)
    if cur and cur.get('data'):
        r = call('PATCH', f'/appStoreReviewDetails/{cur["data"]["id"]}', {'data': {'type': 'appStoreReviewDetails',
                 'id': cur['data']['id'], 'attributes': {'notes': (MAC_NOTE + IOS_NOTE)[:4000], 'contactEmail': 'info@neticeoptik.com'}}}, fatal=False)
        summary(f'- inceleme notu: {"güncellendi" if r else "olmadı"}')
    subs = call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]=MAC_OS&filter[state]=READY_FOR_REVIEW&limit=5')['data']
    if subs:
        sid = subs[0]['id']
        summary(f'- Mac taslağı zaten var: {sid}')
    else:
        r = call('POST', '/reviewSubmissions', {'data': {'type': 'reviewSubmissions', 'attributes': {'platform': 'MAC_OS'},
                 'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}}, fatal=False)
        sid = r and r['data']['id']
        summary(f'- Mac taslağı açıldı: {sid}')
    if sid:
        r = call('POST', '/reviewSubmissionItems', {'data': {'type': 'reviewSubmissionItems', 'relationships': {
                 'reviewSubmission': {'data': {'type': 'reviewSubmissions', 'id': sid}},
                 'appStoreVersion': {'data': {'type': 'appStoreVersions', 'id': vid}}}}}, fatal=False)
        summary(f'- Mac sürümü taslağa {"EKLENDİ" if r else "eklenemedi (zaten ekli olabilir)"}.')


def main(mode):
    if mode == 'mac':
        return mac_ready(app_id())
    if mode == 'grup':
        return group_to_draft(app_id())
    create = mode == 'olustur'
    aid = app_id()
    summary(f'## App Store Pro ürünleri ({mode})')
    g = group(aid, create)
    if g is not None:
        gl = [l['attributes']['locale'] + ':' + str(l['attributes'].get('state')) for l in call('GET', f'/subscriptionGroups/{g["id"]}/subscriptionGroupLocalizations')['data']]
        summary(f'- Grup dilleri: {gl}')
    for pid, kind, period, level, usd, tl, texts in PRODUCTS:
        if kind == 'SUB':
            subscription(g, pid, period, level, usd, tl, texts, create)
        else:
            consumable(aid, pid, usd, tl, texts, create)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'durum')
