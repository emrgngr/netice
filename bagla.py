"""Yüklenen en yeni paketi sürüme bağlar, şifreleme sorusunu yanıtlar, eksikleri yazar. İncelemeye GÖNDERMEZ. bagla.py kitabe kunye ..."""
import sys
import mac_imza as m
EN_AZ = {k: 40 for k in ('kitabe', 'kunye', 'mihman', 'nizam', 'ekip')}  # 40'tan öncekilerin sertifikası iptal
for k in sys.argv[1:]:
    A = m.call('GET', f'/apps?filter[bundleId]=com.netice.{k}')['data'][0]['id']; print('==', k)
    B = m.call('GET', f'/builds?filter[app]={A}&sort=-uploadedDate&limit=5')['data']
    for b in B: print('  paket', b['attributes']['version'], b['attributes']['processingState'], b['attributes'].get('usesNonExemptEncryption'), b['attributes'].get('minOsVersion'))
    V = m.call('GET', f'/apps/{A}/appStoreVersions?filter[platform]=MAC_OS&limit=1')['data'][0]; print('  sürüm', V['attributes']['versionString'], V['attributes']['appStoreState'], V['attributes'].get('releaseType'))
    if not B or B[0]['attributes']['processingState'] != 'VALID' or int(B[0]['attributes']['version']) < EN_AZ.get(k, 0): print('  HAZIR DEĞİL'); continue
    b = B[0]
    if b['attributes'].get('usesNonExemptEncryption') is None: m.call('PATCH', f"/builds/{b['id']}", {'data': {'type': 'builds', 'id': b['id'], 'attributes': {'usesNonExemptEncryption': False}}}, fatal=False)
    r = m.call('PATCH', f"/appStoreVersions/{V['id']}/relationships/build", {'data': {'type': 'builds', 'id': b['id']}}, fatal=False); print('  BAĞLANDI' if r is not None else '  HATA', b['attributes']['version'])
