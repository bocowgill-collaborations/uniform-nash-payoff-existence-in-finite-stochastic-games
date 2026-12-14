"""Elaborate the pinned source closure serially in an isolated object directory."""
import argparse
from graphlib import TopologicalSorter
import hashlib
import json
import os
import re
from pathlib import Path
import signal
import subprocess
import time
import tomllib

parser = argparse.ArgumentParser()
parser.add_argument("scratch", type=Path)
parser.add_argument("mode", choices=["representation", "upstream", "bridge", "file", "external"])
parser.add_argument("file", nargs="?", type=Path)
parser.add_argument("--seconds", type=int, default=1200)
args = parser.parse_args()
root = args.scratch.resolve()
source = root / "uniform-equilibrium-supplement" / "lean"
fc = root / "fc"
record = Path(__file__).resolve().parent
binary = Path(os.environ.get("FC7957_LEAN_BIN",
                             root / "lean-4.37.0-rc2-darwin_aarch64" / "bin")).resolve()
objects = root / "objects"
objects.mkdir(exist_ok=True)
packages = sorted((source / ".lake/packages").glob("*/.lake/build/lib/lean"))
libraries = os.pathsep.join(str(p) for p in (objects, *packages))
sources = os.pathsep.join(str(p) for p in (source, fc, record, *(p.parents[3] for p in packages)))
env = dict(os.environ, LEAN_PATH=libraries, PATH=str(binary) + os.pathsep + os.environ["PATH"],
           LEAN_NUM_THREADS="1")
env.pop("LEAN_SYSROOT", None)
project_options = tomllib.loads((source / "lakefile.toml").read_text())["leanOptions"]

def settings(table, prefix=""):
    for k, v in table.items():
        if isinstance(v, dict):
            yield from settings(v, prefix + k + ".")
        else:
            yield f"-D{prefix}{k}={str(v).lower() if isinstance(v, bool) else v}"

default_flags = ["-j1", "-M3072"]
endpoint_flags = ["-j1", "-M8192"]
upstream_flags = [*endpoint_flags, *settings(project_options)]
deadline = time.monotonic() + args.seconds
child = None
pid_file = root / "rebuild.pid"

def stop(signum, frame):
    if child is not None and child.poll() is None:
        os.killpg(child.pid, signal.SIGTERM)
        try:
            child.wait(timeout=8)
        except subprocess.TimeoutExpired:
            os.killpg(child.pid, signal.SIGKILL)
            child.wait()
    pid_file.unlink(missing_ok=True)
    raise SystemExit(128 + signum)

signal.signal(signal.SIGTERM, stop)
signal.signal(signal.SIGINT, stop)

def run(arguments, *, cwd=source, run_env=env, output=subprocess.PIPE, cap=180):
    global child
    remaining = min(deadline - time.monotonic(), cap)
    if remaining <= 0:
        raise TimeoutError("Replay time limit")
    child = subprocess.Popen([str(binary / arguments[0]), *map(str, arguments[1:])],
                             cwd=cwd, env=run_env, stdout=output, stderr=subprocess.PIPE,
                             text=True, start_new_session=True)
    pid_file.write_text(f"{os.getpid()} {child.pid} {arguments[0]} {arguments[-1]}\n")
    try:
        out, err = child.communicate(timeout=remaining)
    except subprocess.TimeoutExpired:
        print(f"Time limit during {arguments}", flush=True)
        stop(signal.SIGTERM, None)
    finally:
        if child.poll() is not None:
            pid_file.unlink(missing_ok=True)
    if child.returncode:
        raise RuntimeError(f"{arguments!r} exited {child.returncode}\n{out or ''}{err}")
    return (out or "") + err

def compile_file(path, base, flags, *, target=None):
    path = path.resolve()
    out = target or objects / path.relative_to(base).with_suffix(".olean")
    out.parent.mkdir(parents=True, exist_ok=True)
    messages = run(["lean", *flags, "-o", out, path], cwd=base)
    if not out.is_file() or "uses 'sorry'" in messages or "sorryAx" in messages:
        raise RuntimeError(f"Incomplete proof in {path}\n{messages}")
    return messages

def source_closure(target):
    graph, remaining = {}, {target}
    while remaining:
        path = remaining.pop()
        out = run(["lean", "--src-deps", path], run_env=dict(env, LEAN_SRC_PATH=sources))
        depends = {Path(p) for p in out.splitlines() if p.startswith(str(source) + "/")
                   and not p.startswith(str(source / ".lake") + "/")}
        graph[path] = depends
        remaining.update(depends - graph.keys())
    return graph

def fc_build():
    probability = "FormalConjecturesForMathlib/Probability"
    stochastic = "FormalConjecturesForMathlib/GameTheory/StochasticGame"
    for name in (f"{probability}/BoundedPayoffs", f"{stochastic}/Basic",
                 f"{stochastic}/Payoffs", f"{stochastic}/Equilibrium", f"{stochastic}/UniformDiscount"):
        print(compile_file(fc / (name + ".lean"), fc, default_flags), end="")
        print("FC compiled", name, flush=True)

print(run(["lean", "--version"]).strip(), flush=True)
if args.mode in {"representation", "upstream"}:
    target = source / ("UniformEquilibrium/Game.lean" if args.mode == "representation"
                       else "UniformEquilibrium.lean")
    graph = source_closure(target)
    order = list(TopologicalSorter({p: sorted(graph[p]) for p in sorted(graph)}).static_order())
    before = {p: hashlib.sha256(p.read_bytes()).digest() for p in order}
    print(f"Found {len(order)} source modules for {target.name}", flush=True)
    for j, path in enumerate(order, 1):
        # The upstream pass recompiles the whole project even when the representation pass
        # has already built the initial game modules.
        print(compile_file(path, source, upstream_flags), end="")
        print(f"{j}/{len(order)} {path.relative_to(source)}", flush=True)
    if any(hashlib.sha256(p.read_bytes()).digest() != before[p] for p in order):
        raise RuntimeError("A proof source changed during replay")
    if args.mode == "upstream":
        stmt = source.parent / "uniform-equilibrium" / "Statement.lean"
        print(compile_file(stmt, stmt.parent, upstream_flags), end="", flush=True)
        print(f"Statement.lean source SHA-256 {hashlib.sha256(stmt.read_bytes()).hexdigest()}", flush=True)
    else:
        fc_build()
        print(compile_file(record / "Representation.lean", record, default_flags), flush=True)
elif args.mode == "bridge":
    print(compile_file(record / "Bridge.lean", record, endpoint_flags), flush=True)
    fc_statement = fc / "FormalConjectures/Arxiv/2611.01151/UniformEquilibrium.lean"
    theorem_text = fc_statement.read_text().split("theorem uniform_equilibrium :", 1)[1]
    signature = theorem_text.split(":= by", 1)[0]
    copy = root / "FCStatementCheck.lean"
    copy.write_text(
        "import Bridge\n\nnamespace StochasticUniformEquilibrium\n\n"
        "theorem uniform_equilibrium :" + signature + ":= FC7957Replay.uniform_equilibrium\n\n"
        "#print axioms uniform_equilibrium\n\nend StochasticUniformEquilibrium\n"
    )
    print(compile_file(copy, root, endpoint_flags), flush=True)
elif args.mode == "external":
    names = ["UE.main", "UE.Game.uniform_equilibrium", "Paper.uniform",
             "StochasticUniformEquilibrium.uniform_equilibrium",
             "FC7957Replay.joint_uniform_equilibrium"]
    imports = root / "ReplayEndpoints.lean"
    imports.write_text("import Statement\nimport FCStatementCheck\n")
    print(compile_file(imports, root, endpoint_flags), flush=True)
    export = root / "replay-endpoints.ndjson"
    with export.open("w") as out:
        run(["leanexport", "ReplayEndpoints", "--", *names], output=out, cap=240)
    with export.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    print(f"Export {export.stat().st_size} bytes, SHA-256 {digest}", flush=True)
    axiom_whitelist = ["Classical.choice", "propext", "Quot.sound"]
    config = root / "nanoda.json"
    rendered = root / "nanoda-endpoints.txt"
    rendered.touch()
    config.write_text(json.dumps({
        "export_file_path": str(export),
        "use_stdin": False,
        "num_threads": 1,
        "stack_size_bytes": 1 << 30,
        "permitted_axioms": axiom_whitelist,
        "unpermitted_axiom_hard_error": True,
        "nat_extension": True,
        "string_extension": True,
        "print_success_message": True,
        "pp_declars": names,
        "pp_output_path": str(rendered),
        "pp_to_stdout": False,
    }))
    report = run(["nanoda_bin", config], cap=300)
    print(report, flush=True)
    if not re.search(r"Checked \d+ declarations with no (?:typechecker )?errors", report):
        raise RuntimeError("No Nanoda success report")
    declarations = rendered.read_text()
    for name in names:
        if not re.search(r"^theorem " + re.escape(name) + r"(?:\.\{[^}]*\})?\s*[:({]",
                         declarations, re.M):
            raise RuntimeError(f"Missing exported theorem {name}")
    print("Nanoda checked the transitive proof of each requested endpoint.", flush=True)
else:
    path = args.file.resolve()
    print(compile_file(path, path.parent, default_flags), flush=True)
