# Verification of geometric trial weights in a monitored block

[RareTrialMonitoring.lean](RareTrialMonitoring.lean) checks the deterministic estimate for a block of $B$ dates with exercise weights $s_t=p(1-p)^t$, numbered from $t=0$. For every $B\in\mathbb N$ and $0\le p\le1$, the module proves the following.

* `survival_distortion` gives $|1-(1-p)^t|\le tp$ by Bernoulli's inequality.
* `arbitrary_block` gives $|\sum_{t<B}s_t d_t|\le MBp$ whenever $|d_t|\le M$ throughout the block.
* `monitored_block` additionally assumes $|\sum_{t<B}d_t|\le B\delta$ and proves $|\sum_{t<B}s_t d_t|\le Bp\delta+M(Bp)^2$. Its proof uses $p$ times the unweighted sum and bounds the difference using the survival estimate.

The score sequence may have either sign. The theorem can be applied to conditional score changes once the game argument supplies these bounds and weights. The probability of a monitoring failure and its consequences for equilibrium remain game-theoretic steps.

All three declarations have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The [replay log](rare_trial_monitoring_replay.jsonl) records one successful run on Lean 4.33.1 and mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. The run used one worker, an eight-second soft CPU limit, a twenty-second wall limit and a 2200 MB memory cap. It took 0.779 CPU seconds and 0.836 wall seconds, with warnings treated as errors. The source SHA-256 was `486fee86792c26b7b3600d0e9f60776a9eb3d755b7b39e3d7b4c493cc4310f67`. The compiler process group exited. A separate PID and CPU check confirmed both wrapper and compiler PIDs had exited. No tool server was started.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source RareTrialMonitoring.lean \
  --log /private/tmp/fc7957-rare-trial-monitoring.jsonl
```
