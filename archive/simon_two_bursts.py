"""Two genuine triples separated by two repeated adjacent pairs, then rotate backward."""
import json
import os
import resource
import signal
import sys
import time
from pathlib import Path

for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[name] = "1"
resource.setrlimit(resource.RLIMIT_CPU, (27, 29))
signal.alarm(36)
start = time.monotonic()
focus = "--focus" in sys.argv
refine = "--refine" in sys.argv or focus
tag = "_focus" if focus else "_refined" if refine else ""
out = Path(__file__).with_name("simon_two_bursts"+tag+".json")
report = {"pid":os.getpid(),"cpu_cap":27,"wall_cap":36,"threads":1,"attempts":0,
          "solutions":[],"completed":False}
def save():
    report["elapsed_seconds"] = round(time.monotonic()-start,3)
    out.write_text(json.dumps(report,indent=2)+"\n")
save()
import numpy as np
from scipy.optimize import least_squares

def pair_table(count, xf, y1):
    # xf and yf are formal hazards one pair step past the end of the run.
    k = np.arange(count)
    factor = np.exp((count-k)*np.log(99/98))
    x = xf / (98*(factor-1)*xf + factor)
    def middle(at):
        damp = np.exp2(-at)
        return y1*damp/((1-2*y1)+2*y1*damp)
    y = middle(k)
    p = np.zeros((count,4),dtype=np.result_type(xf,y1))
    p[:,0],p[:,1] = x,y
    return p, middle(float(count))

def triple(x,y,z):
    return np.array([[x,y,z,0]])

def fit_model(par, n, k, check=False):
    # Four parameters give the terminal and initial probabilities of the two
    # pair runs. The other two choose one participant at each triple.
    xa, zb, xf_a, xf_b, y1_a, y1_b = par * [0.0002,0.01,1,1,1,1]
    pa, yf_a = pair_table(n,xf_a,y1_a)
    pb, yf_b = pair_table(k,xf_b,y1_b)
    za = (49*xa+yf_b)/(1+49*xa)
    ya = (xf_b-xa)/(1-xa)
    xb = (xf_a+zb/49)/(1-zb)
    yb = (yf_a+49*zb)/(1+49*zb)
    t1,t2 = triple(xa,ya,za),triple(xb,yb,zb)
    block = np.concatenate((t1,pa,t2,pb))
    others = np.log1p(-block)
    others = others.sum(axis=1,keepdims=True)-others
    end = np.cumsum(others,axis=0)
    rw = (100*block[:,[2,3,0,1]]*np.exp(end-others)).sum(axis=0)
    log_survival = end[-1]
    # A full cycle consists of four successively rotated copies of the block.
    running = np.zeros(4,dtype=par.dtype)
    reward = np.zeros(4,dtype=par.dtype)
    for rotation in range(4):
        reward += np.exp(running)*np.roll(rw,-rotation)
        running += np.roll(log_survival,-rotation)
    initial = reward / -np.expm1(running)
    end_value = np.roll(initial,-1)
    t2_start = n+1
    # Vectorized value at T2, with the endpoint supplied by cyclic rotation.
    suffix = others[t2_start:]
    sums = np.cumsum(suffix,axis=0)
    second = (100*block[t2_start:,[2,3,0,1]]*np.exp(sums-suffix)).sum(axis=0)+np.exp(sums[-1])*end_value
    equations = []
    for atom, pairs, reserve in ((t1[0],pa,initial),(t2[0],pb,second)):
        x,y,z = atom[:3]
        a,b,c = atom[:3]/(1-atom[:3])
        equations.extend([2*pairs[0,1]-b-c-101*b*c,
                          (99-c)*a-c-98*pairs[0,0],
                          1+98*(x+y-x*y)-reserve[2]])
    if not check:
        return np.array(equations)
    val = end_value
    maxgain = 0
    maxactive = 0
    offender = None
    for index in reversed(range(len(block))):
        p, log = block[index],others[index]
        val = 100*p[[2,3,0,1]]+np.exp(log)*val
        gain = 100*(1-p[[1,2,3,0]])-1-98*np.exp(log)-val
        maxactive = max(maxactive,float(abs(gain[p>0]).max()))
        if gain.max()>maxgain:
            maxgain=float(gain.max())
            offender = dict(index=index, player=int(gain.argmax()),rates=p.tolist(),reservation=val.tolist())
    return dict(equation_error=float(max(abs(np.array(equations)))),active_error=maxactive,
                incentive_error=maxgain, triplets=[t1[0].tolist(),t2[0].tolist()],
                params=par.tolist(),offender=offender)

rng = np.random.default_rng(79572)
patterns = ((48,2),(160,4),(320,4),(480,3),(640,4),(800,4),(480,8),(320,8),
            (240,12),(520,2),(640,8),(320,12),(160,16),(64,20))
warm = None
if refine:
    original_name = "simon_two_bursts_refined.json" if focus else "simon_two_bursts.json"
    orig = json.loads(Path(__file__).with_name(original_name).read_text())
    warm = np.array(orig["best_full"]["params"])
    patterns = [(n,k) for n in (640,480,320,800,160,80,40,240,720,960,1100)
                for k in (8,6,10,4,12,2,14,16,18,1,20)]
    if focus:
        patterns = [(n,k) for n in (470,460,450,440,430,420,490,500,510,410,400,390,380,370,360,350,340)
                    for k in (12,11,13,10,14,9,15)]
    report["distinct"] = []
for n,k in patterns:
    for seed in range(1 if refine else 3):
        if time.monotonic()-start > 22:
            break
        init = warm if refine else rng.uniform([.1,.02,.015,.06,.02,.025],[.9,.87,.15,.43,.38,.39])
        fun = lambda v: fit_model(v,n,k)
        sol = least_squares(fun,init,jac="cs",bounds=([1e-7,1e-7,.0005,.0005,1e-6,1e-6],
                [1.1,1.01,.18,.50,.48,.48]),max_nfev=140,
                xtol=1e-13,ftol=1e-13,gtol=1e-13)
        ans = fit_model(sol.x,n,k,check=True)
        ans.update(first_pair_count=n,second_pair_count=k)
        report["attempts"] += 1
        if "best_equations" not in report or ans["equation_error"]<report["best_equations"]["equation_error"]:
            report["best_equations"]=ans
        err = max(ans["active_error"],ans["incentive_error"])
        if refine:
            report["distinct"].append([n,k,ans["equation_error"],err,ans["offender"]])
        if err < report.get("best_full_error",1e9):
            report.update(best_full_error=err,best_full=ans)
        if err<1e-7:
            report["solutions"].append(ans)
        save()
    if time.monotonic()-start > 22:
        break
report["completed"]=True
save()
print(report["attempts"],report["best_equations"],report["best_full_error"])
