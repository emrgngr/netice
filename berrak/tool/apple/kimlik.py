"""Apple'da com.netice.berrak paket kimliği yoksa açar; App Store kaydı var mı söyler."""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tool'))
from mac_imza import BUNDLE, call, summary  # noqa: E402

ids = [b for b in call('GET', f'/bundleIds?filter[identifier]={BUNDLE}')['data'] if b['attributes']['identifier'] == BUNDLE]
if not ids:
    call('POST', '/bundleIds', {'data': {'type': 'bundleIds', 'attributes': {
        'identifier': BUNDLE, 'name': 'Netice Berrak', 'platform': 'IOS'}}})
summary(f'- Paket kimliği {BUNDLE}: {"vardı" if ids else "açıldı"}')
apps = call('GET', f'/apps?filter[bundleId]={BUNDLE}')['data']
summary('- App Store kaydı: ' + (apps[0]['id'] if apps else 'YOK, App Store Connect sitesinden açılmalı'))
