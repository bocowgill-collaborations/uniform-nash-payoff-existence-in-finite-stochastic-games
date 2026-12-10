# Symmetry and fully mixed steps in Simon's four-player game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

Players are indexed cyclically. A player who continues earns 100 if their opposite partner quits and zero at every other absorption. A quitter earns −1 if their successor quits, 99 if their successor continues and their predecessor or opposite partner quits, and 1 if they quit alone. Perpetual continuation pays zero. All statements below concern independent behavioral strategies with public observation. [Simon, *A Topological Approach to Quitting Games*, introduction](https://doi.org/10.1287/moor.1110.0524)

The conclusions are a uniform regret gap for fully symmetric profiles, an obstruction to exact equilibrium under opposite-partner symmetry, and an expansion inequality for every fully mixed step having total continuation payoff at least 100. In particular there is no exact equilibrium consisting solely of fully mixed steps and common waits. The last inequality also applies to a discrete jump of a limiting absorption path whenever its one-step indifference equations and payoff floor hold.

## Stopping dates and the aggregate payoff floor

There is one live history at each date. Sample each player's intended first quit date independently, allowing infinity. The terminal set consists of all players attaining the first finite date. Holding the other intended dates fixed couples compliance to the deviation Never.

Let the first terminal set have probabilities $s_1,a_2,o_2,t_3,t_4$ of being respectively a singleton, an adjacent pair, an opposite pair, a triple or a quadruple. Write $e$ for the probability that the terminal set is a singleton and its quitter's opposite partner is among the next earliest finite rival dates. If $S$ is the first terminal set, with $S=\varnothing$ on nonabsorption, the sum of the four Never payoffs is
$$
100\bigl(\mathbb E|S|+e\bigr).
$$
Indeed each player's opposite partner earns 100 under their own Never deviation whenever that player is among the original first quitters. One additional payoff of 100 is possible when a sole quitter's cancellation would reveal their opposite partner as a next first quitter. In all remaining cases the cancellation creates no additional 100. The original total terminal rewards in the five listed cases are respectively 101, 298, 198, 197 and −4: for an adjacent pair, for example, both outsiders earn 100 and the two quitters earn −1 and 99. Subtraction gives the total gain from the four Never deviations,
$$
100e-s_1-98a_2+2o_2+103t_3+404t_4.
$$
Thus it is at most $4\varepsilon$ in an $\varepsilon$-Nash profile.

Replacing just the infinite draws of one's own intended date by a deterministic date tending to infinity gives limiting gain equal to the probability of mutual nonabsorption. On that event a sole quit earns 1, and on every finite-rival-stop realization the alteration eventually has no effect. Bounded convergence applies. Thus nonabsorption probability is at most $\varepsilon$. In an exact equilibrium every positive-reach live continuation is itself exact: a profitable deviation there can be restricted to that history. At every such continuation play absorbs almost surely, each player's payoff is nonnegative by the Never deviation, and the sum of the four equilibrium payoffs is at least 100 by the preceding identity.

## Arbitrary time-dependent common hazards

Suppose all players use the same hazard at each date, with no requirement that it be constant in time. Let $s$ be each player's probability of never quitting on the live history. Regret is at least $s^4$. If $s<1/10$, couple the profile to a player's Never deviation. At a reached prospective own stop date with common hazard $p$, the payoff from quitting is
$$
Q(p)=1-2p+98(1-p)(2p-p^2).
$$
Continuing forever earns 100 when the opposite partner quits at this date. If none of the three rivals quits this date, symmetry gives the opposite partner at least one third of the conditional probability that any rival eventually quits. Set
$$
D(p)=100p+\tfrac{100}{3}(1-p)^3-Q(p).
$$
For $p\ge1/2$, the inequality $Q(p)\le99-100p$ gives $D(p)\ge1$. For $p\le1/2$, expansion gives
$$
D(p)=\tfrac{97}{3}-194p+394p^2-\tfrac{394}{3}p^3
\ge\tfrac{97}{3}-194p+\tfrac{985}{3}p^2>3,
$$
where the last lower bound follows by completing the square. Integrating over reached prospective own stops subtracts at most $(100/3)(1-s)s^3$ from this bound, since the missing terminal event is that the own intended date is finite and all three rivals never quit. A given player is among the first quitters with probability at least $(1-s^4)/4$. Hence Never improves by at least
$$
\tfrac{1-s^4}{4}-\tfrac{100}{3}(1-s)s^3>0.21.
$$
Together with the case $s\ge1/10$, this proves regret at least $10^{-4}$ for every fully symmetric profile.

## Exact equilibrium under opposite-partner symmetry

Suppose players 1 and 3 share hazard $x$ at the current stage, and players 2 and 4 share hazard $y$, with this symmetry preserved at all subsequent dates. Write $a=1-x,\ b=1-y$, let $u_A,u_B$ be the two current team payoffs, and use primes for next-stage payoffs on survival. No team can have a sure quitter in an exact equilibrium: the other member of that same team would prefer continuing for 100 to quitting for at most 99. Thus both teams use Continue with positive probability, and the next live history has positive probability. The one-step alternatives are
$$
\begin{array}{ll}
Q_A=b(100-98ab)-1, & C_A=100(1-a)+ab^2u'_A,\\
Q_B=a(100-98ab)-1, & C_B=100(1-b)+ba^2u'_B .
\end{array}
$$
Define $L=|\log((u_A+1)/(u_B+1))|$. Every payoff lies in $[0,100]$. For $0\le z,w\le100$,
$$
\left|\log\frac{z+98}{w+98}\right|
\le \frac{101}{198}\left|\log\frac{z+1}{w+1}\right|
$$
by integrating the derivatives and using $(t+1)/(t+98)\le101/198$.

If both hazards are positive, both teams mix and are indifferent. Put $H=100(a+b)-101$. Solving $Q_A=C_A$ and $Q_B=C_B$ gives
$$
u'_A+98=H/(ab^2),\qquad u'_B+98=H/(ba^2).
$$
Therefore $(u_A+1)/(u_B+1)=b/a=(u'_B+98)/(u'_A+98)$, so $L\le(101/198)L'$.

Suppose just team A has positive hazard. Then $u_A=1+98x$, $u'_A=2-1/a\le1$, and $u_B=a^2u'_B\ge Q_B$. The latter inequality implies $u_B+1\ge a(100-98a)$ and $u'_B+98\ge(100a-1)/a^2$. Since $u'_A+98=(100a-1)/a>0$, if $u_A\ge u_B$ we have
$$
1\le(u_A+1)/(u_B+1)\le1/a\le(u'_B+98)/(u'_A+98).
$$
Again $L\le(101/198)L'$, and $L'>0$ because $a<1$. If $u_A<u_B$, this ordering persists in the next stage, and
$$
L'-L\ge\log((u_A+1)/(u'_A+1))\ge\log(1+49x)\ge x\log 50.
$$
The middle bound uses $u'_A\le1$ and the final bound is concavity on $[0,1]$. Exchanging team labels gives the same analysis for a B-only move. A common wait leaves all payoffs unchanged.

Consequently $L$ is nondecreasing forward. If it is ever positive, only finitely many dates thereafter can have multiplicative growth by $198/101$, as $L\le\log101$. At all remaining non-wait dates only the lower-payoff team mixes, with the sum of its hazards finite by the additive inequality. No date has a sure quit. Thus the continuing probability across this tail is a positive infinite product, contradicting almost sure absorption. If $L$ always equals zero there can be no single-team date. At all two-team dates the ratio identity forces $a=b$. The whole profile then has common hazards and violates the previous regret bound. This excludes every exact Nash equilibrium of this symmetry, regardless of its period or its support at a given date.

## Opposite-partner expansion in a fully mixed step

At an arbitrary fully interior jump write the four continuation probabilities in player order as $a,b,c,d$, put $P=abcd$, and write $u_i$ and $w_i$ for the current and next payoff. Assume exact indifference of all four players and $\sum_i u_i\ge100$. Let
$$
A=(a+c)/2,\quad B=(b+d)/2,\quad \alpha=ac,\quad\beta=bd,
\quad z=(a-c,b-d)^\mathsf T .
$$
Set $U=(u_1-u_3,u_2-u_4)^\mathsf T$, $W=(w_1-w_3,w_2-w_4)^\mathsf T$. We prove that one absolute constant $\kappa>1$ gives $\|W\|_2\ge\kappa\|U\|_2$ at every such step.

Write $a_i$ for the appropriate entry of $(a,b,c,d)$. From the quit and continue payoffs,
$$
 u_i+1=100a_{i+1}-98P/a_i,\qquad
 w_i+98=\frac{a_i}{P}\,[100(a_{i+1}+a_{i+2})-101].
$$
On subtracting opposite entries these identities give
$$
 U=Mz,\quad P(W_1-W_2,W_1+W_2)^\mathsf T=\widetilde Mz,
\quad
 M=\begin{pmatrix}98\beta&100\\-100&98\alpha\end{pmatrix},
\quad \widetilde M=\begin{pmatrix}200B-101&101\\-101&200A-101\end{pmatrix}.
$$
For example $P W_1=(100B-101)(a-c)+100A(b-d)$ and $P W_2=-100B(a-c)+(100A-101)(b-d)$. The change of output coordinates has Euclidean norm multiplier $\sqrt2$, so $\|W\|_2=\|\widetilde Mz\|_2/(\sqrt2 P)$.

With quit probabilities $p_i=1-a_i$, each quit payoff is at most $1+98(p_{i-1}+p_{i+2})$. The payoff floor and arithmetic-geometric mean inequality imply
$$
 \textstyle\sum_i p_i\ge96/196,\qquad P\le(43/49)^4<3/5.
$$

For $P\le1/9$, use
$$
\det\widetilde M-20000AB
=20000(1-A)(1-B)+402-200(A+B)\ge2.
$$
The Euclidean operator norms satisfy $\|\widetilde M\|\le202$, $\|M\|\le198$ by separating diagonal and skew parts. Also $AB\ge\sqrt P$. Since the product of the two singular values is the absolute determinant,
$$
\|W\|_2\ge\frac{20000}{202\cdot198\sqrt{2P}}\|U\|_2.
$$
At $P=1/9$ the multiplier exceeds 1.06.

For $1/9\le P\le3/5$, write the diagonal part of $M$ as its mean plus a traceless part. The scalar-diagonal plus skew matrix has smallest singular value at least 100. The remaining part has norm $49|\alpha-\beta|\le49(1-P)$, because $\alpha,\beta\in[P,1]$. Hence
$$
 \|Mz\|_2\ge(51+49P)\|z\|_2 .
$$
For the first diagonal entry of $\widetilde M-M$, the exact difference is $1-2(p_2+p_4)-98p_2p_4$. The other entry has the same form with indices 1 and 3. For the first pair, $p_2+p_4\le2(1-\sqrt\beta)$ and $p_2p_4\le(1-\sqrt\beta)^2$. For the other pair replace $\beta$ by $\alpha$. Both products of continuation probabilities are at least $P$. The off-diagonal skew part has norm one, giving
$$
 \|\widetilde M-M\|\le E(P)
 :=\max\{2,\ 4(1-\sqrt P)+98(1-\sqrt P)^2\}.
$$
On this compact parameter interval,
$$
 E(P)<(1-\sqrt2P)(51+49P).
$$
For the constant branch use $\sqrt2<3/2$, giving a lower bound $51/10>2$ on the right. Subtracting the other branch from the right yields the concave function
$$
 -51+200\sqrt P-(49+51\sqrt2)P-49\sqrt2 P^2.
$$
At $P=1/9$, the bound $\sqrt2<3/2$ gives a lower bound of $22/27$. At $P=3/5$, the bounds $\sqrt{3/5}>77/100$ and $\sqrt2<10/7$ give a lower bound greater than $4$. Concavity gives strict positivity throughout. The reverse triangle inequality gives
$$
 \frac{\|\widetilde Mz\|_2}{\sqrt2 P}
 \ge \frac{1-E(P)/(51+49P)}{\sqrt2 P}\|Mz\|_2.
$$
The multiplier is continuous and strictly greater than one on the compact interval. Its minimum together with the bound for small $P$ supplies the asserted uniform $\kappa>1$.

Thus an exact equilibrium containing only fully mixed dates and common waits is impossible. Finitely many fully mixed dates leave positive survival forever. Infinitely many would force $U=0$ at every date by boundedness and repeated expansion, and then $a=c,\ b=d$ because $\det M>0$. This gives exactly the partner symmetry already excluded. The same argument excludes an infinite suffix of this form at any positive-reach history. It makes no sign claim about opposite differences at partially supported jumps or on continuous absorption intervals.

For a robust corollary with no limiting-path machinery, fix $\delta>0$ and consider infinite calendars in which every active date assigns each of the four players quit probability at least $\delta$. Common waits may be removed: every deviation in the shortened game is implemented in the original by continuing at the removed dates. In active-date time the chance of survival through $k$ dates against a unilateral deviation is at most $(1-\delta)^{3k}$. The terminal payoff is thus a uniform limit of finite-prefix payoff functions over profiles and deviations in this class. If a sequence had root regret tending to zero, take a pointwise convergent subsequence of its calendars. Passing the Nash inequalities against each fixed deviation gives an exact equilibrium at the limit. A reached date with a sure quitter is impossible here: the opposite must Continue for 100 rather than quitting for at most 99, in conflict with its positive prescribed quit probability. Inductively every finite active history has positive survival. The limit is therefore a fully mixed exact equilibrium, which the expansion theorem excludes. This gives a positive regret infimum for each fixed $\delta$; no lower bound independent of $\delta$ is asserted.

## A triple can contract the opposite differences

The full-support expansion fails even at a feasible one-step equilibrium where three players mix, the fourth strictly prefers Continue, and both endpoint payoffs sum to more than 100. Choose continuation probabilities $a=5/8$, $b=c=1-\delta$, $d=1$. Use the indifference equations above to set $w_1,w_2,w_3$, and set $w_4=w_2$. For players 1, 2 and 3 choose their common quit/continue value as $u_i$; for player 4 use the continuation action value. These expressions are continuous in $\delta$ near zero since $P\to5/8$.

At $\delta=0$, the constructed vectors are
$$
 w=(1,302/5,2/5,302/5),\qquad
 u=(1,151/4,151/4,151/4).
$$
The formulas at this boundary enforce indifference for players 2 and 3 even though their quit probabilities have reached zero. Player 4's quit payoff here is $1-2(3/8)=1/4$, giving strictly positive continue slack $151/4-1/4=75/2$. The opposite-difference norm ratio is $(3/5)/(147/4)=4/245$. Hence all sufficiently small positive $\delta$ give genuine triple-support stages with strict contraction.

The proposed $w$ is in the interior of the convex hull of the four singleton outcomes and the opposite-pair outcome $\{2,4\}$. Indeed let the weights of singleton 1 and singleton 3 be $l_1,l_3$. The system
$$
 l_1+100l_3=1,\qquad 100l_1+l_3=2/5
$$
has positive solutions since $1/100<2/5<100$; their sum is $7/505$. The remaining mass $m=498/505$ can realize equal coordinates 2 and 4 ranging from $101m/2$ (equal singleton-2/4 weights) to $99m$ (opposite-pair weight only). The target $302/5$ is strictly between these extremes, so all five weights are positive. These five vertices are affinely independent: the first and third coordinates determine $l_1,l_3$, and after fixing their sum the other three outcomes form a nondegenerate triangle in the other two coordinates. Thus nearby continuation vectors are also terminal-feasible. The current vector is terminal-feasible by the one-step mixture. At the displayed limit the pair-outcome weight is $k=(604/5-101m)/97<m/3$; consequently even the necessary inequality $w_i\ge100\Pr(i+2\text{ is among the first quitters})$ holds strictly for every player under this mixture. For players 2 and 4 its slack is $(m-3k)/2$, and for 1 and 3 it is the corresponding positive own singleton mass. This local construction makes no claim that the continuation can be sustained by subsequent equilibrium play.

In fact the post-step opposite disparities can both equal zero. Keep $a=5/8$ and $d=1$, take $c<1$ sufficiently close to 1, and choose $b=1-(c-a)/(100a)$. The three mixed-action indifference equations imply
$$
 P(w_1-w_3)=(100B-101)(a-c)+100A(b-1)=c-a-100a(1-b)=0.
$$
Set $w_4=w_2$. The current first opposite difference is $98b(a-c)+100(b-1)<0$. At $c=1$ this prescription gives $b=497/500$, $w_1=w_3=2-500/497$, and $w_2=w_4=302/5$. Player 4's continuation payoff is $100(1-b)+ab(302/5)>37$, while its quit payoff is at most $1+98(1-b)<2$ since player 3 continues. To see strict terminal feasibility, assign equal singleton-1 and singleton-3 weights $(2-500/497)/101$; the remaining mass $m'$ exceeds $49/50$, and $101m'/2<302/5<99m'$. The same interior and strict-slack properties persist for all sufficiently close $c<1$. This shows that no norm on the pair of opposite disparities can be forward nondecreasing at all locally feasible jumps of support three.

## A following stage can clear the deficit without restoring the imbalance

At any viable decision with nonnegative future payoffs, a subunit payoff $w_1<1$ forces player 2 to quit with positive probability: if $p'_2=0$, player 1 can quit for at least 1. More sharply,
$$
49(1-p'_2)p'_4\le p'_2,\qquad 100p'_2\le w_4,\qquad 100p'_1\le w_3.
$$
The first inequality follows from $Q'_1\le w_1<1$ and the predecessor-4 contribution to its quit payoff. The other two follow by continuing for the opposite partner's stop. Since player 2 quits with positive probability, $w_2=Q'_2\le1+98(p'_1+p'_4)$. For $w_4<100$ this gives
$$
w_2\le1+0.98w_3+\frac{2w_4}{100-w_4}.
$$
This restriction excludes the exact-cancellation example in the previous section as a continuation of another equilibrium step.

Nevertheless a genuine triple followed by a valid next step can strictly reduce the **net** opposite disparity, even to a terminal vector with all coordinates at least 1. For the first step set
$$
 d=1,\qquad b=3/4,\qquad c<1\text{ close to }1,\qquad
 a=(100c-1)/(99c).
$$
The first three players mix. Their indifference equations determine $w_1,w_2,w_3$, giving $w_2=(100c-1)/(ac)-98=1$. The second step has only player 2 mixing, with probability $1-w_1$. Prescribe its following vector by
$$
 z_1=z_2=1,\qquad z_3=w_3/w_1,\qquad z_4=99-z_3,
$$
and set $w_4=100(1-w_1)+w_1z_4$. These choices implement exactly the continue payoffs at the second step, and player 2 is indifferent since both $w_2$ and $z_2$ equal 1. In the limit $c=1$ the three successive vectors are
$$
 u=(1/2,1,51/2,74),\qquad
 w=(2/3,1,34,196/3),\qquad
 z=(1,1,51,48).
$$
At the first step player 4's deviation to Quit gives $1+98/4=51/2<74$. At the second step player 1's quit payoff is $1/3<2/3$, and both players 3 and 4 can quit for $1+98/3=101/3$, strictly below each prescribed payoff. All these inequalities persist for genuine triples with $c<1$ sufficiently close to 1. The limit terminal $z$ is a strictly positive mixture of the four singleton values: its sum is 101 and each coordinate exceeds one hundredth of its opposite partner's coordinate, which gives positive solutions to the two linear systems for opposite singleton weights. These conditions persist for $c<1$; in particular the terminal vector is feasible and every coordinate is at least 1. The intermediate and initial vectors are mixtures prescribed by the two steps. Their individual Never lower bounds based on opposite-partner incidence follow by backward induction through the two one-step optimality relations from the singleton mixture at $z$.

At the displayed limit the squared opposite imbalance decreases from $25^2+73^2=5954$ to $50^2+47^2=4709$. This strict decrease persists for $c<1$. The example therefore also rules out a two-step Euclidean expansion restricted to a next action that remedies all subunit payoffs. It establishes local feasibility through the two stages. Sustaining the vector $z$ afterwards remains a separate condition.

## A small-amplitude bound for consecutive adjacent pairs and triples

In this section indices run from 0 to 3. Let the continuing partner's prize be $H\ge100$, the high quitting prize be $H-1$, the low simultaneous prize be $-1$, and $K=H-2$. Consider consecutive dates with hazards $(x,y,z,0)$, with 0 and 1 active throughout. Player 2 may enter or leave the support at every date. Write $Y=V_0-1$, $A=V_1-1$, $W=V_2-1$, $F=HA$, and $L_k=\sum_{n<k}y_n$. Put $e=W_0+|F_0|+|Y_0|$. For $0<e<0.01/171$, every internal date satisfies $W\le171e$, and the sum of the middle player's hazards throughout the block is at most $166e$.

The same estimates control any finite prefix of an infinite block. In a limiting absorption path this discrete assertion applies to runs of consecutive atoms with the stated support.

The active equalities and player 2's quit inequality give
$$
Y=K(1-y)z-2y,\qquad A=K(1-z)x-2z,\qquad W\ge K(x+y-xy).
$$
The continue equations give
$$
Y'=-\frac{y+z+(H-1)yz}{(1-y)(1-z)},\qquad
1+A'=\frac{1+A}{(1-x)(1-z)},\qquad
1+W'=\frac{1+W-Hx}{(1-x)(1-y)} .
$$
Work through stages beginning at $W\le0.01$. Then $x,y\le0.01/K$ and
$$
z\le \frac{2y+Y_0^+\mathbf{1}_{n=0}}{K(1-y)}.
$$
In particular $z<0.00011$. The formula for $Y'$ yields $-Y'\le1.03 y+0.02 Y_0^+\mathbf{1}_{n=0}$. Indeed the denominator exceeds 0.9997, and $(H-1)y<0.0102$. Summing $Hz\ge 2y+Y$ now gives $H\sum_{n<k}z_n\ge0.97L_k-|Y_0|$. Since $1+A\ge1+A_0\ge0.99$ and $F'-F\ge0.99Hz$, we obtain
$$
F_k\ge0.96L_k-e,\qquad W_k\le e+1.02L_k .
$$
For the second inequality, use $W'-W\le1.02y-0.98Hx$, directly from its continue equation. When $F\ge0$ and $W>0$, we also have $Hx\ge F/H\ge0.98(F/W)y$. Consequently
$$
W'-W\le(1.02-0.96F/W)y .
$$
Active dates have $W>0$. At $L\ge20e$ the ratio is at least $0.91/1.07$, giving $W'-W\le0.25y$. The first crossing of $20e$ has $L\le21e$, since $y\le(e+1.02L)/98$. Telescoping thus gives $W\le23e+0.25L$. At $L\ge100e$ the ratio is at least $0.95/0.48$, so $W'-W\le-0.8y$. At the first crossing of $100e$, $L\le102e$ and $W\le49e$. Nonnegativity of $W$ at all internal dates gives $L\le164e$ there. The last hazard adds at most $2e$, and the upper bound $W\le e+1.02L$ also holds immediately after the last update. These estimates prevent a first crossing of $0.01$ when $171e<0.01$.

The active-0 hypothesis matters. For a finite block of singleton-1 dates, take $V=(1,1,1+u,H-2-u)$ initially with $0<u<0.001$. This is a singleton mixture. Its weights satisfy $\lambda_2=(H-1-u)/(H^2-1)$, $\lambda_0+\lambda_2=(2+u)/(H+1)$, $\lambda_3=(2+u)/(H^2-1)$, and $\lambda_1=1-\lambda_0-\lambda_2-\lambda_3$. At each date choose $y=W/(2K)$ and $x=z=0$ until $W$ first reaches 0.01. The recurrence $W'=(W+y)/(1-y)$ gives geometric growth from $u$, while $A=0$ and $Y'=(Y+y)/(1-y)\ge0$. Player 0 can quit for $1-2y$, and players 2 and 3 can quit for $1+Ky$. Their current values dominate these amounts throughout the block. Indeed player 3 begins above $H-3$, and the accumulated absorption probability $1-(1+u)/(1+W_{\mathrm{end}})$ is below 0.011. This mass is deducted from $\lambda_1$ only, keeping every residual continuation feasible. As $W'-W\le1.02y$ before the crossing, the accumulated middle hazard is at least $(0.01-u)/1.02$. Extending the block's final payoff by an equilibrium continuation is a separate condition.

### Extension through a prelude with only players 1 and 2 active

Consider a preceding block of $P_{12}$ and $S_1$ dates. The next atom either is $P_{01}$, or is $T_0$ and has a successor atom omitting 3. The size parameter $e$ is now measured at the start of the preceding block. The bound below also permits diffuse absorption solely by 1 between its dates.

Define $d=(W-Y)/(1+W)$. At each date in the preceding block, $x=0$, $A=-2z$, and the three continue equations give
$$
1+W'=\frac{1+W}{1-y},\quad 1+A'=\frac{1+A}{1-z},\quad
d'-d=\frac{z(H-1-Y)}{(1-z)(1+W)}
\le\frac{H(A'-A)}{1+A_0}.
$$
Here $W\ge0$, $0\le1+Y\le H$, and $A'=-z/(1-z)\le0$. Thus $d$ is nondecreasing and $-e\le d\le2e$ whenever $e\le0.01$. Over a diffuse segment of solo-1 absorption the two opposite values $1+W,1+Y$ grow by the same factor, and $A$ stays constant.

At the exit atom,
$$
Y\le\frac{W}{1+W}.
$$
For $P_{01}$ this follows from $Y=-2y$. At $T_0$, write $a,b,c$ for the odds of its three quitters. Its active equalities give $-Y'=b+c+(H+1)bc$ and $W'=(H-1)b-a(1+b)$. The lead's quit inequality at the next atom forces its middle hazard $y'\ge-Y'/2$. The absence of 3 there gives $W'\ge K y'$, whence
$$
c[1+(H+1)b]\le(H/K)b .
$$
In the pre-value $Y=K(1-y)z-2y$, use $z\le c$ and $(1-y)b=y$ to obtain
$$
Y\le\frac{Hy}{1+(H+1)b}-2y
\le\frac{Ky}{1+Ky}\le\frac{W}{1+W}.
$$
Consequently $(W/(1+W))^2\le d\le2e$ at exit. In particular $W\le\sqrt{2e}/(1-\sqrt{2e})$. The monotonicity of $W$ extends this bound over the entire preceding block. Its sum of middle hazards is bounded by $\log((1+W_{\rm exit})/(1+W_0))\le W_{\rm exit}$, using the corresponding additive log-survival length for diffuse solo-1 segments. Also $|HA_{\rm exit}|\le|HA_0|$ and $|Y_{\rm exit}|\le W_{\rm exit}+2e(1+W_{\rm exit})$. Thus the following $T_0,P_{01}$ amplitude estimate applies with an entry parameter of order $\sqrt e$, uniformly in $H$.

For the main block of consecutive $T_0,P_{01}$ dates one can use just $W_0$ as a small parameter. The proof uses only the negative part of $F_0$. If the block has two or more dates then its first date satisfies $-2W_0/K\le Y_0\le W_0/(1+W_0)$, by the exit inequality above or the $P_{01}$ identity. Consequently $H(-A_0)^+\le2Hz_0\le2.2W_0$ for $W_0\le0.01$. A single date already has $y\le W_0/K$ and $W'\le W_0+1.02y$. In the preceding block with $x=0$, the inactive lead's quit inequality gives $K(1-y)z\le Y+2y$. Thus its initial $H|A_0|=2Hz_0$ is controlled by a constant times $|Y_0|+W_0/K$. When the initial $Y_0\le0$, this inequality also gives $|Y_0|\le2W_0/K$.

## Continuation of periodic solutions under payoff perturbations

Fix an arbitrary ordinary quitting game, a period $P$, and a support at each date. Suppose each prescribed positive hazard lies strictly between zero and one. Write $q$ for the vector of these hazards and $r$ for the terminal payoff table. For every player require a positive probability of some rival quitting within one period when that player always continues. On any compact parameter box inside this region that probability has a positive minimum. Against every unilateral history-dependent deviation the probability of remaining live for $kP$ dates is then at most $(1-\gamma)^k$, where $\gamma>0$ is that minimum.

For each player and phase, value perpetual continuation against the prescribed rivals by $C_{it}(q,r)$. These functions are rational in the hazards and linear in the terminal table. Indeed, one period contributes its expected terminal reward and resets to the same phase with survival probability strictly less than one. Write $Q_{it}(q,r)$ for the payoff of quitting there. Form the square system $G_{it}=C_{it}-Q_{it}$ on the positive hazards. At a zero, require $C_{it}>Q_{it}$ at every excluded hazard. Perpetual continuation is then optimal by one-step verification and geometric absorption. At each positive hazard both actions are optimal, yielding an exact periodic terminal Nash equilibrium. Bounded live rewards change expected long-horizon averages relative to expected terminal rewards by $O(1/N)$, uniformly over deviations, by the same geometric bound.

If a bounded open neighborhood of hazards has nonzero Brouwer degree for $G$, has no boundary zeros, and its closure preserves all the stated strict conditions, every sufficiently close terminal payoff table has a periodic equilibrium on that support word. Degree also continues along any homotopy retaining these boundary and strict conditions. The neighborhood and its boundary are taken in the space of **all** supported hazards over the entire period.

A cyclic reduction can certify the parity of this degree. Suppose an order-four rotation acts on both variables and equations by the same permutation action, the box is invariant, and the full map is equivariant at the reference table. Then its degree modulo two equals the degree modulo two in the rotation-fixed subspace. For an involution, first perturb equivariantly so that its restriction to the fixed subspace has regular zeros. There are finitely many. At each fixed zero, the derivative preserves the fixed and anti-invariant subspaces. Arbitrarily small equivariant perturbations of the derivative on the anti-invariant subspace make the full derivative invertible while preserving the restriction. Isolate those zeros and perturb the remaining map in pairs of disjoint neighborhoods on the free part to achieve transversality. Its remaining zeros occur in pairs. Counting modulo two proves the involution assertion. Apply it to the square of the rotation and then to the induced involution on that square's fixed subspace. This argument still requires the full boundary to be zero-free.

For example, assign zero to a continuing player at every absorption. Give a quitting player the number of quitting cyclic neighbors minus one. In the rotationally invariant stationary subspace the fully mixed solution satisfies $2p-1=0$. In the full space the equations are $p_{i-1}+p_{i+1}=1$, since perpetual continuation always pays zero. The solutions through $p_i=1/2$ form a continuum. Adding any positive constant to player 0's quitting payoffs makes the equations of players 0 and 2 inconsistent. This excludes full mixing in every phase of any finite period. Consequently a simple reduced solution alone cannot justify continuation to asymmetric games.

Uniform rival absorption is itself a substantive restriction. In the table paying $-1$ to quitters and zero to everyone else, including on endless play, any properly absorbing profile has total expected payoff at most $-1$. In a sup-norm perturbation of its terminal table of size $\delta$, each player can guarantee at least $-\delta$ by always continuing, and a properly absorbing profile has total payoff at most $-1+n\delta$. Some player's regret is therefore at least $1/n-2\delta$. All waiting is an equilibrium for $\delta<1$ when the endless payoff remains zero.

## What remains open in this argument

The small-amplitude bounds use an entry hypothesis. They permit periodic calendars whose rotations occur at larger payoff differences.

A sequence of approximate equilibria can have vanishing stage hazards over many dates. The fully mixed expansion is a statement about exact one-step indifference; tiny mixing probabilities do not imply approximate indifference in the action-specific payoff comparison. The uniform regret bound for common hazards above avoids that problem by a direct stopping-date deviation. To extend the two-team calculation to all partner-symmetric vanishing-regret profiles one must justify symmetry-preserving convergence of the equilibrium conditions at diffuse portions of a limiting absorption path. The exact ordinary-profile result proved here does not require that step. [Ashkenazi-Golan, Krasikov, Rainer and Solan, §§3–4](https://link.springer.com/article/10.1007/s10107-022-01807-6)
