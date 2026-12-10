# Deterministic reduction and adaptive transport

## Frozen target

For a finite public stochastic game let $\gamma_i^N(s,\sigma)$ be the
expected average reward over the first $N$ stages. The original FC #7957
assertion is
$\exists v\;\forall\varepsilon>0\;\exists\sigma,H\ge1\;\forall s,i,N\ge H,\tau_i$
with payoff error at most $\varepsilon$ and unilateral gain at most
$\varepsilon$. Behavioral actions are independent conditional on the
public state-action history. Nash deviations include every legal
behavioral strategy on feasible histories. No public device or
subgame-perfection condition is used.
[Issue](https://github.com/google-deepmind/formal-conjectures/issues/7957) ·
[Frozen FC source](https://github.com/google-deepmind/formal-conjectures/commit/326cddb8eee07ae19c82d4adee81af8288eac55b)

The issue states nonempty players and states. The Lean predicate permits
the empty cases, which satisfy the same assertion vacuously. Each action
set is nonempty. The issue was still open when checked on November 30.
The sources for uniform minmax and finite-horizon identification were
rechecked in their primary versions. They supply separate ingredients
of the argument. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf) ·
[Alon et al., Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

The proved auxiliary result is `DeterministicGame.fullReduction`. It
equates universal existence for arbitrary finite games, deterministic
games, and deterministic games awarding one unit prize per date. The
theorem `exists_deterministic_simulator_counterexample` shows that any
failure yields a failing simulator of that particular game on player
type `Option I`. The additional prize encoding allows a passive residual
recipient. Universal existence itself remains unresolved, including
in the deterministic one-unit-prize class. The main campaign goal
remains paused.
[Exact Lean statement](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Target.lean) ·
[Final declarations](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/DeterministicReduction.lean)

## Verified proof

1. A finite balanced occupation and closed cut witnesses give an
   irreducible represented occupation after adding a small exploratory
   stationary flow. Greedy deterministic scheduling realizes each state's
   real conditional mixture with bounded visit count discrepancies.
   The Poisson potential and the discrepancy correction make the
   prescribed reward plus potential change have the intended conditional
   mean.
2. An alarm tests a player's own action and expected score against the
   rivals' marginals. An unsupported move is identified before observing
   the successor. The register freezes at the first alarm and punishment
   starts from the actual feasible successor history. The honest
   second-moment argument controls false alarms uniformly, and the
   pre-alarm accounting and successor cap cover arbitrary unilateral
   behavior at every large horizon. Closure of the menu affects only
   the accuracy used to select the finite occupation. All endpoint
   controllers are now available from the actual nominal minmax limits.
3. For a patch of radius $\rho$ retain a finite product grid with pure
   caps at most center plus $2\rho$ and eligibility at center plus
   $4\rho$. Marginal simplex decompositions reproduce the entire nominal
   successor law at every row capped by center plus $\rho$. For the
   finite controlled kernel, the discounted maximal class-change cost
   is uniformly bounded. For each stationary pure selector a finite
   positive support path reaches a sink, where the class-change charge is
   zero. The finite selector and path bounds are independent of discount.
   A limit yields the rank inequality and a minimum principle makes
   the rank constant in each class. Price equality uses each actual
   capped row and the maximum principle, above center plus $4\rho$.
4. A finite partition by smooth squares interpolates ranks on a compact
   convex payoff box. At an active patch the shift interval
   $[5\rho,15\rho]$ lies inside its price agreement range. For each
   feasible public successor, evaluate the nominal child at
   $w+\delta\mathbf{1}+r(z-w)$, where $r$ is the adaptive likelihood
   ratio and $z$ is the actual child ceiling. At eliminated zero-mass
   outcomes assign the nominal successor floor. This preserves each
   unilateral comparison and the honest slack exactly.
5. The actual smoothed price error is at most $C\theta(H+B)$, with
   $H$ the nominal weighted class drift and $B$ the adaptive squared
   displacement. The blended rank decreases by at least
   $H/4-C(l+B)$, where $l$ is the total honest slack. The proof uses a
   common-gradient term, the coordinatewise nonpositivity of the
   honest mean displacement, and Young's inequality on derivative
   differences scaled by the square-root patch weight. A quadratic
   potential absorbs the variance. The fixed shift and terminal
   approximation cost at most one eighth of the original root margin.
   Scaling the three remaining coefficients linearly in a sufficiently
   small row tolerance costs another eighth.
6. Augmented table minmax limits converge to the nominal limits.
   Uniform menu approximation holds on the strictly larger nominal
   payoff box. Select an index of one sequence of positive tolerances
   satisfying the floor, menu, and rank bounds together. Uniqueness of
   the sampled discounted limits discharges the universal floor premise.
   The corrected lower certificate telescopes at arbitrary depth and
   contradicts arbitrarily cheap adaptive trees. Nominal minmax,
   regional controllers, and the simulator reduction are all discharged.

The read-only independent reviewer reconstructed the monitored
controller, the finite patch rank, the transport estimates, and the
fixed-tolerance assembly. The paper-style proof map records additional
dependencies for the nominal price, augmented table, real quantifier
elimination, and prize-block steps.
[Proof map](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/PROOF.md)

## Failed shortcuts and exact replacements

- Periodic visits alone can represent only rational frequencies.
  Replacing real weights by rational weights can destroy balance and
  changes the centered-payoff equation. The greedy count schedule
  works at the given real weights and preserves the exact equation.
- An alarm defined from a raw current score can forget an earlier
  crossing. A register stores the first alarm and freezes the score.
  Testing an unsupported action after conditioning on its successor
  also forfeits the averaged pure cap. The test is made before that
  successor is drawn, then the punishment uses the realized state.
- Independently choosing one grid product need not reproduce the row
  being bounded. Separate barycentric marginal weights and their product
  reproduce it exactly in the linear rank calculation. The game
  prescriptions themselves remain independent at every public history.
- A patch outside the support of its weight need not cover the present
  row. The rank estimate requires drift only for active patches. The
  squared-root derivative estimate makes the derivative of a zero
  weight vanish there.
- A pointwise row perturbation bound of order $\theta$ would accumulate
  with tree length. Radial Taylor and class agreement charge displacement
  and cut mass instead. Those terms are absorbed by the rank and
  quadratic drifts before telescoping.
- The trivial equality of a state with itself does not imply that it
  lies in an eligible physical class. Use reflexivity for the diagonal.
  For distinct states with zero jump, the closed class excludes the
  cemetery and uses only eligible grid rows.

## Reproduction

The review checkout pins Lean 4.33.1 and Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474`. The vendored Sturm–Tarski
source versions are documented in its README. In the checkout use
`lake exe cache get` and `lake --wfail build DeterministicGame`.
The bounded local replay from this directory uses the same material
and prebuilt import dependencies. It compiles all modules in import
order, serially, with warnings as errors, at most 55 CPU seconds,
75 elapsed seconds, 2,200 MB of Lean memory, and one Lean thread per
module.

```sh
python3 replay_deterministic_reduction.py --project "/path/to/formal-conjectures" --log regional_integrated_replay.jsonl
python3 audit_sturm_review.py --log regional_integrated_replay.jsonl
```

The decisive declarations report only `propext`, `Classical.choice`,
and `Quot.sound` transitively. The integrated replay checked 171 files
with warnings as errors in 270.58 compiler CPU seconds. All 171 staged
Lean source hashes matched, and all 369 transitive axiom reports showed
those same three axioms. GitHub's private `main` points to
`0e5327da8c9be31b997ca931a40644e120f6e4e5`.
[Review snapshot](https://github.com/bocowgill/deterministic-game-reduction/tree/0e5327da8c9be31b997ca931a40644e120f6e4e5) ·
Replay (historical record omitted)

At 6:16 p.m. Eastern on November 30 all 579 tracked process IDs and
289 Lean process groups were absent. The serial driver exited normally.
The unrelated Lean/MCP processes were idle at the inspection and were
preserved. No signals, reset, or paid credits were needed.
Process closeout (historical record omitted)

## Next action

The private GitHub snapshot is for user review. A future Palomar
release can use a standalone Challenge statement matched to the exact
theorem, the supported registry toolchain, and an approved publication
license. A separate research direction for #7957 is to seek existence
or a counterexample directly in the deterministic unit-prize class.
