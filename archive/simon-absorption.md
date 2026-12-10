# Three simultaneous quitters in Simon's game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

**Result.** There are $\varepsilon_0,\delta_0>0$ such that every ordinary terminal $\varepsilon_0$-Nash profile of Simon's four-player game has a date at which the unconditional probability of at least three players quitting first together is at least $\delta_0$. This is a necessary condition. Existence of arbitrarily accurate equilibria for this example remains open in this argument.

Players are indexed modulo four. A continuer gets 100 if their opposite partner quits and zero otherwise. A quitter gets $-1$ if their successor quits, 99 if the successor continues and either the predecessor or the partner quits, and 1 if they quit alone. Perpetual continuation gives zero. Simon presents the example in the introduction and suggests that existence may hold. [Simon, *A Topological Approach to Quitting Games*](https://doi.org/10.1287/moor.1110.0524)

## A rank and welfare identity

Sample independent planned dates $D_i\in\mathbb N\cup\{\infty\}$ from the four behavioral strategies. Let $X$ be the group at the earliest finite date, or the empty set if none exists. Write $a_1,a_A,a_O,a_3,a_4$ for the probabilities of a singleton, adjacent pair, opposite pair, triple, and quadruple. Let $J$ be the event that $X$ is a singleton and its opposite partner belongs to the next distinct finite group.

If $i$ always continues, they receive 100 precisely when their partner belongs to the earliest finite group among the other three players. On the common sample of planned dates the sum of these four counterfactual payoffs is $100|X|+100\mathbf1_J$. For $|X|\ge2$, deleting any one player preserves every other member of the earliest group. For a singleton, deleting that quitter also reveals the next group. Actual total welfare for the five nonempty types is respectively $101,298,198,197,-4$. Forcing a quit at a deterministic late date improves the always-continue payoff in the limit by $\Pr(D_{-i}=\infty)$, the probability that all three rivals never quit. Consequently root $\varepsilon$-Nash gives

$$
100\Pr(J)+2a_O+103a_3+404a_4+\sum_i\Pr(D_{-i}=\infty)
\ \le\ 4\varepsilon+a_1+98a_A.
$$

In an exact equilibrium every player's opponents absorb almost surely. First, replacing one's own date by its minimum with $n$ gives a gain tending to the probability of perpetual continuation, so the latter is zero. If all three rivals of $i$ had positive joint probability of never stopping, their conditional probability of ever stopping would tend to zero in late live histories. Player $i$'s successor would then earn a payoff tending to zero, as $i$ would quit alone with conditional probability tending to one. Immediate quitting by the successor earns at least $1-o(1)$, since only a different rival can inflict $-1$. All finite histories are reachable by the no-sure-stopper argument below. At every live node each player's continuing action is therefore optimal, and repeatedly continuing realizes the continuation value because rivals absorb almost surely. This gives equality in the displayed bound at $\varepsilon=0$.

## Limits of root Nash profiles

Suppose a sequence has root regret tending to zero and maximal unconditional triple-or-quadruple mass at a date tending to zero. The probability of perpetual continuation is at most the regret by the truncation deviation above. The total triple-or-quadruple mass also tends to zero. Indeed, on the prefix of survival at least $\kappa$, sort the four conditional hazards $x\ge y\ge z\ge w$. If the maximal unconditional mass is $e$, then $xyz\le e/\kappa$. The ratio of the conditional probability of at least three quitters to the conditional probability of any quit is at most $4yz\le4(e/\kappa)^{2/3}$. The remaining tail has mass at most $\kappa$.

Use the accumulated unconditional absorption probability as clock. A date occupies an interval of length equal to its unconditional absorption mass. Interpolate each absorbing outcome's cumulative mass linearly on that interval. These functions are 1-Lipschitz. An end interval of vanishing length can represent perpetual continuation. Take a common subsequence on which the cumulative functions converge uniformly and the closed sets of date endpoints converge in Hausdorff distance to $K\subset[0,1]$, including 0 and 1. A gap $(l,r)$ of $K$ represents one macroscopic date. Its conditional action law is a limit of products, and its conditional absorption probability is $(r-l)/(1-l)$. Outside the gaps the cumulative mass has total derivative 1 almost everywhere. At such points only singleton outcomes can acquire density. On any compact clock prefix, dates of small unconditional mass have small individual hazards. Their ratio of multiple-quit mass to absorption mass is bounded by a constant times their largest hazard. Large dates converge to gaps. These are the usual absorption-path compactness facts. [Ashkenazi-Golan, Krasikov, Rainer and Solan, *Absorption paths and equilibria in quitting games*, §4](https://doi.org/10.1007/s10107-022-01807-6)

Write $v_i(x)$ for remaining reward mass divided by $1-x$. Interpolation gives continuity on $[0,1)$, with the physical pre- and post-values at endpoints of a gap. At each macroscopic date the product action profile is Nash for the post-value as continuation. At a point of $K$ without an outgoing gap, $v_i\ge1$. The nonatomic absorption measure for player $i$ is supported on $v_i=1$. In addition, $0\le v_i\le100$ at all physical nodes since always continuing earns nonnegative payoffs.

Here are the incentive details for **root** Nash. On the original sequence let $V_i(t)$ be the payoff conditional on reaching date $t$, and $Q_i(t)$ the payoff from quitting there. Splicing a forced quit at $t$ gives $V_i(t)\ge Q_i(t)-\varepsilon/S_t$, where $S_t$ is survival. Splicing a continuation there gives the corresponding other action inequality. Thus at a macroscopic date of positive survival the limit is a one-stage Nash equilibrium. The nonnegative lower bound follows by splicing an always-continue deviation. On small dates $Q_i(t)$ tends to 1 uniformly on prefixes with $S_t\ge\kappa$. For the support assertion, let $M_i$ be the supremum of expected payoffs over all fixed deadlines, $L_i(t)$ the payoff for deadline $t$, and $\mu_i$ the player's planned date law. Waiting through $t-1$ and then resuming the prescribed conditional law gives

$$
M_i-L_i(t)\ \ge\ \Pr(D_j\ge t\ \forall j\ne i)\,[V_i(t)-Q_i(t)] .
$$

The left side is nonnegative and its integral against $\mu_i$ is at most $\varepsilon$. Thus the unconditional mass of $i$'s stops on dates with $V_i-Q_i\ge b>0$ is at most $\varepsilon/b$, including ties. On a compact neighborhood where $v_i>1+b$, apply this bound to small dates and exclude the finitely many larger limiting gaps. Let the large-date cutoff decrease to zero. This gives the nonatomic support assertion. No uniform best-response assumption at low-survival histories is used.

## Opposite and adjacent pairs

A sure stopper $j$ is impossible at any equilibrium atom. Their partner strictly continues to obtain 100, and their predecessor strictly continues to avoid $-1$. Their successor then strictly joins $j$, making $j$ prefer to continue. Thus every gap with positive absorption starts with conditional hazards strictly below 1 and leaves positive survival.

Use odds $u_j=p_j/(1-p_j)$ at an atom and let $w_i$ be the post-value. For every active $i$, indifference gives

$$
w_i=1+99u_{i-1}-(1+u_{i-1})(u_{i+1}+u_{i+2}+101u_{i+1}u_{i+2}).
$$

At any decision node with pre-value $v_i<1$, an atom must start immediately, and $Q_i\le v_i<1$ implies
$$
u_{i+1}>49\,[1-(1-p_{i-1})(1-p_{i+2})]\ge49p_{i-1}.
$$
Two opposite pre-values cannot both be below 1. Otherwise the two opposite successors have probabilities $x,y$ satisfying $x/(1-x)>49y$ and $y/(1-y)>49x$. The smaller is greater than $48/49$. But opposite active odds $a,c>1$ are themselves impossible. If $b,d$ are the other two odds, summing the two active threshold equations bounds their post-value sum above by
$$
2-a-c+d(99-c-101a)+b(99-a-101c)<0,
$$
contradicting nonnegative continuation payoffs. An opposite-pair-only atom with positive odds $a,c$ would give post-values $1-c,1-a$ to the two partners. It is therefore impossible.

By hypothesis the limiting path has no triple or quadruple outcome mass. Independence at atoms then allows at most two active players. Consider an adjacent-pair atom with positive odds $a,b$ for $i,i+1$. Their post-values are $1-b<1$ and $1+99a>1$. The next decision node must be an atom activating $i+1$. A singleton would give $i+1$ exactly 1. The pair $\{i+1,i+2\}$ would give $i+1$ strictly less than 1. Opposite pairs have already been excluded. Thus the same ordered pair must recur. Equating the high post-value with the next pre-value gives
$$
p_i^{\rm next}=\frac{99}{98}a\ \ge\ \frac{99}{98}p_i .
$$
The proper continuation at each atom would force arbitrarily many such increases, which is impossible. Only singleton atoms and nonatomic singleton absorption remain.

## Excluding singleton-only paths

At each reachable node every opposite pair has at least one value $\le1$. To see this, suppose both members of a pair have value strictly above 1. Neither can be a singleton stopper there, at a macro date or on the continuous part. Until any absorption by that pair, both remaining reward numerators stay constant, since the other pair's singleton outcomes pay them zero. Both values therefore increase as survival decreases. Formally, use the first point in the closed support of subsequent absorption by the pair. Before this point the two values stay separated from 1 by their initial positive margin. Continuity of the interpolated tail values on compact clock prefixes excludes nonatomic absorption there or arbitrarily close to its right, and excludes any atom starting there with an active member of the pair. This contradicts membership in the support. An atom is counted at its start in this argument. If the pair has no subsequent absorption, both remaining values are zero, the same contradiction.

At a singleton atom of player $i$ with conditional hazard $p>0$, the other team's pre-values are $1-p$ times their post-values. The preceding paragraph applied after the atom puts at least one pre-value at most $1-p$. This must be $i-1$, since $i+1$ could join the atom for $1+98p$.

Such an atom either starts at zero or immediately follows another atom. Otherwise its left endpoint is approached by decision nodes having no outgoing atom or having atom sizes tending to zero. Their pre-values are at least 1 or at least $1-2p_n$, respectively. Both are inconsistent with continuity at the left endpoint and its value at most $1-p$. Consecutive singleton atoms must have the same stopper. Indeed, suppose consecutive stoppers are distinct $i,j$. At the second date both players have value 1, by indifference for $i$ at the first date and for $j$ at the second. If $j=i-1$ or $j=i+2$, joining the second atom pays $i$ strictly more than 1. If $j=i+1$, waiting through the first atom gives $j$ exactly $1-p_i$, while joining there pays $1+98p_i$.

Going backward through repeated $i$-atoms, the low value of $i-1$ stays at most $1-p$, since each such atom multiplies it by $1-p_{\rm earlier}$ and it is nonnegative. Thus every predecessor atom has size at least $p/2$ by the immediate-stop lower bound. There can be only finitely many such atoms before a fixed clock point below 1. Every atom is therefore part of the same initial run by one player. If this run consumes all absorption, the stopper's successor receives zero despite being able to quit for at least 1 at its first date. Otherwise a positive-survival suffix is entirely continuous, including the case with no atoms.

On that continuous suffix all coordinates are at least 1 and each opposite pair has a member at 1. Write $q_i$ for the singleton absorption densities in the cumulative absorption clock, summing to 1. In logarithmic survival time the value derivatives are $v_i'=v_i-q_i-100q_{i+2}$. Densities vanish off $v_i=1$, and the derivative is zero almost everywhere on that level set. Thus $q_i+100q_{i+2}=1$ for each coordinate at 1 almost everywhere. If exactly two are at 1, they belong to different pairs and must each have rate 1. If three are at 1, one unpaired player has rate 1 and the complete pair has two rates $1/101$. If four are at 1, the rate sum is $4/101$. Each case contradicts the required sum of 1. This completes the proof.

## Constraints at a triple

At a triple with odds $(a,b,c,0)$, the three active post-values are
$$
1-b-c-101bc,\qquad
1+(99-c)a-c,\qquad
1+99b-(1+b)a .
$$
The first is below 1. Nonnegative post-values and the exclusion of opposite lows therefore give $b+c+101bc\le1$ and $a\le99b/(1+b)$. The second post-value is at most 100, whence $a\le(99+c)/(99-c)\le50/49$. The succeeding decision node must activate player 1. Its hazard for player 2 is at most $(1-b-c-101bc)/100<1/100$, since player 0 can continue and earn 100 whenever 2 quits there.

If $a\ge1/32$, the next atom must retain both 0 and 1. Suppose it drops 0. The only available supports are $\{1\}$, $\{1,2\}$, and $\{1,2,3\}$, since $\{1,3\}$ is an opposite pair. In the first two cases $v_1^{\rm next}\le1$, which requires $a\le c/(99-c)\le1/98$. In the third case $u_1^{\rm next}\le50/49$ by the leading-odds bound for triples. The low value of 0 requires $49p_3^{\rm next}<u_1^{\rm next}$. Since player 1 is active, its pre-value is at most $1+98p_3^{\rm next}$, as only 3 can supply the positive joining payoff with 0 absent. It follows that
$$
(99-c)a-c <2u_1^{\rm next}\le100/49,\qquad
a<\frac{1+100/49}{98}<\frac1{32}.
$$
## Two nonperiodic triple itineraries

Consider a proper suffix consisting of consecutive triple atoms, with odds $(a_n,b_n,c_n)$ in their local leading, middle, and trailing positions. No assumption that these numbers repeat is needed. Write $p(x)=x/(1+x)$.

If the active set rotates one position backward at every atom, the preceding leading player's low post-value is the current middle player's pre-value. Hence $c_n>49p(a_n)$, since the middle player could join its predecessor. As $c_n\le1$, this gives $a_n<1/48$ and $c_n>48a_n$. The middle player's post-value becomes the next trailing player's pre-value. When the latter quits it earns 99 if either the next leader or middle quits, and otherwise 1. Thus
$$
98\max\{p(a_{n+1}),p(b_{n+1})\}\le(99-c_n)a_n-c_n<51a_n .
$$
In particular $a_{n+1}<(49/48)(51/98)a_n<0.54a_n$, also $b_{n+1}=O(a_n)$ and $c_n\le99a_n$. The sum of all hazards is finite. This contradicts proper absorption.

If the active set rotates one position forward throughout, each leading player drops at the next date, so $a_n<1/32$. The next middle player is the opposite of the current low player, giving $b_{n+1}<1/99$. Ignore the possible first date when using these bounds. The current middle player's post-value equals the next leading player's pre-value. The latter has no active predecessor, so
$$
98p(c_{n+1})=(1+b_{n+1})[(99-c_n)a_n-c_n]+2b_{n+1}.
$$
In particular $p(c_{n+1})<1/24$ and $c_{n+1}\le2a_n+b_{n+1}/20$. The current leading player's low post-value is the next passive player's pre-value. This player is the trailing player two dates later. Put $D_n=(1+a_n)(1+b_n)(1+c_n)$. The low post-value equals $100p(b_{n+1})+Q_{\rm trail}(n+2)/D_{n+1}<1$, where $Q_{\rm trail}$ is the payoff from quitting. Consequently
$$
98\max\{p(a_{n+2}),p(b_{n+2})\}
\le a_{n+1}+(1+a_{n+1})c_{n+1}.
$$
Here multiplying by $D_{n+1}$ gives $Q_{\rm trail}(n+2)<(1+a_{n+1})(1+c_{n+1})(1-99b_{n+1})$, which implies the inequality. Writing $L_n=a_n+b_n$, the bounds on $a_n,b_n,c_n$ yield $L_{n+2}\le(L_{n+1}+2L_n)/12$. The maximum over a pair of consecutive $L_n$'s drops by a factor of at least four over the next two dates. Again the hazards are summable.

## Every player must participate forever in an exact calendar equilibrium

In fact $\sum_t p_i(t)=\infty$ for every player. Suppose, by cyclic symmetry, that $\sum_t p_3(t)<\infty$. The exact always-continue representation above gives $V_1(t)\to0$, since the chance of any future stop by 3 tends to zero. Write $e=V_1(t)$. Quitting immediately pays $Q_1(t)\ge1-2p_2+98(1-p_2)p_0$, so $p_2\ge(1-e)/2$ and $u_2\ge(1-e+98p_0)/(1+e)$. Whenever $p_0>0$, its nonnegative post-value gives $u_2\le1+98p_3$. Thus $p_0\to0$, also at dates where $p_0=0$.

Player 2 is active at all sufficiently late dates. Its post-value is
$$
1+99u_1-(1+u_1)(u_3+u_0+101u_3u_0)\le100 .
$$
This bounds $u_1$, and the expression equals $1+99u_1-o(1)$. Since 2 is active at the next date as well, its post-value is at most $1+98[p_1(t+1)+p_0(t+1)]$. Therefore $\limsup p_1\ge(99/98)\limsup u_1$, forcing $p_1\to0$. Now $V_3(t)$, which is 100 times the chance that 1 wins the rival race, is at most $100\sup_{s\ge t}p_1(s)/\inf_{s\ge t}p_2(s)$ by geometric domination. This tends to zero. Yet $Q_3(t)\ge1-2p_0(t)+98(1-p_0(t))p_2(t)$ is bounded away from zero. This contradiction rules out all finite-cumulative-hazard players, including a perpetually absent fourth player.

## Four active players with symmetry inside each opposite pair

Suppose $p_0=p_2$ and $p_1=p_3$ at every date on a suffix. The two teams may use different hazards, and both hazards may vary freely over time. Every nonidle date must activate both teams, since an opposite-pair-only atom is impossible. Sort the team odds as $1\ge a\ge b>0$. Neither team's odds can exceed 1 by the opposite-high exclusion. Set $T=a+b+101ab$ and $m=\min_i v_i$. The pre-value minimum at that date is
$$
Q=1-2p(a)+98p(a)(1-p(a))+98p(b)(1-p(a))^2 .
$$
Indeed, both teams face a predecessor-or-partner stopping probability $p(a)+p(b)-p(a)p(b)$, and the lower quitting reward is faced by the team with the higher successor hazard. The post-value minimum is at most $F=1+99b-(1+b)T$, the active indifference threshold for a member of the higher-hazard team.

Write $\Delta(a,b)=Q-F$. Multiplying its partial derivative in $a$ by $(1+a)^3$ gives
$$
(1+b)(1+101b)(1+a)^3+96-100a-196p(b)>0 .
$$
For $a\le1/3$, $96-100a-196p(b)>0$. For $a\ge1/3$, $(1+a)^3>2$ covers the $196p(b)$ term using the terms linear in $b$, and $(1+a)^3+96-100a\ge4$. Direct expansion gives
$$
\Delta(b,b)=
\frac{97b-94b^2+117b^3+515b^4+406b^5+101b^6}{(1+b)^3}>0
\quad(0<b\le1).
$$
Also $\Delta(a,b)=97a+O((a+b)^2)$ near zero. By compactness $\Delta(a,b)\ge k(a+b)$ throughout the triangle for some $k>0$. Each active date therefore decreases $m$ by at least $k(a+b)$. Since $m\ge0$, the hazards are summable, contradicting properness.

This argument also excludes perfectly opposite-pair-symmetric limiting paths with a nonatomic component. On that component the two members of any pair with positive common density $q$ must both have value 1, and their derivatives vanish almost everywhere on this level set. The derivative formula gives $101q=1$. Four densities of this size cannot sum to one. Hence the nonatomic part has zero mass. The previous decrease then sums over the gaps (the interpolated value is locally Lipschitz before clock time 1). Proper absorption requires divergent total conditional hazard from these atoms.

At a general exact node the same estimate gives constants $k',K>0$ with
$$
m_{\rm pre}-m_{\rm post}\ \ge\
k'\sum_i p_i-K(|p_0-p_2|+|p_1-p_3|).
$$
For small partner discrepancy relative to $\sum p_i$, the opposite-high exclusion bounds all probabilities by $1/2$ plus that discrepancy. Use the equal-pair surrogate formed by taking each pair's larger hazard, with the global largest in the first pair. Its $Q,F$ approximate the minimum immediate-quit payoff and the threshold of a largest-hazard player by a uniform Lipschitz bound on any fixed neighborhood of $[0,1/2]^4$. The strict lower bound for $\Delta/(a+b)$ persists on a sufficiently small extension of the odds triangle beyond 1. For the remaining nodes, if all hazards are small then $Q_i$ and the threshold of any active $i$ both differ from 1 by $O(\sum p_i)$. If the largest hazard is bounded away from zero then the same $O(\sum p_i)$ lower bound for the minimum-value change follows from bounded payoffs. In both cases the partner discrepancy is a fixed positive fraction of $\sum p_i$, and increasing $K$ proves the bound. Thus every exact equilibrium requires positive asymptotic partner discrepancy as a fraction of cumulative hazard.

## Excursions with at most three active players

This section uses the partial-support transition restrictions in the [companion transition note](simon-transitions.md). In particular, the inactive coordinate at a triple exceeds 20. We use the additional direct-backward exclusion, where indicated. Write $P_{01}$ for an atom whose two active players are 0 and 1.

In a sequence of $T_0,P_{01}$ atoms put $B=x-z/49$, with $x=p_0,z=p_2$. The companion note's middle-player indifference identity yields $B'-B\ge u_0x$. If $B>0$, then
$$
B'\ge \frac{B}{1-B}.
$$
The only way to leave this increasing sequence of $T_0,P_{01}$ atoms is backward into $T_3$. Indeed, a successor pair $P_{12}$ or a singleton 1 would have $B\le0$, and the preceding lead's post-value below 1 requires an immediate atom. A positive initial $B$ therefore allows only finitely many dates in the sequence.

**A stronger bound at a triple.** Assume direct backward transitions between triples are excluded. Then every triple's next support omits its inactive player. Inequality (5) of the companion note gives $c<50/4949$ for every triple. No triple may have $B\ge1/6$. If one did, the sequence just described would have to terminate at $P_{01}\to T_3$. Denote the last pair's odds by $a,b$, and the incoming triple's lead hazard, middle hazard, and last odds by $x',y',c'$. The old low pre-value at the incoming middle gives
$$
b\le2p(c')<0.0204,\qquad x'<c'/49 .
$$
The old high post-value gives $99a=98(x'+y'-x'y')$, so $a<1/2$ since $y'\le1/2$. The terminal pair thus has $B=p(a)<1/3$. Three updates of the inequality for $B'$ from $1/6$ would already reach $1/3$. There are at most three atoms, including the initial triple and the terminal pair. At an internal transition, comparing the old low post-value with the next lead's quitting payoff yields $b_{\rm old}\le2p(b_{\rm new})\le2b_{\rm new}$. The middle hazards at these three atoms sum to at most $7(0.0204)$. The initial inactive player becomes the lead at the reverse triple and then gets at most $1+98p(c')<2$. Iterating its waiting payoff bounds its original value by $100\cdot7(0.0204)+2<20$, a contradiction. In particular a triple's lead hazard is below $1/6+0.0102/49<0.167$. The welfare bound and the bounds on active payoffs now give $h>63-98y$ for the inactive payoff and middle hazard $y$, while $h\ge100y$. It follows that $h>31.8$.

**A long singleton run.** Suppose a $T_0$ is followed by singleton 1 play, with survival factor $R$ over the run. Write $U=1-b-c-101bc$, $V=1+99b-(1+b)a$. Then $a=c/(99-c)$ and $V>1$. The values of $0,1,2$ at the end are $U/R,1,V/R$, including at a positive-survival accumulation endpoint. A direct exit into $T_1$ is impossible under the preceding bound. Its inactive player 0 has $U/R>20$, hence its middle player 2 has $V/R>20$. That player's quitting payoff is at most $1+98p_1$. Thus the new lead has hazard $p_1>19/98$. Its last hazard is at most $1/2$, giving $B>9/49>1/6$. This excludes a forward exit across any number of singleton-1 atoms. The same calculation allows pure continuous absorption by 1 within the run.

If a positive continuous segment by 0 follows the run, its entry has $R=U$ and values $(1,1,q,z)$ with $q=V/U>1,z\ge1$. After any positive pure-0 absorption with survival factor $H$, these values are
$$
(1,\ 1/H,\ 100-(100-q)/H,\ z/H).
$$
The same identities hold across singleton-0 atoms. Both nonpartners exceed 1, so cannot initiate singleton or continuous absorption. The opposite partner 2 cannot initiate a positive continuous segment with both 0 and 2 starting at 1. While only that pair may contribute, after absorption mass $s>0$ their value sum would be $(2-101s)/(1-s)<2$, whereas continuous nodes require each value at least 1. If 2 acts alone at an atom, 0 would obtain strictly more than 1 by joining. A nonsingleton exit must be $T_0$ or $T_3$. A triple omitting 0 would have inactive value 1, and $T_2$ would give player 0 strictly more than 1 as the last active player. Adjacent pairs containing 0 give it a value different from 1. A pair omitting 0 must include successor 1 to deter 0 from quitting, but 1 would earn below 1 at $P_{12}$, less than $1/H$.

At a $T_0$ exit the middle value $1/H>1$ gives $49p_0>u_2$, so $B>0$ and the next distinct triple must move backward. A $T_3$ exit is impossible once the direct-backward exclusion is available. Indeed, at every triple let $x,y,z'$ denote its lead, middle and last hazards. Inequality (5) of the companion note gives $100b\ge98c(1+101b)>98z'$. The last quitter's pre-value exceeds the lead's, since
$$
Q_{\rm last}-Q_{\rm lead}=(1-y)(100b+98x-98z')>0.
$$
The proposed $T_3$ would assign the lead, player 3, a value $z/H\ge1/H$, which is the last player 1's value. Thus a clean 0 phase exits at the original lead.

**A successor-pair excursion cannot lead forward.** Suppose $T_0$ is followed by a run of $P_{12}$ atoms and then $T_1$. At the first pair the last player's hazard is $p_2=[c-(99-c)a]/2<0.0051$, by equating player 1's post-value at the triple to its lead payoff at the pair. During this run, the middle player 2 is indifferent and can continue. With partner 0 absent, its value is multiplied by $1-p_1$ at each step when computed backward. Therefore
$$
1\le V_2({\rm entry})=\prod_{\rm run}(1-p_1)\,V_2(T_1).
$$
At $T_1$, player 2 is the middle quitter, so $V_2(T_1)\le1+98p_1(T_1)<17.4$ by the triple lead cap. The middle-hazard recurrence at the pairs gives $\prod_{\rm run}(1-p_2)\ge1-2p_2({\rm entry})>0.9898$. The hypothetical forward arrival has inactive payoff $V_0(T_1)>31.8$. Consequently $V_0({\rm entry})\ge 0.9898\cdot31.8/17.4>1$, whereas the previous triple gives it $1-D<1$. A run of a single ordered pair cannot last forever because its lead hazard grows at least geometrically.

For excursions covered by this classification, distinct triple leads can only move backward, and a backward step from lead $i$ must end with a leading pair $P_{i,i+1}$ followed by $T_{i-1}$. This still allows repeated backward motion through all four leads.

**An interior test on a leading-pair run.** During a run of $k$ consecutive $P_{01}$'s ending in $T_3$, put $x_r=p_0(r)$, $y_r=p_1(r)$, and $S=(99/98)u_0(k)$. Consecutive pairs give $x_{r+1}=(99/98)u_0(r)$ and $y_{r+1}=u_1(r)/2$. The equations telescope to
$$
\prod_{j=r}^k(1-x_j)=\frac{1+98x_r}{1+98S},\qquad
1-\prod_{j=r}^k(1-y_j)\le2y_r .
$$
The second inequality also holds for the last date, by extending the middle recurrence by a formal additional hazard. At the exit, player 3 becomes the new lead and obtains a value below 2. Throughout the preceding run this player can earn at most 100 if 1 stops and receives zero if only 0 stops. Quitting immediately instead earns at least $1-2x_r$. Thus every interior date must satisfy
$$
1-2x_r\ \le\ 200y_r+2\frac{1+98x_r}{1+98S}.
$$
In particular a proposed long run with $x_r,y_r$ both tending to zero at some date and terminal $S$ bounded above $1/98$ violates this constraint.

General P-to-triple backward returns with small positive initial $B$, switches among different kinds of diffuse and atomic phases, and asymmetric schedules with four active players remain unresolved.
