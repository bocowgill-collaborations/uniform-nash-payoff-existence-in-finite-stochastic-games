# Nominal public trees and positive smooth prices

The checked review snapshot is [420568bad6b597caef825e8335da66d00c2162cc](https://github.com/bocowgill/deterministic-game-reduction/tree/420568bad6b597caef825e8335da66d00c2162cc). The review repository is private. No Palomar submission was made.

## Frozen target

The Lean target remains FullReduction in the deterministic-game review repository. The payoff predicate is frozen at Formal Conjectures commit 326cddb8eee07ae19c82d4adee81af8288eac55b. At every accuracy there is one independently randomized behavioral profile, working from every initial state at every sufficiently large horizon against all unilateral behavioral deviations. The target vector is chosen outside the accuracy quantifier. The main FC #7957 goal remains paused. Work here concerns its deterministic-reduction formalization.

## Verified proof

1. A PublicTree is indexed by an actual feasible pre-action history. Its branch type contains every joint action with every successor in the support of that action's nominal row. A branch of zero honest probability is retained. Physical zero rows carry zero mass under any strategy and are the only discarded outcomes. Each weight is a product of actual behavioral probabilities times the nominal transition weight.
2. The cumulative leaf weights normalize. The pointwise single-/double-override product identity holds without division, including on honest-null leaves. For any terminal score, backward induction replaces a behavioral response with a pure plan that has at least the same expected score on the finite stopping tree. Applying the finite statistical theorem to those plans gives one deterministic timeout label for every original unilateral behavioral strategy.
3. Histories have unique predecessors. Distinct feasible children of a history have disjoint descendant sets. The prefix and leaf controllers paste into one global profile. After a unilateral override the same deviating strategy is used at every leaf; the history passed to it includes the entire actual prefix.
4. For absolute deadline $N$ from a history $h$, each leaf uses its actual remaining duration. The difference between expected average from $h$ and the leaf-weighted continuation average is at most $2R\,\mathrm{depth}/(N-|h|)$, where $R$ bounds the stage reward. Lean obtains this from the actual finite expected-payoff recursion. The threshold exceeds all absolute leaf thresholds and controls this discarded prefix. Controllers and threshold are fixed before the horizon or deviation.
5. The nominal cost derivation produces an actual tree, its prescribed prefix, and its timeout and regional outcomes. Its cost is the honest timeout probability plus the sum of gaps from root ceilings to honest expected leaf payoffs. Under every behavioral deviation the expected terminal cap is at most the root ceiling. Given uniform floor and regional controller hypotheses, the installed profile has regret tending to zero with the cost. Compact extraction fixes one payoff target outside all tolerances. The same hypotheses give a strictly positive nominal price gap uniformly over all feasible root ceilings whenever UniformAt fails.
6. Raising only the root price raises the cost by the coordinate sum of the increase. Thus nominal cost minus that sum is antitone. Its common upward right limit is lower semicontinuous on the orthant. It keeps the two terminal and the internal Bellman inequalities and any uniform positive root margin. Clamping outside the orthant gives a locally integrable extension. A normalized smooth bump on strictly upward shifts gives a globally C² nominal price, with the same exact inequalities and loss at most $3\delta |I|$ at the root. The convolution preserves state equalities whenever the right-limit prices agree on the full shifted box and both are evaluated above their floors there.

## Exact remaining premises

UniformFloorPunishments must be constructed at the actual discounted upper-minmax limit. It asks for one independent profile of opponents for each target player and accuracy, with one threshold against all horizons and every behavioral deviation. Finite-horizon optimizers or a lower bound for deviating best responses do not give this quantifier order. The adaptive buffer route in [uniform-punishment-pickup.md](uniform-punishment-pickup.md) gives a paper derivation from continuous monotone discounted coordinates. Its schedule construction and finite-stage drift remain to be checked in Lean. [Neyman, Lemma 1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

UniformRegionalControllers must be constructed for the closed regional menus. The honest occupation must approximate $b$ uniformly while unilateral payoffs stay below $d$. The paper controller schedules products with deterministic public visit counters, monitors each player's use of its prescribed actions, and punishes the identified deviation after a rare alarm. It uses the actual-state floor on punishment. [Regional controller proof](survival-occupation-bridges.md) · [Separate caps](subsequence-equilibrium-transfer.md)

The adaptive certificate still needs a local finite-state partition and a rank controlling expected interclass movement. The way to obtain class agreement is to set each supported child ceiling to a common $W$ and each unsupported child to its floor. An own action supported by the prescribed product sees only jointly supported outcomes under the honest rivals. An unsupported own action sees only floor-valued outcomes, so its cap follows from the admissible product's floor cap. This is a zero-loss step. The nominal price is subharmonic under every internal allowed product. The maximum principle propagates equality along the positive edges of a communicating class. Apply it on a padded price neighborhood, so both the upward right limit and the smooth shifts stay inside the region of equality. Equality at a single price gives no derivative comparison. The finite rank and likelihood-ratio Taylor estimates must then give one strictly positive tolerance independent of tree depth. [Patch classes and ranks](piecewise-full-game-certificates.md) · [Transport on legal rows](fixed-support-rational-reduction.md)

## Failed shortcuts and checks

- A fixed label can fail with probability one against a deviation, even as honest timeout probability approaches zero. Finite backward induction removes the need to prove a global behavioral-to-pure mixture identity for every leaf; a pure plan need only dominate the given finite error payoff.
- Equal current states do not identify histories. A continuation installation based only on the state would overwrite a sibling or reset the deviator's memory. The verified paste uses the actual descendant relation and every feasible full history.
- Exact-length padding would let the timeout label depend on future actions when the intended timeout is early. The verified inductive tree stops at the actual leaf and never conditions the label on a later action.
- The antitone-price construction uses the diagonal right limit. A coordinatewise monotone function on a product order need not itself be Borel on arbitrary antichains, so simple monotonicity of the raw price was insufficient. Lower semicontinuity of the modified price is verified, and the modification is carried through every equality and inequality before smoothing.
- A positive constant approximation residual at each stage cannot be absorbed by the nominal bound. Transport must charge incentive slack, interclass transitions and quadratic displacement, with one fixed choice of tolerance and coefficients.

Two independent read-only reviews reconstructed the exact tree law, allowed deviations, time order, compact target extraction, right limit and smoothing. The empty player class has vacuous equilibrium constraints. The implemented timeout and cheap-tree results use a nonempty player class because a timeout label selects a player.


## Reproduction

Use the pinned Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. From this directory run the dependency-ordered serial replay.

```sh
python3 replay_deterministic_reduction.py --project "/path/to/formal-conjectures" --log nominal_tree_integrated_replay.jsonl
python3 audit_sturm_review.py --log nominal_tree_integrated_replay.jsonl --log nominal_implementation_replay.jsonl
```

The indexed-source audit matched all 126 Lean files. All 277 transitive axiom reports give propext, Classical.choice, and Quot.sound. The selected successful replays used 188.17 Lean CPU-seconds. The runner uses one Lean worker at a time, capped at 55 CPU-seconds, 75 wall-seconds and 2200 MB per module. Integrated replay (historical record omitted) · Targeted replay (historical record omitted)

## Closeout

At 20:50 UTC all 337 recorded process IDs for this formalization were absent, all Lean process groups had exited, and no campaign process remained. Two idle unrelated processes overlapped historical IDs and were preserved. The full research goal remains paused. Process audit (historical record omitted)
