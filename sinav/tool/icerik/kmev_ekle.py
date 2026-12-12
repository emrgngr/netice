"""Kolluk mevzuatı konusunu ilgili ders dosyasına ekler (ya da günceller).

  python3 tool/icerik/kmev_ekle.py konu1.json [konu2.json ...]

Konu dosyası: {"ders": "kmev_...", "id", "title", "minutes", "kaynak", "summary",
"mustKnow", "haps", "questions"}. Ders dosyası yoksa aşağıdaki adla oluşturulur.
"""
import json
import os
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
DERSLER = {
    'kmev_teskilat': ('Kolluk Mevzuatı: Teşkilat ve Yetki', '0xFF1E3A8A'),
    'kmev_yonetmelik': ('Kolluk Mevzuatı: Yönetmelikler', '0xFF0F766E'),
    'kmev_ceza': ('Kolluk Mevzuatı: Ceza ve Ceza Muhakemesi', '0xFF9F1239'),
    'kmev_kamu': ('Kolluk Mevzuatı: Kamu Düzeni ve Terörle Mücadele', '0xFF7C2D12'),
    'kmev_yabanci': ('Kolluk Mevzuatı: Yabancılar, Sınır ve Göç', '0xFF3730A3'),
    'kmev_trafik': ('Kolluk Mevzuatı: Trafik', '0xFF854D0E'),
    'kmev_personel': ('Kolluk Mevzuatı: Personel, Disiplin ve Etik', '0xFF374151'),
    'kmev_askeri': ('Askerî Mevzuat', '0xFF3F6212'),
}


def ekle(yol):
    t = json.load(open(yol, encoding='utf-8'))
    ders = t.pop('ders')
    ad, renk = DERSLER[ders]
    dosya = os.path.join(ROOT, 'content', 'kaynak', ders + '.json')
    d = json.load(open(dosya, encoding='utf-8')) if os.path.exists(dosya) else {
        'id': ders, 'name': ad, 'color': renk, 'topics': []}
    konular = [x for x in d['topics'] if x['id'] != t['id']]
    eski = [x['id'] for x in d['topics']]
    if t['id'] in eski:
        konular.insert(eski.index(t['id']), t)
    else:
        konular.append(t)
    d['topics'] = konular
    with open(dosya, 'w', encoding='utf-8') as f:
        json.dump(d, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f"{ders}: {t['id']} ({len(t['questions'])} soru)")


if __name__ == '__main__':
    for y in sys.argv[1:]:
        ekle(y)
