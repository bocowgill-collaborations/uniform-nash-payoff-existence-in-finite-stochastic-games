#!/usr/bin/env python3
"""Exact dyadic enclosure of a periodic equilibrium of Simon's partner game.

Run python3 simon_certificate.py to replay. No third-party packages are used.
Every logged approximate decimal is a display value. The bound numerators
in the log use denominator 2**768, unless an explicit denominator is stated.

The six exact root equalities imply all active stopping equalities. On a
pair with hazards (x,y), the active quit values are (1-2y,1+98x). They
satisfy the two waiting recursions through the pair run by its hazard
formulas. The definitions of the following triple give the same two
values at the fictitious next pair index. At each triple the first two
root equalities propagate the quitting values of its first two players
to the next pair by the waiting recursion. The third root equality sets
quitting equal to the actual periodic waiting value for role 2. Thus a
role-1 discrepancy propagates to zero when relabeling next carries it to
role 2. A role-0 discrepancy first propagates to role 1, and then vanishes
for the same reason. The active interval comparisons are cross-checks.

For the root certificate use G(x)=x-CF(x). The certified norm of I-C DF
makes G a contraction on the closed box and makes C invertible. The
certified image inclusion gives a fixed point there, hence a zero of F.
"""
import argparse
from fractions import Fraction
import hashlib
import json
import math
import os
from pathlib import Path
import resource
import signal
import time

BITS = 768
SCALE = 1 << BITS
HERE = Path(__file__).resolve().parent
INPUT = HERE / "simon_certificate_input.json"
LOG = HERE / "simon_certificate_log.jsonl"
DIM = 6


class I:
    """Closed interval with integer endpoint numerators over SCALE."""
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi):
        if lo > hi:
            raise ValueError("Reversed interval")
        self.lo, self.hi = lo, hi

    @staticmethod
    def exact(n):
        return I(n * SCALE, n * SCALE)

    @staticmethod
    def ratio(n, d):
        if d <= 0:
            raise ValueError("Expected a positive denominator")
        return I((n * SCALE) // d, -((-n * SCALE) // d))

    def __add__(self, other):
        if isinstance(other, int):
            other = I.exact(other)
        if not isinstance(other, I):
            return NotImplemented
        return I(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        if isinstance(other, int):
            a, b = self.lo * other, self.hi * other
            return I(min(a, b), max(a, b))
        if not isinstance(other, I):
            return NotImplemented
        products = (self.lo*other.lo, self.lo*other.hi,
                    self.hi*other.lo, self.hi*other.hi)
        return I(min(products) >> BITS, -((-max(products)) >> BITS))

    __rmul__ = __mul__

    def reciprocal(self):
        if self.lo <= 0 <= self.hi:
            raise ArithmeticError("Division interval contains zero")
        square = SCALE * SCALE
        return I(square // self.hi, -((-square) // self.lo))

    def __truediv__(self, other):
        if isinstance(other, int):
            if other < 0:
                return (-self) / (-other)
            return I(self.lo // other, -((-self.hi) // other))
        if not isinstance(other, I):
            return NotImplemented
        return self * other.reciprocal()

    def __rtruediv__(self, other):
        return self.reciprocal() * other

    def magnitude(self):
        return max(abs(self.lo), abs(self.hi))

    def digits(self):
        return [self.lo / SCALE, self.hi / SCALE]


ZERO = I.exact(0)
ONE = I.exact(1)


class Jet:
    """First-order forward interval automatic differentiation."""
    __slots__ = ("v", "d")

    def __init__(self, value, derivative):
        self.v, self.d = value, derivative

    def __add__(self, other):
        if isinstance(other, Jet):
            return Jet(self.v + other.v, tuple(a+b for a,b in zip(self.d, other.d)))
        return Jet(self.v + other, self.d)

    __radd__ = __add__

    def __neg__(self):
        return Jet(-self.v, tuple(-a for a in self.d))

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        if isinstance(other, Jet):
            return Jet(self.v * other.v, tuple(a*other.v + self.v*b for a,b in zip(self.d,other.d)))
        return Jet(self.v * other, tuple(a*other for a in self.d))

    __rmul__ = __mul__

    def __truediv__(self, other):
        if not isinstance(other, Jet):
            return Jet(self.v / other, tuple(a/other for a in self.d))
        inv = other.v.reciprocal()
        value = self.v * inv
        return Jet(value, tuple((a-value*b)*inv for a,b in zip(self.d, other.d)))

    def __rtruediv__(self, other):
        inv = self.v.reciprocal()
        value = other * inv
        return Jet(value, tuple(-value*b*inv for b in self.d))


def pair_table(count, final_x, first_y, ratio):
    # Closed forms for x_{j+1}=99x_j/[98(1-x_j)]
    # and y_{j+1}=y_j/[2(1-y_j)]. The formal index count is past the run.
    def middle(j):
        return first_y / ((1 << j)*(1-2*first_y)+2*first_y)

    table = []
    for j in range(count):
        factor = ratio(99**(count-j), 98**(count-j))
        x = final_x / (factor+98*(factor-1)*final_x)
        table.append((x, middle(j), 0, 0))
    return table, middle(count)


def schedule(v, n, k, ratio):
    xa, zb, fxa, fxb, iya, iyb = v
    a, fya = pair_table(n, fxa, iya, ratio)
    b, fyb = pair_table(k, fxb, iyb, ratio)
    ta = (xa, (fxb-xa)/(1-xa), (49*xa+fyb)/(1+49*xa), 0)
    tb = ((fxa+zb/49)/(1-zb), (fya+49*zb)/(1+49*zb), zb, 0)
    return [ta]+a, [tb]+b


def rival_survival(p, i):
    return (1-p[(i+1)%4])*(1-p[(i+2)%4])*(1-p[(i+3)%4])


def affine(table):
    # Waiting through the segment has value reward[i]+survival[i]*terminal[i].
    reward, survival = [0]*4, [1]*4
    for p in reversed(table):
        for i in range(4):
            s = rival_survival(p, i)
            reward[i] = 100*p[(i+2)%4]+s*reward[i]
            survival[i] = s*survival[i]
    return reward, survival


def equations(params, n, k, ratio):
    a, b = schedule(params, n, k, ratio)
    ra, sa = affine(a)
    rb, sb = affine(b)
    r = [v+s*w for v,s,w in zip(ra,sa,rb)]
    s = [u*v for u,v in zip(sa,sb)]
    cycle_survival = math.prod(s)
    initial = []
    for i in range(4):
        value, weight = 0, 1
        for t in range(4):
            j = (i+t)%4
            value += weight*r[j]
            weight *= s[j]
        initial.append(value/(1-cycle_survival))
    second = [rb[i]+sb[i]*initial[(i+1)%4] for i in range(4)]
    residuals = []
    for table, reservation in ((a,initial), (b,second)):
        x,y,z,_ = table[0]
        oa,ob,oc = (h/(1-h) for h in (x,y,z))
        residuals.extend((2*table[1][1]-ob-oc-101*ob*oc,
                          (99-oc)*oa-oc-98*table[1][0],
                          1+98*(x+y-x*y)-reservation[2]))
    return residuals


def jets(box):
    return [Jet(v, tuple(ONE if i==j else ZERO for j in range(DIM)))
            for i,v in enumerate(box)]


def inverse_dyadic(matrix):
    # The midpoint inverse is only a proposed preconditioner.
    a = [[Fraction(x.lo+x.hi, 2*SCALE) for x in row]
         + [Fraction(int(i==j)) for j in range(DIM)] for i,row in enumerate(matrix)]
    for i in range(DIM):
        pivot = max(range(i,DIM), key=lambda j: abs(a[j][i]))
        a[i], a[pivot] = a[pivot], a[i]
        divisor = a[i][i]
        a[i] = [x/divisor for x in a[i]]
        for j in range(DIM):
            if j != i:
                coeff = a[j][i]
                a[j] = [x-coeff*y for x,y in zip(a[j],a[i])]
    result = []
    for row in a:
        v = []
        for x in row[DIM:]:
            n = round(x*(1 << 112)) << (BITS-112)
            v.append(I(n,n))
        result.append(v)
    return result


def require(test, message):
    if not test:
        raise ArithmeticError(message)


def geometric_values(table):
    # Compute each true periodic waiting value directly on the full period,
    # separately from the rotation shortcut used for the six equations.
    r,s = affine(table)
    return [v/(1-d) for v,d in zip(r,s)], s


def quit_table(p, i):
    # Condition directly on the other three players' independent actions.
    others = [(i+j)%4 for j in (1,2,3)]
    value = 0
    for mask in range(8):
        mass = math.prod(p[j] if mask & (1<<h) else 1-p[j]
                         for h,j in enumerate(others))
        payoff = -1 if mask&1 else 99 if mask&6 else 1
        value += payoff*mass
    return value


def all_incentives(params, n, k, certified):
    ratio = I.ratio if certified else lambda n,d: n/d
    a,b = schedule(params, n, k, ratio)
    base = a+b
    table = [tuple(p[(i+rotation)%4] for i in range(4))
             for rotation in range(4) for p in base]
    if certified:
        table = [tuple(I.exact(x) if isinstance(x,int) else x for x in p) for p in table]
    start, survival = geometric_values(table)
    val = start
    minimum = None
    argmin = None
    active_error = 0
    count_active = 0
    count_inactive = 0
    min_hazard = None
    max_hazard = 0
    for time_index in reversed(range(len(table))):
        p = table[time_index]
        val = [100*p[(i+2)%4]+rival_survival(p,i)*val[i] for i in range(4)]
        rotation, phase = divmod(time_index,len(base))
        expected_roles = 3 if phase in (0,n+1) else 2
        for i in range(4):
            margin = val[i]-quit_table(p,i)
            if certified:
                require(p[i].lo>=0 and p[i].hi<SCALE, "Probability outside [0,1)")
                active = p[i].hi != 0
                require(active == ((i+rotation)%4 < expected_roles), "Incorrect stage support")
                if active:
                    require(p[i].lo>0, "Active hazard not bounded away from zero")
                    require(margin.lo <= 0 <= margin.hi, "Active identity sanity check failed")
                    active_error=max(active_error,margin.magnitude())
                    min_hazard = p[i].lo if min_hazard is None else min(min_hazard,p[i].lo)
                    max_hazard = max(max_hazard, p[i].hi)
                score = margin.lo
            else:
                active = p[i] != 0
                score = margin
            if active:
                count_active += 1
            else:
                count_inactive += 1
                if minimum is None or score < minimum:
                    minimum, argmin = score, (time_index,i)
    if not certified:
        return minimum, argmin
    require(minimum>0, "Inactive quitting strictly profitable or unresolved")
    require(count_active==4*(6+2*(n+k)) and count_inactive==4*(2+2*(n+k)),
            "Incorrect number of active or inactive comparisons")
    require(all(0 <= s.lo <= s.hi < SCALE for s in survival), "Rival absorption not certain")
    require(all(u.lo <= v.hi and v.lo <= u.hi for u,v in zip(start,val)),
            "Periodic waiting value failed endpoint check")
    survival_upper = max(s.hi for s in survival)
    # Any unilateral strategy survives a complete period with probability
    # at most survival_upper/SCALE. Thus its expected absorption time is
    # at most period/(1-survival_upper/SCALE). With zero preabsorption
    # payoffs and absolute terminal payoffs at most 100, each strategy's
    # expected Cesaro and terminal payoffs differ by at most 100 E[tau]/N.
    denominator = SCALE-survival_upper
    regret_coefficient = (200*len(table)*SCALE+denominator-1)//denominator
    decimal_scale = 10**8
    initial_outward = [[(v.lo*decimal_scale)//SCALE, -((-v.hi*decimal_scale)//SCALE)] for v in start]
    return dict(period=len(table), active_count=count_active, inactive_count=count_inactive,
                min_active_hazard_numerator=min_hazard, min_active_hazard_approx=min_hazard/SCALE,
                max_active_hazard_approx=max_hazard/SCALE,
                lowest_inactive_margin_numerator=minimum, lowest_inactive_margin_approx=minimum/SCALE,
                lowest_margin_at_zero_based=argmin,
                active_identity_enclosure_size_approx=active_error/SCALE,
                rival_cycle_survival_upper_numerators=[s.hi for s in survival],
                rival_cycle_survival_upper_approx=[s.hi/SCALE for s in survival],
                uniform_cesaro_regret_coefficient=regret_coefficient,
                initial_value_numerators=[[v.lo,v.hi] for v in start],
                initial_decimal_denominator=decimal_scale,
                initial_decimal_outward_numerators=initial_outward)


def build_input():
    focus = json.loads((HERE/"simon_two_bursts_focus.json").read_text())
    choices = []
    for candidate in focus["solutions"]:
        n,k = candidate["first_pair_count"],candidate["second_pair_count"]
        v = [Fraction(str(value)) for value in candidate["params"]]
        v[0] /= 5000
        v[1] /= 100
        m,at = all_incentives(list(map(float,v)),n,k,False)
        choices.append((m,n,k,at,v))
        print("Exploratory minimum inactive margin",n,k,m,at,flush=True)
    m,n,k,at,v = max(choices,key=lambda choice: choice[0])
    out = dict(n=n,k=k,parameter_order=["xa","zb","formal_x_a","formal_x_b","first_y_a","first_y_b"],
               center_denominator_exponent=80,center_numerators=[round(x*(1<<80)) for x in v],
               box_radius_exponent=37, dyadic_arithmetic_bits=BITS,
               exploratory_margins=[dict(n=x[1],k=x[2],margin=x[0]) for x in choices])
    INPUT.write_text(json.dumps(out,indent=2)+"\n")


def certify(log):
    cfg = json.loads(INPUT.read_text())
    n,k=cfg["n"],cfg["k"]
    require(cfg["dyadic_arithmetic_bits"]==BITS and n>=1 and k>=1, "Invalid input")
    exponent = cfg["center_denominator_exponent"]
    require(0<exponent<=BITS and 0<cfg["box_radius_exponent"]<BITS, "Invalid box")
    centers = [x << (BITS-exponent) for x in cfg["center_numerators"]]
    require(len(centers)==DIM, "Expected six parameters")
    radius = 1 << (BITS-cfg["box_radius_exponent"])
    points = [I(x,x) for x in centers]
    box = [I(x-radius,x+radius) for x in centers]
    at_center = equations(jets(points),n,k,I.ratio)
    jac_center = [x.d for x in at_center]
    mat = inverse_dyadic(jac_center)
    wide = equations(jets(box),n,k,I.ratio)
    row_norms=[]
    image_sizes=[]
    for i in range(DIM):
        diff = [I.exact(int(i==j))-sum(mat[i][k]*wide[k].d[j] for k in range(DIM))
                for j in range(DIM)]
        norm = sum(x.magnitude() for x in diff)
        correction = sum(mat[i][j]*at_center[j].v for j in range(DIM))
        image = correction.magnitude()+(norm*radius+SCALE-1)//SCALE
        row_norms.append(norm)
        image_sizes.append(image)
    log("krawczyk", norm_upper_numerator=max(row_norms), norm_upper_approx=max(row_norms)/SCALE,
        radius_numerator=radius, image_radius_upper_numerators=image_sizes,
        image_to_box_ratio_upper_approx=max(image_sizes)/radius,
        center_equation_magnitude_upper_approx=max(x.v.magnitude() for x in at_center)/SCALE)
    require(max(row_norms)<SCALE and max(image_sizes)<radius, "Krawczyk inclusion failed")
    log("incentives", **all_incentives(box,n,k,True))
    log("verified", n=n,k=k,arithmetic_bits=BITS)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prepare",action="store_true",help="Choose a numerical seed from the search report")
    args=parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CPU,(100,105))
    signal.alarm(140)
    start=time.monotonic()
    if args.prepare:
        print("Generator PID",os.getpid(),flush=True)
        build_input()
        return
    with LOG.open("a",encoding="utf-8") as out:
        def log(event,**fields):
            record=dict(event=event,pid=os.getpid(),elapsed_sec=round(time.monotonic()-start,3),**fields)
            print(json.dumps(record),file=out,flush=True)
            print(event,record["pid"],record["elapsed_sec"],flush=True)
        log("start",cpu_soft_sec=100,cpu_hard_sec=105,wall_limit_sec=140,threads=1,
            checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            input_sha256=hashlib.sha256(INPUT.read_bytes()).hexdigest())
        try:
            certify(log)
            log("completed",process_cpu_sec=round(time.process_time(),3))
        except Exception as error:
            log("failed",reason=str(error))
            raise


if __name__=="__main__":
    main()

