# Several interrupters and a mixed boundary step

**Theorem (paper proof).** The finite games below satisfy the [unrestricted Cesàro target of FC #7960](uniform-subgame-perfection.md) with a common cutoff over all histories. There can be arbitrarily many interrupters. They may face different collision losses, and a core player can earn a strictly positive prize by quitting together with an interrupter.

We use [regeneration and degree](uniform-subgame-perfection-regenerative-degree.md) with a fixed irreducible live kernel. When one interrupter has a zero continuation quote, a simultaneous choice by that player and the core can bring the minimum core quote to zero while protecting every interrupter. Within a return interval we retain the node quotes in the compact space used to take limits. Each interrupter's stopping value can depend on the other interrupters' probabilities.

## Game and hypotheses

There are finite nonempty sets of live states $S$, core players $I$ with $n=|I|\ge2$, and interrupters $J$, with $I$ and $J$ disjoint. At each live date everyone independently chooses Wait or Quit conditional on the public history. Unanimous Wait moves according to a fixed irreducible stochastic matrix $P$. A nonempty set of quitters leads to a permanent prize, possibly a lottery with the indicated mean. Rewards during play and on the exit date are arbitrary and bounded. Write $R_s(A,D)$ for the vector of mean prizes when the core quitting set is $A\subseteq I$ and the quitting interrupters are $D\subseteq J$. Fix a return state $s_*$ and write $\mu=P_{s_*}$.

1. Each player's own solo prize is zero. Every exit has strictly positive sum of core prizes. An interrupter $g$ earns the same prize whether it joins or waits whenever any rival quits. Its prize is nonnegative on exits by interrupters alone and strictly positive whenever exactly one core player quits, for every choice of the interrupters. Its prizes on core collisions can have either sign.
2. With all interrupters waiting, give the core a timeout $x$ at unanimous Wait. At every state and every strictly positive $x$ the unique core Nash product is all Wait. For every nonnegative $x$ of positive sum with at least one zero coordinate, at some state in the support of $\mu$ a core player with zero coordinate can quit alone with every probability in $[0,t_0]$ for some $t_0>0$ in core Nash products.
3. For every core player $i$ there is a fixed other core player $j$ such that at every state
   $$
   R_{s,j}(\{i\},\varnothing)<0,\qquad
   R_{s,j}(\{i,j\},\varnothing)\ge0.
   $$
4. At $s_*$ each $k\in J$ satisfies one of the two boundary tests below.

Take $B\ge1$ bounding absolute prizes and rewards, and $0<\sigma<B$ no larger than the smallest core sum on exit. Use the convex compact sets
$$
K_I=\{x\in[-B,B]^I:\ \textstyle\sum_i x_i\ge\sigma\},\qquad
K=K_I\times[0,B]^J,\qquad F=\{w\in K:\min_{i\in I}w_i=0\}.
$$

## Two boundary tests at the return state

Fix $k\in J$. Require $b_i=R_{s_*,i}(\varnothing,\{k\})>0$ for all core players. Let $N_i=R_{s_*,i}(\{i\},\{k\})$. At this state give the core timeout $x\in K_I$ with $\min_i x_i<0$. Keep every other interrupter waiting and let $k$ quit with probability $f$. For a core product $p$, let $m$ be the minimum current core payoff, $H=1-\prod_i(1-p_i)$, and
$$
Z_g(p,f)=\mathbb E_{p,f}\big[\mathbf1_{\{A\ne\varnothing\}}R_{s_*,g}(A,D)\big]\quad(g\in J),
$$
where the contribution is zero if the core waits. Write $Z\ge0$ componentwise. Core Nash refers to best replies at the specified $x,f$.

**Solo test.** Every $N_i\le0$.

**Mixed test.** Require the following for every such $x$.

- At $f=1$ the only core Nash product is $p=0$.
- At $f=0$, every core Nash product with $H>0$ and $Z\ge0$ has $m\le0$.
- At any $f\in[0,1]$, every core Nash product with $H>0$, $Z\ge0$ and $\min_g Z_g=0$ has $m\le0$.

These are finite tests with real quantifiers and polynomial inequalities. For either condition on $m$, a sufficient inequality is $\sum_i p_i Q_i\le0$, where $Q_i$ is the value of immediate Quit against the specified rivals. Indeed every actor with $p_i>0$ earns $Q_i$ at Nash.

### A boundary arrow

Let $w\in K$ have $w_k=0$ and $\min_i w_i<0$, taking the minimum over the core. Use $x=w_I$. We construct a one-stage Nash product at $s_*$ whose output lies in $F$. Player $k$ is indifferent because its own solo prize and timeout are both zero and joining a nonempty rival set leaves its receipt unchanged. Each other interrupter can wait because its timeout is nonnegative and the same joining property holds. This also covers ties among zero interrupter quotes.

Under the solo test choose $p=0$ and vary $f$ from zero to one until $\min_i((1-f)x_i+fb_i)=0$. Every core player can wait since immediate Quit pays $fN_i\le0$. Every interrupter's current quote is nonnegative by the pure-interrupter prize condition.

Under the mixed test, choose $h_0>0$ so that every $Z_g>0$ whenever $0<H\le h_0$, uniformly in $f$. Indeed if $\ell>0$ is a common lower bound on singleton-core prizes for the interrupters, independence and $p_i\le H$ give
$$
Z_g\ge\ell H-(B+\ell)\binom n2 H^2.
$$
Set $\psi(p,f)=\max\{\min_g Z_g(p,f),h_0-H\}$. This is strictly positive at $p=0$ and has the sign of $\min_g Z_g$ elsewhere. Write $\Pi$ for projection onto $[0,1]$ and $d_i$ for the core Quit gain over Wait. Apply Brouwer's theorem to the continuous cube map
$$
p_i\longmapsto\Pi(p_i+d_i),\qquad
f\longmapsto\Pi\big(f+\max\{-m,-\psi(p,f)\}\big).
$$
At a fixed point the core is Nash. The endpoint $f=1$ would force $p=0$, $m=\min_i b_i>0$ and $\psi>0$, contradicting the last update. At $f=0$ the update requires $m\ge0$ and $\psi\ge0$. Here $H>0$ since a negative core timeout excludes all Wait. The second mixed condition gives $m\le0$. At an interior $f$ we have $m\ge0$, $\psi\ge0$ and either $m=0$ or $\psi=0$. In the latter case $H>0$ and the third condition gives $m\le0$. Thus $m=0$ in every case, and $Z\ge0$ even if $H=0$. The remaining contributions to the interrupters' quotes come from nonnegative timeouts and pure-interrupter exits. Averaging the core sums gives a member of $F$.

Use this product at the last date of a return interval and prescribe all Wait earlier. The final date occurs almost surely under waiting. All preceding quotes are the same output in $F$, so nobody can improve by quitting alone. If the input already belongs to $F$ one may simply wait throughout. We call these **boundary arrows** and count the actual probability $H$ of a core quit against all interrupters waiting, which may be positive in the mixed case.

## Positive joining receipts in the four-core table

Take the [strict benchmark's core prizes](uniform-subgame-perfection-safe-degree.md#the-one-stage-relation) at every state when no interrupter quits. Keep the same core prizes when a nonempty core set quits with interrupters, except that the owner of a core singleton can receive a nonnegative prize depending on the interrupter set. Give strictly positive core prizes on pure-interrupter exits. Give every interrupter one on a core singleton and $-3600$ on a core collision, regardless of its own action or the other interrupters. With no core exit, give each interrupter one when any other interrupter quits and zero on its own solo exit.

At $s_*$, for each single interrupter $k$, let its corresponding $b_i,N_i$ satisfy
$$
0<N_i<b_i,\qquad \max_i N_i\le 1/181.
$$
In particular $b_i=1/100000$ permits the entire open interval $0<N_i<b_i$. Conditions 1–3 follow from the core sums, the singleton ray and the successor test in the [one-stage proof](uniform-subgame-perfection-safe-degree.md#the-one-stage-relation). To check the mixed test put $P_i=\prod_{j\ne i}(1-p_j)$ over the core. The gain is
$$
d_i=10p_{i-1}-30p_{i+1}-30p_{i+2}
      -P_i\big((1-f)x_i+f(b_i-N_i)\big).
$$
At $f=1$ summing $p_i d_i$ gives at most $-20\sum_{i<j}p_i p_j-\sum_i p_iP_i(b_i-N_i)$, strictly negative at every nonzero product. This contradicts core optimality. For every $f$ the [certain-quitter exclusion](uniform-subgame-perfection-fifth-boundary.md) still applies since all the other core players then have $P_i=0$ and only the successor can join, after which the certain quitter wants to wait.

Let $P_r^{\rm ex}$ be the probability of exactly $r$ core quits and $X=\sum_{r=2}^4P_r^{\rm ex}$. Each $Z_g=H-3601X$. For $H>0$ and $Z\ge0$, the [odds and Newton inequalities](uniform-subgame-perfection-fifth-boundary.md#selection-at-a-zero-fifth-quote) give
$$
P_3^{\rm ex}\le P_2^{\rm ex}/8100,\qquad
P_4^{\rm ex}\le P_3^{\rm ex}/21600.
$$
Indeed the first two elementary sums of the odds satisfy $e_2/e_1\le X/P_1^{\rm ex}\le1/3600$, and Newton's inequalities give the successive ratio factors $4/9$ and $3/8$ when their denominators are positive. If a denominator vanishes all the higher sums vanish. A pair's quitters earn at most $-22$ in total, a triple's earn $10700$ and the four earn $14200$. The singleton adjustment contributes $f\sum_i p_iP_i N_i$. Consequently
$$
\sum_i p_iQ_i
\le -22P_2^{\rm ex}+10700P_3^{\rm ex}+14200P_4^{\rm ex}
      + f(\max_i N_i)P_1^{\rm ex}
\le -20P_2^{\rm ex}+ f(\max_i N_i)P_1^{\rm ex}.
$$
This suffices at $f=0$. At $Z_g=0$ one has $P_1^{\rm ex}=3600X$ and
$$
\frac{3600}{181}\left(1+\frac1{8100}+\frac1{8100\cdot21600}\right)<20,
$$
so the weighted sum is again nonpositive. This proves both remaining mixed conditions.

## The interval equations with several stopping decisions

As in the [regenerative construction](uniform-subgame-perfection-regenerative-degree.md#an-interval-ending-just-after-a-visit), start just before drawing a state from $\mu$, include the first date in $s_*$ and use timeout $w\in K$ on survival of that date. The fixed finite irreducible kernel gives a uniform geometric tail in blocks for the remaining length under waiting from any live state. Write $D_0$ for a common upper bound on its mean. Use the tree of positive-probability live state paths under waiting, including nodes skipped after a prescribed sure quit.

Fix $\delta>0$. At each node use a core product $p$ and retain a vector of current quotes $y\in K_I\times[-B,B]^J$. Let $c$ be the expected next quote under the live row, or $w$ at the last date. The prescribed independent probabilities of the interrupters are
$$
f_g=\min\{1,(-c_g)_+/\delta\}.
$$
For a core player $i$, use for $y_i$ the honest expected prize on exit or $c_i$ on survival, and require the binary Nash inequalities against the actual rivals. For $g\in J$, let $C_{-g}$ be the probability that every rival waits and $L_g$ the unconditional contribution from nonempty rival exits with $g$ waiting. Set
$$
y_g=L_g+C_{-g}\max(0,c_g).
$$
Both pure actions of $g$ pay at most $y_g$. If $c_g\ge0$ it waits optimally. If $c_g<0$ its honest shortfall is
$$
C_{-g}(1-f_g)(-c_g)\le\delta C_{-g} f_g,
$$
which is charged to the event that $g$ alone quits. The bound holds also at $f_g=1$. At a boundary arrow the final tie choice for $k$ has zero shortfall, and all other comparisons hold exactly.

Call an assignment satisfying the equations and the core Nash tests at every node a zero. The initial quote $Y$ is the expectation under $\mu$. Let $H$ be the probability of a core quit in the interval with **all** interrupters waiting and the prescribed core probabilities on every state path. Use each zero with $Y_J\ge0$ to give an arrow $w\to Y$ of weight $H$, in addition to the boundary arrows. The core sum condition holds by averaging at each node. All interrupter quotes can be signed inside the tree.

### Compactness and small hazard

Use the countable compact metrizable product of the core probability cubes and the bounded node quote sets. The graph of zeros over $K$ is closed since every node equation uses only that node and its finitely many immediate successors. The initial $Y$ is continuous on this graph. The function $H$ is continuous since the finite-depth hazards approximate it uniformly by the perpetual-Wait tail bound.

When $H=0$ every core probability is zero. Otherwise a finite path to a first positive attempt would give positive probability of a core quit under waiting by the interrupters. With zero core probabilities, every $L_g$ is nonnegative by the pure-interrupter hypothesis. Thus all $y_g\ge0$, all $c_g\ge0$ and all $f_g=0$, including at nodes with several zero continuation quotes. The equations then give the constant quote $w$ at every node by iterating to the almost sure return, with bounded remainder times the unfinished probability. A negative core coordinate in $w$ excludes this assignment by the solo test at $s_*$.

For small enough $H$ every zero has $Y_J\ge0$. At a first state $s$ of positive $\mu$-mass let $h_s$ be the core hazard there, so $\mu_s h_s\le H$. For each $g$ the contributions to $L_g$ from pure-interrupter exits are nonnegative. The singleton bound at that node gives
$$
y_g\ge\ell h_s-(B+\ell)\binom n2 h_s^2
$$
with a common $\ell>0$ over all states, interrupters and singleton-core outcomes. This is nonnegative when $H$ is sufficiently small because the support of $\mu$ is finite.

## Selecting the degree

Suppose a smooth $V$ satisfies $V(Y)\le V(w)-H$ on all arrows. Set $a=\min_F V$ and take a minimizer $u$. The boundary arrows imply $V(w)\ge a$ if any interrupter quote is zero and $\min_i w_i\le0$ over the core. At one first state of positive $\mu$-mass, condition 2 gives a singleton ray at $u$ with everyone waiting elsewhere. The quotes after this date are $u$ and the interrupters wait. With actor $i$ and hazard $t$ at that state $s$, the output is
$$
u+t\mu_s(R_s(\{i\},\varnothing)-u),\qquad H=\mu_s t.
$$
It has nonnegative interrupter coordinates and the actor's coordinate remains zero. The derivative along the ray is at most $-\mu_s<0$ at $u$. As in the [segment argument](uniform-subgame-perfection-regenerative-degree.md#contradicting-a-decreasing-potential), fix a short positive ray endpoint and use the strictly decreasing segments to it from nearby points. All nearby points of $O=\{w\in K:V(w)<a\}$ then belong to one path component $D$. The positive part of the ray has negative core minimum since it misses $F$. Therefore $D$ has negative core minimum throughout and every interrupter coordinate in $D$ is strictly positive. Take a minimum $w^*$ of $V$ on $D$, which exists by compactness of $K$ and relative closedness of $D$ in $O$.

Use an input path $w(t)$ from $u$ along the ray and then inside $D$ to $w^*$, with $t\in[0,1]$ and $w(0)=u$. Select the zeros whose outputs belong to $D$, and at $t=0$ also select the zero-hazard assignment. For any limit of selected points with $H>0$ the output still has all interrupter coordinates nonnegative and belongs to $O$ by the strict drop, hence to $D$ by relative closedness. A zero-hazard limit must be the constant assignment at $u$. Conversely, outputs in $D$ have all interrupter coordinates strictly positive, so nearby zeros are selected by relative openness. Near the constant assignment, the small-hazard estimate gives safety, the drop puts all positive-weight outputs in $O$, and the segment argument puts them in $D$. The selected and complementary graphs are therefore disjoint compact sets in the product of the path parameter and the assignment space.

### Finite maps with the quotes retained

At depth $m$ give timeout $w$ after the last retained date, including on unfinished paths. For **any** finite core assignment compute the quotes by backward induction. Child quotes determine the current $f_g$ simultaneously, and the current product then gives every current quote. These operations are continuous, and all node quotes stay in the stated bounds by induction. If $G_m$ is the vector of core Quit gains, use the finite map
$$
z\longmapsto z-\Pi\big(\Pi z+G_m(w,\Pi z)\big)
$$
on the box $(-1,2)^{d_m}$ for the $d_m$ core coordinates, with $\Pi$ now coordinatewise cube projection. Its zeros are the finite core Nash assignments and its total degree is one by the homotopy of the subtracted cube-valued map to a constant.

Embed each finite product **together with its computed node quotes** in the assignment space, filling omitted nodes with zero core hazards and quote $w$. This is continuous at fixed depth. Every subsequential limit of embedded finite zeros as $m\to\infty$ along the path is an infinite zero. At each fixed node the true equations hold for all sufficiently large depths, since all its children are then retained, and pass to the limit coordinate by coordinate. This argument requires only compactness and the local equations, allowing several bounded solutions at the same infinite core assignment.

Choose disjoint open neighborhoods with disjoint closures of the two compact graphs. All embedded finite zeros lie in their union for every sufficiently large depth by the preceding limit argument. Count the degree in the open preimage of the selected neighborhood under the embedding of $\Pi z$ at $w(t)$ together with $t$. The count is constant on the path. At each parameter one can enclose the two compact parts of the zero set in fixed open neighborhoods with closures inside their respective preimages and the box. For nearby parameters these contain the corresponding zero sets by compactness and continuity. Excision and homotopy invariance give the local constancy.

At $t=0$ freeze that open domain and move the finite timeout to $u+\lambda\mathbf1$ for small $\lambda>0$, using the ambient backward formulas. At positive $\lambda$ backward induction forces all interrupters to wait and the unique core product to be all Wait at every node by condition 2. This point is inside the frozen domain, since its embedding at $u$ is the constant assignment. The boundary was zero-free also at $\lambda=0$. The selected degree is consequently one. At $w^*$ take a convergent subsequence of selected finite zeros. Its limit is an infinite zero in the closure of the selected neighborhood, hence selected. Its weight is positive and its output in $D$ contradicts minimality of $w^*$. This rules out $V$.

## Implementation and unilateral continuations

Apply [translation, smoothing and repetition](uniform-subgame-perfection-regenerative-degree.md#repetition-and-translation) to these arrows. For each $\delta,r,e,\lambda>0$ they yield a period with summed $H$ at least one, translations of sup norm at most $r$ and total join error $J_*\le e+\lambda$. A pure action with exit probability $q$ pays at most the translated current quote plus $rq$ when survival is evaluated at the translated next quote. Honest play has absolute error at most $(r+\delta)q$ by the solo-exit charge. At a surviving return charge the actual join discrepancy. These inequalities are conditional on each recorded history, including any node reached only after a deviation.

For phase $l$ write $q_{i,l}$ for the probability of any rival quit when $i$ waits throughout, and $h_l$ for the honest exit probability. Coupling on the same live path and action draws gives
$$
q_{g,l}\ge H_l\quad(g\in J),\qquad h_l\ge H_l,\qquad
q_{i,l}+q_{j,l}\ge h_l\quad(i\ne j).
$$
Indeed a core attempt under suppression of all interrupters either occurs or is preceded by an exit when other interrupters are restored. An honest first exit involves a rival of at least one of $i,j$. Waiting gives maximal survival since the live kernel is fixed. If $\sum_l q_{i,l}\ge\tau>0$, any deviation survives each full period with conditional probability at most $e^{-\tau}$. Summing the local inequalities from each phase, the exit charges telescope to at most $2r+\delta$ and the repeated joins form geometric sums. Terminal regret from a pre-draw start is at most
$$
2r+\delta+\frac{J_*}{1-e^{-\tau}}+\frac{J_*}{1-e^{-1}}.
$$

Send $\delta,r,e,\lambda$ to zero. Every interrupter has rival sum at least one. If some fixed core player $i$ had rival sum tending to zero along a subsequence, its witness $j$ in condition 3 would have sum at least $1-o(1)$ and vanishing regret. The chance of any rival of $i$ quitting before or with it is at most $\sum_l q_{i,l}/(1-e^{-1})$ by conditioning on successive traversals under honest play. Hence $j$'s honest value is at most $\max_s R_{s,j}(\{i\},\varnothing)+o(1)<0$ for large indices. Quitting immediately pays at least $-o(1)$ since only $i$ can join with appreciable probability at the first date. This contradicts the regret estimate. Finiteness now gives one $0<\tau\le1$ for all players along the retained periods.

At initial states outside the support of $\mu$ use the same boundary prescription or obtain a zero on the separate initial tree by finite total degree and compactness with node quotes. At every partial history the remaining interval has expected duration at most $D_0$ and at most one additional join charge on each comparison side. The next surviving return starts with law $\mu$. Thus the displayed regret bound plus $2J_*$ holds from every live history, and with $L$ intervals per period the expected live duration under any deviation is at most $D_0(1+L/(1-e^{-\tau}))$. This covers even histories skipped by a sure exit. Extend each finite-horizon deviation arbitrarily beyond its horizon. The change from terminal evaluation to the $N$-average is bounded on each side by $2BD_0(1+L/(1-e^{-\tau}))/N$, counting the exit date in the duration. Absorbing histories are immediate. Take a convergent subsequence of honest terminal vectors at all original states, fix its limit, then for each tolerance choose a sufficiently accurate period and one common sufficiently large cutoff. This gives the required payoff approximation and continuation inequalities. $\square$
