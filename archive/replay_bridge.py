#!/usr/bin/env python3
"""Check GameBridge.lean against PR 7964 from an existing local Git object and built mathlib.

Example: python3 replay_bridge.py --project /path/to/prebuilt/formal-conjectures
If the frozen commit lives in a different checkout, add --repository /path/to/that/checkout.
Add --payoffs for the expected-average obstruction or --windows for the general finite-window theorem.
Use --simon-periodic to check SimonPeriodic.lean and its four frozen FC dependencies.
Omit --cache to create and remove a fresh temporary FC cache for this replay.
"""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
FROZEN = "326cddb8eee07ae19c82d4adee81af8288eac55b"
MODULE = Path("FormalConjecturesForMathlib/GameTheory/StochasticGame/Basic.lean")


def main():
    parse = argparse.ArgumentParser(description=__doc__)
    parse.add_argument("--project", required=True, type=Path)
    parse.add_argument("--repository", type=Path)
    parse.add_argument("--cache", type=Path, help="Optional reusable directory for the frozen module")
    parse.add_argument("--prepare-only", action="store_true")
    mode = parse.add_mutually_exclusive_group()
    mode.add_argument("--payoffs", action="store_true", help="Verify the expected-average obstruction")
    mode.add_argument("--windows", action="store_true", help="Verify the finite-window theorem")
    mode.add_argument("--simon-periodic", action="store_true", help="Verify the periodic Simon-game certificate interface")
    args = parse.parse_args()
    repo = args.repository or args.project
    def frozen(path):
        return subprocess.check_output(["git", "-C", str(repo), "show", FROZEN + ":" + str(path)])
    deps = args.project / ".lake/packages"
    for pkg in json.loads(frozen("lake-manifest.json"))["packages"]:
        checkout = deps / pkg["name"]
        actual = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"],
                                         text=True).strip()
        if actual != pkg["rev"]:
            raise SystemExit(f"Dependency revision differs for {pkg['name']}")
    with tempfile.TemporaryDirectory() as temp:
        cache = (args.cache or Path(temp)).resolve()
        log = "average_lean_replay.jsonl" if args.payoffs else "bridge_lean_replay.jsonl"
        if args.windows:
            log = "window_lean_replay.jsonl"
        if args.simon_periodic:
            log = "simon_periodic_lean_replay.jsonl"
        command = [sys.executable, str(HERE / "replay_lean.py"), "--project", str(args.project),
                   "--log", str(HERE / log), "--import-dir", str(cache)]
        modules = [(MODULE, frozen(MODULE))]
        if args.payoffs or args.windows or args.simon_periodic:
            for name in ("FormalConjecturesForMathlib/Probability/BoundedPayoffs.lean",
                         "FormalConjecturesForMathlib/GameTheory/StochasticGame/Payoffs.lean",
                         "FormalConjecturesForMathlib/GameTheory/StochasticGame/Equilibrium.lean"):
                modules.append((Path(name), frozen(name)))
        if args.payoffs:
            # Lean's module mode requires every imported module to use the new header.
            # Keep the published standalone source intact and expose its same declarations.
            scalar = (HERE / "QuittingObstruction.lean").read_text()
            scalar = "module\n\n" + scalar.replace("import Mathlib.", "public import Mathlib.")
            scalar = scalar.replace("open Finset Filter Topology",
                                    "@[expose] public section\n\nopen Finset Filter Topology", 1)
            modules.append((Path("QuittingScalarModule.lean"), scalar.encode()))
        if args.payoffs or args.windows:
            modules.append((Path("GameBridge.lean"), (HERE / "GameBridge.lean").read_bytes()))
        for module, code in modules:
            base = cache / module
            base.parent.mkdir(exist_ok=True, parents=True)
            olean = base.with_suffix(".olean")
            if not base.exists() or code != base.read_bytes() or not olean.exists():
                base.write_bytes(code)
                subprocess.run(command + ["--source", str(base), "--module-root", str(cache),
                                          "--olean", str(olean)], check=True)
        if not args.prepare_only:
            target = "ExpectedAverageBridge.lean" if args.payoffs else "GameBridge.lean"
            if args.windows:
                target = "FiniteWindow.lean"
            if args.simon_periodic:
                target = "SimonPeriodic.lean"
            subprocess.run(command + ["--source", str(HERE / target)], check=True)


if __name__ == "__main__":
    main()
