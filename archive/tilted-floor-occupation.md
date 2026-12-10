# Statewise minmax bounds under a common occupation measure

Use a finite simultaneous stochastic game with public actions and states. Write $m_j(s)$ for player $j$'s uniform upper minmax against independent rivals. On each infinite public play choose a cluster point $\mu$ of the empirical state-action distributions by a fixed Borel rule invariant under finite prefixes. Put $F_j=g_j\cdot\mu$ and $L_j=m_j\cdot\mu$, evaluating state functions on the state marginal. Write $C=\max_{j,s,a}|g_j(s,a)-m_j(s)|$.

**Joint feasibility after a change of rewards.** For every $\alpha>0$ and $\theta\ge1$ there exists one behavioral profile such that, after every public history ending at $s$,

$$
F_j\ge\limsup_{t\to\infty}m_j(S_t)-\alpha\quad\text{almost surely},
\qquad
\mathbb E L_j\ge m_j(s)-(C+\alpha)/\theta
$$

simultaneously for all $j$. Probabilities and expectations refer to continuation play from the given history.

Indeed, the stage reward $g_j+(\theta-1)m_j$ has uniform upper minmax $\theta m_j$, by the discounted Bellman rescaling in the [normalization proof](occupation-regularity-selection.md). Its expected occupational payoff $H_j=F_j+(\theta-1)L_j$ has the same upper minmax after each history, since it lies between the pathwise lower and upper limits of its own empirical averages. Apply the all-history acceptability theorem to these $H_j$. The conditional honest expectations at subsequent histories are at least $\theta m_j(S_t)-\alpha$ and converge almost surely to $H_j$. Thus $H_j\ge\theta\limsup_t m_j(S_t)-\alpha$. Every empirical cluster point satisfies $L_j\le\limsup_t m_j(S_t)$, which proves the pathwise inequality. At the root of any continuation use $H_j=(F_j-L_j)+\theta L_j$ and $F_j-L_j\le C$. [Flesch and Solan, Theorem 4.4](https://arxiv.org/pdf/2208.12096) · [Neyman, §1.1](https://ratio.huji.ac.il/files/dp295.pdf)

**Increasing affine floors.** Suppose $m_j(s)=a_j w(s)+b_j$ for one real function $w$ and constants $a_j\ge0,b_j$. Then the finite game admits a uniform Nash equilibrium payoff in the sense of issue #7957. Physical rewards and transitions can otherwise depend arbitrarily on the joint action. The case with every $a_j=0$ follows from the [constant-floor theorem](one-exceptional-successor-floor.md).

Take $a_r>0$ and let $L=w\cdot\mu$. Call a cooperative policy feasible if $F_j\ge\limsup_t m_j(S_t)-\alpha$ almost surely for every $j$. In particular $F_j\ge a_j L+b_j-\alpha$. Define $U(s)$ as the supremum of $\mathbb E L$ over feasible policies. The preceding lemma at coordinate $r$ gives $U(s)\ge w(s)-(C+\alpha)/(a_r\theta)$ for every $\theta\ge1$. The feasible set is independent of $\theta$, hence $U(s)\ge w(s)$ exactly. Prefix invariance lets the planner prepend any pure tuple to near-maximizing feasible continuations chosen separately at its successors. Consequently $P_a U(s)\le U(s)$ at every state and pure tuple.

From a prescribed root choose a pure feasible plan whose expectation of $L$ is within $\delta>0$ of $U$. To justify purity, generate the public history-dependent joint choices of a randomized near-maximizer by sampling a pure contingent plan independently of the physical transitions. Fubini gives feasibility for almost every sampled plan, and their scalar expectations average to the original expectation. On the honest path write $W_t=\mathbb E[L\mid H_t]$. Conditional feasibility gives $W_t\le U(S_t)$ and $\mathbb E[F_j\mid H_t]\ge a_j W_t+b_j-\alpha$. The bounded process $Z_t=U(S_t)-W_t$ is a nonnegative supermartingale with $Z_0\le\delta$.

After the first publicly observed mismatch, punish its actor $j$ from the actual successor at upper minmax plus $\alpha$ for payoff $F_j$. At a first mismatch at $s$, for every replacement tuple $a'$ the deviator's expected payoff is bounded by

$$
P_{a'}m_j(s)+\alpha
=a_j P_{a'}w(s)+b_j+\alpha
\le a_j U(s)+b_j+\alpha.
$$

Couple the honest play to an independent deviator's action tape, measuring the first mismatch $T$ before the transition. The honest law conditioned on the pre-action history and tape still gives the displayed conditional honest-payoff bound. On $T=\infty$ the full paths agree. Optional sampling at $T\wedge n$ and nonnegativity imply $\mathbb E[1_{T<\infty}Z_T]\le\delta$. Thus every behavioral deviation has Borel-payoff gain at most $a_j\delta+2\alpha$. The [occupation transfer](borel-occupation-transfer.md) gives the uniform finite-horizon conclusion. Explicitly, take vanishing errors, extract a common convergent subsequence of honest targets over the finitely many states and players, and for each requested precision use one sufficiently late index. Paste the strategies by the public initial state and take the largest of the finite horizon thresholds.

**The mixed-sign restriction.** With both signs of $a_j$ present and none zero, consider the finite one-shot game with rewards $P_a w$ for positive slopes and $-P_a w$ for negative slopes. Its individual upper minmaxs are respectively $w(s)$ and $-w(s)$ by the limiting original Bellman recursion. Every mixed Nash equilibrium therefore has expected $w(s)$ and satisfies $\max_{d_j}P_{d_j,x_{-j}}m_j\le m_j(s)$ for every actor. Such choices keep $w(S_t)$ a bounded martingale. This one-stage statement alone gives no lower estimate on $F_j$ for a policy confined to these products. In the classical binary Big Match the test permits the maximizing player to continue and the minimizing player to mix equally between the columns, earning the physical value $1/2$ for both sides in zero-sum units (the gains are $1/2$ and $-1/2$). The admissible products there also include always playing the right column with the maximizing player continuing, yielding the maximizing player $1$ and the minimizing player $-1$. Thus arbitrary retained products can violate physical acceptability. Whether some retained policy satisfies the required physical bounds in every mixed-sign game needs a separate argument.

There is an exact test for this proposed restriction when there is one live state and each absorbing state pays a fixed vector forever. Write $X$ for the compact set of retained products at the live state. If some $x\in X$ absorbs with probability $p>0$, repeating $x$ absorbs almost surely. Floor preservation then makes the conditional mean absorbing scalar equal to $w(s)$, so all players receive exactly their starting floors in expectation. If every $x\in X$ has zero hazard, the achievable expected occupational payoffs under policies confined to $X$ are exactly $\operatorname{conv}\{g(x):x\in X\}$. Each such policy stays live. The empirical realized rewards minus the empirical conditional expected rewards tend to zero almost surely by the bounded martingale strong law. Hence every selected payoff and its expectation lie in the displayed compact convex hull. Conversely, implement convex coefficients by a deterministic calendar with those limiting frequencies, choosing the indicated mixed products independently at each date. The empirical rewards then converge almost surely to the desired vector. Thus a separating one-live-state game needs zero hazard under every retained product and strict separation of this hull from the orthant above the true floors. In the Big Match the hull meets the orthant.

These are paper derivations. The full issue and the mixed-sign selection criterion remain unresolved here. No Lean build or numerical search was used.
