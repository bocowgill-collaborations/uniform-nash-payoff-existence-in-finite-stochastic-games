# Lean verification of the three-owner cyclic prices

The [Lean source](ThreeOwnerCyclePrices.lean) checks the strict and equality product branches of the [three-owner singleton classification](three-owners-with-a-strategic-prize-selector.md#a-finite-alternative-on-the-singleton-columns). In the ordering used there, column $i$ pays a gain $g_i$ to owner $i+1$ and a loss $-l_i$ to owner $i-1$, with cyclic indices.

- `product_of_feasible_rates` multiplies the three row comparisons for positive frequency weights and proves that the product of the gains is at least the product of the losses.
- `zero_prices_at_equality` constructs strictly positive frequencies summing to one. Each row's expected receipt is exactly zero when the two products coincide.
- `cyclic_prices` exhibits positive stocks $x_i<g_i$ satisfying $(g_i-x_i)x_{i+1}=l_ix_i$ when the gain product is strictly larger.
- `Leg.mixture` proves that $p_i=x_i/g_i$ lies strictly between zero and one and satisfies both switch equations $x_i=p_i g_i$ and $0=-p_i l_i+(1-p_i)x_{i+1}$.

The sign-pattern classification preceding these cases, continuous-time interpolation between switches, and implementation against behavioral deviations in the stochastic game are paper arguments. The new file checks the three-variable algebraic kernel.

## Replay

Use this command from this directory with the existing package cache.

```sh
python3 -B -c 'import replay_lean as r; r.CPU_SECONDS=8; r.WALL_SECONDS=20; r.main()' --project $FC_PROJECT --source ThreeOwnerCyclePrices.lean --log /private/tmp/three-owner-cycle-prices-replay.jsonl
```

The [recorded serial runs](three_owner_cycle_prices_replay.jsonl) used Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, `-j1 -T350000 -M2200 -DwarningAsError=true`, and CPU and wall limits of 8 and 20 seconds. The accepted source has SHA-256 `4ea6639552aafdb454e3e8b6e02e7bafe241b10630552eaa2d9897d19cd3e01f`. All four audited theorems transitively depend only on `propext`, `Classical.choice`, and `Quot.sound`.

Six serial compiles consumed 4.596 CPU seconds in total. The final run completed with exit code zero in 0.791 CPU seconds and 0.801 seconds wall time. Each wrapper recorded that its compiler process group had exited. A separate PID and CPU check found no remaining process among wrapper/compiler pairs `48148/48163`, `48165/48180`, `48188/48203`, `48205/48220`, `48255/48270`, and `48293/48308`. No Lean editor server or LeanProbe server was started for this check.
