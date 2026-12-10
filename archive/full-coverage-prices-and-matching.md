# Prices at a transversal and a four-date matching game

## Physical steps at individually rational prices

Use the [favorite-component assumptions](favorite-components-need-collisions.md): $f$ is a permutation of the players with at least two cycles, each actor likes only its favorite's singleton, other off-diagonal singleton receipts are strictly negative, and the nonnegative $B$ has spectral radius less than one. Every cross-cycle entrant receives $r_i(\{i,j\})>A_{ij}$. Larger coalition rewards and the live-stage rewards may be arbitrary. Let $m$ be the physical independent upper minmax and $P=\operatorname{conv}\{r(J):J\ne\varnothing\}\cap\{v\ge m\}$.

**Proposition.** For every transversal $S$ containing exactly one member of each cycle and every positive $t_i$, $i\in S$, use the product $p_i=\delta t_i$ on $S$ and zero elsewhere. For all sufficiently small $\delta>0$ there are $v,w\in P$ with $p$ a genuine one-stage Nash profile at continuation $w$ and expected value $v$. In fact one may choose $w$ in the convex hull of actual singleton rewards. Therefore a pointwise ban on all price-feasible steps that can hit every favorite cycle is impossible under these hypotheses.

**Proof.** For active $i$, let $Q_i$ be the payoff from quitting now and $C_i$ the unconditional current absorbing reward from waiting. Let $h_i$ be the hazard of a rival's quit. Choose
$$
 w_i=(Q_i-C_i)/(1-h_i)
 =\delta\sum_{j\in S\setminus\{i\}}t_j[r_i(\{i,j\})-A_{ij}]+O(\delta^2)>0 .
$$
The inactive players' coordinates will be bounded away from zero. The physical singleton table has $A^{-1}\ge0$: its row permutation and positive diagonal scaling give $I-B$, whose inverse is the nonnegative Neumann series. Therefore $L^\top=\mathbf1^\top A^{-1}$ has strictly positive entries. Choose a common $w_k>0$ for the inactive players so that $L^\top w=1$. They exist since every favorite cycle has at least two members and the prescribed active coordinates are $O(\delta)$. Now $A^{-1}w\ge0$ has sum one, as required. Each inactive actor strictly prefers waiting for small $\delta$: the resulting value tends to its positive $w_k$, whereas immediate quitting earns $O(\delta)$. Honest $v$ is a convex average of $w$ and physical receipts.

All $m_i\le0$: a hostile rival attempts alone at a small constant rate, so that immediate quitting yields $o(1)$ and always waiting against the rival earns its strictly negative singleton transfer. Against stationary rivals with positive combined hazard these two comparisons bound any behavioral deviation by their maximum. For an active $i$ in the prescribed trial, using its very opponents as stationary punishers likewise gives $m_i\le \max\{Q_i,C_i/h_i\}=Q_i$. Indeed $Q_i=O(\delta)$ and $C_i/h_i$ converges to a strictly negative weighted mean of cross-cycle singletons, since at least one rival is active. Thus the possibly negative active $v_i=Q_i$ really is individually rational. The inactive $v_i$ are positive. The full transversal has positive probability of joint termination. The proof does not supply an equilibrium continuation that delivers $w$.

## An attempt to eliminate intermediate moves by matching pennies

There are two pairs $A=(A_+,A_-)$ and $B=(B_+,B_-)$. Infinite survival pays each player $-1$. A solo quitter earns zero, its partner earns $K=4$, and both members of the other pair get $-1$. If only one pair is represented and both its members quit, they get zero and the other pair gets $-1$. When both pairs are represented, let $a,b\in\{-1,0,1\}$ be the mean of the signs of the quitters in the respective pairs. Every member of $A$ receives $\alpha a b$ and every member of $B$ receives $-\alpha a b$, with $\alpha=3/4$. In this last case each quitter whose partner also quits pays an additional private cost $c=1/2$. All outcomes are now specified. The two pairs exchange roles under the cyclic relabeling $A_+\to B_+\to A_-\to B_-\to A_+$.

Joining from the missing pair strictly improves on $-1$, even when the occupied pair has both members quitting. The matrix $B$ has spectral radius $2/4<1$. Every sufficiently accurate ordinary equilibrium requires a positive honest probability that both pairs quit at the same date. Indeed if this event had vanishing honest probability, the positive-hazard limiting products in the [empirical moment argument](favorite-all-pairs-necessary.md) would each be confined to one pair. Every active quitter in it has quit payoff zero. Every missing-pair player earns $-1$ on honest exit and at least $-\alpha h$ from an immediate quit at that product of total hazard $h$. A sure limiting exit is impossible, and $w_i\ge h(1-\alpha)/(1-h)>0$ strictly exceeds $v_i$ at each such positive jump. In the product test for its actor's pair all missing-pair coordinates strictly increase. In the test for the other pair an active actor's zero before-value makes the initial product zero. The diffuse-mode contradiction is the one proved in the linked note and applies to this very singleton table. When nonterminal continuations are needed, the actual minmax of each player is $-\alpha$: immediate quitting always guarantees at least $-\alpha$, since $c<\alpha$, while one opposing player of adverse sign can quit for certain and hold the player to at most $-\alpha$.

**No certain quitter at any price.** Suppose some player, by symmetry $A_+$, quits certainly in a Nash step. Let $q$ be $A_-$'s chance of joining, and let $x,y$ be the respective hazards of $B_+,B_-$. Set $\theta=\alpha(1-q)$. The gains in $B$ from joining rather than waiting are $1-\theta-(1+c)y$ and $1+\theta-(1+c)x$. If neither $B$ actor is certain, both are strictly positive: if one is absent the other strictly wants to enter. Their equalities then give $x=(1+\theta)/(1+c)\ge y=(1-\theta)/(1+c)$. Thus $A_-$ strictly prefers waiting: it would lose the favorable solo receipt $K$ when neither $B$ actor quits, eliminate a nonnegative expected matching payoff $\alpha(x-y)$, and pay the private cost when $B$ is represented. Hence $q=0$ and $x=(1+\alpha)/(1+c)>1$, contradiction.

If there is a sure quitter in each pair, designate those two as the anchors and fix their signs. When both backups wait, one team wins. The winning team's backup strictly prefers waiting regardless of the other backup: joining removes a weakly favorable matching payoff and costs $c$. Hence the losing team's backup strictly prefers joining to turn a loss of $\alpha$ into $-c$. Now the losing team's anchor prefers to leave, changing its team from tied to winning and avoiding its private cost. No continuation on unanimous waiting was used in these comparisons.

**No stationary vanishing-regret sequence.** We show first that no stationary product with positive hazard is exactly optimal against all terminal deviations. A product with sure quitting is impossible by the preceding proof (set the continuation to its stationary honest value when needed). If only one team is active, each member of the other team earns $-1$ but can receive at least $-\alpha>-1$ by immediate quitting. Thus both teams must have active actors and all probabilities are less than one.

Use $x,y$ for the $B$ hazards, $z=(1-x)(1-y)$, $H=1-z>0$, $d=x-y$. For a member of $A$ of sign $\sigma$, let $q$ be its partner's hazard. Immediate quitting earns $Q=\alpha\sigma(1-q)d-cqH$. Waiting this date, then receiving $Q$ if all continue, gives
$$
 Kqz-(1-q)H-\alpha\sigma qd+(1-q)zQ .
$$
Subtracting $Q$, the sign of this difference equals the sign of $T(q,z)-\alpha\sigma d$, where
$$
 T(q,z)=\frac{-H+a q+b q^2}{H+2z q-z q^2},\qquad
 a=Kz+(1+c)H-czH,\quad b=czH .
$$
Any active player is mixing, so it must equate the two. In particular its partner must also be active, since $T(0,z)=-1<-\alpha$. All four players mix. At fixed $z$, $T$ increases strictly in $q$. The numerator of its derivative is
$$
 H(a+2z)+2H(b-z)q+z(a+2b)q^2>0,
$$
since $a>0,\ b\ge0$ and $0\le q\le1$. Thus the sign of $A_+$'s hazard minus $A_-$'s is the opposite of the sign of $d$. Applying this to $B$, whose matching payoff reverses sign, gives the same sign as $d$. Hence the two members of each team have equal hazards.

With $d=0$, the numerator $U=-H+aq+bq^2$ vanishes. At fixed $q$ its derivative with respect to $z$ is $1+q(K-1-c)-c q(1-q)(1-2z)>0$. Its derivative in $q$ is positive, and its values at zero and one have opposite signs for $0<z<1$. The root $q$ therefore decreases strictly with $z$, or increases with the other team's common hazard $1-\sqrt z$. Mutually satisfying the same increasing scalar response forces the two team hazards to agree, with common value $p$. Put $u=1-p$. Equating the honest stationary reward and the immediate quit reward gives
$$
 c=\frac{u(1-3u)}{(1-u^2)(1-u^3)} .
$$
For completeness the honest unconditional terminal reward contribution per trial is $p u^2[K u-(1+u)]-c p^2(1-u^2)$, the total hazard is $1-u^4$, and immediate quitting earns $-cp(1-u^2)$. The displayed equality follows by multiplying and cancelling positive factors. A positive right side requires $0<u<1/3$, where it is bounded by $(1/12)/[(8/9)(26/27)]<1/10$. This contradicts $c=1/2$.

For a vanishing-regret sequence with a nonzero limiting hazard product, honest rewards and immediate-quit evaluations are continuous. If more than one player has positive limiting hazard then all always-wait evaluations are continuous as well. Against stationary rivals with positive hazard these two deviations bound all others, giving the excluded exact root. If one hazard alone survives, a member of the other pair earns a limiting $-1$ honestly and at least $-\alpha$ by immediate quit. If all hazards tend to zero, normalize by their sum and take a limiting probability vector $y$ of solo quitters. Honest payoff tends to $Ay$; immediate quit gives a limit zero, so $Ay\ge0$. The positive inverse of the partner matrix forces $y$ strictly positive, and $Ay\ne0$ by invertibility. Waiting forever earns $(Ay)_i/(1-y_i)$ in the limit to player $i$. Its strict improvement at a positive row is impossible. The zero-hazard profile itself is defeated by a solo quit. This proves a positive lower bound on terminal regret for stationary profiles.

## A genuine four-date ordinary equilibrium

The preceding exclusions fail against a rotating schedule. Put the players in the cyclic order $A_+,B_+,A_-,B_-$. In phase $t$, exactly the actors $t,t+1$ have positive quitting probabilities $u,b$, respectively, indexed modulo four. Their joint quit gives the first actor's team $+\alpha$ and the second actor's team $-\alpha$. Write the honest values in this cyclic order from the current actor as $W,L,U,V$; the next-phase values in current coordinates are $V,W,L,U$.

The two active actors' quit receipts are $W=\alpha b,\ L=-\alpha u$. Equalities with their waiting payoffs require
$$
 u=\frac{3b}{1+3b},\qquad V=\frac{7b}{4(1-b)}.
$$
The spectator recursions are
$$
 U=4u(1-b)-(1-u)b+\alpha ub-\alpha u(1-u)(1-b),
$$
$$
 V_{\mathrm{hon}}=-u(1-b)+4(1-u)b-\alpha ub+(1-u)(1-b)U .
$$
With the displayed $u(b)$, $V_{\mathrm{hon}}-7b/[4(1-b)]$ equals $53/1029>0$ at $b=1/4$, and $-5/18<0$ at $b=1/3$. Continuity yields an interior root. Geometric absorption makes the solution of the value recursion the true expected terminal reward.

On this interval $U\ge8/7-1/3-3/8>0$. That spectator's immediate quit earns $-\alpha(1-u)b-cub\le0$. The other spectator's immediate quit earns $\alpha u(1-b)-cub\le(9/4)b(1-b)/(1+3b)$, strictly below $V\ge7b/4$ throughout the interval. The active indifferences and spectator comparisons therefore hold at every phase. Every deviator faces an independent rival attempt of probability at least $\min(u,b)>0$ at each live date. Iterating the one-step comparisons proves terminal optimality against all unilateral behavioral deviations. Bounded live payoffs give a common $O(1/N)$ average-payoff error at every sufficiently large horizon. The calendar is unchanged with $N$, and absorbing starts have their fixed values.

**Failure witness.** Requiring an exit by both teams and precluding any stationary approximate solution or any sure quitter at any continuation does not exclude intermediate simultaneous hazards. Here the previous losing actor becomes the next winning one, and its genuine next-phase reward is exactly its indifference price. The four phases solve all conditional comparisons in the original game. These are paper calculations, with no numerical search.

## A small bonus defeats a published stage-selection condition

In the preceding baseline table the centered payoffs of the participating quitters sum to at most zero at every coalition. More generally, if some $a_i>0$ satisfy $\sum_{i\in J}a_i r_i(J)\le0$ for every nonempty $J$, then at any nonzero product move $\sum_i a_i p_i Q_i\le0$ by linearity of expectation. Some positive-rate quitter earns at most its own solo. This condition therefore verifies the ordinary equilibrium selection premise of Solan and Vieille when live payoffs are strictly below solo. Their Proposition 2.2 asks that, at every continuation in a specified box with at least one coordinate at or below solo, there be an all-wait stage equilibrium or a stage equilibrium with an active quitter earning at most its solo. [Solan and Vieille, *Quitting Games*, Proposition 2.2](https://www.math.tau.ac.il/~eilons/quitting19.pdf#page=6)

Change only the full-coverage payoffs by adding $\gamma=1/100$ to every participating quitter. Spectators receive their old payoffs. The minmax of each player is now $-\alpha+\gamma=-74/100$, by the same immediate-quit guarantee and adverse sure opponent. The needed full-coverage result persists by the same missing-pair argument. Sure quitting at any continuation remains impossible. In the one-anchor calculation the two $B$-joining gains both increase by $\gamma$, so an interior solution still gives $x\ge y$. $A_-$ still strictly prefers waiting because $c>\gamma$. Then $x=(1+\gamma+\alpha)/(1+c)>1$. In the two-anchor comparison the winning backup's cost $c-\gamma>0$ still deters entry and the losing backup still strictly gains. The resulting indifferent team loses its cost and wins strictly if its original anchor leaves.

Take a common continuation $w=-s$ in every coordinate with $s>0$ small. This vector is in the actual individually rational absorbing hull: the all-quit receipt is the constant $-c+\gamma$, and the uniform mixture of the four singleton vectors pays $1/2$ to each. This also places the price in the source's test region after shifting all payoffs by one.

Every product Nash equilibrium of this stage game mixes all four actors. Dominating a missing team is impossible: if a team has no active member, an actor of that team gains by a solo entry when no rival quits ($0>w$), and does strictly better than $-1$ from entering when the other team quits. If a team has an active actor with an absent partner, its wait-minus-quit gain is $zw-(1+\gamma)H-\alpha\sigma d<0$ in team $A$, using $|d|\le H$; the reversed sign in $B$ yields the same strict conclusion. The actor cannot then mix, and a sure action was excluded. The all-wait profile is defeated by a solo quit.

With all four interior, in $A$ the partner's probability satisfies the linear indifference equation
$$
 q=\frac{(1+\gamma)H-zw+\alpha\sigma d}{Kz+(1+c)H-zw}.
$$
This yields opposite-signed differences of the partners' probabilities across the two teams, while the reversed matching sign yields the same-signed differences in $B$. Hence both differences vanish. The right side with $d=0$ decreases strictly with $z$ when $s$ is sufficiently small, being the ratio of affine interpolations between $1+\gamma,1+c$ at $z=0$ and $-w,K-w$ at $z=1$, with $(1+\gamma)/(1+c)>(-w)/(K-w)$. The two teams' common probabilities are then increasing functions of each other through the same map, so all four probabilities equal $p$.

For an explicit price take $s=1/1000$. The symmetric stage equation is $p[2-4p+(5/2)p^2-\gamma(2-p)]=s(1-p)^3$. Its bracket is at least $0.38$, hence $p\le1/380<\gamma/c$. More generally as $s\downarrow0$ all these equilibria satisfy $p\to0$. Otherwise a positive limit would satisfy
$$
 0=K(1-p)^2+(1+c)(2p-p^2)-(1+\gamma)(2-p)
   = 2-4p+\tfrac52p^2-\gamma(2-p).
$$
The quadratic before the $\gamma$-term has minimum $2/5$, so the right side is strictly positive throughout the closed unit interval. At sufficiently small negative $w$, each of the four active quit values is therefore $(2p-p^2)(\gamma-cp)>0$. The published selection condition fails at this particular price for **every** Nash equilibrium of the one-shot game.

The four-date equilibrium survives at this explicit bonus. Following the earlier notation, $W=(\alpha+\gamma)b$, $L=(-\alpha+\gamma)u$, $u=38b/(13+38b)$, and $V_{\rm req}=44b/[25(1-b)]$. The same spectator recursions use the old spectator payoff on the joint exit and the new $L$ at the child. Substitution gives $V_{\rm hon}-V_{\rm req}=463397/8100000$ at $b=1/4$ and $-6155733/22826650$ at $b=1/3$. At an interior root both spectator inequalities remain strict. Indeed throughout the interval $2/5<u\le1/2$, so $U\ge4(2/5)(2/3)-1/3-3/8>\gamma$, and its immediate deviation earns at most $\gamma$. The other spectator's old deviating payoff before the bonus is bounded above by $(9/4)b(1-b)/(1+3b)$, since its modified $u$ is bounded above by the former $3b/(1+3b)$. Adding at most $\gamma$ remains below $7b/4$ throughout this interval. As before the same calendar controls every unilateral response at every sufficiently large horizon.

There is also no stationary vanishing-regret sequence at the specified bonus. In the interior stationary equations the numerator of $T$ becomes
$$
 U_\gamma=-H(1+\gamma H)+(a-\gamma Hz)q+bq^2
$$
because the stationary indifference gain from waiting rather than taking the extra quit bonus is $-\gamma H[1-(1-q)z]$. At $q=0$, $T_\gamma<-1$. Its $q$-derivative remains positive: the original derivative numerator formula substitutes $a'=a-\gamma Hz>0$ for $a$ and $1+\gamma H$ for the factor $1$ multiplying the terms $2zH$ and $-2zHq$. Also $\partial_z U_\gamma=\partial_z U+\gamma[2H-q(1-2z)]>0$ for the stated constants, using the displayed lower bound on $\partial_z U$. The scalar symmetry argument applies again, including $U_\gamma(1,z)=Kz+(c-\gamma)H>0$. With $p=1-u$, the stationary equation changes to
$$
 c-\gamma/p=\frac{u(1-3u)}{(1-u^2)(1-u^3)}.
$$
For $u<1/3$ the left side exceeds $0.48$ and the right side is below $0.1$. For $u\ge1/3$ and $p\ge2\gamma$ the signs are incompatible, with equality of the two sides' zeros impossible. For $p<2\gamma$ we have $u>0.98$ and the magnitude of the negative right side is at least $u(3u-1)/(6p^2)>0.3/p^2$, exceeding $\gamma/p$. The boundary and zero-hazard limits are excluded exactly as in the preceding stationary proof.

Thus even after defeating the stage-selection hypothesis at a genuinely individually rational price, the game has an ordinary uniform Nash payoff. An impossibility argument needs a restriction on actual intertemporal transitions between prices.
