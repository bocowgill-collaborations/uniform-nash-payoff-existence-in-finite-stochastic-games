"""Four-player exact sign chambers for the uniform coalition-commitment test.

Run with python3 four_luce_anchor_chambers.py. Only tests strict weighted
subset sums. One representative per relabeling of the singleton sign graph.
This is not a search over all equilibrium strategies.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
import os
import resource

resource.setrlimit(resource.RLIMIT_CPU, (12, 14))
resource.setrlimit(resource.RLIMIT_FSIZE, (1_000_000, 1_000_000))
I = range(4)
orders = list(permutations(I))
full = 15
parts = [(q, free) for q in range(1, 16) for free in range(16) if not q & free]

def relabel(signs, perm):
    return tuple(sum(1 << j for j in I if signs[perm[i]] & 1 << perm[j]) for i in I)

def reachable(signs):
    for i in I:
        seen = 1 << i
        for _ in I:
            for j in I:
                if seen & (1 << j):
                    seen |= signs[j]
        if seen != full:
            return False
    return True

def cyclic(signs):
    for perm in orders:
        if perm[0] != 0:
            continue
        ok = True
        for t, i in enumerate(perm):
            b = [bool(signs[i] & (1 << perm[(t+d)%4])) for d in (1,2,3)]
            if not b[0] or b != sorted(b, reverse=True):
                ok = False
                break
        if ok:
            return True
    return False

def row_types(i):
    rivals = [j for j in I if j != i]
    by_sign = defaultdict(dict)
    # For two like signs and one opposing sign the single magnitude can
    # lie below both, between either order, above both but below their sum,
    # or above their sum. Values 1..4 attain all five possibilities.
    for vals in product((-4,-3,-2,-1,1,2,3,4), repeat=3):
        v = [0]*4
        for j,a in zip(rivals,vals):
            v[j]=a
        sign = sum(1<<j for j in rivals if v[j]<0)
        if sign in (0,full^(1<<i)):
            continue
        sub = {mask:sum(v[j] for j in rivals if mask & (1<<j))
               for mask in range(16) if not mask & (1<<i)}
        if any(x==0 for t,x in sub.items() if t):
            continue
        key = tuple(x>0 for x in sub.values())
        if key in by_sign[sign]:
            continue
        possible=0
        for k,(q,free) in enumerate(parts):
            if free & (1<<i):
                possible |= 1<<k
            elif q & (1<<i):
                others = q ^ (1<<i)
                if all(sub[others|u]<=0 for u in range(16) if not u & ~free):
                    possible |= 1<<k
            elif all(sub[q|u]>=0 for u in range(16) if not u & ~free):
                possible |= 1<<k
        by_sign[sign][key]=(tuple(v),possible)
    assert len(by_sign)==6 and all(len(x)==5 for x in by_sign.values())
    return by_sign

def counts():
    rows=[row_types(i) for i in I]
    totals=Counter()
    unresolved=defaultdict(list)
    for sg in product(*(r.keys() for r in rows)):
        if min(relabel(sg,p) for p in orders)!=sg or not reachable(sg):
            continue
        totals['strong_sign_graphs']+=1
        if cyclic(sg):
            totals['cyclic_sign_graphs']+=1
            continue
        counts=Counter()
        first=None
        for mat in product(*(rows[i][sg[i]].values() for i in I)):
            mask=mat[0][1]&mat[1][1]&mat[2][1]&mat[3][1]
            counts[bool(mask)]+=1
            if not mask and first is None:
                first=tuple(r[0] for r in mat)
        totals['noncyclic_chambers']+=sum(counts.values())
        totals['no_robust_anchor']+=counts[False]
        if counts[False]:
            totals['sign_graphs_with_unanchored_chambers']+=1
            hh=sum(bool(sg[i] & 1<<j) and bool(sg[j] & 1<<i)
                   for i in I for j in range(i+1,4))
            gg=sum(not sg[i] & 1<<j and not sg[j] & 1<<i
                   for i in I for j in range(i+1,4))
            unresolved[(hh,gg)].append((sg,counts[False],first))
    print('pid',os.getpid(),dict(totals))
    for key, instances in sorted(unresolved.items()):
        print('reciprocal harm/favor',key,'graphs',len(instances),
              'chambers',sum(c for _,c,_ in instances),'example',instances[0][2])

if __name__ == '__main__':
    counts()
