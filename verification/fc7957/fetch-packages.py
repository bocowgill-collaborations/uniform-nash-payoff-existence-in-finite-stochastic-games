import json
import os
from pathlib import Path
import subprocess
import sys

base = Path(sys.argv[1]).resolve() / "uniform-equilibrium-supplement" / "lean"
manifest = json.loads((base / "lake-manifest.json").read_text())
dest = base / manifest["packagesDir"]
dest.mkdir(parents=True, exist_ok=True)

def git(folder, *args, capture=False):
    p = subprocess.Popen(
        ["git", "-c", "gc.auto=0", "-c", "maintenance.auto=false", *args],
        cwd=folder, stdout=subprocess.PIPE if capture else None, text=True,
        env=dict(os.environ, GIT_TERMINAL_PROMPT="0"),
    )
    print("git PID", p.pid, args[0], folder.name, flush=True)
    try:
        out, _ = p.communicate(timeout=90)
    except subprocess.TimeoutExpired:
        p.terminate()
        try:
            p.wait(timeout=8)
        except subprocess.TimeoutExpired:
            p.kill()
            p.wait()
        raise
    if p.returncode:
        raise SystemExit(p.returncode)
    return out.strip() if capture else None

for pkg in manifest["packages"]:
    folder = dest / pkg["name"]
    folder.mkdir(exist_ok=True)
    if not (folder / ".git").exists():
        git(folder, "init", "-q")
        git(folder, "remote", "add", "origin", pkg["url"])
    git(folder, "fetch", "-q", "--depth=1", "--no-tags", "origin", pkg["rev"])
    git(folder, "checkout", "-q", "--detach", pkg["rev"])
    if git(folder, "rev-parse", "HEAD", capture=True) != pkg["rev"]:
        raise RuntimeError(f'{pkg["name"]}: wrong checkout')
    print("Pinned", pkg["name"], pkg["rev"], flush=True)
