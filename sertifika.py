"""Artık kullanılmayan imza sertifikalarını kaldırır: sertifika.py <program> <numara...>
Yalnız aşağıdaki listede, yani bu işin kendi açtığı ve paketi bırakılmış olanlar silinir. Öbür programların ve başka işlerin sertifikasına dokunmaz."""
import sys
import mac_imza as m
BIRAKILAN = {'ekip': {'CHDYK44UFD': 'profiles', 'H3A32ZUN23': 'certificates', '47R3TYV3F6': 'certificates'}}  # Ekip 1.1.1 (55), Apple 12-31'de reddetti, yerine 1.4.0 geçti
k, ist = sys.argv[1], sys.argv[2:]
A = m.call('GET', f'/apps?filter[bundleId]=com.netice.{k}')['data'][0]['id']
V = m.call('GET', f'/apps/{A}/appStoreVersions?filter[platform]=MAC_OS&limit=1')['data'][0]['attributes']
print('  sürüm', V['versionString'], V['appStoreState'])
if V['appStoreState'] not in ('REJECTED', 'PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY'): sys.exit('  İncelemede ya da yayında: silinmedi')
for i in ist:
    if i not in BIRAKILAN.get(k, {}): print('  LİSTEDE YOK, silinmedi', i); continue
    print('  silindi' if m.call('DELETE', f'/{BIRAKILAN[k][i]}/{i}', fatal=False) is not None else '  HATA', i)
m.liste()
