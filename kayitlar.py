import mac_imza as m
for b in m.call('GET', '/bundleIds?limit=200')['data']: print('kimlik', b['attributes']['identifier'], b['attributes']['platform'])
for a in m.call('GET', '/apps?limit=200')['data']: print('uygulama', a['attributes']['bundleId'], a['attributes']['name'])
