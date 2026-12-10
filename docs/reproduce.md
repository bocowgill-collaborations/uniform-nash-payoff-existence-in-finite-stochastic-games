# Reproduction

## Registered theorems

Start from the four immutable [release snapshots](results.md#registered-formalizations). Each is a separate Lean project with its own `lean-toolchain`, `lake-manifest.json`, build instructions and comparator. Builds of the registered packages may require Mathlib caches or other dependencies specified there. The private handoff refers to those releases for the full statements, proof sources and dependencies.

## Auxiliary Lean lemmas in the archive

These are source files from different points in the research. Several use imports from sibling files or the frozen FC stochastic-game API. They were checked in named environments and are organized here for focused replay. There is no single Lake build target for the archive.

For a standalone example, use a checkout with prebuilt Mathlib at `0df444a360eaa60ab8c11dca51a86af692955474` and Lean 4.33.1. The [frozen FC statement revision](target-and-sources.md#frozen-lean-statement) pins this dependency set. Point the runner at the prepared project's absolute path.

```sh
fc_project=/absolute/path/to/prebuilt-project
git -C "$fc_project/.lake/packages/mathlib" rev-parse HEAD
python3 archive/replay_lean.py \
  --project "$fc_project" \
  --source archive/ExcursionHazardRepricing.lean \
  --log /tmp/fc7957-excursion-replay.jsonl
```

The runner uses one worker, warnings as errors, a 55-second CPU limit, 75 wall seconds and a 2,200 MB Lean memory limit. It records the exact source digest, package revisions, compiler output and process group exit. Set `--lean` explicitly if the compiler is in a nonstandard location. The published verification notes describe imports and toolchain exceptions for particular files.

- [Excursion repricing and actual exit mass](../archive/excursion-hazard-repricing-lean-scope.md)
- [Extension from cylinders to measurable events](../archive/subsequence-cylinder-lean.md)
- [Scalar calendar and dependent modules](../archive/scalar-calendar-lean-replay.md)
- [Recursive tremble derivatives](../archive/recursive-green-envelope-verification.md)
- [Sharp memoryless regret bound](../archive/reachability-stationarity-witness.md)

Archive replay records preserve the successful run's source hash, dependencies, resource bounds, exit status and any printed transitive axioms. They were extracted from earlier runs. They cover the cited declarations and do not certify the surrounding paper proof.

## Finite mathematical checks

The archive includes the original tables and bounded drivers for selected computations. For example, the [oriented period-three proof](../archive/oriented-period-three.md) describes the input and interpretation for this exact arithmetic check.

```sh
cd archive
python3 check_oriented_period_three.py
```

The [Simon certificate](../archive/simon-root-replay.md) has its own Python witness and input. The registered snapshot is the source for the proof of its physical table, strategy and regret conclusions. The [four-player two-phase certificate](../archive/four-luce-two-phase-equilibrium.md) has a separate finite witness and driver. Before running exploratory scripts, read their input scope, dependencies and resource limits. Report the exact encoding and parameters when sharing any computed exclusion.

## Integrity check for this handoff

```sh
python3 scripts/check_handoff.py
```

This checks local Markdown file links and the source hashes behind the archived successful Lean runs. It does not retrieve external links or run Lean or a solver.
