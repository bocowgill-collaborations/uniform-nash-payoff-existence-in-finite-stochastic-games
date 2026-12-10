# Scalar calendar verification in Lean

[ScalarCalendarBellman.lean](ScalarCalendarBellman.lean) imports the previously checked finite probability and Markov-chain definitions in [EvolvingBias.lean](EvolvingBias.lean). The new declarations are in namespace `ScalarCalendar`.

* `bellman_bias_decomposition` proves $g-W=h-Ph+\lambda Ph$ with $h=(1-\lambda)W'$ from the original Bellman identity and the stated identity for its derivative.
* `bellman_residual_bound` gives $|h-Ph|\le D+\lambda B$, where $|g-W|\le D$ and $|h|\le B$.
* `calendar_variance_bound` uses the actual finite probability rows and forward state laws through $n$ dates. The sum of expected one-step conditional variances of $h_t(S_{t+1})$ is at most $B^2+2B\sum_{t<n}(D_t+\lambda_t B+b_t)$, with $\|h_{t+1}-h_t\|_\infty\le b_t$.

The finite-law identity `EvolvingBias.Prob.second_moment` and the chain estimates `EvolvingBias.step_bound` and `EvolvingBias.cumulative_variance` are the imported stochastic dependencies. All six printed declarations use precisely `propext`, `Classical.choice`, and `Quot.sound` transitively. The strategy-dependent cancellation in the differentiated Bellman identity and the application of these estimates to equilibrium strategies are hypotheses or paper arguments.

From the directory containing these files, use the prebuilt Lean 4.33.1 and mathlib checkout as follows.

```sh
calendar_cache=$(mktemp -d /private/tmp/fc7957-calendar-lean.XXXXXX)
python3 replay_lean.py --project "/path/to/formal-conjectures" --source EvolvingBias.lean --log scalar_calendar_dependency_replay.jsonl --module-root . --olean "$calendar_cache/EvolvingBias.olean"
python3 replay_lean.py --project "/path/to/formal-conjectures" --source ScalarCalendarBellman.lean --log scalar_calendar_bellman_replay.jsonl --import-dir "$calendar_cache"
```

The [dependency replay](scalar_calendar_dependency_replay.jsonl) and [new module replay](scalar_calendar_bellman_replay.jsonl) record exact tool and package revisions, source digests and process group exits. Each compiler invocation used one worker, a 55-second CPU limit, a 75-second wall limit, and a 2,200 MB Lean heap limit. The first invocation built the exact dependency once, with wrapper/compiler PIDs 45519/45534 and 2.047 CPU seconds. One initial attempt required an explicit change of scale under finite expectation (45695/45710, 0.998 CPU seconds). The final replay (45744/45759, 0.946 CPU seconds) passed with the preceding axiom printouts. Its source SHA-256 is `89c7b980a382dca2afb482f2becefffba8ff005ea136ae06a67b9955a1b3a00f`. All six PIDs were independently checked with `ps` and had exited. No editor or MCP process was used for the replay.
