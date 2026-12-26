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
import sys

from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload

KAPSAM = ['https://www.googleapis.com/auth/androidpublisher']


def baglan():
    bilgi = json.loads(os.environ['PLAY_SERVICE_ACCOUNT_JSON'])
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


if __name__ == '__main__':
    durum(sys.argv[2])
