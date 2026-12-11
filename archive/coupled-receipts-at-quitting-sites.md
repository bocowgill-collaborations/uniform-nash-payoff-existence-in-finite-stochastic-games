# A finite test for linked receipts at a sequence of physical quitting sites

In the [opportunity-menu theorem](menus-of-quitting-sites-and-bounded-paths.md), the weights for one owner's sequence of trials are fixed at the public start of that sequence, before future site outcomes are observed. The receipts at different sites can share a public state or inherit the same earlier action. Testing every independently selected tuple of site means can then discard a column that the physical game delivers. This note gives a finite test using the actual law of those linked receipts. Its conclusion concerns the menu of one owner $j$; apply the test to each volunteering owner separately.

## Occupation equations

On the all-wait path augment the live state by the index of the next required site. A visit to $E_r$ records the solo-$j$ mean payoff $R(s,a)$ for that site against the extras' current pure action tuple $a$, then advances the index; all earlier dates advance only the physical state. End immediately after collecting the last receipt. A fixed preliminary visit to a reset state may be specified before site 1, with no cash offered there; count it as an extra unpriced visit. This is a finite transient decision process, with substochastic kernel $Q$ on augmented states $z$. The core owners have only wait before cash; the extra actors' joint actions are the controls in this auxiliary calculation.

For a single public starting state $z_0$ let $x_{za}$ range over the nonnegative solutions of
$$
\sum_a x_{za}=\mathbf1_{\{z=z_0\}}+\sum_{y,a}x_{ya}Q(z\mid y,a).
$$
Every history-dependent policy of a centralized controller gives one such array of expected visit counts. Conversely form a stationary policy with action proportions $x_{za}/\sum_a x_{za}$ where the denominator is positive, defining any admissible distribution otherwise. Every such policy has finite mean absorption time from every start by uniform hitting. This still follows if the original hitting hypothesis was given only for independent extra players: to maximize duration truncated at a finite time, backward induction can choose a deterministic joint tuple at each public history, and that choice is admissible for independent players. Truncation and passage to the limit give the same uniform upper bound for centralized policies. The fixed-policy live matrix is transient, so its linear occupancy equations have a unique solution. Consequently the stationary policy realizes $x$. All feasible arrays have bounded total mass by the prescribed mean time, and the feasible set is a polytope.

For site $r$, let $d_r(x)$ be the sum of $x_{za}R(s,a)$ over those augmented states where that visit is collected and their actions. The probability of collecting each visit is one. The joint array of all site means is thus a linear image of a single occupancy polytope. For one strategic selector this is exactly the set of possible arrays against its unrestricted behavioral policies from that history. For multiple extra actors it contains every independent behavioral policy's array; a centralized mixed joint action at a simultaneous decision need not be implementable. Centralization is used solely in a sufficient test, never in the actual equilibrium strategies.

The candidate singleton column $A^j$ passes at this start if the following system has no solution in an occupancy $x$ and a real payoff direction $w$:
$$
w\cdot(d_r(x)-A^j)>0\qquad\text{for every site }r.
$$
Indeed failure of inclusion in a finite convex hull is equivalent to strict separation. Repeat at each possible physical start. For rational data the tests use real quantifier elimination on the displayed polynomial system. The set of admissible effective columns is compact convex and semialgebraic, as follows by intersection of convex hulls and the same quantifier formula. Emptiness of this set is possible. For each actual input to the weights-and-strategies fixed point, its shadow means form one of the jointly feasible arrays, so a successful test supplies exactly the weight fiber used in that proof. All rare-trial, deviation and horizon estimates are unchanged.

In the sole-infinite-volunteer case, the rectangular test gave a single rival site with a uniform adverse prize. The linked condition need not supply such a site. A physical punishment still exists when $A_{kj}\le0$ for a rival $j$. Freeze **any** extra continuation policies for the punishment, let all other owners wait, and prescribe consecutive $j$ menus of total probability $\eta$. At each menu start choose weights matching $A^j$ for the frozen all-wait means. There are only countably many such histories. Use zero virtual continuation after each completed menu. At each start $k$'s shadow value for this menu is $\eta A_{kj}\le0$. Inside a menu the virtual price has absolute value at most $M\eta$. Upon continuing to a new menu, its actual new starting label is nonpositive, below the previous zero terminal label. Up to any $k$ exercise the labels therefore give a supermartingale comparison for a waiting $k$; if $k$ exercises, its solo earns at most zero, and the conditional joint chance is at most $\eta$. This causes an excess of at most $2M\eta$ charged only at its absorbing exercise. Expected duration against $k$ is $O(Kd_j/\eta)$ since $j$'s total trial probability in each complete menu is $\eta$. Removing the tail gives uniform upper punishment at $2M\eta$ plus its duration error for finite $N$. This argument does not need a favorable individual site. Alternatively a physical uniform upper minmax below the volunteer cap at the possible refusal successors suffices.

## Vertex checks can miss a curved boundary

In the example below the candidate $(1/2,1/8)$ passes the linked test, while taking the first site's receipt at bit zero and the second site's receipt at bit one gives a lower height of one at $u=1/2$. Those two bit outcomes cannot occur in one all-wait play. Thus ignoring the physical link can change an affirmative answer to a negative one.

An extra player selects a public bit at a preliminary gate. The game remembers it for the next three prescribed visits; their safe transitions can be deterministic. Set $t$ equal to the probability of bit one from the gate. Give the three sites, on two rival coordinates, the following mean receipts:
$$
d_1(t)=(t-2,-2t),\qquad d_2(t)=(t+2,2t),\qquad d_3(t)=(0,4).
$$
Set the actual prizes conditional on bit $b$ by these formulas with $t=b$. Thus the attainable arrays are exactly this line segment of triples, including every $0\le t\le1$. The scheduled owner's own centered coordinate can be zero throughout. Add a deterministic return to the gate if the larger game needs to repeat the sequence.

For a candidate column $(u,y)$ with $0\le u\le1$, the bottom edge of the triangle at $t$ has height $tu-t^2$. Its supporting segment covers this whole range because its endpoints have abscissas $t-2$ and $t+2$. The third vertex lies strictly above it. The upper edge at $u$ joins $(0,4)$ to $(t+2,2t)$ and has height at least two. Therefore the portion of the universal intersection in $0\le u\le1$, $y\le1$ is exactly
$$
u^2/4\ \le\ y\ \le\ 1.
$$
The supremum of $tu-t^2$ occurs at $t=u/2$. In particular $(1,0)$ belongs to both endpoint triangles ($t=0,1$), but at $t=1/2$ the minimum possible height at $u=1$ is $1/4$. This is a strict failure of checking only vertices of the **coupled** array polytope. In the rectangular uncertainty test with one vertex selected independently from each site, the earlier vertex criterion remains valid. The parabola also prevents a general polyhedral description of the set of columns guaranteed by the linked test.

The intersection above prices weights committed at the start of the sequence for each prescribed selector policy. In this example an alternative plan that observes the bit and subsequently recalculates its weights faces different constraints. The calculation establishes the geometry of this particular implementability test; it gives no nonexistence assertion about arbitrary strategies or uniform Nash payoffs.
