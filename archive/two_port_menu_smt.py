"""Generate the exact four-player, binary-action floor-table test for Z3."""
from itertools import product

n=4
actors=range(n)
values=[(0,0,0,0),(3,0,1,0),(0,3,1,0)]
values += [tuple(4*int(i==j) for i in actors) for j in actors]

def declare_assert(term):
    print(f"(assert {term})")

def either(expressions):
    return "(or " + " ".join(expressions) + ")"

print("(set-logic QF_LIA)")
print("(set-option :timeout 12000)")
print("(set-option :memory_max_size 320)")
for a in range(16):
    print(f"(declare-const t{a} Int)")
    if a:
        declare_assert(f"(and (>= t{a} 1) (<= t{a} 6))")
    for i in actors:
        expr="0"
        for k,v in enumerate(values):
            if v[i]:
                expr=f"(ite (= t{a} {k}) {v[i]} {expr})"
        print(f"(define-fun p{a}_{i} () Int {expr})")
for a,k in [(0,0),(1,1),(2,2)]:
    declare_assert(f"(= t{a} {k})")
for i in actors:
    declare_assert(f"(< p{1<<i}_{i} 4)")
    # A pure rival tuple ensuring zero whether player i waits or quits.
    declare_assert(either(f"(and (= p{a}_{i} 0) (= p{a | (1<<i)}_{i} 0))"
                          for a in range(1,16) if not (a & (1<<i))))
for i in [0,1]:
    declare_assert(either(f"(= t{a} {3+i})" for a in range(1,16)))
for sides in product(([0],[1],[0,1]),repeat=n):
    if all(len(side)==2 for side in sides): continue
    rows=[sum(v<<i for i,v in enumerate(bits)) for bits in product(*sides)]
    declare_assert(either(f"(> p{a^(1<<i)}_{i} p{a}_{i})"
                          for i in actors if len(sides[i])==1 for a in rows))
print("(check-sat)")
print("(get-value (" + " ".join(f"t{a}" for a in range(16)) + "))")
