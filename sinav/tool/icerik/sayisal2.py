"""sayisal.py için ek şablonlar: matematik (denklem, fonksiyon, geometri), fizik, kimya ve
İngilizce sayısal dersler (quant: GRE/GMAT, sat_math: SAT/ACT).

Her şablon (rnd) → (soru, cevap, çeldirici adayları, açıklama) döndürür; cevap sayıysa
seçenekler sayisal.options ile kurulur, metin seçenekler için ('__opts__', şıklar, doğru sıra).
Doğru cevabı program hesaplar; açıklama doğru şıktaki değeri anar (uret.warn_numeric denetler).
Yeni şablonu bir listenin SONUNA ekle: aynı tohumla eski sorular aynı kalır.
"""
import math
from fractions import Fraction as Fr

PI = 'π'
DAYS = ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar']
TRIPLES = [(3, 4, 5), (5, 12, 13), (8, 15, 17), (7, 24, 25), (20, 21, 29), (9, 40, 41)]


def fr(x):
    if isinstance(x, Fr):
        return str(x.numerator) if x.denominator == 1 else '%d/%d' % (x.numerator, x.denominator)
    return str(x)


def sopts(r, ans, wrongs, sort=True):
    """Metin şıklar: cevap + ilk 4 farklı çeldirici."""
    o = [ans]
    for w in wrongs:
        if w not in o and len(o) < 5:
            o.append(w)
    if len(o) < 5:
        return None
    if sort:
        o.sort(key=lambda t: (len(t), t))
    else:
        r.shuffle(o)
    return ('__opts__', o, o.index(ans))


def sgn(b):
    return ('+ %d' % b) if b >= 0 else ('− %d' % -b)


# ----------------------------------------------------------------------------- matematik

def t_system(r):
    x, y = r.randint(2, 30), r.randint(1, 25)
    s, d = x + y, x - y
    return ('x + y = %d ve x − y = %d olduğuna göre x · y kaçtır?' % (s, d), x * y,
            [x * y + x, x * y - y, s * d, (x + 1) * y, x * (y + 1), s + d],
            'Taraf tarafa toplanır: 2x = %d → x = %d, y = %d. x · y = %d.' % (s + d, x, y, x * y))


def t_abs_count(r):
    a, b = r.randint(-12, 15), r.randint(2, 14)
    n = 2 * b - 1
    return ('|x %s| < %d eşitsizliğini sağlayan kaç tam sayı vardır?' % (sgn(-a), b), n,
            [2 * b, 2 * b + 1, b, n - 2, 2 * b - 2],
            '−%d < x %s < %d → %d < x < %d. Aradaki tam sayılar %d tanedir.' % (b, sgn(-a), b, a - b, a + b, n))


def t_ineq_max(r):
    a = r.randint(2, 9)
    b = r.randint(-20, 20)
    c = r.randint(-20, 60)
    # ax + b < c → x < (c − b)/a ; en büyük tam sayı
    lim = Fr(c - b, a)
    ans = math.ceil(lim) - 1
    return ('%dx %s < %d eşitsizliğini sağlayan en büyük x tam sayısı kaçtır?' % (a, sgn(b), c), ans,
            [ans + 1, ans - 1, ans + 2, math.floor(lim) + 1, ans - 2],
            '%dx < %d %s → x < %s. En büyük tam sayı %d.' % (a, c, sgn(-b), fr(lim), ans))


def t_quad_sum(r):
    x1, x2 = r.randint(-9, 12), r.randint(-9, 12)
    s, p = x1 + x2, x1 * x2
    ask = r.choice(['sum', 'prod', 'sq'])
    bx = '' if s == 0 else (' − ' if s > 0 else ' + ') + ('' if abs(s) == 1 else str(abs(s))) + 'x'
    c = '' if p == 0 else (' + %d' % p if p > 0 else ' − %d' % -p)
    q = 'x²%s%s = 0 denkleminin kökleri x₁ ve x₂ dir. ' % (bx, c)
    if ask == 'sum':
        return (q + 'x₁ + x₂ kaçtır?', s, [-s if s else 3, p, s + 1, s - 1, s + 2],
                'Kökler toplamı −b/a = %d.' % s)
    if ask == 'prod':
        return (q + 'x₁ · x₂ kaçtır?', p, [-p if p else 4, s, p + 1, p - 1, p + 2],
                'Kökler çarpımı c/a = %d.' % p)
    v = x1 * x1 + x2 * x2
    return (q + 'x₁² + x₂² kaçtır?', v, [s * s, s * s + 2 * p, v + 2, v - 2, p * 2],
            'x₁² + x₂² = (x₁ + x₂)² − 2x₁x₂ = %d − (%d) = %d.' % (s * s, 2 * p, v))


def t_f_val(r):
    a, b, k = r.randint(-6, 9) or 2, r.randint(-15, 15), r.randint(-8, 10)
    v = a * k + b
    return ('f(x) = %dx %s olduğuna göre f(%d) kaçtır?' % (a, sgn(b), k), v,
            [v + a, v - a, a + b + k, a * k - b, v + 1],
            'f(%d) = %d · (%d) %s = %d.' % (k, a, k, sgn(b), v))


def t_f_comp(r):
    a, b = r.randint(2, 5), r.randint(-6, 8)
    c, d = r.randint(2, 4), r.randint(-5, 6)
    k = r.randint(-3, 5)
    g = c * k + d
    v = a * g + b
    return ('f(x) = %dx %s ve g(x) = %dx %s olduğuna göre (fog)(%d) kaçtır?' % (a, sgn(b), c, sgn(d), k), v,
            [c * (a * k + b) + d, v + a, v - a, a * k + b + g, v + 1],
            'g(%d) = %d, f(%d) = %d · %d %s = %d.' % (k, g, g, a, g, sgn(b), v))


def t_f_inv(r):
    a, b = r.randint(2, 9), r.randint(-12, 12)
    x = r.randint(-6, 12)
    k = a * x + b
    return ('f(x) = %dx %s olduğuna göre f⁻¹(%d) kaçtır?' % (a, sgn(b), k), x,
            [a * k + b, x + 1, x - 1, k - b, x + 2],
            'f(x) = %d → %dx = %d %s → x = %d.' % (k, a, k, sgn(-b), x))


def t_mod(r):
    m = r.randint(3, 13)
    n = r.randint(50, 999)
    v = n % m
    return ('%d sayısının mod %d’deki değeri (%d ile bölümünden kalan) kaçtır?' % (n, m, m), ('__opts__',) + _int_opts(v, m),
            None, '%d = %d · %d + %d → kalan %d.' % (n, m, n // m, v, v))


def _int_opts(v, m):
    cands = [x for x in range(m) if x != v]
    cands.sort(key=lambda x: abs(x - v))
    o = sorted([v] + cands[:4]) if m >= 5 else None
    if o is None:
        o = sorted([v] + [x for x in range(m, m + 5) if x != v][:4])
    return ([str(x) for x in o], o.index(v))


def t_weekday(r):
    d = r.randrange(7)
    n = r.randint(10, 400)
    t = (d + n) % 7
    o = list(DAYS)
    o.remove(DAYS[t])
    r.shuffle(o)
    opts = [DAYS[t]] + o[:4]
    opts.sort(key=DAYS.index)
    return ('Bugün günlerden %s ise %d gün sonra hangi gündür?' % (DAYS[d], n), ('__opts__', opts, opts.index(DAYS[t])), None,
            '%d = 7 · %d + %d → %s gününden %d gün ileri: %s.' % (n, n // 7, n % 7, DAYS[d], n % 7, DAYS[t]))


def t_tri_angle(r):
    a, b = r.randint(20, 100), r.randint(20, 100)
    if a + b >= 170:
        return None
    c = 180 - a - b
    return ('Bir ABC üçgeninde m(A) = %d° ve m(B) = %d° ise m(C) kaç derecedir?' % (a, b), c,
            [c + 10, c - 10, a + b, 180 - a, c + 5],
            'İç açılar toplamı 180°: 180 − %d − %d = %d°.' % (a, b, c))


def t_ext_angle(r):
    a, b = r.randint(25, 85), r.randint(25, 85)
    e = a + b
    return ('Bir üçgende iki iç açı %d° ve %d° dir. Üçüncü köşedeki dış açı kaç derecedir?' % (a, b), e,
            [180 - e, e - 10, e + 10, 360 - e, abs(a - b) + 90],
            'Dış açı, kendisine komşu olmayan iki iç açının toplamıdır: %d + %d = %d°.' % (a, b, e))


def t_pyth(r):
    p, q, h = r.choice(TRIPLES)
    k = r.randint(1, 6)
    a, b, c = p * k, q * k, h * k
    if r.random() < .5:
        return ('Dik kenarları %d cm ve %d cm olan dik üçgenin hipotenüsü kaç cm dir?' % (a, b), c,
                [a + b, c + k, c - k, c + 2 * k, (a + b) // 2 + k],
                '√(%d² + %d²) = √%d = %d.' % (a, b, c * c, c))
    return ('Hipotenüsü %d cm, bir dik kenarı %d cm olan dik üçgenin diğer dik kenarı kaç cm dir?' % (c, a), b,
            [c - a, b + k, b - k, c + a, a],
            '√(%d² − %d²) = √%d = %d.' % (c, a, b * b, b))


def t_tri_area(r):
    t, h = r.randint(3, 30), r.randint(2, 24)
    if (t * h) % 2:
        h += 1
    A = t * h // 2
    return ('Taban uzunluğu %d cm, bu tabana ait yüksekliği %d cm olan üçgenin alanı kaç cm² dir?' % (t, h), A,
            [t * h, A + t, A - h, t + h, A + h],
            'Alan = taban · yükseklik / 2 = %d · %d / 2 = %d.' % (t, h, A))


def t_isosceles(r):
    top = r.randrange(20, 160, 2)
    b = (180 - top) // 2
    return ('İkizkenar bir üçgende tepe açısı %d° ise taban açılarından biri kaç derecedir?' % top, b,
            [180 - top, top // 2, b + 10, b - 10, 90 - top // 2 + 5],
            '(180 − %d) / 2 = %d°.' % (top, b))


def t_poly_sum(r):
    n = r.randint(5, 20)
    s = (n - 2) * 180
    return ('%d kenarlı bir çokgenin iç açılarının ölçüleri toplamı kaç derecedir?' % n, s,
            [n * 180, (n - 1) * 180, (n - 3) * 180, 360, s + 90],
            '(n − 2) · 180 = %d · 180 = %d°.' % (n - 2, s))


def t_reg_angle(r):
    n = r.choice([3, 4, 5, 6, 8, 9, 10, 12, 15, 18, 20, 24, 30, 36])
    e = 360 // n
    i = 180 - e
    if r.random() < .5:
        return ('Düzgün %d-genin bir iç açısı kaç derecedir?' % n, i, [e, i + 10, i - 10, 180 * (n - 2), i + 5],
                'Bir dış açı 360/%d = %d°, iç açı 180 − %d = %d°.' % (n, e, e, i))
    return ('Bir dış açısı %d° olan düzgün çokgen kaç kenarlıdır?' % e, n, [n + 1, n - 1, n + 2, 180 // e if e < 180 else n + 3, n * 2],
            'Kenar sayısı 360 / %d = %d.' % (e, n))


def t_diag(r):
    n = r.randint(4, 30)
    d = n * (n - 3) // 2
    return ('%d kenarlı bir dışbükey çokgenin kaç köşegeni vardır?' % n, d,
            [n * (n - 1) // 2, d + n, n - 3, d - 1, n * (n - 3)],
            'n(n − 3)/2 = %d · %d / 2 = %d.' % (n, n - 3, d))


def t_rect(r):
    a, b = r.randint(2, 30), r.randint(2, 30)
    if a == b:
        return None
    c = 2 * (a + b)
    return ('Çevresi %d cm, bir kenarı %d cm olan dikdörtgenin alanı kaç cm² dir?' % (c, a), a * b,
            [a * (c // 2), a * b + a, a * b - a, c, a * (b + 1)],
            'Diğer kenar %d/2 − %d = %d. Alan %d · %d = %d.' % (c, a, b, a, b, a * b))


def t_trapez(r):
    a, c, h = r.randint(2, 25), r.randint(2, 25), r.randint(2, 20)
    if a == c or ((a + c) * h) % 2:
        return None
    A = (a + c) * h // 2
    return ('Taban uzunlukları %d cm ve %d cm, yüksekliği %d cm olan yamuğun alanı kaç cm² dir?' % (a, c, h), A,
            [(a + c) * h, a * c, A + h, A - h, max(a, c) * h],
            'Alan = (%d + %d) · %d / 2 = %d.' % (a, c, h, A))


def t_circle(r):
    rad = r.randint(2, 20)
    if r.random() < .5:
        a = rad * rad
        return ('Yarıçapı %d cm olan dairenin alanı kaç cm² dir?' % rad,
                sopts(r, '%d%s' % (a, PI), ['%d%s' % (2 * rad, PI), '%d%s' % (4 * a, PI), '%d%s' % (a + rad, PI), '%d%s' % (a * 2, PI), '%d%s' % (a - 1, PI)]),
                None, 'Alan = πr² = π · %d² = %dπ.' % (rad, a))
    return ('Yarıçapı %d cm olan çemberin çevresi kaç cm dir?' % rad,
            sopts(r, '%d%s' % (2 * rad, PI), ['%d%s' % (rad * rad, PI), '%d%s' % (rad, PI), '%d%s' % (4 * rad, PI), '%d%s' % (2 * rad + 2, PI), '%d%s' % (3 * rad, PI)]),
            None, 'Çevre = 2πr = 2 · π · %d = %dπ.' % (rad, 2 * rad))


def t_dist(r):
    p, q, h = r.choice(TRIPLES[:4])
    k = r.randint(1, 3)
    x1, y1 = r.randint(-9, 9), r.randint(-9, 9)
    dx, dy = p * k * r.choice([1, -1]), q * k * r.choice([1, -1])
    x2, y2 = x1 + dx, y1 + dy
    d = h * k
    return ('Analitik düzlemde A(%d, %d) ve B(%d, %d) noktaları arasındaki uzaklık kaç birimdir?' % (x1, y1, x2, y2), d,
            [abs(dx) + abs(dy), d + 1, d - 1, d + k, d * 2],
            '√((%d)² + (%d)²) = √%d = %d.' % (dx, dy, d * d, d))


def t_mid(r):
    x1, y1, x2, y2 = (r.randint(-12, 12) for _ in range(4))
    if (x1 + x2) % 2 or (y1 + y2) % 2:
        return None
    mx, my = (x1 + x2) // 2, (y1 + y2) // 2
    ans = '(%d, %d)' % (mx, my)
    wr = ['(%d, %d)' % (my, mx), '(%d, %d)' % (x1 + x2, y1 + y2), '(%d, %d)' % (mx + 1, my), '(%d, %d)' % (mx, my - 1),
          '(%d, %d)' % ((x2 - x1) // 2, (y2 - y1) // 2), '(%d, %d)' % (mx - 1, my + 1)]
    return ('A(%d, %d) ve B(%d, %d) noktalarını birleştiren doğru parçasının orta noktası aşağıdakilerden hangisidir?' % (x1, y1, x2, y2),
            sopts(r, ans, wr, sort=False), None, 'Orta nokta ((%d + %d)/2, (%d + %d)/2) = %s.' % (x1, x2, y1, y2, ans))


def t_slope(r):
    x1, y1 = r.randint(-8, 8), r.randint(-8, 8)
    dx = r.choice([1, 2, 3, 4, 5, 6])
    dy = r.randint(-12, 12)
    m = Fr(dy, dx)
    ans = fr(m)
    wr = [fr(Fr(dx, dy)) if dy else '1', fr(-m) if m else '2', fr(m + 1), fr(m - 1), fr(Fr(dy, dx + 1))]
    return ('A(%d, %d) ve B(%d, %d) noktalarından geçen doğrunun eğimi kaçtır?' % (x1, y1, x1 + dx, y1 + dy),
            sopts(r, ans, wr, sort=False), None, 'Eğim = (%d − %d)/(%d − %d) = %s.' % (y1 + dy, y1, x1 + dx, x1, ans))


def t_box(r):
    a, b, c = r.randint(2, 15), r.randint(2, 15), r.randint(2, 15)
    if r.random() < .4:
        a = b = c
        return ('Bir ayrıtı %d cm olan küpün hacmi kaç cm³ tür?' % a, a ** 3,
                [6 * a * a, 3 * a * a, a ** 3 + a, 12 * a, a ** 3 - a],
                'Hacim = a³ = %d³ = %d.' % (a, a ** 3))
    v = a * b * c
    return ('Ayrıtları %d cm, %d cm ve %d cm olan dikdörtgenler prizmasının hacmi kaç cm³ tür?' % (a, b, c), v,
            [2 * (a * b + a * c + b * c), v + a * b, v - b * c, a + b + c, 4 * (a + b + c)],
            'Hacim = %d · %d · %d = %d.' % (a, b, c, v))


def t_cyl(r):
    rad, h = r.randint(1, 10), r.randint(2, 20)
    v = rad * rad * h
    return ('Taban yarıçapı %d cm, yüksekliği %d cm olan dik dairesel silindirin hacmi kaç cm³ tür?' % (rad, h),
            sopts(r, '%d%s' % (v, PI), ['%d%s' % (2 * rad * h, PI), '%d%s' % (rad * h, PI), '%d%s' % (v + rad * rad, PI), '%d%s' % (v * 2, PI), '%d%s' % (rad * h * h, PI)]),
            None, 'Hacim = πr²h = π · %d · %d = %dπ.' % (rad * rad, h, v))


def t_pow_rule(r):
    b = r.choice([2, 3, 5, 7])
    m, n, k = r.randint(2, 6), r.randint(2, 5), r.randint(1, 9)
    x = m * n - k
    return ('(%d%s)%s : %d%s = %dˣ olduğuna göre x kaçtır?' % (b, _sup(m), _sup(n), b, _sup(k), b), x,
            [m + n - k, m * n + k, x + 1, x - 1, m * n],
            'Üssün üssü çarpılır, bölmede üsler çıkarılır: %d · %d − %d = %d.' % (m, n, k, x))


def t_root_simplify(r):
    m = r.choice([2, 3, 5, 6, 7, 10, 11])
    k = r.randint(2, 12)
    n = k * k * m
    ans = '%d√%d' % (k, m)
    wr = ['%d√%d' % (m, k) if k != m else '%d√%d' % (k + 2, m), '%d√%d' % (k + 1, m), '%d√%d' % (k - 1, m) if k > 2 else '%d√%d' % (k + 3, m),
          '%d√%d' % (k, m * 2), '%d√%d' % (k * 2, m)]
    return ('√%d ifadesinin en sade biçimi aşağıdakilerden hangisidir?' % n, sopts(r, ans, wr), None,
            '%d = %d² · %d → √%d = %s.' % (n, k, m, n, ans))


def t_sci(r):
    a = r.randint(11, 99)
    e = r.randint(3, 9)
    n = a * 10 ** e
    ans = '%s · 10%s' % (('%.1f' % (a / 10)).replace('.', ','), _sup(e + 1))
    wr = ['%s · 10%s' % (('%.1f' % (a / 10)).replace('.', ','), _sup(e + d)) for d in (0, 2, -1, 3)] + ['%d · 10%s' % (a, _sup(e + 1))]
    return ('%s sayısının bilimsel gösterimi aşağıdakilerden hangisidir?' % format(n, ',').replace(',', '.'), sopts(r, ans, wr), None,
            'Virgül, ilk sıfırdan farklı rakamdan sonra gelecek biçimde kaydırılır: %s.' % ans)


SUPMAP = str.maketrans('0123456789-', '⁰¹²³⁴⁵⁶⁷⁸⁹⁻')


def _sup(n):
    return str(n).translate(SUPMAP)


# ----------------------------------------------------------------------------- fizik (g = 10 m/s²)

def f_newton(r):
    m, a = r.randint(1, 25), r.randint(1, 12)
    F = m * a
    k = r.choice(['F', 'a', 'm'])
    if k == 'F':
        return ('Sürtünmesiz yatay düzlemde %d kg kütleli cisme %d m/s² ivme kazandıran net kuvvet kaç N dur?' % (m, a), F,
                [m + a, F + m, F - a, F * 2, m * 10], 'F = m · a = %d · %d = %d N.' % (m, a, F))
    if k == 'a':
        return ('%d kg kütleli cisme %d N net kuvvet uygulanıyor. Cismin ivmesi kaç m/s² dir?' % (m, F), a,
                [a + 1, a + 2, F - m if F - m > 0 else a + 3, a * 2, m], 'a = F / m = %d / %d = %d m/s².' % (F, m, a))
    return ('%d N net kuvvetin etkisindeki cisim %d m/s² ivmeyle hareket ediyor. Cismin kütlesi kaç kg dır?' % (F, a), m,
            [m + 1, m + 2, F * a if F * a < 400 else m + 3, m * 2, F - a if F - a > 0 else m + 4], 'm = F / a = %d / %d = %d kg.' % (F, a, m))


def f_kinematic(r):
    v0, a, t = r.randint(0, 20), r.randint(1, 6), r.randint(2, 12)
    v = v0 + a * t
    if r.random() < .5:
        return ('İlk hızı %d m/s olan bir araç %d m/s² sabit ivmeyle hızlanıyor. %d saniye sonra hızı kaç m/s olur?' % (v0, a, t), v,
                [a * t, v + a, v - a, v0 + a + t, v0 * t], 'v = v₀ + a · t = %d + %d · %d = %d m/s.' % (v0, a, t, v))
    x = v0 * t + a * t * t // 2 if (a * t * t) % 2 == 0 else None
    if x is None:
        return None
    return ('Durgun değil, %d m/s ilk hızla harekete başlayan cisim %d m/s² sabit ivmeyle %d s boyunca hızlanıyor. Bu sürede aldığı yol kaç m dir?' % (v0, a, t), x,
            [v0 * t + a * t * t, v * t, x + v0, x - t, v0 * t], 'x = v₀t + ½at² = %d + %d = %d m.' % (v0 * t, a * t * t // 2, x))


def f_speed(r):
    v, t = r.randint(2, 40), r.randint(2, 60)
    x = v * t
    return ('Sabit %d m/s hızla giden bir koşucu %d s de kaç metre yol alır?' % (v, t), x,
            [v + t, x + v, x - t, x * 2, x // 2 if x % 2 == 0 else x + 1], 'x = v · t = %d · %d = %d m.' % (v, t, x))


def f_net_force(r):
    F1, F2 = r.randint(5, 80), r.randint(5, 80)
    if F1 == F2:
        return None
    same = r.random() < .5
    R = F1 + F2 if same else abs(F1 - F2)
    return ('Bir cisme aynı doğrultuda, %s yönlü %d N ve %d N büyüklüğünde iki kuvvet etki ediyor. Bileşke kuvvet kaç N dur?' % ('aynı' if same else 'zıt', F1, F2), R,
            [abs(F1 - F2) if same else F1 + F2, R + 5, R + 10, max(F1, F2), (F1 + F2) // 2],
            '%s yönlü kuvvetlerde bileşke %s: %d N.' % ('Aynı' if same else 'Zıt', 'toplamdır' if same else 'farkın büyüklüğüdür', R))


def f_work(r):
    F, x = r.randint(2, 60), r.randint(2, 30)
    W = F * x
    return ('Bir cisme hareket doğrultusunda %d N kuvvet uygulanarak cisim %d m yer değiştiriyor. Kuvvetin yaptığı iş kaç J dür?' % (F, x), W,
            [F + x, W + F, W - x, W * 2, F * x * 10], 'W = F · x = %d · %d = %d J.' % (F, x, W))


def f_kinetic(r):
    m, v = r.randrange(2, 40, 2), r.randint(1, 20)
    E = m * v * v // 2
    return ('%d kg kütleli cisim %d m/s hızla hareket ediyor. Cismin kinetik enerjisi kaç J dür?' % (m, v), E,
            [m * v, m * v * v, E + m, E // 2 if E % 2 == 0 else E + 2, m * v // 2],
            'Eₖ = ½ · m · v² = ½ · %d · %d = %d J.' % (m, v * v, E))


def f_potential(r):
    m, h = r.randint(1, 30), r.randint(2, 50)
    E = m * 10 * h
    return ('%d kg kütleli cisim yerden %d m yüksekliğe çıkarılıyor. Cismin yere göre potansiyel enerjisi kaç J olur? (g = 10 m/s²)' % (m, h), E,
            [m * h, E + 10 * m, E - 10 * h, E * 2, m * 10 + h], 'Eₚ = m · g · h = %d · 10 · %d = %d J.' % (m, h, E))


def f_power(r):
    P, t = r.randint(2, 50) * 10, r.randint(2, 40)
    W = P * t
    return ('Bir motor %d s de %d J iş yapıyor. Motorun gücü kaç W tır?' % (t, W), P,
            [W - t, P + 10, P - 10, P * 2, P // 2 if P % 20 == 0 else P + 20], 'P = W / t = %d / %d = %d W.' % (W, t, P))


def f_ohm(r):
    I, R = r.randint(1, 15), r.randint(2, 40)
    V = I * R
    k = r.choice(['V', 'I', 'R'])
    if k == 'V':
        return ('Direnci %d Ω olan bir iletkenden %d A akım geçiyor. İletkenin uçları arasındaki potansiyel fark kaç V tur?' % (R, I), V,
                [I + R, V + R, V - I, V * 2, R // I if R // I else V + 3], 'V = I · R = %d · %d = %d V.' % (I, R, V))
    if k == 'I':
        return ('%d Ω luk dirence %d V gerilim uygulanıyor. Dirençten geçen akım kaç A dir?' % (R, V), I,
                [I + 1, I + 2, V * R if V * R < 500 else I + 3, I * 2, R], 'I = V / R = %d / %d = %d A.' % (V, R, I))
    return ('Uçları arasında %d V potansiyel fark bulunan bir dirençten %d A akım geçiyor. Direnç kaç Ω dur?' % (V, I), R,
            [R + 1, R + 2, V * I if V * I < 600 else R + 3, R * 2, V - I], 'R = V / I = %d / %d = %d Ω.' % (V, I, R))


def f_series(r):
    n = r.randint(2, 4)
    rs = [r.randint(1, 30) for _ in range(n)]
    s = sum(rs)
    return ('%s Ω luk dirençler seri bağlanıyor. Eşdeğer direnç kaç Ω dur?' % ', '.join(map(str, rs)), s,
            [max(rs), s + 1, s - 1, s * 2, min(rs)], 'Seri bağlamada dirençler toplanır: %s = %d Ω.' % (' + '.join(map(str, rs)), s))


def f_parallel(r):
    a, b = r.choice([(2, 2), (3, 6), (4, 4), (6, 3), (4, 12), (6, 6), (10, 10), (12, 6), (6, 12), (20, 30), (10, 40), (8, 8), (12, 12), (15, 10), (20, 20), (30, 60), (12, 4), (18, 9), (24, 12), (40, 10)])
    k = r.randint(1, 5)
    a, b = a * k, b * k
    e = a * b // (a + b)
    if a * b % (a + b):
        return None
    return ('%d Ω ve %d Ω luk iki direnç paralel bağlanıyor. Eşdeğer direnç kaç Ω dur?' % (a, b), e,
            [a + b, e + 1, e * 2, min(a, b), abs(a - b) or e + 2], 'Rₑ = (%d · %d) / (%d + %d) = %d Ω.' % (a, b, a, b, e))


def f_elec_power(r):
    V, I = r.randint(2, 24) * 5, r.randint(1, 10)
    P = V * I
    return ('%d V gerilimle çalışan bir cihazdan %d A akım geçiyor. Cihazın gücü kaç W tır?' % (V, I), P,
            [V + I, P + V, P - I, P * 2, V // I if V // I else P + 5], 'P = V · I = %d · %d = %d W.' % (V, I, P))


def f_pressure(r):
    A = r.choice([1, 2, 4, 5, 10])
    p = r.randint(2, 60) * 10
    F = p * A
    return ('Ağırlığı %d N olan bir cisim, yere temas eden yüzey alanı %d m² olacak biçimde duruyor. Cismin yere yaptığı basınç kaç Pa dır?' % (F, A), p,
            [F * A, p + 10, p - 10, p * 2, F + A], 'P = F / A = %d / %d = %d Pa.' % (F, A, p))


def f_liquid(r):
    d = r.choice([800, 1000, 1200, 1500, 13600 // 4, 2000])
    h = r.randint(1, 30)
    p = d * 10 * h
    return ('Özkütlesi %d kg/m³ olan bir sıvının %d m derinliğindeki noktada sıvı basıncı kaç Pa dır? (g = 10 m/s²)' % (d, h), p,
            [d * h, p + d * 10, p - d * 10, p * 2, d * 10], 'P = d · g · h = %d · 10 · %d = %d Pa.' % (d, h, p))


def f_buoyancy(r):
    V = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2), Fr(3)])
    d = r.choice([800, 1000, 1200])
    F = d * 10 * V
    if F.denominator != 1:
        return None
    F = int(F)
    return ('Hacmi %s m³ olan bir cisim özkütlesi %d kg/m³ olan sıvıya tamamen batırılıyor. Cisme etki eden kaldırma kuvveti kaç N dur? (g = 10 m/s²)' % (fr(V).replace('/', '/'), d), F,
            [int(d * V) if (d * V).denominator == 1 else F + 10, F + 100, F * 2, F // 2 if F % 2 == 0 else F + 50, F + 10],
            'Fₖ = V · d · g = %s · %d · 10 = %d N.' % (fr(V), d, F))


def f_heat(r):
    m, dT = r.randint(10, 500), r.randint(2, 60)
    c = r.choice([1, 2])
    Q = m * c * dT
    return ('Öz ısısı %d cal/g°C olan %d g lık maddenin sıcaklığını %d °C artırmak için kaç kalori ısı gerekir?' % (c, m, dT), Q,
            [m * dT if c == 2 else Q * 2, Q + m, Q - dT, m + dT, Q // 2 if Q % 2 == 0 else Q + 3], 'Q = m · c · ΔT = %d · %d · %d = %d cal.' % (m, c, dT, Q))


def f_wave(r):
    lam, f = r.randint(1, 40), r.randint(2, 50)
    v = lam * f
    if r.random() < .5:
        return ('Dalga boyu %d m, frekansı %d Hz olan dalganın yayılma hızı kaç m/s dir?' % (lam, f), v,
                [lam + f, v + f, v - lam, v * 2, f], 'v = λ · f = %d · %d = %d m/s.' % (lam, f, v))
    return ('%d m/s hızla yayılan ve frekansı %d Hz olan dalganın dalga boyu kaç m dir?' % (v, f), lam,
            [lam + 1, lam + 2, v * f if v * f < 2000 else lam + 3, lam * 2, f], 'λ = v / f = %d / %d = %d m.' % (v, f, lam))


# ----------------------------------------------------------------------------- kimya

MOLAR = [('H₂O', 18), ('CO₂', 44), ('CH₄', 16), ('NH₃', 17), ('O₂', 32), ('N₂', 28), ('CaCO₃', 100), ('NaOH', 40),
         ('H₂', 2), ('He', 4), ('C₂H₆', 30), ('SO₂', 64), ('SO₃', 80), ('MgO', 40), ('C₃H₈', 44), ('HF', 20), ('Ne', 20), ('NO', 30)]


def k_mol(r):
    f, M = r.choice(MOLAR)
    n = r.choice([Fr(1, 4), Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4), Fr(5), Fr(6), Fr(8), Fr(10)])
    m = M * n
    if m.denominator != 1:
        return None
    m = int(m)
    if r.random() < .5:
        return ('%d g %s kaç moldür? (%s = %d g/mol)' % (m, f, f, M), n,
                [n * 2, n / 2, Fr(M, m) if m else n + 1, n + 1, n + Fr(1, 2)],
                'n = m / M = %d / %d = %s mol.' % (m, M, fr(n)))
    return ('%s mol %s kaç gramdır? (%s = %d g/mol)' % (fr(n), f, f, M), m,
            [M, m + M, m * 2, m // 2 if m % 2 == 0 else m + 2, M + int(n)], 'm = n · M = %s · %d = %d g.' % (fr(n), M, m))


def k_ntp(r):
    n = r.choice([Fr(1, 4), Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4), Fr(5)])
    V = n * Fr(224, 10)
    vs = ('%.1f' % float(V)).replace('.', ',').replace(',0', '')
    wr = [('%.1f' % float(V * k)).replace('.', ',').replace(',0', '') for k in (2, Fr(1, 2), Fr(3, 2), Fr(5, 4))] + ['22,4']
    return ('Normal koşullarda (0 °C, 1 atm) %s mol ideal gaz kaç litre hacim kaplar?' % fr(n), sopts(r, vs, wr), None,
            'V = n · 22,4 = %s · 22,4 = %s L.' % (fr(n), vs))


def k_mass_pct(r):
    s, w = r.randint(5, 120), r.randint(20, 400)
    tot = s + w
    p = Fr(100 * s, tot)
    if p.denominator != 1:
        return None
    p = int(p)
    return ('%d g tuz, %d g suda tamamen çözünüyor. Oluşan çözeltinin kütlece tuz yüzdesi kaçtır?' % (s, w), p,
            [int(100 * s / w) if 100 * s % w == 0 else p + 5, p + 2, p - 2, p + 10, 100 - p], 'Kütlece yüzde = %d / (%d + %d) · 100 = %d.' % (s, s, w, p))


def k_molarity(r):
    n = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2), Fr(3)])
    V = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2)])
    M = n / V
    if M.denominator != 1 and M.denominator not in (2, 4, 5):
        return None
    return ('%s mol NaCl ile hazırlanan %s litre çözeltinin molar derişimi kaç mol/L dir?' % (fr(n), fr(V)), M,
            [n * V, V / n, M * 2, M + 1, M / 2], 'M = n / V = %s / %s = %s M.' % (fr(n), fr(V), fr(M)))


def k_ph(r):
    x = r.randint(1, 13)
    if r.random() < .5:
        return ('25 °C de [H⁺] = 10%s M olan sulu çözeltinin pH değeri kaçtır?' % _sup(-x), x,
                [14 - x if 14 - x != x else x + 2, x + 1, x - 1 if x > 1 else x + 3, 7], 'pH = −log[H⁺] = %d.' % x)
    return ('25 °C de [OH⁻] = 10%s M olan sulu çözeltinin pH değeri kaçtır?' % _sup(-x), 14 - x,
            [x if x != 14 - x else x + 2, 14 - x + 1, 14 - x - 1 if 14 - x > 1 else 14 - x + 3, 7 if 14 - x != 7 else 8],
            'pOH = %d → pH = 14 − %d = %d.' % (x, x, 14 - x))


def k_neutral(r):
    M1 = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2)])
    V1 = r.choice([10, 20, 25, 40, 50, 100, 150, 200, 250, 500])
    M2 = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2)])
    V2 = M1 * V1 / M2
    if V2.denominator != 1:
        return None
    V2 = int(V2)
    return ('%s M %d mL HCl çözeltisini tam nötrleştirmek için %s M NaOH çözeltisinden kaç mL gerekir?' % (fr(M1).replace('/', '/'), V1, fr(M2)), V2,
            [V1, V2 * 2, V2 // 2 if V2 % 2 == 0 else V2 + 5, V2 + 10, int(V1 * M2 / M1) if (V1 * M2 / M1).denominator == 1 else V2 + 20],
            'M₁V₁ = M₂V₂ → %s · %d = %s · V₂ → V₂ = %d mL.' % (fr(M1), V1, fr(M2), V2))


def k_dilute(r):
    x = r.randint(1, 6)
    k = r.randint(1, 3)
    y = x + k
    return ('25 °C de pH değeri %d olan kuvvetli asit çözeltisi saf suyla %s kat seyreltiliyor. Yeni çözeltinin pH değeri kaçtır?' % (x, format(10 ** k, ',').replace(',', '.')), y,
            [x, x + k + 1, x - k if x - k > 0 else y + 2, 7, 14 - y], '[H⁺] 10%s kat azalır → pH %d artar: %d + %d = %d.' % (_sup(k), k, x, k, y))


def k_boyle(r):
    P1, V1 = r.randint(1, 8), r.randint(2, 40)
    ds = [d for d in range(1, 17) if (P1 * V1) % d == 0 and d != P1]
    if not ds:
        return None
    P2 = r.choice(ds)
    V2 = P1 * V1 // P2
    return ('Sabit sıcaklıkta %d atm basınçta %d L hacim kaplayan gazın basıncı %d atm yapılırsa hacmi kaç L olur?' % (P1, V1, P2), V2,
            [P2 * V1 // P1 if (P2 * V1) % P1 == 0 else V2 + 3, V2 + 1, V2 * 2, V1, V2 + 2], 'P₁V₁ = P₂V₂ → %d · %d = %d · V₂ → V₂ = %d L.' % (P1, V1, P2, V2))


# ----------------------------------------------------------------------------- İngilizce (quant / SAT)

def e_percent(r):
    p = r.choice([5, 10, 12, 15, 20, 25, 30, 35, 40, 45, 60, 75, 80, 120, 150])
    n = r.randint(2, 60) * 20
    v = Fr(p * n, 100)
    if v.denominator != 1:
        return None
    v = int(v)
    return ('What is %d%% of %d?' % (p, n), v, [v + p, v * 2, n - v, v // 2 if v % 2 == 0 else v + 10, p * 10],
            '%d%% of %d = %d/100 × %d = %d.' % (p, n, p, n, v))


def e_change(r):
    a = r.randint(2, 50) * 20
    p = r.choice([5, 10, 15, 20, 25, 30, 40, 50])
    up = r.random() < .5
    b = a * (100 + p) // 100 if up else a * (100 - p) // 100
    if (a * p) % 100:
        return None
    return ('A price changes from $%d to $%d. What is the percent %s?' % (a, b, 'increase' if up else 'decrease'), p,
            [abs(b - a), p + 5, p - 5 if p > 5 else p + 10, round(abs(b - a) * 100 / b) if abs(b - a) * 100 % b == 0 else p * 2, p * 2],
            'Change = %d, and %d / %d × 100 = %d%%.' % (abs(b - a), abs(b - a), a, p))


def e_remainder(r):
    m = r.randint(3, 15)
    n = r.randint(100, 9999)
    v = n % m
    return ('What is the remainder when %d is divided by %d?' % (n, m), ('__opts__',) + _int_opts(v, m), None,
            '%d = %d × %d + %d, so the remainder is %d.' % (n, m, n // m, v, v))


def e_gcd(r):
    g = r.randint(2, 30)
    a, b = g * r.randint(2, 12), g * r.randint(2, 12)
    G = math.gcd(a, b)
    if a == b:
        return None
    if r.random() < .5:
        return ('What is the greatest common divisor of %d and %d?' % (a, b), G, [G * 2, G // 2 if G % 2 == 0 else G + 1, a * b // G, G + 1, min(a, b)],
                'GCD(%d, %d) = %d.' % (a, b, G))
    L = a * b // G
    return ('What is the least common multiple of %d and %d?' % (a, b), L, [a * b, L * 2, G, L + G, max(a, b)],
            'LCM = %d × %d / GCD = %d / %d = %d.' % (a, b, a * b, G, L))


def e_linear(r):
    a, x, b = r.randint(2, 12), r.randint(-10, 20), r.randint(-30, 30)
    c = a * x + b
    return ('If %dx %s = %d, what is the value of x?' % (a, ('+ %d' % b) if b >= 0 else ('- %d' % -b), c), x,
            [x + 1, x - 1, -x if x else 2, c - b, x + 2], '%dx = %d, so x = %d.' % (a, c - b, x))


def e_system(r):
    x, y = r.randint(-5, 20), r.randint(-5, 20)
    a, b = r.randint(1, 5), r.randint(1, 5)
    c, d = r.randint(1, 5), -r.randint(1, 5)
    if a * d - b * c == 0:
        return None
    e1, e2 = a * x + b * y, c * x + d * y
    return ('If %dx + %dy = %d and %dx - %dy = %d, what is the value of x + y?' % (a, b, e1, c, -d, e2), x + y,
            [x - y, x * y, x + y + 1, x + y - 1, x + 2 * y], 'Solving the system gives x = %d and y = %d, so x + y = %d.' % (x, y, x + y))


def e_rate(r):
    v, t = r.randint(20, 80), r.randint(2, 9)
    d = v * t
    return ('A car travels %d miles in %d hours at a constant speed. How many miles does it travel in %d hours?' % (d, t, t + 2), v * (t + 2),
            [d + 2, d + v, v * (t + 3), v * (t + 1), d * 2], 'Speed = %d / %d = %d mph; %d × %d = %d miles.' % (d, t, v, v, t + 2, v * (t + 2)))


def e_work(r):
    a, b = r.choice([(2, 3), (3, 6), (4, 12), (6, 3), (5, 20), (10, 15), (12, 4), (6, 12), (8, 24), (3, 4), (5, 6), (4, 6), (6, 10), (9, 18), (2, 6)])
    t = Fr(a * b, a + b)
    return ('Pump A can fill a tank in %d hours and pump B can fill it in %d hours. Working together, how many hours do they need?' % (a, b), t,
            [Fr(a + b, 2), Fr(a + b), t + 1, Fr(abs(a - b) or 1), Fr(min(a, b))], '1/%d + 1/%d = %s per hour, so the time is %s hours.' % (a, b, fr(1 / t), fr(t)))


def e_mean(r):
    n = r.randint(4, 7)
    xs = [r.randint(1, 60) for _ in range(n)]
    s = sum(xs)
    if s % n:
        xs[-1] += n - s % n
        s = sum(xs)
    m = s // n
    return ('What is the mean (average) of %s?' % ', '.join(map(str, xs)), m, [sorted(xs)[n // 2], m + 1, m - 1, s, m + 2],
            'Sum = %d, and %d / %d = %d.' % (s, s, n, m))


def e_median(r):
    n = r.choice([5, 7, 9])
    xs = r.sample(range(1, 90), n)
    md = sorted(xs)[n // 2]
    return ('What is the median of the data set %s?' % ', '.join(map(str, xs)), md,
            [xs[n // 2] if xs[n // 2] != md else md + 1, sum(xs) // n if sum(xs) // n != md else md + 2, max(xs), min(xs), md - 1],
            'In order: %s. The middle value is %d.' % (', '.join(map(str, sorted(xs))), md))


def e_prob(r):
    a, b, c = r.randint(1, 9), r.randint(1, 9), r.randint(1, 9)
    tot = a + b + c
    p = Fr(a, tot)
    return ('A bag contains %d red, %d blue and %d green marbles. If one marble is chosen at random, what is the probability that it is red?' % (a, b, c), p,
            [Fr(a, b + c), Fr(b, tot), Fr(1, 3), 1 - p, Fr(a, tot + 1)], 'Red / total = %d / %d = %s.' % (a, tot, fr(p)))


def e_hyp(r):
    p, q, h = r.choice(TRIPLES)
    k = r.randint(1, 5)
    return ('A right triangle has legs of length %d and %d. What is the length of the hypotenuse?' % (p * k, q * k), h * k,
            [(p + q) * k, h * k + 1, h * k - 1, h * k + k, q * k + 1], '√(%d² + %d²) = √%d = %d.' % (p * k, q * k, (h * k) ** 2, h * k))


def e_rect(r):
    a, b = r.randint(2, 40), r.randint(2, 40)
    if a == b:
        return None
    P = 2 * (a + b)
    return ('A rectangle has a perimeter of %d and a length of %d. What is its area?' % (P, a), a * b,
            [a * (P // 2), P, a * b + a, a * b - b, (a + 1) * b], 'Width = %d/2 - %d = %d, area = %d × %d = %d.' % (P, a, b, a, b, a * b))


def e_circle(r):
    rad = r.randint(2, 15)
    ans = '%dπ' % (rad * rad)
    wr = ['%dπ' % (2 * rad), '%dπ' % (4 * rad * rad), '%dπ' % (rad * rad + rad), '%dπ' % (rad * rad * 2), '%dπ' % (rad * rad - 1)]
    return ('A circle has a diameter of %d. What is its area?' % (2 * rad), sopts(r, ans, wr), None,
            'Radius = %d, so area = πr² = %s.' % (rad, ans))


def e_fval(r):
    m, b, k = r.randint(-7, 9) or 3, r.randint(-20, 20), r.randint(-8, 12)
    v = m * k + b
    return ('If f(x) = %dx %s, what is f(%d)?' % (m, ('+ %d' % b) if b >= 0 else ('- %d' % -b), k), v,
            [v + m, v - m, m * k - b, m + b + k, v + 1], 'f(%d) = %d × %d %s = %d.' % (k, m, k, ('+ %d' % b) if b >= 0 else ('- %d' % -b), v))


def e_slope(r):
    x1, y1 = r.randint(-8, 8), r.randint(-8, 8)
    dx, dy = r.randint(1, 6), r.randint(-12, 12)
    m = Fr(dy, dx)
    wr = [fr(Fr(dx, dy)) if dy else '1', fr(-m) if m else '2', fr(m + 1), fr(m - 1), fr(Fr(dy, dx + 1))]
    return ('What is the slope of the line through (%d, %d) and (%d, %d)?' % (x1, y1, x1 + dx, y1 + dy), sopts(r, fr(m), wr, sort=False), None,
            'Slope = (%d - %d)/(%d - %d) = %s.' % (y1 + dy, y1, x1 + dx, x1, fr(m)))


def e_quad(r):
    x1, x2 = r.randint(-9, 12), r.randint(-9, 12)
    s, p = x1 + x2, x1 * x2
    sb = ('- %dx' % s) if s > 0 else ('+ %dx' % -s) if s < 0 else ''
    pc = ('+ %d' % p) if p >= 0 else ('- %d' % -p)
    q = ('x² %s %s = 0' % (sb, pc)).replace('  ', ' ')
    return ('What is the sum of the solutions of %s?' % q, s, [-s if s else 2, p, s + 1, s - 1, s + 2],
            'For x² + bx + c = 0 the sum of the roots is -b = %d.' % s)


def e_expo(r):
    a, b, n = r.randint(1, 20) * 5, r.choice([2, 3]), r.randint(2, 6)
    v = a * b ** n
    return ('A population is modeled by P(t) = %d · %d^t, where t is in years. What is the population after %d years?' % (a, b, n), v,
            [a * b * n, a * b ** (n - 1), v + a, (a * b) ** 2 if (a * b) ** 2 < 10 ** 6 else v * b, a + b ** n], 'P(%d) = %d × %d^%d = %d × %d = %d.' % (n, a, b, n, a, b ** n, v))


def e_angle(r):
    a, b = r.randint(20, 100), r.randint(20, 100)
    if a + b >= 170:
        return None
    c = 180 - a - b
    return ('Two angles of a triangle measure %d° and %d°. What is the measure of the third angle, in degrees?' % (a, b), c,
            [c + 10, c - 10, a + b, 180 - a, c + 5], '180 - %d - %d = %d.' % (a, b, c))


T_MAT = {
    'denklem_esitsizlik': [t_system, t_abs_count, t_ineq_max, t_quad_sum],
    'fonksiyon_islem': [t_f_val, t_f_comp, t_f_inv, t_mod, t_weekday],
    'geometri_ucgen': [t_tri_angle, t_ext_angle, t_pyth, t_tri_area, t_isosceles],
    'geometri_dortgen_cember': [t_poly_sum, t_reg_angle, t_diag, t_rect, t_trapez, t_circle],
    'geometri_analitik_kati': [t_dist, t_mid, t_slope, t_box, t_cyl],
}
T_USLU = [t_pow_rule, t_root_simplify, t_sci]

T_FIZ = {
    'fiz_kuvvet_hareket': [f_newton, f_kinematic, f_speed, f_net_force],
    'fiz_is_enerji': [f_work, f_kinetic, f_potential, f_power],
    'fiz_elektrik_manyetizma': [f_ohm, f_series, f_parallel, f_elec_power],
    'fiz_basinc_kaldirma': [f_pressure, f_liquid, f_buoyancy],
    'fiz_isi_sicaklik': [f_heat],
    'fiz_dalgalar_optik': [f_wave],
}
T_KIM = {
    'kim_tepkimeler_mol': [k_mol, k_ntp],
    'kim_karisimlar': [k_mass_pct, k_molarity],
    'kim_asit_baz': [k_ph, k_neutral, k_dilute],
    'kim_madde_halleri': [k_boyle],
}
T_QUANT = {
    'qnt_arithmetic': [e_percent, e_remainder, e_gcd],
    'qnt_algebra': [e_linear, e_system, e_fval, e_quad],
    'qnt_word_problems': [e_rate, e_work, e_change],
    'qnt_data': [e_mean, e_median, e_prob],
    'qnt_geometry': [e_hyp, e_rect, e_circle, e_angle],
}
T_SAT = {
    'satm_algebra': [e_linear, e_system, e_fval, e_slope],
    'satm_advanced': [e_quad, e_expo, e_fval],
    'satm_data': [e_percent, e_change, e_mean, e_median, e_prob],
    'satm_geometry': [e_hyp, e_rect, e_circle, e_angle],
}
