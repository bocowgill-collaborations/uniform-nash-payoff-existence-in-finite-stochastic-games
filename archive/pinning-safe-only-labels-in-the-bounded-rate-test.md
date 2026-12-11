# Forcing strategic selectors' labels in the bounded-rate test

In the model of the [controlled complementarity test](controlled-singleton-complementarity-and-safe-label-prices.md), prescribe a pure safe label for each safe-only player at every site allowing exercise. Leave exercise owners' safe labels unrestricted. Assume:

1. There is no product $w$ and no vector $z\ge0$ of mass one on the protected owners with $A_{PP}(w)z\ge0$, $z_i(A_{PP}(w)z)_i=0$, and $A_{UP}(w)z\ge b_U$. This condition ranges over **all** selector labels.
2. At products $w$ where the prescribed selectors' labels are used surely at every exercise site, a single bounded continuous choice of $f_P(w)$ excludes every finite solution of the complementarity and unprotected-owner inequalities in the preceding test.

Then the original game has a uniform Nash payoff, with all strategic selectors and their original actions and payoffs. The first condition rules out normalized nonzero homogeneous rates, and the second need only check the smaller set of products. The argument need not prescribe labels at transient safe-only sites.

**Proof.** Suppose there is no uniform payoff. For a positive integer $M$, use the previous auxiliary game except that on all-safe dates each safe-only selector receives $-M$ for choosing a different label at a designated site, and zero otherwise. All owner flows and all actual terminal prizes to the selectors keep their former definitions. For each *fixed* $M$, a subsequence with $H/\delta\to\infty$ would give a physical uniform payoff: a selector always faces the largest owner's hazard even under its own deviation, so its bounded auxiliary flow changes its discounted-to-terminal comparisons by at most $O((M+1)\delta/H)$. Taking the discount limit for each fixed cost is essential. The preceding timeout proof still applies to the owners. Therefore a bounded-ratio limit supplies $w_M,\theta_M$ satisfying the owner inequalities of the preceding note. The cost in the selectors' own flows has no term in those inequalities.

The masses of $\theta_M$ are uniformly bounded. Otherwise pass to limiting products and normalize these vectors by their masses; continuity of the singleton columns and boundedness of $f_P$ give exactly the forbidden homogeneous vector in hypothesis 1, including the active-coordinate equalities. At fixed $M$, a selector can always follow the prescribed labels, guaranteeing at least $-K$, where $K$ bounds the original absolute terminal rewards independently of $M$. Its honest auxiliary discounted terminal part is at most $K$. Hence its expected discounted all-safe occupancy on the undesired actions, with discount weights normalized by $\delta$, is at most $2K/M$.

More explicitly, along the slow subsequence at fixed $M$, this occupancy tends to
\[
 \frac{\sum_{s\text{ designated}}\pi(w_M)_s\,[1-w_{k,s}(\text{prescribed label})]}
      {1+\sum_j\theta_{M,j}} .
\]
In fact the normalized alive discounted site weights satisfy the Markov balance equation in the limit since $H=O(\delta)$, the all-safe factors tend to one, and their sum before normalization is $[\delta+(1-\delta)\bar h]^{-1}$. The selector's label is independent of the others' exercise, conditional on the surviving state. Every site permitting exercise lies in the unique recurrent safe class of each $P(w)$ by uniform hitting. Invariant probabilities depend continuously on $w$ by compactness and uniqueness, and have a uniform positive lower bound on those sites. The mass bound for $\theta_M$ now implies that every prescribed probability tends to one as $M\to\infty$. Pass to limiting $w,\theta$ in the closed owner inequalities. This contradicts hypothesis 2. Artificial label costs do not enter the resulting physical equilibrium.

**Failure witness for a shorter argument.** In the [crossing-selector example](strategic-selector-across-the-singleton-threshold.md), each owner is protected by its sibling's solo and $a=9/4$, $b=(1+26t)/16$. For $f_i=-1$ at each owner the symmetric positive-rate solution of the necessary monetary comparisons has per-owner masses
\[
 \theta_A=(1+2b)/(4ab-1),\qquad \theta_B=(1+2a)/(4ab-1).
\]
These solve $-\theta_A+2b\theta_B=1$, $2a\theta_A-\theta_B=1$. They diverge as $t$ decreases to $7/234$ from above, and normalize to a nonzero homogeneous solution there. At the label $t=0$ even weak feasibility at offset minus one fails. Thus infeasibility at the desired selector label alone does not bound the denominator in the cost argument. This witness concerns the necessary rate equations; the game itself has an exact uniform equilibrium at a different selector mix. Charging a cost proportional to $H/\delta$ in the expansion regime would also leave an order-one distortion in the deviating selector's discounted comparison. The proof does not make that replacement.

This is a paper argument. Its source dependencies, unrestricted deviations and scope are the same as the linked controlled complementarity test. Cash-enabled owners incur no artificial label penalty in this lemma.
