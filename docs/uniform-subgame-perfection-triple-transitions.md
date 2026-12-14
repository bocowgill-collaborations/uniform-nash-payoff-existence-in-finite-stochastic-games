# Opposite negative quotes and changes of an adjacent pair

Use the [positive fifth-only receipt game](uniform-subgame-perfection-positive-reset.md) with $b=1/100000$ and $M=3600$. This note supplies a period-independent exclusion of opposite negative core values in the small-regret limit. Adjacent configurations can change in both directions at triple phases. The estimates below distinguish those transitions and charge one of them to the fifth player's continuation payoff.

Take a sequence of periodic independent products with terminal regret at most $\varepsilon_n\to0$ at every phase. As in the [triple-hazard theorem](uniform-subgame-perfection-triple-hazards.md), shift each product to an arbitrary phase and extract an infinite forward limit of products and honest terminal quotes. All the one-stage comparisons in [the local equations](uniform-subgame-perfection-negative-pairs.md#local-equations) are exact in the limit. In particular, with $f$ the fifth hazard and $P_i$ core rival survival, an active core player has its current value equal to immediate Quit, $Q_i$, and its effective next quote equal to $S_i/P_i$, where $S_i$ is the joining adjustment. An inactive player has quote $B_i+P_i(fb+(1-f)U_i^+)$, where $B_i$ is the unconditional expected core prize when waiting on nonempty rival exit. The superscript $+$ denotes the next phase. The core quotes are bounded below by $-1$ and their sum is positive. The first bound follows by always waiting. The sum bound follows because every absorbing coalition gives the core strictly positive total payoff, uniformly over the table. Each sufficiently accurate periodic profile absorbs almost surely. There are at most three active core players in every limiting phase, and every player's hazard is strictly below one by the period-independent hazard bounds.

## Opposite negative quotes cannot persist in the limit

**Theorem.** In every such forward limit no two opposite core players have strictly negative quotes at any phase. Consequently for every $\theta>0$ there is an $\varepsilon_\theta>0$, independent of the period, such that every periodic profile with all-phase regret at most $\varepsilon_\theta$ has no phase at which two opposite quotes are both at most $-\theta$.

When a phase with an opposite negative pair has at most two active core players, the [opposite-pair argument](uniform-subgame-perfection-negative-pairs.md#opposite-negative-quotes) shows that both quotes stay negative and the product of their negative magnitudes grows by a factor at least $405/403$. That part of the argument uses only the current support and its next quotes.

In a triple, use cyclic order $D,A,B,C$, with $C$ inactive and hazards $d,a,c$ for $D,A,B$. Write $k=3597$ and $\ell=3602$. The immediate Quit values are
$$
Q_D=-31a-26c+kac,\qquad Q_A=9d-31c+\ell dc,\qquad Q_B=9a-26d+kad.
$$
The joining scores are $S_D=-30(a+c)$, $S_A=10d-30c$, and $S_B=10a-30d$. All hazards at a triple are at most $1/21$. Indeed a largest hazard $m$ has an active rival other than its successor. The rival's joining score is at most $-20m$ and its rival survival at most $1-m$. Since its effective next quote is at least $-1$, mixing gives $20m\le1-m$.

Suppose first that $D,B$ are both negative. The next magnitude of $D$ is at least $30(a+c)$, and the current magnitude is at most $31a+26c$. Negativity of $Q_B$ gives $9a<26d$ and therefore $S_B<0$. Its next magnitude is at least
$$
30d-10a\ \ge\ \frac{30}{26}(26d-9a)\ \ge\ \frac{30}{26}|Q_B|.
$$
The product grows by at least $(30/31)(30/26)>405/403$, with both quotes still negative.

Suppose instead that the middle actor $A$ and the inactive player $C$ are both negative. Put $s=d+c$. Nonnegativity of the core sum gives
$$
k a s\ \ge\ 22a+26s,
$$
since $Q_D+Q_B=-22a-26s+k a s$ must be nonnegative. In particular $s\ge22/k$. Since $Q_A<0$, one has $d<(31/9)c$ and hence $c>(9/40)(22/k)>4/(3\ell)$. For this range of $c$,
$$
30c-10d-\frac{30}{31}|Q_A|
=\frac{d}{31}(30\ell c-40)\ge0 .
$$
Thus $A$ remains negative with next magnitude at least $(30/31)|Q_A|$. This rules out the proposed active recovery when its opposite partner is negative.

Write $C_0$ for core survival, $H=1-C_0$, $X$ for the core collision probability, and $z=H-3601X$. The inactive player's raw receipt has the exact form
$$
B_C=5a(1-d)(1-c)-z .
$$
Only a solo partner quit gives a positive receipt in the sum of the inactive player's core prize and the fifth player's prize. Here $X=a s+(1-2a)dc\ge a s$ and $H\le a+s$. Consequently $-z\ge21a+25s$. The inequality for $k a s$ also gives $a s\ge2288/k^2$, by $22a+26s\ge2\sqrt{572a s}$. Therefore
$$
B_C\ \ge\ -z\ \ge\ \frac{21}{22}(22a+26s)\ \ge\ \frac{21}{22}\frac{2288}{k}\ >\ \frac35 .
$$
As $U_C\in[-1,0)$, the next quote
$$
U_C^+=\frac{U_C-B_C-C_0 f b}{C_0(1-f)}
$$
is negative with magnitude at least $(8/5)|U_C|$. This rules out recovery through inactivity. The product grows by at least $(30/31)(8/5)>405/403$.

The same pair would thus stay negative at every future date and grow in product by at least $405/403$ per date. Its magnitudes are bounded by one, a contradiction. If the uniform approximate conclusion failed, start a shifted diagonal limit at phases with fixed opposite labels and both quotes at most $-\theta$. The limiting initial opposite pair violates the exact forward result. $\square$

## Changes of an adjacent pair at triples

Return to a triple $D,A,B$. The first actor $D$ has a strictly negative next quote because $S_D<0$. The theorem forces $U_B^+\ge0$, so $S_B\ge0$ and $a\ge3d$. In particular $Q_B\ge a/3+k ad>0$. The first actor also has a strictly negative current quote, as proved below.

If a negative inactive quote $U_C<0$ becomes nonnegative, the formula for $B_C$ requires
$$
z\ge |U_C|+5a(1-d)(1-c)>0.
$$
More generally, during any interval on which core player $i$ is inactive,
$$
U_i(t)+U_5(t)
=5\Pr(\text{its partner is the sole core quitter at }t)
 + C_t f_t b + C_t(1-f_t)\big(U_i(t+1)+U_5(t+1)\big).
$$
This is an exact recursion for the sum, including at high-collision phases. It gives a lower bound on the continuation magnitude if the sum is negative during inactivity. When $i$ participates in a two-core collision, its raw prize is based on what Wait against one rival would have paid. The displayed recursion in general requires inactivity.

Call $U_i<0,U_{i+1}>b$ a strict adjacent configuration, with the labels taken in directed order. A triple can change such a configuration from $A\to B$ to $D\to A$. If $U_A<0\le U_A^+$, then $d\ge3c$ and
$$
|U_A|\le4c-3\ell c^2\le\frac{4}{3\ell},
\qquad |U_D^+|\ge30(a+c)\ge300c.
$$
A strict change from $A\to B$ to $D\to A$ amplifies the marked negative magnitude by at least $75$.

A triple can also change a strict adjacent configuration from $D\to A$ to $A\to B$. In that case $Q_A>b$ and $U_A^+<0$, so $10d-30c<b$. Substituting $d<3c+b/10$ in $Q_A>b$ gives
$$
c>\frac{4-\ell b/10}{3\ell}>\frac1{3000},\qquad
d>\frac{31c}{9+\ell c}>\frac1{1000}.
$$
Here the bound on $d$ uses $Q_A>0$. With $a\ge3d$, the collision share obeys $X/H\ge ad/(a+d-ad)\ge3d/4>3/4000$. To see the first inequality, varying a single hazard added to a product changes the collision share monotonically. For the original product with exit hazard $H_0$ and collision $X_0$, the derivative's sign is that of $H_0^2-X_0$, which is nonnegative by independence. Also $H\ge a>3/1000$. It follows that
$$
-z=(3601X/H-1)H>\frac1{200}.
$$

In exact forward limits the fifth player's quotes lie in $[0,1]$. A positive fifth hazard requires $U_5^+=0$, so at the forward change just described the fifth waits, and $U_5^+-U_5\ge -z>1/200$. More generally the fifth quote $F_t=U_5(t)$ satisfies $F_t=z_t+C_t F_{t+1}$, since $f_t F_{t+1}=0$ at every phase. Put $L_{s,t}=\prod_{u=s}^{t-1}C_u$. For any finite interval $[s,T)$ this yields the survival-weighted estimate
$$
\frac1{200}\sum_{\text{forward changes }t\in[s,T)} L_{s,t}
\ \le\ L_{s,T}F_T-F_s+\sum_{\substack{s\le t<T\\ z_t>0}}L_{s,t}z_t
\ \le\ L_{s,T}+\sum_{\substack{s\le t<T\\ z_t>0}}L_{s,t}H_t .
$$
The first inequality keeps positive and negative contributions separate in the iterated recursion, and the second uses $F\in[0,1]$. At a contracting repeated block the terminal contribution vanishes over successive copies. This is a bound on the weighted mass of forward changes. It still allows recurring costly changes if intervening phases supply sufficient positive fifth exit receipts.

There is a finite-regret version with no dependence on the block length. For a periodic profile with all-phase terminal regret at most $\varepsilon$, let $D_t$ be the best-deviation value of the fifth player, $G_t=(D_t)_+$, and $e_t=D_t-U_5(t)$. Put $L^{\rm hon}_{s,t}=\prod_{u=s}^{t-1}(1-f_u)C_u$. The Bellman loss decomposition gives
$$
\sum_{t=s}^{T-1}L^{\rm hon}_{s,t}C_t
\big(f_t(D_{t+1})_++(1-f_t)(D_{t+1})_-\big)
=e_s-L^{\rm hon}_{s,T}e_T\le\varepsilon.
$$
This controls the accumulated loss from fifth-only exits under honest survival. For core-only survival, the [collision bound proof](uniform-subgame-perfection-positive-reset.md#the-collision-bound-for-growing-periods) gives $G_t=z_t+C_tG_{t+1}+(D_t)_-$ and $(D_t)_-\le6(3601)\varepsilon H_t/d_0$, where $d_0>0$ is its uniform lower bound on $(1-f_t)C_t$. The latter error is proportional to the core exit hazard, so $\sum_{t=s}^{T-1} L_{s,t}(D_t)_-\le6(3601)\varepsilon/d_0$, even in growing blocks. If $|G_T-G_s|\le\Delta$, then for any $\beta>0$ the block must satisfy
$$
\sum_{\substack{s\le t<T\\z_t>0}}L_{s,t} z_t
\ \ge\ (1-L_{s,T})G_s+\beta\sum_{\substack{s\le t<T\\ z_t\le-\beta}}L_{s,t}
-L_{s,T}\Delta-\frac{6(3601)\varepsilon}{d_0}.
$$
This pays for costly stages and the loss of the entering fifth quote on exit. For a marked return with $L_{s,T}\le1/2$, the entering quote costs at least $G_s/2$ and the endpoint error is at most $\Delta/2$. The criterion leaves the supply of positive receipts to be constrained by the core incentive equations.

## The first actor of a triple has a negative current quote

Suppose $Q_D\ge0$ at a triple $D,A,B$. Then $kac\ge31a+26c$, so $ac\ge3224/k^2$ by the arithmetic-geometric mean inequality. Write $\kappa=1/3601$. The weighted budget gives $X\le\kappa$ and hence $ac\le\kappa$. Using $a\ge3d$ gives
$$
-z\ge 3601ac-(a+c+d)\ge(89/3)a+25c
\ge \frac{2\sqrt{(89/3)25\cdot3224}}{k}>0.85.
$$
The fifth waits at this phase, since $z<0$ and its nonnegative current quote require $F^+>0$. The recurrence $F=z+CF^+$ gives $F^+>0.85$. Applying the same recurrence at the next phase, with $F^{++}\le1$, gives $F^+\le1-3601X^+$ and hence $X^+<q=0.000042$.

The current hazards satisfy $c\ge31/k$, $c<0.026$, and $d<0.001$. The bound on $c$ follows from $(kc-31)\kappa\ge26c^2$ and the fact that $26c^2-k\kappa c+31\kappa$ is positive and increasing for $c\ge0.026$. The bound on $d$ follows from $X=ac+(a+c-2ac)d$, namely
$$
d\le\frac{\kappa-3224/k^2}{2\sqrt{3224}/k-2\kappa}<0.001.
$$
Thus the next phase has negative quotes for $D$ and $A$, with magnitudes $n_D>0.94$ and $0.24<n_A<0.81$. Indeed $n_D\ge30(a+c)\ge60\sqrt{3224}/k$, and $n_A=(30c-10d)/((1-d)(1-c))$ lies between $30(31/k)-0.01$ and $30(0.026)/((1-0.001)(1-0.026))$. The other two quotes are nonnegative by the opposite-pair exclusion.

There are four possible next supports. An empty support gives an immediate Quit value of zero for each player. The singleton must be $B$, since only $B,C$ can have a zero quote and $C$ would give its successor $D$ a strictly positive immediate Quit payoff. A pair must be adjacent with a negative predecessor and a positive successor, so only $A\to B$ is possible. Every triple's last actor has a strictly positive current quote, so the triple can only be $D,A,B$ or $A,B,C$.

- If $B$ is the singleton with hazard $p$, then $n_D\le26p$ by immediate Quit. The partner receipt $4p$ in $D$'s waiting equation increases its negative magnitude above $(30/26)0.94>1$ at the following phase.
- For the pair $A\to B$ with hazards $a',c'$, one has $0.24/31<c'<0.81/31$ by the negative quote of $A$, and $a'<q/c'<0.00543$. The inactive $D$ has $Q_D\ge -31a'-26c'>-0.85$, which is above its quote.
- For the triple $D,A,B$ with hazards $d',a',c'$, the bound $n_A\le31c'$ gives $a'<0.00543$ as in the pair. Then $n_D\le31a'+26c'$ gives $c'>31/k$. Consequently $Q_D\ge-26c'$, forcing $c'>0.94/26$. The middle quote is at most $9q/c'-31c'+\ell q<-0.81$.
- For the triple $A,B,C$ with hazards $x,y,w$, the inactive player $D$ has $Q_D\ge-31x-26y$. The joining adjustments are additive. On multiple rival quits the waiting baseline $3600$ exceeds the sum of the sole-rival baselines, which is at most $4$. Thus $31x+26y>0.94$. If $x\ge0.94/57$, then $y,w<0.00255$ by the bound on $X^+$, and $n_A\le31y+26w<0.24$. Otherwise $y>0.94/57$, so $x<0.00255$ and $y>(0.94-31(0.00255))/26$. The lead quote then gives $n_A\ge31y-kq>0.81$.

Each case contradicts an exact one-stage comparison or the lower bound of $-1$ on the core quotes. Thus $Q_D<0$ at every triple in a forward limit. For any fixed lower bound on the three hazards, shifting a vanishing-regret sequence to a triple and extracting a forward limit also makes the negative head quote bounded away from zero. $\square$

## Exact local transitions

The two directions already occur in one-stage games with a timeout after All-Wait. In each row $C$ and the fifth player wait. The other three mix independently.

| $(d,a,c)$ | Current strict adjacent configuration | Strict adjacent configuration at timeout | Collision share $X/H$ |
| --- | --- | --- | --- |
| $(31/200000,1/500,1/20000)$ | $A\to B$ | $D\to A$ | Below $1/3601$ |
| $(149/100000,1/200,1/2000)$ | $D\to A$ | $A\to B$ | Above $1/3601$ |

For each row the timeout gives active core player $i$ the value $S_i/P_i$, gives $C$ the remaining share of the total core value $2$, and gives the fifth player $1$. The timeout vector is a convex combination of the four solo-core-quitter prizes with strictly positive weights. Both actions have the same payoff for each active player, and the other two players weakly prefer Wait. Neither vector in either row has opposite negative quotes. If one realizes the timeout as the specified lottery over solo prizes, the collision probability from the initial phase is $X<1/3601$ in both rows. The forward change can therefore satisfy the survival-weighted collision cap at both endpoints even though its instantaneous share exceeds the cap.

These witnesses refute one-stage invariance of either strict adjacent configuration under the physical-hull and weighted-budget conditions. They do not give a repeatable block. The lottery at timeout is used to check the payoffs and the budget, and its strategic implementation in the original game is outside the claim. [Exact arithmetic and replay](../verification/fc7960/README.md#exact-triple-transition-witnesses)

## A restriction that uses the lengths between changes

An infinite sequence of strict changes in the backward direction cannot have only singleton or pair phases between successive changes. To prove this, after a backward change mark the new head of its strict adjacent configuration. Until the next triple, only that aligned adjacent pair or the singleton opposite the head can act, by the [adjacent argument](uniform-subgame-perfection-negative-pairs.md#persistence-after-an-adjacent-phase) and the absence of opposite negative pairs. Each aligned pair grows the positive successor quote by at least $10/9$ and can reduce the marked negative magnitude by at most the factor $30/31$. Singletons preserve the inequalities and increase both magnitudes.

Every core quote in a forward limit is at most $4+(3600-4)/3601<5$. Before the limit, honest core collisions are a subset of those possible under the coupling with the fifth always waiting, so the [survival-weighted cap](uniform-subgame-perfection-positive-reset.md#the-collision-bound-for-growing-periods) gives this bound. Since the successor starts above $b=10^{-5}$, there are at most $124$ aligned pair phases before the next strict backward change. Indeed $(10/9)^{125}>500000$. Each complete change-plus-interlude increases the marked negative magnitude by a factor at least $75(30/31)^{124}>1$. This contradicts bounded quotes on an infinite succession of such changes. Both inequalities can be checked by cross-multiplying the indicated integer powers.

## Scope

The remaining return problem concerns profiles avoiding opposite negative quotes, with triple phases that need not all be strict changes. A global exclusion or construction must account for neutral triples, the reappearance of a strict adjacent configuration after a low successor quote, and the survival-weighted replenishment of fifth payoff between costly changes. The [marked-triple criterion](uniform-subgame-perfection-triple-hazards.md#a-return-test-with-a-marked-triple) is equivalent to existence for the fixed benchmark. The opposite-pair and backward-interlude obstructions exclude particular kinds of return.
