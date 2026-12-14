import os
from pathlib import Path
import re
import signal
import subprocess
import shutil
import sys
import time

root = Path(sys.argv[1]).resolve()
project = root / "uniform-equilibrium-supplement" / "lean"
tool = Path(os.environ.get("FC7957_LEAN_BIN",
                           root / "lean-4.37.0-rc2-darwin_aarch64" / "bin")).resolve()
roots = sorted({
    module for tree in (project / "UniformEquilibrium", project / "QuittingGames", root / "fc")
    for path in tree.rglob("*.lean")
    for module in re.findall(r"(?m)^(?:public |private |meta )?import (Mathlib\.[\w.]+)", path.read_text())
})
roots.extend((
    "Mathlib.Probability.ProbabilityMassFunction.Integrals",
    "Mathlib.Probability.Kernel.Composition.IntegralCompProd",
))
options = dict(os.environ, PATH=str(tool) + os.pathsep + os.environ["PATH"],
               MATHLIB_CACHE_DIR=str(root / "cache"), MATHLIB_CACHE_PARALLEL_MAX="2",
               LEAN_NUM_THREADS="1")
if len(sys.argv) > 2 and sys.argv[2] == "full":
    roots = ["Mathlib"]
with (root / ("cache-full.log" if roots == ["Mathlib"] else "cache.log")).open("w") as log:
    job = subprocess.Popen([str(tool / "lake"), "exe", "cache", "get", *roots],
                           cwd=project, env=options, stdout=log, stderr=subprocess.STDOUT,
                           start_new_session=True)
    print(f"Mathlib cache job PID/PGID {job.pid}, {len(roots)} requested roots", flush=True)
    def stop(signum, frame):
        os.killpg(job.pid, signal.SIGTERM)
        try:
            job.wait(timeout=8)
        except subprocess.TimeoutExpired:
            os.killpg(job.pid, signal.SIGKILL)
            job.wait()
        raise SystemExit(128 + signum)
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    try:
        deadline = time.monotonic() + 600
        while job.poll() is None:
            if shutil.disk_usage(root).free < 1200 * 2**20:
                print("Stopping cache at the 1200 MiB free-space floor", flush=True)
                stop(signal.SIGTERM, None)
            if time.monotonic() >= deadline:
                raise subprocess.TimeoutExpired(job.args, 600)
            time.sleep(4)
        raise SystemExit(job.returncode)
    except subprocess.TimeoutExpired:
        stop(signal.SIGTERM, None)
