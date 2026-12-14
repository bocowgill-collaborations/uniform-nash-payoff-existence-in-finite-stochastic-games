# Fifth-player boundary selection and a feasible crossing

Consider the [positive fifth-only receipt game](uniform-subgame-perfection-positive-reset.md). The four core players are in cyclic order $A,B,C,D$. Opposite players are partners. A core singleton pays its owner zero, its partner four, and the other core players minus one. Against two or more core rivals who quit, a core player that waits receives $K=3600$. Against a nonempty set of core rivals who quit, joining adds $10$ if the cyclic predecessor quits and subtracts $30$ for each other rival who quits. These core receipts are independent of player 5's action. If only player 5 quits, the four core players get $b>0$ and player 5 gets zero. Player 5 gets $1$ on a core singleton and $-M$ on a core collision. Below $M=K=3600$. The all-Wait flows are $-1$ for the core and $1$ for player 5.

Write $(u,w_5)$ for the vector paid at unanimous Wait in a one-shot game. Let $p=(p_A,p_B,p_C,p_D)$ and $f$ be the independent quit probabilities. Write $C_0=\prod_i(1-p_i)$, $H=1-C_0$, and $X=\Pr(\text{at least two core quits})$. Player 5's expected core exit receipt is $z(p)=H-(M+1)X$. Its gain from Quit over Wait is $-C_0 w_5$, and its one-shot payoff is $z(p)+(1-f)C_0w_5$. For core player $i$, put $P_i=\prod_{j\ne i}(1-p_j)$ and $S_i=\sum_{j\ne i}d_{ij}p_j$, where $d_{ij}=10$ for its predecessor and $-30$ otherwise. Its gain from Quit over Wait is

$$
g_i(f,p)=S_i-P_i\bigl(fb+(1-f)u_i\bigr).
$$

Write $Q_i(p)$ for its payoff from immediate Quit. If it quits with positive probability in a Nash product, its one-shot payoff is $Q_i(p)$.

No core Nash product at any $(u,f)$ has a certain quitter. If $j$ quits surely, each other core player apart from $j$'s successor has $P_i=0$ and $S_i\le-20$, hence waits. The successor then has $S_i=10$ and $P_i=0$, so quits surely. Now $j$ faces only that sure successor, giving $S_j=-30$ and $P_j=0$. Also, at $f=1$ the unique core Nash product is $p=0$. Indeed, if any $p_i>0$ then Nash optimality gives $p_i g_i\ge0$ for every $i$, whereas

$$
\sum_i p_i g_i
= -b\sum_i p_iP_i+\sum_{i<j}(d_{ij}+d_{ji})p_i p_j<0.
$$

Here all $P_i>0$ and $d_{ij}+d_{ji}\le-20$.

## Selection at a zero fifth quote

**Proposition.** Suppose $w_5=0$ and $\min_i u_i<0$. There is a one-shot Nash product with positive core hazard whose before value has a nonnegative fifth quote and some nonpositive core quote. If every core Nash product at $f=0$ has $z(p)<0$, the product can be chosen with $0<f<1$ and $z(p)=0$. In this case at least one active core player receives at most $-5/(2\cdot3601)$.

If there is a core Nash product at $f=0$ with $z(p)\ge0$, select it. It has positive hazard because at $p=0$ a core player with $u_i<0$ would strictly prefer Quit. Otherwise compactness of the core Nash set at $f=0$ gives $\max z<0$ there. Let $\Pi$ be projection onto $[0,1]$. For $\delta>0$ sufficiently small, use Brouwer's theorem for the continuous map on $[0,1]^5$ with core coordinates $\Pi(p_i+g_i(f,p))$ and fifth coordinate $\Pi(f-z(p)-\delta)$. At a fixed point the core product is Nash. The case $f=0$ would require $z(p)+\delta\ge0$, contrary to the strict margin. The case $f=1$ would force $p=0$ and then its fifth update would be $1-\delta$. Consequently $0<f<1$ and $z(p)=-\delta$.

Let $P_1$ denote the probability of exactly one core quit. When $C_0>0$,

$$
P_1=C_0\sum_i\frac{p_i}{1-p_i}\ge C_0\sum_i p_i\ge C_0H.
$$

Hence $X=H-P_1\le H^2$. This inequality also holds when $C_0=0$, since then $H=1$. At the fixed points $z(p)=-\delta<0$ implies $H>1/(M+1)$. Along a convergent subsequence as $\delta\downarrow0$, the limit is core Nash and has $z(p)=0$ and $H\ge1/(M+1)$. The bound on $H$ excludes $f=1$. The original strict margin excludes $f=0$. Since $w_5=0$, player 5 is indifferent, which verifies the selected product in the original one-shot game.

For either construction, a sole active core player receives zero. If there are at least two active core players, put $\chi=X/H$. The condition $z(p)\ge0$ gives $\chi\le1/3601$. All core quit probabilities are below one. Write $e_j$ for the elementary symmetric sums of their odds $p_i/(1-p_i)$. Thus the probabilities of one, two, three, and four core quits are $C_0e_j$ for $j=1,2,3,4$, respectively. The collision bound and Newton's inequalities give

$$
\frac{e_2}{e_1}\le\frac{\chi}{1-\chi}\le\frac1{3600},
\qquad
\frac{e_3}{e_2}\le\frac49\frac{e_2}{e_1}\le\frac1{8100},
\qquad
\frac{e_4}{e_2}\le\frac1{8100\cdot21600}.
$$

For the last inequality use $e_4\le (3/8)e_3^2/e_2$, which also covers $e_3=0$. Conditional on a core pair quitting, the sum of their two receipts is $-22$ for adjacent players and $-52$ for partners. A triple's quitters receive $3K-100$ in total, since it contains two adjacent pairs and one opposite pair. The full coalition receives $4K-200$. Since the expected sum of receipts to core quitters is $\sum_i p_iQ_i(p)$, these bounds give

$$
\frac{\sum_i p_iQ_i(p)}{C_0}
\le -22e_2+10700e_3+14200e_4
\le -20e_2.
$$

Writing $P_2=C_0e_2$, the same bounds give $X\le2P_2$. Also $\sum_i p_i\le4H$. Therefore some active core player's before value satisfies

$$
Q_i(p)\le \frac{-20P_2}{\sum_i p_i}\le -\frac52\chi.
$$

This is negative when there are at least two active core players. At the interior fifth choice $z=0$ and $H>0$ give $\chi=1/3601$, proving the stated bound. $\square$

If the starting quote is a convex combination of terminal prizes, the selected output stays in that convex hull. This follows by expanding the one-shot payoff as a mixture of current terminal prizes and the starting quote.

## A physical singleton payoff at a positive fifth quote

**Proposition.** At $(u,w_5)=R(\{A\})=(0,-1,4,-1;1)$ every one-shot Nash product has a strictly negative fifth before value. In particular, one cannot select a safe output at every point in the convex hull of physical terminal prizes with $w_5\ge0$ and some nonpositive core coordinate.

The absence of a certain core quitter gives $C_0>0$, so the positive $w_5$ forces $f=0$. For any active core player, $g_i(0,p)=0$. An empty core support is impossible because $u_B=u_D=-1$. With a sole actor, indifference requires that its core timeout be zero, so only $A$ could act. Its successor $B$ would strictly prefer Quit, since $S_B=10p_A>0$ and $u_B=-1$.

If two core players are active, $A$ cannot be one of them. With $u_A=0$, a single positive rival hazard makes $S_A$ nonzero. In support $\{B,D\}$, each actor's indifference equation is $-30q+(1-q)=0$ in the other actor's hazard $q$. Both hazards are $1/31$. In support $\{B,C\}$, player $B$'s equation gives $p_C=1/31$, while $C$'s equation is $10p_B=4(1-p_B)$, giving $p_B=2/7$. In support $\{C,D\}$ the joining term of $C$ is negative and cannot equal $4P_C$. Both possible pairs are Nash. For $\{B,D\}$ the two inactive joining terms are $-20/31$, and both inactive timeouts are nonnegative. For $\{B,C\}$ the inactive $A$ has $S_A<0=u_A$, while $D$ has $S_D=-30(2/7)+10/31<-1\le -P_D$.

If at least three core players are active, let $a_*$ be the largest hazard. There is a different active player $i$ that is not its owner's successor. For that player $S_i\le-20a_*$ and $P_i\le1-a_*$. Since $u_i\ge-1$, indifference implies $-20a_*\ge S_i=P_iu_i\ge-(1-a_*)$, so $a_*\le1/21$. In particular $C$ cannot be active, because $S_C\le10/21<4(20/21)^3\le4P_C$. Thus the support must be $\{D,A,B\}$. Put $d=p_D$, $a=p_A$, and $c=p_B$. The three indifference equations reduce to

$$
d=3c,\qquad 31(a+c)-ac=1,\qquad (9+3c)a+1-93c=0.
$$

The first equation uses $u_A=0$. Substitute $a=(1-31c)/(31-c)$ from the second into the third and multiply by $31-c>0$. This gives $40-3160c=0$. Hence $c=1/79$, $d=3/79$ and $a=1/51$. The inactive $C$ has $S_C=10c-30(a+d)<0$ and $u_C=4$, so it waits.

The three products have respective collision probabilities $1/961$, $2/217$, and

$$
ac+ad+cd-2acd=463/318291.
$$

Each is larger than $1/3601$. At $w_5=1$ and $f=0$, the fifth before value equals $1-3601X$, so it is strictly negative for every one-shot Nash product at the specified continuation. The exclusion persists in some neighborhood of the vertex. Otherwise compactness would give a convergent sequence of Nash products at timeouts approaching the vertex with nonnegative fifth outputs. The Nash inequalities and fifth output are continuous, contradicting the strict inequality at every limiting product. $\square$

The three crossing products exhaust the one-shot fixed-point index at this quote. Use the projection map with each coordinate updated by its own Quit gain. Every inactive action has strictly negative gain at these products. In a neighborhood the corresponding fixed-point equations are their input coordinates set to zero. In the active coordinates the fixed-point equations are the negatives of the gains, so the local index is the sign of the determinant of the negative active gain Jacobian. The pair supports have active Jacobians with zero diagonals and off-diagonal entries $(-31,-31)$ and $(-31,14)$, giving indices $-1$ and $+1$, respectively. On the triple in order $D,A,B$ the matrix is

$$
\begin{pmatrix}
0&-31+c&-31+a\\
10&0&-30\\
-31+a&9+d&0
\end{pmatrix}.
$$

Both nonzero permutation terms in its determinant are negative, giving index $+1$. The three indices sum to one, and all three outputs violate the fifth floor. The global proof's output-component isolation therefore cannot use that floor on the full feasible region. [Schiffner's selection and isolation step](https://github.com/yannikoleschiffner-afk/uniform-equilibrium-lean/blob/9c93bc389c495acb735b50c60b9b61b27c2cc965/lean/QuittingGames/Topology.lean#L193-L220)

The same vertex lies outside the one-shot Nash image of the physical payoff hull. If a Nash output equaled $R(\{A\})$, equality at the maximum fifth receipt $1$ would require every positive-weight terminal prize and any surviving quote to have fifth coordinate $1$. Since no core player quits surely, this rules out $f>0$ and leaves positive survival. Among prizes with fifth coordinate $1$, only $R(\{A\})$ reaches $4$ for $C$. The surviving quote would therefore have to be $R(\{A\})$ itself, contrary to the crossing calculation. The one-shot Nash image is compact by closedness of the Nash graph, so it also excludes a neighborhood of the vertex.

## A crossing after one safe step

The full-region selection failure persists after restricting to the image of a single safe step. Start with the core singleton mixture that gives $79/192$ weight each to $A,C$ and $17/192$ each to $B,D$. Its vector is

$$
w=(47/32,-15/32,47/32,-15/32;1).
$$

At $w$, the pair $B,D$ can each quit with probability $p=1/65$ while the other players wait. For each actor $S_i=-30p=-(15/32)(1-p)=P_iw_i$. The two inactive core players have $S_i=-20p$ and positive timeouts. Player 5 strictly prefers Wait. The active players' payoffs are $-26p=-2/5$. An inactive core player receives the raw waiting contribution $-2p(1-p)+Kp^2$ plus $(1-p)^2(47/32)$ on survival. The fifth payoff is $1-3601p^2$. The resulting quote is

$$
u=(9488/4225,-2/5,9488/4225,-2/5;624/4225).
$$

This output has a positive fifth coordinate and two negative core coordinates. At $u$ player 5 again waits. At least two core players must be active, since the negative coordinates rule out all Wait and a sole actor must have a zero timeout. If at least three are active, the argument above bounds the largest hazard by $1/21$. Then neither $A$ nor $C$ can mix because its timeout exceeds $2$ and $S_i\le10/21<2(20/21)^3$. This rules out three or more. The pair $\{B,D\}$ has both hazards $q=1/76$ from $-30q=-(2/5)(1-q)$. A pair with a positive and a negative timeout must have the negative-timeout player as the predecessor, since the positive-timeout player needs a positive joining gain. These are $\{B,C\}$ and $\{D,A\}$. The hazard of the positive-timeout player is again $q=1/76$. The negative-timeout player has hazard $h=9488/51738>q$, from $10h=(9488/4225)(1-h)$. The pair of positive-timeout players cannot mix since they are partners with negative joining gains.

For either possible hazard pattern the next fifth payoff is at most its value at $(q,q)$. Indeed, writing $u_5=624/4225$, with one hazard fixed at $q$ it is

$$
u_5+(1-u_5)(q+h-qh)-3601qh.
$$

The slope in $h$ is $(1-u_5)(1-q)-3601q<0$. At $(q,q)$ the displayed value is at most $624/4225+151/5776-3601/5776<0$. Thus every Nash output from $u$ crosses, although $u$ was itself reached by a safe Nash step from a physical quote. $\square$

These examples refute selection on the full feasible region and on its image after one safe step. A smaller recurrent region could avoid both, or a proof could replace a crossing while preserving the continuation comparisons. No solver or Lean verification was used.
