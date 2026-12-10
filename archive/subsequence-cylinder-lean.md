# Lean verification of the cylinder-test step

[SubsequenceCylinder.lean](SubsequenceCylinder.lean) checks the extension from finite-history test events to arbitrary measurable events used in [the fixed-profile subsequence transfer](subsequence-equilibrium-transfer.md). The main theorem, $\texttt{tendsto_setIntegral_of_cylinders}$ in namespace $\texttt{FC7957.SubsequenceCylinder}$, is on an actual product trajectory space $\prod_{j\in I}X_j$ with its product sigma-algebra. Let $\mu$ be any finite measure, $f_n$ and $g$ measurable $[0,1]$-valued functions, and $\mathcal L$ a filter on the indices $n$. If
$$
  \int_S f_n\,d\mu\;\longrightarrow_{\mathcal L}\;\int_S g\,d\mu
$$
for every measurable finite-coordinate cylinder $S$, Lean proves it for every measurable event $S$. There is one fixed measure and one fixed limiting function for all cylinder tests. The result works for dependent coordinate types and any index filter. In the paper the finite coordinate alphabets encode joint actions and public states, $f_n$ is one empirical occupation coordinate along the selected subsequence and $g$ is its limiting honest continuation martingale coordinate. For positive-probability events, dividing the two sides by the constant event probability gives convergence of conditional expectations.

The file also proves the result for real masses of arbitrary measures dominated by the same finite measure, first on a generating ring containing the whole space and then on product cylinders. The ring is dense in the measurable-set metric given by the measure of the symmetric difference. Real mass under any dominated measure is a contraction for this metric. The abstract contraction result proves convergence first on a dense set of tests and then everywhere. Passing from masses to set integrals uses the measures with densities $f_n$ and $g$. No pathwise convergence assumption or independent-coordinate assumption appears in these results.

The five public theorems each report precisely $\texttt{propext}$, $\texttt{Classical.choice}$ and $\texttt{Quot.sound}$ as transitive axioms. Their exact output, source hash and package revisions are in the [replay log](subsequence_cylinder_replay.jsonl). The Lean file checks neither the dynamic-programming premise on the cylinders nor the other equilibrium, martingale or implementation steps in the paper.

From this directory, reproduce the final check with

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source SubsequenceCylinder.lean --log subsequence_cylinder_replay.jsonl
```

Three serial probes used the cached Lean 4.33.1 project, one worker, 55 CPU seconds, a 75-second wall limit and a 2,200 MB compiler cap per probe. The first run exceeded the compiler memory cap with legacy imports. Module-mode public imports eliminated that failure. The second run exposed an underspecified measurable-space argument. The final run used the existing measurable-cylinder theorem and passed with warnings treated as errors in 1.10 CPU seconds. Final source SHA-256 is 0e71e39fd6de388447b6fe684268a6c5522a1ad1223ac64ffbcb21ae0c9accb1.

Wrapper/compiler PID pairs were 64354/64369, 64534/64549, and 64600/64615. Each replay verified that its compiler process group had exited. A final targeted process-table query for all six PIDs returned no rows. No Lean/editor/MCP server was started or stopped by this check.
