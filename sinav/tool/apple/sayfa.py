"""Netice Sınav App Store sayfasını (iPhone/iPad ve Mac) App Store Connect API ile doldurur.

python3 tool/apple/sayfa.py <görsel klasörü>

* Uygulama bilgisi: Türkçe ve İngilizce ad, alt başlık, gizlilik adresi,
* iOS ve macOS sürümü (pubspec sürümü), Türkçe ve İngilizce açıklama, tanıtım
  metni, anahtar kelimeler, destek/pazarlama adresi, telif,
* ekran görüntüleri (magaza_gorselleri.py çıktısı: iPhone 6.9/6.5, iPad 13, Mac),
* App Review iletişim bilgileri (Netice uygulamasından) ve inceleme notu,
* her platformda işlenmiş en yeni derlemenin sürüme bağlanması.

Metinler tool/magaza/metinler_tr.txt ve metinler_en.txt'den okunur; Apple
kuralı gereği başka platform adları (Windows vb.) çıkarılır. İncelemeye
gönderme düğmesine kullanıcı basar. Tekrar çalıştırmak güvenlidir.
Ortam: BUNDLE (com.netice.sinav), UYG=kolluk (Netice Kolluk, yalnız Türkçe), ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_PATH.
"""
import glob
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
SINAV = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(os.path.dirname(SINAV), 'tool'))
from mac_imza import BUNDLE, call, summary  # noqa: E402
from mac_magaza import upload_shot  # noqa: E402

KOLLUK = os.environ.get('UYG') == 'kolluk'
AD = 'Netice Kolluk: Polis, Jandarma' if KOLLUK else 'Netice Sınav'
SITE = 'https://www.neticeoptik.com/netice-kolluk.html' if KOLLUK else 'https://www.neticeoptik.com/sinav'
PRIVACY = 'https://www.neticeoptik.com/sinav-gizlilik'
EDITABLE = ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY')
REVIEW_NOTE = (
    'No account or login is required. All study data stays on the device. AI features (explain my mistake, '
    'solve from photo, note summary, podcast script) send only the text or photo the user chooses to our server '
    'and are not stored. Community features (comments under questions, groups, league) use a nickname only; every '
    'comment can be reported and removed. Questions are original or come from openly licensed sources (credited in '
    'each question and on the Open sources and licenses page). The app is not affiliated with ÖSYM, the Ministry of '
    'Education or any government agency. In-app purchases are not offered in this version.')
REVIEW_NOTE_KOLLUK = (
    'No account or login is required. All data stays on the device. Netice Kolluk is an independent study and '
    'reference app for law enforcement candidates and personnel in Turkey (legislation, report templates, '
    'deadline calculator, exam practice). It is NOT affiliated with the police, gendarmerie, coast guard or any '
    'government agency and uses no official emblems. Legal texts come from publicly available official sources '
    '(mevzuat.gov.tr) and every topic links to the official text. Community features (duel, live quiz) use a '
    'nickname only. In-app purchases are not offered in this version.')


def read(name):
    return open(os.path.join(SINAV, 'tool', 'magaza', name), encoding='utf-8').read()


def texts_kolluk():
    tr = open(os.path.join(SINAV, 'tool', 'kolluk', 'magaza', 'metinler_tr.txt'), encoding='utf-8').read()
    desc = re.search(r'Tam açıklama \(4000\):\n(.*?)\n\n═', tr, re.S).group(1)
    store = tr[tr.index('APP STORE (iPhone'):]
    field = lambda label: re.search(re.escape(label) + r'.*?:[ \n](.+)', store).group(1).strip()
    return {'tr': {'subtitle': field('Alt başlık'), 'keywords': field('Anahtar kelimeler'),
                   'promotionalText': field('Tanıtım metni'), 'description': apple_clean(desc)}}


def apple_clean(s):
    s = s.replace('Telefon, tablet, Windows ve Mac', 'iPhone, iPad ve Mac')
    s = s.replace('Phone, tablet, Windows and Mac', 'iPhone, iPad and Mac')
    bad = [l for l in s.splitlines() if re.search(r'Android|Google Play|Windows|Microsoft', l)]
    if bad:
        sys.exit('Apple metninde başka platform adı var: ' + bad[0])
    return s.strip()


def texts():
    tr, en = read('metinler_tr.txt'), read('metinler_en.txt')
    tr_desc = re.search(r'Tam açıklama \(4000\):\n(.*?)\n\nBu sürümde yenilikler', tr, re.S).group(1)
    en_desc = re.search(r'Full description \(4000\):\n(.*?)\n\nWhat\'s new', en, re.S).group(1)
    tr_store = tr[tr.index('APP STORE (iPhone'):]
    field = lambda label: re.search(re.escape(label) + r'.*?:\n(.+)', tr_store).group(1).strip()
    en_store = en[en.index('APP STORE and MAC'):]
    return {
        'tr': {'subtitle': field('Alt başlık'), 'keywords': field('Anahtar kelimeler'),
               'promotionalText': "265.000'i aşkın soru, 1.310 konuda anlatım, hap bilgiler ve süreli denemeler. "
                                  "KPSS'den IELTS'e 185 sınav. Hesap gerekmez, ilerlemen cihazında kalır.",
               'description': apple_clean(tr_desc)},
        'en': {'subtitle': re.search(r'Subtitle \(30\): (.+)', en_store).group(1).strip(),
               'keywords': re.search(r'Keywords \(100\):\n(.+)', en_store).group(1).strip(),
               'promotionalText': '265,000+ questions, lessons on 1,310 topics, quick facts and timed mock exams. '
                                  '185 exams from KPSS to IELTS. No account needed, your progress stays on your device.',
               'description': apple_clean(en_desc)},
    }


def lang(locale):
    return 'tr' if locale.startswith('tr') else 'en'


def ensure_locales(kind, parent_rel, parent_id, existing):
    """Türkçe ve İngilizce (ABD) yerelleştirme yoksa açar; {locale: id} döner."""
    have = {l['attributes']['locale']: l['id'] for l in existing}
    for loc in (('tr',) if KOLLUK else ('tr', 'en-US')):
        if loc in have or any(k.startswith(loc.split('-')[0]) for k in have):
            continue
        attrs = {'locale': loc}
        if kind == 'appInfoLocalizations':
            attrs['name'] = AD
        r = call('POST', f'/{kind}', {'data': {'type': kind, 'attributes': attrs,
                 'relationships': {parent_rel: {'data': {'type': parent_rel + 's', 'id': parent_id}}}}}, fatal=False)
        if r:
            have[loc] = r['data']['id']
            summary(f'  - {loc} dili eklendi ({kind})')
    return have


def app_info(aid, t):
    infos = call('GET', f'/apps/{aid}/appInfos')['data']
    info = next((i for i in infos if (i['attributes'].get('appStoreState') or i['attributes'].get('state')) in
                 EDITABLE + ('PREPARE_FOR_SUBMISSION', 'READY_FOR_REVIEW', 'WAITING_FOR_REVIEW')), infos[0])
    locs = call('GET', f'/appInfos/{info["id"]}/appInfoLocalizations')['data']
    have = ensure_locales('appInfoLocalizations', 'appInfo', info['id'], locs)
    for loc, lid in have.items():
        a = {'name': AD, 'subtitle': t[lang(loc)]['subtitle'], 'privacyPolicyUrl': PRIVACY}
        r = call('PATCH', f'/appInfoLocalizations/{lid}', {'data': {'type': 'appInfoLocalizations', 'id': lid,
                 'attributes': a}}, fatal=False)
        summary(f'- Uygulama bilgisi {loc}: {"tamam" if r is not None else "HATA"}')


def version(aid, platform, want):
    vs = call('GET', f'/apps/{aid}/appStoreVersions?filter[platform]={platform}&limit=10')['data']
    v = next((x for x in vs if x['attributes'].get('appStoreState') in EDITABLE), None)
    if v is None and not vs:
        r = call('POST', '/appStoreVersions', {'data': {'type': 'appStoreVersions',
                 'attributes': {'platform': platform, 'versionString': want},
                 'relationships': {'app': {'data': {'type': 'apps', 'id': aid}}}}}, fatal=False)
        v = r['data'] if r else None
    if v is None:
        summary(f'- {platform}: düzenlenebilir sürüm yok (incelemede/yayında ya da platform eklenmemiş).')
        return None
    if v['attributes']['versionString'] != want:
        call('PATCH', f'/appStoreVersions/{v["id"]}', {'data': {'type': 'appStoreVersions', 'id': v['id'],
             'attributes': {'versionString': want}}}, fatal=False)
    call('PATCH', f'/appStoreVersions/{v["id"]}', {'data': {'type': 'appStoreVersions', 'id': v['id'],
         'attributes': {'copyright': '2026 Emine Ebru GÜNGÖR'}}}, fatal=False)
    summary(f'- {platform} sürümü {want}')
    return v['id']


SETS = {
    'IOS': [('APP_IPHONE_67', 'app-store/{l}/iphone-6.9'), ('APP_IPHONE_65', 'app-store/{l}/iphone-6.5'),
            ('APP_IPAD_PRO_3GEN_129', 'app-store/{l}/ipad-13')],
    'MAC_OS': [('APP_DESKTOP', 'mac-app-store/{l}')],
}


def shots(loc_id, platform, l, root):
    sets = {s['attributes']['screenshotDisplayType']: s['id'] for s in
            call('GET', f'/appStoreVersionLocalizations/{loc_id}/appScreenshotSets')['data']}
    out = []
    for disp, folder in SETS[platform]:
        files = sorted(glob.glob(os.path.join(root, folder.format(l=l), '*.png')))[:10]
        if not files:
            out.append(f'{disp}: görsel yok')
            continue
        sid = sets.get(disp)
        if sid is None:
            sid = call('POST', '/appScreenshotSets', {'data': {'type': 'appScreenshotSets',
                       'attributes': {'screenshotDisplayType': disp},
                       'relationships': {'appStoreVersionLocalization': {'data': {
                           'type': 'appStoreVersionLocalizations', 'id': loc_id}}}}})['data']['id']
        if call('GET', f'/appScreenshotSets/{sid}/appScreenshots')['data']:
            out.append(f'{disp}: zaten yüklü')
            continue
        for f in files:
            upload_shot(sid, f)
        out.append(f'{disp}: {len(files)}')
    return ', '.join(out)


def fill_version(vid, platform, t, root):
    locs = call('GET', f'/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50')['data']
    have = ensure_locales('appStoreVersionLocalizations', 'appStoreVersion', vid, locs)
    for loc, lid in have.items():
        x = t[lang(loc)]
        a = {k: x[k] for k in ('description', 'keywords', 'promotionalText')}
        a.update(supportUrl=SITE, marketingUrl=SITE)
        r = call('PATCH', f'/appStoreVersionLocalizations/{lid}', {'data': {'type': 'appStoreVersionLocalizations',
                 'id': lid, 'attributes': a}}, fatal=False)
        try:
            s = shots(lid, platform, lang(loc), root)
        except SystemExit as e:
            s = f'görseller yüklenemedi: {e}'
        summary(f'  - {platform} {loc}: metin {"tamam" if r is not None else "HATA"}; görseller {s}')


def review(vid):
    """İletişim bilgilerini Netice uygulamasının inceleme bilgilerinden alır."""
    a = {'demoAccountRequired': False, 'notes': REVIEW_NOTE_KOLLUK if KOLLUK else REVIEW_NOTE}
    src = call('GET', '/apps?filter[bundleId]=com.netice.netice', fatal=False)
    if src and src.get('data'):
        for v in call('GET', f'/apps/{src["data"][0]["id"]}/appStoreVersions?limit=5')['data']:
            d = call('GET', f'/appStoreVersions/{v["id"]}/appStoreReviewDetail', fatal=False)
            if d and d.get('data') and d['data']['attributes'].get('contactEmail'):
                a.update({k: d['data']['attributes'][k] for k in
                          ('contactFirstName', 'contactLastName', 'contactPhone', 'contactEmail')})
                break
    cur = call('GET', f'/appStoreVersions/{vid}/appStoreReviewDetail', fatal=False)
    if cur and cur.get('data'):
        r = call('PATCH', f'/appStoreReviewDetails/{cur["data"]["id"]}', {'data': {'type': 'appStoreReviewDetails',
                 'id': cur['data']['id'], 'attributes': a}}, fatal=False)
    else:
        r = call('POST', '/appStoreReviewDetails', {'data': {'type': 'appStoreReviewDetails', 'attributes': a,
                 'relationships': {'appStoreVersion': {'data': {'type': 'appStoreVersions', 'id': vid}}}}}, fatal=False)
    summary(f'  - İnceleme bilgileri: {"tamam" if r is not None else "HATA"}')


def link_build(aid, vid, platform, want):
    for _ in range(60):
        b = call('GET', f'/builds?filter[app]={aid}&filter[preReleaseVersion.platform]={platform}'
                        f'&filter[preReleaseVersion.version]={want}&sort=-uploadedDate&limit=1')['data']
        st = b[0]['attributes']['processingState'] if b else 'henüz görünmüyor'
        if st == 'VALID':
            call('PATCH', f'/appStoreVersions/{vid}/relationships/build', {'data': {'type': 'builds', 'id': b[0]['id']}})
            call('PATCH', f'/builds/{b[0]["id"]}', {'data': {'type': 'builds', 'id': b[0]['id'],
                 'attributes': {'usesNonExemptEncryption': False}}}, fatal=False)
            summary(f'  - Derleme {b[0]["attributes"]["version"]} bağlandı.')
            return
        print(platform, 'derleme durumu:', st)
        if st in ('FAILED', 'INVALID'):
            summary(f'  - Apple derlemeyi reddetti: {st}')
            return
        time.sleep(30)
    summary('  - Derleme 30 dakikada işlenmedi; App Store Connect\'te elle seçilebilir.')


def main(root):
    want = re.search(r'^version:\s*([\d.]+)', open(os.path.join(SINAV, 'pubspec.yaml')).read(), re.M).group(1)
    if KOLLUK:
        want = open(os.path.join(SINAV, 'tool', 'kolluk', 'surum.txt')).read().strip()
    apps = call('GET', f'/apps?filter[bundleId]={BUNDLE}')['data']
    if not apps:
        sys.exit(f'App Store kaydı yok: {BUNDLE}')
    aid = apps[0]['id']
    t = texts_kolluk() if KOLLUK else texts()
    summary(f'## App Store sayfası ({BUNDLE})')
    app_info(aid, t)
    for platform in ('IOS', 'MAC_OS'):
        vid = version(aid, platform, want)
        if vid:
            fill_version(vid, platform, t, root)
            review(vid)
            link_build(aid, vid, platform, want)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(SINAV, 'build', 'magaza'))
