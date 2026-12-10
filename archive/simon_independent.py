"""Independent interval-Newton verification. Run with SageMath's Python interpreter.

Only the six dyadic center coordinates and radius are read from the original
certificate. No original checker code or original result file is used.
"""
import json
import os
from functools import lru_cache
from itertools import combinations, permutations
from pathlib import Path

from sage.all import QQ, RealIntervalField


I = RealIntervalField(192)
N, K = 450, 12


def check(ok, message):
    if not ok:
        raise ArithmeticError(message)


class Node:
    """One scalar computation in a reverse differentiation tape."""

    def __init__(self, tape, val, parents=()):
        self.tape = tape
        self.val = val
        self.parents = parents
        self.index = len(tape)
        tape.append(self)

    def child(self, val, parents):
        return Node(self.tape, val, parents)

    def __add__(self, rhs):
        if isinstance(rhs, Node):
            return self.child(self.val + rhs.val, ((self, 1), (rhs, 1)))
        return self.child(self.val + rhs, ((self, 1),))

    __radd__ = __add__

    def __neg__(self):
        return self.child(-self.val, ((self, -1),))

    def __sub__(self, rhs):
        return self + (-rhs)

    def __rsub__(self, lhs):
        return (-self) + lhs

    def __mul__(self, rhs):
        if isinstance(rhs, Node):
            return self.child(self.val * rhs.val, ((self, rhs.val), (rhs, self.val)))
        return self.child(self.val * rhs, ((self, rhs),))

    __rmul__ = __mul__

    def reciprocal(self):
        check(0 not in self.val, "Singular rational function")
        inv = 1 / self.val
        return self.child(inv, ((self, -inv * inv),))

    def __truediv__(self, rhs):
        if isinstance(rhs, Node):
            return self * rhs.reciprocal()
        return self * (I(1) / rhs)


def jacobian(f, box):
    tape = []
    xs = [Node(tape, x) for x in box]
    ys = f(xs)
    rows = []
    for y in ys:
        adj = [I(0) for _ in tape]
        adj[y.index] = I(1)
        for v in reversed(tape):
            for parent, local in v.parents:
                adj[parent.index] += adj[v.index] * local
        rows.append(adj[:len(xs)])
    return rows


@lru_cache(None)
def geometric(m):
    # Geometric sums, including m=0, converted from exact rationals only once.
    r, t = QQ(99)/98, QQ(1)/2
    return tuple(I(q) for q in (
        r**m, t**m, (r**m-1)/(r-1), (t**m-1)/(t-1),
        ((r*t)**m-1)/(r*t-1)))


def pair_hazards(x, y, j):
    rj, tj, gr, gt, _ = geometric(j)
    return x*rj/(1-x*gr), y*tj/(1-y*gt)


def pair_transfer(x, y, m):
    # With first hazards x,y the two independent first-quit masses on date j
    # are x*r^j, y*t^j. Their respective survival prefixes are 1-x*G_r(j)
    # and 1-y*G_t(j). Multiply each mass by the OTHER prefix (ties included).
    _, _, gr, gt, grt = geometric(m)
    sx, sy = 1-x*gr, 1-y*gt
    common = sx*sy
    rewards = (0, 0, 100*x*((1-2*y)*gr+2*y*grt),
               100*y*((1+98*x)*gt-98*x*grt))
    return rewards, (sy, sx, common, common)


def one_stage(p):
    rewards = tuple(100*p[(i+2) % 4] for i in range(4))
    survival = tuple((1-p[(i+1) % 4])*(1-p[(i+2) % 4])*(1-p[(i+3) % 4])
                     for i in range(4))
    return rewards, survival


def compose(a, b):
    return (tuple(c+d*e for c, d, e in zip(a[0], a[1], b[0])),
            tuple(d*f for d, f in zip(a[1], b[1])))


def apply(transfer, end):
    return tuple(c+d*v for c, d, v in zip(*transfer, end))


def quits(p):
    # Condition on successor first, then on whether either other rival quits.
    values = []
    for i in range(4):
        s, o, h = [p[(i+j) % 4] for j in (1, 2, 3)]
        values.append(1-2*s+98*(1-s)*(h+(1-h)*o))
    return values


def segment_specs(v):
    xa, zb, fa, fb, ya, yb = v
    first = [f/(98*f*(geometric(m)[0]-1)+geometric(m)[0])
             for f, m in ((fa, N), (fb, K))]
    enda = ya*geometric(N)[1]/(1-ya*geometric(N)[3])
    endb = yb*geometric(K)[1]/(1-yb*geometric(K)[3])
    ta = (xa, (fb-xa)/(1-xa), (49*xa+endb)/(1+49*xa), 0)
    tb = ((fa+zb/49)/(1-zb), (enda+49*zb)/(1+49*zb), zb, 0)
    return [(ta, first[0], ya, N), (tb, first[1], yb, K)]


def half_blocks(specs):
    return [compose(one_stage(p), pair_transfer(x, y, length))
            for p, x, y, length in specs]


def triple_values(specs, blocks):
    # Role 3 waits across B until it becomes active role 0 at the rotated A.
    # Across A it waits until role 3 at B. Other values are local quit values.
    qa, qb = [quits(s[0]) for s in specs]
    (ra, da), (rb, db) = blocks
    vb3 = rb[3] + db[3]*qa[0]
    va3 = ra[3] + da[3]*vb3
    return qa[:3] + [va3], qb[:3] + [vb3]


def shooting(v):
    specs = segment_specs(v)
    blocks = half_blocks(specs)
    va, vb = triple_values(specs, blocks)
    residual = []
    for spec, block, pre, end in zip(specs, blocks, (va, vb), (vb, va[1:]+va[:1])):
        p, x, y, _ = spec
        qp = quits((x, y, 0, 0))
        wait = apply(one_stage(p), qp)
        residual.extend((pre[0]-wait[0], pre[1]-wait[1],
                         pre[2]-apply(block, end)[2]))
    return residual


def linear_solve(a, b):
    """Interval Gaussian elimination encloses every scalar-system solution."""
    a = [list(row)+[v] for row, v in zip(a, b)]
    n = len(a)
    for i in range(n):
        pivot = max(range(i, n), key=lambda j: abs(float(a[j][i].center())))
        a[i], a[pivot] = a[pivot], a[i]
        check(0 not in a[i][i], "Unresolved interval pivot")
        for j in range(i+1, n):
            factor = a[j][i] / a[i][i]
            for k in range(i+1, n+1):
                a[j][k] -= factor*a[i][k]
    result = [I(0)]*n
    for i in reversed(range(n)):
        result[i] = (a[i][-1]-sum(a[i][j]*result[j]
                                   for j in range(i+1, n)))/a[i][i]
    return result


def identity():
    return [[I(int(i == j)) for j in range(4)] for i in range(4)]


def product(a, b):
    columns = list(zip(*b))
    return [[sum(u*v for u, v in zip(row, col)) for col in columns] for row in a]


def shooting_derivative(qder, derivative, survival):
    # v = C(p) + D(p)*w. Use dC + w*dD assembled at the actual root.
    corr = product(derivative, qder)
    return [[(int(i == j)-corr[i][j])/survival[i] for j in range(4)] for i in range(4)]


def determinant(a):
    n = len(a)
    result = I(0)
    for perm in permutations(range(n)):
        inversions = sum(perm[i] > perm[j] for i in range(n) for j in range(i+1, n))
        term = I((-1)**inversions)
        for i, col in enumerate(perm):
            term *= a[i][col]
        result += term
    return result


def transverse(box):
    specs = segment_specs(box)
    blocks = half_blocks(specs)
    va, vb = triple_values(specs, blocks)
    total = identity()
    for spec, end in zip(specs, (vb, va[1:]+va[:1])):
        p, x, y, m = spec
        transfer = pair_transfer(x, y, m)
        after_triple = apply(transfer, end)
        dq = jacobian(lambda h: quits((*h, 0))[:3], p[:3])
        columns = [linear_solve(dq, [I(int(i == j)) for i in range(3)]) for j in range(3)]
        dp = [list(row)+[I(0)] for row in zip(*columns)]
        dc = jacobian(lambda h: apply(one_stage((*h, 0)), after_triple), p[:3])
        triple = shooting_derivative(dp, dc, one_stage(p)[1])
        dp = [[I(0), I(QQ(1)/98), I(0), I(0)], [I(-QQ(1)/2), I(0), I(0), I(0)]]
        dc = jacobian(lambda h: apply(pair_transfer(*h, m), end), (x, y))
        pairs = shooting_derivative(dp, dc, transfer[1])
        # Write the two active rows after cancellation. The last fictitious
        # hazards are x*r^m/(1-x*G_r) and y*t^m/(1-y*G_t).
        rm, tm, gr, gt, _ = geometric(m)
        pairs[0] = [tm/(1-y*gt)**2, I(0), I(0), I(0)]
        pairs[1] = [I(0), rm/(1-x*gr)**2, I(0), I(0)]
        total = product(pairs, product(triple, total))
    mat = total[-1:]+total[:-1]
    em = determinant([[int(i == j)-mat[i][j] for j in range(4)] for i in range(4)])
    ep = determinant([[int(i == j)+mat[i][j] for j in range(4)] for i in range(4)])
    # det(I+M^2)=|det(I+iM)|^2. Compute principal minors directly.
    es = [I(1)]
    for k in range(1, 5):
        es.append(sum(determinant([[mat[i][j] for j in ids] for i in ids])
                      for ids in combinations(range(4), k)))
    e2 = (1-es[2]+es[4])**2+(es[1]-es[3])**2
    for name, value in zip(("I-M", "I+M", "I+M^2"), (em, ep, e2)):
        print("det("+name+")", value.str(style="brackets", base=10))
        check(0 not in value, "Unresolved transverse determinant")


def check_incentives(box):
    specs = segment_specs(box)
    blocks = half_blocks(specs)
    va, vb = triple_values(specs, blocks)
    min_margin, min_hazard, max_hazard = I(101), I(1), I(0)
    indices = [0, 0]
    for spec, pre, end in zip(specs, (va, vb), (vb, va[1:]+va[:1])):
        p, x, y, m = spec
        for j in range(-1, m):
            if j == -1:
                current, values, nactive = p, pre, 3
            else:
                a, b = pair_hazards(x, y, j)
                current, nactive = (a, b, 0, 0), 2
                values = apply(pair_transfer(a, b, m-j), end)
            qi = quits(current)
            for i in range(4):
                margin = values[i]-qi[i]
                if i < nactive:
                    check(current[i] > 0 and current[i] < 1, "Invalid active hazard")
                    check(0 in margin, "Inconsistent active payoff equations")
                    min_hazard = min(min_hazard.lower(), current[i].lower())
                    max_hazard = max(max_hazard.upper(), current[i].upper())
                    indices[0] += 1
                else:
                    check(current[i] == 0, "Unexpected hazard")
                    check(margin > 0, "Unresolved inactive margin")
                    min_margin = min(min_margin.lower(), margin.lower())
                    indices[1] += 1
                min_hazard, max_hazard, min_margin = map(I, (min_hazard, max_hazard, min_margin))
    rival = I(1)
    for i in range(4):
        rival *= blocks[0][1][i]*blocks[1][1][i]
    check(0 < rival and rival < QQ(1)/50000000, "Rival survival check")
    check(min_margin > QQ(1166)/10000, "Inactive margin check")
    check(min_hazard > QQ(5)/10**136 and max_hazard < QQ(339)/1000, "Active hazard range")
    check(indices == [930, 926], "Wrong comparison counts")
    limits = [(v.lower().exact_rational(), v.upper().exact_rational()) for v in map(I, va)]
    print("phase0_bounds", [(str(lo), str(hi)) for lo, hi in limits])
    print("full-period active/inactive", [4*n for n in indices])
    print("certified: inactive margin > 0.1166, rival survival < 2e-8,"
          " active hazards in (5e-136, 0.339)")


def main():
    path = Path(__file__).resolve().with_name("simon_certificate_input.json")
    data = json.loads(path.read_text())
    check((data["n"], data["k"]) == (N, K), "Unexpected run lengths")
    center = [I(QQ(v)/2**data["center_denominator_exponent"])
              for v in data["center_numerators"]]
    radius = QQ(1)/2**data["box_radius_exponent"]
    box = [v+I(-radius, radius) for v in center]
    check(len(center) == 6, "Expected six variables")
    steps = linear_solve(jacobian(shooting, box), shooting(center))
    relative = I(max(abs(v).upper() for v in steps))/I(radius)
    check(relative < QQ(1)/1000, "Interval Newton failed")
    print("pid", os.getpid(), "interval Newton radius / box radius < 0.001")
    check_incentives(box)
    # One additional interval Newton step tightens the same root enclosure.
    tight = [z-d for z, d in zip(center, steps)]
    mid = [I(t.center()) for t in tight]
    correction = linear_solve(jacobian(shooting, tight), shooting(mid))
    transverse([z-d for z, d in zip(mid, correction)])
    print("VERIFIED")


if __name__ == "__main__":
    main()
