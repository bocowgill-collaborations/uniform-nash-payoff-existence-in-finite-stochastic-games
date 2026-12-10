"""Fit one triple, followed by a run of one adjacent pair, then rotate seats."""
import json
import os
import resource
import signal
import time
from pathlib import Path

for key in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[key] = "1"
resource.setrlimit(resource.RLIMIT_CPU, (22, 24))
signal.alarm(30)
start = time.monotonic()
report = {"pid": os.getpid(), "cpu_cap": 22, "wall_cap": 30, "threads": 1,
          "completed": False, "calendars": [], "solutions": []}
output = Path(__file__).with_suffix(".json")
def save():
    report["elapsed_seconds"] = round(time.monotonic()-start, 3)
    output.write_text(json.dumps(report, indent=2)+"\n")
save()
import numpy as np
from scipy.optimize import least_squares

def evaluate(x, count, first, shift):
    base = np.zeros((count+1, 4), dtype=x.dtype)
    base[0,:3] = x[:3]
    # Consecutive pair indifferences; use opposite endpoints for numerical stability.
    a, b = x[3], x[4]
    for k in range(count):
        base[count-k,first] = a
        base[k+1,first+1] = b
        a = 98*a/(99+98*a)
        b = b/(2*(1-b))
    p = np.concatenate([np.roll(base,k*shift,axis=1) for k in range(4)])
    logs = np.log1p(-p)
    other = logs.sum(axis=1,keepdims=True)-logs
    partner = p[:, (2,3,0,1)]
    end = np.cumsum(other,axis=0)
    u = (100*partner*np.exp(end-other)).sum(axis=0)/-np.expm1(end[-1])
    u = np.roll(u,shift)
    reserve = np.zeros_like(base)
    for t in reversed(range(count+1)):
        u = 100*partner[t]+np.exp(other[t])*u
        reserve[t] = u
    q = 100*(1-base[:,(1,2,3,0)])-1-98*np.exp(other[:count+1])
    gain = q-reserve
    return np.r_[gain[0,:3],gain[-1,first:first+2]], gain, base, reserve

rng = np.random.default_rng(79571)
for count in (1, 2, 4, 8, 16, 32, 64, 128):
    for first, shift in ((0,-1),(1,1)):
        row = {"pair_count":count,"first":first,"shift":shift,"starts":0,"error":None}
        report["calendars"].append(row)
        for seed in range(5):
            if time.monotonic()-start > 18:
                break
            def mismatch(x):
                return evaluate(x,count,first,shift)[0]
            guess = rng.uniform(.005,.49,5)
            guess[2 if first==0 else 0] *= .015
            fit = least_squares(mismatch,guess,jac="cs",bounds=(1e-9,[.51,.50,.50,.50,.50]),
                                max_nfev=85,gtol=1e-12,xtol=1e-12,ftol=1e-12)
            dif, gains, base, values = evaluate(fit.x,count,first,shift)
            active = base>0
            error = float(max(np.max(abs(gains[active])),np.max(gains)))
            row["starts"] += 1
            if row["error"] is None or error<row["error"]:
                row.update(error=error,parameters=fit.x.tolist(),value=values[0].tolist())
            if error<1e-7:
                report["solutions"].append(row.copy())
            save()
    if time.monotonic()-start>18:
        break
report["completed"]=True
save()
print([(r["pair_count"],r["first"],r["error"]) for r in report["calendars"]])
