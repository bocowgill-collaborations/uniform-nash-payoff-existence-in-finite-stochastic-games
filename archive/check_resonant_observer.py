"""Check complete periodic observer polygons in two rational ten-player games."""
from fractions import Fraction
from itertools import combinations
from math import gcd

from check_observer_witness import clock_entry


def clock_stock(base, exponent, tick):
    label = (tick // exponent) % 3
    scale = base ** (tick % exponent)
    return [(0, base**exponent - scale, scale - 1)[(i - label) % 3]
            for i in range(3)]


def check_polygon(base, m, n):
    assert gcd(m, n) == 1
    period = 3*m*n
    boundaries = sorted(set(range(0, period + 1, m))
                        | set(range(0, period + 1, n)))
    pieces = []
    for start, end in zip(boundaries, boundaries[1:]):
        i, j = (start // m) % 3, (start // n) % 3
        receipt = [clock_entry(base**m, k, i) + clock_entry(base**n, l, j)
                   for k in range(3) for l in range(3)]
        receipt.append(1 + int((i, j) == (0, 0)))
        pieces.append((start, end, 3*i + j, receipt))

    observer = sum((base**(-start) - base**(-end)) * receipt[-1]
                   for start, end, _, receipt in pieces) / (1 - base**(-period))
    vertices = []
    for tick, end, active, receipt in pieces:
        x = clock_stock(base, m, tick)
        y = clock_stock(base, n, tick)
        vertex = [a + b for a in x for b in y] + [observer]
        assert min(vertex) >= 0 and vertex[active] == 0
        vertices.append(vertex)
        scale = base**(end - tick)
        observer = scale * observer + (1 - scale) * receipt[-1]

    assert observer == vertices[0][-1]
    assert len({tuple(point) for point in vertices}) == 3*(m + n - 1)
    for k, (start, end, active, receipt) in enumerate(pieces):
        left, middle = vertices[k-1], vertices[k]
        right = vertices[(k + 1) % len(vertices)]
        assert right[active] == 0
        scale = base**(end - start)
        assert right == [scale*v + (1 - scale)*a for v, a in zip(middle, receipt)]
        incoming = [v - u for u, v in zip(left, middle)]
        outgoing = [w - v for v, w in zip(middle, right)]
        assert any(incoming[i]*outgoing[j] != incoming[j]*outgoing[i]
                   for i, j in combinations(range(10), 2))
    print(f"g={base**m}, h={base**n}: {len(vertices)} exact edges; "
          f"initial observer stock {vertices[0][-1]}")


if __name__ == "__main__":
    check_polygon(Fraction(2), 1, 2)
    check_polygon(Fraction(3, 2), 2, 3)
