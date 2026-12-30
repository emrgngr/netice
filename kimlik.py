"""Paket kimliklerini Apple geliştirici hesabına ekler (yoksa): kimlik.py kitabe kunye ..."""
import sys

import mac_imza as m

AD = {'kitabe': 'Netice Kitabe', 'kunye': 'Netice Kunye', 'mihman': 'Netice Mihman', 'nizam': 'Netice Nizam', 'ekip': 'Netice Ekip'}
var = {b['attributes']['identifier'] for b in m.call('GET', '/bundleIds?limit=200')['data']}
for k in sys.argv[1:]:
    b = 'com.netice.' + k
    if b in var:
        print(b, 'zaten var'); continue
    r = m.call('POST', '/bundleIds', {'data': {'type': 'bundleIds', 'attributes': {'identifier': b, 'name': AD[k], 'platform': 'MAC_OS'}}})['data']
    caps = m.call('GET', f"/bundleIds/{r['id']}/bundleIdCapabilities", fatal=False) or {'data': []}
    print(b, 'eklendi', r['attributes']['platform'], [c['attributes']['capabilityType'] for c in caps['data']])
