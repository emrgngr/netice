"""sayisal.py için üçüncü şablon takımı (2026-12-14): ileri matematik (ÖABT), fizik ve kimyanın
eksik konuları, LGS fen hesap konuları.

Kurallar sayisal2.py ile aynı: her şablon (rnd) → (soru, cevap, çeldirici adayları, açıklama);
metin şıklar için ('__opts__', şıklar, doğru sıra). Açıklama doğru cevabı anar.
Var olan üretilmiş sorular sayisal.py'de korunur; buradaki şablonlar yalnız eksik kısmı doldurur.
"""
import math
from fractions import Fraction as Fr

from sayisal2 import fr, sopts


def poly(cs, var='x'):
    """[a_n, ..., a_0] → 'a·xⁿ + ...' (okunur biçim)."""
    sup = {2: '²', 3: '³', 4: '⁴'}
    n = len(cs) - 1
    parts = []
    for i, c in enumerate(cs):
        k = n - i
        if c == 0:
            continue
        sign = ' − ' if c < 0 else ' + '
        a = abs(c)
        if k == 0:
            body = str(a)
        else:
            body = ('' if a == 1 else str(a)) + var + (sup.get(k, '') if k > 1 else '')
        parts.append((sign, body))
    if not parts:
        return '0'
    s = ('−' if parts[0][0] == ' − ' else '') + parts[0][1]
    for sign, body in parts[1:]:
        s += sign + body
    return s


# ============================================================== ileri matematik (ÖABT)

def im_deriv(r):
    a, b, c = r.randint(1, 6), r.randint(-9, 9), r.randint(-9, 9)
    x0 = r.randint(-4, 5)
    ans = 3 * a * x0 * x0 + 2 * b * x0 + c
    f = poly([a, b, c, r.randint(-9, 9)])
    return ('f(x) = %s olduğuna göre f′(%d) kaçtır?' % (f, x0), ans,
            [ans + a, ans - c, a * x0 ** 3 + b * x0 ** 2 + c * x0, ans + 2 * b, 3 * a * x0 + 2 * b + c],
            'f′(x) = %s; f′(%d) = %d.' % (poly([3 * a, 2 * b, c]), x0, ans))


def im_integral(r):
    a, b = r.randint(1, 4), r.randint(-6, 6)
    lo, hi = r.randint(0, 2), r.randint(3, 6)
    # ∫ (3a x² + 2b x) dx = a x³ + b x²
    F = lambda x: a * x ** 3 + b * x ** 2  # noqa: E731
    ans = F(hi) - F(lo)
    return ('∫ (%s) dx integralinin %d ile %d arasındaki değeri kaçtır?' % (poly([3 * a, 2 * b, 0]), lo, hi), ans,
            [ans + a, ans - b, F(hi), 3 * a * hi ** 2 + 2 * b * hi, ans + hi],
            'Bir ilkel F(x) = %s. F(%d) − F(%d) = %d − %d = %d.' % (poly([a, b, 0, 0]), hi, lo, F(hi), F(lo), ans))


def im_limit(r):
    a = r.randint(2, 15)
    k = r.choice([2, 3])
    if k == 2:
        ans = 2 * a
        return ('lim (x → %d) (x² − %d) / (x − %d) limitinin değeri kaçtır?' % (a, a * a, a), ans,
                [a, a * a, ans + 1, 0, 3 * a],
                'x² − %d = (x − %d)(x + %d); sadeleşince x + %d → %d.' % (a * a, a, a, a, ans))
    ans = 3 * a * a
    return ('lim (x → %d) (x³ − %d) / (x − %d) limitinin değeri kaçtır?' % (a, a ** 3, a), ans,
            [a * a, 2 * a * a, a ** 3, ans + a, 3 * a],
            'x³ − a³ = (x − a)(x² + ax + a²); x → %d için 3a² = %d.' % (a, ans))


def im_extremum(r):
    a = r.randint(1, 5)
    x0 = r.randint(-6, 6)
    c = r.randint(-20, 20)
    # f(x) = a(x − x0)² + c = a x² − 2a x0 x + a x0² + c
    f = poly([a, -2 * a * x0, a * x0 * x0 + c])
    return ('f(x) = %s fonksiyonunun en küçük değeri kaçtır?' % f, c,
            [c + a, c - a, a * x0 * x0 + c, x0, c + x0 if x0 else c + 7],
            'f′(x) = 0 → x = %d. f(%d) = %d.' % (x0, x0, c))


def im_det2(r):
    a, b, c, d = (r.randint(-9, 9) for _ in range(4))
    ans = a * d - b * c
    return ('[[%d, %d], [%d, %d]] matrisinin determinantı kaçtır?' % (a, b, c, d), ans,
            [a * d + b * c, a * b - c * d, a + d, ans + 1, -ans if ans else 5],
            'det = ad − bc = %d·%d − %d·%d = %d.' % (a, d, b, c, ans))


def im_det3(r):
    m = [[r.randint(-4, 5) for _ in range(3)] for _ in range(3)]
    (a, b, c), (d, e, f), (g, h, i) = m
    ans = a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
    return ('[[%d, %d, %d], [%d, %d, %d], [%d, %d, %d]] matrisinin determinantı kaçtır?' % (a, b, c, d, e, f, g, h, i), ans,
            [ans + 1, ans - 2, -ans if ans else 3, a * e * i, ans + a],
            'Birinci satıra göre açılım: (%d)·(%d) − (%d)·(%d) + (%d)·(%d) = %d.'
            % (a, e * i - f * h, b, d * i - f * g, c, d * h - e * g, ans))


def im_matprod(r):
    A = [[r.randint(-5, 6) for _ in range(2)] for _ in range(2)]
    B = [[r.randint(-5, 6) for _ in range(2)] for _ in range(2)]
    i, j = r.randint(0, 1), r.randint(0, 1)
    ans = A[i][0] * B[0][j] + A[i][1] * B[1][j]
    return ('A = [[%d, %d], [%d, %d]] ve B = [[%d, %d], [%d, %d]] olmak üzere A·B çarpımının %d. satır %d. sütun elemanı kaçtır?'
            % (A[0][0], A[0][1], A[1][0], A[1][1], B[0][0], B[0][1], B[1][0], B[1][1], i + 1, j + 1), ans,
            [A[i][j] * B[i][j], A[i][0] * B[j][0] + A[i][1] * B[j][1], ans + 1, ans - 2, A[0][i] * B[j][0] + A[1][i] * B[j][1]],
            '%d. satır ile %d. sütunun iç çarpımı: %d·%d + %d·%d = %d.' % (i + 1, j + 1, A[i][0], B[0][j], A[i][1], B[1][j], ans))


def im_eigen_tri(r):
    a, b, c = r.randint(-6, 9), r.randint(-6, 9), r.randint(-6, 9)
    x, y, z = r.randint(-5, 5), r.randint(-5, 5), r.randint(-5, 5)
    ask = r.choice(['sum', 'prod'])
    M = '[[%d, %d, %d], [0, %d, %d], [0, 0, %d]]' % (a, x, y, b, z, c)
    if ask == 'sum':
        ans = a + b + c
        return ('%s üst üçgen matrisinin özdeğerlerinin toplamı kaçtır?' % M, ans,
                [ans + x, a * b * c, ans - y, ans + z, ans + 1],
                'Üçgen matrisin özdeğerleri köşegendedir: %d + %d + %d = %d (iz).' % (a, b, c, ans))
    ans = a * b * c
    return ('%s üst üçgen matrisinin özdeğerlerinin çarpımı kaçtır?' % M, ans,
            [a + b + c, ans + x, -ans if ans else 2, ans + 1, a * b],
            'Özdeğerler köşegendedir; çarpımları determinanttır: %d·%d·%d = %d.' % (a, b, c, ans))


def im_powmod(r):
    n = r.choice([5, 7, 9, 11, 13, 17, 19, 23])
    a = r.randint(2, 30)
    k = r.randint(10, 200)
    if a % n == 0:
        return None
    ans = pow(a, k, n)
    return ('%d^%d sayısının %d ile bölümünden kalan kaçtır?' % (a, k, n), ans,
            [(ans + 1) % n, (ans + 2) % n, (a * k) % n, (ans + n - 1) % n, (k % n)],
            'Mod %d de üslerin devri kullanılır; sonuç %d.' % (n, ans))


def im_inverse(r):
    n = r.choice([7, 11, 13, 17, 19, 23, 29, 31])
    a = r.randint(2, n - 1)
    ans = pow(a, -1, n)
    return ('Z_%d de %d elemanının çarpmaya göre tersi kaçtır?' % (n, a), ans,
            [n - a, (ans + 1) % n or n - 1, (ans + 2) % n or 2, a, (n - ans) % n],
            '%d · %d = %d ≡ 1 (mod %d).' % (a, ans, a * ans, n))


def im_phi(r):
    n = r.randint(12, 400)
    ph = sum(1 for k in range(1, n + 1) if math.gcd(k, n) == 1)
    ask = r.choice(['phi', 'gen'])
    if ask == 'phi':
        return ('Euler φ fonksiyonuna göre φ(%d) kaçtır?' % n, ph,
                [n - 1, ph + 2, ph - 2, n // 2, ph * 2],
                '%d ile aralarında asal olan ve %d den küçük ya da eşit pozitif tam sayılar %d tanedir.' % (n, n, ph))
    return ('(Z_%d, +) devirli grubunun kaç üreteci vardır?' % n, ph,
            [n - 1, ph + 2, n, ph // 2 if ph > 2 else ph + 4, ph - 2],
            'Z_n nin üreteç sayısı φ(n) dir: φ(%d) = %d.' % (n, ph))


def im_order(r):
    n = r.randint(8, 120)
    a = r.randint(1, n - 1)
    ans = n // math.gcd(a, n)
    return ('(Z_%d, +) grubunda %d elemanının mertebesi (derecesi) kaçtır?' % (n, a), ans,
            [n, math.gcd(a, n), a, ans * 2, n - a],
            'Mertebe n / ebob(a, n) = %d / %d = %d.' % (n, math.gcd(a, n), ans))


def im_point_line(r):
    tr_ = [(3, 4, 5), (5, 12, 13), (8, 15, 17), (6, 8, 10)]
    a, b, c = r.choice(tr_)
    if r.random() < .5:
        a = -a
    x0, y0 = r.randint(-8, 8), r.randint(-8, 8)
    d = r.randint(1, 12)
    # |a x0 + b y0 + k| = d·c → k = d·c − a x0 − b y0
    k = d * c - a * x0 - b * y0
    ans = d
    return ('(%d, %d) noktasının %dx + %dy %s = 0 doğrusuna uzaklığı kaç birimdir?' % (x0, y0, a, b, ('+ %d' % k) if k >= 0 else ('− %d' % -k)), ans,
            [d * c, d + 1, d + 2, abs(a * x0 + b * y0), d * 2],
            'Uzaklık |(%d)·(%d) + (%d)·(%d) + (%d)| / √((%d)² + (%d)²) = %d / %d = %d.' % (a, x0, b, y0, k, a, b, d * c, c, ans))


def im_circle_r(r):
    a, b = r.randint(-9, 9), r.randint(-9, 9)
    rr = r.randint(1, 12)
    D, E, F = -2 * a, -2 * b, a * a + b * b - rr * rr
    s = 'x² + y²'
    for coef, v in ((D, 'x'), (E, 'y')):
        if coef:
            s += (' + %d%s' % (coef, v)) if coef > 0 else (' − %d%s' % (-coef, v))
    if F:
        s += (' + %d' % F) if F > 0 else (' − %d' % -F)
    return ('%s = 0 çemberinin yarıçapı kaç birimdir?' % s, rr,
            [rr * rr, rr + 1, rr + 2, abs(a) + abs(b) or 3, rr * 2],
            'Merkez (%d, %d); r² = %d + %d − (%d) = %d → r = %d.' % (a, b, a * a, b * b, F, rr * rr, rr))


def im_tri_area(r):
    pts = [(r.randint(-8, 8), r.randint(-8, 8)) for _ in range(3)]
    (x1, y1), (x2, y2), (x3, y3) = pts
    d2 = x1 * (y2 - y3) + x2 * (y3 - y1) + x3 * (y1 - y2)
    if d2 == 0 or d2 % 2:
        return None
    ans = abs(d2) // 2
    return ('Köşeleri A(%d, %d), B(%d, %d), C(%d, %d) olan üçgenin alanı kaç birimkaredir?' % (x1, y1, x2, y2, x3, y3), ans,
            [abs(d2), ans + 1, ans + 2, ans - 1 if ans > 1 else 7, ans * 3],
            'Alan = |x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)| / 2 = %d / 2 = %d.' % (abs(d2), ans))


def im_dot(r):
    u = [r.randint(-6, 7) for _ in range(3)]
    v = [r.randint(-6, 7) for _ in range(3)]
    ans = sum(a * b for a, b in zip(u, v))
    return ('u = (%d, %d, %d) ve v = (%d, %d, %d) vektörlerinin iç (skaler) çarpımı kaçtır?' % (*u, *v), ans,
            [ans + 1, ans - 1, sum(u) * sum(v), ans + u[0], -ans if ans else 4],
            'u·v = %d·%d + %d·%d + %d·%d = %d.' % (u[0], v[0], u[1], v[1], u[2], v[2], ans))


def im_char_roots(r):
    r1, r2 = r.randint(-7, 7), r.randint(-7, 7)
    if r1 == r2:
        return None
    s, p = r1 + r2, r1 * r2
    b = -s
    eq = "y'' %s y' %s y = 0" % (('+ %d' % b) if b >= 0 else ('− %d' % -b), ('+ %d' % p) if p >= 0 else ('− %d' % -p))
    ans = max(r1, r2)
    return ('%s diferansiyel denkleminin karakteristik denkleminin büyük kökü kaçtır?' % eq, ans,
            [min(r1, r2), s, p, -ans if ans else 1, ans + 1],
            'Karakteristik denklem m² %s m %s = 0; kökler %d ve %d. Büyük kök %d.' % (
                ('+ %d' % b) if b >= 0 else ('− %d' % -b), ('+ %d' % p) if p >= 0 else ('− %d' % -p), r1, r2, ans))


def im_separable(r):
    a, b, c = r.randint(1, 5), r.randint(-6, 6), r.randint(-10, 10)
    t = r.randint(1, 5)
    # y' = 2a x + b, y(0) = c → y = a x² + b x + c
    ans = a * t * t + b * t + c
    return ("y' = %s ve y(0) = %d başlangıç koşuluyla y(%d) kaçtır?" % (poly([2 * a, b]), c, t), ans,
            [ans - c, 2 * a * t + b, ans + a, ans + t, a * t + b * t + c],
            'y = %s; y(%d) = %d.' % (poly([a, b, c]), t, ans))


def im_wronskian(r):
    a, b = r.randint(-6, 6), r.randint(-6, 6)
    if a == b:
        return None
    ans = b - a
    return ('y₁ = e^(%dx) ve y₂ = e^(%dx) fonksiyonlarının Wronskiyeni W(y₁, y₂) nin x = 0 daki değeri kaçtır?' % (a, b), ans,
            [a - b, a + b, a * b, 1, ans + 1],
            'W = y₁y₂′ − y₁′y₂ = (%d − %d)e^((%d)x); x = 0 da %d.' % (b, a, a + b, ans))


def im_comb(r):
    n = r.randint(5, 16)
    k = r.randint(2, min(6, n - 1))
    ask = r.choice(['C', 'P'])
    if ask == 'C':
        ans = math.comb(n, k)
        return ('%d kişilik bir gruptan %d kişilik kaç farklı komisyon oluşturulabilir?' % (n, k), ans,
                [math.perm(n, k), math.comb(n, k - 1), ans + n, n * k, math.comb(n - 1, k)],
                'C(%d, %d) = %d.' % (n, k, ans))
    ans = math.perm(n, k)
    return ('%d yarışmacının katıldığı bir yarışmada ilk %d sıra kaç farklı biçimde belirlenebilir?' % (n, k), ans,
            [math.comb(n, k), n ** k if n ** k < 10 ** 7 else ans + 1, math.perm(n, k - 1), ans // 2, ans + n],
            'P(%d, %d) = %d!/%d! = %d.' % (n, k, n, n - k, ans))


def im_binom_prob(r):
    n = r.randint(3, 7)
    k = r.randint(0, n)
    num = math.comb(n, k)
    ans = Fr(num, 2 ** n)
    return ('Hilesiz bir para %d kez atılıyor. Tam %d kez yazı gelme olasılığı kaçtır?' % (n, k), ans,
            [Fr(1, 2 ** n), Fr(k, n) if k else Fr(1, n), Fr(num, 2 ** (n + 1)), Fr(1, n + 1), Fr(min(num + 1, 2 ** n), 2 ** n)],
            'C(%d, %d) / 2^%d = %d / %d = %s.' % (n, k, n, num, 2 ** n, fr(ans)))


def im_expect(r):
    vals = sorted(r.sample(range(1, 20), 3))
    ps = r.choice([(1, 1, 2), (1, 2, 1), (2, 1, 1), (1, 1, 1), (3, 1, 1), (1, 3, 1)])
    tot = sum(ps)
    ans = Fr(sum(v * p for v, p in zip(vals, ps)), tot)
    pstr = ', '.join('P(X = %d) = %s' % (v, fr(Fr(p, tot))) for v, p in zip(vals, ps))
    return ('Bir X rastgele değişkeni için %s olduğuna göre E(X) kaçtır?' % pstr, ans,
            [Fr(sum(vals), 3), ans + 1, ans - 1 if ans > 1 else ans + 2, Fr(vals[1]), ans * 2],
            'E(X) = Σ x·P(x) = %s.' % fr(ans))


def im_variance(r):
    m = r.randint(3, 15)
    devs = r.choice([(-2, 0, 2), (-1, 0, 1), (-3, 0, 3), (-2, -1, 1, 2), (-4, 0, 4), (-3, -1, 1, 3)])
    xs = [m + d for d in devs]
    ans = Fr(sum(d * d for d in devs), len(devs))
    return ('%s veri grubunun (kitle) varyansı kaçtır?' % ', '.join(map(str, xs)), ans,
            [Fr(sum(d * d for d in devs), len(devs) - 1), ans + 1, Fr(m), Fr(sum(abs(d) for d in devs), len(devs)), ans * 2],
            'Ortalama %d; kare sapmaların ortalaması %s.' % (m, fr(ans)))


T_IMAT = {
    'imat_analiz': [im_deriv, im_integral, im_limit, im_extremum],
    'imat_lineer_cebir': [im_det2, im_det3, im_matprod, im_eigen_tri],
    'imat_soyut_cebir': [im_powmod, im_inverse, im_phi, im_order],
    'imat_geometri': [im_point_line, im_circle_r, im_tri_area, im_dot],
    'imat_diferansiyel': [im_char_roots, im_separable, im_wronskian],
    'imat_olasilik_istatistik': [im_comb, im_binom_prob, im_expect, im_variance],
}


# ============================================================== fizik (eksik konular)

def fz_density(r):
    d = r.choice([Fr(1, 2), Fr(4, 5), 1, Fr(3, 2), 2, Fr(5, 2), 3, 4, 5, Fr(27, 10), Fr(78, 10), 8, 10])
    d = Fr(d)
    V = r.choice([10, 20, 25, 40, 50, 60, 80, 100, 120, 150, 200, 250, 300, 400, 500])
    m = d * V
    if m.denominator != 1:
        return None
    m = int(m)
    if r.random() < .5:
        return ('Kütlesi %d g, hacmi %d cm³ olan bir cismin özkütlesi kaç g/cm³ tür?' % (m, V), d,
                [d * 2, d + 1, Fr(V, m), d / 2, d + Fr(1, 2)],
                'd = m / V = %d / %d = %s g/cm³.' % (m, V, fr(d)))
    return ('Özkütlesi %s g/cm³ olan bir maddenin %d cm³ ünün kütlesi kaç gramdır?' % (fr(d), V), m,
            [V, m + V, m * 2, m // 2 if m % 2 == 0 else m + 3, m + 10],
            'm = d · V = %s · %d = %d g.' % (fr(d), V, m))


def fz_mix(r):
    d1, d2 = r.sample([1, 2, 3, 4, 5, 6, 8], 2)
    v1, v2 = r.randint(1, 9) * 10, r.randint(1, 9) * 10
    ans = Fr(d1 * v1 + d2 * v2, v1 + v2)
    return ('Özkütlesi %d g/cm³ olan sıvıdan %d cm³ ile özkütlesi %d g/cm³ olan sıvıdan %d cm³ karıştırılıyor. Karışımın özkütlesi kaç g/cm³ tür? (Hacim değişmiyor.)'
            % (d1, v1, d2, v2), ans,
            [Fr(d1 + d2, 2), ans + 1, Fr(d1 * v2 + d2 * v1, v1 + v2), ans + Fr(1, 2), Fr(max(d1, d2))],
            'd = (m₁ + m₂) / (V₁ + V₂) = (%d + %d) / %d = %s g/cm³.' % (d1 * v1, d2 * v2, v1 + v2, fr(ans)))


def fz_halflife(r):
    T = r.choice([2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 30])
    k = r.randint(1, 6)
    N0 = r.choice([64, 128, 160, 200, 240, 320, 400, 480, 640, 800, 960, 1280, 1600])
    if N0 % (2 ** k):
        return None
    ans = N0 // 2 ** k
    return ('Yarılanma süresi %d gün olan radyoaktif bir örneğin başlangıçta %d g ı vardır. %d gün sonra bozunmadan kalan kütle kaç gramdır?' % (T, N0, T * k), ans,
            [N0 // 2 ** (k - 1) if k > 1 else N0 - ans // 2, ans * 2 if k > 1 else ans + 10, N0 - ans, max(1, ans // 2), ans + T],
            '%d gün = %d yarılanma; %d / 2^%d = %d g.' % (T * k, k, N0, k, ans))


def fz_photo(r):
    W = r.choice([Fr(2), Fr(5, 2), Fr(3), Fr(7, 2), Fr(4), Fr(9, 2), Fr(5)])
    E = W + r.choice([Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4)])
    ans = E - W
    return ('Eşik enerjisi %s eV olan bir metal yüzeye enerjisi %s eV olan fotonlar düşürülüyor. Sökülen elektronların en büyük kinetik enerjisi kaç eV tur?' % (fr(W), fr(E)), ans,
            [E + W, E, W, ans + 1, ans + Fr(1, 2)],
            'Ek = E − W = %s − %s = %s eV.' % (fr(E), fr(W), fr(ans)))


def fz_photon_lambda(r):
    lam = r.choice([124, 155, 200, 248, 310, 400, 413, 496, 620, 1240])
    ans = Fr(1240, lam)
    return ('Dalga boyu %d nm olan bir fotonun enerjisi kaç eV tur? (hc = 1240 eV·nm)' % lam, ans,
            [Fr(lam, 1240) * 10, ans * 2, ans + 1, Fr(1240, lam * 2), ans + Fr(1, 2)],
            'E = hc / λ = 1240 / %d = %s eV.' % (lam, fr(ans)))


def fz_hydraulic(r):
    A1 = r.choice([2, 4, 5, 10, 20, 25])
    A2 = A1 * r.choice([5, 10, 20, 25, 40, 50])
    F1 = r.randint(2, 40) * 5
    ans = F1 * A2 // A1
    return ('Bir su cenderesinde küçük pistonun kesit alanı %d cm², büyük pistonun kesit alanı %d cm² dir. Küçük pistona %d N kuvvet uygulanırsa büyük piston kaç N luk yükü dengeler?' % (A1, A2, F1), ans,
            [F1 * A1 // A1 * A1, F1 + A2, ans // 2, ans * 2, F1 * (A2 - A1) // A1],
            'F₁/A₁ = F₂/A₂ → F₂ = %d · %d / %d = %d N.' % (F1, A2, A1, ans))


T_FIZ3 = {
    'fiz_madde_ozellik': [fz_density, fz_mix],
    'fiz_modern': [fz_halflife, fz_photo, fz_photon_lambda],
    'fiz_basinc_kaldirma': [fz_hydraulic],
}


# ============================================================== kimya (eksik konular)

# (sembol, Z, en yaygın izotopun kütle numarası)
ELEM = [('H', 1, 1), ('He', 2, 4), ('Li', 3, 7), ('Be', 4, 9), ('B', 5, 11), ('C', 6, 12), ('N', 7, 14), ('O', 8, 16),
        ('F', 9, 19), ('Ne', 10, 20), ('Na', 11, 23), ('Mg', 12, 24), ('Al', 13, 27), ('Si', 14, 28), ('P', 15, 31),
        ('S', 16, 32), ('Cl', 17, 35), ('Ar', 18, 40), ('K', 19, 39), ('Ca', 20, 40), ('Fe', 26, 56), ('Cu', 29, 63),
        ('Zn', 30, 64), ('Br', 35, 79), ('Ag', 47, 107), ('I', 53, 127), ('Ba', 56, 138)]


def kz_particles(r):
    sym, Z, A0 = r.choice(ELEM)
    A = A0 + r.choice([0, 0, 0, 1, 2, -1]) if Z > 1 else r.randint(1, 3)
    if A < Z or (Z > 1 and A - Z < Z - 1):
        return None
    q = r.choice([0, 0, 1, 2, -1, -2, 3])
    e = Z - q
    if e < 0:
        return None
    N = A - Z
    ion = sym + ('' if q == 0 else ((str(abs(q)) if abs(q) > 1 else '') + ('+' if q > 0 else '−')))
    ask = r.choice(['n', 'e'])
    if ask == 'n':
        return ('Kütle numarası %d, atom numarası %d olan %s taneciğinin nötron sayısı kaçtır?' % (A, Z, ion), N,
                [A, Z, A + Z, e, N + 1] if N > 0 else [A, Z, 3, 4, 5],
                'n = A − Z = %d − %d = %d.' % (A, Z, N))
    return ('Atom numarası %d olan %s %s elektron sayısı kaçtır?' % (Z, ion, 'atomunun' if q == 0 else 'iyonunun'), e,
            [Z, Z + q, A - Z if A - Z != e else Z + 5, e + 2, abs(e - 3) if e != 3 else 7],
            'Elektron sayısı = Z − yük = %d − (%d) = %d.' % (Z, q, e))


def kz_heat(r):
    dH = r.choice([-890, -572, -484, -393, -286, -242, -184, -92, 180, 52, 90, 178])
    n = r.choice([Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4), Fr(5)])
    q = abs(dH) * n
    if q.denominator != 1:
        return None
    word = 'açığa çıkan' if dH < 0 else 'alınan (soğurulan)'
    return ('Bir tepkimenin denklemine göre 1 mol tepkime için ΔH = %d kJ dür. Tepkime %s mol ölçeğinde gerçekleşirse %s ısı kaç kJ olur?' % (dH, fr(n), word), int(q),
            [abs(dH), int(q) * 2, int(q) + abs(dH), abs(dH) // 2 if abs(dH) % 2 == 0 else abs(dH) + 1, int(q) + 10],
            'Q = %d · %s = %d kJ.' % (abs(dH), fr(n), int(q)))


def kz_rate(r):
    m = r.choice([1, 2, 3])
    k = r.choice([2, 3, 4])
    ans = k ** m
    return ('Hız = k[A]^%d ifadesine uyan bir tepkimede, diğer koşullar sabitken [A] derişimi %d katına çıkarılırsa tepkime hızı kaç katına çıkar?' % (m, k), ans,
            [k, k * m, ans * k, ans + 1, m] if ans not in (k * m,) else [k, ans * k, ans + 1, m, ans + 2],
            'Hız ∝ [A]^%d → %d^%d = %d kat.' % (m, k, m, ans))


def kz_kc(r):
    a = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2)])
    b = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 4), Fr(1, 2), Fr(1), Fr(2)])
    c = r.choice([Fr(1, 10), Fr(1, 5), Fr(1, 2), Fr(1), Fr(2), Fr(4)])
    K = c / (a * b)
    if K.denominator != 1 and K.denominator > 20:
        return None
    return ('A(g) + B(g) ⇌ C(g) tepkimesi dengedeyken [A] = %s M, [B] = %s M, [C] = %s M dir. Kc kaçtır?' % (fr(a), fr(b), fr(c)), K,
            [a * b / c, c / (a + b), K * 2, K + 1, c],
            'Kc = [C] / ([A][B]) = %s / (%s · %s) = %s.' % (fr(c), fr(a), fr(b), fr(K)))


def kz_alkane(r):
    n = r.randint(1, 12)
    M = 12 * n + 2 * n + 2
    ask = r.choice(['M', 'n', 'H'])
    if ask == 'M':
        return ('Karbon sayısı %d olan düz zincirli alkanın (CₙH₂ₙ₊₂) mol kütlesi kaç g/mol dür? (C = 12, H = 1)' % n, M,
                [12 * n + 2 * n, 14 * n, M + 2, 12 * n + n, M + 14],
                'C%dH%d: 12·%d + %d = %d g/mol.' % (n, 2 * n + 2, n, 2 * n + 2, M))
    if ask == 'n':
        return ('Mol kütlesi %d g/mol olan bir alkanın (CₙH₂ₙ₊₂) bir molekülünde kaç karbon atomu vardır? (C = 12, H = 1)' % M, n,
                [n + 1, n + 2, 2 * n + 2, n - 1 if n > 1 else 3, M // 12],
                '14n + 2 = %d → n = %d.' % (M, n))
    return ('%d karbonlu bir alkanın bir molekülünde kaç hidrojen atomu bulunur?' % n, 2 * n + 2,
            [2 * n, 2 * n - 2 if n > 1 else 6, n + 2, 4 * n, 2 * n + 4],
            'Alkanlarda H sayısı 2n + 2 = %d.' % (2 * n + 2))


def kz_stoich(r):
    rx = r.choice([
        ('2H₂ + O₂ → 2H₂O', 'H₂', 2, 2, 'H₂O', 2, 18),
        ('N₂ + 3H₂ → 2NH₃', 'N₂', 28, 1, 'NH₃', 2, 17),
        ('C + O₂ → CO₂', 'C', 12, 1, 'CO₂', 1, 44),
        ('CH₄ + 2O₂ → CO₂ + 2H₂O', 'CH₄', 16, 1, 'H₂O', 2, 18),
        ('2Mg + O₂ → 2MgO', 'Mg', 24, 2, 'MgO', 2, 40),
        ('CaCO₃ → CaO + CO₂', 'CaCO₃', 100, 1, 'CO₂', 1, 44),
        ('2Na + Cl₂ → 2NaCl', 'Na', 23, 2, 'NaCl', 2, 58),
    ])
    eq, X, Mx, cx, Y, cy, My = rx
    nX = r.choice([Fr(1, 2), Fr(1), Fr(2), Fr(3), Fr(4), Fr(5), Fr(6)])
    m = Mx * nX
    if m.denominator != 1:
        return None
    nY = nX * cy / cx
    mY = nY * My
    if mY.denominator != 1:
        return None
    return ('%s tepkimesine göre %d g %s tamamen tepkimeye girdiğinde kaç gram %s oluşur? (%s = %d, %s = %d g/mol)' % (eq, int(m), X, Y, X, Mx, Y, My), int(mY),
            [int(m), My, int(mY) * 2, int(mY) + My, int(nX * My)],
            '%s mol %s → %s mol %s; %s · %d = %d g.' % (fr(nX), X, fr(nY), Y, fr(nY), My, int(mY)))


def kz_poh(r):
    n = r.randint(1, 13)
    if r.random() < .5:
        return ('25 °C de [OH⁻] = 10^−%d M olan bir çözeltinin pH değeri kaçtır?' % n, 14 - n,
                [n, 14 + n, 7, 14 - n + 1, abs(7 - n) or 2],
                'pOH = %d; pH = 14 − %d = %d.' % (n, n, 14 - n))
    return ('25 °C de [H⁺] = 10^−%d M olan bir çözeltinin pOH değeri kaçtır?' % n, 14 - n,
            [n, 14 + n, 7, 14 - n + 1, abs(7 - n) or 2],
            'pH = %d; pOH = 14 − %d = %d.' % (n, n, 14 - n))


def kz_acid_dilute(r):
    p = r.randint(1, 4)
    k = r.randint(1, 3)
    ans = p + k
    return ('pH değeri %d olan kuvvetli asit çözeltisi saf suyla 10^%d katına seyreltiliyor. Son çözeltinin pH değeri kaçtır? (25 °C)' % (p, k), ans,
            [p, p - k if p > k else p + 2 * k, p * 10, 7, ans + 1],
            '[H⁺] 10^%d kat azalır; pH = %d + %d = %d.' % (k, p, k, ans))


T_KIM3 = {
    'kim_atom_periyodik': [kz_particles],
    'kim_enerji_hiz_denge': [kz_heat, kz_rate, kz_kc],
    'kim_organik': [kz_alkane],
    'kim_tepkimeler_mol': [kz_stoich],
    'kim_asit_baz': [kz_poh, kz_acid_dilute],
}


# ============================================================== fen (LGS)

def fn_solid(r):
    w = r.randint(2, 60) * 10
    A = r.choice([2, 4, 5, 10, 20, 25, 50])
    if (w * 100) % A:
        return None
    P = Fr(w, A)
    name = r.choice(['tuğla', 'tahta blok', 'metal küp', 'kitap yığını', 'beton blok', 'kum torbası', 'koli'])
    return ('Ağırlığı %d N olan bir %s, yere %d m² lik yüzeyiyle oturmaktadır. Yere uyguladığı basınç kaç N/m² dir?' % (w, name, A), P,
            [w * A, P * 2, P + 10, Fr(A, w) * 100, w],
            'Basınç = Ağırlık / Yüzey alanı = %d / %d = %s N/m².' % (w, A, fr(P)))


def fn_liquid(r):
    d = r.choice([800, 1000, 1200, 1500])
    h = r.choice([Fr(1, 2), Fr(1), Fr(2), Fr(3), Fr(5), Fr(10), Fr(12), Fr(15)])
    sv = {800: 'zeytinyağı', 1000: 'su', 1200: 'tuzlu su', 1500: 'bal kıvamındaki şurup'}[d]
    P = d * 10 * h
    return ('Özkütlesi %d kg/m³ olan %s dolu bir depoda, sıvı yüzeyinden %s m derinlikteki bir noktaya etki eden sıvı basıncı kaç Pa dır? (g = 10 N/kg)' % (d, sv, fr(h)), P,
            [d * h, P * 2, P + 1000, d * 10, P / 2],
            'P = h · d · g = %s · %d · 10 = %s Pa.' % (fr(h), d, fr(P)))


def fn_lever(r):
    F1 = r.randint(2, 40) * 10
    d1 = r.randint(1, 9) * 10
    d2 = r.randint(1, 9) * 10
    if (F1 * d1) % d2 or d1 == d2:
        return None
    F2 = F1 * d1 // d2
    return ('Destek noktasına %d cm uzaklıktaki %d N luk yük, destek noktasının öbür tarafında %d cm uzaklıktan uygulanan kuvvetle dengeleniyor. Uygulanan kuvvet kaç N dur? (Çubuğun ağırlığı önemsiz.)' % (d1, F1, d2), F2,
            [F1, F1 * d2 // d1 if (F1 * d2) % d1 == 0 else F2 + 10, F2 * 2, F2 + 10, abs(F1 - F2) or 15],
            'Yük × yük kolu = kuvvet × kuvvet kolu → %d · %d = F · %d → F = %d N.' % (F1, d1, d2, F2))


def fn_pulley(r):
    n = r.choice([2, 4, 6])
    w = r.randint(2, 50) * 20
    ans = w // n
    return ('Sürtünmesiz ve ağırlıksız makaralardan oluşan bir palangada yük %d ipe eşit olarak dağılmaktadır. %d N luk yükü dengede tutmak için ipin serbest ucuna kaç N kuvvet uygulanmalıdır?' % (n, w), ans,
            [w, w // 2 if n != 2 else w // 4, ans * 2 if n != 2 else w // 3 + 1, ans + 10, w * n],
            'F = Yük / ip sayısı = %d / %d = %d N.' % (w, n, ans))


def fn_ohm(r):
    R = r.choice([2, 3, 4, 5, 6, 8, 10, 12, 15, 20])
    I = r.choice([Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(3), Fr(4)])
    V = R * I
    if V.denominator != 1:
        return None
    if r.random() < .5:
        return ('Direnci %d Ω olan bir lambanın uçları arasındaki potansiyel fark %d V tur. Lambadan geçen akım kaç A dir?' % (R, int(V)), I,
                [V * R, Fr(R, int(V)), I * 2, I + 1, I + Fr(1, 2)],
                'I = V / R = %d / %d = %s A.' % (int(V), R, fr(I)))
    return ('Direnci %d Ω olan bir rezistanstan %s A akım geçmektedir. Rezistansın uçları arasındaki potansiyel fark kaç V tur?' % (R, fr(I)), int(V),
            [R, int(V) * 2, R + int(I) if I.denominator == 1 else R + 1, int(V) + 2, int(V) + R],
            'V = I · R = %s · %d = %d V.' % (fr(I), R, int(V)))


def fn_series(r):
    Rs = [r.choice([1, 2, 3, 4, 5, 6, 8, 10]) for _ in range(r.choice([2, 3]))]
    Rt = sum(Rs)
    V = Rt * r.choice([1, 2, 3])
    I = Fr(V, Rt)
    return ('%s Ω luk dirençler seri bağlanarak %d V luk bir üretecin uçlarına bağlanıyor. Devreden geçen akım kaç A dir? (Üretecin iç direnci önemsiz.)' % (', '.join(map(str, Rs)), V), I,
            [Fr(V, Rs[0]), I * 2, I + 1, Fr(Rt, V), I + Fr(1, 2)],
            'Eşdeğer direnç %d Ω; I = %d / %d = %s A.' % (Rt, V, Rt, fr(I)))


def fn_energy(r):
    P = r.choice([100, 200, 500, 1000, 1500, 2000, 2500])
    h = r.choice([Fr(1, 2), Fr(1), Fr(2), Fr(3), Fr(4), Fr(5), Fr(6), Fr(8)])
    kwh = Fr(P, 1000) * h
    dev = r.choice(['ütü', 'elektrikli ısıtıcı', 'çamaşır makinesi', 'buzdolabı', 'su ısıtıcısı', 'televizyon', 'saç kurutma makinesi'])
    return ('Gücü %d W olan bir %s %s saat çalıştırılıyor. Harcanan elektrik enerjisi kaç kWh tir?' % (P, dev, fr(h)), kwh,
            [Fr(P) * h, kwh * 2, kwh + 1, Fr(P, 1000), kwh / 2],
            'E = P · t = %s kW · %s h = %s kWh.' % (fr(Fr(P, 1000)), fr(h), fr(kwh)))


T_FEN = {
    'fen_basinc': [fn_solid, fn_liquid],
    'fen_basit_makineler': [fn_lever, fn_pulley],
    'fen_elektrik': [fn_ohm, fn_series, fn_energy],
}
