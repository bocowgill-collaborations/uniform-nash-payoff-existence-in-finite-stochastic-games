# Repricing repeated excursions

[ExcursionHazardRepricing.lean](ExcursionHazardRepricing.lean) proves that changing a return price from $p$ to $z$ changes the actual-minus-nominal score by $(z-p)(h_0-h_\tau)$. Here $B+(1-h)p$ includes the unconditional expected departure receipt $B$ and the probability $1-h$ of paying the return price. If the original score gap is at most $\eta$ and $|z-p|\le e$, then the repriced gap is at most $\eta+e|h_0-h_\tau|$. For nonnegative hazards the latter is at most $\eta+e(h_0+h_\tau)$. In particular, equal hazards allow any price change with zero additional charge.

The finite-sum theorem permits history-specific original and replacement prices, exit receipts, hazards and tolerances. It uses the deviating occupation weights for both hazard sums. If the actual sum is at most one, the nominal sum at most $M+1$, and the weighted tolerance at most $T$, the total repriced comparison is at most $T+e(M+2)$. The actual budget follows by telescoping when each date's expected exit mass is bounded by the decrease in its survival mass. The weighted result assumes the nominal budget. Establishing that bound under the game's stopping rule and deriving the physical behavior comparisons are separate obligations.

## Replay

Run from this directory.


```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source ExcursionHazardRepricing.lean --log excursion_hazard_repricing_replay.jsonl
```

Lean 4.33.1, mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Source SHA-256 `07ed2fe9026c920d8e2d3e054a89f964d9bec19c815a4eeba84614ad36b5196b`. All four public declarations `reprice_sharp`, `reprice`, `weighted_comparison`, and `actual_hazard_budget` report exactly `propext`, `Classical.choice`, and `Quot.sound`. The successful replay used one thread, 0.88 CPU seconds and 0.925 wall seconds, with a 55-second CPU limit, 75-second wall limit and 2200 MB Lean memory cap. Targeted OS inspection found that wrapper/compiler PID pairs 59204/59219 and 59221/59236 had all exited. [Replay log](excursion_hazard_repricing_replay.jsonl)
