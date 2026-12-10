"""Rational inclusion proof for a period-three quitting equilibrium at H=21/5."""

from fractions import Fraction as F
from itertools import product
import os
import resource
import signal


resource.setrlimit(resource.RLIMIT_CPU, (8, 9))
signal.alarm(12)
print(f"owned PID {os.getpid()}", flush=True)

M = F(21, 5)
C = F(1, 10)
ACTIVE = ((0, 1, 2), (0, 2, 3), (1, 2, 3))
CENTER = tuple(map(F, (
    ".50062201408705", ".479706825893705", ".018650347787002",
    ".194871702481358", ".392044216526546", ".530578908212370",
    ".420355152083983", ".524047196808600", ".191726999568941",
)))
DIM = len(CENTER)
RAD = F(1, 10**8)


def reward(i, coalition):
    if len(coalition) == 1:
        member, = coalition
        return F(0 if i == member else 4 if (i - member) % 4 == 2 else -1)
    if len(coalition) == 2:
        a, b = coalition
        return C if i in coalition or (a - b) % 4 == 2 else F(1)
    if len(coalition) == 3:
        outside, = set(range(4)) - set(coalition)
        return F(1) if i == outside else M if i == (outside - 1) % 4 else C
    assert len(coalition) == 4
    return C


def residuals(x):
    schedule = []
    numbers = iter(x)
    for members in ACTIVE:
        schedule.append([next(numbers) if j in members else F(0) for j in range(4)])
    survivors = []
    prizes = []
    rivals = []
    for phase in schedule:
        s = F(1)
        for p in phase:
            s *= 1-p
        survivors.append(s)
        g = [F(0)] * 4
        modes = []
        for i in range(4):
            e = c = q = F(0)
            others = [j for j in range(4) if j != i]
            for bits in product((0, 1), repeat=3):
                mass = F(1)
                members = []
                for j, bit in zip(others, bits):
                    mass *= phase[j] if bit else 1-phase[j]
                    if bit:
                        members.append(j)
                if members:
                    c += mass * reward(i, members)
                else:
                    e += mass
                q += mass * reward(i, [i, *members])
            g[i] = (1-phase[i])*c + phase[i]*q
            modes.append((e, c, q))
        prizes.append(g)
        rivals.append(modes)
    absorb = 1-survivors[0]*survivors[1]*survivors[2]
    active = []
    inactive = []
    for t in range(3):
        u, v = (t+1) % 3, (t+2) % 3
        for i in range(4):
            future = prizes[u][i]+survivors[u]*(prizes[v][i]+survivors[v]*prizes[t][i])
            e, c, q = rivals[t][i]
            value = absorb*(c-q) + e*future
            (active if i in ACTIVE[t] else inactive).append(value)
    return active, inactive


def inverse(matrix):
    d = len(matrix)
    aug = [list(row) + [F(i == j) for j in range(d)] for i, row in enumerate(matrix)]
    for j in range(d):
        pivot = next(i for i in range(j, d) if aug[i][j])
        aug[j], aug[pivot] = aug[pivot], aug[j]
        scale = aug[j][j]
        aug[j] = [x / scale for x in aug[j]]
        for i in range(d):
            if i != j:
                scale = aug[i][j]
                aug[i] = [x-scale*y for x, y in zip(aug[i], aug[j])]
    return [row[d:] for row in aug]


def run():
    f, inactive = residuals(CENTER)
    columns = []
    for j in range(DIM):
        left, right = list(CENTER), list(CENTER)
        left[j] -= 1
        right[j] += 1
        a, _ = residuals(left)
        b, _ = residuals(right)
        # Degree in each individual coordinate is at most two.
        columns.append([(y-x)/2 for x, y in zip(a, b)])
    a = inverse(list(zip(*columns)))
    norm = max(sum(map(abs, row)) for row in a)
    correction = max(abs(sum(b*c for b, c in zip(row, f))) for row in a)
    radius_lipschitz = norm*DIM**2*64*M*RAD
    assert min(CENTER) - RAD > F(1, 100)
    assert max(CENTER) + RAD < F(3, 5)
    assert norm < 100
    assert correction < RAD/10_000
    assert radius_lipschitz < F(1, 4)
    assert min(inactive) - DIM*16*M*RAD > F(7, 10)
    print("PASS", "inverse norm < 100,", "center correction < 10^-12,",
          "derivative norm < 1/4,", "inactive residuals > 7/10")


if __name__ == "__main__":
    run()
