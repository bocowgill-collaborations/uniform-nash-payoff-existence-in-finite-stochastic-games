"""Two alternating pairs, physical equal-weight proportional quitting.
Usage: <python-with-numpy> alternating_luce_test.py. Candidate finder only.
"""
import os
import resource
for var in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS","MKL_NUM_THREADS"):
    os.environ[var]="1"
resource.setrlimit(resource.RLIMIT_CPU, (7,9))
resource.setrlimit(resource.RLIMIT_FSIZE, (1000000,1000000))
import numpy as np
np.set_printoptions(precision=16)
A=((0,-102,1,100),(-1,0,-200,2),(200,-1,0,-1),(-2,1,-2,0))
def calc(p):
    out=[]
    for i in range(4):
        j=i^1
        k=2 if i<2 else 0
        l=k+1
        y,z=p[k],p[l]
        h=(1+y)*(1+z)
        b=A[i][k]*y+A[i][l]*z+(A[i][k]+A[i][l])*y*z/2
        x=p[j]
        out.append(-A[i][j]*x*(h+1/(1+x))/2-b)
    return np.array(out)
def solve(q):
    for _ in range(75):
        f=calc(q)
        if np.linalg.norm(f,np.inf)<1e-8:
            return q
        h=1e-6
        J=np.column_stack([(calc(q+v*h)-calc(q-v*h))/(2*h) for v in np.eye(4)])
        try:
            step=np.linalg.solve(J,f)
        except np.linalg.LinAlgError:
            return None
        for k in range(20):
            u=q-step*(0.5**k)
            if np.min(u)>0 and np.linalg.norm(calc(u))<np.linalg.norm(f):
                q=u
                break
        else:
            return None
    return None
print("pid",os.getpid(),flush=True)
from itertools import product
found=[]
for a,b,c in product((0.05,0.5,2,8,50,200),(0.3,1,2,20),(0.001,0.01,0.07)):
    q=solve(np.array([0.5*a*b,a*b,c*a,a]))
    if q is None or min(q)<1e-6 or any(max(abs(q-t))<1e-5 for t in found):
        continue
    found.append(q)
    print("odds",q,"residual",calc(q),flush=True)
    for i in range(4):
        j=i^1
        k=2 if i<2 else 0
        l=k+1
        y,z=q[k],q[l]
        print("inactive test",i+1,3*(-A[i][j])*q[j]*((1+y)*(1+z)-1/(1+q[j]))-(A[i][k]+A[i][l])*y*z,flush=True)

