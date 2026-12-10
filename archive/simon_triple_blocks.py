"""Bounded search for blocks of triple atoms, each block rotated one seat backward."""
import json
import os
import resource
import signal
import time
from pathlib import Path

for key in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS",
            "VECLIB_MAXIMUM_THREADS", "NUMEXPR_NUM_THREADS"):
    os.environ[key] = "1"
resource.setrlimit(resource.RLIMIT_CPU, (24, 26))
signal.alarm(32)
start = time.monotonic()
report = {"pid": os.getpid(), "cpu_cap": 24, "wall_cap": 32, "threads": 1,
          "completed": False, "blocks": []}
output = Path(__file__).with_suffix(".json")
def save():
    report["elapsed_seconds"] = round(time.monotonic() - start, 3)
    output.write_text(json.dumps(report, indent=2) + "\n")
save()
import numpy as np
from scipy.optimize import least_squares

def values(block):
    # Forever-wait reservation rewards from each phase. The four blocks rotate
    # seats by -1. Joint survival against all three rivals is geometric in cycles.
    length = len(block)
    p = np.concatenate([np.roll(block, -k, axis=1) for k in range(4)])
    partner = p[:, (2, 3, 0, 1)]
    log_r = np.log1p(-p)
    log_rivals = log_r.sum(axis=1, keepdims=True) - log_r
    end = np.cumsum(log_rivals, axis=0)
    init = (100 * partner * np.exp(end - log_rivals)).sum(axis=0) / -np.expm1(end[-1])
    node = np.roll(init, -1)
    reservation = np.zeros_like(block)
    for t in reversed(range(length)):
        node = 100 * partner[t] + np.exp(log_rivals[t]) * node
        reservation[t] = node
    succ = block[:, (1, 2, 3, 0)]
    quit_now = 100 * (1-succ) - 1 - 98 * np.exp(log_rivals[:length])
    return quit_now - reservation, reservation

rng = np.random.default_rng(7957)
for length in (2, 3, 4, 6, 8):
    active = np.zeros((length, 4), dtype=bool)
    active[:, :3] = True
    def expand(x):
        block = np.zeros((length, 4), dtype=x.dtype)
        block[active] = x
        return block
    def residual(x):
        deviations, _ = values(expand(x))
        return deviations[active]
    record = {"length": length, "starts": 0, "min_error": None}
    report["blocks"].append(record)
    for count in range(6):
        if time.monotonic() - start > 20:
            break
        guess = rng.uniform(.01, .47, (length, 3))
        guess[0, 0] = rng.uniform(.001, .018) * guess[0, 2]
        guess[1:, 2] = rng.uniform(.001, .018) * guess[1:, 1]
        fit = least_squares(residual, guess.ravel(), jac="cs", bounds=(1e-9, .51),
                            max_nfev=90, gtol=1e-11, ftol=1e-11, xtol=1e-11)
        block = expand(fit.x)
        deviations, reservation = values(block)
        err = float(max(abs(deviations[active]).max(), deviations.max()))
        record["starts"] += 1
        if record["min_error"] is None or err < record["min_error"]:
            record.update(min_error=err, rates=block.tolist(), reservation=reservation.tolist())
        save()
    if time.monotonic() - start > 20:
        break
report["completed"] = True
save()
print([(r["length"], r["starts"], r["min_error"]) for r in report["blocks"]])
