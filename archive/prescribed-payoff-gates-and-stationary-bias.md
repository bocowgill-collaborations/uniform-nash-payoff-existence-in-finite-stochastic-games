# A necessary test for forcing a prescribed payoff by a game of entry and restart

Consider a finite game that can make an irrevocable call to the [fixed quitting game with an undecidable prescribed-payoff problem](specified-uniform-payoff-undecidability-in-one-quitting-game.md). The gate can have multiple states, controlled restarts, simultaneous actions, and arbitrary bounded rewards. At every call replace the entered game by its always-wait payoff at that start, treated as a permanent prize. Denote the resulting game by $H$. In the application, any added gate actors are inactive after entry and receive fixed rewards there. One can also use separate copies whose always-wait payoffs satisfy the same condition.

Every uniform equilibrium of $H$ lifts to the combined game. Use its strategies until the call and then always wait. In the fixed quitting game the honest live payoff is zero, and each possible unilateral solo quit earns its author zero. Thus every residual horizon after live entry has exactly the stated payoff for an honest player and the same upper bound for a deviator. An absorbing entry state has its prescribed constant reward. Gate actions and observations have the same laws until the call. A different bounded reward on the single entry date costs at most $O(1/N)$. At a start inside the called game use its always-wait equilibrium. This argument allows arbitrary internal recurrence before the irrevocable call. It implies that a gate yielding a counterexample must already yield one after replacing the machine by its unconditional fallback.

The next test applies directly to the contracted game, including recurrent games in which strategic guards may revisit previously tested locations. It is stated for any finite simultaneous stochastic game $H$. All states and actions are public.

## A stationary regret bound and its consequence for every discount

For a stationary independent product $x$, let $P_x$ be its transition matrix, $r_i(x)$ its expected stage reward column, and $G_i(x)$ its vector of limiting expected average rewards. For every player $i$ let $d_i$ range over pure stationary policies, with one feasible action at every state. Define

$$
J=\inf_x\max_{i,s,d_i}\bigl[G_i(d_i,x_{-i})(s)-G_i(x)(s)\bigr].
$$

The number $J$ is nonnegative. With rational game data it is an effectively specifiable real algebraic number. If $J=0$, a uniform Nash payoff exists, witnessed to each accuracy by an independent stationary profile. For $J>0$, at every normalized discount $0<\lambda<1$ and every stationary discounted Nash product $x$, there exist a player $i$ and a profile $y=x$ or $y=(d_i,x_{-i})$ for which every solution of

$$
G_i(y)+h=r_i(y)+P_yh
$$

satisfies $\max_s h(s)-\min_s h(s)\ge J/(2\lambda)$.

**Proof.** For each stochastic matrix $P$, the powers of $P$ are bounded, so its eigenvalue 1 is semisimple. Its Cesàro limit is the projection $\Pi_P$ onto $\ker(I-P)$ along $\operatorname{im}(I-P)$. This follows by averaging each Jordan block. All eigenvalues have modulus at most one and all peripheral Jordan blocks have size one. For $r=r_i(y)$, the equations $Pg=g$ and $g+h=r+Ph$ therefore characterize the unique gain $g=\Pi_P r$ and admit a bias $h$. Under stationary play the expected $N$-average differs from $g(s)$ by at most $\operatorname{span}(h)/N$, by telescoping. The gain equations, the stationary policy simplices, and the infimum condition are first-order over real closed fields. There are finitely many $d_i$, and $J$ is bounded. Real quantifier elimination therefore specifies $J$ algebraically from rational data, including when the infimum is not attained.

Fix $x_{-i}$. The deviator faces a finite Markov decision process. For every $\lambda>0$, contraction of the discounted Bellman operator gives a deterministic optimal stationary policy simultaneously at all states. Select a policy $d^*$ optimal on a sequence $\lambda\downarrow0$, possible because there are finitely many. Its normalized discounted values have an expansion $g+\lambda b+O(\lambda^2)$, from the rational resolvent formula with its bounded removable singularity at zero. Here $g=G_i(d^*,x_{-i})$. Comparing with every deterministic stationary policy along the sequence shows $g(s)=\max_d G_i(d,x_{-i})(s)$. Comparing with the option to use $x_i$ also gives $g\ge G_i(x)$, hence $J\ge0$.

For each available single action $a$, the discounted Bellman inequality, first at order one and then at order $\lambda$ wherever the constant term ties, gives

$$
g(s)\ge P_a g(s),\qquad
g(s)+b(s)\ge r_a(s)+P_a b(s)\quad\text{if }g(s)=P_a g(s).
$$

Here $P_a,r_a$ average over the fixed rivals. Add $M g$ to $b$, choosing $M\ge0$ large enough to obtain the second inequality for all actions. Every strict first inequality has positive slack and there are finitely many. Call the new bias $b'$. Under any history-dependent randomized deviation $g(s_t)$ is a supermartingale. Summing the second inequality yields expected total payoff at most $N g(s)+\operatorname{span}(b')$. The honest telescoping bound above now gives an upper bound on $N$-stage regret equal to the stationary regret at $x$ plus $C(x)/N$, uniform over players, starts and all deviations. If $J=0$, take products with stationary regret tending to zero and extract one convergent subsequence of their bounded gain arrays. For each tolerance choose one product far enough along this subsequence and then a threshold large enough for its own finite $C(x)$. This proves the horizon quantifiers.

Write $V_i^\lambda(y)=\lambda\sum_{t\ge0}(1-\lambda)^tP_y^t r_i(y)$. From $r_i(y)-G_i(y)=(I-P_y)h$ and $P_yG_i(y)=G_i(y)$, discounted telescoping gives

$$
V_i^\lambda(y)-G_i(y)
=\lambda\left[h-\lambda\sum_{t\ge0}(1-\lambda)^tP_y^{t+1}h\right].
$$

Its sup norm is at most $\lambda\operatorname{span}(h)$. Given stationary discounted Nash $x$, choose $i,s,d_i$ realizing its maximum stationary regret, at least $J$. Insert both discounted values into this average payoff difference. Since $V_i^\lambda(d_i,x_{-i})(s)-V_i^\lambda(x)(s)\le0$, at least one of the two discount-to-average differences has absolute value at least $J/2$. The displayed bound proves the claim. Stationary discounted Nash products exist: evaluate the discounted values continuously at the current product, form at each player and state the simplex of actions best responding with those continuation values, and take a Kakutani fixed point. Discounted Bellman optimality at that point covers arbitrary deviations.

## A finite obstruction in the transition graph

Let $x_n\to x$ be stationary Nash products for discounts $\lambda_n\downarrow0$. Suppose each of the matrices $P_{x_n}$ and $P_{(d_i,x_{n,-i})}$, for every pure stationary $d_i$, eventually has the same number of recurrent classes as its own limiting matrix. Then $x$ itself has $N$-stage regret $O(1/N)$. Indeed this count is $\dim\ker(I-P)$. On such a convergent constant-rank sequence, bases of the kernel and image can be selected convergently by a fixed nonzero minor near the limiting matrix. Their concatenation is invertible by semisimplicity. Thus $\Pi_P$ varies continuously and

$$
h=(I-P+\Pi_P)^{-1}(I-\Pi_P)r
$$

stays bounded. The preceding discounted bound shows that the honest and unilateral discounted values converge to the actual gains at the limiting products. Passing the Nash comparisons to the limit gives zero stationary regret at $x$. The finite-horizon decision-process argument applies again.

For a test depending only on supports, draw the positive-transition graph over all pure action tuples, and count its $k$ bottom strongly connected components. Suppose every pure stationary joint policy has exactly $k$ recurrent classes. Every stationary product then has exactly $k$. Each full-graph bottom component is closed for every policy and contains at least one recurrent class. Conversely, inside each recurrent class of a mixed policy select one pure supported tuple at each state. The resulting pure policy has at least one recurrent class inside each of those disjoint sets. This proves the count. Compactness and the preceding result give a stationary uniform Nash profile. The set of stationary products of zero stationary regret is semialgebraic by the gain equations and is nonempty here. For rational data it therefore contains an effectively selectable real algebraic point.

Equivalently the graph test requires that the complement of the bottom components have no nonempty controlled trap, and that no bottom component contain two disjoint nonempty controlled traps. A controlled trap is a set at each of whose states some feasible joint action stays in that set with probability one. Disjoint controlled traps can be preserved by one pure joint policy. Conversely each recurrent class of a pure policy is such a trap. This includes gates that almost surely reach a permanent exit under every joint policy, and recurrent gates with a forced reset state under every policy. The latter can conduct infinitely many strategic tests along one play.

**Implication for the proposed reduction.** If the combined game lacks free uniform payoffs, its contracted gate must have positive $J$. Its discounted Nash products must satisfy the inverse-discount bias bound above. At every stationary discounted Nash limit, the honest matrix or one of the pure unilateral deviation matrices must gain recurrent classes along a subsequence, by upper semicontinuity of nullity. A transient region can become closed, or a recurrent class can split. A rank jump alone is insufficient: in a two-state zero-payoff game a controller can use probability $\lambda$ of moving from the live state to an absorber. Every such policy is discounted optimal, the limit gains a recurrent class, and every payoff is zero. Positive $J$ also only excludes vanishing regret within stationary profiles. History-dependent equilibria remain possible. The missing step in a free-nonexistence reduction is to rule them all out in the contracted gate itself.

These are paper results. No computation of $J$, solver execution, or Lean check is being asserted.
