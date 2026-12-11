# Lean check of the two-clock marginal minimum

[Source file](TwoClockMarginalMinimum.lean) verifies the negative-minimum argument in §1 of the [two-clock construction](semialgebraic-continuation-counterexample.md).

- `TwoClockMarginalMinimum.stock_equation` proves that the negative part \(V\) of the minimum satisfies \(V'=V\) almost everywhere on a compact interval. At an active minimum, the nonnegative function \(u_i+V\) has value zero, so its derivative vanishes. As a result the active coordinates receive the same instantaneous singleton input. When exactly two rates are positive, their inputs have opposite signs. When all three rates are positive, the common minimum cannot be negative because the coordinate sum is \(g-1>0\).
- `TwoClockMarginalMinimum.marginal_nonneg` applies this identity on the whole nonnegative time axis. The fundamental theorem for absolutely continuous functions first makes \(V\) nondecreasing. Any strictly positive value then gives an unbounded linear lower bound, contrary to boundedness. Thus all three coordinates are nonnegative at every nonnegative time.

The explicit input rows are \(gq_2-q_1,\ gq_0-q_2,\ gq_1-q_0\). Equivalently, column \(i\) gives \(g\) to its cyclic successor and \(-1\) to its cyclic predecessor. The normalization, support condition, and three differential equations are imposed almost everywhere against Lebesgue measure. Absolute continuity is imposed on every interval \([0,b]\), and the stock sum holds pointwise. The reduction from the ten-player path to these marginal hypotheses and the subsequent phase analysis remain paper arguments.

The [final replay](two_clock_marginal_minimum_replay.jsonl) used Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. Both audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. The final run used one worker with caps of 12 CPU seconds and 25 wall seconds, consuming 2.851 CPU seconds in 2.892 seconds of wall time. Exit status was zero with warnings treated as errors. The compiler and wrapper PIDs from all eight replays were verified gone.

From this directory, with the same prebuilt project, replay using a fresh log path.

~~~bash
python3 -B -c 'import runpy; replay=runpy.run_path("replay_lean.py")["main"]; replay.__globals__.update(CPU_SECONDS=12,WALL_SECONDS=25); replay()' \
  --project $FC_PROJECT \
  --source TwoClockMarginalMinimum.lean \
  --log /private/tmp/two_clock_marginal_minimum_replay.jsonl
~~~
