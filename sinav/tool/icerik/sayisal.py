"""Sayısal soru üretici: doğru cevabı program hesaplar, çeldiriciler yakın değerlerden seçilir.

python3 tool/icerik/sayisal.py  → content/uretilen/matematik.json (konu kimliği → soru listesi)
uret.py bu dosyayı ilgili konunun sorularının sonuna ekler. Tohum sabittir: her çalıştırmada
aynı sorular, aynı kimliklerle (q_g_<konu>_<n>) üretilir; ilerleme kayıtları bozulmaz.
Yeni şablon eklerken mevcut şablonların sırasını değiştirme, yenileri listenin SONUNA ekle.
"""
import json
import math
import os
import random
from fractions import Fraction as Fr

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
OUT = os.path.join(ROOT, 'content', 'uretilen', 'matematik.json')
PER_TOPIC = 1000


ONES = ['', 'bir', 'iki', 'üç', 'dört', 'beş', 'altı', 'yedi', 'sekiz', 'dokuz']
TENS = ['', 'on', 'yirmi', 'otuz', 'kırk', 'elli', 'altmış', 'yetmiş', 'seksen', 'doksan']
SUP = str.maketrans('0123456789', '⁰¹²³⁴⁵⁶⁷⁸⁹')


def sup(n):
    return str(n).translate(SUP)


def last_word(n):
    n = abs(n)
    if n == 0:
        return 'sıfır'
    if n % 10:
        return ONES[n % 10]
    if n % 100:
        return TENS[n % 100 // 10]
    if n % 1000:
        return 'yüz'
    if n % 1000000:
        return 'bin'
    return 'milyon'


def _vowel(w):
    for ch in reversed(w):
        if ch in 'aıoueiöü':
            return ch


def ek(n, kind):
    """Sayıya Türkçe ek: kind 'e' (yönelme), 'dir', 'i' (iyelik 3. tekil), 'de' (bulunma)."""
    w = last_word(n)
    v = _vowel(w)
    back = v in 'aıou'
    endv = w[-1] in 'aıoueiöü'
    hard = w[-1] in 'fstkçşhp'
    four = {'a': 'ı', 'ı': 'ı', 'o': 'u', 'u': 'u', 'e': 'i', 'i': 'i', 'ö': 'ü', 'ü': 'ü'}[v]
    if kind == 'e':
        return "%s'%s" % (n, ('y' if endv else '') + ('a' if back else 'e'))
    if kind == 'dir':
        return "%s'%s" % (n, ('t' if hard else 'd') + four + 'r')
    if kind == 'i':
        return "%s'%s" % (n, ('s' if endv else '') + four)
    if kind == 'de':
        return "%s'%s" % (n, ('t' if hard else 'd') + ('a' if back else 'e'))
    raise ValueError(kind)


def fmt(x):
    if isinstance(x, Fr):
        if x.denominator == 1:
            return str(x.numerator)
        return '%d/%d' % (x.numerator, x.denominator)
    if isinstance(x, float):
        s = ('%.2f' % x).rstrip('0').rstrip('.')
        return s.replace('.', ',')
    return str(x)


def options(rnd, ans, cands, positive=True):
    """Cevap + 4 farklı çeldirici, küçükten büyüğe."""
    seen = {ans}
    out = [ans]
    pool = [c for c in cands if c not in seen]
    rnd.shuffle(pool)
    for c in pool:
        if len(out) == 5:
            break
        if c in seen or (positive and c <= 0):
            continue
        seen.add(c)
        out.append(c)
    step = 1
    while len(out) < 5:
        for c in (ans + step, ans - step):
            if len(out) < 5 and c not in seen and (not positive or c > 0):
                seen.add(c)
                out.append(c)
        step += 1
    out.sort()
    return [fmt(x) for x in out], out.index(ans)


def near(ans, *extra):
    return [ans + d for d in (-3, -2, -1, 1, 2, 3, 4, 5, -4)] + list(extra)


# --- Şablonlar: her biri (rnd) → (soru, cevap, çeldirici adayları, açıklama) ---------------

def t_sum_n(r):
    n = r.randint(12, 120)
    a = n * (n + 1) // 2
    return ("1'den %s kadar (%d dahil) olan doğal sayıların toplamı kaçtır?" % (ek(n, 'e'), n),
            a, [a - n, a + n, n * n // 2, a + 1, a - 1, n * (n - 1) // 2],
            "1 + 2 + ... + n = n(n + 1)/2 = %d · %d / 2 = %d." % (n, n + 1, a))


def t_consec_even(r):
    k = r.choice([3, 4, 5])
    x = r.randrange(4, 80, 2)
    terms = [x + 2 * i for i in range(k)]
    s = sum(terms)
    return ("Ardışık %d çift sayının toplamı %s. Bu sayıların en büyüğü kaçtır?" % (k, ek(s, 'dir')),
            terms[-1], [terms[0], terms[-2] if k > 1 else x, terms[-1] + 2, terms[-1] + 4, s // k],
            "Sayılar x, x+2, ... olsun: %d · x + %d = %d → x = %d. En büyüğü %d." % (k, k * (k - 1), s, x, terms[-1]))


def t_linear(r):
    while True:
        a, c = r.randint(2, 9), r.randint(1, 8)
        if a != c:
            break
    x = r.randint(-9, 15)
    b = r.randint(-20, 20)
    d = (a - c) * x + b
    q = '%dx %s %d = %dx %s %d olduğuna göre x kaçtır?' % (a, '+' if b >= 0 else '−', abs(b), c, '+' if d >= 0 else '−', abs(d))
    return (q, x, [x + 1, x - 1, -x if x else 3, x + 2, x * 2 if x else 4, x - 3],
            '%dx − %dx = %d − (%d) → %dx = %d → x = %d.' % (a, c, d, b, a - c, d - b, x))


def t_digit9(r):
    while True:
        digits = [r.randint(1, 9), None, r.randint(0, 9), r.randint(0, 9)]
        pos = 1
        s = sum(d for d in digits if d is not None)
        a = (9 - s % 9) % 9
        if a not in (0, 9):
            break
    num = '%d%s%d%d' % (digits[0], 'a', digits[2], digits[3])
    return ('Dört basamaklı %s sayısı 9 ile tam bölünebildiğine göre a rakamı kaçtır?' % num, a,
            [x for x in range(1, 9) if x != a],
            'Rakamlar toplamı %d + a, 9\'un katı olmalı → a = %d.' % (s, a))


def t_remainder(r):
    k = r.choice([3, 4, 5, 6, 7, 8, 9])
    n = r.randint(1000, 99999)
    a = n % k
    return ('%d sayısının %d ile bölümünden kalan kaçtır?' % (n, k), a,
            list(range(0, k + 2)),
            '%d = %d · %d + %d.' % (n, k, n // k, a))


def divisors(n):
    c = 0
    for i in range(1, int(n ** 0.5) + 1):
        if n % i == 0:
            c += 1 if i * i == n else 2
    return c


def t_divcount(r):
    while True:
        e = [r.randint(0, 4), r.randint(0, 3), r.randint(0, 2), r.randint(0, 1)]
        n = 2 ** e[0] * 3 ** e[1] * 5 ** e[2] * 7 ** e[3]
        if 20 <= n <= 5000:
            break
    a = divisors(n)
    parts = ' · '.join('%d^%d' % (p, x) for p, x in zip([2, 3, 5, 7], e) if x).replace('^1', '')
    return ('%d sayısının kaç tane pozitif tam sayı böleni vardır?' % n, a,
            near(a, a * 2, a // 2 + 1),
            '%d = %s; bölen sayısı üslerin birer fazlalarının çarpımı: %d.' % (n, parts, a))


def t_multiples(r):
    k = r.choice([3, 4, 6, 7, 8, 9, 11, 12, 13])
    n = r.randint(60, 500)
    a = n // k
    return ("1 ile %d arasında (%d dahil) %d ile tam bölünebilen kaç doğal sayı vardır?" % (n, n, k), a,
            near(a), '%d ÷ %d = %d, kalan %d → %d sayı.' % (n, k, a, n % k, a))


def t_division(r):
    b = r.randint(3, 15)
    q = r.randint(5, 40)
    k = r.randint(1, b - 1)
    a = b * q + k
    return ('A sayısı %d ile bölündüğünde bölüm %d, kalan %d oluyor. A kaçtır?' % (b, q, k), a,
            [b * q, b * q - k, b * (q + 1), a + 1, a - 1, b + q + k],
            'A = %d · %d + %d = %d.' % (b, q, k, a))


def t_ebob(r):
    g = r.randint(2, 18)
    while True:
        x, y = r.randint(2, 12), r.randint(2, 12)
        if math.gcd(x, y) == 1 and x != y:
            break
    a, b = g * x, g * y
    return ('%d ve %d sayılarının en büyük ortak böleni (EBOB) kaçtır?' % (a, b), g,
            [g * 2, max(1, g // 2), g + 1, g - 1, math.gcd(a, b) * min(x, y), 1],
            'EBOB(%d, %d) = %d.' % (a, b, g))


def t_ekok(r):
    while True:
        a, b = r.randint(4, 40), r.randint(4, 40)
        if a != b and math.gcd(a, b) not in (a, b):
            break
    l = a * b // math.gcd(a, b)
    return ('%d ve %d sayılarının en küçük ortak katı (EKOK) kaçtır?' % (a, b), l,
            [a * b, l // 2, l * 2, l + a, l - b, math.gcd(a, b)],
            'EKOK(%d, %d) = %d · %d / EBOB = %d.' % (a, b, a, b, l))


def t_bells(r):
    while True:
        a, b = r.choice([4, 5, 6, 8, 9, 10, 12, 15, 18, 20]), r.choice([6, 8, 9, 10, 12, 14, 15, 16, 20, 25])
        l = a * b // math.gcd(a, b)
        if a != b and 12 <= l <= 180:
            break
    h = r.randint(7, 20)
    t = h * 60 + l
    ans = '%02d.%02d' % (t // 60, t % 60)
    cands = [h * 60 + l + d for d in (-a, a, b, -b, l, a * b) if d]
    opts = sorted({h * 60 + l} | set(c for c in cands if c > h * 60))
    opts = sorted(set([h * 60 + l] + [c for c in cands if c > h * 60]))
    while len(opts) < 5:
        opts.append(opts[-1] + 5)
    rnd_opts = [t] + [c for c in opts if c != t][:4]
    rnd_opts.sort()
    o = ['%02d.%02d' % (c // 60 % 24, c % 60) for c in rnd_opts]
    return ('İki zilden biri %d, diğeri %d dakikada bir çalıyor. İkisi birlikte saat %s çaldıysa bir sonraki birlikte çalışları saat kaçtadır?' % (a, b, ek(h, 'de').replace(str(h), '%02d.00' % h, 1)),
            ('__opts__', o, rnd_opts.index(t)), None,
            'EKOK(%d, %d) = %d dakika → %s.' % (a, b, l, ans))


def t_squares(r):
    g = r.choice([2, 3, 4, 5, 6, 8, 10, 12, 15])
    while True:
        x, y = r.randint(2, 9), r.randint(2, 9)
        if math.gcd(x, y) == 1 and x != y:
            break
    w, h = g * x, g * y
    a = x * y
    return ('Boyutları %d cm ve %d cm olan dikdörtgen bir karton, hiç artmayacak biçimde en büyük eş karelere bölünecektir. Kaç kare elde edilir?' % (w, h), a,
            [x + y, a * 2, g, a + 1, a - 1, w * h // (g * g * 2)],
            'Kare kenarı EBOB(%d, %d) = %d: (%d/%d) · (%d/%d) = %d · %d = %d.' % (w, h, g, w, g, h, g, x, y, a))


def t_pow(r):
    b = r.choice([2, 3, 5, 10])
    lim = {2: 12, 3: 7, 5: 5, 10: 6}[b]
    m = r.randint(1, lim - 1)
    n = r.randint(1, lim - m)
    a = b ** (m + n)
    return ('%d%s · %d%s işleminin sonucu kaçtır?' % (b, sup(m), b, sup(n)), a,
            [b ** (m * n), b ** (m + n - 1), b ** (m + n + 1), (2 * b) ** max(m, n), a // 2 if a > 2 else a + 3],
            'Tabanlar aynı: üsler toplanır → %d%s = %d.' % (b, sup(m + n), a))


def t_expx(r):
    b = r.choice([2, 3, 4, 5, 6, 7])
    x = r.randint(2, {2: 10, 3: 7, 4: 5, 5: 5, 6: 4, 7: 4}[b])
    return ('%dˣ = %d olduğuna göre x kaçtır?' % (b, b ** x), x,
            [x + 1, x - 1, x + 2, b ** x // b, x * 2],
            '%d = %d%s → x = %d.' % (b ** x, b, sup(x), x))


def t_sqrt(r):
    m = r.choice([2, 3, 5, 6, 7])
    k, j = r.randint(1, 6), r.randint(1, 6)
    if k == j:
        return None
    s = k + j
    A, B = k * k * m, j * j * m
    ans = '%d√%d' % (s, m)
    pool = ['%d√%d' % (s + d, m) for d in (-2, -1, 1, 2) if s + d > 0] + ['√%d' % (A + B), '%d√%d' % (s, 2 * m), '%d√%d' % (k * j, m)]
    o = [ans] + [p for p in dict.fromkeys(pool) if p != ans][:4]
    o.sort(key=lambda t: (len(t), t))
    return ('√%d + √%d işleminin sonucu kaçtır?' % (A, B), ('__opts__', o, o.index(ans)), None,
            '√%d = %s√%d, √%d = %s√%d → toplam %s.' % (A, k if k > 1 else '', m, B, j if j > 1 else '', m, ans))


def t_frac_add(r):
    while True:
        a, b, c, d = r.randint(1, 5), r.randint(2, 9), r.randint(1, 5), r.randint(2, 9)
        if a < b and c < d and b != d:
            break
    x = Fr(a, b) + Fr(c, d)
    cands = [Fr(a + c, b + d), Fr(a * c, b * d), Fr(a + c, b * d), x + Fr(1, b * d), x - Fr(1, b * d), Fr(a, b) * Fr(c, d) + 1]
    return ('%d/%d + %d/%d işleminin sonucu kaçtır?' % (a, b, c, d), x, cands,
            'Paydalar eşitlenir: %d/%d + %d/%d = %s.' % (a * d, b * d, c * b, b * d, fmt(x)))


def t_part(r):
    q = r.choice([3, 4, 5, 6, 7, 8])
    p = r.randint(1, q - 1)
    if math.gcd(p, q) != 1:
        p = 1
    x = q * r.randint(3, 30)
    v = x * p // q
    return ('Bir sayının %d/%s %d ise bu sayı kaçtır?' % (p, ek(q, 'de').split("'")[0] + "'" + ek(p, 'i').split("'")[1], v), x,
            [v * q, v + q, x - q, x + q, v * p, x // 2],
            'x · %d/%d = %d → x = %d · %d/%d = %d.' % (p, q, v, v, q, p, x))


def t_percent(r):
    p = r.choice([5, 10, 12, 15, 20, 25, 30, 35, 40, 45, 60, 75])
    n = r.choice([40, 60, 80, 120, 140, 160, 200, 240, 300, 360, 400, 480, 500, 600, 800, 1200])
    if n * p % 100:
        n = 200
    a = n * p // 100
    return ('%d sayısının %%%s kaçtır?' % (n, ek(p, 'i')), a,
            [a * 2, a // 2 if a > 1 else a + 5, a + 10, a - 5, n - a, a + p],
            '%d · %d / 100 = %d.' % (n, p, a))


def t_increase(r):
    p = r.choice([10, 20, 25, 30, 40, 50])
    x = r.choice(range(40, 1000, 20))
    y = x * (100 + p) // 100
    if x * (100 + p) % 100:
        x, y = 200, 200 * (100 + p) // 100
    return ('Bir malın fiyatı %%%d artırılınca %d TL olmuştur. Malın ilk fiyatı kaç TL\'dir?' % (p, y), x,
            [y - y * p // 100, x + 10, x - 10, y - p, x + p],
            'x · %s = %d → x = %d.' % (fmt((100 + p) / 100.0), y, x))


def t_workers(r):
    while True:
        a, d = r.randint(2, 12), r.randint(4, 30)
        b = r.randint(2, 18)
        if a != b and a * d % b == 0:
            break
    ans = a * d // b
    return ('%d işçi bir işi %d günde bitiriyor. Aynı hızda çalışan %d işçi bu işi kaç günde bitirir?' % (a, d, b), ans,
            [d * b // a if d * b % a == 0 else ans + 2, ans + 1, ans - 1, d, ans * 2],
            'Ters orantı: %d · %d = %d · x → x = %d.' % (a, d, b, ans))


def t_ratio(r):
    p, q = r.randint(1, 9), r.randint(2, 11)
    if math.gcd(p, q) != 1 or p == q:
        p, q = 3, 5
    k = r.randint(2, 15)
    a, b = p * k, q * k
    return ('a/b = %d/%d ve a + b = %d olduğuna göre a kaçtır?' % (p, q, a + b), a,
            [b, k, a + k, a - k, (a + b) // 2],
            'a = %dk, b = %dk → %dk = %d, k = %d → a = %d.' % (p, q, p + q, a + b, k, a))


def t_profit(r):
    p = r.choice([10, 20, 25, 30, 40, 50, 60])
    c = r.choice(range(40, 600, 20))
    s = c * (100 + p) // 100
    if c * (100 + p) % 100:
        c, s = 100, 100 + p
    return ('Maliyeti %d TL olan bir ürün %%%d kârla satılıyor. Satış fiyatı kaç TL\'dir?' % (c, p), s,
            [c + p, s + 10, s - 10, c * p // 100, s + c * p // 200],
            '%d · (1 + %d/100) = %d TL.' % (c, p, s))


def t_meet(r):
    v1, v2 = r.choice(range(40, 120, 5)), r.choice(range(40, 120, 5))
    t = r.choice([1, 2, 3, 4, 5])
    d = (v1 + v2) * t
    return ('Aralarında %d km bulunan iki kentten saatte %d km ve %d km hızla iki araç aynı anda birbirine doğru hareket ediyor. Kaç saat sonra karşılaşırlar?' % (d, v1, v2), t,
            [t + 1, t + 2, t + 3, t + 4, t + 5], '%d / (%d + %d) = %d saat.' % (d, v1, v2, t))


def t_together(r):
    pairs = [(3, 6), (4, 12), (6, 12), (10, 15), (12, 24), (6, 3), (20, 30), (12, 4), (8, 24), (15, 30), (18, 36), (12, 6), (30, 60), (10, 40), (14, 21), (9, 18), (24, 12), (36, 18), (20, 5), (21, 42)]
    a, b = r.choice(pairs)
    t = Fr(a * b, a + b)
    names = r.choice([('Ali', 'Ayşe'), ('Can', 'Ece'), ('Murat', 'Zeynep'), ('Elif', 'Mert'), ('Deniz', 'Burak')])
    return ('Bir işi %s %d günde, %s %d günde bitiriyor. İkisi birlikte bu işi kaç günde bitirir?' % (names[0], a, names[1], b), t,
            [Fr(a + b, 2), t + 1, t + 2, t - 1, Fr(min(a, b), 2), t * 2],
            '1/%d + 1/%d = 1/x → x = %d · %d / (%d + %d) = %s.' % (a, b, a, b, a, b, fmt(t)))


def t_age(r):
    m = r.choice([2, 3, 4])
    x = r.randint(4, 15)
    n = r.randint(3, 15)
    # anne = m·x; n yıl sonra anne = k·(x+n) olacak şekilde k tam sayı olmalı
    if (m * x + n) % (x + n):
        return None
    k = (m * x + n) // (x + n)
    if k < 2 or k == m:
        return None
    return ('Annenin yaşı kızının yaşının %d katıdır. %d yıl sonra annenin yaşı kızının yaşının %d katı olacaktır. Kızın bugünkü yaşı kaçtır?' % (m, n, k), x,
            [x + 1, x + 2, x - 1, x + n, m * x // 2],
            '%dx + %d = %d(x + %d) → x = %d.' % (m, n, k, n, x))


def t_tunnel(r):
    L = r.choice(range(100, 400, 20))
    T = r.choice(range(200, 1200, 50))
    v = r.choice([10, 20, 25, 40, 50])
    if (L + T) % v:
        return None
    a = (L + T) // v
    return ('%d m uzunluğundaki bir tren saniyede %d m hızla %d m uzunluğundaki bir tüneli kaç saniyede tamamen geçer?' % (L, v, T), a,
            [T // v if T % v == 0 else a - 3, a + 5, a - 5, L // v if L % v == 0 else a + 2, a + 10],
            'Alınan yol %d + %d = %d m; %d / %d = %d saniye.' % (T, L, L + T, L + T, v, a))


def t_subsets(r):
    n = r.randint(2, 9)
    a = 2 ** n
    return ('%d elemanlı bir kümenin kaç alt kümesi vardır?' % n, a,
            [n * 2, a - 1, a // 2, n * n, a * 2],
            'Alt küme sayısı 2%s = %d.' % (sup(n), a))


def t_union(r):
    k = r.randint(1, 15)
    a, b = k + r.randint(1, 20), k + r.randint(1, 20)
    u = a + b - k
    return ('s(A) = %d, s(B) = %d ve s(A ∩ B) = %d ise s(A ∪ B) kaçtır?' % (a, b, k), u,
            [a + b, u - k, u + 1, a + b + k, u - 1],
            '%d + %d − %d = %d.' % (a, b, k, u))


def t_perm(r):
    n = r.randint(3, 7)
    a = math.factorial(n)
    return ('%d kişi bir sıraya kaç farklı şekilde dizilebilir?' % n, a,
            [n * n, a // n, a * (n + 1), math.factorial(n - 1) * 2 + 1, n * (n - 1)],
            '%d! = %d.' % (n, a))


def t_comb(r):
    n = r.randint(5, 12)
    k = r.choice([2, 3])
    a = math.comb(n, k)
    return ('%d kişilik bir gruptan %d kişilik kaç farklı ekip seçilebilir?' % (n, k), a,
            [math.perm(n, k), a + n, a - n if a > n else a + 3, n * k, math.comb(n, k + 1) if k + 1 <= n else a + 7],
            'C(%d, %d) = %d.' % (n, k, a))


def t_prob(r):
    red, blue = r.randint(1, 9), r.randint(1, 9)
    col = r.choice(['kırmızı', 'mavi'])
    p = Fr(red if col == 'kırmızı' else blue, red + blue)
    return ('İçinde %d kırmızı ve %d mavi top bulunan bir torbadan rastgele bir top çekiliyor. Topun %s olma olasılığı kaçtır?' % (red, blue, col), p,
            [1 - p, Fr(red, blue) if blue else p + Fr(1, 9), Fr(1, red + blue), Fr(1, 2), Fr(min(red, blue), max(red, blue) + 1)],
            'İstenen / tüm = %s.' % fmt(p))


TOPICS = {
    'temel_kavramlar': [t_sum_n, t_consec_even, t_linear],
    'bolunebilme': [t_digit9, t_remainder, t_divcount, t_multiples, t_division],
    'ebob_ekok': [t_ebob, t_ekok, t_bells, t_squares],
    'uslu_koklu': [t_pow, t_expx, t_sqrt],
    'rasyonel': [t_frac_add, t_part],
    'oran_yuzde': [t_percent, t_increase, t_workers, t_ratio, t_profit],
    'problemler': [t_meet, t_together, t_age, t_tunnel],
    'kumeler_olasilik': [t_subsets, t_union, t_perm, t_comb, t_prob],
}


def _gen(tid, temps, hand, target, first=None):
    """Önce eski algoritma (ilk 200 soru aynı kimlik ve metinle kalsın), sonra hedefe kadar devam."""
    rnd = random.Random('netice-' + tid)
    qs, texts = [], set()

    def run(limit, tries_cap, rr_until, tries, temps=temps):
        while len(qs) < limit and tries < tries_cap:
            tries += 1
            t = temps[len(qs) % len(temps)] if tries < rr_until else rnd.choice(temps)
            res = t(rnd)
            if not res:
                continue
            q, ans, cands, e = res
            if ans is None or q in texts or q.strip().lower() in hand:
                continue
            if isinstance(ans, tuple) and ans[0] == '__opts__':
                o, a = ans[1], ans[2]
            else:
                o, a = options(rnd, ans, cands, positive=not (isinstance(ans, int) and ans <= 0) and t is not t_linear)
            if len(set(o)) != 5:
                continue
            texts.add(q)
            qs.append({'id': 'q_g_%s_%d' % (tid, len(qs) + 1), 'q': q, 'o': o, 'a': a, 'e': e, 'sabit': True})
        return tries

    tries = run(min(200, target), 200 * 200, 200 * 3, 0, first or temps)
    if target > 200:
        run(target, target * 200, 0, tries)
    return qs


def _fill(tid, temps, hand, existing, target):
    """Var olan soruları (kimlik ve sıra) koruyup yeni şablonlarla hedefe kadar ekler."""
    rnd = random.Random('netice3-' + tid)
    qs = list(existing)
    texts = {q['q'].strip().lower() for q in qs}
    tries = 0
    while len(qs) < target and tries < target * 300:
        tries += 1
        t = rnd.choice(temps)
        res = t(rnd)
        if not res:
            continue
        q, ans, cands, e = res
        if ans is None or q.strip().lower() in texts or q.strip().lower() in hand:
            continue
        if isinstance(ans, tuple) and ans[0] == '__opts__':
            o, a = ans[1], ans[2]
        else:
            o, a = options(rnd, ans, cands, positive=not (isinstance(ans, (int, Fr)) and ans <= 0))
        if len(set(o)) != 5:
            continue
        texts.add(q.strip().lower())
        qs.append({'id': 'q_g_%s_%d' % (tid, len(qs) + 1), 'q': q, 'o': o, 'a': a, 'e': e, 'sabit': True})
    return qs


def main():
    import sayisal2 as s2
    import sayisal3 as s3
    plan = {
        'matematik': dict(TOPICS, **s2.T_MAT),
        'fizik': s2.T_FIZ,
        'kimya': s2.T_KIM,
        'quant': s2.T_QUANT,
        'sat_math': s2.T_SAT,
    }
    plan['matematik']['uslu_koklu'] = TOPICS['uslu_koklu'] + s2.T_USLU
    # Üçüncü takım: var olan konularda eksiği doldurur, yeni konu ve dersleri üretir.
    extra = {'fizik': s3.T_FIZ3, 'kimya': s3.T_KIM3, 'ileri_matematik': s3.T_IMAT, 'fen': s3.T_FEN,
             'matematik': {'sayisal_mantik': s3.T_SAYISAL_MANTIK},
             'cografya': {'turkiye_konum': s3.T_COG_KONUM, 'nufus_yerlesme': s3.T_COG_NUFUS},
             'biyoloji': {'biy_bolunme_kalitim': s3.T_KALITIM + s3.T_DNA[2:3], 'biy_genden_proteine': s3.T_DNA,
                          'biy_ekoloji': s3.T_EKOLOJI}}
    extra['matematik']['carpanlara_ayirma'] = s3.T_CARPANLAR
    extra['fen'] = dict(extra['fen'], fen_dna_genetik=s3.T_DNA + s3.T_KALITIM[:2])
    extra['cografya'].update(iklim_bitki=s3.T_IKLIM, yer_sekilleri=s3.T_YER)
    for ders in extra:
        plan.setdefault(ders, {})
    import glob
    every = set()  # uret.py tüm derslerde metin tekrarını reddeder
    for f in glob.glob(os.path.join(ROOT, 'content', 'kaynak', '*.json')):
        every |= {q['q'].strip().lower() for t in json.load(open(f, encoding='utf-8'))['topics'] for q in t.get('questions', [])}
    seen = set()
    for ders, topics in plan.items():
        src = json.load(open(os.path.join(ROOT, 'content', 'kaynak', ders + '.json'), encoding='utf-8'))
        known = {t['id'] for t in src['topics']}
        out = {}
        topics = dict(topics)
        for tid in extra.get(ders, {}):
            topics.setdefault(tid, [])
        for tid, temps in topics.items():
            if tid not in known:
                raise SystemExit('bilinmeyen konu %s/%s' % (ders, tid))
            out[tid] = _gen(tid, temps, every | seen, PER_TOPIC, TOPICS.get(tid) if ders == 'matematik' else None) if temps else []
            more = extra.get(ders, {}).get(tid)
            if more and len(out[tid]) < PER_TOPIC:
                out[tid] = _fill(tid, more, every | seen, out[tid], PER_TOPIC)
            seen |= {q['q'].strip().lower() for q in out[tid]}
            print('%-10s %-26s %d' % (ders, tid, len(out[tid])))
        path = os.path.join(ROOT, 'content', 'uretilen', ders + '.json')
        os.makedirs(os.path.dirname(path), exist_ok=True)
        json.dump(out, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)


if __name__ == '__main__':
    main()
