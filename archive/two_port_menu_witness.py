"""Verify the strict-deviation certificate, list the cycles, and emit the local Nash test."""
from itertools import product
from fractions import Fraction
from pathlib import Path
import sys

I=range(4)
values=[(0,0,0,0),(3,0,1,0),(0,3,1,0)] + [
    tuple(4*int(i==j) for i in I) for j in I]
table=[0,1,2,2,3,1,5,6,4,3,1,6,6,1,6,2]
pays=[values[k] for k in table]
assert all(any(pays[a][i]==pays[a | (1<<i)][i]==0 for a in range(1,16) if not (a & (1<<i))) for i in I)
assert table[0]==0 and all(k>0 for k in table[1:])
assert all(pays[1<<i][i]<4 for i in I)
arrows=[[a^(1<<i) for i in I if pays[a^(1<<i)][i]>pays[a][i]] for a in range(16)]
counts=[]
for sides in product(([0],[1],[0,1]),repeat=4):
    if all(len(v)==2 for v in sides): continue
    rows={sum(bit<<i for i,bit in enumerate(row)) for row in product(*sides)}
    counts.append(sum(b not in rows for a in rows for b in arrows[a]))
assert len(counts)==80 and min(counts)>0
if '--smt' not in sys.argv:
    print("Strict improvements leave all",len(counts),"proper rectangles.")
    print("Rival tuples (bits of other actions) capping each player at zero:",
          [next(a for a in range(1,16) if not a & (1<<i) and pays[a][i]==pays[a | (1<<i)][i]==0) for i in I])
    print("Strict arrows",arrows)
else:
    print("(set-logic QF_NRA)\n(set-option :timeout 10000)\n(set-option :memory_max_size 320)")
    for i in I:
        print(f"(declare-const x{i} Real)\n(assert (and (<= 0 x{i}) (<= x{i} 1)))")
    for i in I:
        terms=[]
        for a in range(16):
            if a & (1<<i): continue
            delta=pays[a | (1<<i)][i]-pays[a][i]
            if delta==0: continue
            monomial=" ".join(f"x{j}" if a & (1<<j) else f"(- 1 x{j})" for j in I if j!=i)
            terms.append(f"(* {delta} {monomial})")
        print(f"(define-fun d{i} () Real (+ {' '.join(terms)}))")
        print(f"(assert (=> (< x{i} 1) (<= d{i} 0)))\n(assert (=> (> x{i} 0) (>= d{i} 0)))")
    print("(assert (or (= x0 1) (= x1 1) (= x2 1) (= x3 1)))\n(check-sat)\n(get-value (x0 x1 x2 x3))")
