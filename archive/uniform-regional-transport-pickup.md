# Uniform punishments, regional controllers, and rank transport

This is a pickup record for the separate GitHub review task. The original FC
#7957 research goal remains paused. The deterministic reduction has not been
completed in Lean and the FC conjecture remains unresolved. The user asked
for GitHub review before Palomar.

## Frozen target

The review checkout is `github-review/deterministic-game-reduction`. Its private GitHub review snapshot is [bc3e454](https://github.com/bocowgill/deterministic-game-reduction/tree/bc3e454c6552ec7a7e82d9d6574c906b05e88e72).
The assumptions and conclusion of the full reduction remain those in
`DeterministicGame/Target.lean` and `DeterministicGame/RegionalCertificates.lean`.
A single payoff vector is fixed before the accuracy. At each accuracy one
independent behavioral profile and one threshold work for every initial
state, every subsequent integer horizon, and every unilateral deviation.
The positive certificate is required for the genuine limiting augmented
minmax at one positive row tolerance. Player randomization remains
independent conditional on actual public history.

## Verified results

1. `exists_uniform_floorPunishments` discharges the nominal uniform
   punishment premise for the genuine common sampled-discount and
   finite-horizon floor. The result `uniform_punishment_threshold`
   strengthens the quantifier order to one threshold over all feasible
   starting histories for the fixed player and accuracy. The profile is
   initialized at the history. No optimal responses are restricted to
   finite-memory or stationary deviations.
2. `scheduledProfile_centered` constructs a bounded public Poisson
   potential for a given periodic visit schedule and an invariant law of
   its irreducible average kernel. Finite invariant-law existence,
   positivity under all-cut crossing, and the maximum principle are
   separately checked. The correction cancels whole periods pathwise
   and includes an unsupported action on the alarm date.
3. `ownScoreIncrement_tracks` proves that one score per player tracks
   the whole change in the conditional mean of the potential-adjusted
   reward under a unilateral response. `falseAlarm_bound` gives a
   uniform upper bound for a crossing by any finite deadline.
   `stoppedPrefix_upper`, `stoppedTail_upper`, and
   `regional_total_upper` account for both parts of the actual expected
   reward with a single transient charge.
4. `rightNominalPrice_const_on_class` verifies equality on a closed
   communicating class of capped products. All supported outcomes keep
   the common price and unsupported outcomes carry their own genuine
   successor floor. Each ordinary product yields an inequality; their
   weighted mean is used only in the maximum principle.
5. `uniform_derivative_bounds`, `smooth_radial_transport`, and
   `derivative_of_square_bound` check compact-box derivative control,
   the radial Taylor estimate, and the square-root derivative factor.
6. `patch_price_transport` and `patch_rank_taylor` verify the weighted
   finite-outcome estimates given the class ranks and local Taylor
   bounds. The available nominal cut drift is 3H/8 on the selected band.
   Direct Young bounds cost H/8 plus 4 C² times the number of patches
   times B. The coefficient of H therefore remains 1/4. The one
   admissible band is chosen after the rank and derivative bounds are
   fixed and applies to all rows in that band, including independent
   history-by-history row choices. The actual class and derivative
   data for the physical game are still needed.

These successful individual replays use only `propext`,
`Classical.choice`, and `Quot.sound` transitively. The independent
reviewer reconstructed the score/reserve method and the rank and tail
accounting; no complete robust existence proof was presented for review.

## Exact proof details and failed shortcuts

The continuous schedule in `uniform-punishment-pickup.md` is superseded
in Lean by a discrete construction. For normalized negative minmax
values u and their limit u*, let C(x)=x+Σ|u_x-u*| on a common monotone
interval. Choose consecutive rates by C(λ_n)−C(λ_{n+1})=κλ_n with
λ_{n+1} ≥ (1−κ)λ_n, using the intermediate value theorem. The paid
reserve equals (d/κ)(C(λ_0)−C(λ_n)). This avoids inverting a continuous
time variable or proving a summability bound for an improper integral.
Reflection can overcharge only on arrival at buffer zero, where the
initial rate is at most twice the previous rate. The increment
allowances control the reflection and all changes over the finitely
many nearby credit indices. The one-step transformed payoff inequality
telescopes to a single endpoint charge.

An ordinary minmax punishment initialized at an alarm history does not
give the same bound if restarted at an arbitrary descendant using its
already-evolved credit. In the finite tail inequality, use the true
floor at the first inactive history and a global payoff bound as the
cap at every later inactive history. The active-parent cap comparison
only sees the first inactive history. The common threshold over
feasible histories bounds the transient charge at every possible alarm
date. The label is persistent, so wrong-label probability is charged
once at the deadline. If a player uses an unsupported action, give it
priority before observing the successor. Conditioning on the successor
could otherwise invalidate its cap: a row with floors 0 and 2 at
probabilities 1/2 satisfies cap 1 over the whole row but exceeds that
cap on the event selecting the second successor. Supported outcomes
stay in the closed region almost surely, so there the floor bound holds
pointwise even when a score alarm selects some of the outcomes.

Replacing a virtual mixture of closed products by its independent
marginals can lose closure. Two players mixing the pure tuples (0,0)
and (1,1) 50–50 can stay in a closed region if mismatches exit. The
product of the mixture's marginals then exits with probability 1/2.
The class-price lemma accordingly averages separate already-proved
Bellman inequalities. In the strategic controller the mode must be
selected by public visit counts.

For the directional monitor, the squared running score divided by
(t₀+n)² plus D²/(t₀+n−1) is a nonnegative supermartingale when the
increment has mean zero and second moment at most D². Freeze both
scale and score after the first alarm. At a crossing through a
positive boundary v(t₀+n) it is at least v², so the probability is at
most D²/((t₀−1)v²). A bound using only the terminal raw score would
miss earlier crossings that later reverse.

## Remaining dependencies

### Regional controllers

For a represented pair, collect finitely many occupied products and
one closed allowed crossing per proper cut. For each state, choose a
positive mixture over its finite list to obtain an irreducible
exploration kernel. `exists_invariant` and
`invariant_strictlyPositive` supply its invariant flow. Combine that
flow with the given balanced occupation with a small exploration
weight. Then either approximate the resulting conditional weights by
periodic lists, preserving positive graph edges, or implement bounded
discrepancy directly. The latter is a paper option: at visit n+1 select
a label j with c_j(n) < (n+1)p_j, which exists because the counts sum
to n. The resulting discrepancies are bounded above by 1 and below
by minus the number of other labels. This variant has not been
formalized.

Construct the persistent alarm and its first-history record by public
history recursion. Before the alarm follow the visit schedule and
update each directional score. Give any unsupported move priority and
then name the player on a positive score crossing. Install a uniform
punishment for the named player from the actual successor. Verify the
one-step stopped drift, pointwise overshoot, conditional successor
cap, and false-alarm moment bounds under every unilateral deviation.
Use `alarmDuration_upper` for honest payoff loss. Finally pass from
represented pairs to their closure. This is the missing theorem
`UniformRegionalControllers`, not an issue with the horizon of an
individual punishment.

### Fixed positive tolerance

For each sufficiently small price patch, choose a finite product grid
and prove exact barycentric reproduction of the honest kernel for
every local feasible product, allowing the cap slack from the patch
radius. Use maximal end components of the grid control process and
singletons elsewhere. Prove a finite rank on this finite process and
extend it to the physical products with the barycentric identity.
A useful finite-state route is a uniform bound on the expected number
of interclass transitions under each stationary pure selector, followed
by the maximizing discounted Bellman comparison and passage to the
undiscounted limit. Zero transition probabilities must keep their
support through the row perturbation.

Use the proved class lemma on the whole positive translate of an
active patch. Then the smoothing theorem preserves price equality.
Construct a finite smooth partition on a common compact price box by
normalizing squared bump functions on a neighborhood where their sum
is bounded below. The derivative bound for a square and uniform
compact-box derivative estimates are already in Lean. The actual
partition and final instantiation are separate. Instantiate the
scalar finite estimates on actual feasible `PublicOutcome` histories
and apply `regionalCertificate_of_local_transport`. Constants must
be uniform before fixing the positive row tolerance. A tolerance
that decreases with tree depth cannot conclude the extraction theorem.

## Reproducible checks

Run the existing serial replay driver from this directory.

```sh
python3 replay_deterministic_reduction.py \
  --project "/path/to/formal-conjectures" \
  --log punishment_integrated_replay.jsonl
```

The driver prints its PID. Each module replay uses one Lean worker,
a 55-second CPU limit, a 75-second wall limit, and a 2200 MB Lean memory
limit. It records the module source hash, dependency revisions, transitive
axiom output, and process-group exit. After staging the exact review
snapshot, use `audit_sturm_review.py --log punishment_integrated_replay.jsonl
--log punishment_replay.jsonl` to compare indexed source hashes and
axiom reports. Individual focused replays are in
`punishment_replay.jsonl`. Lean v4.33.1 and mathlib
`0df444a360eaa60ab8c11dca51a86af692955474` are pinned.

The audited snapshot contains 141 Lean modules. The integrated driver
replayed 140 modules, followed by focused replays for the newly added
smooth derivative file and the final nominal punishment file. The audit
matched every indexed hash and reported 317 transitive axiom checks,
all with the three standard axioms. The matched replay CPU time was
206.84 seconds. GitHub main was verified at the exact snapshot above.
