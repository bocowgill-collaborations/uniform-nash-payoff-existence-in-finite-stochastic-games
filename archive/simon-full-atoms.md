# Fully mixed dates in Simon’s four-player quitting game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

Players are indexed modulo four. A continuing player receives 100 if the opposite player quits and zero otherwise. A quitter receives −1 if the successor quits, 99 if the successor continues and another player quits, and 1 if quitting alone. Perpetual continuation pays zero. The statements below concern exact terminal-payoff Nash equilibria with independent behavioral strategies. [Simon, *A Topological Approach to Quitting Games*, pp. 2–3](https://citeseerx.ist.psu.edu/document?doi=371c8455e3b6005dff0d24cab8f4fb3bfdab1783&repid=rep1&type=pdf)

## Payoffs before and after a date

Let $p_i$ denote the current quitting probability, $r_i=1-p_i$, and $R_i=\prod_{j\ne i}r_j$. Write $U_i,W_i$ for the current and next expected payoffs conditional on survival. Quitting immediately gives $Q_i=-1+100r_{i+1}-98R_i$. Continuing gives $100p_{i+2}+R_iW_i$. At a fully mixed date all three expressions for player $i$’s payoff coincide. In particular

$$
 U_i=Q_i,\qquad W_i=\frac{100(r_{i+1}+r_{i+2})-101}{R_i}-98.
$$

There is no certain quitter at any reached date. If $i$ quits surely, the partner strictly continues (100 exceeds every quitting payoff) and the predecessor strictly continues (quitting pays −1). The successor then strictly quits for 99. Player $i$ would earn −1 and could obtain zero by continuing. Thus every finite survival history is reached with positive probability, and continuation play is an equilibrium there. All continuation values are nonnegative because never quitting pays at least zero. Absorption occurs almost surely. Indeed, presample each player’s intended quitting date, independently. Replacing an intended infinite date by a deterministic date tending to infinity gains 1 on perpetual continuation, and on every path with finite absorption the payoff change eventually vanishes. Bounded convergence and Nash optimality give the claim.

Every reached continuation has total payoff at least 101. A singleton pays total 101, an adjacent double 298, an opposite double 198, a triple 197 and a quadruple −4. Denote their date probabilities by $P_1,P_{2a},P_{2o},P_3,P_4$. Expected terminal welfare on the date less 101 times its absorption probability equals

$$
197P_{2a}+97P_{2o}+96P_3-105P_4.
$$

If all players mix, $W_i\ge0$ implies $p_{i+1}+p_{i+2}<0.99$, hence $\sum_i p_i<1.98$. The arithmetic–harmonic mean inequality gives $P_3/P_4=\sum_i(1-p_i)/p_i>4$. At all other dates $P_4=0$. Sum the nonnegative excesses weighted by survival, using almost sure absorption.

## A fully mixed date requires every current payoff to exceed 1

Assume $U_{m-1}\le1$ and write the hazards starting at $m$ in cyclic order as $(P,X,Y,Z)$. The quitting formula gives $X+Y-XY\le P/[49(1-P)]$. For any fully mixed date there is also the identity

$$
(W_i-1)R_i=99p_{i-1}r_{i+1}r_{i+2}-p_{i+1}-p_{i+2}-99p_{i+1}p_{i+2}.
$$

For $i=m-1$ its right side is at most $(50/49)P-100X$. Since $W_{m-1}\ge0$, this gives $X\le P/98+R_{m-1}/100\le P/98+(1-P)/100<0.0103$. For $i=m+2$, nonnegativity gives

$$
Z[2+98P+98X(1-P)]\le1-2P+98X(1-P).
$$

Consequently $P<0.67$. Since $X\le P/[49(1-P)]$, the last displayed numerator is at most 1, hence $PZ\le1/98$. The original bound on $X+Y-XY$ now gives $Y<0.043$.

Suppose $H=\max(P,Z)\ge0.3$. The smaller of $P,Z$ is below $0.035$, so the other three hazards are at most $0.043$. The displayed identity bounds $W_i-1\le99p_{i-1}/(1-p_{i-1})$. Hence all but at most one coordinate of $W$ are below $5.45$. Let $q$ be the hazards at the next date. The option to continue gives $W_i\ge100q_{i+2}$, so all but possibly one $q_j$ are at most $0.0545$. For this index $j$, $W_{j+1}\le5.45$, and the option to quit gives

$$
5.45\ge W_{j+1}\ge 1-2(0.0545)+98q_j(1-0.0545).
$$

Thus every $q_i<0.055$, implying $W_i\ge1-2q_{i+1}>0.89$. Applying this bound in the identity for $m-1$ improves the earlier estimate to $X\le P/98+0.0011(1-P)$. For $m+2$ it gives $P+Z\le99X(1-P)+0.11(1-P)$. Combining the inequalities yields

$$
\frac{P(99P-1)}{98}\le0.11(1-P)[1+0.99(1-P)].
$$

This fails at $P=0.4$, and the left side increases and the right side decreases thereafter. Also $Z\ge0.3$ would imply $P<0.035$ and $Z\le(99/49-1)P+0.11<0.15$. Therefore $H<0.4$, including the case $H<0.3$.

If $H\le0.11$, then $P+Z\le0.22$. Otherwise $P+Z\le H+1/(98H)<0.426$, by convexity and the endpoint values on $[0.11,0.4]$. It follows that $\sum_i p_i<0.480$. But $Q_i\le1+98(p_{i-1}+p_{i+2})$ and all players mix, giving $\sum_i U_i<4+196(0.480)<99$. This contradicts the welfare floor of 101.

At a partially active date choose an active player $i$ whose predecessor is inactive. The identity for $W_i$ holds for this player. It gives $W_i<1$ if there is any other active player and $W_i=1$ otherwise. Dates with no quitting preserve all payoffs. A fully mixed date can therefore occur only before the first partially active date with positive absorption. The same boundary obstruction applies to a proposed finite burst immediately following a continuous solo segment when its limiting value equations and welfare floor hold. The solo player’s payoff at the end of that segment is 1.

## Exclusion of infinite fully mixed play

On this tail put $h_t=\sum_i p_i^t$. The welfare floor and the upper bound on $Q_i$ give $h_t\ge97/196$. If every hazard on the tail is at most $b$, the two indifference formulas imply

$$
\sum_i (U_i^t-1)\ge[98(1-b)(2-b)-2]h_t,
\qquad \sum_i(W_i^t-1)\le\frac{99}{1-b}h_t.
$$

The first bound uses $xy\le b(x+y)/2$ for the predecessor and partner hazards. As $W_i^t=U_i^{t+1}$, these inequalities force geometric decay of $h_t$ whenever $98(1-b)^2(2-b)-2(1-b)>99$. In particular the hazards cannot all remain below $0.23$. More generally, their limit superior is at least the unique root in $(0,1/2)$ of the corresponding equality. The inequality is strict on the left of that root.

**Symmetric partners.** Suppose opposite players have identical hazards at every date of a fully mixed tail. Let $x,y$ be the two current quitting odds, $u=x+y$, and $v=xy$. Write $U_A,U_B$ for the two current payoffs and $W_A,W_B$ for their continuations. Subtracting the two quitting payoffs gives

$$
 |U_A-U_B|=|x-y|\frac{2+100(u+v)}{(1+u+v)^2}\le26|x-y|.
$$

The bound follows from $26(1+t)^2-(2+100t)=26(t-12/13)^2+24/13>0$. For the two continuing payoffs the earlier identity gives

$$
 W_A-1=99y-(1+y)(u+101v),\qquad
 W_B-1=99x-(1+x)(u+101v).
$$

Both left sides are positive because the next date is fully mixed. Thus $u+101v<99\min(x,y)/(1+\min(x,y))$, in particular $\min(x,y)<1$. Subtraction yields $|W_A-W_B|>49.5|x-y|$ when $x\ne y$. The absolute payoff difference expands by a factor at least $49.5/26$ at each date until it exceeds the payoff bound. It must therefore vanish at every date, so $x=y$ throughout.

Now let $p$ be the common hazard and $r=1-p$. The current payoff is $Q=-1+100r-98r^3$. Continuing until an opponent quits against a stationary repetition of this date would yield $F=100/(1+r+r^2)$. For $p\le1/6$ we have $Q\le1+194p\le100/3<F$. For $p\ge1/6$ we have $Q\le1+98\max_{0\le t\le1}(t-t^3)=1+196/(3\sqrt3)<39<F$. Indifference gives $U-W=(1-r^3)(F-Q)/r^3>0$. Welfare bounds $p\ge97/784$ at every such date, and $W\ge0$ bounds $p<0.495$. On this compact interval the decrease is bounded away from zero, which excludes an infinite fully mixed tail with symmetric partners.

**Asymmetric partners.** Put $A=(r_0+r_2)/2$, $B=(r_1+r_3)/2$, $X=r_0r_2$, $Y=r_1r_3$, $P=XY$, $c=0.98$ and $d=1.01$. For $z=(r_0-r_2,r_1-r_3)^\mathsf T$ and $\Delta U=(U_0-U_2,U_1-U_3)^\mathsf T$, with $\Delta W$ defined likewise, direct subtraction gives

$$
\Delta U=100Mz,\qquad \Delta W=(100/P)Kz,\qquad
M=\begin{pmatrix}cY&1\\-1&cX\end{pmatrix},\quad
K=\begin{pmatrix}B-d&A\\-B&A-d\end{pmatrix}.
$$

Feasibility gives $A,B>1/2$. Indeed, multiplying the strict lower bounds $p_{i-1}r_{i+1}r_{i+2}>p_{i+1}p_{i+2}$ from $W_i>1$ for $i=0,2$ yields $P>p_0p_2=1-2A+X$. The other pair gives the bound for $B$. Other necessary constraints are $X\le A^2$, $Y\le B^2$, $A+B\le2-97/392$ and $-4+200(A+B)-196(AY+BX)\ge101$.

We show that $H=K^\mathsf TK-P^2M^\mathsf TM$ is uniformly positive definite. Relabeling the pairs, assume $A\le B$. Put $s=A+B$, $t=B-A$ and $F(v)=v^2+(d-v)^2$. We use the closed bounds $1.01\le s\le1.753$, $0\le t\le0.5$ and $1/2\le A,B\le1$. The lower bound on $s$ follows by summing the four inequalities $r_{i+1}+r_{i+2}>1.01$. Write $D=AB+(d-A)(d-B)=\det K$. Expanding the determinant gives

$$
 \det H=D^2-P^2T+P^4(1+c^2P)^2,\qquad
 T=F(A)(1+c^2Y^2)+F(B)(1+c^2X^2)-2dc\,t(Y-X).
$$

For $P>0$ we have $D\ge AB\ge\sqrt P$ and $P\le(s/2)^4<0.60$. Thus

$$
 (D/P)^2+P^2(1+c^2P)^2\ge g(P),\qquad
 g(v)=1/v+v^2(1+c^2v)^2.
$$

For $v\le0.4$ the right side exceeds $2.50$. For $0.4\le v\le0.60$, convexity and the tangent at $v=0.54$ give the same strict bound. In fact, substitution gives $g(0.54)>2.52$ and $-0.10<g'(0.54)<0$, hence $g(v)>2.514$ on this interval.

For the upper bound on $T$, observe that $Y\ge2B-1=B^2-(1-B)^2$ because $r_1,r_3\le1$. Thus $Y-X\ge st-(1-B)^2$. Together with $X\le A^2$ and $Y\le B^2$, this gives

$$
 T\le F(A)(1+c^2B^4)+F(B)(1+c^2A^4)-2dc\,s t^2+2dc\,t(1-B)^2 .
$$

The first three terms on the right sum to

$$
 F_0(s)+t^2\bigl(C_2+C_4t^2+c^2t^4/16\bigr),\qquad
 F_0(s)=(s^2-2ds+2d^2)(1+c^2s^4/16),
$$

where

$$
 C_2=1-2dc\,s+c^2(-s^4/16-ds^3/4+3d^2s^2/4),
 \qquad C_4=c^2(-s^2/16+3ds/8+d^2/8).
$$

For $1\le s\le1.76$ one has $C_2\le0.70+0.736s^2-1.97s<-0.48$ by convexity of the quadratic and its endpoint values. Also $C_4<0.80$. Since $t\le0.5$, the coefficient multiplying $t^2$ is negative. Both positive factors defining $F_0$ are increasing for $s\ge d$. When $s\le1.65$, we therefore have $T<F_0(1.65)+0.25<2.32$. For $s\ge1.65$, we have $t\le2-s\le0.35$ and $1-B\le1-s/2\le0.175$, giving $T<F_0(1.753)+0.022<2.492$. This proves $\det H>0$ for $P>0$. It also holds at $P=0$ since $D\ge AB\ge1/4$.

Finally, $\operatorname{tr}H=F(A)+F(B)-P^2(2+c^2X^2+c^2Y^2)$. For $s\le1.65$ this is at least $d^2-4(0.825)^8>0$. For $s\ge1.65$ it is at least $1.65^2-2d(1.65)+2d^2-4(0.877)^8>0$. Thus $H$ is positive definite on the closed parameter domain above. Compactness gives a common lower eigenvalue bound $\rho>0$. Since $P^2\lVert M\rVert^2$ is uniformly bounded, some $\eta>0$ satisfies $\lVert Kz\rVert\ge(1+\eta)P\lVert Mz\rVert$ throughout this domain.

Consequently $\lVert\Delta W\rVert\ge(1+\eta)\lVert\Delta U\rVert$ at every date of an infinite fully mixed tail. Bounded continuation payoffs imply $\Delta U=0$ throughout. Since $\det M=1+c^2P>0$, opposite partners must have equal hazards at every date. The symmetric-partner argument excludes this possibility.

**Conclusion.** After removing empty dates, there is a common finite bound on the length of a fully mixed run over all exact equilibrium profiles. Otherwise extract a subsequence of runs of increasing length for which every fixed date’s hazards and continuation values converge. Both indifference equalities, the welfare floor and $W_i\ge1$ pass to the limit. The survival factors satisfy $r_i\ge0.01$. If a limiting $p_i$ is zero, the identity for $W_{i+1}-1$ forces $p_{i+2}=p_{i+3}=0$. Applying it to $W_{i+3}-1$ then also forces $p_{i+1}=0$, contradicting $\sum_jp_j\ge97/196$. Thus the limiting run is infinite and fully mixed. The asymmetric expansion used closed bounds, and the symmetric expansion still holds with $W_i\ge1$. Both arguments therefore apply to the limit and yield a contradiction. Since fully mixed dates cannot recur after a partially active date, the bound applies to their total number. Equilibria with partially active dates remain possible. Applying the exact-path arguments to general approximate Nash sequences requires a separate limit argument.
