#!/usr/bin/env python3
"""Resmî metinden Netice Kolluk "madde kartları" ve sözlük terimleri üretir.

  python3 tool/mevzuat/metin_getir.py --liste tool/mevzuat/kolluk_liste.json --cikti /tmp/mt
  python3 tool/mevzuat/madde_hap.py --metin /tmp/mt

Çıktılar (elle değiştirme; yeniden üret):
  sinav/content/hap/<konu>.json         konu başına madde kartları (ön: başlık + madde, arka: madde metni)
  sinav/content/sozluk/kolluk_resmi.json "Tanımlar" maddelerindeki terimler (terim, tanım, dayanak, konu)
  sinav/lib/core/kolluk_sozluk_resmi.g.dart  aynı terimler (uygulama verisi)

Madde kartının arka yüzü resmî metnin kendisidir (değişiklik notları çıkarılır);
uzun maddeler cümle sonunda kısaltılır ve "devamı resmî metinde" notu eklenir.
Mülga, iptal edilen, geçici, yürürlük/yürütme ve dayanak maddeleri alınmaz.
"""
import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from madde_ayir import articles  # noqa: E402

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
LISTE = os.path.join(ROOT, 'tool', 'mevzuat', 'kolluk_liste.json')
KANUNLAR = os.path.join(ROOT, 'tool', 'mevzuat', 'kanunlar.json')
HAP = os.path.join(ROOT, 'sinav', 'content', 'hap')
SOZ = os.path.join(ROOT, 'sinav', 'content', 'sozluk')
SOZ_DART = os.path.join(ROOT, 'sinav', 'lib', 'core', 'kolluk_sozluk_resmi.g.dart')
KAYNAK = os.path.join(ROOT, 'sinav', 'content', 'kaynak')

# Kartı alınmayan madde başlıkları.
ATLA = re.compile(r'^(Dayanak|Yürürlük|Yürütme|Yürürlükten kaldırılan|Kaldırılan|Uygulanmayacak hükümler|Atıflar|Değiştirilen|Hükümler)', re.I)
NOT = re.compile(r'\s*\((?:Değişik|Ek|Mülga|İptal|Yeniden düzenleme|Değişiklik)[^()]*(?:\([^()]*\)[^()]*)*\)\s*', re.I)
ITEM = re.compile(r'(?:(?<=\s)|^)([a-zçğıöşü]{1,2}|\d{1,2})\)\s+(?=[A-ZÇĞİÖŞÜ0-9])')
UZUN = 620
SOZ_ATLA = {'bakan', 'bakanlık', 'kanun', 'yönetmelik', 'başkanlık', 'genel müdürlük', 'genel müdür', 'komisyon',
            'kurul', 'akademi', 'fakülte', 'enstitü', 'başkan', 'müdürlük', 'merkez', 'yönerge', 'daire başkanlığı'}
# Kolluk sözlüğü alanı (lib/core/kolluk_sozluk.dart kollukSozlukAlanlari ile aynı adlar).
ALAN = {
    'Ceza ve ceza muhakemesi': 'Ceza hukuku',
    'Teşkilat ve yetki': 'Teşkilat ve eğitim',
    'Kamu düzeni ve terörle mücadele': 'Kamu düzeni',
    'Yabancılar, sınır ve göç': 'Yabancılar',
    'Trafik': 'Trafik',
    'Personel ve disiplin': 'Personel ve disiplin',
    'Askerî mevzuat': 'Askerî',
}
ALAN_KONU = {
    'km_cmk': 'Ceza muhakemesi', 'km_gozalti': 'Ceza muhakemesi', 'km_adli_kolluk': 'Ceza muhakemesi', 'km_arama': 'Ceza muhakemesi',
    'km_pvsk': 'Kolluk yetkileri', 'km_bekci': 'Kolluk yetkileri', 'km_bekci_yonetmelik': 'Kolluk yetkileri',
    'km_ozel_guvenlik': 'Kolluk yetkileri', 'km_ozel_guvenlik_yonetmelik': 'Kolluk yetkileri',
    'km_6284': 'Aile, çocuk ve tanık', 'km_6284_yonetmelik': 'Aile, çocuk ve tanık', 'km_cocuk_koruma': 'Aile, çocuk ve tanık',
    'km_cocuk_yonetmelik': 'Aile, çocuk ve tanık', 'km_tanik_koruma': 'Aile, çocuk ve tanık', 'km_insan_ticareti': 'Yabancılar',
    'km_internet': 'Bilişim ve kişisel veri', 'km_kvkk': 'Bilişim ve kişisel veri',
    'km_jandarma_yonetmelik': 'Teşkilat ve eğitim', 'km_kolluk_gozetim_yonetmelik': 'Teşkilat ve eğitim',
    'km_pa_guvenlik_fakultesi': 'Teşkilat ve eğitim', 'km_pa_amirler': 'Teşkilat ve eğitim',
    'km_kimlik_yonetmelik': 'Kamu düzeni', 'km_tgy_yonetmelik': 'Kamu düzeni', 'km_sporda_siddet_yonetmelik': 'Kamu düzeni',
    'km_silah_yonetmelik': 'Kamu düzeni', 'km_yukk_yonetmelik': 'Yabancılar', 'km_trafik_yonetmelik': 'Trafik',
    'km_ic_hizmet_yonetmelik': 'Askerî', 'km_tsk_disiplin': 'Askerî',
}


def temiz(s):
    s = NOT.sub(' ', s)
    s = re.sub(r'\[\d+\]', '', s)
    s = re.sub(r'\s+', ' ', s).strip()
    s = re.sub(r'\s+([,.;:])', r'\1', s)
    return s


def kisalt(s):
    if len(s) <= UZUN:
        return s, False
    kes = s[:UZUN]
    i = max(kes.rfind('. '), kes.rfind('; '), kes.rfind(': '))
    if i < UZUN * 0.45:
        i = kes.rfind(', ')
    if i < UZUN * 0.3:
        i = kes.rfind(' ')
    return s[:i + 1].rstrip(' ,;:') + ' …', True


def kisa_adlar():
    d = json.load(open(KANUNLAR, encoding='utf-8'))
    out = {}
    for k in d['kanunlar']:
        for c in k.get('konular', []):
            if c.startswith('km_') and c not in out:
                out[c] = k['kisa']
    return out


def konular():
    ids = {}
    for f in sorted(os.listdir(KAYNAK)):
        if f.startswith('kmev_') and f.endswith('.json'):
            for t in json.load(open(os.path.join(KAYNAK, f), encoding='utf-8'))['topics']:
                ids[t['id']] = t
    return ids


def madde_etiketi(a):
    return ('ek m. ' if a['ek'] else 'm. ') + a['no']


def kartlar(path, kisa, mevcut):
    out = []
    seen = {h['f'].strip().lower() for h in mevcut}
    for a in articles(path):
        if a['gecici']:
            continue
        head = re.sub(r'\s+', ' ', a['head']).strip(' .:-')
        if ATLA.match(head):
            continue
        ham = a['text'].strip()
        if re.match(r'^\(?\s*(Mülga|İptal|Yürürlükten kaldırıl)', ham, re.I):
            continue
        metin = temiz(ham)
        if len(metin) < 40 or re.match(r'^(Mülga|İptal)', metin):
            continue
        etiket = '%s %s' % (kisa, madde_etiketi(a))
        on = ('%s · %s' % (head, etiket) if head else etiket).strip()
        if on.lower() in seen:
            continue
        seen.add(on.lower())
        arka, kesik = kisalt(metin)
        # Fıkra ve bentler ayrı satırda (okunurluk).
        arka = re.sub(r'\s+(\(\d+\)|(?<![A-Za-zÇĞİÖŞÜçğıöşü])[a-zçğıöşü]{1,2}\)|[A-ZÇĞİÖŞÜ]\))\s+(?=[A-ZÇĞİÖŞÜa-zçğıöşü0-9])', r'\n\1 ', arka)
        arka += ' (%s%s)' % (etiket, '; madde devamı resmî metinde' if kesik else '')
        out.append({'f': on, 'b': arka})
    return out


def kimlik(kk, hedef):
    for i, h in enumerate(kk):
        h['id'] = 'hm_%s_%d' % (hedef, i + 1)
    return kk


def terimler(path, kid, kisa, grup):
    out = []
    for a in articles(path):
        if a['gecici'] or 'anım' not in a['head']:
            continue
        text = re.sub(r'\[\d+\]', '', NOT.sub(' ', a['text']))
        pos = [(m.start(), m.end()) for m in ITEM.finditer(text)]
        for i, (_, e) in enumerate(pos):
            seg = text[e:pos[i + 1][0] if i + 1 < len(pos) else len(text)].strip()
            m = re.match(r'^([^:]{2,90}?)\s*:\s+(.+)$', seg)
            if not m:
                continue
            term, d = m.group(1).strip(), m.group(2).strip()
            if re.search(r'[.;]\s', term) or len(term.split()) > 9 or term.lower() in SOZ_ATLA:
                continue
            d = re.sub(r'\s*\(\d+\)\s+[A-ZÇĞİÖŞÜ].*$', '', d)
            d = re.sub(r'\s*(ifade eder|ifade etmektedir|anlatır)\.?\s*$', '', d)
            d = re.sub(r'\s+', ' ', d).rstrip(' ,;.').strip()
            if d.endswith(' ve') or d.endswith(' veya'):
                d = d.rsplit(' ', 1)[0]
            if len(d.split()) <= 6 or re.match(r'^\d+/\d+/\d+ tarihli', d) and len(d.split()) < 16:
                continue
            if re.search(r'(dır|dir|dur|dür|tır|tir|tur|tür)$', d):
                d += '.'
            else:
                d += ' ifade eder.'
            out.append({'konu': kid, 'alan': ALAN_KONU.get(kid) or ALAN.get(grup, 'Kamu düzeni'),
                        'terim': term[0].upper() + term[1:], 'tanim': d[0].upper() + d[1:],
                        'dayanak': '%s %s' % (kisa, madde_etiketi(a))})
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--metin', required=True)
    a = ap.parse_args()
    liste = json.load(open(LISTE, encoding='utf-8'))['liste']
    kisa = kisa_adlar()
    tops = konular()
    os.makedirs(HAP, exist_ok=True)
    os.makedirs(SOZ, exist_ok=True)
    toplam, soz = 0, []
    kartlar_konu = {}
    for k in liste:
        kid = k['id']
        path = os.path.join(a.metin, kid + '.txt')
        hedef = k.get('konu') or kid
        if kid == 'km_afet':
            hedef = 'km_sivil_savunma'
        if hedef not in tops or not os.path.exists(path):
            print('ATLANDI', kid, '(konu yazılmamış)' if hedef not in tops else '(metin yok)')
            continue
        ad = k.get('kisa') or kisa.get(kid) or kisa.get(hedef) or k.get('no') or kid
        if kid == 'km_afet':
            ad = 'AFAD K.'
        onceki = kartlar_konu.setdefault(hedef, [])
        yeni = kartlar(path, ad, tops[hedef].get('haps', []) + onceki)
        onceki += yeni
        toplam += len(yeni)
        soz += terimler(path, hedef, ad, k['grup'])
    for hedef, kk in kartlar_konu.items():
        with open(os.path.join(HAP, hedef + '.json'), 'w', encoding='utf-8') as f:
            json.dump(kimlik(kk, hedef), f, ensure_ascii=False, indent=0)
            f.write('\n')
    # Aynı alanda aynı terim bir kez (kanun önce gelir: liste sırası).
    seen, tekil = set(), []
    for t in soz:
        key = (t['alan'], t['terim'].lower())
        if key in seen:
            continue
        seen.add(key)
        tekil.append(t)
    with open(os.path.join(SOZ, 'kolluk_resmi.json'), 'w', encoding='utf-8') as f:
        json.dump(tekil, f, ensure_ascii=False, indent=0)
        f.write('\n')
    dart_yaz(tekil)
    print('madde kartı %d, sözlük terimi %d' % (toplam, len(tekil)))


def dq(x):
    return "'" + x.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$') + "'"


def dart_yaz(tekil):
    sat = ['// Üretildi: tool/mevzuat/madde_hap.py — elle değiştirme.',
           '// Kaynak: kolluk mevzuatındaki "Tanımlar" maddeleri (resmî metin).',
           "part of 'kolluk_sozluk.dart';", '', '// dart format off',
           'const kollukSozlukResmi = <KollukTerim>[']
    for t in tekil:
        sat.append('  KollukTerim(%s, %s, %s, %s, konu: %s),' % (dq(t['alan']), dq(t['terim']), dq(t['tanim']), dq(t['dayanak']), dq(t['konu'])))
    sat += ['];', '// dart format on', '']
    open(SOZ_DART, 'w', encoding='utf-8').write('\n'.join(sat))


if __name__ == '__main__':
    main()
