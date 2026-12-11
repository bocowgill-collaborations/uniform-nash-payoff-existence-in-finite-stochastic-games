# Two affordable exercise owners at each selector mixture

There is one live state, any finite number of binary exercise owners, and a single strategic player choosing a label from a finite set. All stage and terminal payoffs can depend arbitrarily on the owner actions and label. Exercise by any nonempty coalition absorbs. Use the same public histories and independent behavioral strategies as in [the selector reduction](freezing-a-strategic-prize-selector.md). Write $s_i(y)=r_i^{\{i\}}(y)$ for an owner's solo receipt at label mixture $y$, and $m_i$ for its physical independent-opponents' uniform upper minmax. Define $U(y)=\{i:s_i(y)\ge m_i\}$.

**Theorem.** If $|U(y)|\le2$ at every selector mixture $y$, the game has a uniform Nash payoff. The owners in $U(y)$ can change with $y$. No invariance of their comparisons between singleton outcomes is required. For zero or one owner the finite two-player uniform equilibrium theorem also applies.

### Punishments and an auxiliary fixed point

If $s_i(y)<m_i$, every rival's solo at $y$ and the physical live flow at $y$ pay owner $i$ at least $m_i$. Indeed, constant all-safe opponents with fresh $y$ cap its payoff by $\max(s_i(y),g_i(y))$. One rival exercising at a small constant hazard $p$ with fresh $y$ caps it by $\max(s_i(y),r_i^j(y))+O(p)+O(1/(Np))$ at horizon $N$. This holds against any selective stopping by $i$: a collision on its own first cash date has conditional probability at most $p$, and the number of live dates has mean at most $1/p$. Send $N\to\infty$, then $p\downarrow0$.

There exists a single mixture $y^\dagger$ with both $g_0(y^\dagger)\ge m_0$ and $r_0^j(y^\dagger)\ge m_0$ for each singleton, by the [live-and-singleton matrix value bound](freezing-a-strategic-prize-selector.md#the-selectors-security-calculation). This fact uses the original physical upper minmax of the selector, indexed by 0.

Take positive parameters $\eta,\lambda\to0$. For a fixed stationary $y$ give owner $i$ the artificial live reward $t_i^\eta(y)$, equal to $s_i(y)-1$ for $s_i(y)\ge m_i$, equal to $g_i(y)$ for $s_i(y)\le m_i-\eta$, and interpolated continuously between those two functions on the intermediate strip. For instance use their convex combination with weight $\min(1,\max(0,1+(s_i(y)-m_i)/\eta))$ on $s_i(y)-1$. Let $e$ be the one-date exercise probability of the owners' product and $S=1-e$. Write $B_i(p,y)$ for its probability-weighted nonempty coalition receipts and $F_i(p,y)=B_i(p,y)/e$ when $e>0$. At the candidate product each owner best responds for the normalized discounted criterion with live flow $t_i^\eta(y)$ and all its original terminal rewards. The selector chooses a mixture maximizing
$$
\lambda S\min\{g_0(y),m_0\}+B_0(p,y).
$$
This is an auxiliary fixed point on stationary marginals; its objective uses a cap on the **mean** physical flow. For fixed opposing stationary marginals a binary owner's discounted objective is the ratio $(\lambda S t_i+B_i)/(\lambda S+e)$ as a function of its own exercise marginal, with positive denominator and affine numerator and denominator. Its maximizers form a nonempty closed interval or a point. A pure-action override is among its comparisons. The selector maximizes a continuous concave function of its own marginal. These best-response correspondences have closed graphs and nonempty compact convex values. Kakutani gives a common fixed point. Choose a convergent subsequence of the probabilities and values.

### No exercise, or exercise with positive limiting probability

If $e=0$ at some fixed point, every owner satisfies $s_i(y)<m_i$, since otherwise its artificial live flow is below its cash. Thus $g_i(y)\ge m_i>s_i(y)$ for every owner. The selector cap is attained since $y^\dagger$ attains it, so $g_0(y)\ge m_0$. All waiting with fresh $y$ lifts by the [all-wait monitoring construction](freezing-a-strategic-prize-selector.md#all-wait-branch). Any such point suffices.

If the limit of $e$ is positive, the auxiliary selector cap disappears from its unnormalized comparison as $\lambda\to0$. Its limit mixture maximizes actual conditional terminal payoff. All owner comparison limits score survival at the limiting stationary physical terminal receipts. Two persistent hazards force uniformly bounded mean absorption time against every unilateral deviation. With exactly one positive limiting hazard $p_j$, its owner receives $s_j(y)$ at the limit label $y$. If $s_j(y)<m_j$, along the sequence this owner's artificial live flow equals the true one. Its discounted equilibrium value against the stationary opponents is at least its original discounted upper minmax: all its original receipts and flow against these fixed opponents agree, and a stationary best response solves its one-state discounted control problem. Its discounted upper minmax tends to $m_j$, contradiction. Consequently $j\in U(y)$. Truncate at $K$ consecutive all-wait dates and punish $j$ for refusal at $m_j\le s_j(y)$. Its own current stopping receipt always has mean $s_j(y)$ under fresh independent $y$. Other players reach the cutoff with probability at most $(1-p_j)^K$ under any unilateral deviation. The same terminal Bellman and physical-prefix estimates as in the [absorbing limit proof](three-owners-with-a-strategic-prize-selector.md) give uniform existence.

### The small-exercise case

Suppose $e>0$ tends to zero. Joint exercise conditional on any exercise has probability $O(e)$ by independence. For every $y$ the finite-hazard conditional singleton prices therefore approximate an average under a distribution of singleton identities, with error $O(e)$ and bounded constants independent of $y$. In particular $F_0(p,y^\dagger)\ge m_0-O(e)$. Comparing $y$ to $y^\dagger$ in the selector objective shows
$$ F_0(p,y)\ge F_0(p,y^\dagger)\ge m_0-O(e), $$
since the latter mixture attains the live cap. This comparison survives even if the hazard is much smaller than the discount weight.

If $s_i(y)<m_i$, every rival singleton at $y$ pays that owner at least $m_i$, so $F_i(p,y)\ge s_i(y)-O(e)$. If $s_i(y)\ge m_i$, its immediate cash yields at least $s_i(y)-Ce$ for a uniform $C$. Its artificial live flow is $s_i(y)-1$. Multiplying the discounted response comparison by $\lambda S+e$ gives
$$
e(F_i(p,y)-s_i(y))\ \ge\ -Ce^2+\lambda S(1-Ce).
$$
Thus again $F_i(p,y)\ge s_i(y)-O(e)$ whenever $e$ is sufficiently small. In this argument $y$ denotes the current mixture; hence passage across the affordability boundary creates no inference about which side of the boundary the sequence occupies.

Write $y^*$ for the limit and $\theta$ for the limiting conditional frequencies of solo exercise. For a strictly unaffordable owner at $y^*$ its discounted reward against its fixed opponents is eventually physical and hence at least $m_i-o(1)$. Its immediate cash yields only $s_i(y^*)+o(1)<m_i-o(1)$. It cannot assign positive probability to that action in a stationary optimal response: an interior stationary response makes the immediate cash and one-date wait continuation indifferent, as follows also by the one-state Bellman equation. Thus $\theta$ is supported on $U(y^*)$. The preceding inequalities give
$$
\sum_j\theta_jr_i^j(y^*)\ge s_i(y^*)\quad(\text{every owner}),\qquad
\sum_j\theta_jr_0^j(y^*)\ge m_0 .
$$

If there is one supported owner $j$, its column satisfies every displayed inequality. If two are supported, choose one $j$ whose selector receipt covers $m_0$. Both supported owners' cross-singleton receipts must cover their own solo prices, by their weighted inequalities and the diagonal identities. Every other owner is strictly unaffordable at $y^*$ and thus receives at least $m_i>s_i(y^*)$ on this column. In either case, owner $j$ is affordable, its solo column pays each rival at least its own alternative cash and the selector at least $m_0$.

Use a constant complementary path supported solely on $j$, freezing the labels at $y^*$. The [monitored rare exercise construction](freezing-a-strategic-prize-selector.md#lifting-the-gradual-branch) needs price coverage only for this single used column. Give $j$ rare exercise opportunities, use fresh $y^*$, monitor the selector's payoff-relevant label scores, and append a certain $j$ offer on the low-probability tail. A refusal can be punished at $m_j\le s_j(y^*)$. While $j$ is waiting a rival's cash earns at most its own solo mean plus the small collision hazard times the payoff range. A deviating selector cannot anticipate the independent exercise coin. Thresholds are chosen before the horizon. This implements exactly the column as a uniform payoff, including its selector coordinate, and finishes the last branch.

### The remaining three-owner case

In the same proof without the cardinality assumption, any hard small-hazard limit must have at least three locally affordable owners. In particular the weighted singleton inequalities alone need not put all continuation prices above the selector's floor on a three-phase cycle. Testing those inequalities one owner at a time or using an actual [label-dependent child menu](binary-selector-continuation-menu.md) gives more information. This proof does not assert that every choice of frozen prices transfers. The [finite-horizon exercise family](unanimous-exercise-only-under-uniform-equilibrium.md) exhibits the possible divergence between exact horizon-specific equilibria and any uniform payoff.

This is a paper proof. The discounted upper minmax convergence is the finite-game independent-opponents result in [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38).
