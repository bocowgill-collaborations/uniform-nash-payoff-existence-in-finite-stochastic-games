# A physical obstruction at a first empty menu

**Theorem (paper proof).** Suppose a nonempty compact family $X$ has an empty state in its next [physical prefix iteration](uniform-subgame-perfection-physical-prefix.md#the-physical-prefix-operator). Then a single positive error level works in the obstruction below for **every** nonempty compact family $Y\subseteq X$ admitting exact Nash decompositions into its own prices. In particular, at a first empty iteration from the full payoff box there is always such a $Y$, by [terminal normalization](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation).

On each $Y$ there must be either an honest obstruction or a targeted obstruction. In the first case, a set of prices with maximal honest distortion carries a balanced occupation with constant full price and a strictly incorrect physical mean. In the second case, a set of prices with maximal distortion for one player carries a balanced occupation under **that player's** overrides, with constant price for that player and strictly excessive physical mean. The same set of maximal prices must work for every closed selection of exact Nash blocks, of any bounded lengths. The selection may condition on all earlier actions and successors inside a block. The balance and payoff tests are given in (3)–(5) below.

At a first empty application there is a stronger conclusion in terms of honest play. A [running maximum in the terminal payment](#from-excessive-deviations-to-an-honest-occupation) forces an honest occupation in the targeted case as well. The [change-of-price test](#testing-a-change-to-the-physical-mean) shows why that occupation cannot simply be implemented at its actual mean. Either some player earns strictly less than its original price, or making one player's supported choice predictable makes a different player's unsupported action profitable at the proposed new price.

This gives necessary conditions for a failure of the [stronger property tested by the iteration](uniform-subgame-perfection-physical-prefix.md#strength-and-scope). A high-paying occupation for a deviator by itself does not refute unrestricted FC #7960. The exact conjecture permits oscillating expected averages at nonroot histories.

## Minimizing physical errors at a fixed terminal tolerance

Use $B\ge1$ bounding the rewards and menus. Fix $0<d<1$ and nonempty compact $Y_s\subseteq X_s$ with $Y\subseteq\mathcal N(Y)$. Write $v=(s,x)$ for a vertex, with $x\in Y_s$, and $V$ for their compact disjoint union. Use sup distances on each state. A tree from $v$ prescribes independent products on the entire feasible public tree. It carries labels $y(h)$ with **exact** starting value $x$. Require a single $d'<d$ for the following bounds, uniformly over histories:

* All labels have distance at most $d'$ to the menu at the recorded state.
* At every history, through every bounded public stopping time, the honest expected change of each label coordinate has absolute value at most $d'$. Under every unilateral continuation of any player $j$, the expected increase of its own coordinate is at most $d'$.

These are the [terminal comparisons](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player) with strict room at the chosen tolerance. The labels lie in the box of bound $B+1$. Exact Nash decompositions give trees with $d'=0$ by recursion and optional sampling. Write $g(t)$ for the physical reward vector at date $t$, starting at zero, and $h_t$ for the prefix just before that date.

For each player $i$ define the targeted distortion
$$
 a_i(v)=\inf_{\text{such trees}}\left(\limsup_{n\to\infty}
             D_i(s,n)/n-x_i\right),                                      \tag{1}
$$
where $D_i$ is the best expected physical total against the given tree, with a fresh optimum for each horizon. No other physical comparisons are imposed on this tree. Separately let $a_0(v)$ be the infimum of the numbers $r\ge0$ for which some such tree satisfies
$$
 \Pr_\sigma\left\{\limsup_{n\to\infty}
 \left\|\frac1n\sum_{t<n}\big(g(t)-y(h_t)\big)\right\|_\infty
 \le r\right\}>1-d .                                                     \tag{2}
$$
The targeted distortions may be negative. All these functions are finite and **upper semicontinuous**. Indeed for a starting price $x'$ near $x$ at the same state, translate every label of a fixed witness by $x'-x$. The terminal changes are identical, the uniform distance still has room below $d$, and either distortion test increases by at most $\|x'-x\|_\infty$. Taking a witness strictly below any proposed strict upper bound proves openness of the sublevel set. This is the reason to allow small changes of internal prices while requiring the exact starting label.

Write $m_j=\max_V a_j$ for the maxima, including $j=0$. If $\mathcal F(X)$ is empty at some state then there exists $d>0$ such that for **every** such $Y$ at least one $m_j\ge d$. Otherwise take $d\downarrow0$ with all maxima below $d$ and pass to a common Hausdorff limit $Z_s$ of the nonempty compact $Y_s$ in the finite collection of states. The limit is contained in $X$. At any $z\in Z_s$ use nearby starting prices of $Y_s$. Equation (1) supplies targeted bounds at all sufficiently large horizons with error at most $2d$ relative to those prices. From (2) with $r<d$, the discrepancy in totals is bounded by $A+2dn$ at all $n$ with probability at least $1-2d$ for some finite $A$. Indeed the supremum of the excess over $2dn$ is finite on the displayed event. The labels have distance at most $d$ plus the Hausdorff error from $Z$. By [separation](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player) with common bound $B+1$, $Z\subseteq\mathcal F(Z)\subseteq\mathcal F(X)$, a contradiction.

## Exact blocks and the two conclusions

An exact block from $v$ has length $L\ge1$ fixed at entry. Every record up to and including the last date has a vertex in $V$ over its physical state. Use the specified $v$ at entry. At each pre-action record a product satisfies the honest martingale equality and all unilateral supermartingale inequalities for the next price. In particular the price is a Nash payoff for those successor prices. Every feasible recorded child has an assigned vertex. A family $\mathcal B$ of blocks is compact if lengths are bounded and the pairs consisting of starting vertex and block form a closed set in the finite union of spaces of finite trees, with their usual product coordinates. Require at least one block at every vertex. All arguments apply to one-stage selections and to arbitrary fixed finite horizons.

In an honest block let $P_b$ be the endpoint law and $G(b)$ the expected total reward vector. In a targeted block a pure contingent plan $a$ of player $i$ gives $P_{b,a}$ and $G_i(b,a)$ using the actual rivals and transitions. The finite lists of such plans include actions after every feasible history. These quantities depend continuously on the block for each plan. A probability measure $\mu$ on blocks, with a plan included in the targeted case, is **balanced** if for every continuous $f$ on $V$,
$$
   \int f(v_{\rm start})\,d\mu=\int P_b f\,d\mu
   \quad\text{or respectively}\quad
   \int f(v_{\rm start})\,d\mu=\int P_{b,a}f\,d\mu .                \tag{3}
$$
Staying in a set means that the starting, intermediate and ending vertices all belong to that set with probability one under the indicated law. Unused children still have to satisfy the exact block requirements.

* **Honest case.** If $m_0>0$, set $K=\{v:a_0(v)=m_0\}$. For every compact block family as above there is a price $x^*$, a player $j$, a sign $\epsilon\in\{-1,1\}$ and a balanced occupation on blocks staying in $K$ with full price $x^*$ throughout, such that
  $$
        \int\epsilon\big(G_j(b)-L(b)x_j^*\big)\,d\mu
                 \ \ge\ m_0\int L(b)\,d\mu .                     \tag{4}
  $$
* **Targeted case.** If $m=m_i>0$, set
  $$
     \lambda=\max\{x_i:a_i(s,x)=m\},\qquad
     K=\{(s,x):a_i(s,x)=m,\ x_i=\lambda\}.
  $$
  For every compact block family as above there is a balanced occupation on blocks with plans staying in $K$ such that
  $$
             \int G_i(b,a)\,d\mu\ \ge\
                       (\lambda+m)\int L(b)\,d\mu .               \tag{5}
  $$
  The price in coordinate $i$ is exactly $\lambda$ at every visited vertex, including within the blocks. The other coordinates can vary.

In either case $K$ is nonempty compact by upper semicontinuity. The occupied blocks, and in (4) the price, player and sign, may depend on the chosen family. The set $K$ is fixed before that choice.

### The targeted face is preserved by a best reply

For any exact finite block at $(s,x)$ with random end vertex $(s',x')$, one has
$$
           x_i+a_i(s,x)\le \max_a\mathbb E_{b,a}
                                 [x'_i+a_i(s',x')] .              \tag{6}
$$
Graft nearly optimal trees for (1) at the finitely many leaves. The exact prefix adds **zero** to the terminal tolerance, by stopping at the earlier of the prescribed stop and entry to a graft. At a graft the root label is exactly the incoming price. The finitely many strict terminal bounds have maximum strictly below $d$. The physical prefix cost vanishes as $n$ grows and the remaining cutoffs have a common finite maximum. Conditioning on the leaf allows arbitrary choices of the deviator in the rest of the tree. Maximizing through the finite prefix and sending the approximation error to zero proves (6).

At a maximizer of $a_i$ one has $\mathbb E x'_i\le x_i$ and $a_i(s',x')\le m$. Both bounds must be attained by a maximizing plan in (6). In particular at $v\in K$ that plan stays in $K$ at the endpoint, since all maximal-distortion prices have coordinate $i$ at most $\lambda$. The same argument applied to the one-step inequalities recursively gives a plan staying in $K$ throughout the block. This argument alone says nothing about the physical rewards on a preserving plan. We prove the stronger bound (5) next.

## The targeted payoff comparison

Fix a compact block family, a starting vertex in $K$, and an open neighborhood $U$ of $K$ in $V$. There is $\theta>0$ such that every $(s,x)\notin U$ satisfies
$$
                  x_i\le\lambda-\theta
          \quad\text{or}\quad a_i(s,x)\le m-\theta .
$$
Otherwise compactness and upper semicontinuity give a maximizer with $x_i\ge\lambda$ outside $U$. Choose $0<\theta\le1$, $0<\kappa<\theta/(8B)$ and $0<\alpha<\kappa\theta/4$. Use the affine price
$$
                  H(x)=(1-\kappa)x_i+\kappa\lambda+m-\alpha .
$$
It satisfies $H(x)>x_i+a_i(s,x)+\alpha$ off $U$. In the first case the gain before subtracting $\alpha$ is at least $\kappa\theta$, in the second at least $\theta-2B\kappa$. At the starting point it is $\lambda+m-\alpha$. Under any unilateral policy of $i$ this price is a supermartingale on exact blocks, since $1-\kappa>0$.

Select a block whenever a new entry is reached and continue on the entire feasible tree, obtaining an exact reference tree. All choices can be made at the countably many records. Let $\tau$ be the first time a vertex leaves $U$, testing every pre-action vertex including arrivals inside a block. At $\tau$ switch to a targeted tree at the actual vertex with expected optimal averages eventually at most $H(x_\tau)$. One common finite cutoff $L_0$ and a common terminal bound strictly below $d$ suffice for these trees. Indeed the strict inequality just proved gives a witness with room in both tests at each vertex of the compact complement. Translate its labels in a small open neighborhood, keeping the same products, cutoff and strict terminal tolerance there. Take a finite subcover. If $U=V$ there is no switch. The grafted tree passes the terminal tests at every history by the same stopping argument as in (6), now stopping the exact prefix at the earlier of $\tau$ and any bounded test time.

For every $n$ and every unilateral policy, couple to play in the exact reference tree through $\tau$ and extend the policy arbitrarily there after $\tau$. Write $x_t$ for the pre-action price in the reference tree. The expected physical total in the grafted tree is at most
$$
 nH(x_0)+
 \mathbb E\sum_{t<n,\ t<\tau}\big(g_i(t)-H(x_t)\big)+8(B+1)L_0 . \tag{7}
$$
Indeed the remaining suffix is bounded by $(n-\tau)H(x_\tau)+8(B+1)L_0$ on $\tau<n$, using the crude reward bound for a short suffix. The expected sum of $H(x_{\min(t,\tau)})$ over $0\le t<n$ is at most $nH(x_0)$ by optional sampling. This comparison lets the deviator select the date and state of exit and its full subsequent policy.

At the initial vertex every admissible tree in (1) has limiting upper optimal average at least $\lambda+m$. Since $H(x_0)=\lambda+m-\alpha$, there are arbitrarily large $n$ and unilateral policies in the reference tree such that
$$
       \mathbb E\sum_{t<n,\ t<\tau}\big(g_i(t)-H(x_t)\big)
                               \ge \alpha n/2 .                   \tag{8}
$$
One may choose pure plans for the finite comparisons, extending them by pure actions. In particular the expected number of dates before $n\wedge\tau$ tends to infinity along these tests, since each summand is bounded above by $8(B+1)$.

Take a sequence of open neighborhoods shrinking to $K$, for example the points of distance less than $1/k$ in a metric on the compact disjoint union. At each step choose the constants above, with $\alpha\to0$, and then a test (8) with expected number of counted dates at least $k$. Throughout the neighborhood $H(x)=\lambda+m+o(1)$ uniformly as $k\to\infty$. Let $L_*$ bound the block lengths for this fixed family.

Count each block begun strictly before $n\wedge\tau$, completing the last one hypothetically on the exact tree even when $n$ or $\tau$ interrupts it. Conditioned on the entry record, the block and pure plan are fixed, and inclusion in the count is already known. Use the expected counting measure of these block-plan pairs divided by the expected number of begun blocks. This is a probability measure, and the denominator tends to infinity since each length is at most $L_*$. The expected sum of the full lengths differs from the expected counted duration by at most $L_*$. Completing the last block changes the expected physical total by at most $BL_*$. By (8), the resulting normalized measures satisfy (5) up to an error tending to zero.

For any continuous $f$ the full block increments telescope pathwise, leaving an error bounded by $2\|f\|_\infty$ before normalization. Thus every weak limit satisfies (3). To see support on the required paths, sum the expected distances of all visited vertices, including intermediate ones, from $K$. Each counted complete block contributes at most $(L_*+1)/k$, apart from the last one whose contribution is uniformly bounded. After normalization the integral tends to zero. This expected distance sum is continuous in the block and plan, so compactness and weak convergence prove the support assertion. Continuity of total reward and length gives (5).

## The honest comparison

Fix a compact block family and a starting vertex in the honest maximal set $K$. Use the same shrinking neighborhoods. For each $U$ choose $r<m_0$, tending to $m_0$ along the neighborhoods, such that $a_0(v)<r$ for every $v$ on the compact complement. By translation and a finite subcover, all vertices outside $U$ have normal trees with the discrepancy in (2) bounded by $r$ with probability at least $1-d+\beta$ for some common $\beta>0$, and with common strict terminal room. Use an arbitrary exact reference tree from the family until first exit from $U$, including exits inside a block, then graft those trees. If the complement is empty take any $0<\beta<d$.

There is positive honest probability of **never exiting** and having limiting upper discrepancy strictly greater than $r$. Otherwise the grafted tree passes (2) at $r$, since every finite prefix disappears in its pathwise average, and success has probability at least $1-d+\beta$ conditional on each exit record and probability one on no exit. This contradicts the initial maximum. On the event just found the original exact reference tree is followed forever. Its full price is a bounded martingale and converges almost surely to a vector $x^U$. Choose a path in that event where convergence holds and the empirical martingale difference laws below hold. Along a subsequence of block endpoints some signed reward coordinate has average excess over $x^U$ at least $r$ in the limit. Bounded block lengths and convergence of the prices justify using endpoints and replacing the pre-action labels by their limit.

For completeness the empirical laws used here hold on a common event of probability one for the entire reference tree. At successive block entries take differences between the realized block total and its conditional expectation, between each endpoint test $f$ and its conditional expectation, and between the realized sum of a continuous vertex test along all dates of the block and its conditional expectation. Include the ending vertex in the last sum. These are bounded martingale differences for each fixed test. Use the strong law on a countable uniformly dense family in $C(V)$ and uniform approximation, so the assertions hold simultaneously for all continuous tests. This permits using distances from the path-dependent price limit after selecting the path.

Take a weak limit of the empirical block measures along the chosen subsequence. The endpoint differences telescope as before, giving (3). The limits of the sums of distances show that almost every block stays in the closure of $U$ with price exactly $x^U$ throughout. The reward comparison gives (4) with $r$ and $x^U$ in place of $m_0$ and $x^*$. Now let the neighborhoods shrink, taking a fixed signed coordinate on a subsequence and converging subsequences of prices and measures. By continuity and compactness this gives the asserted honest conclusion.

## A test on the maximal set

For a fixed compact block family the targeted conclusion has a direct dual. On the compact set of block-plan pairs staying in $K$, there cannot be a continuous $f:V\to\mathbb R$ such that
$$
       G_i(b,a)-L(b)(\lambda+m)+P_{b,a}f-f(v_{\rm start})<0       \tag{9}
$$
everywhere. Indeed integration cancels the two potential terms. Conversely absence of (5) with (3) gives such an $f$. By compactness of the space of probability measures, finitely many continuous balance tests already have no simultaneous solution with the required reward inequality. The compact convex hull of their vectors of balance differences and the reward excess is disjoint from the ray of zero balance differences and nonnegative excess. Strict separation gives a nonnegative coefficient on the reward coordinate. If this coefficient vanishes, add a sufficiently small positive coefficient using compactness, then normalize it to one. The remaining linear combination of balance tests gives $f$. An empty set of pairs makes the inequality vacuous. The same test applies for a specified full price and signed coordinate on the honest side.

## Deleting maximal sets by closing a finite choice of labels

Suppose in addition that $Y$ is [closed under approximate terminal trees](uniform-subgame-perfection-terminal-closure.md#closure-under-finite-terminal-trees). This means that the distances from $Y$ of the honest root prices of finite terminal games with leaves in $Y$ and terminal regret tending to zero at all nodes tend uniformly to zero, with no restriction on the growth of the trees. We can remove a finite list of positive maximal sets, honest or targeted, **whenever each state retains at least one label outside their union**. Errors and players in the list can differ. The result is a nonempty compact subfamily of $Y$ in every state, closed under approximate terminal trees and fixed by $\mathcal N$, disjoint from all the listed sets. The distortions used to specify the deleted sets are those for the original $Y$.

Choose one such remaining vertex per state as a seed. Let $Z_s$ consist of the limits of honest root prices from $s$ of finite terminal trees with seeds at the leaves and terminal regret tending to zero at every node, uniformly over the nodes of each tree. The one-leaf trees supply every seed, diagonal choice gives compactness, and $Z\subseteq Y$ by the closure of $Y$.

The family $Z$ is itself closed under approximate terminal trees. Indeed in a finite tree with leaves in $Z$ and terminal regret $q$, append at each leaf a seed tree of regret at most $e$ and honest price within $e$ of that leaf. All original honest prices change by at most $e$, and the upper comparison at each original node costs at most $q+3e$ by conditioning at the original leaves. In a sequence with $q\to0$ take $e\to0$. Every converging sequence of the original root prices therefore has its limit in $Z$. Compactness gives the asserted uniform closure.

For a targeted set $K$ on the list use the affine $H$ of the proof of (7), choosing the positive constants for the finite set of seeds outside $K$ in place of the complement of $U$. Thus each seed has a targeted tree with limiting upper optimal average at most $H$ there, with uniform terminal room below its $d$. Take any converging sequence of seed trees defining a vertex of $Z$ and give every prefix record the honest terminal price of its subtree. All these prices are uniformly close to $Y$ by closure. They obey the martingale equalities and the bounded stopping comparisons with the prefix's terminal regret $q$, since one can resume compliance after stopping.

Append the chosen targeted trees at their own seeds. In each such infinite tree the limiting upper optimal average at the root is at most
$$
                 H(x_{\rm root})+(1-\kappa)q .
$$
Indeed the prefix is finite for this one tree, the suffix comparison holds at all sufficiently long horizons, and the terminal expectation of the affine function obeys this bound against every prefix deviation. The terminal stopping errors of the grafted tree are at most the sum of $q$ and the fixed strict bound for the seed trees. Translate all labels to have the exact **limiting** starting price. The shifts tend to zero, so the trees are admissible for the original $d$ eventually. If the limit were in $K$, the displayed bound would tend to $\lambda+m-\alpha$, contradicting (1) at that limit. No common physical cutoff over the sequence of prefixes is used.

For an honest set on the list choose seed trees passing (2) at a common $r<m_0$ and with uniform strict terminal room. Append them at the leaves as before. The probability of the required pathwise comparison is at least the smallest seed success probability, which is greater than $1-d$. The finite prefix has no effect on the limsup and translating to the limiting price adds a vanishing error. This rules out a limit in the honest set. Thus $Z$ avoids the entire list. Its normalization $C(Z)$ is a nonempty robust Nash fixed family by the [normalization theorem](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation), proving the deletion claim.

### A state forced onto one face

Every nonempty robust compact family contains one minimal under inclusion among such families. For a chain, intersection gives nonempty compact sets at each state and inherits closure, since any limiting root from the intersection belongs to each family in the chain. Apply the minimal-element form of Zorn's lemma. Normalization of a minimal family leaves it unchanged, so it satisfies $\mathcal N(Y)=Y$.

For this minimal $Y$, **every** positive maximal set $K$ above contains the whole menu of at least one state. Otherwise deleting that one set contradicts minimality. Thus at a first empty application one can require this additional property of the obstruction. Minimality alone does not entail physical calibration, as illustrated by the [fifth-only singleton menu](uniform-subgame-perfection-physical-prefix.md#a-limitation-of-the-recursion). Its uniform terminal estimate also applies to variable leaf depths by padding leaves with exact decompositions up to the common last date.

In the targeted case put $S_*=\{s:\{s\}\times Y_s\subseteq K\}$. Fix one outside vertex avoiding $K$ at each state outside $S_*$. At states of $S_*$ use arbitrary feasible children in $Y$ at successors in $S_*$ and the fixed outside labels at all other successors. Every Nash product of this one-step game has price in $Y_s$ by closure, hence has $i$-price $\lambda$. By (6) some pure action of $i$ keeps the successor in $S_*$ surely. This assertion allows a different product and different children at each record.

There exist infinite exact trees up to exit from $S_*$ with these outside prices. For any finite depth, assign arbitrary labels of $Y$ at surviving leaves and back up by Nash products, using the fixed outside prices on exit. Pass to a diagonal limit, using compactness and the closed row tests. For **every** such infinite tree from $S_*$, there are arbitrarily large $n$ and policies of $i$ with
$$
       \mathbb E\sum_{t<n,\ t<\tau}
          \big(g_i(t)-(\lambda+m-\alpha)\big)\ge\alpha n/2,         \tag{10}
$$
where $\tau$ is first exit from $S_*$ and $\alpha>0$ can be chosen independently of the tree. Indeed choose the affine price using only the fixed outside vertices as in the deletion proof, and repeat (7)–(8) up to this exit. If there are no outside states, use any sufficiently small $\alpha>0$ and no switch. On all pre-exit vertices the affine price is exactly $\lambda+m-\alpha$. The outside caps have one common physical cutoff, including when a deviation changes the exit state or date.

## Keeping the original menu for targeted trees

There is a stronger two-case obstruction at a first empty application. It avoids charging a target for the removal of prices used only in its own continuation. Normalize the last nonempty family to $C=C(X)$, so that $\mathcal F(C)=\mathcal F(X)$ and $\mathcal N(C)=C$. In this section the superscript on a distortion specifies the menu used **throughout** its tree. Define
$$
  A_c(s)=\{x\in C_s:\ \bar a_i^C(s,x)\le c_i\ \text{for all }i\},\qquad
  \bar a_j^Y(v)=\lim_{d\downarrow0}a_{j,d}^Y(v) .                       \tag{11}
$$
Here $a_{j,d}^Y$ is (1) or (2) at tolerance $d$, and $0\le c_i\le2B$. The limits exist by monotonicity. The superscript $Y$ below is always a robust Nash fixed family.

**Closure of distortion levels.** For any such fixed ambient $Y$, simultaneous weak upper bounds on any of the limiting distortions give compact sets, closed under approximate terminal trees when nonempty everywhere. To prove compactness take converging starting prices obeying the bounds. For each coordinate separately take witnesses with terminal errors, menu distances and excess over its bound tending to zero, also with failure probabilities tending to zero in (2). Translate their labels to the limiting price. These witnesses give the bounds at the limit. The same proof works for varying bounds tending to the stated ones.

For terminal closure take finite trees of regret tending to zero with leaves in the level sets, and a converging sequence of root prices. Their honest subtree prices have distance tending uniformly to zero from the ambient menus by robustness. At each leaf append witnesses for a single tested coordinate with errors tending uniformly to zero. The finite prefix costs nothing in (2) and adds at most its terminal regret to the deviation upper comparison relative to the root price in (1). For each tree the physical limsup is taken **after** the finitely many witnesses have been installed, so their cutoffs can grow without restriction along the sequence. Translate to the limiting root as before. This proves the claim and, in particular, the one-step inclusion $\mathcal N(A_c)\subseteq A_c$. The targeted inequality (6) holds also for the limiting costs with fixed ambient $C$, by taking the limit through its finite maximum.

**First case, an empty targeted level.** One always has
$$
                        \mathcal F(X)_s\subseteq A_0(s).           \tag{12}
$$
Indeed the [single-tree characterization](uniform-subgame-perfection-terminal-closure.md#one-infinite-tree-for-each-accuracy) for $C$ supplies the targeted tests jointly, with root adjustments tending to zero. If some $A_0(s)$ is empty, choose a coordinatewise minimal $c$ for which every $A_c(s)$ is nonempty. This is possible by compactness of the feasible bounds just proved, for instance by minimizing their sum. The all-$2B$ vector is feasible. Pick $i$ with $c_i>0$.

Let $H$ consist of the states where **every** member of $A_c(s)$ has $\bar a_i^C=c_i$. It is nonempty, since one strictly cheaper member in each state would permit a common reduction in $c_i$. Set
$$
       l(s)=\min_{x\in A_c(s)}x_i\quad(s\in H),\qquad
       \lambda=\max_{s\in H}l(s),\qquad S_*=\{s\in H:l(s)=\lambda\}.
$$
Outside $H$ fix one strictly cheaper member of $A_c$ per state. On $H\setminus S_*$ fix one minimizing member. On $S_*$ allow all minimizing members. Consider a one-stage game at $s\in S_*$ with arbitrary such child prices. **Every** Nash output belongs to $A_c(s)$, hence has $i$-price at least $\lambda$ and limiting cost $c_i$. By (6) with limiting costs, some pure $i$-action preserves the price in expectation and is supported on children with cost $c_i$, hence in $H$. Its expected price is at most $\lambda$, with equality only if it stays in $S_*$. Thus the output is itself a permitted minimizing member, and a pure preserving action exists.

There are therefore infinite exact Nash trees with these choices up to exit, by the backward construction above. For every such tree from $S_*$ the stopped excess (10) holds with $c_i$ in place of $m$ and a common $\alpha>0$. In detail each fixed exterior vertex has either $x_i<\lambda$ and cost at most $c_i$, or cost strictly below $c_i$. Choose the affine price as in (7) so that it strictly dominates $x_i+\bar a_i^C$ at all those vertices. Graft exterior caps using this strict margin, with terminal errors and menu distances to $C$ arbitrarily small. At the initial vertex the limiting cost is $c_i$, so for sufficiently small terminal tolerance the cost in (1) is at least $c_i-\alpha/4$. Choose the exterior caps at this accuracy. Equation (7), with the resulting finite cutoff, gives (10) by taking arbitrarily long horizons. The constant $\alpha$ depends only on the exterior choices and the bounds. If $S_*$ contains every state there is no graft and the same conclusion holds directly. This obstruction tests **all** targeted trees with labels near $C$, including those that use labels well outside $A_c$ after a deviation.

**Second case, all targeted levels at zero are nonempty.** In this case put $Y=C(A_0)$, the terminal normalization of $A_0$. For every $s$,
$$
       \{x\in Y_s:\bar a_0^Y(s,x)=0\}\subseteq\mathcal F(X)_s .    \tag{13}
$$
Only the normal tree must use labels near $Y$. The one-switch proof of [separation](uniform-subgame-perfection-terminal-closure.md#one-switch-in-a-physical-prefix) applies at this single initial price. Take a finite net from $Y$ for alarm starts. Each net point is in $A_0$, so its targeted trees may be taken with labels near $C$ and terminal errors tending to zero. Use nearest **$C$** prices at the final deadline. The switch still changes the price by at most the normal label error plus the net radius and targeted root error. No second alarm is required in the targeted tree. Equation (2) with errors tending to zero supplies the normal calibration by the finite-intercept argument following (2). These are exactly the physical and terminal estimates needed for $\mathcal F(C)_s$ at this root.

If $\mathcal F(X)$ has an empty state, define
$$
        r=\max_s\min_{x\in Y_s}\bar a_0^Y(s,x)>0,\qquad
        Z_s=\{x\in Y_s:\bar a_0^Y(s,x)\le r\}.
$$
The minima are attained by the compact level argument, and strict positivity follows from (13). Let $S_*$ be the states where the minimum equals $r$, and fix one vertex of strictly smaller limiting cost outside $S_*$ at each remaining state. Use arbitrary $Z$ labels on $S_*$ and these fixed outside vertices on exit. Exact pre-exit Nash trees exist by closure of $Z$ and backward construction.

For **every** such tree starting at a state in $S_*$, with its induced root price, there is positive honest probability of staying in $S_*$ forever with limiting upper discrepancy greater than $r'$ for any $r'<r$ sufficiently close to $r$. Indeed choose $r'$ above the finitely many exterior costs. Otherwise graft exterior normal witnesses at this bound with arbitrarily small failure probabilities and terminal tolerances. The finite prefix before any exit disappears in (2). The resulting limiting cost at the initial vertex is at most $r'$, a contradiction. If there are no exterior states the same proof uses no switch. The empirical argument for (4) applies on these paths. Thus in this case the forced obstruction already arises under compliance.

## Uniform terminal error across physical horizons

The two cases of (11)–(13) force a finite obstruction with a **single positive allowance for terminal regret**, independent of the physical test window. Work with the corresponding $S_*$ and fixed exterior labels. A trial of length $T$ ends on first exit from $S_*$ or after $T$ dates, whichever is earlier. Pay the fixed outside price on exit, including an exit at $T$. At surviving leaves allow **any** label of $A_c$ in the first case or $Z$ in the second. Label each earlier record by its honest expected terminal price $y_t$. Require terminal regret at most $q$ at every node. Write $\tau$ for first exit, with value $\infty$ when there is no exit through $T$.

In the honest case first fix $r'<r$ above all the exterior limiting costs. There exists $q>0$ such that, for every lower horizon $L\ge1$, some $T_0\ge L$ works for every $T\ge T_0$, every such trial and every starting state in $S_*$, as follows.

* In the targeted case there are $n\in[L,T]$ and a unilateral plan of $i$ with
  $$
        \mathbb E\sum_{t<n,\ t<\tau}
              \big(g_i(t)-(\lambda+c_i-\alpha)\big)>\alpha n/4 .   \tag{14}
  $$
  Here $\alpha$ is the fixed positive number from the affine comparison in the first case of (11)–(13).
* In the honest case there is $\beta>0$, independent of $L,T$, such that
  $$
   \Pr_\sigma\left\{\exists n\in[L,T],\ n\le\tau:
                \left\|\sum_{t<n}(g(t)-y_t)\right\|_\infty>r'n
            \right\}>\beta .                                       \tag{15}
  $$

For the proof let $W$ be $A_c$ or $Z$, respectively. By robustness all trial labels lie within $\omega_W(q)$ of their menus, where $\omega_W(q)\to0$. The finite trial has the honest martingale equalities and unilateral stopping error at most $q$ up to exit or deadline, by resuming compliance after the stop. These same conditions through all bounded stops up to exit are inherited by any pointwise limit along unbounded lengths at fixed $q$. Such limits exist by a diagonal subsequence. Only products at records before exit and the labels through exit are used, and their finite tests are continuous.

Consider **any** infinite pre-exit tree with those conditions, including the menu distances and prescribed exit labels. In the targeted case use the same affine
$$
             H(y)=(1-\kappa)y_i+\kappa\lambda+c_i-\alpha .
$$
At every pre-exit record $y_i\ge\lambda-\omega_W(q)$ since every member of $A_c$ there has price at least $\lambda$ in this coordinate. In particular $H(y_t)\ge\lambda+c_i-\alpha-\omega_W(q)$ and $H(y_0)\le y_{0,i}+c_i-\alpha+\omega_W(q)$. Graft the fixed finitely many exterior caps as before, taking their terminal tolerances at most $q$ and their limiting physical upper bounds strictly below $H$ at their respective entries.

For all sufficiently small $q$, the limiting upper optimal average of this grafted tree is at least $y_{0,i}+c_i-\alpha/8$, uniformly in the choice of infinite tree. Otherwise take $q\to0$ along violations and pass to a converging sequence of roots in a fixed state. The grafted terminal errors are at most $2q$ and all prices have distance tending uniformly to zero from $C$. Translate to the limiting root as in (11). Its limiting targeted cost would be at most $c_i-\alpha/8$, whereas every root in $A_c$ on $S_*$ has cost $c_i$. This proves the bound.

In (7) the conditional comparison at each stopped date now gives $\mathbb E H(y_{\min(t,\tau)})\le H(y_0)+q$, so the bound acquires at most $nq$. In its pre-exit excess replace $H(y_t)$ by $\lambda+c_i-\alpha$ at cost at most $n\omega_W(q)$. Taking $q+2\omega_W(q)<\alpha/8$ gives (14) at arbitrarily large $n$ on the infinite tree. The exterior physical cutoff is fixed while $n$ tends to infinity. This proof uses the lower bound on pre-exit prices and permits prices **above** $\lambda$ at arbitrarily many records.

In the honest case, for all sufficiently small $q$ every such infinite tree has probability at least $2\beta>0$ of no exit and limiting upper discrepancy exceeding $r'$, for some common $\beta$. Otherwise take $q\to0$ and trees on which this probability tends to zero. Graft exterior normal witnesses passing (2) below $r'$ with vanishing failure probabilities and terminal errors. Since the finite part before any exit does not affect the discrepancy limsup, the entire tree then passes at $r'$ with failure probability tending to zero. Translate to a limiting root as before. Its limiting honest cost is at most $r'$, in contradiction to membership in $Z$ at a state of $S_*$. Thus on the infinite tree the union of the strict events in (15) over all $n\ge L$ has probability at least $2\beta$.

Now fix $q$ and $L$. If arbitrarily long finite trials violate the conclusion, take a pointwise limit at one starting state as above. A strict gain in (14) on this infinite tree uses a fixed finite horizon and plan and persists on all sufficiently late trials. In the honest case a finite subunion of (15) already has probability greater than $\beta$ on the infinite tree. This persists as well, since only finitely many paths are involved and each strict inequality on them persists. Both conclusions contradict the finite violations.

**Lagrangian consequence.** At each leaf of the finite trial add any vector of sup norm at most $q/2$, allowed to depend on the entire recorded path there. Solve the resulting finite terminal game by backward Nash choices at all records. Its regret for the original terminal labels is at most $q$, since either side of the comparison changes by at most $q/2$. Thus the same obstruction holds for all these perturbations. For instance the additional payment can weight pre-exit physical averages at any finite collection of horizons through $T$, using zero after exit and coefficients of total absolute mass at most $q/(2B)$ in each coordinate. In (15) the $y_t$ remain the honest prices of the original terminal labels under the resulting prescription. The horizons witnessing (14) or (15) can depend on that prescription.

### From excessive deviations to an honest occupation

**Theorem.** In the first case of (11)–(13), for **every** permitted choice of the fixed exterior labels there is a balanced **honest** occupation of exact one-stage Nash rows in $S_*$ with a constant full price vector $x^*$ throughout the occupied transitions, $x_i^*=\lambda$, and mean physical reward to $i$ at least $\lambda+c_i$. Every row uses minimizing successor prices in $A_c$ on $S_*$ and the chosen prices outside, including at unobserved actions. In particular, the critical player need not be granted its overrides to obtain this occupation. The proof changes the selected products.

**Uniform control of the terminal coordinate.** Restrict the surviving leaves of each trial to minimizing labels with $i$-coordinate $\lambda$. As $q\to0$ the honest terminal prices of all pre-exit subtrees approach the minimizing sets at their states uniformly over tree lengths. To see this, take a converging sequence of pre-exit root prices with limit $x$ at a common state in $S_*$. Robustness gives $x\in A_c$ there. In particular $x_i\ge\lambda$ and $\bar a_i^C(s,x)=c_i$.

Choose $\kappa>0$ sufficiently small that $H_0(y)=(1-\kappa)y_i+\kappa\lambda+c_i$ dominates $y_i+\bar a_i^C$ at the finitely many exterior vertices, as in the proof of (10). At every surviving leaf $H_0(y)=y_i+c_i$. Graft targeted trees at all leaves with terminal errors and distances to $C$ tending to zero, each with limiting upper average at most $H_0(y)+o(1)$ uniformly over the leaves of that trial. The limiting upper average at the root of each combined tree is at most $H_0(y_{\rm root})+(1-\kappa)q+o(1)$ by the terminal test. Each finite trial has vanishing physical weight in this comparison. Translate to the limiting starting price as in (11). This gives $x_i+c_i\le H_0(x)$, forcing $x_i\le\lambda$. Compactness and rerooting prove the uniform claim.

**A strict drift if the occupation is absent.** Consider the compact set of exact one-stage rows specified in the theorem, with start in $S_*$ and all feasible children included. Use the entire disjoint union of state-indexed price boxes of bound $B$ as the vertex space, so continuous tests are also defined at approximate prices. If no balanced honest occupation of these rows has mean at least $\lambda+c_i$, the dual argument of (9) supplies a continuous $f$ with strictly negative drift of $g_i-(\lambda+c_i)+f(v')-f(v)$ in every row under compliance. Balanced occupations would necessarily stay in $S_*$ since the initial vertex belongs to $S_*$ almost surely.

By compactness choose $\alpha>0$ small enough for (14) and constants $\xi>0$, $q>0$ such that at the first step of **every** trial of positive length with the restricted surviving labels and terminal regret at most $q$ throughout, one has
$$
      \mathbb E_\sigma[g_i-b+f(v')-f(v)]\le-\xi,
      \qquad b=\lambda+c_i-\alpha .                              \tag{16}
$$
Here $v,v'$ use the honest original terminal prices of the trial. Indeed if the estimate failed as $q\downarrow0$, take limits of the product and all one-step prices. The uniform claim puts the prices at pre-exit records in the required minimizing sets. A pure override followed by compliance gives the exact Nash inequalities in the limit, contradicting the strict drift. Decrease $q$ also to meet (14) at this $\alpha$.

**A running maximum as terminal payment.** In a trial ending at $\zeta=\min(T,\tau)$ put
$$
      R_h=\sum_{t<h}(g_i(t)-b),\qquad
      J_h=\max_{0\le k\le h}R_k\qquad (0\le h\le\zeta).
$$
Add $\eta J_\zeta$ to player $i$'s terminal payment with all other scores unchanged. The scalar $\eta>0$ will be independent of $T$. The added payment may be large on some paths. Solve this finite game at every node by backward Nash choices. Keep the original leaf labels in all tests below.

We first record a bound under (16). Let $D$ bound $|g_i-b|$ and let $D'=D+2\|f\|_\infty$. For sufficiently small $\theta>0$ one has $\theta (D')^2\exp(\theta D')/2\le\xi$. Taylor's inequality then gives conditional expectation at most one for the exponential of $\theta$ times each increment in (16). From any node below which (16) holds everywhere, exponentiating the cumulative increments gives a nonnegative supermartingale starting at one, stopped at the leaf. By stopping at the first crossing, the probability that their cumulative maximum reaches $z>0$ is at most $\exp(-\theta z)$. Integrating and removing the potential shows that the expected maximum of the future cumulative sums of $g_i-b$, including the empty sum, is at most
$$
                        C_0=1/\theta+2\|f\|_\infty .
$$
The estimate also holds at a leaf.

Choose $\eta(D+C_0)\le q$. We claim the original terminal regret is at most $q$ throughout this modified equilibrium. Induct backwards. The claim holds at leaves. If it holds for all strict descendants of the current node at date $h$, then (16) holds at all nonleaf strict descendants by the already proved implication for original terminal regret. Allowing the current date a cost $D$, the expected **increase** of $J$ from this node under compliance is at most $D+C_0$. Indeed $J_h\ge R_h$ and the increase is bounded by the maximum of the future partial sums from $h$. For any unilateral continuation of $i$, the eventual bonus is at least $\eta J_h$ on every path. Optimality in the modified game therefore bounds the gain in the original terminal payoff by $\eta\mathbb E_\sigma[J_\zeta-J_h\mid h]\le q$. All other players retain exact terminal optimality. This proves the induction, including after histories of zero probability. In particular (16) now holds at the root and $\mathbb E_\sigma J_\zeta\le C_0$.

Finally choose $L$ so large that $\eta\alpha L/4>2B+\eta C_0$, and then $T\ge T_0(L)$. By (14) some unilateral plan gives expected $J_\zeta$ greater than $\alpha L/4$, since the running maximum dominates the cumulative excess at $\min(n,\tau)$. Its modified expected payoff exceeds $B+\eta C_0$, impossible at the modified equilibrium. This proves existence of the balanced honest occupation.

**One full price.** In a balanced honest occupation the price is preserved almost surely across a transition. Indeed balance of $\|x\|_2^2$ and the martingale equality give $\mathbb E\|x'-x\|_2^2=0$. Restriction to any positive-mass Borel cell of starting prices preserves balance after normalization, since equally distributed initial and final vertices give equal integrals also for bounded Borel tests. Partition into finitely many cells of vanishing diameter, at each precision choosing a positive-mass cell with mean reward at least the overall mean. A weak limit of those restricted occupations has a single full price and the required reward.

## Testing a change to the physical mean

Now use that the family before the first empty application is **generated**: $X=X^m$ for some $m\ge1$, and $C=C(X^m)$. The high honest occupation just proved has constant price $x$ and a physical mean $y$ with $y_i\ge x_i+c_i$. In the second case of (11)–(13) there is also an honest occupation in $S_*$ with a constant price $x$ and with some signed coordinate of $y-x$ strictly positive. Indeed fix $0<r'<r$ above the exterior costs and use the positive-probability no-exit paths from that case and the one-stage empirical argument for (4). All its rows have current and successor labels in $Z\subseteq Y$.

In either case one can take finitely many occupied rows and a single closed irreducible class $R\subseteq S_*$. To see this, retain the state masses, aggregate successor masses and mean reward by finite convex representation on the compact support of the occupation. Each supported transition retains the constant full price. The resulting conditional mode distributions at the states define a finite Markov chain, with invariant distribution the state masses. Decompose its stationary flow into closed irreducible classes. One class retains the required weak lower bound on the selected signed coordinate. Use its normalized flow and denote its mean vector by $y$. In the second case put $c=0$.

**Necessary failure of an action test.** For an occupied product $q$ at $s\in R$, a player $j$ and any $a\in\operatorname{supp}q_j$, let $q^{j,a}$ denote the product replacing just that marginal by the deterministic action $a$. Define
$$
   b_k(t)=\min_{z\in C_t}z_k,\qquad
   h_j(t)=\min_{z\in C_t}\big[z_j+(\bar a_j^C(t,z)-c_j)_+\big] .
$$
The minima exist by compactness and the closed level sets in (11). For every such finite representation, at least one of the following tests must fail, with expectations taken over the displayed product after the override and the actual successor $t$.

1. In the original product $q$, every unsupported action of $k$ has expected successor minimum at most $y_k$. Use the minimum of coordinate $k$ over $C_t$ in the first case and over $Y_t$ in the second.
2. In $q^{j,a}$, every alternative action of $j$ has $\mathbb E h_j(t)\le y_j$.
3. In $q^{j,a}$, every unsupported action of $k\ne j$ has $\mathbb E b_k(t)\le y_k$.

In the first case test 2 for $j=i$ actually has slack at least $c_i>0$. The original child labels are in $A_c$, so $h_i$ is at most their $i$-coordinate. The rivals of $i$ are unchanged and the exact row comparison bounds their expected price by $x_i$. More generally a failed test 1 or 2 implies $y_k<x_k$ for the player tested, by the same argument using the original labels. If test 3 fails for a player with $y_k\ge x_k$, the player $j$ whose action became deterministic must have been genuinely mixing. Averaging the failing row's left side over $a\sim q_j$ gives at most $x_k$ by the original terminal comparison. Thus a first empty application requires either a strict payoff loss for some player on this occupation or an unsupported move made profitable by revealing another player's supported action.

### Proof by implementing the new price

Suppose all three tests pass. Use one normal controller on $R$ and one separate controller for each target $j$. In normal play, at successive visits to each state use the occupied products in their conditional flow proportions. In the controller for $j$ split each mode $q$ into the modes $q^{j,a}$ with relative weights $q_j(a)$. Use deterministic public visit counters with limiting frequencies the desired weights. For instance in successive lists of lengths $1,2,\ldots$ round each desired count down and distribute the remaining places among the positive fractional parts. Each mode's cumulative discrepancy over $k$ complete lists is at most $k$, and the incomplete last list has negligible relative length.

In every controller, supported play stays in $R$. Under honesty the realized average converges almost surely to $y$ from every starting state in $R$. The averaged transitions and rewards of the split modes are the original ones. On every convergent subsequence of empirical frequencies the visit counters fix the conditional proportions at states of positive limiting mass. The bounded martingale difference laws give balance and the actual mean reward, so the unique invariant probability on $R$ forces the claimed limit. In particular for any one of these finitely many starts and controllers,
$$
       \mathbb E\max_{u\le n}\left\|\sum_{t<u}(g(t)-y)\right\|_\infty=o(n) .
                                                                    \tag{17}
$$
This follows by splitting off a fixed initial part on each convergent path and applying bounded convergence.

Assign the price $y$ until a first unsupported action. At the actual successor choose a minimizing label for the corresponding test. In normal play use test 1. In the tree targeting $j$ use test 2 for an unexpected $j$-action and test 3 for any other single offender. For multiple offenders choose any member of $Y$ in the second case's normal tree, and any member of $C$ otherwise, at the actual state. When only terminal comparisons are required after the change, use exact terminal decompositions from that label. Supported actions keep the price constant. For a single offender the conditional expected new price for that player is at most its old one by the test, so the stopped comparisons hold by conditioning at the first unsupported action.

**Membership in the earlier physical menus.** We prove $y\in X^k_s$ for every $s\in R$ and $0\le k\le m$ by induction. Start with the full box. At step $k\ge1$ use the preceding controllers with the price $y$ now available in $X^{k-1}$. Every chosen label in $C$ is in $X^k=\mathcal F(X^{k-1})$. For the targeted controller, after a first unexpected action of its target, use the single-tree witnesses from $X^k$ at that chosen label with terminal labels near $X^{k-1}$ and vanishing errors. This changes the terminal stopping comparisons by at most the suffix root price error plus the suffix stopping error. Only finitely many such labels are needed for these controllers at any accuracy.

The target $j$ is prescribed a pure action during its controller. Until its first change couple the realized path with compliance, including when the decision to change depends on the entire past and the horizon. Equation (17) bounds the expected pre-change excess in totals by $o(n)$. The changed date costs at most $2B$, and the suffix conditional upper bound at accuracy $e$ is at most its length times $y_j+e$ in expectation, plus $2B$ times a common finite cutoff (enlarge the cutoff or decrease witness errors as necessary). This uses test 2 and $z_j\le h_j(t)$ for the chosen minimizer $z$ at $t$. Thus the whole upper average is at most $y_j+e+o(1)$ uniformly over deviations at this accuracy.

Apply the one-switch proof of separation at root $y$. The normal labels are $y$ or members of $C$, the latter used in the exact terminal subtrees after unsupported actions. The normal path is calibrated by the almost sure convergence above. At an alarm while still in the normal controller on $R$ use the just-constructed targeted controllers. For alarms in its exact terminal subtrees, use a finite net from $C$ and the corresponding $X^k$ witnesses. All these trees have labels near $X^{k-1}$, so the final rounding is to $X^{k-1}$. The same stopping, attribution and short-remainder bounds give $y\in\mathcal F(X^{k-1})_s$. This proves the induction.

Now adjoin $y$ on $R$ to $C$. The enlarged family is contained in $X^m$ and admits exact Nash decompositions into itself by the normal controller's supported price and the test 1 children. Hence $y\in C_s$ on $R$ by maximality of the normalization.

**The final targeted comparisons.** Repeat the targeted construction, now using at the target's first change the trees defining $\bar a_j^C(t,z)$ for the chosen test 2 label $z$. Their physical upper averages at small accuracy $e$ are at most $z_j+\bar a_j^C(t,z)+e\le h_j(t)+c_j+e$ at sufficiently large horizons. Their terminal errors and distances to $C$ tend to zero. The stopped-prefix bound (17) gives $\bar a_j^C(s,y)\le c_j$ on $R$ for each $j$. In the first case the bound for $i$ improves to zero: the suffix ceiling is at most $x_i+c_i+e\le y_i+e$ in expectation, and the pre-change baseline is $y_i$. Thus $y\in A_c$ with strict improvement in $i$, impossible on $S_*$.

In the second case $y\in A_0$. Adjoining $y$ to $Y=C(A_0)$ gives a family admitting exact decompositions into itself, since test 1 used $Y$ children. Thus $y\in Y_s$ on $R$. The normal controller with exact $Y$ subtrees has limiting discrepancy zero almost surely under compliance, proving $\bar a_0^Y(s,y)=0$. This contradicts the strictly positive minimum $r$ on $S_*$. This proves the necessary failure of the tests in both cases.

**Alternative for a target whose action cannot be made predictable.** In this contradiction one may replace any of the split controllers by an independent product $v^j(s)$ at each $s\in R$, with supported play remaining in $R$. Test 2 need only hold for actions outside the support of $v^j_j$, strictly for $j=i$ in the first case, and test 3 for unsupported actions of the other players, all against this new product. For every supported $j$-action $a$ require, with a bounded function $f_j$ on $R$,
$$
       g_j(s,a,v^j_{-j})-y_j\le f_j(s)-\mathbb E_{a,v^j_{-j}} f_j(t).
$$
This substitutes a direct expected bound for (17) in that targeted tree. At each date before the first unsupported move, condition also on the current action of $j$. For a supported choice the rivals retain their prescribed product and the conditional inequality applies. Summing the included increments through the horizon telescopes up to the first unsupported move, costing at most $\max f_j-\min f_j$ in totals. The unsupported date and suffix use the same estimates as before. In the first case strictness at the finitely many unsupported $i$-rows gives a uniform positive improvement up to $c_i$, which suffices for the contradiction. The normal controller continues to implement the original mean $y$.

### A rare action after excessive rewards

The mixed-controller alternative can allow positive excess on supported actions of $j$ if a rival can sometimes move to a sufficiently low continuation. The move can be available only at selected states. There is no bound on the time it takes to visit one.

Fix a target $j$ and a product $v(s)$ on $R$ with supported play remaining in $R$. Abbreviate its expected reward and transition law against a pure $j$-action $a$ by $g_{j,a}$ and $P_a$. Take $0\le l_j\le c_j$, requiring $l_i<c_i$ in the first case for the critical target $i$. On an ordinary first unsupported action of any player use labels in $C$ with expected coordinate for its owner at most its price in $y$. For an unsupported $j$-action also require
$$
         \mathbb E[z_j+\bar a_j^C(t,z)]\le y_j+l_j ,
$$
where $z$ is the assigned label at the actual successor $t$ and expectations use the unmodified rivals. These are the suffix tests used in the preceding proof. At each state of a chosen subset $D\subseteq R$ suppose a player $k\ne j$ has an action outside its support, denoted $d_s$, with a single assignment of labels $z\in C_t$ to its outcomes satisfying
$$
\begin{aligned}
      &\mathbb E_{d_s,v_{-k}} z_k\le y_k,\\
      &\mathbb E_{d_s,a,v_{-\{k,j\}}} z_j\le y_j,\qquad
       \mathbb E_{d_s,a,v_{-\{k,j\}}}[z_j+\bar a_j^C(t,z)]
                     \le y_j+l_j\quad(a\in\operatorname{supp}v_j).
\end{aligned}                                                         \tag{18}
$$
The player $k$ can depend on $s$. Use these labels whenever $d_s$ occurs alone outside the original support. Multiple unsupported actions receive arbitrary labels in $C$.

For $a\in\operatorname{supp}v_j(s)$ define $w(s,a)$ below, and suppose two bounded functions $u,v_0$ on $R$ satisfy
$$
\begin{aligned}
 w(s,a)&=g_{j,a}-y_j+P_a u-u(s),&
 \sum_{a\in\operatorname{supp}v_j(s)} v_j(s)(a)w(s,a)&\le0 &&(s\in R),\\
 g_{j,a}-y_j+P_a v_0-v_0(s)&\le0
       &&& (s\notin D,\ a\in\operatorname{supp}v_j).
\end{aligned}                                                         \tag{19}
$$
The second bias exists exactly when there is no balanced occupation of supported $j$-actions outside $D$ with mean strictly above $y_j$. Indeed a nonnegative infeasibility multiplier for this finite system has equal full state marginals and positive total excess. Normalize to obtain that occupation, and conversely sum the inequalities against any such occupation. The first inequality only tests the prescribed average. For example, from the irreducible occupied flow above one may solve the Poisson equation for the averaged chain and reward, then at each state choose a mode with nonpositive average of $w$. The existence of a solution follows since the unique invariant probability spans the left nullspace of $I-P$ and has mean $y_j$.

**Public rule.** Fix $0<\epsilon<1$ and a small probability $\eta>0$. Start with score $S=0$, running maximum $J=0$ and no pending attempt. Until the first action outside the original product supports, add $w(s,a_j)-\epsilon$ to $S$ after each date and update $J=\max(J,S)$. If the maximum strictly increases while no attempt is pending, mark one pending from the next date. With an attempt pending, wait until a date in $D$. On that date replace the indicated player's marginal by $(1-\eta)v_k+\eta\delta_{d_s}$, independently of the other draws, and clear the pending attempt after that date even if the maximum increased. There is only one pending attempt at a time. Switch on **any** first action outside the original supports, including a prescribed $d_s$, using the assigned child of the actual observation. All these decisions are functions of the public record. In particular $d_s$ is recognizable by the action itself.

**Terminal estimates at every record.** Choose $M\ge1$ bounding $|w|+1$ on supported actions. Under honesty and under any deviation by a player other than $j$, the prescribed $j$-draw until the switch gives the score a conditional mean increment at most $-\epsilon$. Choose $\theta>0$ with $\theta M^2 e^{\theta M}\le\epsilon$. From any record before the switch, write $S_0$ for its inherited score. Conditional iteration of Taylor's inequality gives
$$
 \mathbb E\left[e^{\theta(S_m-S_0)}
                  \mathbf1_{\{\text{still in the controller after }m\}}\right]
                      \le e^{-\theta\epsilon m/2}.
$$
Indeed the $j$-draw is supported, and discarding the paths switching at that date only reduces the exponential expectation. Each new running maximum requires $S_m>S_0$. Thus the expected number of future attempts is at most
$$
               C_\epsilon=1+\sum_{m\ge1} e^{-\theta\epsilon m/2},
$$
including an inherited pending attempt. A prescribed $d_s$ by a compliant player therefore occurs with probability at most $\eta C_\epsilon$. Charge at most $2B\eta C_\epsilon$ to the expected label comparison for these events. A deviating $k$ can itself choose $d_s$ with no such probability bound. Its own price test in (18) applies directly against the prescribed rivals. The ordinary guard applies to its other unsupported actions. A simultaneous exceptional action by another, compliant player is covered by the preceding charge.

Under a $j$-deviation use (18) conditional on each supported $j$-action at an attempt. At its own first unsupported action the ordinary guard against $v_{-j}$ applies, with an extra charge of at most $2B\eta$ for a simultaneous $d_s$. There is at most one such date. Thus stopping at any bounded time, the error from the change of labels is at most $2B\eta C_\epsilon$ for every unilateral upper test and both honest tests. As before, at a switch to a suffix with root error and stopped error at most $e$ add at most $2e$ to these estimates. The proof conditions on the history and the action causing the switch, prior to observing the successor when taking the guard expectation. The same bounds apply from records inside the suffix by its own comparisons.

**Physical estimate for the target.** Under a $j$-deviation each attempted draw switches with probability at least $\eta$, so the expected number of attempts is at most $1/\eta$. For the following sum include dates through the first prescribed $d_s$ if the target is still supported, and exclude the first unsupported $j$-action and all later dates. At an attempted draw, sample a hypothetical base tuple of rivals independently of the attempt coin and use it unless the coin calls for $d_s$. On such a call retain also a hypothetical base reward and successor for that final included date. This coupling is only an expectation calculation. It changes the total by at most $2B$ on the included dates. The score uses just the known state and $j$-action, so it may also be updated on the last included date.

While an attempt is pending outside $D$, the increments
$$
       w(s,a_j)-\epsilon+(v_0-u)(s')-(v_0-u)(s)
$$
have conditional expectation at most $-\epsilon$ under every supported choice of $j$, by (19). Stop these increments at the horizon, entry to $D$ or before the first unsupported $j$-action. This uses the decision to include a date after seeing the $j$-action and before the independent rival draws. The exponential bound used after (16), with an exponent $\theta'>0$ chosen for these bounded increments and drift $\epsilon$, bounds the expected maximum of the score increase over any such interval by
$$
             C'_\epsilon=1/\theta'+2\|v_0-u\|_\infty.
$$
An episode begins with an increase of $J$ when no attempt was pending. Until the following attempt is cleared, its contribution to $J$ is at most $M$ for the initiating date, the maximum increase just estimated for the intervening dates, and $M$ for the attempt date. A final unfinished episode obeys the same upper bound in expectation. All increases belong to these episodes. Summing conditionally at the beginnings of the episodes bounds the expected running maximum from the root by $(2M+C'_\epsilon)(1+1/\eta)$.

The sum of $w$ over the included prefix is therefore at most $\epsilon n+(2M+C'_\epsilon)(1+1/\eta)$ in expectation. Conditioning after the current $j$-action but before the rival draws, this sum in expectation equals the expected physical excess over $y_j$ plus the expected telescoping change in $u$ for the hypothetical base dates. Charge $2\|u\|_\infty$ for the boundary and $2B$ for the changed or excluded switching date. With $K_0$ a common cutoff for the finitely many suffixes, the final expected total is bounded by
$$
 n(y_j+l_j+e+2B\eta+\epsilon)
       +(2M+C'_\epsilon)(1+1/\eta)+2\|u\|_\infty+2B+2BK_0 .          \tag{20}
$$
Here the actual suffix tests use (18) for a supported target action and the ordinary test with the simultaneous-event charge for an unsupported one. In the earlier-menu induction take $l_j=0$ in (20), using the first price comparisons instead of the limiting cost comparisons. Use targeted suffixes for $j$ also at $d_s$. For other triggers use the exact terminal trees. First let $\epsilon$ be small, then choose $\eta$ with $\eta C_\epsilon$ small, then small suffix errors and a sufficiently large physical cutoff. The estimates verify the same targeted requirements as in the change-of-price proof, including the strict improvement when $l_i<c_i$.

## A targeted maximum that every honest selection leaves

Even in a normalized menu generated from the full box, the targeted set $K$ can lose **all** honest mass in one date under **every** exact selection. Consider three players and three states $s,l,t$. Put $L=(0,0,1)$ and $H=(1,1,1)$. At $l$ the reward is $L$ permanently. At $t$ player 3 chooses the common reward zero or one each date and the state stays $t$. At $s$ player 1 chooses Stay or Escape and player 2 chooses $C$ or $A$. Escape pays $L$ and moves to $l$. Stay pays $(1,0,1)$ and remains at $s$ against $C$, moving to $t$ against $A$. Unspecified players have one action.

The ordinary uniform Nash menus have $X^1_l=\{L\}$ and $X^1_t=\{H\}$. Every price in $X^1_s$ satisfies $0\le x_2\le x_1\le1$ by the stage rewards and $x_3=1$ since player 3 can guarantee one. Both $L$ and $H$ belong to $X^1_s$. For $L$ prescribe Escape and $A$, with player 3 choosing zero forever after any entry to $t$ from this start. A deviation by player 1 gains at most one unit in totals. For $H$ prescribe Stay and $A$, with common reward one at $t$.

In any one-stage Nash decomposition into $X^1$, a positive probability of Stay implies a strictly positive price for player 2, by choosing $A$. The output is in $X^1$ by terminal closure, so player 1's price is also positive. Escape gives zero and hence player 1 must Stay surely, forcing both prices to be one. With zero probability of Stay the price is $L$, and player 2 must prescribe $C$ since otherwise Stay would yield player 1 a positive price. Both outputs decompose into these same menus, using the low surviving price after Stay and $C$ at the low start. Thus the [normalized family](uniform-subgame-perfection-terminal-closure.md#removing-terminal-labels-with-no-exact-continuation) is
$$
             Y_s=\{L,H\},\qquad Y_l=\{L\},\qquad Y_t=\{H\}.
$$

Take $0<d<1/2$. From $(s,L)$ in any tree admissible for (1), player 1 can Stay forever. The probability of reaching $t$ by any given date is at most $2d$, since the expected first price is at most $d$ and the price is at least $1-d$ at $t$ and at least $-d$ elsewhere. On every date still at $s$ this policy earns one. Hence $a_1(s,L)\ge1-2d$.

Equality follows by taking $0<d'<d$, prescribing Escape initially and letting player 2 choose $A$ with probability $2d'$. After Escape use label $L$ at $l$. After an initial Stay use the exact low decomposition at every surviving $s$ and constant terminal labels at $l,t$, translating the entire subtree's first coordinate down by $d'$. At $t$ prescribe physical reward zero forever. An initial Stay gives expected first price $2d'-d'=d'$, and all further terminal comparisons are exact. The other players have the exact comparisons at the root as well. Any first-player deviation earns at most $1+(n-1)(1-2d')$ in $n$ dates, since initial Escape yields zero and Stay enters the zero-reward state with probability $2d'$. Send $d'\uparrow d$.

At the other three vertices $a_1\le0$ by the physical upper bound of one at high prices and zero at $l$. Thus $K=\{(s,L)\}$. Every exact selection there sends honest play to $l$ immediately. Player 1's Stay override instead keeps the low vertex with certainty, since at price $L$ the prescribed $C$ must make Stay worth zero. It earns one on every date. This example refutes the implication from a targeted maximum to honest recurrence on that maximum. The game itself satisfies the unrestricted target by using Stay and $A$ at every $s$, common reward one at $t$ and the fixed reward at $l$. The only honest loss relative to $H$ at $s$ is one unit for player 2 on the first date, and no deviation raises its total.

The open step is to rule out simultaneous obstruction for **every** admissible subfamily of a generated menu. The example admits the smaller family retaining only $H$ at $s$. A concrete test on a forced occupation is whether the alternative product and bias inequalities above can always replace a failed change of one mixed marginal when $y\ge x$ in every coordinate. This would leave only occupations with a genuine payoff loss for some player. Shrinking a family can itself raise distortion by restricting the labels of future trees. The deletion argument proves no monotonic decrease of those costs.
