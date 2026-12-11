# Verification of the strategic-selector Bellman bound

[StrategicSelectorCollision.lean](StrategicSelectorCollision.lean) proves that every history satisfies

$$
U+\tfrac18\le\tfrac{51}{4}P+\tfrac{15}{2}D
$$

in a finite-horizon system satisfying the specified Bellman rows. Here $U$ is the conditional payoff, $P$ is the residual-time-weighted joint cash mass, and $D$ bounds conditional regret.

* `bellman_step` proves the inequality at a parent from the inequalities at any finite set of children. The live weight $w$, solo mass $s$, joint mass $j$ and child weights $a_k$ are nonnegative and sum to one. The payoff row uses rewards $-3c$, $1/2-9c/2$ and $2$ respectively. The joint mass equation is $P=j+\sum_k a_kP_k$ and the regret comparison is $D\ge\sum_k a_kD_k$. The proof uses the two local bounds $1-3c-D\le U\le 1/2+3P/2$.
* `history_bound` iterates the step along any natural-number height that decreases at each child. This covers the last date by taking the empty child set.
* `root_inequality` combines the root invariant with $U\ge-D$ and $D\le5r$ to prove $1\le102P+340r$.

The formal result is conditional on the Bellman and deviation inequalities. Identifying the quantities from the behavioral profile, in particular setting $w=\ell/n$ with $n$ dates remaining, is part of the game argument.

All three declarations have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The [replay log](strategic_selector_collision_replay.jsonl) records five serial Lean 4.33.1 runs on mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, each capped at one worker, eight soft CPU seconds, twenty wall seconds and 2200 MB. Their total CPU time was 4.285 seconds. The final run passed with warnings treated as errors in 1.062 CPU seconds. Its source SHA-256 was `8e0907aea1d920406fc316de4b19b86609db80964329e1daa0c25d9b8e04f91f`. All compiler groups exited. A separate PID and CPU inspection confirmed that all ten recorded wrapper and compiler processes had exited. No tool server was started.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source StrategicSelectorCollision.lean \
  --log /private/tmp/fc7957-strategic-selector-collision.jsonl
```
