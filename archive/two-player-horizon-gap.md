# Exact finite-horizon equilibria and the uniform payoff in a two-player quitting game

This ordinary quitting game has a unique uniform equilibrium payoff, $(1,0)$. Every exact equilibrium of every finite Cesàro game pays $(0,0)$, and the expected fraction of stages spent earning the live payoff tends to $1/3$. The same separation holds for discounted evaluations. More generally, every deterministic evaluation with strictly positive weights has the same unique equilibrium behavior and zero payoffs after adjustment of the hazards to the weights.

| Row action | Column continues | Column quits |
|---|---:|---:|
| Continue | $(-1,1)$, live | $(1,0)$, absorbing |
| Quit | $(0,-1)$, absorbing | $(0,0)$, absorbing |

At each live stage the players choose simultaneously with independent private randomization. Any quit makes the displayed reward permanent, starting at that stage. If neither ever quits, the payoff on every stage is $c=(-1,1)$. Each player's own quit pays that player zero whether or not the opponent also quits. In particular, row strictly prefers quitting alone to perpetual continuation.

## All positive evaluations

Let $w_t>0$ on $\{1,\ldots,N\}$ or on $\mathbb N$, with $\sum_t w_t=1$. The objective is the expected weighted sum of stage payoffs. Write $W_t=\sum_{s\ge t}w_s$ and $\theta_t=w_t/W_t$. A live subgame starting at $t$ uses weights $w_s/W_t$. An absorbed subgame always pays its fixed reward.

**Theorem.** In every Nash equilibrium all live subgames in the support of the evaluation are reached with positive probability. In each, both players quit with the unique conditional probability
$$
 p_t=\frac{\theta_t}{1+\theta_t}=\frac{w_t}{W_t+w_t}.
$$
This schedule is an equilibrium. Against either player's schedule, every unilateral behavioral strategy earns the deviator exactly zero from every live subgame. Consequently zero is each player's equilibrium payoff for every such evaluation. Uniqueness concerns behavior at live histories. Pure-plan representations with the same realization probabilities or choices after absorption are immaterial.

**Proof.** The restriction of a root Nash equilibrium to a reached public live subgame is a Nash equilibrium of that subgame. A profitable continuation deviation could otherwise be substituted exactly at its positive-probability history. If players initially sample pure plans independently, conditioning on survival preserves independence since survival is the intersection of one event on each player's plan. Equivalently, use the conditional behavioral hazards at the unique live history of each date.

At any reached date, row quitting surely would force column to quit surely, since column receives 0 from quitting and $-1$ from continuing against row's quit. Row would then strictly prefer continuing, earning 1. If column quits surely, row must continue. Column can then continue for one stage and quit at the next date if one remains. The current live reward gives column the strictly positive normalized gain $\theta_t$, and quitting guarantees zero thereafter. At the final date continuing itself yields 1. Thus neither player quits surely. Both continue jointly with positive probability, so induction reaches every finite date under consideration.

Let $V_i(t)$ be player $i$'s equilibrium payoff conditional on reaching $t$, normalized by $W_t$. It is at least zero since immediate quitting secures zero. Suppose $V_1(t)>0$. Row must continue surely. Against this move column's continuation payoff is at least $\theta_t>0$, so column must also continue surely. For an infinite horizon, or any date before the last,
$$
 V_1(t)=-\theta_t+(1-\theta_t)V_1(t+1),
$$
forcing $V_1(t+1)>0$. On a finite horizon this implication reaches the final date, where both continuing would give row $-1$. On an infinite horizon it makes both players continue forever, again giving row $-1$. Hence $V_1(t)=0$ at every date.

If column's quitting probability were zero at any date, row's payoff from continuing would be $-\theta_t$ since the future equilibrium value is zero. Row would quit surely, which was excluded. If row's quitting probability were zero, column would strictly prefer to continue, forcing the same impossibility. At every date both players therefore mix. Each can quit for zero, so $V_2(t)=0$ as well. Write $p$ for row's and $q$ for column's current quitting probability. Indifference when continuing gives
$$
 q-(1-q)\theta_t=0,\qquad -p+(1-p)\theta_t=0 .
$$
This proves necessity, including at the final date where $\theta_t=1$.

For sufficiency, prescribe those hazards everywhere. Against the prescribed rival, quitting yields zero and continuing also yields zero if a surviving history is assigned continuation value zero. This identity holds for either pure action conditional on the live public history and on a deviator's private information. It therefore holds for every conditional mixture. Iterate the identity with an arbitrary behavioral deviation. If a surviving history after date $m$ is assigned zero, the error from its actual continuation is at most $W_{m+1}/W_t$, since all stage rewards have absolute value at most one. This error vanishes at the endpoint in finite time or tends to zero in infinite time. Thus every unilateral strategy has payoff zero against the schedule in every live subgame. ∎

## How much weight is spent live

Let $T$ be the first quitting date, with $T=\infty$ if both always continue. In an equilibrium for $w$, the expected weight assigned to the live flow is
$$
 L(w)=\sum_t w_t\,\Pr(T>t)
     =\sum_t w_t\prod_{s\le t}(1+\theta_s)^{-2}.
$$
If $\delta=\sup_t w_t$, then
$$
 \frac13-\frac{\delta}{2}\ \le\ L(w)\ \le\ \frac13.
$$
In fact row's zero payoff implies that the expected weight on column-solo absorbing flow equals $L(w)$. Column's zero payoff gives the same identity for row-solo absorbing flow. Together these disjoint flows and live play account for weight $3L(w)$; the remaining weight belongs to joint quitting. For the lower bound, an individual player's survival through $t$ satisfies
$$
 \prod_{s\le t}(1+\theta_s)^{-1}
 \ge\prod_{s\le t}(1-\theta_s)=W_{t+1},
$$
using $W_1=1$, and $W_{N+1}=0$ at a finite endpoint. Hence $L(w)\ge\sum_t w_t W_{t+1}^2$. The difference between the last expression and $\int_0^1 u^2\,du$ is bounded by
$$
\begin{aligned}
 \frac13-\sum_t w_tW_{t+1}^2
 &=\sum_t\left(W_{t+1} w_t^2+\frac{w_t^3}{3}\right)\\
 &\le \delta\left(\sum_t W_{t+1}w_t+\frac13\sum_t w_t^2\right)
 = \delta\left(\frac12-\frac16\sum_t w_t^2\right).
\end{aligned}
$$
Thus any sequence of positive evaluations with maximum weight tending to zero spends asymptotically one third of its weight on live play, even if the weights vary nonmonotonically with the date.

**Finite Cesàro evaluation.** With $n=N-t+1$ stages left, $p_t=1/(n+1)$. Each player independently chooses a planned date uniformly in $\{1,\ldots,N,\infty\}$, where $\infty$ denotes continuing throughout the horizon. Thus for $0\le t\le N$,
$$
 \Pr(T>t)=\left(\frac{N-t+1}{N+1}\right)^2,\qquad
 L_N=\frac{1}{N(N+1)^2}\sum_{j=1}^{N}j^2
     =\frac{2N+1}{6(N+1)} .
$$
Counting the quitting date in physical duration changes its expected normalized value by at most $1/N$. The limit remains $1/3$.

**Discounted evaluation.** With $w_t=\lambda(1-\lambda)^{t-1}$, $0<\lambda<1$, both hazards equal $\lambda/(1+\lambda)$. Summing the survival series gives $L(w)=1/(3+\lambda)$.

**Alternative stage convention.** If the quitting date pays the live reward and absorption starts paying on the next date, then the $N$-stage sum on every path equals $c$ plus the immediate-absorption sum on the first $N-1$ dates. Thus for $N\ge2$ the first $N-1$ stages have exactly the equilibria of the immediate-payoff $(N-1)$-stage game, and the final actions are payoff irrelevant. The equilibrium payoff is $c/N$, the hazards on the payoff-relevant dates are $1/n$ with $n$ original dates left, and the exact expected fraction of dates paying $c$ is
$$
 \frac{1}{N^3}\sum_{j=1}^{N}j^2=\frac{(N+1)(2N+1)}{6N^2}.
$$
For $N=1$ every action profile pays $c$. This convention leaves the limiting payoff and the limiting live fraction unchanged.

## Terminal and uniform equilibrium payoffs

For a fixed infinite profile, the pathwise Cesàro average converges to the absorbing reward on paths that quit and to $c$ on paths that always continue. Call this random vector the terminal payoff. Consider a terminal $\varepsilon$-Nash equilibrium. Write $b,a_1,a_2$ for the probabilities of no absorption, row quitting alone, and column quitting alone. Its terminal payoff vector is
$$
 u_1=a_2-b,\qquad u_2=b-a_1.
$$
Truncate row's planned date at $m$, forcing row to quit then if still live. On every path with a finite honest absorption date, this leaves the outcome unchanged for all sufficiently large $m$. On perpetual continuation it improves row's payoff from $-1$ to 0. Bounded convergence and the regret inequality therefore give $b\le\varepsilon$. Column can guarantee zero by quitting immediately, so $a_1\le b+\varepsilon\le2\varepsilon$. Whenever column's planned date is infinite, either row quits alone or both continue forever. Its probability is therefore at most $3\varepsilon$. Deviating to always continuing gives row 1 if column has a finite date and $-1$ otherwise, for an expected payoff at least $1-6\varepsilon$. Hence
$$
 1-7\varepsilon\le u_1\le1,\qquad -\varepsilon\le u_2\le\varepsilon.
$$

The vector $(1,0)$ is attained by the following pure root Nash equilibrium. Column quits at the first date. Row continues then and quits at every subsequent live date. One can prescribe column to quit also at all subsequent live dates. Row already earns its maximum payoff, 1. A column deviation that continues at the first date encounters row's certain quit at date 2 and earns at most 0 in terminal payoffs. With immediate absorption rewards, the same fixed profile pays $(1,0)$ on every horizon. Its maximal finite-horizon regret is exactly $1/N$: column can gain one live stage and quit at the next date. At $N=1$, continuing once gives this gain directly. Under the alternative stage convention the same profile's payoff tends to $(1,0)$ and the regret is at most $1/N$.

For uniqueness of the uniform payoff, take any candidate target approximated by fixed profiles that satisfy the equilibrium inequalities on all sufficiently long horizons, with error tending to zero. For each fixed profile and each fixed unilateral deviation, bounded convergence passes the inequalities to terminal payoffs. For example, if on all large horizons the honest payoff is within $\eta$ of the target and no deviation exceeds the target by more than $\eta$, the resulting terminal profile is $2\eta$-Nash and its terminal payoff is within $\eta$ of the target. The displayed terminal bounds force the target to equal $(1,0)$. Thus the finite-horizon equilibrium payoff limit $(0,0)$ lies outside the uniform equilibrium payoff set.

There is an additional distinction for exact perfection. An exact terminal subgame-perfect equilibrium would pay row 1 at every live subgame by the same zero-error bounds. Row would have to continue at the first date of every such subgame, since its own quit always pays 0. Column could then continue forever for 1, above its equilibrium value of 0. Consequently the pure terminal root equilibrium uses an off-path punishment and the game has no exact terminal subgame-perfect equilibrium.

## Comparison with primary sources

Sorin's 1986 Theorems 1 and 2 establish disjoint finite-horizon and uniform equilibrium payoff sets in a two-player absorbing game. His matrix on p. 102 has two live entries and only one player can trigger absorption. The present ordinary quitting game has one live entry, so either player can stop it. The payoff sets and exact duration formulas above are derived directly for this table. [Sorin, *Asymptotic Properties of a Non-Zero Sum Stochastic Game*, pp. 101–107](https://perso.imj-prg.fr/sylvain-sorin/wp-content/uploads/sorin-pub/Asymptotic%20Properties%20of%20a%20Non-Zero%20Sum%20Stochastic%20Game.pdf)

Solan and Vieille's Example 1 has live reward $(0,0)$, solo rewards $(1,2),(2,1)$, and joint reward $(1,1)$. The coordinate change $(u_1,u_2)\mapsto(u_1-1,1-u_2)$ produces exactly the four numerical rewards here. It reverses column's preferences. Their game has two pure stationary equilibria and their example concerns symmetric approximate equilibria. The primary-source search located the finite-versus-uniform phenomenon in Sorin and the related numerical table in Solan–Vieille; it did not establish priority for the exact game examined here. [Solan and Vieille, *Quitting Games*, Example 1](https://www.math.tau.ac.il/~eilons/quitting19.pdf)
