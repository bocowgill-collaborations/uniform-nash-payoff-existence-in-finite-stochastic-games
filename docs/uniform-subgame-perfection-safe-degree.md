# A degree argument for the strict five-player game

**Theorem.** The [strict five-player benchmark](uniform-subgame-perfection-positive-reset.md) with $b=1/100000$ and $M=3600$ satisfies the [unrestricted Cesàro target](uniform-subgame-perfection.md). At each tolerance one may use a periodic calendar with a common cutoff at all histories. In particular the limiting marked relation and every clock-order level admit a probability measure with equal endpoint marginals.

The proof uses Schiffner's translated chains, smoothing and selection by the index of a group of Nash products. It counts **core** exit hazard. A step involving only the fifth player can have zero weight. We use that step at a zero fifth quote to control crossings of the boundary. The degree calculation uses the four core players' Nash map with player 5 waiting. [Schiffner's potential](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/QuittingGames/Potential.lean) · [Selection by output component](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/QuittingGames/Topology.lean) · [Independent replay of the baseline](../verification/fc7957/README.md)

## The one-stage relation

Use cyclic core indices with successor $i+1$. A sole core quitter earns zero, its opposite earns four, and each neighbor earns $-1$. A core player waiting against two or more core quitters earns $3600$. Joining a nonempty set of core rivals adds $10$ for the predecessor and $-30$ for each other rival to the payoff from waiting. A nonempty core set pays player 5 one on a singleton and $-3600$ otherwise, regardless of player 5's action. A fifth-only exit pays $(b,b,b,b,0)$. Live flows are $(-1,-1,-1,-1,1)$.

Use the compact convex timeout domain
$$
K=\{w\in[-1,3600]^4\times[0,1]:\ \textstyle\sum_{i=1}^4 w_i\ge4b\}.
$$
At unanimous Wait pay $w$. For a product of core hazards $p$ write $C=\prod_i(1-p_i)$, $H=1-C$, $P_i=\prod_{j\ne i}(1-p_j)$ over the core, and $X$ for the probability of two or more core quits. Write $Y$ for the vector of expected one-stage receipts including the timeout.

Use two kinds of arrows $w\to Y$, always with $w,Y\in K$.

1. Player 5 waits and the core uses any Nash product at $w$ for which $Y_5\ge0$. Call these products safe. Here $Y_5=H-3601X+Cw_5$. The core gains from Quit over Wait are
   $$
   g_i(w,p)=S_i-P_iw_i,\qquad
   S_i=10p_{i-1}-30p_{i+1}-30p_{i+2}.
   $$
2. At $w_5=0$ the core waits, and player 5 quits with any probability $f$ for which $Y_i=(1-f)w_i+fb\ge0$ for every core player. Then $Y_5=0$.

Both kinds are Nash for all five players. Player 5's Quit gain is $-Cw_5$. In the second kind each core player can quit for zero. For the first kind each core player can wait for at least $-1$. The upper bound is immediate, and every terminal outcome has core sum at least $4b$. Indeed singletons of the core have sum two, a pair has sum at least $7200-52$, and with three or four core quitters each core receipt is at least $3600-90$. Thus safety suffices for membership of the first output in $K$. Give each arrow weight $H$.

### The crossing calculation

For a core Nash product with player 5 waiting and $w\in K$, we claim
$$
H>0,\quad Y_5=0\quad\Longrightarrow\quad \min_{i\le4}Y_i\le0. \tag{1}
$$
This uses the [mixed-phase estimate](uniform-subgame-perfection-triple-hazards.md#a-mixed-phase-needs-a-negative-current-core-quote) only at a single timeout. We verify its hypotheses here, without a continuation calendar.

There is no certain core quitter. Facing one, everyone except its successor and itself has $P_i=0$ and $S_i\le-20$, hence waits. The successor then quits surely, making the original quitter strictly prefer Wait. If at least three actors have positive hazards and the largest hazard is $m$, some other actor besides its owner's successor has $S_i\le-20m$ and $P_i\le1-m$. Indifference and $w_i\ge-1$ imply $m\le1/21$. Four actors would imply, for $T=\sum_i p_i$,
$$
C\sum_i w_i=\sum_i(1-p_i)S_i
\le -50T+(45/2)T^2<0.
$$
Indeed $-\sum_i p_iS_i\le60\sum_{i<j}p_ip_j\le(45/2)T^2$ and $T\le4/21$.

A sole actor has current payoff zero. A pair has a strictly negative quitter payoff. For a triple in cyclic order $D,A,B$ with hazards $d,a,c$, the first two actors earn
$$
-31a-26c+3597ac,\qquad 9d-31c+3602dc.
$$
If both are nonnegative, putting $k=3597$, $\ell=3602$ gives $a\ge26/k$, $c\ge31/k$, $ac\ge3224/k^2$ by AM–GM, and $d\ge961/(9k+31\ell)$. Thus
$$
X=ac+(a+c-2ac)d
\ge\frac{3224}{k^2}+\frac{20}{21}\frac{57}{k}\frac{961}{9k+31\ell}
>\frac1{3601}.
$$
This contradicts $0=Y_5\le1-3601X$ and proves (1).

Two more facts concern the core boundary
$$
F=\{w\in K:\min_{i\le4} w_i=0\}.
$$
At $u\in F$ every core Nash product with player 5 waiting is either zero or a singleton. In fact $\sum_i p_i g_i\ge0$ at Nash, whereas $\sum_i p_i S_i\le-20\sum_{i<j}p_ip_j$ and $u_i\ge0$. If a singleton $p_i=t>0$ is Nash, then $u_i=0$ and all smaller hazards of that actor alone are Nash as well. The only rival with a positive joining adjustment is its successor, which requires $10t\le(1-t)u_{i+1}$. There is at least one such ray of positive length since the cyclic list has a zero followed by a strictly positive entry, using $\sum u_i\ge4b>0$. On each such ray the output is $(1-t)u+tR(\{i\})$, with fifth coordinate at least $t$.

## No potential decreasing by core hazard

Suppose a continuously differentiable function $V$ on the ambient space satisfies
$$
V(Y)\le V(w)-H \quad\text{on every arrow}. \tag{2}
$$
Let $a=\min_F V$, attained at $u$. For every $y\in K$ with $y_5=0$ and $\min_{i\le4}y_i\le0$, one has $V(y)\ge a$. Indeed, mix $y$ toward the fifth-only prize until the minimum core coordinate equals zero. This is an arrow of the second kind with weight zero. In particular, (1) prevents a nonempty core Nash product at an input with $V(w)<a$ from having $Y_5=0$.

Let $O=\{w\in K:V(w)<a\}$. The positive portions of all the singleton output rays at $u$ belong to **one** path component $D$ of $O$. To see this, choose a direction $d=R(\{i\})-u$ of one such ray. By (2), $DV(u)d\le-1$. For sufficiently small fixed $t>0$, put $v=u+td$. For every $x\in K$ sufficiently close to $u$, the derivative along the segment from $x$ to $v$ in direction $v-x$ is strictly negative throughout. This follows first on $[u,v]$ by continuity of $DV$ and then uniformly for nearby $x$ by compactness of the segment parameter. Convexity keeps these segments in $K$. Consequently every nearby point of $O$ connects to $v$ in $O$. Each positive ray stays in $O$ by (2) and approaches $u$, proving the assertion.

Every point of $D$ has a strictly negative core coordinate. Indeed a singleton output on a ray retains its actor's zero coordinate and cannot belong to $F$ since its potential is below $a$. The continuous minimum core coordinate cannot change sign in $D$. Also $w_5>0$ throughout $D$, by the zero-fifth comparison above.

For $w\in D$ take the core Nash map on $\mathbb R^4$
$$
T_w(z)=z-\Pi\big(\Pi z+g(w,\Pi z)\big),
$$
with $\Pi$ coordinatewise projection onto $[0,1]$. Its zeros are exactly core Nash products. The total degree on $(-1,2)^4$ is one by homotoping the subtracted map into the cube to a constant in the cube. Select the zeros whose outputs with player 5 waiting belong to $D$.

**Isolation and continuation.** At any $w\in D$ every zero has $H>0$, since all Wait would let a negative core player improve. No zero has $Y_5=0$ by (1) and (2). Every zero with $Y_5>0$ has output in $O$ by (2). Thus the selected and complementary parts are both relatively open in the joint zero graph over $D$. The complement is given by $Y_5<0$ or by a positive fifth output in another component of $O$. Components are relatively open because $K$ is convex and $O$ relatively open. At a fixed input these two parts are compact. Choose disjoint open neighborhoods of them inside $(-1,2)^4$ with disjoint closures. For all nearby inputs in $D$, the same neighborhoods contain their respective parts by compactness of the product cube and relative closedness of both graphs. Hence the selected degree is locally constant by homotopy invariance along small segments in $D$, and constant throughout $D$. The empty selected part has degree zero.

There is a useful weakening for other tables. Only limits of **selected** outputs need the crossing test. Their minimum core coordinate is automatically nonpositive by continuity. If the fifth output tends to zero, the limiting arrow has potential strictly below $a$ and the zero-fifth comparison gives the contradiction directly. This proves relative closedness even without (1). Openness follows from strict positivity of the fifth output throughout $D$. Crossings with all core coordinates positive can therefore be allowed.

**At the critical level.** For inputs in $D$ sufficiently close to $u$, every zero is selected. Otherwise take such inputs tending to $u$ and unselected products converging to a product at $u$. A nonempty limiting product is a singleton, with strictly positive fifth output in $D$, so nearby products are selected. At the zero product the outputs tend to $u$. For small positive $H$, independence gives $X\le6H^2$, hence $Y_5\ge H-21606H^2>0$. These nearby outputs belong to $O$ by (2) and therefore to $D$ by the segment argument. This also excludes new unselected branches tending to zero hazard. Thus the selected degree is one. This proof uses a single critical level. The nonzero limiting products and products born at zero hazard have separate checks.

Finally $V$ attains a minimum on $D$. A minimizing sequence has a limit in $K$ along a subsequence, its value is strictly below $a$, and $D$ is relatively closed in $O$. At the minimizer the selected degree gives a product with output in $D$ and $H>0$, contradicting (2).

## From the contradiction to physical calendars

Fix $r,e>0$. In the backward direction take finite lists of arrows, translating the input and output of each arrow by the same vector of sup norm at most $r$. The cost is the sum of sup distances from each translated output to the next translated input. The total core weight of lists of cost at most $e$ is unbounded.

Otherwise bound it by $M_0>0$. Greedily cut a list just before a join that would take its current piece over $e$, discarding that join. Each completed piece together with the discarded join costs more than $e$. A list of cost $J$ has weight at most $M_0(1+J/e)$. With $L=M_0/e$ let $W(x)$ be the supremum over nonempty lists of their weights minus $L$ times their costs and minus $L$ times the distance from $x$ to their first translated input. This is finite and $L$-Lipschitz. Prepending an arrow gives
$$
W(w+z)\ge H+W(Y+z)\qquad(\|z\|_\infty\le r).
$$
Averaging against a smooth probability density supported in that ball gives a smooth $V$ satisfying (2), already excluded.

Read the lists in chronological order. Cut after each first crossing of one unit of cumulative $H$, restarting the count. Compactness of the translated quote box and arbitrarily many cuts give two cut dates $a'<b'$ with translated inputs within $\lambda$ of each other, for any $\lambda>0$. Repeat dates $a'+1,\ldots,b'$, whose weights sum to at least one. Writing $u$ for translated inputs and $v$ for translated outputs, the wrap cost is at most $\|u_{b'}-u_{a'}\|_\infty+\|u_{a'}-v_{a'+1}\|_\infty$. Thus the total join discrepancy per period is at most $J_*=e+\lambda$. Take $r,e,\lambda\downarrow0$.

At a date write $v_t=Y_t+z_t$ for the translated output and $u_t=w_t+z_t$ for the translated timeout. With the prescribed opponents and any current action of player $i$, the expected exit prize or surviving $u_{t,i}$ is at most $v_{t,i}+r q$, where $q$ is the exit probability under that action. Indeed the untranslated inequality is Nash and translating changes the difference by $-qz_{t,i}$. Under honest play the absolute error is at most $rq$. Pass to the next output on survival, charging $\|u_t-v_{t+1}\|_\infty$ times the survival probability. These comparisons hold conditionally at every reached history.

Write $h_i(t)$ for the probability some rival of $i$ quits at $t$. If $\sum_t h_i(t)\ge\tau>0$ in the period, any deviation survives $k$ full periods with probability at most $e^{-k\tau}$. Telescope over whole periods starting at any phase. The translation charges sum to at most $r$ by disjointness of exits, the join charges to at most $J_* /(1-e^{-\tau})$, and the bounded terminal quote times survival vanishes. Honest survival per period is at most $e^{-1}$. The terminal regret of $i$ at every phase is therefore at most
$$
2r+\frac{J_*}{1-e^{-\tau}}+\frac{J_*}{1-e^{-1}}. \tag{3}
$$

The minimum rival sum stays bounded away from zero along the chosen sequence. Otherwise pass to a subsequence with some fixed player's rival sum tending to zero. This cannot be player 5 since $\sum H\ge1$. For a core player $j$ in this case $\sum h_{j+1}\ge\sum p_j\ge1-\sum h_j$. Hence (3) with $\tau=1/2$ gives vanishing regret for the successor. But the probability of any rival of $j$ quitting before or together with $j$ tends to zero, bounded by the small rival sum divided by $1-\exp(-\sum p_j)$. Hence the successor's honest payoff tends to $-1$. Its immediate Quit pays zero or nine against $j$ alone, with a uniformly vanishing probability of any other rival joining. This contradicts (3).

Thus (3) tends to zero for every player for a common $\tau>0$. If the period length is $P$, the expected live duration under any deviation from any phase is at most $P/(1-e^{-\tau})$ (decrease $\tau$ to at most one). With absolute rewards bounded by $B$, replacing the terminal payoff by the physical $N$-average costs at most $2B[P/(1-e^{-\tau})+1]/N$ for each comparison side. This holds for every extension of a deviation chosen for that horizon. The unique live history at each date determines the phase even after zero-probability survival. All other histories are absorbing. Take a convergent subsequence of the honest terminal vectors at all initial states to fix $v$ before the tolerance, then choose one period and a common cutoff using (3) and the two average corrections. This proves the theorem.

## Relation to the clock tests

Apply [marked recurrence](uniform-subgame-perfection-triple-hazards.md#reaching-a-triple-from-every-phase) and the [clock-order necessity proof](uniform-subgame-perfection-clock-orders.md) to these calendars. Successive marks along a diagonal subsequence give an infinite path in the intersection of all the tested relations. A weak limit of empirical edge measures on this path has equal marginals by telescoping. This contradicts strict drift at every finite level.

The comparison uses each actual date. On a finite interval $[s,t]$ with ending payoff $y$, the same telescoping bounds the deviation gain by twice
$$
r+\sum_{k=s}^{t-1}\|u_k-v_{k+1}\|_\infty+\|u_t-y\|_\infty.
$$
The [25-date false return](uniform-subgame-perfection-marked-moments.md) has a gain greater than $2/25$ at date 26 in its literal ordering, forcing this expression above $1/25$ on that suffix. The strict adjacent change needs positive triple mass in any credible limit with those endpoints. The [four-date order](uniform-subgame-perfection-clock-orders.md) allows a gain of $47500000/501354774409957$ by changing the planned quit date despite every always-Wait equality, forcing the expression to be at least $23750000/501354774409957$. Both bounds exclude vanishing errors at the specified boundary. [Exact encodings and replay](../verification/fc7960/README.md#exact-false-returns-in-first-exit-relaxations)
