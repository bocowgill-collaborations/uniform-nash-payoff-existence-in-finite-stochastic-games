# An open set of quitting games requiring both time dependence and simultaneous quits

There are four players indexed cyclically by $0,1,2,3$. Opposite players are partners. Everyone chooses quit or wait at the single live state. Use the following absorbing reward table, with $c=1/10$, $B=1$, $H=11/10$.

| Quitters | Rewards |
|---|---|
| Only $i$ | $0$ to $i$, $4$ to its partner, $-1$ to the other two |
| An adjacent pair | $c$ to both quitters, $B$ to both outsiders |
| An opposite pair | $c$ to everyone |
| Three consecutive players $i,i+1,i+2$ in that order | $c,c,H$ to those players respectively and $1$ to the outsider |
| Everyone | $c$ to everyone |

The live flow is $-1$ for each player. Each triple has a unique displayed representation modulo four. Absorption pays its listed vector forever. Giving an arbitrary bounded payoff on the decision date itself changes each $N$-stage average by at most the reward range divided by $N$.

**Theorem.** At this table and throughout an open neighborhood in the space of all quitting-game reward tables, an ordinary independent two-date periodic calendar is an exact terminal Nash equilibrium and supplies a uniform Nash payoff. Every stationary calendar has terminal regret bounded below by a positive constant. There is also a positive constant below which regret and honest simultaneous-quitting probability cannot both fall, including for unrestricted behavioral calendars. In particular these statements hold in games whose distinct free rewards have no polynomial relation over the rationals. The statement about algebraic independence uses the whole open neighborhood, without requiring a perturbed game to retain any equalities between distinct rewards.

[Solan and Vieille, *Quitting Games*, §3](https://www.math.tau.ac.il/~eilons/quitting19.pdf) already give a four-player game requiring nonstationarity and use a period-two equilibrium. The table below adds an explicit test excluding every vanishing-collision sequence, an open-neighborhood indifference argument, and a degree count for the periodic roots of this table. No historical priority for the general phenomenon is claimed.

## Actual two-date equilibrium

Alternate the adjacent pairs $\{0,1\}$ and $\{2,3\}$. In its phase each member of the chosen pair quits with probability $p$ independently. The others wait. Write $A$ for each participant's expected current terminal return at a phase in which it is active and $I$ when inactive. An active player is indifferent if and only if

$$
A=cp=-p+(1-p)I .
$$

An inactive player's honest value is

$$
I=3p(1-p)+B p^2+(1-p)^2A.
$$

Indeed, of the two possible single quitters one is its partner and one is its nonpartner. In odds $t=p/(1-p)$ the two equalities reduce, for $p>0$, to

$$
f(t)=(1+c)(1+t)^2-c/(1+t)-3-Bt=0.
$$

Here $f(0)=-2$, $f(1)>0$, and $f'(t)=2(1+c)(1+t)+c/(1+t)^2-B>0$ for $t\ge0$. Thus $0<t<1$ uniquely. If an inactive player quits now it receives at most $2c p(1-p)+Hp^2<I$: the left side is at most $(2c+H/2)p$ since $p<1/2$, and $I=(1+c)p/(1-p)$. This inequality is strict for both outsiders.

All payoff recursions at an active calendar return their true expected terminal values since the honest survival probability decays geometrically. Every player has at least one rival using the fixed positive hazard at *every* stage. This bound persists even if that player uses arbitrary behavioral deviations. Consequently the one-stage upper comparisons telescope with vanishing terminal remainder under every deviation, including permanent suppression of quits. Uniformly over deviations the expected time to absorption is bounded by $1/p$. Bounded current rewards then give a common $O(1/N)$ upper bound on the difference between any finite-horizon average and its terminal evaluation. This supplies one profile and threshold for every sufficiently large horizon.

## Stability under generic payoff perturbations

Vary the four hazards separately. At the original table, for each $i$ write $j$ for its same-phase peer, $k$ for its opposite partner, and $l$ for the remaining player. Use $t_r$ for player $r$'s quit odds in its phase. Equating the active player's quit and wait values gives the value in its following inactive phase as $(1+c)t_j$. Computing that inactive value from its next active value gives the following four equations:

$$
F_i(t)=(1+c)t_j(1+t_k)(1+t_l)-ct_j/(1+t_j)-4t_k+t_l-Bt_k t_l=0.
$$

At the equal-odds root, the derivative in the columns $j,k,l$ has entries

$$
a=(1+c)(1+t)^2-c/(1+t)^2,\quad
b=(1+c)t(1+t)-4-Bt,\quad
d=(1+c)t(1+t)+1-Bt=b+5 .
$$

The self column is zero. The three index permutations $j,k,l$ are the three nonidentity elements of the four-element Klein group. Their simultaneous sign eigenvectors give eigenvalues $a+b+d$, $a-b-d$, $-a-5$, and $5-a$. The first is $t f'(t)>0$. The second is positive since $b+d=2(1+c)t(1+t)-3-2Bt<0$ on $[0,1]$ by convexity and its negative endpoint values. The last two are nonzero as $0<a<4(1+c)<5$.

For general nearby payoffs the active quit value for $i$ is its expected reward for quitting against the same-phase peer. It depends smoothly on $t_j$ and the reward table. Indifference solves uniquely for its next inactive value by dividing by the positive probability that its peer waits. The exact inactive recursion computes that value from the other pair's actions and its own following active value. Clearing the positive inactive-stage denominator gives four smooth equations specializing to the four $F_i$ above. Thus the implicit function theorem gives positive finite odds and the exact same type of cycle for *every* sufficiently close reward table. Strict inactive inequalities persist. A positive lower bound on the rival hazard persists throughout a small neighborhood. Perturbations can also change all bounded live payoffs since the geometric horizon estimate still applies.

## No stationary profile approaches equilibrium

First exclude exact stationary terminal Nash. All-wait fails since an immediate quit earns 0 rather than the perpetual $-1$. If only one player is active, a nonpartner earns $-1$ by waiting and at least 0 by quitting. For two active partners, each would earn 4 by always waiting against the other and at most $c$ by quitting now. For two active nonpartners, each would earn $-1$ by always waiting and at least 0 by quitting. Both would therefore have to quit certainly. Precisely one outsider can then join the adjacent pair as the last member of the consecutive triple, raising its payoff from $B$ to $H$.

For three active players their set is $\{i,i+1,i+2\}$. The middle member $j=i+1$ has two active nonpartners. Unless both quit certainly, $j$ strictly prefers immediate quitting to waiting forever. In fact let $e$ be the probability of zero rival quits at one stage, $u$ the probability of exactly one and $h=1-e>0$. Its waiting-forever return is $c-(1+c)u/h$, and quitting now gives $c h$. One has $u\ge e h$: for $e>0$, $u/e$ is the sum of the two odds, at least the sum of their probabilities and hence at least their union probability $h$; for $e=0$ the inequality is automatic. If $e>0$ it follows that $(1+c)u>c e h$. With $e=0$ and both rivals not simultaneously certain, $u>0$ gives the same strict preference. Thus $j$ must quit certainly in the stated case. Given that $j$ quits certainly, the high-receipt player $i+2$ strictly prefers quitting too: against sole $j$ its alternatives are $c$ and $-1$, and against the cross double $\{i,j\}$ they are $H$ and $B$. Then $i$ must wait, since against the certain pair $\{j,i+2\}$ it receives $B$ by waiting and $c$ by quitting. In the omitted case $i$ and $i+2$ both quit certainly, player $i$ can wait and earn either 4 or $B$ while it earns $c$ by quitting, also impossible.

For four active players, define $D_i(S)=r_i(S)-r_i(S\cup\{i\})$ for nonempty rival sets $S$. At a stationary equilibrium with $i$ quitting with positive probability, the immediate quit return $Q_i$ must be at least the return from always waiting. With opponents stationary, a deterministic quit date has payoff between those two returns, and has a strictly positive rival-survival coefficient on the immediate date whenever its assigned quit occurs immediately. Hence a positive initial quit when $Q_i$ is strictly below always waiting is suboptimal. Each $Q_i\ge0$ in this example and is the expectation of $r_i(S\cup\{i\})$ under the actual rival product (the solo receipt is zero). It follows that

$$
\sum_{S\ne\varnothing}\Pr_{-i}(S)D_i(S)\le 0 .
$$

Indeed the unnormalized wait payoff contribution is at most the rival hazard times $Q_i$, and the unnormalized rival-nonempty join contribution equals $Q_i$. Multiply by $1-p_i$ and sum over players. On the right side of the resulting physical expectation the contribution at a nonempty coalition $S$ is $\sum_{i\notin S}D_i(S)$. These sums are $2-3c>0$ for a singleton, $2B-H-c>0$ for an adjacent pair, zero for an opposite pair, $1-c>0$ for a triple, and zero for all four quitters. Every all-active product other than everyone quitting certainly assigns positive probability to some triple (take an uncertain player to wait and all other players to quit). Hence the resulting mean is strictly positive, a contradiction. At the all-certain profile, any player can earn 1 by dropping its quit instead of earning $c$.

Suppose stationary regrets tend to zero and the probabilities converge to $p^*$. If at least two limiting hazards are positive, every player faces a positive limiting rival hazard. The honest payoff, immediate-quit return and always-wait return are continuous there. These two deviations exhaust possible best replies (each pure planned quitting date interpolates between their payoffs), so the limit would be an exact stationary Nash. If only one limiting hazard is positive, a nonpartner's limiting honest payoff is $-1$ and its immediate quit payoff is nonnegative. Both are continuous at that limit. If all hazards vanish with at least one positive before taking limits, take a limit $z$ of their normalization by their sum. Conditional on absorption simultaneous quits have probability tending to zero. Thus eventual payoff tends to $v=A z$ where $A$ is the singleton matrix. Immediate quitting implies $v\ge0$. If $z_i=0$, the inequality for its partner forces the two nonpartners' hazard shares to vanish. All mass would then lie on its partner, giving both nonpartners a negative return, impossible. Thus every $0<z_i<1$. Against the stationary rivals, waiting forever gives limiting payoff $v_i/(1-z_i)$ because its own solo receipt vanishes. Vanishing regret therefore forces $v_i=0$ for every player. But $\sum_i v_i=2$. This exhausts the boundary cases and proves a positive infimum of terminal regret over stationary profiles. Uniformly over all profiles and deviations a sup-norm payoff perturbation of size $\eta$ changes regret by at most $2\eta$, so the stationary lower bound persists on a neighborhood.

Finally the [collision necessity theorem](coalition-face-test.md) applies here since all pair quitters receive $c>0$. It supplies constants $\epsilon_0,j_0>0$ such that every terminal profile with regret below $\epsilon_0$ has honest probability of simultaneous quitting at least $j_0$. Payoff perturbations of size less than $\epsilon_0/4$ preserve the same $j_0$ for profiles with regret below $\epsilon_0/2$, since the transition and action sets of a quitting game are unchanged. The uniform-to-terminal comparison follows by holding each profile and its deviation fixed and sending the chosen horizon to infinity. An open neighborhood satisfying all conclusions contains profiles with algebraically independent real reward entries, by countability of rational polynomials and density of their nonzero sets. No computation or Lean replay is used.

## Two binding comparisons in every accurate profile

There are constants $a,\delta,\kappa,C>0$ such that throughout a neighborhood of the displayed table every sufficiently accurate ordinary terminal $\epsilon$-Nash profile has a live date reached with honest probability at least $a$ where two distinct players independently quit with probabilities at least $\delta$, and honest probability of surviving this move is at least $\kappa$. For each of these players, quitting immediately and waiting once with the honest continuation have payoffs differing by at most $C\epsilon$. These conclusions also apply to a fixed profile satisfying the full long-horizon equilibrium inequalities at tolerance $\epsilon$. Thus a publicly realized successor and two simultaneous binding comparisons persist under completely generic payoff perturbations. The statement also holds for the modified table below with $K>c$ and $1<H<2B-c$.

First no product with a certain quitter is a Nash equilibrium of the one-shot game paying *any* continuation $w$ upon unanimous waiting. When all four hazards are positive, for every player with $0<p_i<1$ some rival is certain. If this player mixes optimally, then $\sum_S\Pr_{-i}(S)D_i(S)=0$ because there is no surviving outcome and it uses both actions. Certain quitters have coefficient zero in the weighted coalition-sum proof. Since every uncertain player can be the sole outsider with positive probability, a triple then occurs with positive probability; its aggregate contribution $K-c$ is strictly positive. All resulting terms are nonnegative. The all-certain profile is excluded by dropping.

With three active players, if the middle member of their consecutive triple is the only certain quitter, the high-receipt player strictly prefers to join irrespective of the remaining mixed action, and would also have to be certain. If some endpoint is certain and both endpoints are not certain, the middle player faces a certain rival. It strictly prefers joining because it faces a solo nonpartner with positive probability, and its payoff is unchanged if both endpoints quit. It must be certain. The high-receipt endpoint then must join since the middle is certain, and the low-receipt endpoint wants to drop against those two. If both endpoints were certain to begin with, the low endpoint would want to drop, whether or not the middle quits. With two active partners, a partner facing a certain opponent wants to wait. With two active nonpartners a player facing a certain rival must quit too; when both are certain a high-receipt outsider wants to join. With a sole certain quitter a nonpartner wants to join. Thus in every case some comparison that excludes the product is independent of $w$.

For a bounded box of possible tail payoffs, the maximal one-step gain $G(p,w)$ is continuous in the product, the reward table and $w$. Compactness of the certain-quit products and bounded box therefore gives constants $\kappa,\gamma>0$ such that every product of hazard $h\ge1-\kappa$ suffers one-step gain $\ge\gamma$, uniformly over honest continuations and nearby tables. In any $\epsilon$-Nash calendar let $H_{t-1}$ be honest survival to date $t$. Deviating just at date $t$ bounds $H_{t-1}G(p_t,v_{t+1})$ by $\epsilon$. If an almost-certain date ever occurs, its first occurrence is thus reached with probability at most $\epsilon/\gamma$. All collisions at such dates together have probability at most that amount.

Denote the second-largest hazard at date $t$ by $p_{(2),t}$. By independence the probability that a given pair both quits is at most $h_t p_{(2),t}$. Summing over six pairs and using $\sum_t H_{t-1}h_t\le1$, the total honest collision probability at dates with $p_{(2),t}<\delta$ is at most $6\delta$. The preceding collision lower bound $j_0$ therefore puts at least $j_0/2$ of honest collision probability at dates with $p_{(2),t}\ge\delta$ and $h_t<1-\kappa$, once $\delta$ and $\epsilon$ are small enough. The first such date has honest reach $H_{t-1}\ge a=j_0/2$. Its surviving child has honest reach at least $a\kappa$. Every individual wait probability there is at least $\kappa$, since their product is at least $\kappa$. For each of the two players, deviating at that date to its better pure action improves by at least $a\min(\delta,\kappa)$ times the absolute difference of its two action values. This proves the claimed quantitative ties and does not presume stationary or sequentially rational opponents after histories of zero probability.

## Which collision occurs

Let $J_C$ be the honest probability that precisely $C$ quit first. In any ordinary quitting game where each participant's receipt at a collision is at least its solo receipt, every terminal $\epsilon$-Nash calendar satisfies

$$
\sum_{C:\,|C|\ge2} J_C\sum_{i\in C}
                 [r_i(C\setminus\{i\})-r_i(C)]\le n\epsilon .
$$

Indeed independently pre-sample each player's planned quitting date, allowing infinity, so the honest terminal law comes from the first such date. One deviator can draw its original planned date and postpone it by one, with infinity unchanged. This is a permissible behavioral deviation since against the unique surviving history any chosen distribution on stopping dates can be implemented by its successive conditional hazards. When it belonged to a collision $C$, its gain is exactly the displayed difference for that player (the remaining coalition still quits at the original date). When it would have quit alone, postponement either changes nothing or joins the rivals due to quit the next date, paying at least its solo prize. Every other event has unchanged reward. Sum the $n$ deviation bounds.

In the oriented table the inner sums for adjacent pairs, opposite pairs, triples, and all four quitters respectively are $-2-2c$, $8-2c$, $2B-H-c$, and $4(K-c)$. Therefore on the range $1<H<2B-c$, $K>c$, every type except an adjacent pair has its sum bounded below by $d=\min(8-2c,2B-H-c,4(K-c))>0$. The collision lower bound gives

$$
   \Pr(\text{the first quitting set is exactly an adjacent pair})
    \ge\frac{d j_0-4\epsilon}{d+2+2c}.
$$

The strict participant and dropout margins persist under small payoff perturbations, with a uniform positive bound on this same event for small $\epsilon$. Thus the required honest collision can be pinned down to a pair of players whose solo exits harm each other.

## Further periodic equilibria forced by the index

Use the [two-phase complementarity normal map and its local degree](periodic-local-index.md). Its global Brouwer degree is one. The degree at all-continue for the current singleton matrix is also one: $A^{-1}$ has strictly positive entries and $\det A>0$. A homogeneous nonzero complementary vector cannot exist because $Az\ge0$ nonzero implies $z=A^{-1}Az>0$, and invertibility rules out $Az=0$. At a strictly positive target $b$ the only preimage of the normal map $Ay^+-y^-=b$ is $y=A^{-1}b>0$, again by positivity of the inverse. Its index is positive. The neighborhood and its degree persist under small perturbations of the singleton matrix.

Each of the four rotations of the displayed two-date calendar has local degree $-1$. To see this, restrict temporarily to its four active coordinates. The true honest value of each active actor equals $Q_i+(1-p_i)\Delta_i$ where $\Delta_i$ compares waiting now with the honest continuation against quitting immediately. Substituting into the inactive phase and then back into the current wait comparison gives $(1-H_{\rm per})\Delta_i=-F_i/[(1+t_j)(1+t_k)(1+t_l)]$, where $H_{\rm per}$ is the two-date survival probability. Each row of the active residual is therefore the negative of the corresponding row of $F$ up to a strictly positive factor at a root. The map from probabilities to odds has positive diagonal derivative. Four negative row factors leave the determinant sign unchanged. Exactly one of the four eigenvalues of the displayed Jacobian is negative. Inactive coordinates have strict waiting inequalities and contribute identity normal coordinates, so the full local index has this same negative sign.

The four rotations are distinct rooted calendars. Disjoint isolating neighborhoods of them and of all-continue have total degree $-3$. The remaining zeros of the normal map thus have total degree $+4$. This yields an additional positive-hazard equilibrium without an explicit calendar. Every positive-hazard complementarity root here must have two distinct participants: a sole eventual quitter gives a nonpartner $-1$ for waiting while it can earn at least zero by quitting on the first date. Two distinct recurring participants ensure uniformly bounded mean rival absorption time and the full deviation bounds. By stationarity exclusion the extra equilibrium and its one-date shift are distinct. Choosing the union of the four isolating neighborhoods shift-invariant shows there are at least six rooted two-date equilibria, or three up to shifting the start phase. These conclusions persist on a neighborhood by the same sign, degree, nonstationarity, and sole-quitter arguments. The degree counts a compact set of roots and imposes no assumption that every remaining root is regular.

## Every value of one collision premium

Change the triple outsider's payoff to $K=1/5$, keeping its last participant's payoff $H$ arbitrary in $\mathbb R$. All other entries are as before. For every $H$ this game has an ordinary uniform equilibrium. Each member of the family has a neighborhood in the unrestricted reward space with the same conclusion. In particular the no-stationary and mandatory-collision conclusions above apply on neighborhoods whenever $1<H<2B-c$, since the proof only needs $K>c$ at full-quit dropout and in the triple coalition sum.

The two-date odds $t$ do not depend on $H$ or $K$. Checking $f(2/3)<0$ shows $2/5<p<1/2$. Thus for $H\le 63/20$ the more demanding outsider's quit return divided by $p$ is at most $2c+\max(c,H)/2\le 1/5+63/40$, strictly below $I/p=(1+c)/(1-p)>11/6$. The regular two-date cycle persists.

For higher $H$ consider instead a stationary common quit odds $x>0$. With independent rivals at odds $x$ the ratio of rival absorption to no rival quit is $T=3x+3x^2+x^3$. After division by the probability that all rivals continue, the physical contribution when waiting is $A(x)=2x+(2B+c)x^2+Kx^3$. The physical contribution when quitting is $J(x)=3cx+(H+2c)x^2+cx^3$. The equality $A/T=J/(1+T)$ reads

$$
H=H_s(x)=2B-c+\frac{2-3c}{x}+(K-c)x+
\frac{2/x^2+(2B+c)/x+K}{3+3x+x^2}.
$$

It strictly decreases from infinity on $(0,2]$. Indeed $(2-3c)/x+(K-c)x$ has negative derivative there, while the final positive numerator decreases and its positive denominator increases. Also $H_s(2)=2.95+7/52<63/20$. Every $H\ge63/20$ gives an interior root with $0<x<2$. As every player faces positive rival hazard, the exact indifference and uniform finite-horizon conclusions follow.

For robustness against nonsymmetric variations, in general odds write the stationarity residual of $i$ as the unnormalized waiting contribution $A_i$ minus $h_i J_i$, where the unnormalization divides the corresponding probabilities by the no-rival-quit probability. At the common root write $h=T/(1+T)$ and $Q=J/(1+T)$. The Jacobian is circulant with diagonal zero. Its row sum is nonzero from the strictly negative derivative of $H_s$ (the scalar equation multiplies $H_s(x)-H$ by a positive factor). Its two nonreal eigenvalues have imaginary part equal, up to sign, to the difference of the derivatives for the two adjacent players. This difference has magnitude $h(H-c)x>0$, since just one of the possible triple receipts is $H$ when player $i$ joins. Its remaining eigenvalue is the opposite-partner derivative minus the two adjacent derivatives. Every derivative of $h_i$ at this profile contributes $Q/(1+x)$ to the subtracted expression. The partner derivative of $A_i$ is $4+2Bx+K x^2$, and the adjacent derivatives each equal $-1+(B+c)x+Kx^2$. The partner derivative of $J_i$ is $c+(H+c)x+c x^2$. Its adjacent derivatives sum to $2c+(H+3c)x+2c x^2$. Thus this remaining eigenvalue is

$$
6-2cx-Kx^2+h(c+2cx+cx^2)+Q/(1+x)>0
$$

for $x\le2$ and these constants, since $H\ge63/20$ makes $Q\ge0$. All four eigenvalues are nonzero. The implicit function theorem therefore preserves the positive stationary root throughout a neighborhood in the unrestricted reward space. This covers the entire collision-premium family even where the inactive comparisons of the first calendar cease to hold.

**Remaining problem.** These branches supply periodic or stationary equilibria for an open part of the interior case. They do not force any cycle on an arbitrary table. The required equations are genuine active indifferences and strict outsider inequalities at different attained continuation payoffs. The degree argument counts additional equilibria once such a crossing has been produced. The singleton index by itself gives no discrepancy with the global stationary or periodic degree in the hard partner case.
