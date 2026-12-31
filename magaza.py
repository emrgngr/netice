"""App Store Connect kayıtlarını doldurur: magaza.py <malzeme klasörü> kitabe kunye ...
Metinler, görüntüler, ücretsiz fiyat, ülkeler, yıllık abonelik ve fiyatları. Dolu olanı yeniden açmaz. İncelemeye GÖNDERMEZ."""
import glob, hashlib, json, os, sys, urllib.request
import mac_imza as m

AD, PROG = sys.argv[1], sys.argv[2:]
T, MAS = json.load(open(AD + '/appstore.json')), json.load(open(AD + '/mas.json'))
FIYAT = {'kitabe': ('1990', '78.99'), 'kunye': ('4999', '148.99'), 'mihman': ('2999', '98.99'), 'nizam': ('2999', '98.99'), 'ekip': ('4999', '148.99')}
SURUM = json.load(open(AD + '/surum.json'))
DIL = {'tr': 'tr', 'en': 'en-US'}
GIZ = {'tr': 'https://www.neticeoptik.com/gizlilik.html', 'en': 'https://www.neticeoptik.com/en/gizlilik.html'}
hata = []


def v2(f):
    def g(method, path, *a, **k):
        old = m.API
        m.API = old.replace('/v1', '/v2')
        try:
            return f(method, path, *a, **k)
        finally:
            m.API = old
    return g


def al(path):
    """GET, bütün sayfalar."""
    d, out = m.call('GET', path), []
    while True:
        out += d['data']
        nx = d.get('links', {}).get('next')
        if not nx:
            return out
        d = m.call('GET', nx.replace(m.API, ''))


def yaz(method, tip, attrs=None, rel=None, id=None, inc=None, ne=''):
    b = {'data': {'type': tip}}
    if attrs is not None: b['data']['attributes'] = attrs
    if rel: b['data']['relationships'] = {k: {'data': v} for k, v in rel.items()}
    if id: b['data']['id'] = id
    if inc: b['included'] = inc
    f = v2(m.call) if tip == 'appAvailabilities' else m.call
    r = f(method, '/' + tip + (f'/{id}' if id else ''), b, fatal=False)
    if r is None: hata.append(ne or f'{method} {tip}')
    elif ne: print('  ' + ne + ': tamam')
    return r and r.get('data')


def r_(tip, id): return {'type': tip, 'id': id}


def yukle(tip, rel, dosya, ne):
    data = open(dosya, 'rb').read()
    s = yaz('POST', tip, {'fileName': os.path.basename(dosya), 'fileSize': len(data)}, rel, ne=ne)
    if not s: return
    for op in s['attributes']['uploadOperations']:
        q = urllib.request.Request(op['url'], data=data[op['offset']:op['offset'] + op['length']], method=op['method'], headers={h['name']: h['value'] for h in op.get('requestHeaders', [])})
        urllib.request.urlopen(q, timeout=120).read()
    yaz('PATCH', tip, {'uploaded': True, 'sourceFileChecksum': hashlib.md5(data).hexdigest()}, id=s['id'], ne=ne + ' bitti')


ULKE = [t['id'] for t in al('/territories?limit=200')]
print(len(ULKE), 'ülke')
# İletişim bilgisi, hesaptaki yayınlanmış Netice uygulamasından alınır; günlüğe yazılmaz.
ILET = {}
for x in al('/apps?filter[bundleId]=com.netice.netice'):
    for v in al(f"/apps/{x['id']}/appStoreVersions?limit=10"):
        d = m.call('GET', f"/appStoreVersions/{v['id']}/appStoreReviewDetail", fatal=False)
        if d and d.get('data') and d['data']['attributes'].get('contactPhone'):
            ILET = {k: d['data']['attributes'][k] for k in ('contactFirstName', 'contactLastName', 'contactPhone', 'contactEmail')}
            break
print('iletişim bilgisi', 'var' if ILET else 'YOK')

for k in PROG:
    M, X = MAS[k], T[k]
    app = m.call('GET', f"/apps?filter[bundleId]={M['appId']}")['data']
    if not app: hata.append(k + ' kaydı yok'); continue
    A = app[0]['id']; print('==', k, A)
    # Sürüm, metinler, görüntüler
    L = al(f'/apps/{A}/appStoreVersions?filter[platform]=MAC_OS&limit=20'); V = L[0]
    # Güncelleme: yayında bir sürüm varsa ve en yenisi oysa, yeni sürüm açılır. İncelemedekine dokunulmaz.
    gun = any(v['attributes']['appStoreState'] in ('READY_FOR_SALE', 'REPLACED_WITH_NEW_VERSION') for v in L)
    say = lambda t: [int(x) for x in t.split('.')]
    if V['attributes']['appStoreState'] == 'READY_FOR_SALE':
        if say(SURUM[k]) <= say(V['attributes']['versionString']): hata.append(k + ' yeni sürüm numarası yayındakinden büyük değil'); continue
        V = yaz('POST', 'appStoreVersions', {'platform': 'MAC_OS', 'versionString': SURUM[k], 'releaseType': 'AFTER_APPROVAL', 'copyright': '2026 Emine Ebru GÜNGÖR'}, {'app': r_('apps', A)}, ne='yeni sürüm ' + SURUM[k])
        if not V: continue
    if gun and not all(X[d].get('yeni') for d in DIL): hata.append(k + ' yenilikler metni yok'); continue
    if V['attributes']['appStoreState'] not in ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY'):
        hata.append(k + ' sürümü düzenlenemiyor'); continue
    # Ad, alt başlık, gizlilik adresi, bölüm
    I = al(f'/apps/{A}/appInfos'); I = next((i for i in I if i['attributes'].get('appStoreState') not in ('READY_FOR_SALE', 'REPLACED_WITH_NEW_VERSION')), I[0])['id']  # güncellemede düzenlenebilir olanı
    var = {l['attributes']['locale']: l['id'] for l in al(f'/appInfos/{I}/appInfoLocalizations')}
    for d, loc in DIL.items():
        a = {'name': X[d]['name'], 'subtitle': X[d]['subtitle'], 'privacyPolicyUrl': GIZ[d]}
        if loc in var: yaz('PATCH', 'appInfoLocalizations', a, id=var[loc], ne=f'ad {loc}')
        else: yaz('POST', 'appInfoLocalizations', dict(a, locale=loc), {'appInfo': r_('appInfos', I)}, ne=f'ad {loc}')
    yaz('PATCH', 'appInfos', None, {'primaryCategory': r_('appCategories', M['category'].split('.')[-1].upper())}, id=I, ne='bölüm')
    V = V['id']; yaz('PATCH', 'appStoreVersions', {'versionString': SURUM[k], 'copyright': '2026 Emine Ebru GÜNGÖR'}, id=V, ne='sürüm ' + SURUM[k])
    var = {l['attributes']['locale']: l['id'] for l in al(f'/appStoreVersions/{V}/appStoreVersionLocalizations?limit=50')}
    for d, loc in DIL.items():
        a = {'description': X[d]['desc'], 'keywords': X[d]['keywords'], 'promotionalText': X[d]['promo'], 'supportUrl': 'https://www.neticeoptik.com', 'marketingUrl': 'https://www.neticeoptik.com'}
        if gun: a['whatsNew'] = X[d]['yeni']
        if loc not in var:
            r = yaz('POST', 'appStoreVersionLocalizations', dict(a, locale=loc), {'appStoreVersion': r_('appStoreVersions', V)}, ne=f'metin {loc}')
            if not r: continue
            var[loc] = r['id']
        else: yaz('PATCH', 'appStoreVersionLocalizations', a, id=var[loc], ne=f'metin {loc}')
        s = [x for x in al(f'/appStoreVersionLocalizations/{var[loc]}/appScreenshotSets') if x['attributes']['screenshotDisplayType'] == 'APP_DESKTOP']
        s = s[0] if s else yaz('POST', 'appScreenshotSets', {'screenshotDisplayType': 'APP_DESKTOP'}, {'appStoreVersionLocalization': r_('appStoreVersionLocalizations', var[loc])})
        dos = sorted(glob.glob(f'{AD}/ekran/{k}/{d}/*.png'))
        if not s or not dos: hata.append(f'{k} {loc} görüntüsü yok'); continue
        eski = al(f"/appScreenshotSets/{s['id']}/appScreenshots")
        if eski and [e['attributes'].get('sourceFileChecksum') for e in eski] != [hashlib.md5(open(f, 'rb').read()).hexdigest() for f in dos]:
            for e in eski: m.call('DELETE', f"/appScreenshots/{e['id']}", fatal=False)
            eski = al(f"/appScreenshotSets/{s['id']}/appScreenshots")
            if eski: hata.append(f'{k} {loc} eski görüntüler silinemedi'); continue
        if not eski:
            for f in dos: yukle('appScreenshots', {'appScreenshotSet': r_('appScreenshotSets', s['id'])}, f, f'görüntü {loc} {os.path.basename(f)}')
    d = m.call('GET', f'/appStoreVersions/{V}/appStoreReviewDetail', fatal=False)
    a = dict(ILET, demoAccountRequired=False, notes=X['not'])
    if d and d.get('data'): yaz('PATCH', 'appStoreReviewDetails', a, id=d['data']['id'], ne='denetçi notu')
    else: yaz('POST', 'appStoreReviewDetails', a, {'appStoreVersion': r_('appStoreVersions', V)}, ne='denetçi notu')
    # Uygulama ücretsiz, bütün ülkelerde
    q = m.call('GET', f'/apps/{A}/appPriceSchedule?include=manualPrices', fatal=False)
    if not (q and q.get('included')):
        p = next((p for p in al(f'/apps/{A}/appPricePoints?filter[territory]=USA&limit=200') if float(p['attributes']['customerPrice']) == 0), None)
        yaz('POST', 'appPriceSchedules', None, {'app': r_('apps', A), 'baseTerritory': r_('territories', 'USA'), 'manualPrices': [r_('appPrices', '${p}')]},
            inc=[{'type': 'appPrices', 'id': '${p}', 'attributes': {'startDate': None}, 'relationships': {'appPricePoint': {'data': r_('appPricePoints', p['id'])}}}], ne='ücretsiz fiyat')
    if not m.call('GET', f'/apps/{A}/appAvailabilityV2', fatal=False):
        yaz('POST', 'appAvailabilities', {'availableInNewTerritories': True}, {'app': r_('apps', A), 'territoryAvailabilities': [r_('territoryAvailabilities', '${%s}' % u) for u in ULKE]},
            inc=[{'type': 'territoryAvailabilities', 'id': '${%s}' % u, 'attributes': {'available': True}, 'relationships': {'territory': {'data': r_('territories', u)}}} for u in ULKE], ne='ülkeler')
    # Yıllık abonelik
    G = al(f'/apps/{A}/subscriptionGroups?limit=10'); G = G[0] if G else yaz('POST', 'subscriptionGroups', {'referenceName': X['en']['name']}, {'app': r_('apps', A)}, ne='abonelik grubu')
    if not G: continue
    var = {l['attributes']['locale'] for l in al(f"/subscriptionGroups/{G['id']}/subscriptionGroupLocalizations")}
    for d, loc in DIL.items():
        if loc not in var: yaz('POST', 'subscriptionGroupLocalizations', {'name': X[d]['name'], 'locale': loc}, {'subscriptionGroup': r_('subscriptionGroups', G['id'])}, ne=f'grup adı {loc}')
    S = [s for s in al(f"/subscriptionGroups/{G['id']}/subscriptions") if s['attributes']['productId'] == M['product']]
    S = S[0] if S else yaz('POST', 'subscriptions', {'name': X['en']['sub'][0], 'productId': M['product'], 'familySharable': False, 'subscriptionPeriod': 'ONE_YEAR', 'groupLevel': 1,
        'reviewNote': 'Bought in Settings › Licence of the main window. The free trial is kept by the program itself and is not an App Store offer.'}, {'group': r_('subscriptionGroups', G['id'])}, ne='abonelik ' + M['product'])
    if not S: continue
    S = S['id']; var = {l['attributes']['locale'] for l in al(f'/subscriptions/{S}/subscriptionLocalizations')}
    for d, loc in DIL.items():
        if loc not in var: yaz('POST', 'subscriptionLocalizations', {'name': X[d]['sub'][0], 'description': X[d]['sub'][1], 'locale': loc}, {'subscription': r_('subscriptions', S)}, ne=f'abonelik adı {loc}')
    if not m.call('GET', f'/subscriptions/{S}/subscriptionAvailability', fatal=False):
        yaz('POST', 'subscriptionAvailabilities', {'availableInNewTerritories': True}, {'subscription': r_('subscriptions', S), 'availableTerritories': [r_('territories', u) for u in ULKE]}, ne='abonelik ülkeleri')
    # Fiyat: Türkiye ve ABD bizim verdiğimiz, öbürleri Apple'ın ABD fiyatına denk saydığı
    def nokta(u, istenen):
        P = al(f'/subscriptions/{S}/pricePoints?filter[territory]={u}&limit=200'); i = float(istenen)
        p = min(P, key=lambda p: abs(float(p['attributes']['customerPrice']) - i)); f = float(p['attributes']['customerPrice'])
        print('  fiyat', u, 'istenen', istenen, 'bulunan', f, 'payımız', p['attributes'].get('proceeds'))
        if abs(f - i) > 0.01:
            hata.append(f'{k} {u} fiyatı {istenen} yok; yakınları {sorted({float(q["attributes"]["customerPrice"]) for q in P if abs(float(q["attributes"]["customerPrice"]) - i) < i * .03})}'); return None
        return p['id']
    tr, us = nokta('TUR', FIYAT[k][0]), nokta('USA', FIYAT[k][1])
    if not tr or not us: continue
    dolu = {x['relationships']['territory']['data']['id'] for x in al(f'/subscriptions/{S}/prices?include=territory&limit=200') if x['relationships'].get('territory', {}).get('data')}
    hedef = {'TUR': tr, 'USA': us}
    for p in al(f'/subscriptionPricePoints/{us}/equalizations?include=territory&limit=200'): hedef.setdefault(p['relationships']['territory']['data']['id'], p['id'])
    n = 0
    for u, p in hedef.items():
        if u in dolu: continue
        if yaz('POST', 'subscriptionPrices', {'startDate': None, 'preserveCurrentPrice': False}, {'subscription': r_('subscriptions', S), 'subscriptionPricePoint': r_('subscriptionPricePoints', p), 'territory': r_('territories', u)}): n += 1
    print('  fiyat girilen ülke', n, 'önceden', len(dolu))
    g = m.call('GET', f'/subscriptions/{S}/appStoreReviewScreenshot', fatal=False)
    if not (g and g.get('data')): yukle('subscriptionAppStoreReviewScreenshots', {'subscription': r_('subscriptions', S)}, f'{AD}/ekran/{k}/lisans.png', 'abonelik görüntüsü')
    print('  abonelik durumu', m.call('GET', f'/subscriptions/{S}')['data']['attributes']['state'])
import time; time.sleep(30)
for k in PROG:
    app = m.call('GET', f"/apps?filter[bundleId]={MAS[k]['appId']}")['data'][0]['id']
    for g in al(f'/apps/{app}/subscriptionGroups'):
        for s in al(f"/subscriptionGroups/{g['id']}/subscriptions"):
            z = m.call('GET', f"/subscriptions/{s['id']}/appStoreReviewScreenshot", fatal=False) or {}
            print('DURUM', k, s['attributes']['productId'], s['attributes']['state'], ((z.get('data') or {}).get('attributes') or {}).get('assetDeliveryState', {}).get('state'), 'fiyat', len(al(f"/subscriptions/{s['id']}/prices?limit=200")))
    q = m.call('GET', f'/apps/{app}/appPriceSchedule?include=manualPrices', fatal=False) or {}; print('DURUM', k, 'uygulama fiyat kaydı', len(q.get('included', [])))
print('HATALAR', len(hata)); [print(' -', h) for h in hata]
sys.exit(1 if hata else 0)
