"""Seek a two-port table where no action restriction retains all successor-floor best replies.

Bit k of the pure row is player k's binary action. Terminals are deterministic
cycles with rewards in quarters. The search tests deletions against pure rival
tuples only; each rejected rectangle thus has a mixed-product counterexample
as well (a degenerate product). Run with Python 3, no external packages.
"""
from itertools import product
import os
import random
import resource
import signal

resource.setrlimit(resource.RLIMIT_CPU, (16, 18))
signal.alarm(24)
print("owned PID", os.getpid(), flush=True)
rng = random.Random(7957)
n = 4
actors = range(n)
zero = (0,) * n
units = [tuple(4 * int(i == j) for i in actors) for j in actors]
w, z = (3, 0, 1, 0), (0, 3, 1, 0)
labels = [w,z] + units
rectangles = []
for sides in product(([0], [1], [0,1]), repeat=n):
    if all(len(side)==2 for side in sides):
        continue
    cells = [sum(bit << i for i,bit in enumerate(row)) for row in product(*sides)]
    tests = [(a,i) for i in actors if len(sides[i]) == 1 for a in cells]
    rectangles.append(tests)

def check(table):
    if not all(u in table for u in units[:2]):
        return False
    for i in actors:
        if not any(a != 0 and table[a][i] == table[a | (1<<i)][i] == 0
                   for a in range(1<<n) if a & (1<<i) == 0):
            return False
    return all(any(table[a^(1<<i)][i] > table[a][i] for a,i in tests)
               for tests in rectangles)

for attempt in range(30000):
    table = [zero] + rng.choices(labels, k=(1<<n)-1)
    table[1],table[2]=w,z
    # No actor can override the live tuple into their own unit.
    table[4] = rng.choice([u for u in labels if u[2]<4])
    table[8] = rng.choice([u for u in labels if u[3]<4])
    if check(table):
        print("found",attempt)
        print([("live" if i==0 else (["w","z","e0","e1","e2","e3"][labels.index(v)])) for i,v in enumerate(table)])
        print("rectangles ruled out", len(rectangles))
        break
else:
    print("No table passed this sufficient test in this run.")
