# Lean verification of the discounted cash-hazard identity

[RareHazardAccounting.lean](RareHazardAccounting.lean) verifies the finite-state invariant-measure calculation in [the occupation comparison](exclusive-exercise-arbitrary-live-rewards.md#3-the-occupation-comparison). Fix a safe policy with transition matrix $P$, invariant state weights $\mu_s$, safe rewards $w_s$, and cash prizes $r_s$. The rival cash probability at state $s$ is $d k_s$ when the discount weight is $d$.

* `discounted_accounting` derives the following equality from the Bellman rows and the column balance equations for every nonzero $d$.

  $$
  \sum_s\mu_s\big[(1-d k_s)w_s+k_s r_s-
     (1+(1-d)k_s)(PV_d)_s\big]=0.
  $$

* `common_limit_eq_ratio` assumes that the rows of $P$ sum to one, the invariant weights are nonnegative with unit mass, and the hazards $k_s$ are nonnegative. If $d_n\ne0$ tends to zero and $V_{d_n}(s)\to a$ at every state, then

  $$
  a=\frac{\sum_s\mu_s w_s+\sum_s\mu_s k_s r_s}
           {1+\sum_s\mu_s k_s}.
  $$

The paper supplies the common-limit hypothesis by passing to an accumulation vector and using harmonicity and irreducibility. The two Lean declarations have transitive axioms `propext`, `Classical.choice` and `Quot.sound`.

The [replay log](rare_hazard_accounting_replay.jsonl) records seven serial Lean 4.33.1 invocations on mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Each had one worker, an eight-second soft CPU limit, a twenty-second wall limit, and a 2200 MB memory cap. They used 6.167 CPU seconds in total. The final invocation succeeded in 0.891 CPU seconds on source SHA-256 `40f5679c963f549dbeb74d0efa55fc42cd0851052709d04003e6306e3e111aa4`. Every compiler process group exited. A separate PID and CPU check found all fourteen recorded wrapper and compiler PIDs gone. The replay used the prebuilt package cache and started no Lean servers.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source RareHazardAccounting.lean \
  --log /private/tmp/fc7957-rare-hazard-accounting.jsonl
```
