"""Exact contraction certificate for the two-phase, four-player Luce game."""
from fractions import Fraction as F
import os
import resource

resource.setrlimit(resource.RLIMIT_CPU, (3, 4))
resource.setrlimit(resource.RLIMIT_FSIZE, (1000000, 1000000))

A = ((0,-102,1,100), (-1,0,-200,2), (200,-1,0,-1), (-2,1,-2,0))
c = list(map(F, ("0.616448599477", "1.919511109888", "0.01665374299954", "101.122840280244")))
r = F(1,10**7)
J, delta, f, passive = [], [], [], []
for i in range(4):
    j = i ^ 1
    k = 2 if i < 2 else 0
    l = k+1
    a = -A[i][j]
    Y, Z = A[i][k], A[i][l]
    x, y, z = c[j], c[k], c[l]
    h = (1+y)*(1+z)
    f.append(a*x*(h+1/(1+x))/2 - (Y*y+Z*z+(Y+Z)*y*z/2))
    row = [F(0)]*4
    row[j] = a*(h+1/(1+x)**2)/2
    row[k] = a*x*(1+z)/2 - Y - (Y+Z)*z/2
    row[l] = a*x*(1+y)/2 - Z - (Y+Z)*y/2
    J.append(row)
    # Entrywise absolute variation bounds for the Jacobian throughout the box.
    error = [F(0)]*4
    error[j] = a*r*(4+y+z+r)/2
    error[k] = r*(a*(1+z+x+r)+abs(Y+Z))/2
    error[l] = r*(a*(1+y+x+r)+abs(Y+Z))/2
    delta.append(sum(error))
    assert min(x,y,z)>r
    left = 3*a*(x-r)*((1+y-r)*(1+z-r)-1/(1+x-r))
    right = (Y+Z)*((y+r)*(z+r) if Y+Z >= 0 else (y-r)*(z-r))
    passive.append(left-right)

def inverse(m):
    n = len(m)
    b = [list(row)+[F(i==j) for j in range(n)] for i,row in enumerate(m)]
    for j in range(n):
        pivot = next(i for i in range(j,n) if b[i][j])
        b[j],b[pivot] = b[pivot],b[j]
        b[j] = [v/b[j][j] for v in b[j]]
        for i in range(n):
            if i!=j:
                a = b[i][j]
                b[i] = [u-a*v for u,v in zip(b[i],b[j])]
    return [row[n:] for row in b]

M = inverse(J)
assert all(sum(M[i][k]*J[k][j] for k in range(4))==int(i==j)
           for i in range(4) for j in range(4))
err = max(abs(sum(v*w for v,w in zip(row,f))) for row in M)
lip = max(sum(abs(v)*w for v,w in zip(row,delta)) for row in M)
assert err < r/50 and lip < F(1,100)
assert all(v > w for v,w in zip(passive,(60000,520,1190,1)))
print("pid",os.getpid(),"exact center displacement < radius/50, uniform Lipschitz bound < 1/100")
print("passive comparison lower bounds > 60000, 520, 1190, 1")

