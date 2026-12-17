#!/usr/bin/env python3
"""Integer interval certificate for a rotating equilibrium of the repaired four-core.

Run with Python 3.10 or later, standard library only. See
docs/uniform-subgame-perfection-guard-rotation.md for the proof using this certificate.
"""

from dataclasses import dataclass
from fractions import Fraction
from math import isqrt


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


# The word is in backward order. T = D,A,B active. A dot = A,B active.
WORD = "T.TT.T.TTT.T.T.T.TTT.T.TTT.T.T.T.T.TTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTT".ljust(233, ".")
CENTER = (
    (
        "-0.797168482752640795068241441202695015379313710151539054455630616199296139108658873"
        "133069089183087990844256685996738930054727317243363828674095454459658360138464047265"
        "645603912399359812019675347115839351711843858581199023033570784640781792465880611184"
        "9384268276918027600415961174547655486577389657791573197386512"
    ),
    (
        "1.3445407360608168658551974462718109783986880739710304072365594206100887209549614298"
        "902478501679971144394815623038563810158749212520699563360403160642422547504444250829"
        "987261578870271277381805868052156642487214592863758770937752383112810001711255246917"
        "14891301245567854883149416524645488210097457383659314495045E-9"
    ),
    (
        "0.2353813426617384919973331393108406702584428937398037519243934193499843463813672047"
        "453393201989591302663203673784661763253469957583101866147799797477526069919622799544"
        "153209757096793391574779885887120508923040321759731618874768138745870857124055826116"
        "875299601243480443124030492764709718493849078414210826084181"
    ),
    (
        "3.1645136010142759877141913445045259116515443890475773596062576089472449776837409734"
        "692602644105297202063985016931714483128995781975351484427734161092889020251123303230"
        "077715027615407984994963771412028975437506072700293623623080807378676595185573223778"
        "46860807827083316790067070207308105661977342537181300730176"
    ),
)
UNIT = 10**380
RADIUS = UNIT // 10**185
DIM = 4


@dataclass(frozen=True, slots=True)
class Interval:
    """The closed interval [low / UNIT, high / UNIT]."""

    low: int
    high: int

    @classmethod
    def point(cls, value):
        scaled = Fraction(value) * UNIT
        require(scaled.denominator == 1, "inexact input point")
        return cls(scaled.numerator, scaled.numerator)

    def __neg__(self):
        return Interval(-self.high, -self.low)

    def __add__(self, other):
        if isinstance(other, int):
            return Interval(self.low + other * UNIT, self.high + other * UNIT)
        return Interval(self.low + other.low, self.high + other.high)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, other):
        if isinstance(other, int):
            x, y = self.low * other, self.high * other
            return Interval(min(x, y), max(x, y))
        corners = (self.low * other.low, self.low * other.high,
                   self.high * other.low, self.high * other.high)
        return Interval(min(corners) // UNIT, -((-max(corners)) // UNIT))

    __rmul__ = __mul__

    def __truediv__(self, other):
        require(other.low > 0, "denominator not certified positive")
        low_den = other.high if self.low >= 0 else other.low
        high_den = other.low if self.high >= 0 else other.high
        return Interval((self.low * UNIT) // low_den, -((-self.high * UNIT) // high_den))

    def sqrt(self):
        require(self.low > 0, "radicand not certified positive")
        return Interval(isqrt(self.low * UNIT), isqrt(self.high * UNIT) + 1)

    def magnitude(self):
        return max(abs(self.low), abs(self.high))


ZERO = Interval.point(0)
ONE = Interval.point(1)


@dataclass(frozen=True, slots=True)
class Jet:
    """Enclosures of a real function and its four first partial derivatives."""

    value: Interval
    grad: tuple

    def __neg__(self):
        return Jet(-self.value, tuple(-x for x in self.grad))

    def __add__(self, other):
        if isinstance(other, int):
            return Jet(self.value + other, self.grad)
        return Jet(self.value + other.value,
                   tuple(x + y for x, y in zip(self.grad, other.grad)))

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, other):
        if isinstance(other, int):
            return Jet(self.value * other, tuple(x * other for x in self.grad))
        grad = tuple(x * other.value + self.value * y for x, y in zip(self.grad, other.grad))
        return Jet(self.value * other.value, grad)

    __rmul__ = __mul__

    def __truediv__(self, other):
        quotient = self.value / other.value
        grad = tuple((x - quotient * y) / other.value for x, y in zip(self.grad, other.grad))
        return Jet(quotient, grad)

    def sqrt(self):
        root = self.value.sqrt()
        return Jet(root, tuple(x / (2 * root) for x in self.grad))


def hazards(w, symbol):
    """Solve the mixing equations at timeout w in order D,A,B,C."""
    w_d, w_a, w_b, _ = w
    if symbol == ".":
        return 0 * w_d, w_b / (10 + w_b), -w_a / (30 - w_a)

    require(symbol == "T", "unknown symbol")
    x = -w_d
    f0 = 10 * x * (10 + w_a) - 30 * w_a * (30 + x) - 300 * w_b
    f1 = (-10 * (x * w_a + (x + 30) * (10 + w_a))
          - 30 * ((30 - w_a) * (30 + x) - w_a * x) + 600 * w_b)
    f2 = 10 * (x + 30) * w_a + 30 * x * (30 - w_a) + 900 * w_b
    c = 2 * f0 / (-f1 + (f1 * f1 - 4 * f2 * f0).sqrt())
    a = (x - (x + 30) * c) / (30 + x - x * c)
    d = (w_a + (30 - w_a) * c) / (10 + w_a - w_a * c)
    return d, a, c


def evaluate(x):
    """Return F(x) = left rotation of the composed output minus x."""
    w = x
    stages = []
    for t, symbol in enumerate(WORD):
        d, a, c = hazards(w, symbol)
        survival = (1 - d) * (1 - a) * (1 - c)
        collision = a * c + d * (a + c - 2 * a * c)
        if isinstance(d, Jet):
            for hazard in [a, c] + ([d] if symbol == "T" else []):
                require(0 < hazard.value.low and hazard.value.high < UNIT, f"hazard at {t}")
            if symbol == ".":
                require((survival * w[0] + 30 * (a + c)).value.low > 0, f"D at {t}")
            require((survival * w[3] - 10 * c + 30 * (a + d)).value.low > 0, f"C at {t}")
            stages.append((survival.value, collision.value))
        y_d = (-31 * a - 26 * c if symbol == "T" else -a + 4 * c + survival * w[0])
        w = [
            y_d + 3597 * a * c,
            9 * d - 31 * c + 3602 * d * c,
            9 * a - 26 * d + 3597 * a * d,
            survival * w[3] - d * (1 - a) * (1 - c) + 4 * a * (1 - d) * (1 - c)
            - c * (1 - a) * (1 - d) + 3600 * collision,
        ]
    return [v - u for v, u in zip(w[1:] + w[:1], x)], stages


def midpoint_inverse(jacobian):
    """Invert the exact rational midpoint matrix by row operations."""
    rows = []
    for i, row in enumerate(jacobian):
        entries = [Fraction(x.low + x.high, 2 * UNIT) for x in row]
        rows.append(entries + [Fraction(int(i == j)) for j in range(DIM)])
    for i in range(DIM):
        pivot_row = max(range(i, DIM), key=lambda j: abs(rows[j][i]))
        rows[i], rows[pivot_row] = rows[pivot_row], rows[i]
        pivot = rows[i][i]
        require(pivot != 0, "singular midpoint")
        rows[i] = [a / pivot for a in rows[i]]
        for j in range(DIM):
            if j != i:
                factor = rows[j][i]
                rows[j] = [a - factor * b for a, b in zip(rows[j], rows[i])]
    return [row[DIM:] for row in rows]


def enclosure(q):
    """Outward rounding of an exact rational."""
    num, den = q.numerator * UNIT, q.denominator
    return Interval(num // den, -((-num) // den))


def dot(row, col):
    return sum((x * y for x, y in zip(row, col)), ZERO)


def verify_root():
    require(len(WORD) == 233 and len(CENTER) == DIM, "bad input dimensions")
    center = [Interval.point(t) for t in CENTER]
    residual, _ = evaluate(center)
    box = [Jet(Interval(c.low - RADIUS, c.high + RADIUS),
               tuple(ONE if i == j else ZERO for j in range(DIM)))
           for i, c in enumerate(center)]
    image, stages = evaluate(box)
    jacobian = [f.grad for f in image]
    inverse = midpoint_inverse(jacobian)
    for i, exact_row in enumerate(inverse):
        row = [enclosure(q) for q in exact_row]
        require(2 * dot(row, residual).magnitude() < RADIUS, f"residual row {i}")
        row_sum = 0
        for j, column in enumerate(zip(*jacobian)):
            row_sum += (int(i == j) - dot(row, column)).magnitude()
        require(2 * row_sum < UNIT, f"Jacobian row {i}")
    print("Rotated return certified on a box of radius 10^-185.")
    return stages


def verify_guard(stages):
    """Compute K by the scalar periodic equation and compare with immediate Quit."""
    base, slope = ZERO, ONE
    for survival, collision in stages:
        base = collision + survival * base
        slope = survival * slope
    k = base / (1 - slope)
    for t, (survival, collision) in enumerate(stages):
        k = collision + survival * k
        h = 1 - survival
        require((640 * h - 1).low > 0, f"core hazard at {t}")
        require((1 + 258 * h - 3601 * k).low > 0, f"guard incentive at {t}")
    print("All support, incentive and hazard inequalities passed for 233 steps.")
    print("Four rotations give period 932. The guard may wait for all L >= 258.")


if __name__ == "__main__":
    verify_guard(verify_root())
