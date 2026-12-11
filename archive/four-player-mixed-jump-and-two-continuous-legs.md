# A four-player quitting equilibrium with one mixed date and two continuous legs

In a four-player ordinary quitting game write $r(J)$ for the first quitting coalition's permanent payoff, $A^j=r(\{j\})$, and $A_{ij}=A^j_i$. Center each player's receipts at its own singleton prize, so $A_{ii}=0$. Live payoffs may be arbitrary bounded numbers. Strategies use independent private randomization and the publicly observed actions. The proposed order of one period is a simultaneous mixed date for players 1 and 2, then a block of small single-player quitting attempts by 3, then such a block by 4. A finite test below finds all four positive aggregate quitting probabilities at once.

## A sufficient return-map test

Write $c=r(\{1,2\})$. Assume $A_{12},A_{21}<0$, $c_1,c_2\ge0$, $A_{34}<0<A_{43}$, and $A_{14},A_{24}\ge0$. For $i=3,4$ assume $r_i(J\cup\{i\})\le0$ for each nonempty $J\subseteq\{1,2\}$. For probabilities $a,b$ write $t=a+(1-a)b$ and $F_i=aA_{i3}+(1-a)bA_{i4}$. At each point of a compact convex polygon $K\subset[0,1)^2$ containing the origin require $F_i>0$ off the origin for $i=1,2$. Set $x_j\ge0$, for $(i,j)=(1,2),(2,1)$, by
$$
 x_j(c_i p_j-A_{ij})+t c_i p_j=F_i,\qquad p_j=x_j/(1+x_j).
$$
The left side grows continuously from zero to infinity with slope at least $-A_{ij}>0$. This defines continuous odds on $K$, positive away from zero. Put
$$
 D=(1+x_1)(1+x_2),\quad B_i=A_{i1}x_1+A_{i2}x_2+c_i x_1x_2,
 \quad \Phi(a,b)=\left(-B_4/A_{43},\ \frac{B_3/D}{B_3/D-A_{34}}\right).
$$
Assume $B_4<0<B_3$ off the origin. In particular the map is well defined and positive there, with $\Phi(0)=0$.

**Theorem.** Suppose there is a strictly positive vector $u$ such that $\Phi(K)+\delta u\subset K$ for every sufficiently small positive $\delta$. Suppose also that some positive row vector $l$ and $\eta>0$ satisfy
$$
 l\Phi(z)\ge(1+\eta)lz
 \quad\text{on a neighborhood of zero in }K.
$$
Then the game has a uniform Nash equilibrium payoff. These are sufficient coverage conditions on the finite two-dimensional return map. For a differentiable return map it suffices that $lD\Phi(0)z>(1+\eta)lz$ on nonzero rays of the cone of $K$ at zero, by compactness of the normalized rays and the differentiability remainder. A strictly positive derivative matrix with Perron root above one has this property. For rational data and a proposed rational polygon, vector and margin, the coverage inequalities are first-order real formulas. An arbitrary game need not admit this order or pass these tests.

Apply Brouwer to $z\mapsto\Phi(z)+\delta u$ on $K$. The positive linear inequality excludes each perturbed fixed point from a common neighborhood of zero. Along a convergent subsequence as $\delta\downarrow0$ obtain a nonzero fixed point of $\Phi$. All four quitting probabilities $a,b,p_1,p_2$ are then strictly between zero and one.

## Checking the actual game

Let $V$ be the value before the jump, $W$ the value before player 3's leg, and $U$ the value before player 4's leg. Set $V_i=c_i p_j$ for the two jump players, $V_3=B_3/D$ and $V_4=0$. Define $U=bA^4+(1-b)V$, $W=aA^3+(1-a)U$. The second fixed-point equation says $U_3=0$, whence $W_3=0$ as well. Also $U_4=V_4=0$ and $W_4=aA_{43}$. The expected jump receipts for the two passive players are $(B_i+W_i)/D$. For player 3 this is $V_3$ by $W_3=0$, and for 4 it is zero by the first fixed-point equation. Quitting on that date gives these players at most zero, since the solo prize is zero and every payoff from joining the two current actors is nonpositive.

At the jump an active $i$ is indifferent exactly when $V_i=c_i p_j=p_j A_{ij}+(1-p_j)W_i$. Substitution of $W_i=F_i+(1-t)c_i p_j$ gives exactly the displayed equation for $x_j$. In particular $W_i=x_j(c_i-A_{ij})\ge0$. All coordinates of $V,U,W$ are nonnegative. For $i=1,2$, nonnegativity of $U_i$ uses $A_{i4}\ge0$. Player 3's price is zero throughout its own leg and player 4's price is zero throughout its own leg. During each leg, an outsider's price lies on the segment between the two endpoint prices: with remaining aggregate hazard $z$ in a leg owned by $j$, the price is $zA^j+(1-z)V_{\rm end}$. It is nonnegative throughout, even if some $A_{ij}$ are negative.

To construct physical strategies, in each of $k$ dates of leg 3 use independent quit hazard $1-(1-a)^{1/k}$ for player 3 and none for the others. Use $1-(1-b)^{1/k}$ for 4 in its leg. Play the two-player product once at the beginning and repeat the period while live. Honest expected terminal rewards are exactly the displayed prices: the one-period recursions hold and honest survival falls geometrically in the number of periods.

To verify deviations, let $R$ bound the range of each player's receipts including live flows and $h_k$ be the larger of the two individual small hazards. Before absorption assign the process its honest conditional price and after absorption assign the actual prize. Waiting once never increases expected price for a deviator. At the jump the two action comparisons are exact. In an own leg, waiting or quitting gives exactly zero to its owner. In a rival's leg, quitting gives the outsider its solo prize zero unless joined by that rival, of conditional probability at most $h_k$. Its expected payoff is at most $R h_k$ above the nonnegative price. For a mixed deviating action multiply this possible gain by its conditional probability of quitting. The expected sum of these quit probabilities over reached dates is at most one because an actual quit absorbs. At least one of players 1 and 2 is a rival of every deviator. Thus every period starts with rival hazard at least $p_*=\min(p_1,p_2)>0$, including against a deviation that refuses to quit forever. Iterating the price comparisons gives terminal regret at most $R h_k$. Under honesty and every unilateral deviation the expected time to absorption is at most $(1+2k)/p_*$. Average payoffs through any horizon $N$ differ from terminal payoffs by at most $R(1+2k)/(p_*N)$, including a bounded transition-stage convention if $R$ includes it. First choose $k$ at the requested accuracy, then one threshold $N_0$ for all $N\ge N_0$. The same profile handles every absorbing initial state.

## A rational test with a negative entry in every singleton column

Take the singleton matrix and all-continue live payoff
$$
 A=\begin{pmatrix}
 0&-1&-1/100&1\\ -1&0&1&1\\ 1&1&0&-1\\ -1&-1&4&0
 \end{pmatrix},\qquad g=(-1,-1,-1,-1).
$$
The four singleton columns are affinely independent. For example, the first two coordinates of $A^1-A^4,A^2-A^4,A^3-A^4$ are $(-1,-2),(-2,-1),(-101/100,0)$ and their third coordinates are $2,2,1$, giving a nonzero $3$-by-$3$ minor. Set $c=(0,0,1/10,-1/10)$. All other multiple-quitter receipts are zero except the following:

| player | nonzero receipts outside coalition $12$ |
| --- | --- |
| 1 | $r_1(13)=100$, $r_1(14)=11/10$, $r_1(24)=21/20$, $r_1(123)=r_1(134)=r_1(1234)=2$ |
| 2 | $r_2(14)=1$ |
| 3 | $r_3(34)=-101/100$, $r_3(134)=r_3(234)=r_3(1234)=-1$ |
| 4 | $r_4(14)=r_4(24)=-2$ |

Use $K=\{0\le a\le11/20,\ a/2\le b\le3/4\}$. Here $x_1=t$, $x_2=-a/100+(1-a)b$, and $0\le x_1,x_2\le1$ with both positive except at the origin. Put $B=x_1+x_2+x_1x_2/10$. Then $0\le B\le21/10$, $\Phi_a=B/4\le21/40<11/20$, and $\Phi_b=B/(D+B)\le21/31<3/4$. Off zero the ratio $\Phi_b/\Phi_a=4/(D+B)\ge40/61>1/2$. Hence small positive shifts by $\delta(1,1)$ preserve $K$. The derivative at zero has rows $(99/400,1/2)$ and $(99/100,2)$, with positive entries and spectral radius $899/400>1$. The theorem supplies the hybrid equilibrium.

**A large deviation against merging the leg into one date.** At the start of leg 3 player 1 is promised $W_1=x_2$. If player 3 uses its entire quit probability $a$ on that single date, player 1 can join for an expected $100a$. At the fixed point $b/a=4/(D+B)\le4$, so $W_1\le b\le4a$. The conditional gain is at least $96a>0$. Subdivision keeps the honest payoff and removes this gain against all deviations in the limit.

**Two exclusions.** No stationary equilibrium can have just one player using a positive quit probability $q$. If that player is 1, 2, or 3, some outsider gets a strictly negative singleton payoff and can guarantee nonnegativity by quitting immediately. If it is 4, player 3 improves on $-1$ by quitting when $q<100/101$, or player 1 improves on $1$ by quitting when $q>10/11$. These ranges cover $(0,1]$.

Moreover no free choice of off-path continuation $m$ with $m_1,m_2\ge0$ gives a Nash product with certain absorption in the one-date game $G(m)$. In particular this holds for the actual playerwise minmax floors, since players 1 and 2 can guarantee nonnegative terminal payoffs by quitting. Under any sure rival quitter, player 3 strictly prefers to wait: comparing $r_3(J)$ to $r_3(J\cup\{3\})$ for each nonempty rival set gives strict inequality. If 3 is sure, player 1 strictly prefers joining for every possible pair of remaining moves, so 1 is sure and 3 wants to wait. If 4 is sure, 3 waits, 2 strictly prefers waiting given either move by 1, and then 1 joins 4. Against player 1 alone the receipt of 4 from joining is $-2$ instead of $-1$.

If 1 is sure, player 3 waits. Against 1, players 2 and 4 have opposite strict best replies at the four corners: player 2 joins 1 if 4 waits and stays out if 4 joins, whereas 4 joins precisely when 2 joins. Their unique mixed equilibrium is $p_2=10/11$, $p_4=1/2$. In the four outcomes for the rivals, player 1's payoff from waiting instead of quitting has mean at least
$$[10(21/20-1)+1-11/10]/22>0,$$
using $m_1\ge0$ on unanimous waiting after a deviation. If 2 is sure, the same best-reply computation gives $p_1=10/11$, $p_4=1/(1+21/20)$. Player 2's gain from waiting instead is at least
$$[10(1-21/20)+1]/[11(1+21/20)]>0.$$
These cases exhaust the possible sure quitters.

**A different stationary payoff in the example.** An independent reviewer found the stationary profile $p_1=1/2$, $p_4=10/11$, $p_2=p_3=0$. Its per-date masses on $\varnothing,1,4,14$ are $(1,1,10,10)/22$, and its absorbed payoff is $(1,19/21,-3/7,-1)$. Its immediate quit values in player order are $(1,0,-201/220,-1)$. For 1 and 4, immediate quitting earns the stationary price and their mixing gives exact indifference by the price recursion. Players 2 and 3 prefer to wait. Each player faces positive rival hazard under every deviation, so iterating proves uniform equilibrium. The hybrid construction gives a different payoff with $V_4=0$. This instance supplies a test of the hybrid payoff and the failure of merging its legs. Its free-existence assertion also follows from the stationary profile.

## The constructed payoff is separated from all stationary approximate equilibria

The stationary equilibrium just exhibited has a different payoff. More strongly, no stationary product can approximate the hybrid payoff while its regret vanishes, including sequences with all hazards tending to zero.

Write $H$ for the stationary terminal payoff and let $q$ be the probability that player 3 participates in the first quit. On every nonempty coalition containing 3 its own prize is nonpositive. On every coalition excluding 3 the sum of payoffs to 3 and 4 is nonpositive. On every coalition the sum is at most 4. These inequalities hold for the displayed table and for the live flow where needed. Thus $H_3+H_4\le4q$. If $H_3>0$, there must be positive rival hazard. Against a stationary product put $h$ equal to the one-date total hazard and $p_3$ to the quit probability of 3. Then $q=p_3/h$. The stationary payoff decomposes as
$$ H_3=qQ_3+(1-q)B_3,$$
where $Q_3\le0$ is the payoff from quitting immediately and $B_3$ is the payoff from waiting forever against the stationary rivals. Indeed conditional on absorption without a quit by 3, the rival coalition has its stationary product law conditioned on being nonempty, exactly the terminal law under perpetual waiting. Hence $B_3-H_3\ge q H_3$ when $H_3>0$. The terminal regret is at least $H_3(H_3+H_4)_+/4$.

At the hybrid fixed point $v_4=0$, and $v_3=B/D=4a/D\ge a>1/20$. To check the last inequality, suppose $a\le1/20$. The fixed-point identity $b/a=4/(D+B)$ gives $b\le4a\le1/5$. Thus $x_1\le a+b\le1/4$, $x_2\le b\le1/5$, and $D+B\le(5/4)(6/5)+1/5=17/10$. Consequently $B\ge(99/100)a+2(1-a)b\ge [(99/100)+(19/10)(40/17)]a>4a$, a contradiction. Now if a stationary profile were within $e\le1/6400$ in both FC requirements, take its terminal limit. We would have $H_3\ge3v_3/4$ and $H_3+H_4\ge v_3/2$. Its regret would be at least $3v_3^2/32>3/12800>1/6400$. This quantifies the need for a nonstationary strategy to obtain this particular equilibrium payoff.

## Every sufficiently accurate implementation of this payoff uses simultaneous quits

Let $L=(900,900,1301,-98)$ act linearly on payoff vectors. Direct evaluation gives $L(A^j)=499$ for all four singleton columns and $L(c)=1399/10$ for the double exit $12$. The hybrid profile's only multiple-quitter exit is $12$. Its terminal probability $\beta$ is at least $p_1p_2>0$ at the first jump. Thus the constructed payoff has
$$L(v)=499-(3591/10)\beta<499.$$
Put $G=499-L(v)>0$ and $C=\max_{u\in\{g,r(J):J\ne\varnothing\}}|L(u)-499|$. For any terminal $e$-Nash profile whose payoff $y$ is within $e$ of $v$ in each coordinate, the probability of perpetual continuation is at most $e$. Indeed one can follow honestly and quit for sure at a late date. On original finite-absorption paths the deviation is eventually irrelevant, and on each perpetual path it changes the live $-1$ into the player's solo payoff zero. Pre-sampling independent stopping dates on the unique live history justifies the coupling and bounded convergence. Consequently
$$
 \Pr(\text{at least two players quit together})
 \ge (G-3199e)/C-e .
$$
To see this, the singleton outcomes all give $L=499$, and $|L(y)-L(v)|\le3199e$. Thus for $e\le G/[2(3199+C)]$ every profile attaining this payoff at the required accuracy has multiple-quitter probability at least $G/(2C)>0$. This includes arbitrary behavioral profiles and each fixed uniform witness after passing to terminal evaluation. The obstruction concerns this particular payoff, independently of whether the game has other payoffs on the singleton affine plane.

## An obstruction to inserting continuous legs between all jumps

Start from the four-player equal-weight quitting game in the [two-phase certificate](four-luce-two-phase-equilibrium.md), with singleton rows $(0,-102,1,100),(-1,0,-200,2),(200,-1,0,-1),(-2,1,-2,0)$. Keep all singleton and outsider prizes. For each coalition of size at least two keep the participants' own receipts on $12$ and $34$, which are all strictly negative. For every other coalition $J$ and every participant $i\in J$, change its receipt to $\min(r_i(J),-1/4)$. The game still has the two-phase equilibrium alternating mixed moves of $12$ and $34$, proved with the original exact rational certificate. The honest path uses only the retained prizes. A scheduled actor's two probes are unchanged. For an inactive outsider, any joining probe gives a weakly lower own receipt. These comparisons still verify all deviations because each participant faces repeatedly positive independent rival hazard.

In the modified game, **no nondegenerate continuous leg can end immediately before a genuine simultaneous mixed jump of an equilibrium path**. Indeed at such a jump every player using positive quit probability and facing a positive rival quit probability receives strictly negative expected utility by quitting: its singleton pays zero and every possible own collision pays strictly less. Its pre-jump price equals this strictly negative number by the support comparison. By contrast the limiting price at the end of a genuine continuous leg is nonnegative in every coordinate. To see the latter restriction in physical terms, suppose an approximating leg has final physical date of vanishing total hazard, the jump is reached with probability bounded below, and terminal root regret tends to zero. The gain from altering the move at that final leg date is bounded above by root regret divided by the date's reach. An immediate quit there tends to the solo price zero, since the rival hazard vanishes. The honest price there differs from the ensuing pre-jump price by at most the payoff range times the vanishing current hazard. Thus every coordinate of the latter has a nonnegative limit, a contradiction. The argument covers any support of size at least two and positive limiting simultaneous probabilities. It also applies along a sequence of diffuse dates accumulating at the jump with cumulative remaining hazard tending to zero, by the same payoff-range bound.

The two consecutive jumps already certified in this table avoid this restriction. A general proof using continuous legs to pass between mixed equilibria must also allow adjacent jumps whose prevalues fall below singleton payoffs. The alteration is used only for that witness; other equilibrium payoffs or collision-free equilibria in the altered table have not been classified.

## Scope

The general absorption-path theory already combines continuous and discrete time. The result here is an explicit return map with a verifiable expansion and coverage test, together with an independent-strategy implementation for all sufficiently large horizons. It does not assert priority for the use of jumps or paths. [Ashkenazi-Golan, Krasikov, Rainer and Solan](https://link.springer.com/article/10.1007/s10107-022-01807-6) · [Krasikov and Solan](https://link.springer.com/article/10.1007/s00182-026-00982-6)

The remaining question is whether some admissible order, more general atom, or additional leg always gives an invariant region with a nonzero return. If $F_i$ changes sign inside the proposed region the required strictly positive jump odds already fail. If the return map expands a direction that exits the region, an expanding derivative alone cannot produce a fixed point there. The physical table must also satisfy the outsiders' own payoff comparisons. An independent reviewer reconstructed the fixed-point construction, finite-horizon incentive proof, stationary separation, and affine simultaneous-quitting certificate. This is a paper proof; no Lean or numerical search was used.
