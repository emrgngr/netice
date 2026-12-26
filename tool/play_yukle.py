"""Google Play sürümlerinin durumunu gösterir; istenirse yeni sürümü yükler.

python3 tool/play_yukle.py durum <paket>
python3 tool/play_yukle.py yukle <paket> <kanal> <sürüm adı> <dosya.aab> <notlar.json>

"yukle" dosyayı verilen kanalda tam yayın olarak Google incelemesine gönderir.
Kanalda zaten bir sürüm olması ve yeni sürüm kodunun hepsinden büyük olması
gerekir; değilse hiçbir şey değişmez. Notlar: {"tr-TR": "...", "en-US": "..."}.
Fiyatlara, ürünlere, ülkelere ve test kullanıcılarına dokunmaz. Mağaza açıklamasında
yalnız Pro denemesinin süresi (SURE) düzeltilir.

Ortam değişkeni: PLAY_SERVICE_ACCOUNT_JSON (hizmet hesabı anahtarı).
"""
import json
import os
import socket
import sys

from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload

SURE = {'com.netice.netice': ('14 gün ücretsiz deneyin', '30 gün ücretsiz deneyin')}
socket.setdefaulttimeout(900)  # büyük paketlerin Google tarafında işlenmesi uzun sürer
KAPSAM = ['https://www.googleapis.com/auth/androidpublisher']


def baglan():
    bilgi = json.loads(os.environ['PLAY_SERVICE_ACCOUNT_JSON'])
    print('hesap adı:', bilgi['client_email'].split('@')[0])
    kimlik = service_account.Credentials.from_service_account_info(bilgi, scopes=KAPSAM)
    return build('androidpublisher', 'v3', credentials=kimlik, cache_discovery=False).edits()


def kanallar(edits, paket, eid):
    return edits.tracks().list(packageName=paket, editId=eid).execute().get('tracks', [])


def goster(edits, paket, eid):
    for k in kanallar(edits, paket, eid):
        for r in k.get('releases', []):
            print(f'- {paket} {k["track"]}: {r.get("name")} {r.get("versionCodes")} {r.get("status")}'
                  f' {r.get("userFraction", "")} notlar={[n["language"] for n in r.get("releaseNotes", [])]}')


def durum(paket):
    edits = baglan()
    eid = edits.insert(packageName=paket, body={}).execute()['id']
    try:
        goster(edits, paket, eid)
        for l in edits.listings().list(packageName=paket, editId=eid).execute().get('listings', []):
            for satir in (l.get('shortDescription', '') + '\n' + l.get('fullDescription', '')).split('\n'):
                if any(s in satir for s in ('14', '30 ', 'deneme')):
                    print('  ', l['language'], '|', satir)
    finally:
        edits.delete(packageName=paket, editId=eid).execute()


def yukle(paket, kanal, ad, dosya, notlar):
    edits = baglan()
    eid = edits.insert(packageName=paket, body={}).execute()['id']
    try:
        tum = kanallar(edits, paket, eid)
        kodlar = {k['track']: [int(c) for r in k.get('releases', []) for c in r.get('versionCodes') or []] for k in tum}
        if not kodlar.get(kanal):
            sys.exit(f'{paket}: {kanal} kanalında sürüm yok, yükleme durduruldu.')
        medya = MediaFileUpload(dosya, mimetype='application/octet-stream', chunksize=32 << 20, resumable=True)
        istek = edits.bundles().upload(packageName=paket, editId=eid, media_body=medya)
        cevap = None
        while cevap is None:
            _, cevap = istek.next_chunk(num_retries=5)
        kod = cevap['versionCode']
        eski = max(c for l in kodlar.values() for c in l)
        if kod <= eski:
            sys.exit(f'{paket}: yeni sürüm kodu {kod}, yüklü olan {eski}; yükleme durduruldu.')
        surum = {'name': f'{kod} ({ad})', 'versionCodes': [str(kod)], 'status': 'completed',
                 'releaseNotes': [{'language': d, 'text': t} for d, t in notlar.items()]}
        edits.tracks().update(packageName=paket, editId=eid, track=kanal,
                              body={'track': kanal, 'releases': [surum]}).execute()
        if paket in SURE:
            for l in edits.listings().list(packageName=paket, editId=eid).execute().get('listings', []):
                yeni = l.get('fullDescription', '').replace(*SURE[paket])
                if yeni != l.get('fullDescription', ''):
                    edits.listings().patch(packageName=paket, editId=eid, language=l['language'],
                                           body={'fullDescription': yeni}).execute()
                    print(f'- {l["language"]} açıklamasında deneme süresi düzeltildi')
        edits.validate(packageName=paket, editId=eid).execute()
        edits.commit(packageName=paket, editId=eid).execute()
        eid = None
        print(f'- {paket} {kanal}: {surum["name"]} Google incelemesine gönderildi')
    finally:
        if eid:
            edits.delete(packageName=paket, editId=eid).execute()


if __name__ == '__main__':
    if sys.argv[1] == 'yukle':
        with open(sys.argv[6], encoding='utf-8') as f:
            yukle(*sys.argv[2:6], json.load(f))
    else:
        durum(sys.argv[2])
