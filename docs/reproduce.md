# Reproduction

## Independent replay of Schiffner's #7957 proof

The [replay record](../verification/fc7957/README.md) has the pinned source versions, serial build commands, Lean payoff bridge, verbatim FC check and Nanoda logs. This replay uses Lean 4.37.0-rc2 and its pinned Mathlib. The four Palomar releases and the archived component checks below use their own environments.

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

For the active FC #7960 campaign, the [five-player replays](../verification/fc7960/README.md#exact-false-returns-in-first-exit-relaxations) use standard-library Python to verify the rational first-exit witnesses and the sampled-clock deviation. The [current handoff](current-campaign.md#next-test) records the finite graph test that remains open.

The archive includes the original tables and bounded drivers for selected computations. For example, the [oriented period-three proof](../archive/oriented-period-three.md) describes the input and interpretation for this exact arithmetic check.

```sh
cd archive
python3 check_oriented_period_three.py
```

The [Simon certificate](../archive/simon-root-replay.md) has its own Python witness and input. The registered snapshot is the source for the proof of its physical table, strategy and regret conclusions. The [four-player two-phase certificate](../archive/four-luce-two-phase-equilibrium.md) has a separate finite witness and driver. Before running exploratory scripts, read their input scope, dependencies and resource limits. Report the exact encoding and parameters when sharing any computed exclusion.

## Replaying the four-player action table

The December 10 [four-player table](../archive/essential-two-port-actions.md) has 16 pure action profiles and 80 proper nonempty product rectangles. The Python checker verifies that a strict unilateral improvement leaves every such rectangle and prints rival choices that cap each player's original floor at zero. The proof in the note separately verifies the fair-bit equilibrium and its uniform finite-horizon bound.

```sh
cd archive
python3 -B two_port_menu_witness.py
```

The original [table-search encoding](../archive/two-port-menu-witness.smt2) and [first-stage Nash encoding](../archive/two-port-one-step-nash.smt2) can be regenerated without running a solver. From the same directory run

```sh
python3 -B two_port_menu_smt.py | cmp - two-port-menu-witness.smt2
python3 -B two_port_menu_witness.py --smt | cmp - two-port-one-step-nash.smt2
```

For the optional solver replay, run `z3 -T:15 two-port-menu-witness.smt2` and then `z3 -T:15 two-port-one-step-nash.smt2`. The encodings set a 320 MB limit. Their internal timeouts are 12 and 10 seconds, respectively. The [earlier random search](../archive/two-port-menu-witness-search.py) sampled 30,000 tables without finding the witness.

## Integrity check for this handoff

```sh
python3 scripts/check_handoff.py
```

This checks local Markdown file links and the source hashes behind the archived successful Lean runs. It does not retrieve external links or run Lean or a solver.

For the six-player cyclic-pair matrix, pass `--source archive/CyclicPairCollisionMatrix.lean` to the same runner with the prebuilt project specified above. The theorem excludes every nonzero real input satisfying all six nonnegativity and complementarity inequalities. Its transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. [Replay record](../archive/cyclic_pair_r0_replay.jsonl)

## December 11 clock and guard results

Replay the exact integer observer witness and the earlier eight- and ten-player benchmarks serially from a clone of this library.

```sh
cd archive
python3 -B check_observer_witness.py
python3 -B check_bounded_path_mesh.py
python3 -B check_resonant_observer.py
```

The final recorded run capped each script at four CPU seconds and seven wall seconds. These scripts check finite data and particular rational corners. The paper proves the infinite-corner argument and the earlier ten-player ring result. [Benchmark and verification record](../archive/semialgebraic-continuation-counterexample.md#verification-and-reproduction)

For Lean use the prebuilt FC checkout and toolchain described above. The frozen FC source revision is linked in [Target and sources](target-and-sources.md#frozen-lean-statement). From the root of this library, run the following sequentially.

```sh
FC_PROJECT=/absolute/path/to/prebuilt-project
for file in TwoClockMarginalMinimum ObserverSwitchCorner ObserverSectionSeries GuardedNegativePart; do
  python3 -B archive/replay_lean.py --project "$FC_PROJECT" \
    --source "archive/$file.lean" --log "/tmp/fc7957-$file.jsonl" || break
done
```

See the linked notes for the declarations, proof scope, axioms, and caps on the recorded runs. The archived JSONL records are digest-checked summaries of successful replays of the archived source. Use a fresh log path when comparing a new replay. [Marginal minimum](../archive/two-clock-marginal-minimum-lean-scope.md) · [Observer series and local corner identity](../archive/observer-section-series-verification.md) · [Guarded negative part](../archive/guarded-negative-part-lean-scope.md) · [Three-clock polynomial obstruction](../archive/irrational-clock-leaf-lean-scope.md)
