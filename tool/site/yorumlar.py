"""Web sitesindeki "Kullanıcılarımız ne diyor?" şeridi için gerçek mağaza yorumlarını toplar.

python3 tool/site/yorumlar.py <çıktı: reklam/magaza_yorumlar.json>

Kaynaklar (yalnız gerçek, herkese açık yorumlar; hiçbir yorum uydurulmaz ya da değiştirilmez):
  1. App Store Connect API (customerReviews): Netice, Netice Sınav, Netice Kolluk; tüm ülkeler.
     ASC_KEY_ID / ASC_ISSUER_ID / ASC_PRIVATE_KEY (diğer iş akışlarıyla aynı secret'lar).
  2. Google Play Developer API (reviews.list): yalnız son 7 günün yorumlarını verir, bu yüzden
     iş her gün çalışır ve yorumlar bu dosyada birikir. PLAY_SERVICE_ACCOUNT_JSON.
  3. Sitedeki formdan gelen ve panelde onaylanan yorumlar (reklam sayacı /yorumlar/yayinda):
     burada yalnız çevirileri hazırlanır; yorumların kendisi sunucudan gelir.

Çeviri (ANTHROPIC_API_KEY): her yorum bir kez, sitenin 15 diline çevrilir ve dosyada saklanır;
ziyaretçi "Çevir" düğmesine basınca bu çeviri gösterilir. Anahtar yoksa çeviri atlanır, site
"Çevir" düğmesinde Google Çeviri'yi açar.

Bir secret eksikse o kaynak hata vermeden atlanır.
"""
from __future__ import annotations

import datetime as dt
import json
import os
import sys
import time

import requests

SAYAC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev'
DILLER = {
    'tr': 'Turkish', 'en': 'English', 'de': 'German', 'fr': 'French', 'es': 'Spanish', 'it': 'Italian',
    'pt': 'Brazilian Portuguese', 'ru': 'Russian', 'ar': 'Modern Standard Arabic',
    'az': 'Azerbaijani (Latin script)', 'zh': 'Simplified Chinese', 'ja': 'Japanese', 'ko': 'Korean',
    'hi': 'Hindi', 'id': 'Indonesian',
}
# (uygulama, App Store kimliği ya da paket adı, Google Play paket adı)
UYGULAMALAR = [
    ('netice', '6838423827', 'com.netice.netice'),
    ('sinav', 'com.netice.sinav', 'com.netice.sinav'),
    ('kolluk', 'com.netice.kolluk', 'com.netice.kolluk'),
]
MODEL = os.environ.get('CEVIRI_MODEL') or 'claude-haiku-5-5'
EN_COK_CEVIRI = int(os.environ.get('EN_COK_CEVIRI') or 80)


def ulke2(kod3: str) -> str:
    if not kod3:
        return ''
    if len(kod3) == 2:
        return kod3.upper()
    try:
        import pycountry
        c = pycountry.countries.get(alpha_3=kod3.upper())
        return c.alpha_2 if c else ''
    except Exception:
        return ''


# ------------------------------------------------------------------ App Store

def asc_headers() -> dict | None:
    kid = os.environ.get('ASC_KEY_ID', '').strip()
    iss = os.environ.get('ASC_ISSUER_ID', '').strip()
    key = os.environ.get('ASC_PRIVATE_KEY', '').strip()
    if not (kid and iss and key):
        return None
    import jwt
    now = int(time.time())
    tok = jwt.encode({'iss': iss, 'iat': now, 'exp': now + 1100, 'aud': 'appstoreconnect-v1'}, key,
                     algorithm='ES256', headers={'kid': kid, 'typ': 'JWT'})
    return {'Authorization': f'Bearer {tok}'}


def app_store() -> tuple[list, set]:
    """(yorumlar, başarıyla okunan uygulamalar)"""
    h = asc_headers()
    if h is None:
        print('App Store: ASC secret\'ları yok, atlandı.')
        return [], set()
    out, tamam = [], set()
    base = 'https://api.appstoreconnect.apple.com/v1'
    for uyg, kimlik, _ in UYGULAMALAR:
        try:
            app_id = kimlik
            if not kimlik.isdigit():
                r = requests.get(f'{base}/apps', headers=h, params={'filter[bundleId]': kimlik}, timeout=60)
                r.raise_for_status()
                d = r.json().get('data') or []
                if not d:
                    print(f'App Store: {uyg} ({kimlik}) henüz yok.')
                    continue
                app_id = d[0]['id']
            url, params, n = f'{base}/apps/{app_id}/customerReviews', {'sort': '-createdDate', 'limit': 200}, 0
            while url and n < 2000:
                r = requests.get(url, headers=h, params=params, timeout=60)
                r.raise_for_status()
                j = r.json()
                for d in j.get('data', []):
                    a = d.get('attributes', {})
                    metin = (a.get('body') or '').strip()
                    if not metin:
                        continue
                    out.append({
                        'id': 'as_' + d['id'], 'kaynak': 'appstore', 'uygulama': uyg,
                        'yildiz': int(a.get('rating') or 0), 'baslik': (a.get('title') or '').strip(),
                        'metin': metin, 'ad': (a.get('reviewerNickname') or '').strip(),
                        'ulke': ulke2(a.get('territory') or ''), 'tarih': (a.get('createdDate') or '')[:10],
                    })
                    n += 1
                url, params = j.get('links', {}).get('next'), None
            tamam.add(uyg)
            print(f'App Store: {uyg} {n} yorum.')
        except Exception as e:  # bir uygulamanın hatası diğerlerini durdurmasın
            print(f'::warning::App Store {uyg}: {e}')
    return out, tamam


# ------------------------------------------------------------------ Google Play

def google_play() -> list:
    raw = os.environ.get('PLAY_SERVICE_ACCOUNT_JSON', '').strip()
    if not raw:
        print('Google Play: PLAY_SERVICE_ACCOUNT_JSON yok, atlandı.')
        return []
    from google.auth.transport.requests import Request
    from google.oauth2 import service_account
    cred = service_account.Credentials.from_service_account_info(
        json.loads(raw), scopes=['https://www.googleapis.com/auth/androidpublisher'])
    cred.refresh(Request())
    h = {'Authorization': f'Bearer {cred.token}'}
    out = []
    for uyg, _, paket in UYGULAMALAR:
        try:
            url = f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{paket}/reviews'
            params, n = {'maxResults': 100}, 0
            while True:
                r = requests.get(url, headers=h, params=params, timeout=60)
                if r.status_code in (403, 404):
                    print(f'Google Play: {uyg} ({paket}) okunamadı ({r.status_code}), atlandı.')
                    break
                r.raise_for_status()
                j = r.json()
                for rv in j.get('reviews', []):
                    uc = next((c['userComment'] for c in rv.get('comments', []) if 'userComment' in c), None)
                    if not uc or not (uc.get('text') or '').strip():
                        continue
                    metin = uc['text'].strip()
                    baslik = ''
                    if '\t' in metin:  # Play başlığı metnin başına sekmeyle ekler
                        baslik, metin = (s.strip() for s in metin.split('\t', 1))
                    dil = (uc.get('reviewerLanguage') or '').replace('-', '_')
                    ulke = dil.split('_')[1] if '_' in dil and len(dil.split('_')[1]) == 2 else ''
                    zaman = int((uc.get('lastModified') or {}).get('seconds') or 0)
                    out.append({
                        'id': 'gp_' + rv['reviewId'], 'kaynak': 'play', 'uygulama': uyg,
                        'yildiz': int(uc.get('starRating') or 0), 'baslik': baslik, 'metin': metin,
                        'ad': (rv.get('authorName') or '').strip(), 'ulke': ulke.upper(),
                        'dil': dil.split('_')[0].lower(),
                        'tarih': dt.datetime.fromtimestamp(zaman, dt.timezone.utc).strftime('%Y-%m-%d') if zaman else '',
                    })
                    n += 1
                tok = (j.get('tokenPagination') or {}).get('nextPageToken')
                if not tok:
                    break
                params = {'maxResults': 100, 'token': tok}
            print(f'Google Play: {uyg} {n} yorum (son 7 gün).')
        except Exception as e:
            print(f'::warning::Google Play {uyg}: {e}')
    return out


# ------------------------------------------------------------------ site formu (onaylı)

def site_yorumlari() -> list:
    try:
        r = requests.get(SAYAC + '/yorumlar/yayinda', timeout=30)
        r.raise_for_status()
        return r.json().get('yorumlar', [])
    except Exception as e:
        print(f'::warning::Site yorumları okunamadı: {e}')
        return []


# ------------------------------------------------------------------ çeviri

SISTEM = ('You translate genuine app-store user reviews for a multilingual website. Translate faithfully: '
          'keep the meaning, tone, rating sentiment and any criticism exactly; do not improve, soften, '
          'shorten or add anything. Keep product names (Netice, Netice Sınav, Netice Kolluk, Pro) as they are. '
          'Also report the ISO 639-1 code of the original language.')


def cevir(y: dict) -> dict | None:
    import anthropic
    client = anthropic.Anthropic(max_retries=6)
    hedef = [k for k in DILLER]
    sema = {
        'type': 'object',
        'properties': {
            'dil': {'type': 'string'},
            'ceviri': {'type': 'object', 'properties': {
                k: {'type': 'object', 'properties': {'baslik': {'type': 'string'}, 'metin': {'type': 'string'}},
                    'required': ['baslik', 'metin'], 'additionalProperties': False} for k in hedef},
                'required': hedef, 'additionalProperties': False},
        },
        'required': ['dil', 'ceviri'], 'additionalProperties': False,
    }
    istem = ('Translate this review into each of these languages (keys): '
             + ', '.join(f'{k}={v}' for k, v in DILLER.items())
             + '. For the original language, return the original text unchanged. Empty title stays empty.\n\n'
             + json.dumps({'baslik': y.get('baslik', ''), 'metin': y['metin']}, ensure_ascii=False))
    msg = client.beta.messages.create(
        model=MODEL, max_tokens=16000, system=SISTEM,
        output_config={'effort': 'low', 'format': {'type': 'json_schema', 'schema': sema}},
        messages=[{'role': 'user', 'content': istem}],
    )
    if msg.stop_reason in ('refusal', 'max_tokens'):
        return None
    text = next(b.text for b in msg.content if b.type == 'text')
    j = json.loads(text)
    dil = (j.get('dil') or '').lower()[:2]
    c = {k: v for k, v in j['ceviri'].items() if k != dil}
    return {'dil': dil, 'c': c}


# ------------------------------------------------------------------ ana iş

def main() -> int:
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    yol = sys.argv[1]
    try:
        eski = json.load(open(yol, encoding='utf-8'))
    except (OSError, ValueError):
        eski = {}
    yorumlar = {y['id']: y for y in eski.get('yorumlar', []) if isinstance(y, dict) and y.get('id')}
    ceviri = eski.get('ceviri', {}) if isinstance(eski.get('ceviri'), dict) else {}

    asl, tamam = app_store()
    # App Store tüm yorumları verir: başarıyla okunan uygulamada artık olmayan (silinen) yorum kalkar.
    for k in [k for k, y in yorumlar.items() if y.get('kaynak') == 'appstore' and y.get('uygulama') in tamam]:
        del yorumlar[k]
    for y in asl + google_play():
        onceki = yorumlar.get(y['id'], {})
        if onceki.get('dil') and not y.get('dil'):
            y['dil'] = onceki['dil']
        yorumlar[y['id']] = y

    site = site_yorumlari()
    cevrilecek = [y for y in list(yorumlar.values()) + site if y['id'] not in ceviri]
    if os.environ.get('ANTHROPIC_API_KEY') and cevrilecek:
        for y in cevrilecek[:EN_COK_CEVIRI]:
            try:
                c = cevir(y)
            except Exception as e:
                print(f'::warning::Çeviri {y["id"]}: {e}')
                continue
            if c:
                ceviri[y['id']] = c
        print(f'Çevrilen yorum: {min(len(cevrilecek), EN_COK_CEVIRI)} / {len(cevrilecek)}')
    elif cevrilecek:
        print(f'ANTHROPIC_API_KEY yok: {len(cevrilecek)} yorum çevrilmedi (site Google Çeviri bağlantısı gösterir).')
    for y in yorumlar.values():
        if not y.get('dil') and ceviri.get(y['id'], {}).get('dil'):
            y['dil'] = ceviri[y['id']]['dil']
    # Silinen yorumların çevirileri temizlenir (site yorumları sunucuda olduğu için onlarınki kalır).
    gecerli = set(yorumlar) | {y['id'] for y in site}
    ceviri = {k: v for k, v in ceviri.items() if k in gecerli or not site and k.startswith('yo_')}

    liste = sorted(yorumlar.values(), key=lambda y: (y.get('tarih') or '', y['id']), reverse=True)
    yeni = {'surum': 1, 'yorumlar': liste, 'ceviri': ceviri}
    if {k: v for k, v in eski.items() if k != 'guncelleme'} != yeni:
        yeni['guncelleme'] = dt.datetime.now(dt.timezone.utc).isoformat(timespec='seconds')
        os.makedirs(os.path.dirname(os.path.abspath(yol)), exist_ok=True)
        with open(yol, 'w', encoding='utf-8') as f:
            json.dump(yeni, f, ensure_ascii=False, indent=0)
        print(f'Yazıldı: {yol} ({len(liste)} mağaza yorumu, {len(ceviri)} çeviri).')
    else:
        print('Değişiklik yok.')
    return 0


if __name__ == '__main__':
    sys.exit(main())
