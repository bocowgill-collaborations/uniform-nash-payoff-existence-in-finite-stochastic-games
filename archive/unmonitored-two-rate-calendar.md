# A sufficient condition for a uniform equilibrium depending only on the state and date

Consider a finite stochastic game with public states and realized actions. For one stationary product $x$ and a discount $a$ (weight on today), denote its honest payoff vector by $V_i^a(x)$ and the optimal discounted payoff of a unilateral behavioral deviation by $B_i^a(x_{-i})$. Both are finite-state vectors. The latter is an ordinary finite Markov decision problem. The same physical product must be used at both discounts in the following test.

**Theorem.** Suppose there exist stationary products and discounts $0<b<a$ along which $a\to0$, $b/a\to0$, and, for each $i$, all four vectors $V_i^a,B_i^a,V_i^b,B_i^b$ converge to the same vector $y_i$. Then $y$ is an ordinary uniform Nash payoff in the original game. At any requested accuracy a profile depending only on the current state and stage number suffices. It needs neither a test for deviations nor a punishment triggered by history.

**Selection.** From a converging sequence, append $b/a$ as an extra coordinate and take a convergent subsequence of all products. All these vectors and their defining constraints are semialgebraic, using the linear honest Bellman equations and finite best-response Bellman inequalities with attainment. Curve selection at the limit, with the fixed $y$ as parameters, gives one semialgebraic branch with the same limits. Use the positive discount $a$ to reparametrize near zero. Thus for some $\eta>0$ we have $b(a)=O(a^{1+\eta})$. Every bounded coordinate of all four vectors on this branch is eventually monotone and has tail variation tending to zero.

**Slow discount for incentives about future states.** Put $M=\max_{i,s,d}|g_i(s,d)|$, fix $1/(1+\eta)<p<1$, and prescribe $x^{a_t}$ at time $t$ with $a_t=(T+t)^{-p}$ and $b_t=b(a_t)$. All player randomizations are independent. Write $V^b_t,B^b_t$ for the vectors for these choices, with the player implicit. The honest $b_t$ Bellman equation implies
$$
 |P_t V^b_t-V^b_t|\le 2M b_t/(1-b_t)
$$
statewise. At any unilateral replacement, the upper Bellman inequality gives
$$
 P_{d,t} B^b_t-B^b_t\le 2M b_t/(1-b_t).
$$
Here $d$ may be chosen separately at each history, by convexity from the pure comparisons. Sum the errors together with $\|V^b_{t+1}-V^b_t\|_\infty$ or $\|B^b_{t+1}-B^b_t\|_\infty$. These sums tend to zero as $T\to\infty$ since $p(1+\eta)>1$ and the remaining variation of each bounded semialgebraic vector vanishes. On any date, therefore, honest $\mathbb E y_i(S_t)$ differs from $y_i(s)$ by $o_T(1)$ and under any unilateral deviation it is at most $y_i(s)+o_T(1)$. All bounds are uniform over dates, states and deviations.

**Fast discount for realized rewards.** For honesty set $Z_t=V^a_t$ and $H_t=(1-a_t)Z_t/a_t$. The Bellman equation gives the exact conditional mean reward at state $s$ as $Z_t(s)+H_t(s)-P_tH_t(s)$. For a unilateral deviation use $Z_t=B^a_t$ and the same formula with the appropriate replacement transition as an upper bound. In either case summing through date $N$ gives the sum of the expected $Z_t(S_t)$, with an additive error of absolute value at most
$$
 \|H_1\|_\infty+\|H_N\|_\infty+
 \sum_{t=1}^{N-1}\|H_{t+1}-H_t\|_\infty=O(1/a_N).
$$
Indeed each $H$ coordinate is eventually monotone as a function of $a$, and bounded up to date $N$ by $M/a_N$. Enlarge $T$ to start inside the common monotonicity interval. Both fast vectors approximate $y_i$ uniformly on the tail. The preceding slow-discount bounds now imply that the honest average is within $o_T(1)+O((T+N)^p/N)$ of $y_i(s)$, with the same upper bound on the deviating payoff minus $y_i(s)$. Choose $T$ for the accuracy first, then one $N_0$ for all $N\ge N_0$. This proves the result against unrestricted history-dependent deviations, including those chosen separately for each horizon.

**Relation to the existing test.** The earlier [two-discount theorem](two-discount-test.md) requires approximate Nash play only at the slow discount $b$ and approximate honest-value equality between $b$ and $2b$. Its resolvent identity gives $\|V^{2b}-V^b\|_\infty\le\|V^a-V^b\|_\infty$ when $2b<a$, so it already proves uniform existence under the hypotheses here. The stronger hypotheses above suffice for the direct state-and-date prescription. The earlier construction uses historical monitoring and allows arbitrary genuinely passive recorders.

**Strict separation.** In the binary Big Match, row can quit against columns $L,R$ for permanent rewards $1,0$, respectively, including the current date. On waiting its live reward is $0,1$, respectively. Column pays the negative of row. A stationary row with quit probability $q$ pays $z=q/[r+(1-r)q]$ against always $L$ and $1-z$ against always $R$ at discount $r$. Fair column equalizes row at $1/2$ and $q=r/(1+r)$ equalizes column at the same value. Thus vanishing regret to both at discount $r$ forces $\min(z,1-z)\ge1/2-o(1)$, so $q/r\to1$. The same $q$ cannot satisfy this simultaneously at $a$ and $b=o(a)$. The earlier two-discount test is exact at each stationary saddle since the fair column keeps the honest discounted reward $1/2$ even when one re-evaluates the same product at $2r$.

In fact no prescription of deterministic date-dependent row hazards alone can give uniform security close to $1/2$ in this game. Write $q_t$ for its quit probability at date $t$ if play is still live and $S_t=\prod_{k\le t}(1-q_k)$. If column chooses $R$ for the first $K$ dates and the left action thereafter, row's limiting expected payoff is $S_K-S_\infty$. Only quits after the switch win, and any infinite-survival path eventually earns zero. This quantity can be made arbitrarily small by delaying the switch. This separates the actual class of implementing strategies as well as the hypotheses of the two tests.

This is a paper proof with independent adversarial reconstruction. No numerical or Lean computation is used.
