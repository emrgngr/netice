"""iPhone App Store'da yeni sürümü hazırlar (App Store Connect API).

python3 tool/ios_surum.py <sürüm> <derleme_no>

* Düzenlenebilir bir iOS sürümü varsa onu, yoksa yeni sürüm açar ve numarasını verir,
* "Bu sürümdeki yenilikler" metnini tool/surum_notlari.txt'den girer (Türkçe; diğer diller İngilizce),
* Türkçe açıklama ve anahtar kelimeleri tool/magaza/app-store/ dosyalarından girer,
* işlenmiş derlemeyi sürüme bağlar.

İncelemeye gönderme düğmesine kullanıcı basar. Tekrar çalıştırmak güvenlidir.

Ortam değişkenleri:
  PLATFORM=MAC_OS     aynı işi Mac sürümü için yapar (Mac'te açıklamaya dokunulmaz)
  ACIKLAMA_KORU=1     mağaza açıklaması ve anahtar kelimeler değiştirilmez; yalnız yenilikler
                      metni, sürüm numarası ve derleme (sayfa başka yerden güncellendiyse)
"""
import os
import re
import sys
import time

sys.path.insert(0, os.path.dirname(__file__))
from mac_imza import call, summary  # noqa: E402
from mac_magaza import app_id, versions  # noqa: E402

EDITABLE = ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY')


def notes():
    p = os.path.join(os.path.dirname(__file__), 'surum_notlari.txt')
    s = open(p, encoding='utf-8').read() if os.path.exists(p) else ''
    get = lambda t: (re.search(f'<{t}>\n(.*?)</{t}>', s, re.S) or [None, ''])[1].strip()
    return get('tr-TR'), get('en-US')


def store_text(name):
    """tool/magaza/app-store/<name> içeriği (yoksa boş)."""
    p = os.path.join(os.path.dirname(__file__), 'magaza', 'app-store', name)
    return open(p, encoding='utf-8').read().strip() if os.path.exists(p) else ''


PLATFORM = os.environ.get('PLATFORM', 'IOS').strip() or 'IOS'
AD = 'Mac' if PLATFORM == 'MAC_OS' else 'iOS'


def main(want, build_no):
    aid = app_id()
    ios = versions(aid, PLATFORM)
    for v in ios:
        summary(f'- {AD} {v["attributes"]["versionString"]}: {v["attributes"].get("appStoreState")}')
    ed = next((v for v in ios if v['attributes'].get('appStoreState') in EDITABLE), None)
    if ed is None and os.environ.get('GERI_CEK') == '1':
        # Kullanıcının isteğiyle incelemedeki eski iOS sürümünü geri çek (yalnız iOS gönderimi).
        subs = call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]={PLATFORM}'
                           f'&filter[state]=WAITING_FOR_REVIEW,IN_REVIEW,READY_FOR_REVIEW&limit=5')['data']
        for s in subs:
            r = call('PATCH', f'/reviewSubmissions/{s["id"]}', {'data': {'type': 'reviewSubmissions', 'id': s['id'],
                     'attributes': {'canceled': True}}}, fatal=False)
            summary(f'- İncelemedeki {AD} gönderimi geri çekildi.' if r is not None else f'- {AD} gönderimi geri çekilemedi.')
        for _ in range(20):
            ios = versions(aid, PLATFORM)
            ed = next((v for v in ios if v['attributes'].get('appStoreState') in EDITABLE), None)
            if ed is not None:
                break
            time.sleep(15)
    if ed is None:
        if any(v['attributes'].get('appStoreState') in ('WAITING_FOR_REVIEW', 'IN_REVIEW') for v in ios):
            sys.exit(f'İncelemede bir {AD} sürümü var; önce "İncelemeden kaldır" yapılmalı.')
        ed = call('POST', '/appStoreVersions', {'data': {'type': 'appStoreVersions',
                  'attributes': {'platform': PLATFORM, 'versionString': want},
                  'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}})['data']
        summary(f'- Yeni {AD} sürümü {want} açıldı.')
    vid = ed['id']
    if ed['attributes']['versionString'] != want:
        r = call('PATCH', f'/appStoreVersions/{vid}', {'data': {'type': 'appStoreVersions', 'id': vid,
                 'attributes': {'versionString': want}}}, fatal=False)
        summary(f'- Sürüm numarası {want} yapıldı.' if r is not None else f'- Sürüm numarası {want} yapılamadı.')
    tr, en = notes()
    for l in call('GET', f'/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50')['data']:
        loc = l['attributes']['locale']
        text = tr if loc.startswith('tr') else en
        attrs = {'whatsNew': text} if text else {}
        if loc.startswith('tr') and PLATFORM == 'IOS' and os.environ.get('ACIKLAMA_KORU') != '1':
            # Mağaza açıklaması ve anahtar kelimeler (taslak başlıklar olmadan).
            desc, kw = store_text('aciklama_tr.txt'), store_text('anahtar_kelimeler_tr.txt')
            if desc:
                attrs['description'] = desc
            if kw:
                attrs['keywords'] = kw
        if not attrs:
            continue
        r = call('PATCH', f'/appStoreVersionLocalizations/{l["id"]}', {'data': {'type': 'appStoreVersionLocalizations',
                 'id': l['id'], 'attributes': attrs}}, fatal=False)
        summary(f'  - {loc}: {", ".join(attrs)} {"girildi" if r is not None else "girilemedi"}')
    for _ in range(40):
        b = call('GET', f'/builds?filter[app]={aid}&filter[version]={build_no}'
                        f'&filter[preReleaseVersion.platform]={PLATFORM}&limit=5')['data']
        if b and b[0]['attributes']['processingState'] == 'VALID':
            call('PATCH', f'/appStoreVersions/{vid}/relationships/build', {'data': {'type': 'builds', 'id': b[0]['id']}})
            summary(f'- Derleme {build_no} {AD} {want} sürümüne bağlandı. İncelemeye göndermeye hazır.')
            return
        state = b[0]['attributes']['processingState'] if b else 'henüz görünmüyor'
        print('Derleme durumu:', state)
        if state in ('FAILED', 'INVALID'):
            sys.exit(f'Apple derlemeyi reddetti: {state}')
        time.sleep(30)
    sys.exit(f'Derleme {build_no} bulunamadı ya da işlenmedi.')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
