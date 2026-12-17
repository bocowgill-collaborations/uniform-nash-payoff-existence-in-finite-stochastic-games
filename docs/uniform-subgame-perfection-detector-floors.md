# Guard floors with several quitting actions

In a one-live-state game each player has Wait and a nonempty finite set of Quit labels. All Wait earns $c$ and keeps play live. Every other tuple leads to permanent absorption, with mean prize vector $R$ that may depend arbitrarily on all the labels used. The realized actions and successor are public. Subtract each player's **best** solo Quit prize from all of that player's rewards. Thus some solo label pays its owner zero and every other solo label pays it at most zero. Write $R(j,\ell)$ for the prize when only $j$ quits, using label $\ell$.

This note extends the [binary rival-floor theorem](uniform-subgame-perfection-rival-floors.md) to arbitrary finite Quit menus when all the guards below are tested. In particular it rules out attempts to produce a counterexample by adding several detecting actions to a player guaranteed a positive payoff by waiting. The prize on perpetual survival matters even when the auxiliary prices are signed.

## A test on the prescriptions

Use the partition
$$
 G=\{i:c_i>0,\quad R_i(j,\ell)>0
                 \text{ for every }j\ne i\text{ and every label }\ell\},
 \qquad C=I\setminus G .
$$
Call $G$ the guards and $C$ the core. One player is immediate by choosing a best solo exit or playing Wait forever. If every $c_i\ge0$ perpetual Wait works. Hence suppose there are at least two players and some $c_i<0$, so that $C$ is nonempty.

Against any current independent product of rivals, write $q_i$ for the probability of a rival quit, $Z_i$ for the unconditional contribution to $i$'s waiting prize from rival exits (zero on no exit), and $Q_i$ for the largest expected payoff from an immediate Quit label. At a timeout $w$ the Wait value is $W_i=Z_i+(1-q_i)w_i$. For $i\in C$ choose
$$
 m_i<0,\qquad m_i\le\inf_{q_i>0}\max\{Q_i,Z_i/q_i\}.
$$
The infimum is over all independent rival products. Taking $m_i$ below every receipt from waiting on a rival exit suffices. Take $B>1$ strictly bounding the absolute rewards and the $|m_i|$, and let
$$
 \mathcal K_0=\prod_{i\in C}[m_i,B]\times\prod_{g\in G}[0,B]
$$
in player order. A backward step takes $w$ as the prize at All Wait, chooses a Nash product of that finite game, and outputs its expected vector.

**Theorem.** The [unrestricted Cesàro target](uniform-subgame-perfection.md#exact-target) holds if for every $w\in\mathcal K_0$ and every Nash product at $w$,
$$
                    \max\{Q_g,W_g\}\ge0\qquad(g\in G).               \tag{1}
$$
There is a periodic independent calendar at each tolerance, with a common cutoff after all histories. It suffices to verify the following stronger condition on products where the core players best respond at such a timeout, with no best-response requirement on the guards. Whenever $q_g>0$,
$$
                 Q_g\ge0\quad\text{or}\quad Z_g/q_g\ge0 .            \tag{2}
$$
Indeed $w_g\ge0$ and at $q_g=0$ the guard can obtain zero by a best solo Quit. The test permits negative conditional waiting prizes when a Quit label covers the loss. It also permits negative prizes on collisions that cannot occur often enough under the other players' current incentives.

**Detector consequence.** In the original units it suffices that each guard obtain at least its best solo receipt by waiting on every rival exit. For example, take any number of guards with best solo payoff zero and Wait payoff one on all rival exits. Add detectors whose best solo payoffs are strictly negative and whose Wait payoffs are zero on every rival exit. Other players with live flows at most their best solo prizes need no test. The guards' and detectors' own Quit payoffs against nonempty rival sets can be arbitrarily large, negative, label-dependent or asymmetric. Condition (2) holds. In contrast the least Bellman iteration in the [signed floor test](uniform-subgame-perfection-signed-floors.md#1-a-bellman-test-on-the-original-game) may stop at zero for a guard with live flow one, because against unanimous rival Wait its best solo exit is zero and Wait repeats the same input.

Consequently failure in this finite-label class would require, for some guard, an actual one-stage Nash product at an auxiliary timeout in $\mathcal K_0$ with **every** Quit label and the Wait value strictly negative. In particular the conditional receipt from waiting on a rival exit must be negative there. The timeout is a candidate in the stated box. The test does not assert that it can be implemented as an equilibrium payoff.

## A block version

The same conclusion holds if there is a fixed integer $l\ge1$ such that every sequence of $l$ backward steps starting in $\mathcal K_0$ has nonnegative guard coordinates at its **final** output. Intermediate guard prices may be negative. The one-stage theorem is the case $l=1$.

One may even use a relatively open and closed selection of the joint graph of these block roots over $\mathcal K_0$, containing every zero block (all products equal All Wait), with nonzero selected degree at some input. The degree is defined below. Taking every root always has degree one. Only the selected blocks need the final-price test.

For each $\zeta>0$ smaller than the gap from $B$ to the largest absolute prize, correct the final output $Y$ of a selected block by adding $\zeta r_g$ to each guard coordinate, where
$$
                   r_g=1-\prod_{k=1}^l(1-q_{g,k}).
$$
This is the probability of some rival exit against a guard who always waits, reading the products in reverse order. Honest exit probability is at least $r_g$, so the corrected output is at most $B$. For $i\in C$ each step preserves $w_i\ge m_i$. At positive rival hazard either $Q_i$ or the conditional waiting prize is at least $m_i$, and in the latter case the one-step Wait value is also at least $m_i$. At zero rival hazard a best solo Quit pays zero.

For each guard all incoming rival singleton labels pay at least some $d_g>0$. For $0<q_g<q_0$ the conditional mean from waiting is at least $d_g/2$, with a common $q_0>0$. Indeed each rival quit probability is at most $q_g$, so the conditional probability of multiple quits is at most $\binom{|I|-1}{2}q_g$. Choose
$$
                  0<\kappa_g<\min\{d_g/2,\zeta q_0\}.
$$
If $r_g<q_0$, then every stage has $q_{g,k}<q_0$ and waiting preserves the floor $\kappa_g$ from the block input through every output. Otherwise the final correction gives the floor by the assumed nonnegativity. Thus the corrected blocks map
$$
 \mathcal K=\prod_{i\in C}[m_i,B]\times\prod_{g\in G}[\kappa_g,B]
$$
into itself. Omit the guard parameters if $G$ is empty.

## Degree and returns

For a product $x$ let $P$ be its product of simplexes and let $\Pi$ be Euclidean projection onto $P$. Use $Q^{\rm all}(x,w)$ for the vector of all pure-action scores, including Wait. In an array $x^1,\ldots,x^l$ compute the successive honest outputs using the given products, starting at $w$, without correction. Use each incoming quote $w^{k-1}$ to form the continuous map with components
$$
       T_w(x)^k=\Pi\big(x^k+Q^{\rm all}(x^k,w^{k-1})\big).
$$
With $\Pi_l$ the product projection, take the Brouwer degree at zero of $z\mapsto z-T_w(\Pi_l z)$ on a bounded open neighborhood isolating the specified roots. Its zeros lie in $P^l$ and are precisely the backward Nash blocks by the projection inequality. The total degree is one by homotopy of the subtracted map to a constant in $P^l$ on a large box. A relatively clopen selection has constant degree throughout $\mathcal K_0$. At any input the selected and complementary compact root sets have disjoint isolating neighborhoods, and compactness of $P^l$ keeps the two groups separated locally as the input varies. Apply homotopy invariance on short segments, then connectedness.

Regard a selected block as an arrow from its input to its corrected output, with weight $h=\max_k H_k$, where $H_k$ is the probability of any quit. Put $A=\mathcal K\cap[0,B]^I$ and $F=\{w\in A:\min_{i\in C}w_i=0\}$. The zero block exists precisely on $A$. Throughout $\{w\in A:\min_{i\in C}w_i\ge\alpha\}$ for $\alpha>0$, it is isolated uniformly and has index one. At the zero block all Wait actions are strict, with a uniform gap from all Quit labels. Thus the projection map is constant equal to the All Wait array locally, uniformly on this compact input set. In particular nonzero blocks there have $h$ bounded away from zero.

Fix $\eta>0$. From each $w\in F$, for every $i\in C$ with $w_i=0$, add arrows of weight $s$ in which only $i$ acts, quitting with probability $s$ using a best solo label $\ell$. Their output is the actual $(1-s)w+sR(i,\ell)$, without correction. Use all sufficiently small $s>0$, uniformly in the input. The negative core floors and strictly positive incoming prizes to guards keep these arrows in $\mathcal K$. The actor is indifferent, including between all best solo labels. Any rival earns its quote by waiting, and any Quit label can improve by at most $2Bs\le\eta$, since against no quit its receipt is nonpositive. That action ends play surely.

We detail why the [component descent](uniform-subgame-perfection-path-projection.md#degree-descent) applies. Suppose a smooth potential $V$ decreased by at least the weight on every arrow. In each component of $\{V<a\}$ relative to $\mathcal K$ select the block roots whose corrected outputs land in that component. At inputs in the component this degree is constant by the same separation argument, since all selected-block outputs lie in the sublevel. Call a component marked if it meets $F$ and has nonzero degree. At high levels the whole box is marked. A marked component has a minimizer of $V$ by compactness and relative closedness within the strict sublevel. The nonzero degree supplies a root there, and only the zero block can output inside that component. The short arrows exclude a minimum on $F$. Thus the minimum lies in $A\setminus F$ and the degree is one.

For clarity, the [collar argument](uniform-subgame-perfection-path-projection.md#descent-near-a-zero-core-coordinate) here uses only the core faces. At $b\in F$ let $L$ be the zero core coordinates. If a corresponding partial derivative of $V$ is positive, lowering that coordinate to zero from nearby inputs in $A\setminus F$ gives a descent path. Otherwise take the direction $R(i,\ell)-b$ of a short arrow with $i\in L$. Its derivative is at most $-1$. Replacing negative entries on $L$ by zero preserves that inequality. The $i$ entry stays zero, all upper faces point inward and the guard lower faces point inward. From nearby inputs take a short segment in this direction and then lower coordinate $i$ to zero. The last segment costs arbitrarily little as the input tends to $b$. By a finite cover, there are $\alpha,c'>0$ such that, at core minimum $0<d\le\alpha$ in $A$, one can reach $F$ within $A$, staying off $F$ until the end, with potential at most its starting value. The initial part has core minimum at least $d/2$ and the final part has potential lower by at least $c'd$. In the positive-partial case split after lowering by $d/2$. In the other case split at the end of the first segment, shortening the neighborhood so all initially positive core coordinates at $b$ remain bounded away from zero there.

Let $a_*$ be the infimum of marked levels. No component is marked at $a_*$, since its compact path from a minimizer to $F$ would fit in a smaller strict sublevel, still selecting just the index-one zero block at the minimizer. Take a marked level just above $a_*$. Its minimizer has core minimum above $\alpha$ by the collar. Follow a path in that component to $F$, stopping when the core minimum reaches $\alpha$, then use the collar. No separate projection of this path is needed since the guards already have positive floors. The last part of the path lies in a component of $\{V<a_*\}$ meeting $F$, contained in the old marked component. Along the path up to just before $F$, every nonzero selected block outputs below $a_*$. On the initial part use the uniform weight gap at core minimum at least $\alpha/2$, and on the final part use $V<a_*$. Here take the original level difference smaller than both that weight gap and $c'\alpha$. Hence the degree of nonzero blocks outputting into the last component is constant along this truncated path, by local separation from the zero block and from other outputs. It is zero at the minimizer. Just before $F$ the zero block adds one, marking the lower component, a contradiction.

It follows from the [translated-chain argument](uniform-subgame-perfection-safe-degree.md#from-the-contradiction-to-physical-calendars) that for every $r,J>0$ there is a periodic list of arrows of total weight at least one, translated by vectors of sup norm at most $r$ applied equally to the two ends of each arrow, with total join error at most $J$ including the wrap. That argument uses only bounded endpoints, weights in $[0,1]$ and the absence of a smooth decreasing potential. Read the list in chronological order, expanding each block in reverse order with its common translation applied also to all intermediate prices. A block correction occurs only at its first chronological date. The period has summed honest hazard at least one.

## Full deviations and the possible sole actor

For a player and a current action let $q$ be its conditional exit probability. The one-date comparison with the indicated next quote costs at most $(\eta+r)q$ on the unilateral upper side. The uncorrected product is Nash except on a short arrow, whose only possible gain is on an immediate exit. A common translation changes a comparison by at most $rq$, and a correction only raises the starting quote. Include each join error on survival. If a player's summed rival hazard in the period is at least $\tau>0$, every unilateral continuation survives a period with probability at most $e^{-\tau}$. The terminal upper bound relative to the starting quote is therefore
$$
                D=\eta+r+\frac{J}{1-e^{-\tau}}
$$
from every phase. This follows by telescoping to any deadline, summing the exit charges over disjoint first exits and the join errors over successive survivals, and sending the bounded terminal remainder to zero. In particular a deviation may change its label, its quit date or whether it ever quits.

Honesty from any phase differs from its starting quote by at most
$$
                A_0=r+\frac{J}{1-e^{-1}}+\zeta .
$$
Each encountered correction $\zeta r_g$ is charged at the beginning of a block, and $r_g$ is at most the honest probability of exit within that block. These exit events are disjoint after accounting for survival to each block. A start inside a block incurs no charge for the remaining part of that block. If a guard's summed rival hazard is less than $\tau$, its own correction contribution is bounded more sharply by $\zeta\tau/(1-e^{-1})$, by summing over periods.

Fix $\zeta$ and let $\eta,\tau,r,J$ tend to zero with $J=o(\tau)$. If all players pass the rival test, terminal regret is at most $D+A_0$. Otherwise some $i$ has rival sum below $\tau$ and own hazard sum at least $1-\tau$. Suppress all rival hazards, retaining the full sequence of $i$'s probabilities and label mixtures. The honest exit changes in a coupling with probability at most
$$
                    d_\tau=\frac{\tau}{1-e^{-(1-\tau)}}
$$
from every phase, by summing until the first planned quit of $i$. Without its rivals, $i$ earns at most zero. If $i$ were a guard, the original honest receipt would be at most $2B d_\tau$ but at a block boundary at least
$$
        \kappa_i-r-\left(r+\frac{J+\zeta\tau}{1-e^{-1}}\right).
$$
Every arrow boundary has that floor, including when there are only short arrows. This contradiction excludes a dominant guard for sufficiently small inner parameters.

For a dominant core player $i$, every other player faces summed rival hazard at least $1-\tau$. Each of their unilateral terminal payoffs and the honest payoff changes under the suppression by at most $2B d_\tau$ by the same coupling, stopping also if the deviator quits. Their new regret is at most $D+A_0+4B d_\tau$ for $\tau<1/2$. For the owner, the original starting quote at each phase is at least $-B\tau-\eta-r$ by an immediate best solo label, since the chance of a rival on that date is below $\tau$. Consequently its honest payoff after suppression is at least
$$
                    -B\tau-\eta-r-A_0-2B d_\tau .
$$
This handles the possibility that suboptimal solo labels were prescribed. If $c_i\le0$, any deviation against waiting rivals gives at most zero. If $c_i>0$, some rival $j$ has a label paying $i$ at most zero on a solo exit, by $i\notin G$. Add a stationary hazard $\xi$ for that label of $j$, taking $\xi P\to0$ where $P$ is the period length. For the owner, a rival exit before its planned quit pays at most zero and a tie has probability at most $\xi$. This holds also for arbitrary randomized policies by conditioning on the planned quit date along the unique live history. Thus its deviating payoff is at most $B\xi$. For honesty and everyone else's deviations the additional coupling probability is at most $\xi P/(1-e^{-(1-\tau)})$ by the mean duration through $i$'s exit, so the additional regret cost is at most $4B$ times this probability.

Finally let $\zeta$ tend to zero, taking sufficiently accurate inner parameters at each step. For each resulting calendar with a positive rival hazard sum for every player there is a finite common bound on mean duration through exit under any unilateral policy, namely $P/(1-e^{-s})$ with $s$ the smallest such sum. The physical $N$-average differs from the terminal payoff by at most $2B$ times this duration bound divided by $N$, including the exit date, for every extension of a policy chosen for that horizon. For an unseeded sole actor with $c_i\le0$ its own physical deviation is bounded by zero up to the exit-date correction $2B/N$, and honesty and the other players' deviations use the bound from the owner's hazard. Every feasible live history consists of All Wait so the phase is defined even at histories of zero probability. Absorbing histories receive their permanent prices. Extract a convergent subsequence of the honest initial terminal vectors, restore the subtracted constants and fix the limit before choosing the tolerance. The terminal errors and finite-average bounds now give one profile per tolerance, one common cutoff at all histories, and the required fixed vector. $\square$
