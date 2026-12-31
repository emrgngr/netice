"""Denetçi notundaki "Network" bölümünü yeniler, başka hiçbir şeye dokunmaz. notlar.py kitabe kunye ... | --yaz: yalnız metni basar"""
import sys
KIM = {
    'kitabe': ('Netice Kitabe', 'librarians at other desks lend and return books with the same records, and members can look up their own loans from a phone'),
    'kunye': ('Netice Künye', 'staff in other offices use the same student records, and students can look up their own marks'),
    'mihman': ('Netice Mihman', 'reception staff at other gates register visitors in the same records'),
    'nizam': ('Netice Nizam', 'staff in other units prepare the duty roster in the same records, and staff members can look up their own duties'),
    'ekip': ('Netice Ekip', 'staff in other offices use the same personnel records, and employees can see and request their own leave'),
}
def metin(k):
    ad, is_ = KIM[k]
    yol = 'go to Settings › Institution’s network, tick “Let other computers on the institution’s network use it” and save.'
    if k == 'ekip': yol = 'go to Settings › Company’s network, tick “Let other computers on the company’s network use it” and save (the words are “Institution’s network” if you chose a public institution at set-up).'
    return f"""Network (com.apple.security.network.server): this entitlement is needed. The app listens for incoming connections in two ways.
1) Always: the whole interface is served by a small HTTP server inside the app on 127.0.0.1, and the app's own window connects to it. Without the entitlement the sandbox refuses the listening socket and the main window cannot open.
2) Optional, off by default: one Mac can act as the main computer of the institution. The app then runs an HTTPS server on the local network, and other computers connect to it with a web browser, so that {is_}. A standby computer can also connect to it to receive an encrypted copy of the records.
To see it: open the main window (not the sample window), create the local account, {yol} The page then shows the address and port other computers on the same network open in their browser.
The server is written in JavaScript (Node.js http and https modules, createServer and listen) and runs in the Electron main process, so a scan of the native code alone may not show it. The app does not accept connections from the internet and there is no server on our side."""
if __name__ == '__main__':
    if sys.argv[1] == '--yaz':
        for k in sys.argv[2:]: print('==', k); print(metin(k))
        sys.exit()
    import mac_imza as m
    for k in sys.argv[1:]:
        A = m.call('GET', f'/apps?filter[bundleId]=com.netice.{k}')['data'][0]['id']
        V = m.call('GET', f'/apps/{A}/appStoreVersions?filter[platform]=MAC_OS&limit=1')['data'][0]
        d = m.call('GET', f"/appStoreVersions/{V['id']}/appStoreReviewDetail")['data']; n = d['attributes']['notes']
        p = n.split('\n\n'); i = [j for j, x in enumerate(p) if x.startswith('Network')]
        if len(i) != 1: print(k, 'HATA: Network bölümü', len(i)); continue
        p[i[0]] = metin(k); y = '\n\n'.join(p)
        r = m.call('PATCH', f"/appStoreReviewDetails/{d['id']}", {'data': {'type': 'appStoreReviewDetails', 'id': d['id'], 'attributes': {'notes': y}}}, fatal=False)
        print(k, V['attributes']['appStoreState'], 'NOT YENİ' if r and r['data']['attributes']['notes'] == y else 'HATA', len(y))
