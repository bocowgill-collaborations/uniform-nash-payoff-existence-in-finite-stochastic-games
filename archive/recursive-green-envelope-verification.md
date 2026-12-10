# Lean verification of the finite-state Green derivative

The live-state set is finite and may have any cardinality. Write $v=b+Qv$ for the local Bellman equation of scalar terminal payoffs and $F(I-Q)=I$ for a left-inverse identity at the parameter being differentiated. The proof uses a neighborhood identity for the Bellman equation. It does not require a Bellman identity for all parameter values.

* **Implicit derivative.** When each entry of $b,Q$ is differentiable and each coordinate of $v$ is continuous at this parameter, Lean proves that each coordinate of $v$ has derivative $[F(b'+Q'v)]_i$. The proof freezes $Q$ at the central parameter and differentiates $(Q(r)-Q(t))v(r)$ through the vanishing first factor. No differentiability assumption on $v$ or $F$ enters this result. [Theorem](RecursiveGreenEnvelope.lean#L122)
* **Single changed bound.** On a differentiable branch, if the frozen one-step score has derivative zero in all other rows and derivative $g$ in row $k$, Lean gives $v_i'=F_{ik}g$. The initial-distribution identity weights the first index of $F$. The absolute weighted identity sums the logarithmic-score allowances across the occupied states. [One-parameter theorem](RecursiveGreenEnvelope.lean#L78)
* **Several lower bounds moving together.** If the derivative source at state $s$ is $-\sum_a c_{sa}\operatorname{gap}_{sa}$, then $\sum_s F_{is}\,p\sum_a c_{sa}\operatorname{gap}_{sa}=-p\,v'_i$. The finite action index may depend on the state and can include both player and action. The lower-bound score premise, the Green identity and the choice of equilibrium branch remain explicit. [Grouped formula](RecursiveGreenEnvelope.lean#L147)

This file verifies finite differentiation and matrix compensation. Transience or invertibility of the physical kernel, identification of $F$ with expected visits, existence or regularity of equilibrium selections, and implementation against physical behavioral deviations are game-theoretic dependencies. The uniform-equilibrium theorem remains outside this Lean file. The product and one-row constraint differentiation were verified earlier. [Stage-product envelope](TerminalTrembleEnvelope.lean)

From this directory, reproduce the bounded replay with

```sh
python3 replay_lean.py --project "/path/to/formal-conjectures" --source RecursiveGreenEnvelope.lean --log recursive_green_envelope_replay.jsonl
```

Lean 4.33.1, mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Source SHA-256 6036ecd51978c3e8aac101f0a367501e12f436c14de65754b512d06603403866. All nine public declarations report exactly the transitive axioms propext, Classical.choice and Quot.sound. Compilation used one worker, warnings as errors, 55 CPU seconds, 75 wall seconds and 2200 MB ceilings. The final replay used 1.503 CPU seconds and 1.536 wall seconds. Four serial replays occurred, consuming 6.619 CPU seconds total. Owned wrapper/compiler PID pairs were 58929/58944, 60236/60251, 62494/62509 and 62701/62716. Every process group exited. A targeted process-table check of all eight PIDs returned no rows. No Lean server or persistent worker was launched. [Replay and axiom log](recursive_green_envelope_replay.jsonl)
