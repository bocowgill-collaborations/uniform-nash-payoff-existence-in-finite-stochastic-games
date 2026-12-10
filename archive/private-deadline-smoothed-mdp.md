# Smoothed deadlines select gain- and bias-optimal actions in a fixed MDP

The exact Cash-date optimum in [the prior counterexample](private-horizon-cashout.md) exploits the last positive stage weight. Replace the uniform evaluation on $1,\ldots,N$ by unnormalized weights $w_t=1$ for $t\le N$ and $w_{N+k}=q^k$ for $k\ge1$, with $L=\lceil\sqrt N\rceil$, $q=L/(L+1)$. The total mass is $N+L$ and total variation distance to the uniform evaluation is $L/(N+L)$. At each residual date let $W_t=\sum_{k\ge t} w_k$, $\lambda_t=w_t/W_t$, and $r_t=w_{t+1}/w_t$. Then $\lambda_t\le\delta=1/(L+1)$, $r_t=1$ for $t<N$, and from $N$ onward the residual evaluation is geometric with current share $\delta$.

**Proposition.** Fix a finite, fully observed MDP with finite actions, bounded stage reward $g(s,a)$ and transition operators $P_a$. There are a threshold $N_0$ and a constant $C$ depending only on the MDP such that, for every $N\ge N_0$, *every* exact optimal policy for the smoothed deadline from a given state has regret at most $C/T$ for the ordinary $T$-stage average, for every positive integer $T$. The alternatives may be arbitrary behavioral policies and the selected optimum may depend on history. In fact every action used with positive probability at every reached history preserves the physical average gain and attains a common bias equality.

## Finite-state gain and bias

At geometric discount $\alpha$ the normalized value is the fixed point of the contraction $z\mapsto\max_a[\alpha g+(1-\alpha)P_a z]$, state by state. A stationary deterministic selector attaining that fixed point exists. For any fixed stationary deterministic policy its value vector is rational in $\alpha$ by the finite linear system and is bounded as $\alpha\downarrow0$. There are finitely many such policies. One is optimal along an infinite sequence of discounts decreasing to zero. Each of its finitely many rational Bellman inequalities then holds throughout a punctured interval at zero, by constancy of the sign sufficiently near zero. Write its bounded rational optimal value as $m+\alpha h+O(\alpha^2)$.

The Bellman inequalities give $P_a m\le m(s)$ for every action at $s$. When equality holds they also give $g(s,a)-m(s)+P_a h\le h(s)$. Both inequalities are equalities at the selected actions. Finiteness allows replacing $h$ by $h'=h+D m$ for a sufficiently large constant $D$ so that $g(s,a)-m(s)+P_a h'\le h'(s)$ at every action, including those with a strict gain drop. This modification preserves all comparisons among gain-preserving actions. Set $H=2\|h'\|_\infty$. For every normalized nonincreasing sequence of stage weights with first mass $\lambda$, its optimal value $V$ satisfies $\|V-m\|_\infty\le H\lambda$. Indeed every policy makes the state gain a supermartingale, and summation by parts bounds the weighted expected bias differences by $2\|h'\|_\infty\lambda$. The selected stationary policy attains the bias equality and makes the state gain a martingale, giving the opposite bound. Finite evaluations use a zero weight after the last date. This also identifies $m$ as the optimal long-run average gain.

## Every selected action

Let $V_t$ be the optimal value at date $t$ for the normalized residual evaluation, and $b_t=(V_t-m)/\lambda_t$. The uniform envelope gives $\|b_t\|_\infty\le H$. At every reached finite history under an exact root optimum, every positive-probability action attains the tail Bellman maximum. Otherwise a deviation on that history gives a strictly positive gain at the root, as the history probability and its residual weight are positive. Conversely the Bellman recursion follows from bounded payoffs and the vanishing tails of the summable weights.

For any maximizing action at state $s$ the recursion gives

$$
 m(s)-P_a m=\lambda_t\,[g(s,a)-P_a m + r_tP_a b_{t+1}-b_t(s)] .
$$

The right side is uniformly $O(\delta)$. The finite set of strictly positive gain drops therefore excludes every such action for all sufficiently large $N$. This exclusion applies to every residual state's maximizers. Before date $N$, $r_t=1$ and the residual recursion reduces to $b_t=F(b_{t+1})$ where

$$
 F(z)(s)=\max_{a:P_a m=m(s)}[g(s,a)-m(s)+P_a z].
$$

The map $F$ is nonexpansive in sup norm and $F(h)=h$, where $h$ is the original unmodified Blackwell bias. Since $V_N=m+\delta h+O(\delta^2)$ by geometricity, $\|b_N-h\|_\infty=O(\delta)$. Nonexpansiveness propagates this bound across the entire flat prefix without a factor $N$. After date $N$ the same residual value repeats and $r_t=1-\delta$. Hence $\|r_t b_{t+1}-h\|_\infty=O(\delta)$ uniformly in $t$. On the finite set of gain-preserving actions, a strictly positive gap in the bias inequality exceeds these approximation errors once $N$ is large enough. A maximizing action therefore satisfies

$$
 P_a m=m(s),\qquad g(s,a)-m(s)=h(s)-P_a h
$$

at every date, regardless of which maximizing actions the policy selects. Telescoping in expectation for any common horizon $T$ gives honest total reward $Tm(s_1)+h(s_1)-\mathbb E h(s_{T+1})$. The preceding uniform envelope gives a $T$-horizon best-reply value at most $m(s_1)+H/T$. Taking $C=H+2\|h\|_\infty$ proves the proposition.

The earlier [single-controller projection result](one-unprotected-projection-audit.md) selects a particular Blackwell-optimal best reply to fixed finite-memory opponents. The statement above treats every optimizing policy for the specified piecewise evaluation of a fixed MDP. If a sequence of strategic rivals varies across horizons or induces unbounded memory, the constants and action gaps of a single fixed MDP are unavailable. This proof does not establish the corresponding multiplayer selection principle. No solver or Lean process was used.
