# Choosing cheaper continuations in a live component with L-shaped safe actions

Use the [public-splitting inequality](payoff-specific-public-splitting.md) for a one-live-state component without a safe square. A finite minmax-timeout program has an honest expected payoff vector $v$, a probability $r$ of an artificial bad timeout, and nonnegative unilateral regrets against the physical terminal scoring rule. A bad timeout is paid at the physical upper minmax of the observed state. This probability differs from the physical absorption probability of the preliminary selection.

## The price for selecting a specified menu

Consider a nonempty compact menu $M\subset B\times[0,1]$ of limiting attainable child pairs $(v,r)$, with the affordable safe edges and rectangular box $B$ of the public-splitting theorem. Child programs must actually be available from the state at which they are selected. For $k\ge1$ define
$$
 g_k(z)=\min_{(v,r)\in M}\{r+k\|z-v\|_1\},\qquad
 C_k(w)=\inf_{\text{finite sponsored splits at }w}E[g_k(Z)] .
$$
The splits preserve their sponsor's coordinate and mean, with nominal prices in $B$. The minimum attainable limiting timeout **using this menu after cheap public selection** is $\sup_k C_k(w)$, whenever the supremum is finite and the mean is required to tend to $w$. If it is infinite, no such selection exists. Here cheap selection means vanishing unilateral gain during selection, negligible honest absorption or failure before a child is chosen, and vanishing errors in implementing the chosen children. The minimum concerns limits of sequences of programs.

For necessity, $g_k$ is $k$-Lipschitz, and $C_k$ is slice-convex and $k$-Lipschitz by the same affine transport of the entire tree as in the public-splitting theorem. Extend it from $B$ by coordinate clipping and $k$ times the distance to the box. Apply its Jensen inequality to the vector of actual expected child rewards. On a menu element $C_k(v)\le r$ and, for each fixed $k$, the bounded errors on honestly rare exceptions vanish. Thus every limiting cost at mean $w$ is at least $C_k(w)$ for every $k$.

Conversely $C_k$ is increasing in $k$. If its supremum is finite, choose a finite nearly minimizing split tree for each $k$ and at each leaf a minimizing actual pair. The mean distance between its nominal and selected actual payoffs is $O(1/k)$. The expected selected timeout is at most $C_k(w)+o(1)$. Discard the leaves with distance greater than $k^{-1/2}$; their honest mass is $O(k^{-1/2})$. Treat these as minmax timeouts with public attribution. On the other leaves attach actual child programs with sufficiently small common payoff, timeout and regret errors, possible for the finitely many leaves of each tree. The cost of discarded leaves vanishes and supported sponsor choices respect their nominal comparisons exactly. The proof of the public-splitting theorem bounds every unilateral behavioral deviation, including ones steering toward discarded leaves; any unsupported action during splitting invokes the prescribed physical punishment. The honest root payoff approaches $w$. This proves the stated sharp cost for the specified menu. An attainable child pair can also be realized by a single exact finite program, as in the example below.

## A positive reduction and a failed zero-cost prediction

Two players have actions $0,1,a,b,c,d,e$. The only tuples with zero physical absorption probability are $00,01,10$. These stay live. Live rewards are zero; all absorbing states pay their indicated vectors permanently. The matches $aa,bb,cc$ absorb surely at $(0,0),(1,0),(0,1)$, respectively. At $dd$ physical absorption occurs with probability $1/2$ at $(2,2)$, and at $ee$ with probability $1/2$ at $(1,1)$; otherwise the state stays live. Every other tuple absorbs at zero. The live upper minmax is zero in both coordinates: a rival always choosing 0 prevents every positive payment, and all rewards are nonnegative.

Use five actual one-stage child programs, one for each matched letter. If an intended match fails to absorb, end the program at the live minmax timeout. At each programmed match a unilateral mismatch absorbs at zero, so the programs have zero terminal regret. Their (payoff, timeout) pairs are
$$
 ((0,0),0),\quad ((1,0),0),\quad ((0,1),0),\quad
 ((1,1),1/2),\quad ((1/2,1/2),1/2).
$$
These support the following exact limiting cost for public selection with negligible preliminary absorption and regret:
$$
                       C(x,y)=\tfrac12 xy,\qquad (x,y)\in[0,1]^2.
$$
Indeed the functions $uv$ and $-uv$ are both affine on each slice that fixes a sponsor's coordinate. The two Jensen inequalities thus give $E[Y_1Y_2]=E Y_1\,E Y_2+o(1)$ for the honest expected chosen child payoffs. The payoffs can be scaled to the unit cube for the quantitative bound. Every listed pair has $r\ge Y_1Y_2/2$. Exceptions on physical absorption before selection have vanishing honest probability and bounded payoffs. The limiting timeout is consequently at least $xy/2$.

To attain it, have player 2 choose a Bernoulli-$x$ report while player 1 takes 0, and next have player 1 choose a Bernoulli-$y$ report while player 2 takes 0. The four possible bit vectors specify the first four matched children in the table, with labels chosen so their mean payoffs equal the realized bits. Every honest reporting tuple is safe. Player 2 is indifferent at its reporting date since its eventual expected payoff equals $y$ after either report, and player 1 is indifferent at its reporting date since its own coordinate is already the first reported bit. An unsupported move either gives a zero absorber or is publicly identified at the live successor where it can be held to zero. The joint chance of selecting $dd$ is $xy$. This physical finite program gives the advertised honest means, zero terminal regret and timeout $xy/2$.

At target $(1/2,1/2)$, starting with the actual $ee$ child and instead using this program gives a fixed reduction from $1/2$ to $1/8$. Taking half $bb$ and half $cc$ in an unconstrained convex hull predicts zero, which the lower bound excludes for cheap public selection from this menu. No claim of a genuine positive global minimum follows. In the very same physical game one can try $ee$ once and, on its live failure, play $aa$ instead of timing out. That different program delivers exactly $(1/2,1/2)$ with zero timeout and zero terminal regret. The explicit failure witness identifies the missing option when treating a designed menu as exhaustive.

## What the bound means at a genuine minimum

Let $q_s(\eta)$ be the infimum of honest timeouts over all finite minmax-timeout programs from the physical state $s$ whose maximal unilateral regret is at most $\eta$, with the honest payoff free. Suppose $q_s(\eta)\to q_*>0$ as $\eta\downarrow0$. In a proposed parent from $s$, stop at a public line of its finite tree. Write $p$ for the honest mass of histories on the line that continue from the same physical state $s$. Every such suffix is itself a physical program available from $s$ once its public past is fixed in the strategies. If $R_i$ is the entire parent regret, then the expected sum of suffix regrets over these histories is at most $\sum_i R_i$: each unilateral deviator can follow the prescription up to the line, then choose its individual best response on each such history and comply on the rest. Suffix regrets are nonnegative. All but honest mass $\sum_i R_i/\eta$ of the same-state suffixes have maximal regret at most $\eta$. Consequently
$$
 q_{\rm parent}\ge \max\{0,p-\textstyle\sum_i R_i/\eta\}\,q_s(\eta).
$$
Thus if full regret tends to zero and the parent gains a fixed timeout reduction $c>0$ below $q_*$, a fraction at least $c/q_*-o(1)$ must have ended or reached a different physical state before this handoff. A cheap L-shaped sampler by itself cannot improve the true minimum while passing almost all play to programs starting at the same state. An actual extension must use physically different successor menus, or exploit the payoff and information in a departure as it occurs. Time sharing of rare *physical* pair exits, as analyzed in the [two-rare-moves note](two-rare-moves.md), need not satisfy a cheap-preselection hypothesis at the later state. This is why the menu-specific price cannot be imposed on those exits without a new argument.

The [four-label physical coordination example](coordination-payoff-lotteries.md) also shows how cycles of sponsor-indifferent splits can implement mixtures even when no two primitive labels can be mixed alone. These results concern the selection and timing of actual continuations. They leave the full FC existence assertion open. All calculations above are on paper.
