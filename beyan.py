"""Kullanıcının onayladığı beyanlar (29.12.2026 kartı): zararlı içerik yok, standart şifreleme, Fransa kapalı. beyan.py kitabe kunye ..."""
import sys
import mac_imza as m
HATA = []


def al(path):
    d, out = m.call('GET', path), []
    while True:
        out += d['data']; nx = d.get('links', {}).get('next')
        if not nx: return out
        d = m.call('GET', nx.replace(m.API, ''))


def yaz(method, tip, a=None, rel=None, id=None, ne=''):
    b = {'type': tip}
    if a is not None: b['attributes'] = a
    if rel: b['relationships'] = {k: {'data': v} for k, v in rel.items()}
    if id: b['id'] = id
    r = m.call(method, f'/{tip}' + (f'/{id}' if id else ''), {'data': b}, fatal=False)
    print(' ', ne, 'tamam' if r is not None else 'HATA')
    if r is None: HATA.append(ne)
    return r


YOK = ['alcoholTobaccoOrDrugUseOrReferences', 'contests', 'gamblingSimulated', 'gunsOrOtherWeapons', 'medicalOrTreatmentInformation', 'profanityOrCrudeHumor', 'sexualContentGraphicAndNudity', 'sexualContentOrNudity',
       'horrorOrFearThemes', 'matureOrSuggestiveThemes', 'violenceCartoonOrFantasy', 'violenceRealistic', 'violenceRealisticProlongedGraphicOrSadistic']
HAYIR = ['gambling', 'unrestrictedWebAccess', 'lootBox', 'advertising', 'ageAssurance', 'healthOrWellnessTopics', 'messagingAndChat', 'parentalControls', 'userGeneratedContent']
API2 = m.API.replace('/v1', '/v2')
for k in sys.argv[1:]:
    A = m.call('GET', f'/apps?filter[bundleId]=com.netice.{k}')['data'][0]['id']; print('==', k, A)
    # Kitabe, ISBN aramasında Google Books ve Open Library bilgisini gösterir.
    yaz('PATCH', 'apps', {'contentRightsDeclaration': 'USES_THIRD_PARTY_CONTENT' if k == 'kitabe' else 'DOES_NOT_USE_THIRD_PARTY_CONTENT'}, id=A, ne='içerik hakkı')
    I = al(f'/apps/{A}/appInfos')[0]['id']; d = m.call('GET', f'/appInfos/{I}/ageRatingDeclaration')['data']; var = d['attributes']
    a = {**{x: 'NONE' for x in YOK if x in var}, **{x: False for x in HAYIR if x in var}}; print('  bilinmeyen alanlar', [x for x in var if x not in a])
    yaz('PATCH', 'ageRatingDeclarations', a, id=d['id'], ne='yaş')
    print('  yaş sınırı', {x: y for x, y in al(f'/apps/{A}/appInfos')[0]['attributes'].items() if 'ge' in x and 'ating' in x})
    # Fransa
    m.API = API2
    T = al(f'/appAvailabilities/{A}/territoryAvailabilities?include=territory&limit=200'); m.API = API2.replace('/v2', '/v1')
    fr = [t for t in T if t['relationships'].get('territory', {}).get('data', {}).get('id') == 'FRA']
    for t in fr: yaz('PATCH', 'territoryAvailabilities', {'available': False}, id=t['id'], ne='Fransa kapalı')
    if not fr: HATA.append(k + ' Fransa bulunamadı')
    for g in al(f'/apps/{A}/subscriptionGroups'):
        for s in al(f"/subscriptionGroups/{g['id']}/subscriptions"):
            U = [t['id'] for t in al('/territories?limit=200') if t['id'] != 'FRA']
            yaz('POST', 'subscriptionAvailabilities', {'availableInNewTerritories': True}, {'subscription': {'type': 'subscriptions', 'id': s['id']}, 'availableTerritories': [{'type': 'territories', 'id': u} for u in U]}, ne=f'abonelik {len(U)} ülke')
    # Şifreleme
    E = al(f'/appEncryptionDeclarations?filter[app]={A}')
    if not E:
        r = yaz('POST', 'appEncryptionDeclarations', {'appDescription': 'Local program for institutions. Records and backups are encrypted with standard AES-256-GCM; connections use TLS. No proprietary cryptography.', 'containsProprietaryCryptography': False, 'containsThirdPartyCryptography': True, 'availableOnFrenchStore': False},
                {'app': {'type': 'apps', 'id': A}}, ne='şifreleme beyanı')
        E = [r['data']] if r else []
    for e in E: print('  şifreleme', e['id'], {x: y for x, y in e['attributes'].items() if x in ('appEncryptionDeclarationState', 'exempt', 'availableOnFrenchStore', 'codeValue')})
    for b in al(f'/builds?filter[app]={A}&limit=10'): print('  derleme', b['attributes']['version'], b['attributes']['processingState'], b['attributes'].get('usesNonExemptEncryption'))
print('HATALAR', HATA)
