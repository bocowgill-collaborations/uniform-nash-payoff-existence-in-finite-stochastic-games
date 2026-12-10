#!/usr/bin/env python3
"""Bounded exploratory search in Simon's four-player game, restricted to rotating hazards."""
import json
import os
import resource
import signal
import time
from pathlib import Path

for name in ["OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"]:
    os.environ[name] = "1"
resource.setrlimit(resource.RLIMIT_CPU, (20, 22))
signal.alarm(30)
start = time.monotonic()
from itertools import product
import numpy as np
from scipy.optimize import least_squares

def evaluate(hazards, shift):
    p = np.asarray(hazards)
    pred, partner, succ = (np.roll(p, k) for k in (1, 2, 3))
    quit_payoff = (1-succ)*(99-98*(1-pred)*(1-partner))-succ
    reward = p*quit_payoff + (1-p)*100*partner
    survival = np.prod(1-p)
    value = sum(survival**j*np.roll(reward, j*shift) for j in range(4))/(1-survival**4)
    rival_survival = np.array([np.prod(np.delete(1-p,i)) for i in range(4)])
    waiting = 100*partner + rival_survival*np.roll(value, shift)
    return value, quit_payoff-waiting

report = {"pid": os.getpid(), "cwd": os.getcwd(), "wall_cap": 30, "cpu_cap": 20, "blas_threads": 1, "roots": [], "evaluated_starts": 0}
log = Path(__file__).with_name("simon_search.json")
def save():
    report["elapsed_seconds"] = round(time.monotonic()-start, 3)
    log.write_text(json.dumps(report, indent=2)+"\n")
save()
best = None
for shift in (1, -1, 2, 0):
    for active in ((0,1,2),(0,1),(0,2),(0,1,2,3)):
        for seed in ((.13,.56,.80,.31),(.76,.22,.06,.90),(.3,.3,.3,.3),(.06,.87,.24,.35),(.90,.05,.55,.02)):
            idx = list(active)
            def residual(rates):
                full = np.zeros(4)
                full[idx] = rates
                value, gain = evaluate(full, shift)
                return gain[idx]
            sol = least_squares(residual, np.array(seed[:len(idx)]), bounds=(1e-6,1-1e-6), max_nfev=55, gtol=1e-11, xtol=1e-11, ftol=1e-11)
            full = np.zeros(4); full[idx] = sol.x
            value, gain = evaluate(full, shift)
            error = max(float(np.max(abs(gain[idx]))), float(np.max(gain)))
            report["evaluated_starts"] += 1
            if best is None or error < best["residual"]:
                best = {"shift":shift, "rates":full.tolist(), "residual":error, "value":value.tolist()}
                report["best"]=best
            if error < 1e-6 and min(sol.x)>1e-4 and max(sol.x)<1-1e-4:
                report["roots"].append({"shift":shift,"rates":full.tolist(),"value":value.tolist(),"residual":error})
                save()
                break
    save()
report["completed"]=True
save()
print(json.dumps(report))
