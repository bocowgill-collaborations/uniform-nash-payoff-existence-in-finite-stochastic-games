#!/usr/bin/env python3
"""Two prescribed phases per cyclic relabeling, testing a burst followed by solo drift."""
import json
import os
import resource
import signal
import time
from pathlib import Path

for key in ["OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"]:
    os.environ[key] = "1"
resource.setrlimit(resource.RLIMIT_CPU, (25, 27))
signal.alarm(32)
started = time.monotonic()
report = {"pid": os.getpid(), "cpu_cap": 25, "wall_cap": 32, "threads": 1,
          "completed": False, "attempts": 0, "solutions": []}
log = Path(__file__).with_name("simon_burst.json")
def save():
    report["elapsed_seconds"] = round(time.monotonic()-started, 3)
    log.write_text(json.dumps(report, indent=2)+"\n")
save()
import numpy as np
from scipy.optimize import least_squares

def step(p):
    pred, partner, succ = (p[[3,0,1,2]],p[[2,3,0,1]],p[[1,2,3,0]])
    q = (1-succ)*(99-98*(1-pred)*(1-partner))-succ
    c = 100*partner
    h = np.prod(1-p)
    return q, c, h, p*q+(1-p)*c

def evaluate(p, s, shift, solo):
    q, c, h, r = step(p)
    # A single player may quit in the following interval with total probability s.
    solo_payoff = np.zeros(4)
    solo_payoff[solo] = 1
    solo_payoff[(solo+2)%4] = 100
    hblock = h*(1-s)
    reward = r + h*s*solo_payoff
    perm = (np.arange(4)-shift)%4
    value = (reward + hblock*reward[perm] + hblock**2*reward[perm[perm]]
             + hblock**3*reward[perm[perm[perm]]])/(1-hblock**4)
    postsolo = value[perm]
    presolo = s*solo_payoff+(1-s)*postsolo
    gain = q-c-h/(1-p)*presolo
    return gain, value, presolo, postsolo

initials = [(0.04,0.66,0.015,0.08,.43),(.61,.27,.04,.11,.10),
            (.02,.01,.64,.65,.70),(.37,.08,.25,.53,.83),
            (.77,.02,.49,.17,.15),(.21,.14,.04,.05,.32)]
for shift in (1,-1,2):
    for active in ((0,1,2,3),(0,1,2),(0,1)):
        for solo in range(4):
            idx = list(active)
            for init in initials:
                def residual(x):
                    p = np.zeros(4, dtype=x.dtype)
                    p[idx] = x[:-1]
                    gain, value, presolo, postsolo = evaluate(p,x[-1],shift,solo)
                    return np.append(gain[idx],postsolo[solo]-1)
                guess = [init[i] for i in idx]+[init[-1]]
                sol = least_squares(residual,guess,jac="cs",bounds=(1e-6,.999999),
                                    max_nfev=90,ftol=1e-12,xtol=1e-12,gtol=1e-12)
                report["attempts"] += 1
                p = np.zeros(4)
                p[idx]=sol.x[:-1]
                gain, value, presolo, postsolo = evaluate(p,sol.x[-1],shift,solo)
                error = max(np.max(np.abs(residual(sol.x))), np.max(gain),
                            1-np.min(presolo), 1-np.min(postsolo))
                if "best" not in report or error<report["best"]["error"]:
                    report["best"]={"shift":shift,"solo":solo,"rates":p.tolist(),"solo_prob":sol.x[-1],
                                    "value":value.tolist(),"error":error}
                if error<1e-6 and np.min(sol.x)>1e-4 and np.max(sol.x)<.9999:
                    report["solutions"].append(report["best"].copy())
                    break
            save()
report["completed"]=True
save()
print(json.dumps(report))
