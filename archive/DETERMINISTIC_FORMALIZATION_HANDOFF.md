# Deterministic-game reduction Lean handoff

## Complete reduction on November 30

The private review snapshot [0e5327d](https://github.com/bocowgill/deterministic-game-reduction/tree/0e5327da8c9be31b997ca931a40644e120f6e4e5)
proves `DeterministicGame.fullReduction` and the same-game deterministic
counterexample transfer with one extra strategic player. This closes the
regional controller, finite patch ranks, and fixed-tolerance transport.
The one-unit-prize equivalence is included. The full Lean replay checked
171 modules and the headline depends only on `propext`, `Classical.choice`,
and `Quot.sound`. All owned jobs have exited. The original existence
goal is paused and remains open in the equivalent deterministic
unit-prize class. The repository is private for review. Palomar intake
is pending user review. [Proof and pickup record](regional-and-patch-transport-pickup.md)

## Uniform punishments and regional transport checkpoint

The private GitHub review snapshot [bc3e454](https://github.com/bocowgill/deterministic-game-reduction/tree/bc3e454c6552ec7a7e82d9d6574c906b05e88e72) proves nominal uniform minmax punishments at the genuine floor. It also checks bounded public potentials for periodic visit schedules, alarm and tail accounting, nominal price equality on communicating classes, and conditional rank and Taylor estimates throughout a fixed positive row band. Realizing each closed regional menu with an actual monitored strategy, constructing the finite patch ranks, and instantiating the estimates for the physical game's smoothed price remain open in Lean. The original FC #7957 goal remains paused and unresolved. The deterministic reduction has not been submitted to Palomar. [Pickup notes](uniform-regional-transport-pickup.md)


## November 30 actual nominal trees and smooth prices

[Current pickup record](nominal-tree-implementation-checkpoint.md) gives the exact Lean scope, failed shortcuts, frozen target, and reproduction commands for the [private review snapshot](https://github.com/bocowgill/deterministic-game-reduction/tree/420568bad6b597caef825e8335da66d00c2162cc). The timeout classification is now proved against the original behavioral deviations. The cost correspondence, uniform installation given the controller inputs, positive nominal margin under those inputs, and nominal smoothing all pass Lean. The uniform controller existence and transport to one fixed positive row tolerance remain open in Lean. [Uniform punishment paper route](uniform-punishment-pickup.md)

## November 30 Sturm–Tarski, quantifier elimination, and nominal trees

Private GitHub review snapshot [bae876b7a5ad9a82a656b80ec971350cf1b0cab7](https://github.com/bocowgill/deterministic-game-reduction/tree/bae876b7a5ad9a82a656b80ec971350cf1b0cab7). The full FC #7957 research goal remains paused. The user explicitly restarted the separate formalization work after the campaign cutoff. No Palomar submission was made.

### Exact target and verified scope

The frozen target `FullReduction` compares three universal uniform Nash payoff existence statements in the same model. At each tolerance the witness is one profile for every initial state and all horizons beyond one threshold, against all unilateral behavioral deviations. The payoff vector is selected before the tolerance. The scope is finite games, publicly observed moves and states, and independent behavioral strategies. [Lean target](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Target.lean) · [Frozen FC source](https://github.com/google-deepmind/formal-conjectures/commit/326cddb8eee07ae19c82d4adee81af8288eac55b)

- The adapter `scalarSturmTarski` supplies the exact signed whole-line sum at distinct real carrier roots. Positive pseudo-remainder multipliers, terminal divisibility and the original Tarski seed are checked. The local backport pins TauCeti `1c497c347f615b3087cb605f8cf743e591376105` and two Mathlib prerequisites at `6b7abb3c7686292736be2955bd3eb9ebf63b456a`. It supplies the real sign-constancy property from polynomial continuity and preserves the old project pin. [Sturm adapter](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/ScalarSturmTarski.lean) · [Upstream provenance](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/SturmTarskiBackport/README.md)
- Root moments and simultaneous tail signs give uniform preservation of all attainable sign profiles. At each parameter point the carrier is the product of exactly the specialized nonzero polynomials. The finite tests cover every possible subset. Zero derivatives are skipped. Joint tail signs use one real point for the whole family. The finite-block projection handles empty blocks, arbitrary free-variable type, Boolean operations, and alternation. `unaryPolynomialElimination` produces existence of a finite Boolean sign description, which discharges the discounted regularity, uniform off-path floor and augmented common-limit premises. This is a classical existence proof of a sign description. [Profiles](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/ParametricProfiles.lean) · [Projection](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/PolynomialProjection.lean) · [Unary elimination](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/UnaryElimination.lean)
- `nominalTreePrice_step` proves the exact Bellman inequality of the infimum over finite nominal-tree costs in the upper orthants. The cost is nonnegative. `translated_nominalTreePrice` proves that the pointwise terminal and step inequalities survive a common upward shift of the parent and each child, with the sum of the shift subtracted from each price. This is the exact algebraic input to convolution. [Nominal tree price](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/NominalTreePrice.lean)
- `finite_timeout_label_of_path_masses` proves the deterministic error bound $2n^2sqrt q$ on a finite timeout event, from the pointwise product identity for single and double override masses and the double-override mass bound. Sion's theorem instantiates minimax on two finite simplices. Rounding chooses the largest marginal label. The product identity needs no division by honest mass. Pure-plan mixtures for the concrete game history law are proved on paper and remain to be instantiated in Lean. [Finite timeout label](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/FiniteTimeoutLabel.lean) · [Paper derivation](finite-timeout-label-paper.md)

### Exact remaining obligation

`fullReduction_of_robust_certificates` takes one premise, `RobustCertificateExistence` for all finite games. From failure of `UniformAt G s` this premise must construct one tolerance $0<	heta<1/2$ and a positive root margin uniform over feasible root ceilings and tree depths at the genuine augmented minmax limit. The positive certificate inequality must hold at every actual adaptive row and against every pure action override at each history. It has no presumption of subgame perfection.

The first missing bridge is to implement arbitrarily cheap nominal trees as actual uniform witnesses. Instantiate the finite statistical game on stopped public leaf histories. The adversary indexes a player and one pure plan up to the deadline. Show that summing the product lottery of a behavioral deviation over unused plan coordinates reproduces its exact leaf law, including paths null under the honest profile. Use the deterministic labels to assign uniform punishments in the state actually reached. Implement each good regional option with honest payoff $b$ and unilateral ceiling $d$. The finite prefix and all terminal continuations must be selected independently of the evaluation horizon. The fixed payoff vector then follows by compactness. A bound on honest timeout frequency alone does not control deviation-triggered timeout. A single predetermined label fails even when honest timeout probability tends to zero, as the one-stage witness in the paper note shows.

Once implemented, nonexistence gives a strictly positive infimum over root ceilings. Extend the price above each floor, prove measurability and smooth the translated price, and construct finite local class ranks and common-price equality on each class. Transport with the actual row likelihood ratios. The permitted cumulative residuals are controlled by the incentive slack, weighted interclass transitions, and quadratic displacement. A constant per-step approximation residual cannot survive unbounded tree depth. [Paper nominal certificate](full-game-ceiling-certificates.md) · [Patch construction](piecewise-full-game-certificates.md) · [Row transport](fixed-support-rational-reduction.md)

### Failed attempts and boundary cases

- Importing the newer upstream package wholesale would change the pinned toolchain and bring in real-closure dependencies unrelated to the scalar theorem. The narrow import backport preserves Lean 4.33.1. An initial compatibility script omits four final manual adjustments. Use the committed source to reproduce the checked adapter.
- A fixed product of every specialized input vanishes when any factor specializes to zero. The finite subset tests repair this. The zero derivative of a nonzero constant is never treated as a finite root carrier.
- Separate tail witnesses per polynomial do not prove a jointly realized profile. The proof uses a shared tail beyond a finite bound. A projection proof with implicit induction binders failed Lean unification and was replaced by explicit predicate arguments.
- A fixed blame label or an estimate conditional on timeout has the wrong quantifier strength. The finite theorem bounds the unconditional event of timeout and wrong identification, uniformly over all adversary choices; even the best label may incur order $sqrt q$ error.
- Independent review reconstructed the scalar boundary cases, the projection structure, the scope of the remaining certificate premise, and the finite-label argument including early stops and null leaves. It ran no extra builds.

### Reproduction

From this handoff directory use the pinned dependency location and capped serial replay.

```sh
python3 replay_deterministic_reduction.py --project "/path/to/formal-conjectures" --log sturm_qe_integrated_replay.jsonl
python3 audit_sturm_review.py
```

The full dependency-ordered replay covered 113 files. The three later timeout modules were checked in import order with the same capped runner. The indexed-source audit matches all 116 Lean files to successful warnings-as-errors runs and 261 transitive axiom reports to exactly `propext`, `Classical.choice`, and `Quot.sound`. The selected runs used 163.9 Lean CPU-seconds total. The runner caps each check at 55 CPU-seconds, 75 wall-seconds, and 2200 MB, with one Lean worker. Integrated replay (historical record omitted) · Targeted replay (historical record omitted) · Source audit (historical reference)

### Closeout

The private remote main ref matches the clean local commit. The process audit at 20:09 UTC found all 349 recorded process IDs for this formalization absent and no live campaign jobs. Every recorded Lean process group had exited. An unrelated idle connection overlapping a historical ID was preserved, along with the other editor and MCP connections. The full research goal remains paused. Process audit (historical record omitted)

## November 30 symbolic Sturm-chain checkpoint

The private review commit is [375e3618c1e5217e9f9dedec1a4bf2ff332ef217](https://github.com/bocowgill/deterministic-game-reduction/tree/375e3618c1e5217e9f9dedec1a4bf2ff332ef217), verified on GitHub `main`. Independent review checked the symbolic branch choice, the degree and fuel argument, and the precise scope of the scalar premise. The original FC research goal remains paused.

[ParametricRemainder.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/ParametricRemainder.lean)
proves the fixed-branch symbolic remainder specializes exactly. At a proposed
divisor degree d, multiply the current dividend by the square of the d-th
coefficient of the divisor, then cancel the scheduled coefficient. On the
branch where d is the actual degree that coefficient is nonzero and all the
scaling factors are strictly positive. The remainder has degree below d
and is congruent to a positive multiple of the dividend modulo the divisor.

[ParametricSturmChain.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/ParametricSturmChain.lean)
now constructs a finite family of parameter polynomials before either
specialization. It includes coefficients up through the common input degree
bound and recursively includes the tests of every possible actual-degree
branch. Matching signs implies matching zero tests, degrees and leading
signs at each step, hence identical lists of signs at both tails. The
chain decreases degree strictly at each nonzero remainder and the final
sign list is independent of extra fuel. This handles the zero second input,
rank drops to degree zero, and arbitrary real coefficient specializations.
`query_determined_by_finite_tests` applies this argument to the symbolic
pair (P, P′Q), conditional on the stated scalar `ScalarSturmTarski`.

The source search located a full scalar root sum theorem in
[TauCeti at 1c497c3](https://github.com/TauCetiProject/TauCeti/blob/1c497c347f615b3087cb605f8cf743e591376105/TauCeti/Algebra/Polynomial/Sturm/Infinity.lean#L180).
`TauCeti.Sturm.sum_sign_univ` accepts a signed remainder sequence and
an `IsTarskiSeed`. The [Hex mirror at e869b0f](https://github.com/leanprover/hex-real-roots-theory/tree/e869b0f6c1e45199498994faf0de1b01786a97a7) imports that same theorem. These versions are pinned to Lean
4.35.0-rc3 and the review checkout uses Lean 4.33.1. No version migration
or backport was attempted in this turn. Inspect the scalar dependency
cone and check a compatible import in a separate build before modifying
the review checkout. Prove the actual list meets the source recurrence,
seed and tail conventions, including the case where P′Q is zero and
when its degree initially exceeds the carrier's. If a reduced seed is
needed, use the positive-scaled remainder and add the carrier degree to
the initial symbolic branches. Then close the Boolean projection
assembly and iterate across all finite quantified blocks. The robust
certificate proof retains the existing nominal implementation and
local rank obligations.

Both new modules passed focused serial warnings-as-errors replays
against the pinned 4.33.1 cache. The replay (historical record omitted)
uses the same commands as the earlier checkpoint with the corresponding
source and olean module names. All reported transitive axioms in the
successful builds are propext, Classical.choice, and Quot.sound.

At closeout all 14 owned Lean and replay wrapper PIDs in the 7 logged runs had exited. No signals were needed. The weekly allowance showed 88% remaining. The work stopped before 2:40 p.m. Eastern.

## November 30 unary real elimination checkpoint

The private GitHub review snapshot [b9a24663303f77c60cf0ca4b22ad6799543b0d6e](https://github.com/bocowgill/deterministic-game-reduction/tree/b9a24663303f77c60cf0ca4b22ad6799543b0d6e) is on remote `main`. The original FC research goal remains paused. Independent reconstruction checked the product expansion, its zero cases, and the distinction between signs at supplied points and signs in parameter-dependent root sets.

The exact Lean goal is `UnaryPolynomialElimination` in
[DiscountFormula.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/DiscountFormula.lean).
A unary output may quantify arbitrary finite blocks at nested levels. The
existing root-witness theorem works at fixed real coefficients. At a fixed
specialization it reduces the candidates to roots of a carrier, roots of
its derivative, and two tail sign vectors.

[PolynomialSignCounts.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/PolynomialSignCounts.lean)
now proves exact sign counts and equality of realizable sign vectors from
equality of query tables. For a sign t in {-1,0,1}, the three indicators are
1−t², (t²−t)/2, and (t²+t)/2. Multiply the applicable indicators over all
coordinates and expand the finite product of sums. Sum over the distinct
points of the supplied finite root set. Multiplicativity of signs identifies
each term with a Tarski query of a product of the original polynomials.
This handles the empty family and empty root set as well as zero input
polynomials. The audit of the two new declarations reports only
`propext`, `Classical.choice`, and `Quot.sound`.

The unresolved step is parameter-uniform query evaluation. For symbolic
polynomials in the eliminated variable with bounded degrees, prove that
each signed sum over distinct roots of a nonzero carrier is determined by
the signs of a finite family of polynomials in the remaining coordinates.
Use the Cauchy index of p′q/p and the signed pseudo-remainder identity
from [Cohen and Mahboubi, §5.3](https://lmcs.episciences.org/844/pdf).
At a repeated real root of p, the residue of p′/p is its positive
multiplicity, so the sign is still counted once. A zero of q at such a
root removes the pole. Branch on actual degree and zero polynomials
before each remainder. A remainder computation at one fixed tuple
of coefficients cannot justify the projection where the degree drops.
For a nonzero constant carrier use the tails directly. In characteristic zero the derivative of a positive-degree carrier is nonzero. After parameter-uniform query evaluation, combine the carrier and tail
tests and iterate a one-coordinate projection over finite blocks.
The robust-certificate branch retains its previous stated obligations.

For this checkpoint run from the review checkout:

\`\`\`sh
python3 ../../replay_lean.py --project "/path/to/formal-conjectures" \
  --module-root . --import-dir .proof-build \
  --source DeterministicGame/PolynomialSignCounts.lean \
  --olean .proof-build/DeterministicGame/PolynomialSignCounts.olean \
  --log ../../unary_elimination_replay.jsonl
\`\`\`

The replay log (historical record omitted) records 5 bounded attempts. The last one passed with warnings as errors and its source hash matches the committed module. The closeout found all 10 owned Lean replay and wrapper PIDs gone. Unrelated editor and MCP processes were preserved.

## November 30 integrated simulator and adaptive tree checkpoint

The original question in FC #7957 remains open. This checkout formalizes an implication between three universal existence statements. The source target stays frozen at [FC revision 326cddb](https://github.com/google-deepmind/formal-conjectures/commit/326cddb8eee07ae19c82d4adee81af8288eac55b). The absolute payoff vector precedes the tolerance, and the profile and threshold precede all initial states, horizons, and deviations. Strategies are independent at simultaneous moves and can depend on the whole public history. The original FC campaign remains paused.

The private GitHub review snapshot is [e31d396f4ef62ccd386ab221059de50b804e2fdd](https://github.com/bocowgill/deterministic-game-reduction/tree/e31d396f4ef62ccd386ab221059de50b804e2fdd). Remote `main` points to that commit. This package is for GitHub review. The final replay verified all 83 local Lean modules and checked their source hashes against the committed contents. All 239 reported transitive axiom sets are `propext`, `Classical.choice`, and `Quot.sound`. The final replay (historical record omitted) took 126.44 Lean CPU seconds across the serial run.

### Latest verified scope

- The concrete two-date simulator, with exactly one new strategic player, gives [adaptive witnesses at statewise starts](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AuditSimulation.lean). The finite weighted comparisons protect against every behavioral deviation, including one that forces a bad row absent on the honest path. The proof does not take a limit in the index of the first audit.
- The [prize equivalence](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Rounding.lean) is unconditional. At complete blocks the prize game agrees in expectation with the rounded source game against all lifted deviations. A uniform real-reward perturbation bound and compactness remove rounding and fix the target vector.
- The product-averaging identity and signed cylinder approximation work on arbitrary measurable trajectory events without conditioning away action independence. The actual honest and best-response accounts are a martingale and supermartingale. The expected empirical rewards on each event converge along the same subsequence that defined the accounts. [Conditional rewards](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/ConditionalOccupation.lean)
- Exact balanced finite modes on positive-probability recurrent cells and exactly closed cut crossings have been proved in Lean. To construct a crossing, maximize its contribution over the finitely many tuples, fix a tuple and state along a subsequence, and compare every limiting rectangle tuple to its product weight. The recurrence result forces this rectangle to be closed. Marginal mixing with the crossing tuple gives positive crossing and arbitrary cap slack. [Balanced modes](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/CellOccupation.lean) · [Crossings](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RegionalBridge.lean)
- Measurable rational bins for the limiting accounts give an actual good-menu test at the current record. Countably many null bins can be discarded simultaneously. On almost every path, the current state is eventually recurrent and the current accounts converge to the bin. This route supersedes the planned posterior-concentration proof. For unselected feasible histories, use the minmax timeout. Any record passing the menu test obeys the chosen account bounds, including when it was null under the prescribed profile. The honest fold of the timeout indicator equals its probability under the actual adaptive trajectory. Given common finite-horizon and discounted augmented minmax limits, arbitrary adaptive witnesses now yield arbitrarily small finite-tree costs. [Menu selection](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RecordMenus.lean) · [Small trees](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveSmallTrees.lean)
- Nearby regional menus, including pairs with distinct honest and reply coordinates, uniformly approximate nominal menus in a strictly larger payoff box. Fixed-dimensional finite convex weights and atoms handle balanced occupations. Nominalize cut witnesses at late finite indices to preserve positive crossing even if the limiting mode would never cross. A larger nominal box permits slack at caps equal to the old boundary. [Menu stability](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RegionalStability.lean)
- The Lean theorem `fullReduction_of_elimination_and_robust_certificates` assembles the exact equivalences conditional on two named mathematical premises. `UnaryPolynomialElimination` supplies the common augmented limits. `RobustCertificateExistence` supplies a strict adaptive certificate at some positive tolerance from nominal nonexistence. Lean already checks lower bounds on the actual adaptive cost from such a certificate, and it checks the algebraic correction from specified local estimates. All audited verified declarations use only `propext`, `Classical.choice`, and `Quot.sound` transitively. [Certificates and exact assembly](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RegionalCertificates.lean)

Lean also verifies the actual quadratic drift, radial secant error from a
derivative Lipschitz estimate, rank perturbation at the base price, and
the shifted good-leaf and timeout inequalities from menu and floor
approximation. The likelihood-ratio adjusted child price stays in the
enlarged box and above the nominal minmax at every legal successor,
including arbitrarily small positive transition coordinates.
[RegionalAnalytic.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RegionalAnalytic.lean)

### Failed routes and next obligations

- Unconditional nominal-to-adaptive perturbation by bounding each transition error times the tree depth does not work. The small-cost tree depth is chosen after the row tolerance and can exceed any fixed inverse tolerance. The local residual must telescope without a depth factor.
- A recurrent event can bias the action distribution. Using its conditioned path law to justify fresh independent products would be wrong. The Lean proof first averages products under the original law on cylinder tests and extends the integrated identities to the recurrent event.
- A good terminal honest payoff can be below the minmax floor even when its reply ceiling is above the floor. Keep the two terminal values. Independent reconstruction confirms that the full paper certificate can use relaxed terminal pairs directly, with ceiling above the cap and charge given by ceiling minus honest payoff. The nominal positive-gap and transport arguments use this same objective, so diagonal pruning is dispensable for the reduction.
- A cut witness at an accumulation point can lose its strictly positive crossing probability. The proof verified here fixes this by transporting a sufficiently late finite-index witness to the nominal rows, while using its limit only to control caps.
- Univariate root finding at concrete coefficients is insufficient to eliminate arbitrary real parameter families. The named Lean obligation remains a finite Boolean polynomial sign description after projecting quantified real variables. The root/tail witness lemma identifies the search locations. A uniform sign-count or another verified elimination procedure remains needed.
- For `RobustCertificateExistence`, first formalize nominal implementation of relaxed trees. This needs closed regional controllers and uniform physical minmax punishments, with finite public attribution for timeouts. Next construct the exact positive smooth nominal potential from the nominal tree gap and the feasible-step Bellman inequality. Prove the patch-class equalities and the local rank drift with a common constant, then supply the transport inequalities to `regionalCertificate_of_local_transport`. The paper argument and exact hypotheses are in [the proof map](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/PROOF.md) and [fixed-support transport](fixed-support-rational-reduction.md). A certificate proved only for stationary or bounded-memory deviations would not settle these obligations.

### Concrete pickup order

1. Define uniform punishment against one unrestricted player at a labeled
   state, with one opposing profile independent of the assessed horizon.
   The checked best-response upper minmax at each fixed horizon does not
   supply this quantifier. Neyman's Corollary 1(a–b) concerns exactly the
   required independent opponents and gives a history-adapted discount
   construction. [Primary source](https://ratio.huji.ac.il/files/dp295.pdf)
2. Formalize nominal implementation at fixed finite depth with two supplied
   inputs first, a regional continuation with honest value and separate
   deviation cap, and a finite-history timeout attribution rule. Apply
   the rule to the physical tree with one public dummy chance actor after
   each joint action. For a timeout of honest mass below q, its false
   attribution probability under any one physical deviator is at most
   two times the square root of the physical player count times q.
   Choose the finite prefix before the asymptotic horizon and use the
   maximum continuation threshold over its finitely many feasible
   endpoints. [Alon et al., Theorem 2.6 and Remark 2.10](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)
3. From failure of that nominal implementation criterion, obtain a positive
   infimum of relaxed finite-tree costs on the nominal price box. The
   adaptive certificate uses an enlarged nominal box followed by a single
   small positive shift. Formalize the exact smooth potential and finite
   patch classes of the zero-cost nominal steps. Complete the derivative
   disagreement bound for the actual patch partition. Supply the resulting
   local estimates to the already checked correction and telescoping.
   A small next analytic lemma is the square-root derivative bound for a
   nonnegative smooth patch. On each coordinate line, a globally
   nonnegative function with derivative Lipschitz constant L has
   |f'(x)|² ≤ 4L f(x): apply the first-order remainder bound
   L|y−x|² at y=x−f'(x)/(2L). Treat L=0 separately using nonnegativity of
   the affine function. This supplies the per-coordinate factor sqrt(χ)
   once the actual finite partition and derivative bounds are available.
   This argument has been written here as a paper pickup step.
4. In parallel as a mathematical branch, prove unary real elimination with
   arbitrary coefficients or a directly sufficient semialgebraic sign
   theorem for the sampled discount curves. Keep compiler checks serial.

### Reproduction

Run from the research directory with the pinned read-only Lean and Mathlib cache.

\`\`\`sh
python3 replay_deterministic_reduction.py --project "/path/to/formal-conjectures"
\`\`\`

The driver walks the local import graph serially. Each replay is warnings-as-errors with 55 seconds CPU, 75 seconds wall time, and a 2200 MB Lean cap. The JSONL records the source hash, package revisions, owned Lean and wrapper PIDs, transitive axioms reported by the source, and verified process-group exit. No build is launched by the process audit.

## November 30 simulator checkpoint

The new simulator branch passed the capped checks through `TransitionSimulation.adaptiveWitnesses_of_all_simulators`, `TransitionSimulation.simulator_counterexample`, and `TransitionSimulation.fullReduction_of_extraction`. Its only remaining mathematical hypothesis for the full reduction is the existing exact `AdaptiveExtraction` proposition. The prize equivalence remains unconditional. The original FC #7957 campaign is paused.

The simulator uses `Option I` players. Each physical action is followed by the simultaneous audit, with only nominal-support successors available to the additional selector. Canonical histories include all feasible physical records and are injective. The independent product at an audit factors into selector law and joint report law. At complete pairs of dates, one normalized round pays the physical stage reward, with absorbent receipts starting at the next round.

The verified finite-horizon proof charges the number of rounds remaining after each first event. The truth and abstention deviations bound this weight for first tests. A challenge on the first bad row, including a bad row that coincides with a test, gives the bound for first bad rows. Its comparison subtracts the first-test charge from the honest payoff. A corrected-game deviation can force an honestly null bad row. The actual lifted strategy handles this by inspecting the selector's prescribed law at every feasible pre-action audit history, and choosing a signed report before any current action is realized. The actual domination is in expected payoff, since a favorable expected test can have adverse individual realizations.

See [AuditSimulation.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AuditSimulation.lean) and serial replay log (historical record omitted). The companion proof description is in [adaptive-kernel-extraction.md](adaptive-kernel-extraction.md). No Palomar action is authorized for this review package. The next action is the product-averaging cylinder identity in the adaptive extraction argument.

## November 30 discounted regularity and adaptive occupation checkpoint

The private GitHub review snapshot is [4be64a6a7b1536bbabc5d3c0895b5d573d49d5cc](https://github.com/bocowgill/deterministic-game-reduction/tree/4be64a6a7b1536bbabc5d3c0895b5d573d49d5cc). GitHub `main` and the local checkout share that revision. Palomar review has not started for this package.

The original FC #7957 research goal remains paused. This work concerns the stochastic-to-deterministic reduction and leaves both `AdaptiveExtraction` and the stochastic-to-deterministic half of `FullReduction` open in Lean. The exact source target is [Target.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Target.lean), using the [frozen FC revision](https://github.com/google-deepmind/formal-conjectures/commit/326cddb8eee07ae19c82d4adee81af8288eac55b). A uniform payoff precedes the accuracy, one profile and threshold precede all starting states and all large horizons, and the deviation class is all unilateral behavioral strategies. The complete deterministic one-prize equivalence is checked separately.

### Discounted regularity

1. [DiscountRegularity.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/DiscountRegularity.lean) bounds the perturbation of the discounted Bellman fixed point on the whole common reward box and proves continuity for positive discounts.
2. [DiscountFormula.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/DiscountFormula.lean) expresses a strict upper cut of the actual Bellman map via existence of independent legal real simplex weights with all finitely many pure own-action scores strictly below the cut. The strict gap permits an approximate opposing product, so there is no assumed optimizer. Equality of strict cuts gives the fixed-point graph, including its explicitly defined zero extension. The graph yields a polynomial formula for the right-local-minimum set of each coordinate.
3. [RightLocalMonotonicity.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RightLocalMonotonicity.lean) proves all univariate polynomial signs are constant sufficiently near zero on the right. For a continuous coordinate, if every point in such an interval is a right-local minimum, the compact maximum of a slightly tilted increasing function rules out a decrease. If no point is a right-local minimum, the compact minimum on an interval with strictly higher right endpoint rules out an increase. This gives a monotone or antitone tail of the sampled discounts. `robust_offpath_of_elimination` combines both discount curves with the augmented table bound and gives the common horizon threshold conditional on `UnaryPolynomialElimination`.
4. The unresolved algebraic step is eliminating nested quantified real variables with arbitrary real input coefficients in that unary condition. [PolynomialRootWitness.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/PolynomialRootWitness.lean) reduces a sign vector witness for finitely many one-variable polynomials to a root of a carrier or its derivative, or a sign vector at one of the two tails. The available Lean univariate procedure only treats concrete inputs. Its certificate does not project arbitrary real parameter families. A parameter-uniform sign count on roots is the next step. One route is the Hermite trace-form signature identity, followed by branching on vanishing leading coefficients and using signs of polynomial expressions in the remaining parameters. Convert these sign counts to finite Boolean tests for the quantified formula.

Neyman's [discounted semialgebraic argument and minmax result](https://ratio.huji.ac.il/files/dp295.pdf) gives this regularity on paper for independent opponents. [Cohen and Mahboubi](https://doi.org/10.2168/LMCS-8(1:2)2012) mechanize real quantifier elimination in Rocq. The checked Lean branch exposes the elimination statement as a hypothesis. It does not add it as an axiom. Search notes include [the concrete univariate Lean procedure](https://github.com/kim-em/hex-dev/blob/main/reports/decision-procedures-alignment.md).

### Adaptive transfer

1. [AdaptiveAccounts.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveAccounts.lean) extracts a single subsequence of absolute deadlines for honest accounts and arbitrary best responses at every feasible history. Each history uses its actual remaining length. It checks the honest Bellman equality, the deviation inequality for each pure current override, the eventual floor inheritance, and the root regret bound. [TableFloorStep.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/TableFloorStep.lean) proves the one-step upper-minmax lower floor using the actual adaptive row.
2. [AdaptiveStoppingCost.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveStoppingCost.lean) bounds stopping cost by $q+|I|(r+2e+Cq)$ once leaf estimates are available, with no tree-depth factor. An initial attempt used one value for both honest payoff and deviation ceiling. The reviewer rejected that step because an honest terminal payoff can be below its security floor even when the ceiling is above it. The checked version keeps separate terminal values. The supplied $q$ is the honest fold of timeout charge. Obtaining the good leaf estimates from the trajectory and identifying the timeout indicator in a realized tree are separate obligations.
3. [AdaptivePreAction.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptivePreAction.lean) verifies the growing pre-action filtration has the same conditional expectations as the latest record under the actual law. The proof uses almost-sure coherence to recover earlier records. Conditional Borel–Cantelli uses the original law and the product-averaged transition hazard. [RecurrentHazards.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RecurrentHazards.lean) verifies summable outward hazard, divergent internal cut hazard, and arbitrarily late positive crossings with small leakage-to-crossing ratios. It intersects the probability-one cut facts before using the path's random recurrent set. The paper check transfers the ratio to nominal rows with factor $(1+\theta)/(1-\theta)$.
4. [AdaptiveOccupation.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveOccupation.lean) uses eventually exact cylinder tests to establish integrated empirical flow balance on any measurable trajectory event. It counts actual adaptive rows evaluated on the realized actions. It proves conditional means on a positive-probability cell by dividing by the fixed cell mass. A cell can bias play, so recomputing the conditional kernels under the cell law would be incorrect. No pathwise empirical reward convergence is used or asserted. An independent reader reconstructed this scope, the pre-action law, recurrence, and the ratio step.

The first remaining occupation step is the product-averaging cylinder identity. For a bounded observable $f$ of turn $n+1$, test against a cylinder through turn $n$, and use `nextKernel_comp_history` and concentration of `actionKernel` on its input history. The two observations $f(x)$ and $\int f\,d(\operatorname{actionKernel}(x.1))$ have equal set integrals against that cylinder. Then apply `tendsto_event_average_sub` to the realized-row and product-row terms. Separately identify cell rewards via the honest account and common deadline. For each cut pick a fixed state and crossing tuple along the verified ratio dates, use compactness of products and tables and [the checked rectangle inequality](SupportRectangle.lean), then prove the limiting cap. The remaining work is closed and balanced cap occupations, good-leaf posterior selection, uniform nominal implementation and punishment, local rank and Taylor bounds, and the complete deterministic simulator comparison.

### Reproduction

Run serially from the review checkout against the pinned Lean 4.33.1 dependency build. This list includes downstream modules affected by moved lemmas as well as the new files.

```sh
for module in AdaptiveEvaluation BestResponse ResponseProjection ContinuationShift OffPathFloor MinmaxBellman NormalizedBellman StationaryMinmax RobustDiscount TableDiscount RightLocalMonotonicity PolynomialConditions PolynomialRootWitness DiscountRegularity DiscountFormula TableFloorStep AdaptiveAccounts AdaptiveStoppingCost AdaptiveConditionalRows AdaptiveActionLaw AdaptivePreAction RecurrentHazards CylinderLimits AdaptiveOccupation; do
  python3 ../../replay_lean.py --project "/path/to/formal-conjectures" \
    --module-root . --import-dir .proof-build --source "DeterministicGame/$module.lean" \
    --olean ".proof-build/DeterministicGame/$module.olean" \
    --log ../../discount_monotonicity_replay.jsonl || exit
done
```

Each replay uses one worker and reports the source hash, package revisions, CPU and wall time, exact transitive axioms, and process-group exit. Caps are 55 CPU seconds, 75 wall seconds and 2200 MB. Replay log (historical record omitted)

The final source-hash audit covered all 52 Lean sources. The 138 declarations queried across the matching replays use only `propext`, `Classical.choice`, and `Quot.sound` transitively. The 122 replays in the current log used 228.55 Lean CPU seconds in aggregate. At 01:59 a.m. Eastern November 30 all 244 recorded wrapper and Lean PIDs were absent. All replay groups reported exit and no process matching the campaign paths remained. Unrelated editor and MCP connections were preserved. No usage reset or credits were used. Process closeout (historical record omitted)

## Previous review snapshot

The private GitHub review commit is [ec50d8e9a97d56a06f628f5f71513a4d4576cc33](https://github.com/bocowgill/deterministic-game-reduction/tree/ec50d8e9a97d56a06f628f5f71513a4d4576cc33). The local review copy is [deterministic-game-reduction](https://github.com/bocowgill/deterministic-game-reduction/tree/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11). The prize equivalence is complete. The final `AdaptiveExtraction` and `FullReduction` targets remain open in Lean. The general FC #7957 research goal stayed paused. Palomar submission is pending the user's review.

### Verified proof chain

1. `finiteUpper_le_offpath` compares the actual finite-horizon augmented upper minmax from the current state with the supremum of actual adaptive physical payoffs from any feasible record. Backward induction gives one physical pure response that dominates all augmented responses for the fixed rivals, history, and horizon. Augmented responses may use the full record of previous tables. The fresh table law is independent of simultaneous moves. `shift_response` strips the fixed physical prefix and handles off-path histories.
2. `finiteUpper_eq_minmaxTotal` and `finiteUpper_succ` identify the actual finite-horizon upper minmax with the normalized Bellman recursion. The opponents optimize over independent products. They use per-state approximate minimizers and the remaining horizon, so the error is at most N times the per-stage tolerance before normalization. The case N=0 is handled separately. `discountedBellman_eq_stationary` proves infimum over stationary independent opponents followed by supremum over stationary pure responses for the discounted Bellman fixed point.
3. `discounted_solution_bound` replaces the proposed Markov-chain tree formula with state elimination. A positive exit probability makes each elimination denominator positive. The exponent is 3^|S|−1, a bound depending only on the number of states. `table_discounted_comparison` applies it to the actual augmented and nominal games. The nominalized table game ignores all table entries. The additive bound uses the original game's reward bound, which is independent of the number of table actions.
4. `robust_offpath_of_variation` gives the uniform threshold, conditional on summable variation of the sampled discount curves in the two games. One threshold precedes the player, horizon, adaptive row rule, history, and opponent profile. A response may depend on all of those. `discountSample_variation_of_eventual_monotone` reduces the regularity premise to eventual coordinatewise monotonicity, since a payoff bound is already proved. No assumption of a separate limiting vector is needed.
5. `transported_mean_bound` cancels the common potential exactly under row normalization and charges the remaining Taylor and class error. `CertificateTree.corrected_root_le_cost` assembles the rank, variance and leaf bounds, with different rows allowed at each node. The resulting root bound is independent of depth. Its local residual hypotheses still need to be realized by an actual game and potential.

### Remaining obligations and next action

For the off-path proof, establish eventual coordinatewise monotonicity of the actual `discountSample`. A natural route is the semialgebraic graph of the independent-opponent discounted Bellman fixed point. Express each finite product simplex and payoff in ordered-field coordinates. Encode the upper minmax inequalities and the existence of minimizing products, or use the infimum characterization. Projection and one-variable semialgebraic regularity then give eventual monotonicity. The pinned Mathlib search found no equivalent real quantifier-elimination and semialgebraic monotonicity package. Neyman uses the semialgebraic discounted curve and proves the independent-opponent minmax result in [§2 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf). The Lean convergence theorem only concerns finite-horizon values. Uniform suppressing opponents for leaf implementation require their own construction.

For adaptive extraction, instantiate the checked tree inequalities with the smoothed certificate and its actual cut ranks. Construct the good and timeout leaves and show convergence of the regional payoff sets. The adaptive conditional occupation extraction is what produces the arbitrarily small-cost stopping trees. The scored deterministic simulator still needs the complete expected-payoff comparison. Follow [the paper derivation](adaptive-kernel-extraction.md), [the nominal finite-tree test](full-game-ceiling-certificates.md), and [the perturbation and patch-rank argument](fixed-support-rational-reduction.md).

### Routes and diagnostics

- The canonical table choice originally timed out in dependent `whnf`. State the finite mixture as an enumeration-independent `tsum` and convert to the finite sum only after specialization. This fixes the elaboration failure.
- Conditioning on the projected history works at the finite-kernel level. The checked [conditional-policy sketch](formalization-alternatives/BehavioralProjection.lean) and [history clock](formalization-alternatives/HistoryClock.lean) are saved outside the GitHub package. The package instead uses the backward-induction domination sufficient for the minmax bound. The two constructions have different outputs. Exact trajectory equality for every augmented deviation is still only proved at the abstract finite-kernel level.
- An error of order N times the row tolerance per average comparison gives no common large-horizon threshold. The verified discounted estimate has no such factor. Passing directly from a discounted limit by treating convergence as summable variation is also unjustified. The Lean argument uses the actual variation premise.
- The tree transport cannot be iterated with a fixed positive residual per edge. The correction charges only slack, interclass transition mass, and quadratic displacement. The conditional tree theorem records exactly those needed bounds.

### Reproduction and closeout

Replay the added modules in this order against the existing pinned dependency build.

```sh
for module in CanonicalTables HistoryExpectation AdaptiveEvaluation BestResponse ResponseProjection ContinuationShift MinmaxTransfer OffPathFloor DiscountedRows HorizonLimits AdaptiveCertificate MinmaxBellman NormalizedBellman StationaryMinmax RobustDiscount TableDiscount; do
  python3 ../../replay_lean.py --project "/path/to/formal-conjectures" \
    --module-root . --import-dir .proof-build --source "DeterministicGame/$module.lean" \
    --olean ".proof-build/DeterministicGame/$module.olean" \
    --log ../../adaptive_minmax_continued.jsonl || exit
done
```

The source-hash audit matched all 38 Lean files to successful capped warnings-as-errors runs. The audited new theorems use only `propext`, `Classical.choice`, and `Quot.sound` transitively. An independent reader reconstructed the finite-horizon comparison, state elimination, certificate telescoping, discounted characterization, and remaining variation requirement. [Current replay log](adaptive_minmax_continued.jsonl)

The 98 serial replays in the current log used about 165 Lean CPU-seconds in aggregate. Every replay checked process-group exit. All 196 recorded wrapper and Lean PIDs were absent in the closeout audit at 06:11 UTC on November 30. Unrelated editor and MCP connections were preserved. The normal weekly window had rolled forward before these runs. No banked reset or credits were invoked. Process audit (historical record omitted)

## Earlier checkpoints

## Review snapshot

The private GitHub repository is [bocowgill/deterministic-game-reduction](https://github.com/bocowgill/deterministic-game-reduction). The verified remote main commit is [fa13843145270c4807329171d2cf787b80d09552](https://github.com/bocowgill/deterministic-game-reduction/tree/fa13843145270c4807329171d2cf787b80d09552). The local checkout is [deterministic-game-reduction](https://github.com/bocowgill/deterministic-game-reduction/tree/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11). The [exact Lean target](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Target.lean) pins the issue's definition. Only the implications from bigger classes to smaller classes have been proved as universal statements. No Palomar submission or full theorem comparison was performed. New material's license is pending review.

## Verified scope

The nine project modules and four vendored FC modules passed serial warnings-as-errors replays against Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. The final recorded hashes match all 13 checked source files. The 39 queried declarations depend exactly on propext, Classical.choice, and Quot.sound. The checked work includes the finite-tree challenge, the likelihood-ratio identity for every override, rounding rewards to a fixed block of tickets, and the deterministic prize game. Lean checks that encoded histories append one physical decision per block and that every unilateral deviation lifts. The expected reward at every encoded phase, the phase sum for an actual ticket schedule, the general marginal recurrence, and transfer from complete-block payoff identities have also been checked.

## Next proof obligation

Start with the [proof map](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/PROOF.md). For the prize direction, prove the marginal pushforward relation at every phase, starting with decision_mass and using nextTurn_of_pure at a padding date. At the last phase use encodeHistory_extend to join the source and target recursions. Sum the phase payoffs at complete-block horizons, then pass to real source rewards using the uniform error and compact-target lemmas. Rewards alone can be approximated here, with the original deterministic dynamics fixed.

For the stochastic direction use the [original paper derivation](adaptive-kernel-extraction.md). After the actual simulator to adaptive-row payoff transfer, the first substantial prerequisite is the robust upper-minmax lower bound against history-dependent rows at off-path histories. One approach augments a single rival with a finite table of row-polytope vertices and projects deviations back to public histories by conditional action laws. The global theorem then needs conditional occupation extraction, timeout and good-leaf implementation, and Bellman correction. The checked one-step identity does not yet give the horizon-uniform conclusion. No replacement by finite-horizon pointwise continuity is justified.

## Reproduction and process closeout

The serial replay log (historical record omitted) records the exact commands, source hashes, imports, and resource limits. Replays used [the capped runner](replay_lean.py) with one Lean worker, a 55 CPU-second cap, a 75-second wall cap, and a 2200 MB Lean limit. The source and module root options point to the checkout, and the import and output directories point to its ignored .proof-build directory. The dependency cache is read-only during the replay. Use the clean replay for each source hash rather than the earlier development diagnostics.

At the 05:01 UTC audit on November 30, all 94 wrapper and Lean PIDs in the 47 replays were absent, and each replay had independently confirmed process-group exit. No campaign path job remained. Unrelated editor and MCP connections were preserved. The weekly meter showed 1% remaining. No reset or credits were used.


## November 30 continuation

The private review repository now points to [7c68eadcefdeb2e230a427699981c2b25b7c3bac](https://github.com/bocowgill/deterministic-game-reduction/tree/7c68eadcefdeb2e230a427699981c2b25b7c3bac). Its main ref matches the clean local checkout. The priority prize branch is complete. The general adaptive transfer remains open in Lean. No Palomar submission was made.

* [BlockKernels.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/BlockKernels.lean) proves the pushforward of the initial decision law, the point-mass transition between padding dates, and the exact next-decision kernel at the last date.
* [BlockMarginals.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/BlockMarginals.lean) proves the marginal pushforward for arbitrary block and phase, from every encoded feasible history. [BlockPayoffs.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/BlockPayoffs.lean) sums the finite expected rewards and proves equality at complete-block horizons for every profile, including the lift of any unilateral deviation.
* [Rounding.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/Rounding.lean) gives a uniform rounding bound for arbitrary real rewards and proves the exact universal equivalence `DeterministicGame.deterministic_iff_unit_prize`. Compactness extracts a target vector outside the tolerance quantifier. No dyadic transition approximation is used.
* [AdaptiveRows.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveRows.lean) encodes the exact adaptive-extraction target on nominal feasible histories. Two-sided relative bounds preserve support. A fresh long-run law exists even from a profile-null history.
* [AdaptiveCatalog.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveCatalog.lean) and [RowCatalog.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/RowCatalog.lean) prove exact finite mixtures of admissible rows and exact representation of an action-dependent array by one independently drawn finite table. [TreeWeights.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/TreeWeights.lean) proves the relative finite-product comparison and its preservation after normalizing the weights.

**Pickup for the stochastic direction.** Build the actual augmented minmax game with one extra player choosing the finite table action. Use the table mixture to realize each adaptive row. Prove finite-horizon projection of a deviator observing the augmented histories back to the physical model by its conditional action distribution given the physical history. Establish the robust off-path floor using the independent-opponent minmax convergence theorem and the Markov-chain tree formula. The tree weight module proves the perturbation inequality once the stationary law is identified with the normalized tree weights. After this floor, the remaining substantial steps are conditional occupation extraction, physical tree implementation, and the Bellman correction. The old finite-tree scores still need to be connected to the actual deterministic simulator's expected average. The local checked identities alone do not imply the adaptive extraction statement.

All 21 Lean modules in the review commit match clean source hashes in the serial replays. The 56 audited declarations depend on exactly propext, Classical.choice, and Quot.sound. The new replay log (historical record omitted) gives the exact commands and reports for the 28 new replays. All 56 wrapper and compiler process IDs from these replays were absent at the 05:20:28 UTC process audit. The official meter showed 1% remaining, and the existing FC research goal stayed paused.

## Augmented game checkpoint

Reviewed GitHub snapshot [dcbf237f6f71dc8cbf382d3e590f8756cd40c690](https://github.com/bocowgill/deterministic-game-reduction/tree/dcbf237f6f71dc8cbf382d3e590f8756cd40c690). [AugmentedTable.lean](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AugmentedTable.lean) constructs the actual finite game with the original physical players and one separate table chooser. It checks exact preservation of feasibility after removing table labels, commutation with extending a public history, and preservation of a unilateral physical policy replacement. Its conditional Bellman theorem uses a table mix realizing the prescribed adaptive row at a given history, and transports the signed continuation expectation to the adaptive game for each pure response test.

The general [finite mixture theorem](https://github.com/bocowgill/deterministic-game-reduction/blob/e9a0f5e69cf0c16140c53b5ef0776ae6935b7f11/DeterministicGame/AdaptiveCatalog.lean) already provides the mathematical witness. The attempt to define one canonical choice inside the actual game through a direct dependent application of `mixed_table` repeatedly timed out in `whnf`, because Lean tried to reduce the catalog and finite-type instances during unification. The [local draft](AugmentedTable.canonical-picker.draft) preserves that attempt. Resume by making the table Fintype instance explicit and moving the specialization through a generic theorem with a named Pi space, rather than increasing the heartbeat budget. The checked public theorem takes the realization equality as an explicit input. Its validity is independent of that elaboration problem.

The remaining main mathematical formalization is to obtain a lower bound from the augmented upper minmax for every physical continuation, including projection of arbitrary augmented deviations, then show its uniform closeness to the nominal minmax. After that the global adaptive extraction still requires the conditional occupation and Bellman certificate argument. The present proof does not supply the uniform floor or global extraction.

The serial replay log (historical record omitted) matches the delivered source. The four audited declarations use only propext, Classical.choice, and Quot.sound. The current replays have six wrapper/compiler pairs, all absent at the 05:26:30 UTC process audit. The weekly meter showed 100% used. No banked reset or credits were used and nothing was submitted to Palomar.
