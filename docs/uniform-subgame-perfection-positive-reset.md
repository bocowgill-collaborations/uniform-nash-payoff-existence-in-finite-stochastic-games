# A positive fifth-only receipt and the collision budget

Use the repaired four-player quitting table in the directed cyclic order, with opposite players paired and common live payoff $-1$. A fifth player has live payoff $1$. If only player 5 quits, each core player receives $b>0$ and player 5 receives zero. Every nonempty core quitting set has core prizes independent of player 5's action. It pays player 5 one when the core set is a singleton and $-M$ otherwise, where $M\ge0$. Each player has Wait and Quit, and any quit ends the game. [Repaired table](../archive/four-player-test.md#the-repaired-table-is-also-positive) · [Strictly preferred solo-price variant](uniform-subgame-perfection-global-selection.md#a-strictly-preferred-solo-price-remains)

Use terminal evaluation, with the absorbing prize on exit and the live payoff on perpetual play. On the one live path, a schedule of independent quit probabilities specifies the full behavioral profile. Call a periodic schedule an $\varepsilon$-equilibrium if terminal regret is at most $\varepsilon$ at every phase against every unilateral behavioral continuation. If FC #7960 holds here, the periodic approximation theorem gives such schedules with regret tending to zero and potentially unbounded periods. [Terminal comparison and periodic approximation](uniform-subgame-perfection-quitting-chains.md#a-periodic-test-for-the-remaining-binary-games) · [FC #7960 target](uniform-subgame-perfection.md)

**Theorem.** For each fixed $b>0$ and $M\ge0$, in any sequence of periodic $\varepsilon$-equilibria with $\varepsilon\to0$, the upper limit of the largest phasewise quit probability of player 5 is at most $1/(1+b)$. There are $d>0$ and $\varepsilon_0>0$ depending on the game such that, for any such profile with $\varepsilon\le\varepsilon_0$, the probability of a core collision when player 5 always Waits is at most $1/(M+1)+6\varepsilon/d$ from every phase. The estimates are independent of the period.

## A bound on fifth-player quitting

Write $p_i(t)$ for each core quit probability and $f_t$ for player 5's quit probability at phase $t$. Extend a periodic profile to all integer indices. Let $U_i(t)$ be the honest terminal value, let $C_t=\prod_{i=1}^4(1-p_i(t))$ be core survival, and let $H_t=1-C_t$. Write $X_t$ for the probability of at least two core quits at $t$. Fix $B\ge1$ bounding absolute core terminal receipts and live rewards, including $b$. The core can secure at least $-1$ by always waiting, so $U_i(t)\ge-1-\varepsilon$ for every core player. In fact a waiting core player receives $-1$ or $4$ from a solo core rival, $3600$ from multiple core rivals, and $b$ from player 5 alone.

Set $P_i(t)=\prod_{j\ne i,\,j\le4}(1-p_j(t))$ and $w_i(t)=f_t b+(1-f_t)U_i(t+1)$. When core player $i$ Waits and all its core rivals Wait, its effective continuation is $w_i(t)$. Its advantage from joining a nonempty core rival set is additive, with $d_{ij}=10$ if $j$ is its cyclic predecessor and $d_{ij}=-30$ otherwise. The difference between the immediate Quit and Wait values, each followed by the profile on survival, is $S_i(t)-P_i(t)w_i(t)$, where $S_i(t)=\sum_{j\ne i}d_{ij}p_j(t)$. In particular, the gain from forcing Wait on this date and following the profile afterwards is
$$
G_i(t)=p_i(t)\big(P_i(t)w_i(t)-S_i(t)\big)\le\varepsilon.
$$
If every $w_i(t)\ge\kappa$ for $0<\kappa\le1$, sum this gain over the four core players. The term $\sum_i p_i(t)P_i(t)$ is the probability of exactly one core quit. The joining term is $\sum_i p_i(t)S_i(t)=\sum_{i<j}(d_{ij}+d_{ji})p_i(t)p_j(t)$. Thus $d_{ij}+d_{ji}\le-20$ and the union bound $X_t\le\sum_{i<j}p_i(t)p_j(t)$ give
$$
4\varepsilon\ge \sum_i G_i(t)
\ge \kappa\Pr(\text{exactly one core quit at }t)+20X_t
\ge \kappa H_t.
$$
Also $P_i(t)\ge1-H_t$ and $S_i(t)\le10H_t$. If $\varepsilon\le\kappa^2/88$, the last display gives $H_t\le\kappa/22$, hence $P_i(t)w_i(t)-S_i(t)\ge \kappa-(\kappa+10)H_t\ge\kappa/2$. Thus each $G_i(t)\ge\kappa p_i(t)/2$.

Suppose $2\kappa\le b$. On a finite interval $[s,r)$ such that $U_i(t+1)\ge\kappa$ for every core $i$ and every $t$ in the interval, all the effective continuations satisfy the same bound. Let $L_t$ be the honest probability of reaching $t$ live from $s$. For core player $i$, let $L_{it}$ be that probability when it plays Wait throughout the interval. Then $L_{it}\ge L_t$ because the actual play reaches a new phase only after unanimous Wait. The gain from this deviation, reverting to the profile at $r$, is exactly $\sum_{t=s}^{r-1}L_{it}G_i(t)$. Indeed at each reached date subtract $U_i(t)$ from the expected exit prize or surviving quote $U_i(t+1)$. The intermediate quotes cancel in expectation, and the final quote is the actual continuation value at reversion. The full deviation bound and the signs just proved give
$$
\frac{\kappa}{2}\sum_{t=s}^{r-1} L_t p_i(t)\le\varepsilon,
\qquad
\sum_{t=s}^{r-1} L_t H_t\le \frac{8\varepsilon}{\kappa}.
$$
The last sum is the probability that some core player quits before or together with player 5 during the interval. Couple honest play with play that suppresses all core quits during the interval and resumes the profile at $r$. The outcomes can differ only on that event. If $U_i(r)\ge2\kappa$ for every core player, the suppressed play gives expected value at least $2\kappa$ because any fifth-only exit pays $b$. Therefore $U_i(s)\ge2\kappa-16B\varepsilon/\kappa$.

For sufficiently small $\varepsilon$, no phase can have every core value at least $2\kappa$. To see this, take such a phase $r$. If an earlier phase has a core value below $\kappa$, take the last such phase $s<r$. The interval estimate applies and contradicts $U_i(s)<\kappa$ when $16B\varepsilon<\kappa^2$. Otherwise, by periodicity, all phases have every core value at least $\kappa$. Applying the interval estimate with arbitrary $r$ and sending $r$ to infinity shows that the honest probability of any core exit is at most $8\varepsilon/\kappa$. Honest play absorbs almost surely because a periodic profile with any positive hazard does so. If all hazards are zero, a core player gains one by quitting immediately, which is impossible for $\varepsilon<1$. Thus $U_5(s)\le8\varepsilon/\kappa$ at every phase.

In the same case the one-stage estimate gives $H_t\le4\varepsilon/\kappa$ at every phase. Independence implies $X_t\le\sum_{i<j}p_i(t)p_j(t)\le6H_t^2$. If player 5 always Waits, sum over dates with core-only survival weights. The sum of the weighted core exit hazards is at most one, so the probability of a core collision is at most $24\varepsilon/\kappa$. Its deviation value is therefore at least $1-24(M+1)\varepsilon/\kappa$, including the possibility of perpetual play. This contradicts $U_5(s)\le8\varepsilon/\kappa$ when $\varepsilon[1+(8+24(M+1))/\kappa]<1$.

For a fixed $\delta>0$, a phase with $f_t\ge 1/(1+b)+\delta$ has $w_i(t)\ge\delta(1+b)-\varepsilon$ for all core players by the bound $U_i(t+1)\ge-1-\varepsilon$. Choose $\kappa=\min\{b/4,\delta(1+b)/8,1\}$. For sufficiently small $\varepsilon$, all $w_i(t)\ge4\kappa$ there, so $H_t\le4\varepsilon/\kappa$. Suppressing core quits for this one date gives $w_i(t)$ and changes the expected payoff by at most $2BH_t$. Thus $U_i(t)\ge2\kappa$ for every core player once $\varepsilon$ is small enough. The preceding contradiction proves the upper-limit bound on $f_t$. In particular, one may take $f_t\le\bar f<1$ for all sufficiently accurate profiles by fixing $\bar f$ strictly between $1/(1+b)$ and one.

## The collision bound for growing periods

For sufficiently small $\varepsilon$, all core quit probabilities also stay uniformly below one. Otherwise take a limiting phase product with some core quitter $j$ acting surely, passing to a subsequence of the bounded continuation quotes as well. The limit is a one-stage Nash product at its effective continuation, since every pure one-stage deviation in the sequence has gain at most $\varepsilon$. Every other core player except $j$'s successor then has no survival and a joining gain at most $-20$, so must Wait. The successor sees $j$ alone and strictly prefers Quit. This leaves $j$ facing the sure quit of its successor, with joining gain $-30$, a contradiction. Fix $\eta>0$ such that all core probabilities are at most $1-\eta$ for small enough $\varepsilon$ and set $d=(1-\bar f)\eta^4>0$. Then $(1-f_t)C_t\ge d$ at every phase.

Write $z_t=H_t-(M+1)X_t$ for player 5's expected exit receipt from core quits at phase $t$, with zero counted if all core players Wait. Its honest value satisfies $U_5(t)=z_t+(1-f_t)C_t U_5(t+1)$. An immediate Quit gives $z_t$, so $U_5(t+1)\ge-\varepsilon/d$ at every phase. Write $D_t$ for its supremum over all terminal deviations. Conditioning on the action now and the next live phase gives
$$
D_t=z_t+C_t\max(0,D_{t+1}),\qquad
(D_t)_+=z_t+C_t(D_{t+1})_++(D_t)_-,
$$
where $(u)_+=\max(u,0)$ and $(u)_-=\max(-u,0)$. The first equality uses that player 5's Quit yields zero if the core Waits and that any core exit makes player 5's action immaterial. For its lower inequality, Wait can be followed by a deviation arbitrarily close to the next phase's supremum. Since $D_t\ge U_5(t)$, its negative part is at most $\varepsilon/d$. Moreover $D_t<0$ implies $z_t<0$, which requires $H_t>1/[6(M+1)]$ by $X_t\le6H_t^2$. Hence $(D_t)_-\le6(M+1)\varepsilon H_t/d$ at every phase.

There is a positive core hazard somewhere in the period. If only player 5 quits with positive probability, its honest payoff is zero and it can earn one by always waiting. If every hazard is zero, a core player gains one by quitting. Both cases violate $\varepsilon<1$. Consequently the core-only survival probability tends to zero, and its survival-weighted hazards sum to one. Iterate the recursion for $(D_t)_+$ from any phase. The bounded terminal remainder vanishes. The sum of the $z_t$ terms is the always-Wait value $W_5$, and the total of the corrections is at most $6(M+1)\varepsilon/d$. Thus
$$
W_5\ge(D_t)_+-6(M+1)\varepsilon/d\ge-6(M+1)\varepsilon/d.
$$
Substituting $W_5=1-(M+1)\Pr(\text{core collision})$ gives the claimed budget. $\square$

## A stationary construction for larger positive receipts

Set $m=M+2$ and suppose $m\ge191$. Use only two adjacent core quitters $A,B$, with $A$ the predecessor of $B$. Let their respective quit probabilities be $a,c$ and let player 5 quit with probability $f$. Set $a=c/(mc-1)$ and let $c$ range from $2/m$ to $4/m$. Then $a+c=mac$, so player 5's core exit contribution is zero. The two active core players' Quit values are $-31c$ and $9a$. Their waiting comparisons with those values are equalities exactly when
$$
f=\frac{c(1-31c)}{(1-c)(b+31c)}
 =\frac{a(1+9a)}{(1-a)(b-9a)}.
$$
Write $U=(m-124)/(m-4)$ and $V=(3m+36)/(3(3m-4))$. At $c=4/m$ the numerators after dividing out $b+31c$ and $b-9a$, respectively, are $cU$ and $cV$. Here $U>V$ because the sign of $U-V$ is the sign of $m^2-192m+272$, positive for $m\ge191$. The first fraction is at least the second at this endpoint if
$$
b\ge b_m=\frac4m\frac{3U+31V}{U-V}.
$$
This condition gives $b>18/m$ since $U\le1$, $V\ge1/3$ and $b_m\ge62/m$. Hence both fractions are continuous on the entire interval. At $c=2/m$ where $a=c$, the first fraction is strictly smaller than the second. There is an equality point with $0<f<1/31$ since $c<1/31$ and the first fraction is strictly smaller than $c/(31c)$.

The two inactive core players have raw waiting contributions $4a-c+(3600-3)ac$ and $4c-a+(3600-3)ac$, both positive because $1\le c/a\le3$. Their respective joining adjustments are $10c-30a\le0$ and $-30(a+c)<0$. Their honest stationary waiting values are positive, so the fifth-only payoff and the surviving quote give a positive continuation term in their Wait comparison. Thus both strictly prefer Wait. Player 5 is indifferent at value zero, and the two active core players satisfy the displayed equalities.

Set $\alpha=\min(a,c,f)>0$. Every unilateral deviation leaves a rival whose probability of quitting each live date is at least $\alpha$. Summing the one-stage inequalities against the actual deviation up to $n$ bounds the expected exit prize plus the surviving quote by the initial quote. The surviving quote has weight at most $(1-\alpha)^n$, so the limit gives the terminal comparison against any continuation. Under honest play and under every deviation the mean exit date is at most $1/\alpha$. If $B_*$ bounds absolute physical and terminal payoffs, the $N$-stage expected average differs from the terminal payoff of any extension of an $N$-stage deviation by at most $2B_*/(\alpha N)$. Use the stationary terminal vector at the live start and permanent payoffs at absorbing starts. Taking $N$ large enough to make twice this correction at most the tolerance gives the payoff and regret bounds, including after every feasible public history.

At $M=3600$ the sufficient threshold is $128951600/5530462173<0.024$. For every fixed $b>0$, the construction applies for all sufficiently large $M$ since $m b_m\to80$.

The exact target at $b=1/100000$ and $M=3600$ remains open. A period-independent regret bound now excludes calendars limited to two core actors per phase. The next test is whether blocks with substantial triple phases can return under the collision budget with vanishing paired-payoff regret. [Core hazard bounds](uniform-subgame-perfection-triple-hazards.md) · [Stationary gap](uniform-subgame-perfection-global-selection.md#a-strictly-preferred-solo-price-remains)
