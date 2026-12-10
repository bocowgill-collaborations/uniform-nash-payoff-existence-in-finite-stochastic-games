"""Exact algebra for oriented-triple-calendar.md. Requires Python 3 and SymPy."""

from math import comb

from sympy import Poly, Rational, resultant, symbols


x, z = symbols("x z")
S = (1 + x) * (1 + z)
Y = 39 * z * S + S - 1
J = (11 - 9 * z) * S
T = J + Y
N = 11 * (x + z) * (1 + x) * T - x * J - Y
W = 11 * (x + z) * (1 + x) * T - 40 * x * J + 10 * (1 - x) * Y
V = Poly(
    S * W * T**2 * (1 + z)
    - J**2 * (T * (1 + z) - J)
    + J**2 * T * (1 + z) * (10 * x + 10 * z - x * z)
    - 10 * J * Y * T * (1 + z) * (4 + x + z + x * z),
    x, z,
)


def axis(degree, low, high, denominator):
    """Coefficients after mapping a positive variable to the rational interval."""
    rows = []
    for power in range(degree + 1):
        row = []
        for target in range(degree + 1):
            total = sum(
                comb(power, r) * low**(power - r) * high**r
                * comb(degree - power, target - r)
                for r in range(max(0, target - degree + power), min(power, target) + 1)
            )
            row.append(denominator**(degree - power) * total)
        rows.append(row)
    return rows


def positive_on_box(expr, x_interval, z_interval):
    p = Poly(expr, x, z)
    nx, nz = p.degree_list()
    xs = axis(nx, *x_interval)
    zs = axis(nz, *z_interval)
    coefficients = [
        sum(a * xs[i][u] * zs[j][v] for (i, j), a in p.terms())
        for u in range(nx + 1) for v in range(nz + 1)
    ]
    assert min(coefficients) > 0
    return min(coefficients)


domain = (9, 16, 20)
left, right = (9, 9, 20), (4, 4, 5)
checks = [
    (-V, domain, (1, 1, 5)),
    (V, domain, (13, 13, 50)),
    (V.diff(z), domain, (10, 13, 50)),
    (-V, left, (251, 251, 1000)),
    (V, left, (252, 252, 1000)),
    (43*x*Y - N, left, (251, 252, 1000)),
    (-V, right, (212, 212, 1000)),
    (V, right, (214, 214, 1000)),
    (N - 48*x*Y, right, (212, 214, 1000)),
]
print("Nine strictly positive coefficient minima")
for expr, x_interval, z_interval in checks:
    print(positive_on_box(expr, x_interval, z_interval))

R = Poly(resultant(V.as_expr(), N - 42*x*Y, z), x).primitive()[1]
while R.eval(0) == 0:
    R = R.exquo(Poly(x, x))
assert R.degree() == 33
assert R.eval(Rational(42, 11)) != 0
assert R.count_roots(0, Rational(42, 11)) == 0
print("At H=21/5 the reduced resultant has degree 33 and zero relevant roots.")
