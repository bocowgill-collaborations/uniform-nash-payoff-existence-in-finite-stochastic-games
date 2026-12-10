#!/usr/bin/env python3
"""Replay the scalar obstruction proof using a prebuilt mathlib cache.

Usage: python3 replay_lean.py --project /path/to/prebuilt/formal-conjectures
Optional: --source PayoffBoundary.lean --log /path/to/replay.jsonl
          --lean /path/to/lean-4.33.1/bin/lean
The package cache is read-only. No build, download or Lean server is started.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import signal
import subprocess
import tempfile
import time
from datetime import datetime, timezone


HERE = Path(__file__).resolve().parent
VERSION = "4.33.1"
CPU_SECONDS = 55
WALL_SECONDS = 75
MEMORY_MB = 2200


def cpu_limit():
    resource.setrlimit(resource.RLIMIT_CPU, (CPU_SECONDS, CPU_SECONDS + 5))


def group_exists(pgid):
    try:
        os.killpg(pgid, 0)
        return True
    except ProcessLookupError:
        return False


def drain_group(pgid):
    for sig in (signal.SIGTERM, signal.SIGKILL):
        if not group_exists(pgid):
            return
        os.killpg(pgid, sig)
        deadline = time.monotonic() + 3
        while group_exists(pgid) and time.monotonic() < deadline:
            time.sleep(0.05)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", type=Path, required=True)
    parser.add_argument("--source", type=Path, default=HERE / "QuittingObstruction.lean")
    parser.add_argument("--lean", type=Path, default=Path.home() / ".elan/toolchains" /
                        ("leanprover--lean4---v" + VERSION) / "bin/lean")
    parser.add_argument("--log", type=Path, default=HERE / "lean_replay.jsonl")
    parser.add_argument("--module-root", type=Path)
    parser.add_argument("--olean", type=Path)
    parser.add_argument("--import-dir", type=Path)
    args = parser.parse_args()
    packages = args.project.resolve() / ".lake/packages"
    if (packages / "mathlib/lean-toolchain").read_text().strip() != "leanprover/lean4:v" + VERSION:
        parser.error("cache must use mathlib's Lean " + VERSION + " toolchain")
    libraries = sorted(packages.glob("*/.lake/build/lib/lean"))
    if not (packages / "mathlib/.lake/build/lib/lean/Mathlib.olean").exists():
        parser.error("expected a prebuilt mathlib package in the project")
    source = args.source.resolve()
    args.lean = args.lean.resolve()
    cmd = [str(args.lean), "-j1", "-T350000", "-M" + str(MEMORY_MB), "-DwarningAsError=true", str(source)]
    if args.module_root:
        cmd[1:1] = ["-R", str(args.module_root.resolve())]
    if args.olean:
        cmd[1:1] = ["-o", str(args.olean.resolve())]
    deps = {}
    for lib in libraries:
        pkg = lib.parents[3]
        deps[pkg.name] = subprocess.check_output(
            ["git", "-C", str(pkg), "rev-parse", "HEAD"], text=True).strip()
    env = os.environ.copy()
    if args.import_dir:
        libraries.insert(0, args.import_dir.resolve())
    env["LEAN_PATH"] = os.pathsep.join(map(str, libraries))
    started = time.monotonic()
    initial_cpu = resource.getrusage(resource.RUSAGE_CHILDREN)
    record = {
        "started_utc": datetime.now(timezone.utc).isoformat(),
        "wrapper_pid": os.getpid(), "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "command": cmd, "package_revisions": deps, "wall_cap_seconds": WALL_SECONDS,
        "cpu_cap_seconds": CPU_SECONDS, "lean_memory_cap_mb": MEMORY_MB,
    }
    with tempfile.TemporaryFile() as output:
        proc = subprocess.Popen(cmd, env=env, cwd=HERE, stdout=output, stderr=subprocess.STDOUT,
                                start_new_session=True, preexec_fn=cpu_limit)
        record["lean_pid"] = proc.pid
        try:
            proc.wait(timeout=WALL_SECONDS)
        except subprocess.TimeoutExpired:
            os.killpg(proc.pid, signal.SIGTERM)
            try:
                proc.wait(timeout=3)
            except subprocess.TimeoutExpired:
                os.killpg(proc.pid, signal.SIGKILL)
                proc.wait(timeout=3)
        finally:
            drain_group(proc.pid)
        final_cpu = resource.getrusage(resource.RUSAGE_CHILDREN)
        cpu = (final_cpu.ru_utime - initial_cpu.ru_utime) + (final_cpu.ru_stime - initial_cpu.ru_stime)
        record.update(exit_code=proc.returncode, process_group_gone=not group_exists(proc.pid),
                      elapsed_seconds=round(time.monotonic() - started, 3), cpu_seconds=round(cpu, 3))
        output.seek(0)
        result = output.read().decode(errors="replace")
    if proc.returncode == 0:
        record["compiler_output"] = result
    with args.log.open("a", encoding="utf-8") as log:
        print(json.dumps(record, sort_keys=True), file=log)
    print(result, end="")
    print(f"Lean PID {proc.pid}, exit {proc.returncode}, CPU {cpu:.2f}s, "
          f"wall {record['elapsed_seconds']}s, process group gone: {record['process_group_gone']}")
    raise SystemExit(0 if proc.returncode == 0 and record["process_group_gone"] else 1)


if __name__ == "__main__":
    main()
