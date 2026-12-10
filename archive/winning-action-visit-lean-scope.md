# Finite-tree certificate for the winning-action comparison

[WinningActionVisit.lean](WinningActionVisit.lean) verifies the finite-horizon estimate in [the visit reduction](winning-action-visit-reduction.md). For a tree of $N>0$ stages, a coin of probability $p\in[0,1]$, and a positive lower bound $d$ on the hazard at each risky marked tuple, `average_comparison` bounds the reference average minus the transformed average by $p/d+1/N$.

The tree first branches on the intended tuple and other randomness shared before the first flip. Binary chance nodes can represent any finite probability distribution, including history-dependent probabilities. They do not advance the stage. A safe marked tuple has a live child, while its replacement obtains a possibly different current reward and receives one in each remaining stage. A risky marked tuple mixes a permanent terminal prize and a live child using its actual reference hazard. Its replacement may yield any expected remaining average in the unit interval, including after a new public history. Plain stages and terminal tails use ordinary stage rewards. Fresh replacement coins have the same probability on all the marked branches. This encodes their independence of the intended tuple.

`reference_le` bounds the reference total by the number of remaining stages. The induction in `total_comparison` retains $1+Nk$ units of possible loss whenever $p\le dk$. At a risky tuple with hazard $h$, the probability $p$ of paying a full $N$-stage loss consumes at most $hNk$. On the unflipped live branch the previous budget carries weight $(1-p)(1-h)$. At a safe tuple the flipped branch can lose at most the current stage. Dividing by the horizon and choosing $k=p/d$ gives the claimed bound. For $p=0$ the bound still holds, and $h=1$ requires no live continuation to have positive probability.

Treating the replacement branch at a risky node as an arbitrary scalar is justified by the bounded payoffs, even when opponents change their subsequent behavior. Independence of the coin before observing the realized rivals, construction of the transformed behavioral strategy for every public history, and the identification of each induced finite game tree are on paper. Lean does not formalize the visit-budget assembly, infinite-horizon strategy space, or general existence claim.

## Replay

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source WinningActionVisit.lean --log winning_action_visit_replay.jsonl
```

Lean 4.33.1 with mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. The replay used one compiler thread, 55 CPU seconds, 75 wall seconds, 2200 MB Lean cap. The final source SHA-256 is `ab17b8e28b379ff09ae1bd9edb75cd6fb3a0c6ec3e126f8275dd2a2735437b11`. All three public theorems report exactly `propext`, `Classical.choice`, and `Quot.sound`. The successful run used 1.10 CPU seconds and 1.119 wall seconds. Wrapper/compiler PID pairs 50683/50701 and 50801/50816 had all exited on targeted OS inspection. [Replay log](winning_action_visit_replay.jsonl)
