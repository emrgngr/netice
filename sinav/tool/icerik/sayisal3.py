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


# ============================================================== sayısal mantık (KPSS)

def sm_arith_seq(r):
    a, d = r.randint(-20, 40), r.choice([x for x in range(-9, 13) if x])
    n = r.randint(5, 6)
    seq = [a + d * i for i in range(n)]
    k = r.randint(n + 1, n + 8)
    ans = a + d * (k - 1)
    return ('%s, ... biçiminde devam eden sayı dizisinin %d. terimi kaçtır?' % (', '.join(map(str, seq)), k), ans,
            [ans + d, ans - d, a + d * k, ans + 1, a * k],
            'Ortak fark %d; a_%d = %d + (%d − 1)·%d = %d.' % (d, k, a, k, d, ans))


def sm_geo_seq(r):
    a, q = r.randint(1, 9), r.choice([2, 3, -2])
    n = 4
    seq = [a * q ** i for i in range(n)]
    ans = a * q ** n
    return ('%s, ? dizisinde soru işareti yerine hangi sayı gelmelidir?' % ', '.join(map(str, seq)), ans,
            [seq[-1] + (seq[-1] - seq[-2]), ans * q, -ans, ans + a, ans // q if q != -2 else ans + 4],
            'Her terim bir öncekinin %d katı; %d · %d = %d.' % (q, seq[-1], q, ans))


def sm_second_diff(r):
    a, b, c = r.randint(1, 3), r.randint(-5, 8), r.randint(-10, 10)
    f = lambda n: a * n * n + b * n + c  # noqa: E731
    seq = [f(n) for n in range(1, 6)]
    ans = f(6)
    return ('%s, ? dizisinde ardışık terimler arasındaki farklar düzenli artmaktadır. Soru işareti yerine hangi sayı gelmelidir?' % ', '.join(map(str, seq)), ans,
            [2 * seq[-1] - seq[-2], ans + 2 * a, ans - 2 * a, ans + 1, seq[-1] + 2 * a],
            'Farklar %s; bir sonraki fark %d, sonuç %d.' % (', '.join(str(seq[i + 1] - seq[i]) for i in range(4)), ans - seq[-1], ans))


def sm_op(r):
    p, q, s = r.randint(2, 5), r.randint(2, 5), r.randint(-6, 6)
    x, y = r.randint(1, 9), r.randint(1, 9)
    form = r.choice(['lin', 'mix'])
    if form == 'lin':
        f = lambda a, b: p * a + q * b + s  # noqa: E731
        rule = 'a ★ b = %da + %db %s' % (p, q, ('+ %d' % s) if s > 0 else ('− %d' % -s) if s < 0 else '')
        rule = rule.rstrip()
    else:
        f = lambda a, b: a * b + p * a - q  # noqa: E731
        rule = 'a ★ b = a·b + %da − %d' % (p, q)
    z = r.randint(1, 6)
    ans = f(f(x, y), z)
    return ('Gerçel sayılar kümesinde %s işlemi tanımlanıyor. (%d ★ %d) ★ %d işleminin sonucu kaçtır?' % (rule, x, y, z), ans,
            [f(x, f(y, z)) if f(x, f(y, z)) != ans else ans + 3, f(x, y), ans + p, ans - q, ans + 1],
            '%d ★ %d = %d; %d ★ %d = %d.' % (x, y, f(x, y), f(x, y), z, ans))


AYLAR = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran']


def sm_table(r):
    n = r.choice([4, 5, 6])
    shop = r.choice(['bir kırtasiyenin', 'bir fırının', 'bir kitapçının', 'bir ilçe kütüphanesinin', 'bir spor salonunun'])
    unit = {'bir kırtasiyenin': 'defter sattığı', 'bir fırının': 'ekmek sattığı', 'bir kitapçının': 'kitap sattığı',
            'bir ilçe kütüphanesinin': 'kitap ödünç verdiği', 'bir spor salonunun': 'yeni üye kaydettiği'}[shop]
    vals = [r.randint(2, 40) * 10 for _ in range(n)]
    tbl = '; '.join('%s: %d' % (AYLAR[i], v) for i, v in enumerate(vals))
    ask = r.choice(['ort', 'fark', 'yuzde'])
    if ask == 'ort':
        tot = sum(vals)
        if tot % n:
            return None
        ans = tot // n
        return ('Aşağıda %s aylara göre %s sayılar verilmiştir.\n%s\nBu %d ayın aylık ortalaması kaçtır?' % (shop, unit, tbl, n), ans,
                [tot, ans + 10, ans - 10, max(vals), sorted(vals)[n // 2]],
                'Toplam %d; %d / %d = %d.' % (tot, tot, n, ans))
    if ask == 'fark':
        ans = max(vals) - min(vals)
        if ans == 0:
            return None
        return ('Aşağıda %s aylara göre %s sayılar verilmiştir.\n%s\nEn yüksek ve en düşük ay arasındaki fark kaçtır?' % (shop, unit, tbl), ans,
                [max(vals), min(vals), ans + 10, ans - 10 if ans > 10 else ans + 20, sum(vals) // n],
                'En yüksek %d, en düşük %d; fark %d.' % (max(vals), min(vals), ans))
    i, j = r.sample(range(n), 2)
    a, b = vals[i], vals[j]
    ch = Fr(b - a, a) * 100
    if ch.denominator != 1 or a == b:
        return None
    ans = int(ch)
    return ('Aşağıda %s aylara göre %s sayılar verilmiştir.\n%s\n%s ayından %s ayına değişim yüzde kaçtır? (Azalış eksi işaretlidir.)' % (shop, unit, tbl, AYLAR[i], AYLAR[j]), ans,
            [b - a, -ans, ans + 10, ans - 10, int(Fr(b - a, b) * 100) if (Fr(b - a, b) * 100).denominator == 1 else ans + 5],
            '(%d − %d) / %d · 100 = %d.' % (b, a, a, ans))


T_SAYISAL_MANTIK = [sm_arith_seq, sm_geo_seq, sm_second_diff, sm_op, sm_table]


# ============================================================== coğrafya hesapları

def cg_local_time(r):
    a, b = r.sample(range(26, 45), 2)
    h = r.randint(6, 18)
    m = r.choice([0, 10, 20, 30, 40, 50])
    diff = (b - a) * 4
    tot = h * 60 + m + diff
    ans = '%02d.%02d' % (tot // 60, tot % 60)
    wrong = ['%02d.%02d' % ((h * 60 + m - diff) // 60, (h * 60 + m - diff) % 60),
             '%02d.%02d' % ((h * 60 + m + diff // 2) // 60, (h * 60 + m + diff // 2) % 60),
             '%02d.%02d' % ((h * 60 + m + diff + 60) // 60, (h * 60 + m + diff + 60) % 60),
             '%02d.%02d' % ((h * 60 + m + diff * 2) // 60, (h * 60 + m + diff * 2) % 60),
             '%02d.%02d' % ((h * 60 + m + abs(b - a)) // 60, (h * 60 + m + abs(b - a)) % 60)]
    return ('%d° Doğu boylamındaki bir yerde yerel saat %02d.%02d iken %d° Doğu boylamındaki bir yerde yerel saat kaçtır?' % (a, h, m, b), sopts(r, ans, wrong),
            None, 'Her 1° boylam farkı 4 dakikadır; %d° fark %d dakika. Doğuya gidildikçe saat ileridir: %s.' % (abs(b - a), abs(diff), ans))


def cg_scale(r):
    s = r.choice([25000, 50000, 100000, 200000, 250000, 500000, 1000000, 2000000])
    cm = r.choice([Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4), Fr(5), Fr(6), Fr(8), Fr(10), Fr(12)])
    km = cm * s / 100000
    if r.random() < .5:
        return ('1/%d ölçekli bir haritada iki nokta arasındaki uzaklık %s cm dir. Bu iki nokta arasındaki gerçek uzaklık kaç km dir?' % (s, fr(cm)), km,
                [km * 10, km / 10, km * 2, cm * s / 1000, km + 1],
                'Gerçek uzaklık = %s · %d cm = %s km.' % (fr(cm), s, fr(km)))
    return ('Gerçekte %s km olan bir uzaklık, 1/%d ölçekli bir haritada kaç cm ile gösterilir?' % (fr(km), s), cm,
            [cm * 10, cm / 10, cm * 2, km, cm + 1],
            'Harita uzunluğu = %s km · 100000 / %d = %s cm.' % (fr(km), s, fr(cm)))


def cg_noon_angle(r):
    lat = r.randint(36, 42)
    day = r.choice([('21 Mart', 0), ('23 Eylül', 0), ('21 Haziran', Fr(47, 2)), ('21 Aralık', Fr(-47, 2))])
    ans = 90 - abs(lat - day[1])
    ans = Fr(ans)
    return ('%d° Kuzey enleminde bulunan bir yerde %s tarihinde öğle vakti Güneş ışınlarının yere düşme açısı kaç derecedir? (Dönencelerin enlemi 23°30′ = 23,5° alınacaktır.)' % (lat, day[0]), ans,
            [Fr(90 - lat), Fr(lat), ans + Fr(47, 2), ans - Fr(47, 2) if ans > 24 else ans + 10, Fr(180) - ans],
            'Açı = 90° − |enlem − Güneşin dik geldiği enlem| = 90 − |%d − (%s)| = %s°.' % (lat, fr(day[1]), fr(ans)))


ILLER = ['Batıkent', 'Yeşilova', 'Karaçam', 'Akpınar', 'Dereköy', 'Gökçeada', 'Taşlıca', 'Ulupınar', 'Kızılırmak ilçesi', 'Sarıyurt']


def cg_density(r):
    il = r.choice(ILLER)
    A = r.choice([500, 800, 1000, 1200, 1500, 2000, 2500, 4000, 5000, 8000])
    d = r.randint(5, 300)
    N = A * d
    return ('Yüz ölçümü %d km² ve nüfusu %d olan kurgusal %s yöresinin aritmetik nüfus yoğunluğu kaç kişi/km² dir?' % (A, N, il), d,
            [d * 10, d + 10, d - 5 if d > 5 else d + 20, N // 1000, d * 2],
            'Nüfus / yüz ölçümü = %d / %d = %d kişi/km².' % (N, A, d))


def cg_growth(r):
    P0 = r.choice([100000, 200000, 250000, 400000, 500000, 800000, 1000000])
    rate = r.choice([5, 8, 10, 12, 15, 18, 20, 25, -5, -10])
    inc = P0 * rate // 1000
    ans = P0 + inc
    return ('Nüfusu %d olan bir yerleşmede yıllık nüfus artış hızı binde %d tür. Bir yıl sonra nüfus yaklaşık kaç olur?' % (P0, rate), ans,
            [P0 + P0 * rate // 100, P0 - inc, P0 + inc * 2, P0 + rate, ans + 1000],
            'Artış = %d · %d / 1000 = %d; yeni nüfus %d.' % (P0, rate, inc, ans))


T_COG_KONUM = [cg_local_time, cg_scale, cg_noon_angle]
T_COG_NUFUS = [cg_density, cg_growth]


# ============================================================== kalıtım

def bz_mono(r):
    traits = r.choice([('bezelyede tohum rengi', 'Y', 'sarı', 'yeşil'), ('bezelyede tohum şekli', 'D', 'düzgün', 'buruşuk'),
                       ('bezelyede çiçek rengi', 'M', 'mor', 'beyaz'), ('bezelyede boy', 'U', 'uzun', 'kısa'),
                       ('bir bitkide meyve rengi', 'K', 'kırmızı', 'sarı')])
    name, L, dom, rec = traits
    l = L.lower()
    g = {0: L + L, 1: L + l, 2: l + l}
    p1, p2 = r.choice([(1, 1), (1, 2), (0, 2), (1, 0), (0, 1)])
    def alle(x):
        return [g[x][0], g[x][1]]
    kids = [a + b for a in alle(p1) for b in alle(p2)]
    nrec = sum(1 for k in kids if k == l + l)
    ask = r.choice(['rec', 'dom'])
    if ask == 'rec':
        ans = Fr(nrec, 4)
        what = rec
    else:
        ans = Fr(4 - nrec, 4)
        what = dom
    return ('%s için %s karakteri baskındır (%s), %s çekiniktir (%s). %s × %s çaprazlamasında oluşacak bir bireyin %s fenotipli olma olasılığı kaçtır?'
            % (name.capitalize(), dom, L, rec, l, g[p1], g[p2], what), ans,
            [Fr(1, 4), Fr(1, 2), Fr(3, 4), Fr(1), Fr(0)],
            'Gamet birleşimleri: %s → %s fenotip olasılığı %s.' % (', '.join(kids), what, fr(ans)))


def bz_di(r):
    a = r.choice(['AaBb', 'AaBB', 'AABb', 'Aabb', 'aaBb'])
    b = r.choice(['AaBb', 'aabb', 'AaBb', 'Aabb', 'aaBb'])

    def p_rec(x, y, i):
        ga = x[2 * i:2 * i + 2]
        gb = y[2 * i:2 * i + 2]
        return Fr(sum(1 for u in ga for v in gb if u.islower() and v.islower()), 4)
    pa, pb = p_rec(a, b, 0), p_rec(a, b, 1)
    ask = r.choice(['aabb', 'A_B_', 'A_bb'])
    if ask == 'aabb':
        ans = pa * pb
        what = 'aabb genotipli'
    elif ask == 'A_B_':
        ans = (1 - pa) * (1 - pb)
        what = 'her iki baskın özelliği gösteren (A_B_)'
    else:
        ans = (1 - pa) * pb
        what = 'A_bb fenotipli'
    return ('Genler bağımsız kalıtılmaktadır. %s × %s çaprazlamasından oluşan bir bireyin %s olma olasılığı kaçtır?' % (a, b, what), ans,
            [Fr(1, 16), Fr(3, 16), Fr(9, 16), Fr(1, 4), Fr(1, 8), Fr(3, 8), Fr(1, 2), Fr(0)],
            'Her gen çifti ayrı hesaplanır: aa olasılığı %s, bb olasılığı %s; sonuç %s.' % (fr(pa), fr(pb), fr(ans)))


def bz_meiosis(r):
    n2 = r.choice([8, 12, 14, 16, 20, 24, 26, 30, 38, 40, 44, 46, 48, 52, 60, 78])
    cells = r.randint(1, 12)
    ask = r.choice(['gamet', 'krom', 'mitoz'])
    if ask == 'gamet':
        ans = cells * 4
        return ('2n = %d kromozomlu bir hayvanda %d ana hücre mayoz bölünme geçiriyor. Toplam kaç hücre oluşur?' % (n2, cells), ans,
                [cells * 2, cells * 8, ans + 4, n2 // 2, cells],
                'Her mayoz 4 hücre verir: %d · 4 = %d.' % (cells, ans))
    if ask == 'krom':
        ans = n2 // 2
        return ('Vücut hücrelerinde %d kromozom bulunan bir canlının mayozla oluşan üreme hücrelerinde kaç kromozom bulunur?' % n2, ans,
                [n2, n2 * 2, ans + 1, ans - 1, n2 // 4 if n2 % 4 == 0 else ans + 2],
                'Mayozla kromozom sayısı yarıya iner: %d / 2 = %d.' % (n2, ans))
    k = r.randint(2, 6)
    ans = 2 ** k
    return ('2n = %d kromozomlu bir hücre art arda %d kez mitoz bölünme geçiriyor. Oluşan hücre sayısı kaçtır?' % (n2, k), ans,
            [2 * k, ans * 2, ans // 2, n2, ans + 2],
            'Her mitozda hücre sayısı ikiye katlanır: 2^%d = %d.' % (k, ans))


T_KALITIM = [bz_mono, bz_di, bz_meiosis]


# --- DNA, protein sentezi, ekoloji -------------------------------------------------------------

def dna_bonds(r):
    a = r.randint(20, 400)
    g = r.randint(20, 400)
    n = 2 * (a + g)
    ask = r.choice(['g', 'h', 'h2'])
    if ask == 'g':
        return ('Çift zincirli bir DNA molekülünde toplam %d nükleotit vardır. Adenin nükleotit sayısı %d olduğuna göre guanin nükleotit sayısı kaçtır?' % (n, a), g,
                [a, n // 2, n - a, g * 2, g + a],
                'A = T = %d, G = C = (%d − 2·%d) / 2 = %d.' % (a, n, a, g))
    h = 2 * a + 3 * g
    if ask == 'h':
        return ('Çift zincirli bir DNA molekülünde %d adenin ve %d guanin nükleotiti bulunmaktadır. Bu molekülde toplam kaç zayıf hidrojen bağı vardır?' % (a, g), h,
                [2 * g + 3 * a, 2 * (a + g), 3 * (a + g), h // 2, h + 2],
                'A–T arasında 2, G–C arasında 3 hidrojen bağı: 2·%d + 3·%d = %d.' % (a, g, h))
    return ('Toplam %d nükleotitten oluşan çift zincirli bir DNA molekülünde %d hidrojen bağı bulunmaktadır. Bu molekülde kaç sitozin nükleotiti vardır?' % (n, h), g,
            [a, n // 2 - g + 1, h - n, g * 2, g + 2],
            'H = 2A + 3G ve A + G = %d ise G = H − 2(A + G) = %d − %d = %d; C = G.' % (n // 2, h, n, g))


def dna_percent(r):
    a = r.randint(5, 45)
    ask = r.choice(['g', 'pur', 'at'])
    if ask == 'g':
        return ('Çift zincirli bir DNA molekülündeki nükleotitlerin %%%d kadarı timin içermektedir. Bu molekülde guanin içeren nükleotitlerin oranı yüzde kaçtır?' % a, 50 - a,
                [a, 100 - a, 100 - 2 * a, 50 + a, 25],
                'T = A = %%%d, A + T = %%%d; G = C = (100 − %d) / 2 = %%%d.' % (a, 2 * a, 2 * a, 50 - a))
    if ask == 'pur':
        return ('Çift zincirli bir DNA molekülünde adenin oranı %%%d ise pürin bazlarının (A + G) toplam oranı yüzde kaçtır?' % a, 50,
                [a, 100 - a, 2 * a, 50 - a, 50 + a],
                'Çift zincirde pürin = pirimidin olduğundan A + G her zaman %50 dir.')
    return ('Çift zincirli bir DNA molekülünde sitozin oranı %%%d tir. Bu molekülde adenin ile timin oranlarının toplamı yüzde kaçtır?' % a, 100 - 2 * a,
            [50 - a, 2 * a, 100 - a, 50 + a, a],
            'G = C = %%%d, G + C = %%%d; A + T = 100 − %d = %%%d.' % (a, 2 * a, 2 * a, 100 - 2 * a))


def dna_replication(r):
    n = r.choice(range(200, 4001, 100))
    k = r.randint(1, 6)
    ask = r.choice(['mol', 'nuk', 'eski'])
    m = 2 ** k
    if ask == 'mol':
        return ('Bir DNA molekülü art arda %d kez eşlendiğinde toplam kaç DNA molekülü oluşur?' % k, m,
                [2 * k, m * 2, m // 2 if m > 2 else 3, m - 1, k + 1],
                'Her eşlenmede sayı ikiye katlanır: 2^%d = %d.' % (k, m))
    if ask == 'nuk':
        ans = n * (m - 1)
        return ('%d nükleotitli çift zincirli bir DNA molekülü art arda %d kez eşleniyor. Bu süreçte ortamdan kaç serbest nükleotit kullanılır?' % (n, k), ans,
                [n * m, n * k, n * (m - 2) if m > 2 else n * 3, ans // 2, n * (2 * m - 1)],
                'Oluşan %d molekülden birinin nükleotitleri zaten vardı: %d · (2^%d − 1) = %d.' % (m, n, k, ans))
    ans = m - 2
    return ('Yarı korunumlu eşlenmeye göre bir DNA molekülü %d kez eşleniyor. Oluşan moleküllerden kaç tanesi eski zincirlerden hiçbirini taşımaz?' % k, ans,
            [m, 2, m - 1, m // 2, ans + 3],
            '2^%d = %d molekülün 2 tanesi birer eski zincir taşır: %d − 2 = %d.' % (k, m, m, ans))


def dna_protein(r):
    aa = r.randint(20, 600)
    ask = r.choice(['aa', 'bag', 'dna', 'su'])
    mrna = 3 * (aa + 1)
    if ask == 'aa':
        return ('Başlangıç ve bitiş kodonu dahil %d nükleotitten oluşan bir mRNA bölgesinin şifresi çevrildiğinde kaç amino asitli bir polipeptit oluşur? (Bitiş kodonu amino asit şifrelemez.)' % mrna, aa,
                [aa + 1, mrna, aa - 1, mrna // 2, aa * 2],
                '%d / 3 = %d kodon; bitiş kodonu çıkarılınca %d amino asit.' % (mrna, aa + 1, aa))
    if ask == 'bag':
        return ('%d amino asitten oluşan tek zincirli bir polipeptitte kaç peptit bağı bulunur?' % aa, aa - 1,
                [aa, aa + 1, aa * 2, aa - 2, 3 * aa],
                'n amino asit arasında n − 1 peptit bağı: %d − 1 = %d.' % (aa, aa - 1))
    if ask == 'dna':
        ans = 6 * (aa + 1)
        return ('%d amino asitli bir polipeptidi şifreleyen gen bölgesi (bitiş kodonu dahil, intron yok) çift zincirli DNA olarak kaç nükleotit içerir?' % aa, ans,
                [3 * (aa + 1), 6 * aa, 3 * aa, ans + 6, 2 * aa],
                'mRNA: 3·(%d + 1) = %d nükleotit; DNA çift zincir: 2·%d = %d.' % (aa, mrna, mrna, ans))
    return ('%d amino asit dehidrasyon sentezi ile tek bir polipeptit zinciri oluşturuyor. Bu sırada kaç molekül su açığa çıkar?' % aa, aa - 1,
            [aa, aa + 1, aa // 2, 2 * (aa - 1), aa - 2],
            'Her peptit bağında 1 su çıkar: %d − 1 = %d.' % (aa, aa - 1))


def eco_energy(r):
    base = r.choice([1000, 2000, 5000, 10000, 20000, 25000, 40000, 50000, 80000, 100000, 200000, 500000, 1000000])
    lvl = r.randint(2, 4)
    pct = r.choice([10, 10, 10, 20])
    ans = Fr(base) * Fr(pct, 100) ** (lvl - 1)
    names = {2: 'birincil tüketicilere (2. trofik düzey)', 3: 'ikincil tüketicilere (3. trofik düzey)', 4: 'üçüncül tüketicilere (4. trofik düzey)'}
    return ('Bir besin zincirinde üreticilerin depoladığı enerji %d kJ dir. Her trofik düzeyden bir üst düzeye enerjinin %%%d kadarı aktarıldığına göre %s kaç kJ enerji ulaşır?'
            % (base, pct, names[lvl]), ans,
            [ans * 10, ans / 10, Fr(base) * Fr(pct, 100) * (lvl - 1), ans * 2, ans * 100],
            '%d · (%d/100)^%d = %s kJ.' % (base, pct, lvl - 1, fr(ans)))


T_DNA = [dna_bonds, dna_percent, dna_replication, dna_protein]
T_EKOLOJI = [eco_energy]


# --- Çarpanlara ayırma ve özdeşlikler ---------------------------------------------------------

def ca_diff_sq(r):
    a = r.randint(11, 199)
    b = r.randint(1, a - 1)
    ans = a * a - b * b
    return ('%d² − %d² işleminin sonucu kaçtır?' % (a, b), ans,
            [(a - b) ** 2, ans + 2 * b, ans - (a - b), (a + b) * (a - b + 1), ans + 10],
            'İki kare farkı: (%d − %d)(%d + %d) = %d · %d = %d.' % (a, b, a, b, a - b, a + b, ans))


def ca_sum_prod(r):
    x, y = r.randint(-12, 12), r.randint(-12, 12)
    if x == y or x == 0 or y == 0:
        return None
    s, p = x + y, x * y
    ask = r.choice(['kare', 'kup', 'fark'])
    sp = '(%d)' % p if p < 0 else str(p)
    ss = '(%d)' % s if s < 0 else str(s)
    if ask == 'kare':
        ans = s * s - 2 * p
        return ('x + y = %d ve x · y = %d olduğuna göre x² + y² ifadesinin değeri kaçtır?' % (s, p), ans,
                [s * s + 2 * p, s * s - p, s * s, ans + 4, ans - 4],
                'x² + y² = (x + y)² − 2xy = %s² − 2·%s = %d.' % (ss, sp, ans))
    if ask == 'kup':
        ans = s ** 3 - 3 * p * s
        return ('x + y = %d ve x · y = %d olduğuna göre x³ + y³ ifadesinin değeri kaçtır?' % (s, p), ans,
                [s ** 3 + 3 * p * s, s ** 3 - p * s, s ** 3, ans + 6, ans - 6],
                'x³ + y³ = (x + y)³ − 3xy(x + y) = %s³ − 3·%s·%s = %d.' % (ss, sp, ss, ans))
    ans = s * s - 4 * p
    return ('x + y = %d ve x · y = %d olduğuna göre (x − y)² ifadesinin değeri kaçtır?' % (s, p), ans,
            [s * s + 4 * p, s * s - 2 * p, s * s, ans + 4, abs(x - y)],
            '(x − y)² = (x + y)² − 4xy = %s² − 4·%s = %d.' % (ss, sp, ans))


def ca_trinomial(r):
    p, q = r.randint(-15, 15), r.randint(-15, 15)
    if p == 0 or q == 0 or p == q:
        return None
    b, c = p + q, p * q
    ask = r.choice(['sum', 'big'])

    def term(v, s):
        return '' if v == 0 else (' + %d%s' % (v, s) if v > 0 else ' − %d%s' % (-v, s))
    expr = 'x²' + term(b, 'x').replace(' 1x', ' x') + term(c, '')
    if ask == 'sum':
        return ('%s ifadesi (x + a)(x + b) biçiminde çarpanlarına ayrıldığında a² + b² kaçtır?' % expr, p * p + q * q,
                [b * b, (p - q) ** 2, p * p + q * q + 2, abs(c) * 2, b * b + 2 * abs(c)],
                '%s = (x %s %d)(x %s %d); a² + b² = %d + %d = %d.' % (expr, '+' if p > 0 else '−', abs(p), '+' if q > 0 else '−', abs(q), p * p, q * q, p * p + q * q))
    ans = max(-p, -q)
    return ('%s = 0 denkleminin büyük kökü kaçtır?' % expr, ans,
            [min(-p, -q), p, q, ans + 1, -ans],
            '%s = (x %s %d)(x %s %d) → kökler %d ve %d; büyük kök %d.' % (expr, '+' if p > 0 else '−', abs(p), '+' if q > 0 else '−', abs(q), -p, -q, ans))


def ca_inverse(r):
    k = r.randint(1, 15)
    sign = r.choice(['+', '−'])
    if sign == '+':
        ans = k * k - 2
        return ('x + 1/x = %d olduğuna göre x² + 1/x² ifadesinin değeri kaçtır?' % k, ans,
                [k * k + 2, k * k, k * k - 1, 2 * k, ans + 4],
                '(x + 1/x)² = x² + 2 + 1/x² → %d − 2 = %d.' % (k * k, ans))
    ans = k * k + 2
    return ('x − 1/x = %d olduğuna göre x² + 1/x² ifadesinin değeri kaçtır?' % k, ans,
            [k * k - 2, k * k, k * k + 1, 2 * k, ans + 4],
            '(x − 1/x)² = x² − 2 + 1/x² → %d + 2 = %d.' % (k * k, ans))


def ca_eval(r):
    a = r.randint(2, 40)
    b = r.randint(1, 40)
    ask = r.choice(['sq', 'mix'])
    if ask == 'sq':
        ans = (a + b) ** 2
        return ('a = %d ve b = %d için a² + 2ab + b² ifadesinin değeri kaçtır?' % (a, b), ans,
                [a * a + b * b, (a - b) ** 2, ans - a * b, ans + 2 * b, (a + b) * 2],
                'a² + 2ab + b² = (a + b)² = %d² = %d.' % (a + b, ans))
    ans = a * b * (a + b)
    return ('a = %d ve b = %d için a²b + ab² ifadesinin değeri kaçtır?' % (a, b), ans,
            [a * b * (a - b) if a != b else ans + 2, a * a * b, (a + b) ** 2, ans + a * b, a * b * 2],
            'a²b + ab² = ab(a + b) = %d · %d = %d.' % (a * b, a + b, ans))


T_CARPANLAR = [ca_diff_sq, ca_sum_prod, ca_trinomial, ca_inverse, ca_eval]


# --- İklim ve yer şekilleri hesapları --------------------------------------------------------

def ik_altitude(r):
    t0 = r.randint(8, 32)
    rate = r.choice([100, 200])
    h = r.choice(range(rate * 2, 4001, rate))
    drop = Fr(h, 200)  # her 200 m'de 1 °C
    if rate == 100:
        drop = Fr(h, 100) / 2  # her 100 m'de 0,5 °C
        rule = 'her 100 m yükseldikçe sıcaklık 0,5 °C'
        how = '%d / 100 · 0,5' % h
    else:
        rule = 'her 200 m yükseldikçe sıcaklık 1 °C'
        how = '%d / 200' % h
    ans = t0 - drop
    if ans.denominator != 1:
        return None
    return ('Deniz kıyısındaki bir istasyonda sıcaklık %d °C ölçülmüştür. Aynı anda %d m yükseklikteki bir dağ istasyonunda sıcaklık kaç °C olur? (Kabul: %s azalır.)'
            % (t0, h, rule), ans,
            [t0 - drop * 2, t0 + drop, t0 - drop / 2, ans + 1, ans - 1],
            'Sıcaklık farkı %s = %s °C; %d − %s = %s °C.' % (how, fr(drop), t0, fr(drop), fr(ans)))


def ik_range(r):
    tmax = r.randint(15, 34)
    tmin = r.randint(-18, 12)
    if tmin >= tmax:
        return None
    ans = tmax - tmin
    return ('Kurgusal bir istasyonda en sıcak ayın ortalaması %d °C, en soğuk ayın ortalaması %d °C dir. Bu istasyonun yıllık sıcaklık farkı kaç °C dir?'
            % (tmax, tmin), ans,
            [tmax + tmin, abs(tmax + tmin) + 2, ans + 2, ans - 2, tmax],
            'Yıllık fark = %d − (%d) = %d °C.' % (tmax, tmin, ans) if tmin < 0 else 'Yıllık fark = %d − %d = %d °C.' % (tmax, tmin, ans))


def ik_humidity(r):
    maxn = r.choice([10, 12, 15, 17, 20, 24, 25, 30, 40, 50])
    pct = r.choice([20, 30, 40, 50, 60, 70, 80, 90])
    mutlak = Fr(maxn * pct, 100)
    if r.random() < .5:
        return ('Kurgusal bir hava kütlesinde maksimum nem %d g/m³, mutlak nem %s g/m³ tür. Bu hava kütlesinin bağıl nemi yüzde kaçtır?' % (maxn, fr(mutlak)), pct,
                [100 - pct, pct // 2, min(100, pct + 10) if pct + 10 != pct else 5, maxn, pct - 5],
                'Bağıl nem = mutlak / maksimum · 100 = %s / %d · 100 = %%%d.' % (fr(mutlak), maxn, pct))
    return ('Maksimum nemi %d g/m³ olan bir hava kütlesinin bağıl nemi %%%d dir. Bu hava kütlesinin mutlak nemi kaç g/m³ tür?' % (maxn, pct), mutlak,
            [Fr(maxn), mutlak * 2, Fr(maxn) - mutlak, mutlak + 1, Fr(pct)],
            'Mutlak nem = %d · %d / 100 = %s g/m³.' % (maxn, pct, fr(mutlak)))


def ys_slope(r):
    s = r.choice([25000, 50000, 100000, 200000])
    cm = r.choice([Fr(1, 2), Fr(1), Fr(3, 2), Fr(2), Fr(5, 2), Fr(3), Fr(4), Fr(5)])
    dist_m = cm * s / 100
    pct = r.choice([1, 2, 4, 5, 8, 10, 12, 15, 20, 25])
    h = dist_m * pct / 100
    if h.denominator != 1:
        return None
    return ('1/%d ölçekli bir haritada A ve B noktaları arasındaki yatay uzaklık %s cm, iki nokta arasındaki yükselti farkı %s m dir. A ile B arasındaki ortalama eğim yüzde kaçtır?'
            % (s, fr(cm), fr(h)), pct,
            [pct * 10, pct * 2, max(1, pct // 2) if pct // 2 != pct else pct + 3, pct + 5, pct * 100],
            'Gerçek yatay uzaklık %s m; eğim = %s / %s · 100 = %%%d.' % (fr(dist_m), fr(h), fr(dist_m), pct))


def ys_contour(r):
    step = r.choice([10, 20, 25, 50, 100, 200])
    base = step * r.randint(0, 10)
    n = r.randint(2, 12)
    ans = base + n * step
    return ('Eş yükselti eğrileri arasındaki farkın %d m olduğu bir haritada, %d m lik eğriden itibaren tepeye doğru %d eğri daha sayılıyor. Son sayılan eğrinin yükseltisi kaç m dir?'
            % (step, base, n), ans,
            [base + (n - 1) * step, base + (n + 1) * step, n * step, ans + step // 2 if step >= 2 else ans + 1, base + n],
            '%d + %d · %d = %d m.' % (base, n, step, ans))


T_IKLIM = [ik_altitude, ik_range, ik_humidity]
T_YER = [ys_slope, ys_contour, cg_scale]
