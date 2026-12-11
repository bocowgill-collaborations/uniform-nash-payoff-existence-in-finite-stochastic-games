# Verification of the four-player partner-cycle multipliers

[PartnerCycleMultipliers.lean](PartnerCycleMultipliers.lean) verifies the scalar spectrum calculation in the [four-player partner cycle](hyperbolic-four-player-partner-cycle.md). Write $c=1/10$, $s=1-p$, $A=cp$, $L=s^2/(1+c)$, $a=cL$, $b=s^2$, $d_+=L(3-4p-2sA)$ and $d_-=-5L$. For every $2/5<p<1/2$ the module proves the following results.

| Declaration | Conclusion |
| --- | --- |
| `coefficient_bounds` | $0<ab<3/250$, $0<d_+<23/50$ and $d_-<-25/22$. |
| `strict_separation` | $0<ab<1$ and $\lvert d_+\rvert<1-ab<\lvert d_-\rvert$. |
| `symmetric_roots` | The two real roots of $t^2-d_+t-ab=0$ lie in $(-1,0)$ and $(0,1)$. |
| `antisymmetric_roots` | The two real roots of $t^2-d_-t-ab=0$ lie in $(-\infty,-1)$ and $(0,1)$. |

Each root theorem includes the converse that every real root equals one of the two exhibited roots. The paper identifies the period matrix eigenvalues with the four squared scalar roots. With this identification, three lie below one and one lies above one.

All four public results have transitive axioms `propext`, `Classical.choice` and `Quot.sound`. The [replay log](partner_cycle_multipliers_replay.jsonl) records five serial Lean 4.33.1 runs on mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Each used one worker with an eight-second soft CPU limit, a twenty-second wall limit and a 2200 MB memory cap. Total CPU time was 5.765 seconds. The final run passed with warnings treated as errors in 1.404 CPU seconds. Its source SHA-256 was `648feefa91173f8abcc3119555baf0b532a2e6ec4819ee633f396ff06ca70213`. All compiler process groups exited. A separate PID and CPU inspection confirmed all ten wrapper and compiler PIDs had exited. No tool server was started.

To replay from this directory, run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source PartnerCycleMultipliers.lean \
  --log /private/tmp/fc7957-partner-cycle-multipliers.jsonl
```
