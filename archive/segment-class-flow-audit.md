# Physical occupation at a common segment price

Let $C$ be a strongly communicating viable class in the sense of [closed equal-price routes](closed-equal-price-routes.md). Its states have a common cooperative polytope $Q$. Write $m(s)$ for the actual upper minmax vector, $k_i=\max_{s\in C}m_i(s)$, and $D_s=Q\cap(m(s)+\mathbb R_+^n)$. A common viable price $p$ belongs to $Q\cap(k+\mathbb R_+^n)$. The physical bridge extraction supplies class-closed products that cross every needed cut and have unilateral successor-minmax caps at most $p+\eta$, for arbitrarily small $\eta>0$.

## Transverse segments can price a worthless live class

Take two players and two live states. At $A$ player 1 chooses Pass to $B$, Cash into permanent $(1,0)$, or Share into permanent $(1,1)$. At $B$ player 2 chooses Pass to $A$, Cash into permanent $(0,1)$, or Share into permanent $(1,1)$. Every live flow is $(0,0)$. From either start the four corners of the unit square are returns of deterministic stationary policies. The cooperative hull is the square. Cash and the payoff bounds give $m(A)=(1,0)$ and $m(B)=(0,1)$. Thus

$$D_A=\{1\}\times[0,1],\qquad D_B=[0,1]\times\{1\}.$$

Their sole common price is $p=(1,1)$. Pass gives exact physical, reciprocal shadow rows at $p$. Every in-class occupation earns zero, since remaining live requires Pass. Share gives a genuine equilibrium paying $p$ after an exit. Thus the geometry and viability assertions do not force the claimed live flow, even with nondegenerate, distinct local segment directions.

The same failure occurs with a common payoff line. Write $u(z)=(z,1-z,0)$. At $A$ player 1, and at $B$ player 2, can Cash into $u(1/2)$ or Delegate. Against Delegate, player 3 can Pass to the other state, exit into $u(0)$, or exit into $u(1)$. Every live flow is $u(1/4)$. The cooperative hull is $u([0,1])$. Cash guarantees the controller's $1/2$. Against Delegate the indifferent player can choose its worst endpoint. At that state the noncontroller's opponents can Delegate and choose the noncontroller's worst endpoint. Therefore the sections are $u([1/2,1])$ and $u([0,1/2])$. Their common price is $u(1/2)$. Delegate/Pass certifies both transfers and every live occupation earns $u(1/4)$. These two examples were independently constructed and checked.

## A test for a common price on a cooperative face

For a vector $\lambda$, write $V(t)=\max_{y\in Q(t)}\lambda\cdot y$ for the global cooperative value and $H=V(s)$ on $C$. Impose the following conditions.

1. $\lambda\cdot p=H$. Every joint action $a$ at any $s\in C$ that can leave $C$ has strictly positive scalar Bellman loss $H-\sum_tP(t\mid s,a)V(t)$.
2. For each irreducible recurrent class of a deterministic stationary policy contained in $C$ whose invariant $\lambda$-reward is $H$, its used tuples have actual unilateral caps $\max_{d_i}P_{d_i,a_{-i}}m_i\le p_i$ for every player.

Then $p$ is a physical uniform Nash payoff from every state in $C$.

**Proof.** Fix one $s_0\in C$. Represent $p$ as a convex combination of vector returns of deterministic stationary cooperative policies from $s_0$, using the defining cooperative hull. Every positively weighted policy attains $H$ for $\lambda$, because no term exceeds $H$. Along every positive-probability history of each such policy the scalar continuation must be optimal. Otherwise replace that continuation by a scalar optimal stationary policy. This increases the scalar limiting expected mean from $s_0$ by the positive probability of that history times its strict improvement. The finite history contributes zero to the limiting mean. Applying this argument at the next date also proves that every used action has zero Bellman loss. Condition 1 excludes any departure from $C$ on these policies. In each reached recurrent class their stationary frequencies have scalar mean $H$ and satisfy the caps in condition 2. Splitting each selected policy's return according to its recurrent-class probabilities gives a balanced class-closed occupation with vector mean $p$. For every $\eta$, the viable bridges close the cuts at caps $p+\eta$. The finite deterministic visit schedules, monitoring and punishments of [the occupation implementation](survival-occupation-bridges.md) give one profile from all states in $C$ with honest payoff near $p$ and regret at most $\eta+o(1)$ for every sufficiently large horizon. Choose $\eta$ before the profile and common horizon threshold.

Condition 2 need only hold on one convex representation producing $p$ from the recurrent classes in this proof. Its stated stronger form can be checked over finitely many pure stationary policies. For a class closed under every physical joint action, take $\lambda=0$. Every successor stays in $C$, so caps are bounded by $k\le p$. The result also covers high individual-payoff exterior destinations whenever the optimal recurrent tuples' own overrides have affordable caps and genuinely used departures would lose cooperative supporting value.

If a common $p$ attains the coordinatewise cooperative maximum on $C$, even condition 1 can be dropped. A stationary cooperative policy maximizing the sum of coordinates from all states attains every coordinate maximum at each $s\in C$, since the sum of those maxima is jointly feasible there. For any deviator and horizon its payoff from $s$ is bounded by the corresponding scalar cooperative $N$-stage optimum, which converges to that coordinate maximum in the finite Markov decision problem. The mean of the chosen stationary policy converges. Finiteness of $C$ and the player set gives an ordinary uniform equilibrium from all states in $C$. Its rewards may come entirely from physical exits.

An independent review checked propagation of scalar optimality using the harmonic gain of each selected policy, the treatment of transient phases by splitting recurrent classes, and the common horizon bound. Both tests are paper arguments.

**Remaining obligation.** A singleton joint-floor section need not be a coordinatewise cooperative maximum, and outward Bellman equality can allow a scalar-optimal policy to leave the class. Where a profitable unilateral override of an optimal recurrent tuple leads outside, condition 2 can fail independently of the cooperator's honest support. No transfer or occupation has been deduced for that case. This is a paper result. No build or solver was used.
