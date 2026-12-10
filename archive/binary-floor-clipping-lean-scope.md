# Binary clipping on independent products

Lean proves the threshold implication used by [the binary-action minmax identity](binary-floor-clipping-and-two-live-games.md). For an arbitrary interval $0\le l\le u\le1$, let $F_t=(1-t)f+t g$. Suppose $\min(f,g)\le0$ throughout the independent product domain. If $\min(F_l,F_u)\le0$ at every pure tuple, then it holds throughout that domain. The public declaration is **interval_product**. The symmetric application $l=q$, $u=1-q$, including $q=0,1/2$, is **clipped_product**. The file also covers $l=u$ and an empty list of rival players.

**positive_tie** computes a point of equal raw scores on any segment where the order reverses and one fixed clipped score is positive at both endpoints. Its common raw value is positive. When an interior clipping test fails, one endpoint of the split must keep the tracked clipped score positive. A reversal by that endpoint would violate the raw condition on the segment. Recursion over the marginal's branches and then over the list of rivals therefore reaches a violating pure tuple.

Profiles in Lean are actual heterogeneous products of independently evaluated finite binary lotteries. Each coordinate may have its own action type. Any finite action distribution can be represented by consecutively splitting off the first atom of positive mass and renormalizing the rest until one atom remains. Induction gives its ordinary expected value and, by separate affinity, the expectation of a pure score table agrees with the specified multiaffine function. These two identifications are on paper. The Lean statement works directly with the finite lottery representation, so its all-product nonpositivity premise includes every intermediate segment. It allows no arbitrary correlation of the coordinate draws. The minimum identity for compact simplexes additionally applies the threshold implication to shifted, negated scores. The game-theoretic conclusions and the minimum identity as an equality of extrema are on paper.

## Replay

Run from this directory with the pinned prebuilt dependency checkout.


```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source BinaryFloorClipping.lean --log binary_floor_clipping_replay.jsonl
```

Lean 4.33.1, mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. The source SHA-256 is `a6cc28e10edf719111470d1cdf83042a657e4d7b5ff7a3b2b0cffed1971fc18d`. All three public theorems depend on exactly `propext`, `Classical.choice`, and `Quot.sound`. The single-threaded runs used a 55-second CPU limit, 75-second wall limit, and 2200 MB Lean memory cap. The final replay exited successfully after 1.15 CPU seconds and 1.2 wall seconds. Targeted OS inspection confirmed that wrapper/compiler PID pairs 54831/54846, 54849/54864, and 54953/54978 had all exited. [Replay log](binary_floor_clipping_replay.jsonl)
