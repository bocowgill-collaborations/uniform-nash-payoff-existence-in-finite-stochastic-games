# Lean verification of the negative-part stock at a sliding guard

[GuardedNegativePart.lean](GuardedNegativePart.lean) verifies the scalar calibration in the [polyhedral guard construction](polyhedral-guarded-dynamics-as-quitting-matrices.md). For real inputs $H,L$, it defines $U(t)=\max(-H(t),0)$ and $B(t)=-L(t)$ on $H(t)<0$, with $B(t)=0$ otherwise.

* `stock_conditions` verifies $U\ge0$, $U+H\ge0$ and $U=0\iff H\ge0$ pointwise.
* `stock_ac` verifies absolute continuity of $U$ on any compact interval where $H$ is absolutely continuous.
* `stock_equation` assumes $H'=H-L$ almost everywhere on that interval and proves $U'=U-B$ almost everywhere there.
* `zero_set_calibration` proves that $L=0$ and that both $H,U$ have derivative zero at almost every time on the same interval satisfying $H=0$. The zero set can have positive measure. Both $U$ and $U+H$ attain a minimum at zero, and both are differentiable almost everywhere.
* `measurable_readout` and `abs_readout_le` verify measurability for measurable inputs and the pointwise bound $|B|\le|L|$.

The derivative conclusions use Lean's `HasDerivAt`, which includes existence of the derivative. Applying the interval theorems on every compact time interval gives the local statements. The remaining matrix construction and the equivalence of entire paths are on paper.

Every listed theorem in namespace `GuardedNegativePart` has transitive axioms `propext`, `Classical.choice` and `Quot.sound`. Lean 4.33.1 and mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` verified source SHA-256 `4e298e17e5fd75792d82ec7dbb11fa80ddcac01087f7c4b3286f14294c1387b0`.

From this directory run

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' \
  --project $FC_PROJECT \
  --source GuardedNegativePart.lean \
  --log /private/tmp/fc7957-guarded-negative-part.jsonl
```

The [recorded replays](guarded_negative_part_replay.jsonl) contain the package revisions, compiler commands, complete axiom reports, PIDs and process-group checks. The three serial compilations took 3.76 CPU seconds in total and the final one took 1.47 CPU seconds. Each used one worker, a 2200 MB memory limit, an eight-second soft CPU limit and a 20-second wall limit. All three compiler groups were reaped. A separate signal-zero check found all six owned wrapper and compiler PIDs absent. No tool servers were started.
