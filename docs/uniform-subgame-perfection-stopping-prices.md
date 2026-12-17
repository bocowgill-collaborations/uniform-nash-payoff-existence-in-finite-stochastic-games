# Stopping at a continuation price

**Theorem.** The [exact conjecture](uniform-subgame-perfection.md#exact-target) implies a family of finite-state inequalities, even if expected payoffs oscillate at nonroot histories. For each player, the minimum limiting continuation payoff is a fixed point of the upper minmax with an option to stop for that minimum at the actual state. A stronger test lets the opponents use only prescriptions compatible with continuation prices, with different prices at different records ending at the same state. Each finite cover of prices gives a deletion test on a finite graph. Emptying a state by these deletions would refute the unrestricted conjecture.

In the [two-state pause example](uniform-subgame-perfection-terminal-closure.md#a-two-state-game-where-every-finite-iteration-removes-prices) the first stopping test raises the first player's lower bound at the predecessor from zero to one. Every finite physical menu iteration still allows a lower payoff. The graph test also rules out restricting every live history to a small neighborhood of the fifth-only price in the strict quitting benchmark.

## Prices from the same sequence of horizons

Bound absolute stage rewards by $B\ge1$. From a single starting state consider a fixed independent public profile and a sequence $n_l\to\infty$. Require that, at every feasible history $h$, the honest averages and the optimal unilateral averages against that profile converge along this sequence to $u_i(h)$ and $p_i(h)$ respectively, with
$$
 u_i(h)\le p_i(h)\le u_i(h)+q .
$$
The maximum is taken **before** passing to the limit. A witness to the exact conjecture at tolerance $q$ gives such data by diagonal extraction over countably many histories. Subtracting any fixed number of dates from $n_l$ leaves both limits unchanged by bounded rewards, truncation and extension of strategies. Thus at every node, including those off the prescribed path,
$$
 u(h)=\mathbb E_x u(h'),\qquad
 p_i(h)=\max_{a_i}\mathbb E_{a_i,x_{-i}}p_i(h').                  \tag{1}
$$
Here $x$ is the current prescribed product and $h'$ includes the actual joint action and successor. This follows by conditioning and the finite maximum in backward induction.

Let $Y_s$ be all limits of such root vectors $u$ from $s$ as $q\to0$, allowing the profile and common sequence to vary. These compact sets are nonempty everywhere under the exact conjecture, and contain each of its original target vectors at the corresponding state. Closedness follows by a diagonal choice. In any such witnesses the distances of **all** labels $u(h)$ to $Y_{s_h}$ go uniformly to zero as $q\to0$. Otherwise reroot at offending records, take a fixed final state and a converging subsequence of the prices, and obtain an element of that state's menu. Equation (1) gives $Y\subseteq\mathcal N(Y)$ by compactness. The [subsequence transfer](../archive/subsequence-equilibrium-transfer.md) also gives $Y\subseteq X^1$, the ordinary uniform Nash menus. The stopping tests themselves use only (1) and the defining limits.

## The signed clock

Here is the scalar comparison used on the price graphs. It works for a finite set of nodes $c$. At each node a designer chooses a row $r$ from a nonempty compact semialgebraic set, then a responder chooses a member $a$ of a fixed finite list, observing the row. Actions give expected reward $g$ and a successor distribution $P$, continuous semialgebraic in the row. A finite disjoint union of row types is allowed. Actual public observations within a transition may be more detailed than the next node. A stop option can be represented by entering a node with a constant perpetual reward. For a continuous semialgebraic stop price $k(r)$ the discounted stop term is simply $k(r)$, with the current date also receiving that price.

For odds $z>0$ use the normalized equation
$$
 w(z,c)=\min_r\max\left\{k(r),\ \max_a
            \frac{zg(c,r,a)+P(c,r,a)w(z)}{1+z}\right\}.            \tag{2}
$$
Omit the stop term when absent. Assume $|g|,|k|\le B$. The contraction has a unique solution in the payoff box. Its graph is semialgebraic by real quantifier elimination and $m=\lim_{z\downarrow0}w(z)$ exists. The one-variable power estimate gives $\|\partial_z w(z)\|_\infty=O(z^{\nu-1})$ for some $0<\nu<1$. [Power and derivative argument](uniform-subgame-perfection-public-block-clock.md#the-shorter-honest-horizon)

For every $0<\alpha<1$ a minimizing rule bounds every $n$-date expected total from $c$ by $n(m(c)+\alpha)+A_K$. Against any row selection a responding rule guarantees at least $n(m(c)-\alpha)-A_K$. Both rules use the same actions for all horizons. They can be used with arbitrary history dependence on the other side. The lower rule needs only the publicly computable prescription, never the unobserved draws.

For detail, use a minimizing row for the upper bound. For the lower bound take a maximizing response to the indicated row and negate $g,w,m$ and any stopping reward. In both signs every relevant nonstopping row obeys
$$
 Pw-w(c)\le-z(g-w(c)).
$$
The estimates also apply to other differentiable prices with the same power bound and row inequality. Fix $1<p<1/(1-\nu)$, initialize $M=K$ large, and put
$$
 z=M^{-p},\quad W(M,c)=w(z,c)+\frac{M^{1-p}}{p-1},\quad
 u=g-w(z,c)-\alpha/2,\quad M'=\max(K,M-u).
$$
Use the conditional expected reward of the realized response action in the update. For a minimizing prescription against player $i$ this uses only the realized action of $i$ and the prescribed opponents. For a maximizing rule the chosen action is known. The scalar correction changes by at most $zu+O(z/M)$ since reflection only decreases it. The change in the price due to the new parameter is $O(M^{-1-p\nu})=o(z)$. Hence on each such row
$$
 W(M,c)-\mathbb E W(M',c')\ge\alpha z/4 .                        \tag{3}
$$
At a stop freeze the balance, with signed perpetual price $k$ on the resulting branch. The signed stop reward is at most the current signed $w$, so $W$ is still a supermartingale. Use $w=k$ subsequently. By increasing $K$ ensure both $|w-m|\le\alpha/4$ and $|W-m|\le\alpha/4$ in the corresponding sign, and $|W|\le B+1$.

Reflection costs at most $2B+1$ and requires $M<2K$. Put
$$
 L_K=4(2B+1)(2K)^p/\alpha,\qquad F=M+L_K W .
$$
Then $g-w(z,c)\le F-\mathbb E F'+\alpha/2$, by (3) on reflection, by the unreflected update otherwise, and by the stop inequality at retirement. Also $\mathbb E w(z_t,c_t)\le W(M_{\rm start},c_{\rm start})$ at every date. Summing proves the asserted estimates with $A_K=2L_K(B+1)$ and an additional absolute error $M_{\rm start}-K$ for an interior start. The upper bound holds against arbitrary horizon-dependent deviations. This is the [finite-state pause clock](uniform-subgame-perfection-freeze.md#a-comparison-at-changing-successors) with the observed row as an additional control.

## Replacing a stop by a real continuation

Fix one of the profiles and sequences in (1). Suppose at every feasible history we can assign a node and a row in (2), with successor nodes determined by the recorded observations. For player $i$ use the actual prescribed rivals, action list $a_i$, rewards $g_i$, and transition to the assigned child node. Suppose $k(r)\le p_i(h)$. Then
$$
                         m(c_h)\le p_i(h) .                       \tag{4}
$$
Use the **fixed** lower rule until its first stop. At a stop record after $t<n_l$ dates play an optimal response to the actual continuation for the remaining $n_l-t$ dates. For each fixed stop record the remaining average tends to $p_i$ there, so the positive part of the lost average tends to zero. The probability law of stop records before truncation is fixed, of total mass at most one. The loss is bounded by $2B$ on each record, and is zero for records after the horizon. Dominated convergence gives total loss $o(1)$, without a uniform bound on the continuation cutoffs. On the event of never stopping, the comparison already uses the physical stage rewards. The actual optimal average at $h$ is at least the lower rule's guarantee less this loss. Send $l\to\infty$, then $\alpha\downarrow0$. This proves (4).

There is an honest version for any signed vector $\lambda$ of $\ell^1$ norm at most one. Use $\lambda\cdot g$ under the prescribed product, with just one response action besides Stop, and $k(r)\le\lambda\cdot u(h)$. Resume compliance at the stop. The same argument gives $m(c_h)\le\lambda\cdot u(h)$. In particular both signs can be used. All these substitutions use the same subsequence at descendant records.

## A simultaneous lower bound across physical states

Write $M_i(b)$ for the limiting vector of (2) on physical states alone, with all independent rival products available and stop price $b(s)$ at $s$. It is monotone, nonexpansive in sup norm, extensive and idempotent. Indeed at fixed $z$ monotonicity follows by iteration. Raising all stop prices by at most $d$ makes the old solution plus $d$ a supersolution. The solution dominates the stop prices, and replacing those prices by the solution itself leaves it a fixed point. The properties pass to the limit, using nonexpansiveness for idempotence.

If $Y$ is nonempty everywhere, set $b_i(s)=\min_{y\in Y_s}y_i$. Then
$$
                         M_i(b_i)=b_i.                             \tag{5}
$$
For each small $d>0$ all sufficiently accurate witnesses have $p_i(h)\ge b_i(s_h)-d$ everywhere. Use (4) at the price $b_i-d$ with reward bound $B+1$ and pass to limits of root prices. This gives $M_i(b_i-d)\le b_i$. Now use nonexpansiveness and extensivity. More generally, from any lower bounds on the menus we can raise the bounds by applying $M_i$ simultaneously at all states.

For example, at $t$ of the [pause game](uniform-subgame-perfection-terminal-closure.md#a-two-state-game-where-every-finite-iteration-removes-prices) the second player guarantees one and both players always receive the same reward. Use first-player stop prices zero at $s$ and one at $t$. The value at $t$ is one. At $s$ write $w=w(z,s)$ and let $a$ be the probability of the rival's action $A$. The two rows before dividing by $1+z$ are $w+z(1-a)$ and $w+a(1-w)$. The fixed point has $0<w<1$ and satisfies
$$
 zw=\frac{z(1-w)}{z+1-w},\qquad (1-w)^2=zw .
$$
Indeed the two terms are minimized in maximum at their intersection. Thus $M_1(0,1)=(1,1)$. By comparison, the lower endpoints in the physical menus are $1-1/m$ at $s$ for every finite $m\ge1$. This calculation uses a credible successor price even though the ordinary upper minmax is zero.

## A finite graph that also tests the prescribing products

Fix $q>0$. At each physical state give a finite closed box cover for the pairs $(u,p)$ being tested, restricted to $-B\le u_i\le p_i\le B$ and $p_i-u_i\le q$. In the absence of other necessary bounds use a cover of this whole region. A node is a state and one of its boxes. For each node use the following compact semialgebraic row set.

* Pick $(u,p)$ in the node, and one independent product at the state.
* For **every** feasible action and successor pick a child node at that successor and a pair from it. Require (1) for the row and these child pairs.

The response sees only data fixed in advance by the strategy and the record. For an actual profile satisfying (1) we can assign any containing box at each history, consistently using the child's assigned box in its parent's row. The tests permit different incoming edges to specify different points of the same child box.

Remove nodes with no row and rows pointing to removed nodes until stable. On the resulting graph apply (2) separately for each player with $k(r)=p_i$ of the row, and for any finite list of honest directions with $k(r)=\lambda\cdot u$. Delete every row violating
$$
             p_i\ge m_i(c),\qquad \lambda\cdot u\ge m_\lambda(c) . \tag{6}
$$
One may also impose the corresponding inequalities at the assigned child pairs. Repeat the operations any finite number of times. At each round all surviving row sets are compact and semialgebraic. For algebraic game and box data and algebraic directions these are real closed field tests, including the limits of (2) by their quantified definitions. The number of rounds is a free parameter.

By induction the rows and nodes used by **any** actual common-sequence witness at tolerance $q$ survive, by (4) and its honest counterpart. Thus with a full cover, loss of every box at one state gives a positive regret obstruction to unrestricted existence, regardless of support, memory or root target. With a restricted cover this refutes only witnesses whose labels it contains, unless separate necessary bounds justify the restriction. If using asymptotic bounds on $Y$, include a positive neighborhood and take $q$ sufficiently small by the rerooting argument.

For a restricted-cover example, consider the [strict benchmark](uniform-subgame-perfection-safe-degree.md) and require all live honest prices within $q$ of $(b,b,b,b,0)$, with actual prizes in absorbing states. At $q<b/2$, every effective core timeout is at least $b/2$. From (1) each forcing-Wait gain against honest child prices is at most $q$. The [weighted joining inequality](uniform-subgame-perfection-positive-reset.md#a-bound-on-fifth-player-quitting) gives core hazard $H\le8q/b$ in **each admissible row**. The collision probability $X$ satisfies $X\le6H^2\le(48q/b)H$. Against any choice of rows, always waiting by player 5 therefore gives probability at most $48q/b$ of eventual collision, by summing expected hazards up to the first core exit. Every other outcome including survival pays one, up to a bounded exit-date discrepancy. Hence $m_5$ at each live node is at least $1-3601(48q/b)$, by the upper half of the clock estimate or by discounted summation. This contradicts $p_5\le2q$ at small $q$. The actual game has other credible continuations.

## A uniform estimate inside a neighborhood of the prices

There is also a positive result at a sequence of discounts. Here the designer must preserve the terminal comparisons exactly at every step, including those for the players administering a cap. The node space can be infinite. The estimate uses a common sequence of test horizons and allows arbitrarily small changes of all the prices.

Fix **one** profile on all starts with common test horizons and pairs $(u,p)$ as in (1) at error $q$. Let $A_s$ be the closure of its pairs at histories ending at $s$. For $0<R\le1$, use all nodes
$$
    (s,y),\qquad y=(u,p),\qquad \operatorname{dist}_\infty(y,A_s)\le R .
$$
The enlarged pairs may have either sign of $p_i-u_i$, with $|p_i-u_i|\le q+2R$. A row consists of a product and a successor node at the actual state after every feasible observation. Require (1) **exactly** at the given pairs. Every node admits a row. At a member of $A_s$ take a limit of original rows, and at a point within $R$ translate the current pair and every child pair by the same vector of norm at most $R$. These translations preserve (1). One can repeat the construction on all descendants.

Fix $i$. On this space use (2) with stop price $p_i$, physical rewards for $i$ and response actions those of $i$. Use an infimum over admissible rows. The operator is a contraction on bounded functions, with fixed point $w_z$ between $p_i$ and $B+1$. No regularity or derivative estimate for $w_z$ is assumed. On any public history tree, rows within a chosen positive error of the infimum can be picked recursively at the countably many records. The discounted error of a per-row error $\xi$ is at most $(1+z)\xi/z$ by iteration.

**Interior estimate.** There is a sequence $z_k\downarrow0$ such that, simultaneously for every player and every $0\le r<R$,
$$
 \limsup_k\ \sup_{\operatorname{dist}(y,A_s)\le r}
                \big(w_{z_k}(s,y)-p_i\big)\le r .                \tag{7}
$$
In particular at all the original prices the discounted stopping values converge uniformly to the upper prices along the same sequence. The designer may use a different rule for each target. All the resulting rules have the exact martingale and supermartingale comparisons in (1) for every player, hence the same comparisons at bounded stops. Terminal regret measured in $u$ is at most $2(q+2R)$ by using $p$ at both ends.

**Proof.** Write $B'=B+1$. For fixed $z$ let $G_z(t)$ be the supremum on the left at radius $t$, before taking the limit, and abbreviate $Z=w_z-p_i$. Thus $0\le Z\le 2B'$ and $G_z$ is increasing in the weak sense. Fix $r<R$ and $\delta>0$. We show that for each sufficiently small fixed $c>0$, all sufficiently large common test horizons $n$ have $G_{c/n}(r)\le r+\delta$.

Suppose otherwise at such an $n$. Write $z=c/n$. Choose a small $\beta>0$, and divide $[r,r+\min((R-r)/2,\delta/8)]$ into $m$ equal intervals of width $h$, where $m>4B'/\beta$. There are adjacent endpoints $t,t+h$ with
$$
 G_z(t+h)-G_z(t)\le\beta/2.
$$
Choose a node of distance at most $t$ with $Z_0\ge G_z(t)-\beta/2$. Write $G=G_z(t+h)$, so $G-Z_0\le\beta$ and $G>r+\delta$. At every state take in advance a finite $h$-net of $A_s$ consisting of actual records' pairs, possible by density and compactness. From the chosen node copy the entire strategy of a record within $t+h$ of it, translating **all** pairs by the initial difference. The physical game at that state and its rewards are unchanged. Every descendant stays within $t+h$ of its own state's set, including after unilateral changes. Thus $Z\le G$ everywhere on this tree. The finitely many representative records depend on $r,\delta,\beta,R$ and the profile, independently of $n$.

When $Z>0$, take a maximizing physical action in (2) against the copied row. Its normalized value is at least $w_z$ because the stop term is strictly smaller. When $Z=0$, take an action attaining $\mathbb E p_i'=p_i$ by (1). At such a node $\mathbb E w_z'\ge w_z$. Consequently at every date, writing $g$ for conditional expected reward,
$$
 \mathbb E w_z'\ge w_z-2B'z,\qquad
 g\ge w_z+(w_z-\mathbb E w_z')/z-2B'\mathbf1_{\{Z=0\}} .
$$
Because $p_i$ is a supermartingale under this policy,
$$
 \mathbb E Z_l\ge Z_0-2B'c,\quad
 \Pr(Z_l=0)\le(\beta+2B'c)/\delta\quad(0\le l\le n),\qquad
 \mathbb E w_z(s_n,y_n)\le p_i(0)+G .
$$
Average the physical inequality and telescope. The expected average is at least
$$
 p_i(0)+Z_0-2B'c-\beta/c-2B'(\beta+2B'c)/\delta .
$$
The same policy on the representative's real subtree earns at most its original upper price plus $o(1)$ as $n$ runs through the common horizons, uniformly over the finite net. This is at most $p_i(0)+t+h+o(1)$. But $Z_0>r+\delta-\beta$ and $t+h\le r+\delta/8$. Choose first $c$ small compared with $\delta^2/(B')^2$, then $\beta$ small compared with $c\delta$, then $n$ sufficiently large. The estimates contradict one another.

Use finite lists of rational radii in $[0,R)$ including zero, tolerances tending to zero, and all players. Choose $c$ and then a sufficiently large common horizon successively for these lists to obtain a decreasing sequence of odds. Monotonicity in the radius gives (7) by approximation from above. $\square$

### A boundary condition sufficient for the physical bound

Suppose $w_z-p_i\le d$ throughout a collection of nodes closed under the chosen $\xi$-optimal rows. Closure means that the collection contains the assigned successor after **every feasible observation**, even on actions of zero prescribed probability. Use the same odds permanently on this collection. For every unilateral policy the row inequalities give
$$
 \frac1n\mathbb E\sum_{l<n} g_l
 \le p_i(0)+d+\frac{(1+z)\xi}{z}+\frac{2B'}{nz} .                \tag{8}
$$
Indeed the expected pre-action price $p_i$ is at most its initial value and the $w_z$ differences telescope. Together with a normal tree this gives the physical comparison by separation if such closed collections cover the required starting prices to vanishing error and all visited honest labels approach the same menus, with $R,q,d,\xi/z\to0$. For the menus $Y$ the distance condition on visited labels follows from rerooting. Alternatively one can use a simultaneous Hausdorff limit of the closures of the chosen profiles' honest prices. The [common-subsequence construction](uniform-subgame-perfection-terminal-closure.md#only-a-common-subsequence-is-needed-on-the-honest-side) then supplies the normal trees. Labels in the enlarged box can be used with reward bound $B+1$.

The word **closed** matters here. On an abstract graph put target stop price zero everywhere. From a central node paying zero move with probability $\lambda/2$ to each of two permanent nodes paying one, and stay otherwise. A second coordinate of terminal prices can be $0$ at the center and $\pm R$ at the two endpoints, so both coordinates satisfy the exact one-step comparisons with no action choices. The discounted value at the center is $\lambda/(z+\lambda)$, yet every fixed $\lambda>0$ gives long-run physical average one. Vanishing $\lambda/z$ in a family of selected rows does not bound the loss over all horizons. This example tests the inference from a small discounted gap at the starting node alone. It supplies no counterexample to (7) or to the conjecture.

## What selection would still have to prove

The lower test allows the designer to select different rows for different scalar comparisons. In a targeted continuation for player $i$ one still needs honest calibration of terminal labels and credible terminal comparisons for **every** other player. Neighboring boxes can support an apparent return by moving the price a small distance at each visit. Equation (6) by itself gives no summable bound on those changes. The [separation theorem](uniform-subgame-perfection-terminal-closure.md#a-normal-tree-and-one-targeted-tree-per-player) makes precise which simultaneous controls would suffice. The [charged restart proof](uniform-subgame-perfection-charged-restarts.md) supplies them under additional hypotheses by charging a restart to a decrease of the upper price in (3).
