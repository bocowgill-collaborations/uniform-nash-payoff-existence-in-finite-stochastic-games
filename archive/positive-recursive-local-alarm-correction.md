# Finite unary and joint exit blocks with a single terminal error charge

This note supplies the two monitored blocks needed from Solan and Vieille, §§4.2–4.3, for the mixed-component manuscript. The required coefficient multiplies the probability of absorption **or** a live alarm in the block. Each event closes the entire active sequence of blocks. This coefficient also handles absorption on the first date when a player chooses an unsupported action. [Solan and Vieille, v1, Lemma 4.1](https://arxiv.org/html/2512.04306v1#S4.SS3).

## A boundary case for the source inequality

Two players have actions 0, 1 and Q. The safe cells are (0,0), (0,1), (1,0), giving a single nonrectangular component. Cell (1,1) absorbs and pays both players 1/4. Every cell containing Q absorbs with certainty, pays 1 to each Q-player and 1/4 to each other player. All live receipts are zero. At the price w=(1,1), both players have a maximal absorbing response Q with reward 1 at every safe profile, and no other action achieves this reward. Selecting either player in the binding-price formula gives the other coordinate of f(w) equal to 1−3ε/4. That other player can choose Q on the first date against every profile and receive 1. A live alarm strictly preceding absorption has probability zero. The stated local upper bound of fᵢ(w)+η+ε times the probability of a live alarm fails for η<3ε/4. This example has an ordinary equilibrium. It tests the local formula for the particular f and μ of §4.2.1. In particular the discrepancy persists for any alternative stationary block with the same honest f. [Binding-price update and definitions](https://arxiv.org/html/2512.04306v1#S4.SS2.SSS1).

## Block statement

Let x be a safe product distribution and (J,aⱼ) a minimal exit. Thus the hazard p against the baseline when everyone in J uses the indicated action is strictly positive, whereas every proper subset has zero hazard. Put k=|J|, and let r be the conditional terminal reward vector when all k designated actions are used against x outside J. Each designated action is outside the owner's baseline support. Otherwise, by the positivity of the probability of that baseline action and nonnegativity of the hazard, deleting that owner from J would leave a positive hazard. Normalize terminal coordinates to [0,1]. Let mᵢ be the physical terminal upper minmax and ρᵢ the maximal unilateral conditional terminal receipt against x, equal to −∞ if no such receipt exists. Repeating x₋ᵢ forever proves mᵢ≤ρᵢ when this is finite, and mᵢ=0 otherwise. The data below are exactly the selected local data, with 0<ε<1 and wᵢ∈[mᵢ−ε,1].

* For a unary exit, the owner's own r equals w in that coordinate, w covers all finite ρᵢ, μ=εp, and f=(1−μ)w+μr.
* For a joint exit, select 0<μ<1 so that both w and f=(1−μ)w+μr cover all finite ρᵢ. The source obtains μ by moving along the line from a strictly high w toward a joint reward below at least one cap.

For every local precision η>0 there is a finite stationary product prescription with public player-specific alarms. Ignoring the alarms, honest absorption probability is exactly μ and expected payment, with terminal price w on survival, is exactly f. The probability of any honest alarm is at most η. Under a unilateral behavioral deviation by i, the probability that an honest rival raises a false alarm on or before the last live date is at most η. Under that deviation, consider payment equal to the real receipt on absorption, mᵢ on a surviving alarm, and wᵢ on ordinary survival through the horizon. Its expectation is at most

$$
 f_i+\eta+\varepsilon\,\mathbb P(\text{absorption or a surviving alarm during this block}).
$$

Absorption takes priority over alarms on the same date. A normal surviving end is the only branch that continues into a subsequent block. If the continuation must punish an identified person, a wrong label increases the preceding estimate by at most a bounded constant times η and a correct label allows an independent upper-minmax continuation to the selected accuracy. All bounds hold conditional on every starting history where a fresh block is selected.

## The reference values and public tests

Choose a large integer T and set

$$
 \beta=\left[\frac{1-(1-\mu)^{1/T}}{p}\right]^{1/k},\qquad q=p\beta^k.
$$

For large T, 0<β<1, β→0 and Tβᵏ→−log(1−μ)/p. Each member of J independently uses the designated action with probability β and otherwise draws its baseline action. Other players draw their baseline action. Denote this stationary product by y. Minimality of J implies that the per-date hazard is exactly q and the conditional receipt at absorption is r. At date t prior to actions the honest value is

$$
 V_t=(1-q)^{T-t+1}w+[1-(1-q)^{T-t+1}]r,
 \qquad V_{T+1}=w,\quad V_1=f.
$$

The values lie between w and f. They satisfy Vₜ,ᵢ≥mᵢ−ε and Vₜ,ᵢ≥ρᵢ−ε for every finite cap. For joint exits both endpoints cover finite caps. When the cap is −∞, mᵢ=0 and convexity with nonnegative r preserves the floor. For unary exits at a finite cap, wᵢ≥ρᵢ≥0 and any loss from wᵢ along this segment is at most μ≤ε. For the unary owner Vₜ,ᵢ=wᵢ=rᵢ at every date. The difference |Vₜ₊₁,ᵢ−Vₜ,ᵢ| is at most Mq, where M bounds the range of prices and prizes. This calibration uses μ=εp when k=1, correcting the normalization to ε in the duration display in the source's Case 2.

Write H(d,y₋ᵢ) for the hazard and Bᵢ(d,y₋ᵢ) for the unconditional own absorbing receipt, including its hazard as a factor. The deterministic signed score of an own action d at date t is

$$
 D_{it}(d)=B_i(d,y_{-i})+[1-H(d,y_{-i})]V_{t+1,i}-V_{t,i}.
$$

Its mean under yᵢ vanishes by the honest recursion. Thus the score accounts for changes in both the probability and the composition of the absorbing mark. Freeze a threshold b>0. Player i's public alarm triggers on the first unsupported own action or when that player's sum of scores through its current supported action exceeds b. The tests use calendar time within this block and only the tested person's observed actions. On every date that closes the block, implement the actual physical transition before imposing a surviving alarm.

Here are the variance estimates, with constants fixed by the local block data. When k≥2, for a supported baseline action and i∈J the conditional hazard is zero by minimality. This follows on conditioning each other owner on its choice of designated action versus baseline, and then using the positive mass of the specified baseline action. If i∉J, a supported baseline action has conditional hazard at most βᵏ, since all members of J must try. Every such baseline action therefore has score O(βᵏ), even if it changes the conditional prize radically. A designated action has conditional hazard at most βᵏ⁻¹ and score O(βᵏ⁻¹). Its honest probability is β. Consequently the sum of the honest score variances over the full T dates is bounded by

$$
 C T(\beta^{2k}+\beta^{2k-1})=O(\beta^{k-1}).
$$

For k=1 the designated owner's scores on **all** supported actions are zero, since its conditional receipt when attempting is rᵢ and Vₜ,ᵢ=rᵢ throughout. Every other player's supported action has hazard at most β and score O(β), so its total variance is O(Tβ²)=O(β). The bounds concern the conditional action scores, which are much smaller in variance than the realized terminal rewards.

Presample an independent sequence of T draws from yⱼ for each honest j, including the draws the physical game never uses after absorption. For player j the running sum of scores on this sequence is a martingale even when another player uses an adaptive strategy. One can apply the martingale maximal inequality to the entire presampled sequence in its own filtration. Reaching a false alarm in real play requires a crossing in that same sequence. Its probability is at most the full variance bound divided by b². This proves the stated honest or innocent-player error by a finite union bound after choosing T sufficiently large. It avoids conditioning the presampled law on survival.

## Unrestricted deviations and the first alarm

Fix i and any deviation. Reveal its current action first for the conditional comparison. All honest rivals still draw y₋ᵢ independently conditional on the public past and this action. At an action which does not trigger i's own alarm, the mean payment, using Vₜ₊₁ on survival, equals Vₜ,ᵢ+Dᵢₜ(d). Replacing Vₜ₊₁,ᵢ by mᵢ when an honest rival raises a live alarm increases this mean by at most ε times that event's conditional probability. The sum of the charged scores along every path is at most b, since we count consecutive supported actions only through the last date that passes i's own test. This also holds when absorption occurs on the last accepted date.

If the current action triggers i's own alarm, omit its score. For every possible such action d, including a different unsupported physical exit, couple the rivals' samples to the baseline x₋ᵢ with discrepancy probability at most kβ. Against x₋ᵢ, conditional on absorption the own expected receipt is at most ρᵢ whenever the hazard is positive. On survival use mᵢ. This baseline payment is at most Vₜ,ᵢ+ε by the two price bounds above. With the actual rivals the payment is therefore at most Vₜ,ᵢ+ε+Mkβ. This comparison is before the transition, so it remains valid when the violating row absorbs for certain. After the triggering choice, either absorption or a surviving alarm occurs at once. Its coefficient can be charged on either outcome. The O(β) error is incurred just once.

Taking expectations of the finite stopped sum of conditional comparisons gives an excess over fᵢ of at most b+Mkβ plus ε times the probability that the block closed at i's triggering choice or at a live rival alarm on a date which passed i's test. These cases are disjoint and included in the event in the lemma. First take b≤η/2, then T sufficiently large for the coupling and the variance estimates. When a rival is incorrectly flagged, the bound for the synthetic mᵢ needs a bounded wrong-label adjustment for a real punishment. The presampled test bounds this adjustment uniformly over the deviant policy.

Finally, in a chronological chain, a block closing by honest absorption, deviant absorption, or any surviving alarm ends this chain. Conditional block error coefficients sum in expectation to at most ε because the corresponding physical events are disjoint. This yields the same vanishing global regret with one fixed profile for every sufficiently large horizon. The one-stage absorbing Nash block uses its own stage inequalities directly. The monitored constructions here cover unary and minimal joint exits; the geometric timeout block and the nonzero-index virtual tree require their separate comparisons.

**Verification scope.** An independent reviewer reconstructed the boundary case, the conditional marked-score calculation, the presampled action tests and the disjoint closure charge. In the example the only minimal joint exit is (1,1) from (0,0), paying (1/4,1/4) below both solo caps. Hence it also satisfies the source's exclusion of the sufficient joint-exit case in Lemma 3.9. This note is a paper proof. It uses no numerical search or Lean build.
