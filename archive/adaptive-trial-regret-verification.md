# Verification of the adaptive-trial regret comparison

[AdaptiveTrialRegret.lean](AdaptiveTrialRegret.lean) verifies the finite-date comparison used in the [strategic safe-action construction](bounded-paths-with-strategic-safe-actions.md#actual-rare-trials-and-simultaneous-choice-of-safe-best-replies). At each live public history let $p$ be the scheduled probability of the player's own cash, $u$ the probability that its deviation actually chooses cash, $Q^*$ the best safe continuation value, and $W=(1-p)Q^*$ the honest label.

* `safe_excess` proves that every safe override with conditional value at most $Q^*$ has excess over $W$ at most $dp$. The input $|Q^*|\le d$ applies only when $p>0$. The paper supplies a bound on $|W|$ at those trials. Since the adapted visit hazard satisfies $p\le h\le1/2$, we have $|Q^*|\le2|W|$.
* `row_regret` allows arbitrary conditional mixing between safe and cash actions. If the conditional cash value is at most $W+K$, one-date drift is at most $dp+Ku$. A safe override's conditional value includes any payment from a rival's simultaneous cash.
* `first_cash_mass_le` starts from live mass at most one. At every date, next live mass plus the current mass of actual cash by the deviator is at most current live mass. Summing this recurrence gives total actual cash mass at most one, including when rivals can stop the process sooner.
* `finite_date_regret` sums the conditional drift against the probabilities of live histories under the deviation. Given expected total scheduled exposure at most $T$, total expected receipts through any finite cutoff plus the surviving honest endpoint labels exceed the initial expected honest label by at most $dT+K$.

Every date can have a different finite set of histories and history-dependent masses, policies, hazards and conditional payoffs. By the law of total expectation, the override's mixed conditional value, weighted over histories, equals this date's expected receipts plus the next live histories' honest labels. The theorem takes this accounting identity as an input. The game argument supplies these conditional values, the exposure bound under each deviation, and the uniform tail when removing the cutoff.

All four public declarations have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The [replay log](adaptive_trial_regret_replay.jsonl) records two serial Lean 4.33.1 runs on mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, each with one worker, an eight-second soft CPU limit, a twenty-second wall limit, and a 2200 MB memory cap. They used 1.688 CPU seconds in total. The final run passed with warnings treated as errors in 0.885 CPU seconds, on source SHA-256 `d7b1692cd14a87a5933825c031a1d112e4a91d4ea0df1bfd1a7e5d194184c7bb`. Both compiler groups exited. A separate PID and CPU inspection found all four wrapper and compiler PIDs gone. No tool server was started.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source AdaptiveTrialRegret.lean \
  --log /private/tmp/fc7957-adaptive-trial-regret.jsonl
```
