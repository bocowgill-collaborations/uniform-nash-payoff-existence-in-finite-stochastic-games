# An exact rotating equilibrium on the five-player reciprocal ring

Number the players modulo five. Player $i$ earns zero from its own solo quit, $K$ from the solo quit of $i+1$, $\eta$ from the solo quit of $i-1$, and $-1$ from either other solo quit. A nonempty quitting coalition earns the arithmetic mean of its singleton vectors. In the [reciprocal ring example](luce-odd-reciprocal-ring.md), $K>2$ and $0<\eta<1$, and no stationary profile is even asymptotically optimal. The theorem below supplies exact nonstationary terminal Nash profiles on a range of those same games.

**Theorem.** For every fixed $0<\eta\le1$, all sufficiently large $K$ admit an exact five-phase periodic terminal equilibrium. More uniformly, for every $\lambda_0>11/4$, there is $K_0$ such that all $K\ge K_0$ and $\lambda_0/K\le\eta\le1$ admit such an equilibrium. The profile gives a uniform Nash equilibrium payoff for arbitrary bounded live rewards. The five players use independent randomization and may unilaterally deviate at any public history.

## Two equalities

At phase $s$ only $s$ and $s+2$ may be scheduled to quit. They use odds $x,y$ respectively, both strictly positive and finite. After a surviving phase, decrease $s$ by one modulo five. All statements about behavior at other dates are incentive comparisons, not restrictions on available deviations. Rotation symmetry makes checking player 0 sufficient. The sequence of phases is $0,4,3,2,1,0,\ldots$.

Write $V_s$ for player 0's expected terminal payoff at the start of phase $s$. Let
$$
 Z=(1+x)(1+y),\qquad X=x(1+y/2),\qquad Y=y(1+x/2).
$$
At a phase where player 0 is an outsider, the unnormalized contribution from the two scheduled actors is $B_s=A_{0,s}X+A_{0,s+2}Y$. If it waits, $V_s=(B_s+V_{s-1})/Z$. In particular,
$$
 B_4=\eta X+KY,\qquad B_2=-X+\eta Y,\qquad B_1=KX-Y .
$$
At phase 0, quitting earns $-y/[2(1+y)]$ and waiting earns $(-y+V_4)/(1+y)$. At phase 3, quitting earns $-x/[2(1+x)]$ and waiting earns $(-x+V_2)/(1+x)$. Indifference therefore prescribes
$$
 V_0=-\frac{y}{2(1+y)},\quad V_4=\frac y2,\quad
 V_3=-\frac{x}{2(1+x)},\quad V_2=\frac x2.
$$
All five Bellman equations then hold exactly if
$$
 \frac{y Z}{2}=B_4-\frac{x}{2(1+x)},\qquad
 \frac{xZ^2}{2}=ZB_2+B_1-\frac{y}{2(1+y)} . \tag{1}
$$
Indeed the first equation gives $V_4$ from $V_3$ and the second gives $V_2$ from the two successive recursions through $V_1,V_0$. The periodic honest signed-value recursion has a unique solution since one complete period has survival strictly below one.

## Positive solutions and the inactive comparisons

Set $h=1/K$ and $v=hy$. Multiplying (1) by $2h^2$ gives the smooth equations
$$
 \begin{aligned}
 v(1+x)(v+h)&=\eta h x(2h+v)+v(2+x)-\frac{h^2x}{1+x},\\
 x(1+x)^2(v+h)^2&=(1+x)(v+h)[-x(2h+v)+\eta v(2+x)]\\
 &\hspace{18mm}+x(2h+v)-h v(2+x)-\frac{h^2 v}{h+v}.
 \end{aligned} \tag{2}
$$
At $h=0$, for $v>0$ the first gives $v=(2+x)/(1+x)$, with nonzero derivative with respect to $v$ in the original equation. The second then reduces, after division by positive factors, to
$$
 \eta=x-\frac{x}{(2+x)^2}. \tag{3}
$$
The right side vanishes at zero, tends to infinity, and has derivative $1-(2-x)/(2+x)^3>0$ for $x\ge0$. Each $\eta\ge0$ gives a unique nonnegative limiting root $x_*(\eta)$, strictly larger than $\eta$ when $\eta>0$. By the implicit function theorem the solution extends smoothly for small $h$. At fixed $\eta>0$, $x$ and $v$ remain positive, so $y=v/h>0$ for $h>0$.

The signs of three remaining inequalities must be checked. If player 0 quits at an inactive phase with two opposing singleton receipts $A,B$, its unnormalized expected payoff is $Au/2+Bv'/2+(A+B)uv'/3$, where $u=x,v'=y$. The probability of all three quitting accounts for the denominator three. Multiplying the honest wait-minus-quit gain by $Z>0$ gives
$$
 \begin{aligned}
 D_4&=V_3+(\eta x+K y)/2+(\eta+K)xy/6 ,\\
 D_1&=V_0+(Kx-y)/2+(K-1)xy/6 ,\\
 D_2&=Zx/2+x/2-\eta y/2+(1-\eta)xy/3 .
 \end{aligned} \tag{4}
$$
For each fixed $0<\eta\le1$ the first and second gains are strictly positive for small $h$, since $y\to\infty$, $K\to\infty$ and $x\to x_*(\eta)>0$. For the third,
$$
 \lim_{h\downarrow0}D_2/y
 =\frac{x_*(1+x_*)-\eta}{2}+\frac{(1-\eta)x_*}{3}>0 .
$$
This proves every action comparison.

## A finite rational example

Set the actor odds to $x=1/2$, $y=10$. Equations (1) become the linear system
$$
 3\eta+25K/2=248/3,\qquad 825\eta/4+3K=22971/176.
$$
Its unique solution has $\eta=486979/904332\in(1/2,3/5)$ and $K=496/75-6\eta/25\in(32/5,13/2)$. The three gains can be checked with these rational bounds. In particular $D_1=13K/12-415/66>0$ and $D_2=33/8+1/4+5/3-20\eta/3>0$. For $D_4$, the positive term $Ky/2$ already exceeds $-V_3=1/6$. This gives an exact finite example independent of the asymptotic existence argument.

## The joint large-$K$, small-$\eta$ range

The implicit system is smooth also at $(h,\eta,x,v)=(0,0,0,2)$. Its second equation to first order, after eliminating $v$ using the first, is $6x-8\eta+4h=0$. Thus
$$
 x=\frac{4\eta-2h}{3}+O((h+\eta)^2),\qquad v=2+O(h+\eta).
$$
If $\eta/h\to\lambda\in(11/4,\infty)$, put $\kappa=(4\lambda-2)/3$. Then $x/h\to\kappa>0$, $hy\to2$, and direct substitution in (4) gives
$$
 hD_1\longrightarrow (4\lambda-11)/9,\qquad
 D_2\longrightarrow (11\lambda-10)/9,\qquad D_4\longrightarrow+\infty .
$$
If $\eta\to0$ and $\eta/h\to\infty$, one has $x/\eta\to4/3$. In this case $D_1/(Kxy)\to1/6$, while $D_2/(\eta y)\to11/18$. Both are positive and $D_4$ is again positive. For $\eta$ bounded away from zero the preceding fixed-$\eta$ calculation is locally uniform by the implicit function theorem. Compactness gives the stated uniform range: any countersequence has a subsequence with a positive limiting $\eta$, or with $\eta\to0$ and limiting ratio $\eta/h\in[\lambda_0,\infty]$, all of which are covered. Equivalently, use finitely many overlapping implicit neighborhoods along the compact limiting curve for $0\le\eta\le1$.

For the exact ray $\eta=\lambda h$ at $\lambda=11/4$ one more order is decisive. In general write $x=\kappa h+b h^2+O(h^3)$ and $v=2-(\kappa+1)h+O(h^2)$, with $\kappa=(4\lambda-2)/3$. The second equation of (2) at order $h^2$ gives $6b+5\kappa^2+\kappa-1+4\lambda(1-\kappa)=0$, hence $b=-(2\kappa^2+2\kappa+1)/6$. At $\kappa=3$, $b=-25/6$. Expanding $D_1$ and canceling its order-$1/h$ term then gives $D_1\to(3\kappa-\kappa^2+2b)/6=-25/18$. Thus the inactive move is profitable even at equality.

This low-ray obstruction applies to every reverse calendar of the prescribed two-odds form, not just the local analytic branch. Indeed the inactive comparison at phase 4, written against its honest value $y/2$, requires
$$
 yZ\ge \eta x+Ky+(2/3)(\eta+K)xy .
$$
Thus $h(1+y)\ge(1+2x/3)/(1+x)\ge2/3$. For $h$ small this bounds $v=hy$ away from zero. The first scaled equation, divided by $v(1+x)$, now gives $v=(2+x)/(1+x)+O(h)$ uniformly in $x\ge0$ and $0\le\eta\le1$. In particular $v$ is also bounded above. From the second equation of (2), discarding its nonpositive terms gives $x(1+x)^2(v+h)^2\le C(1+x)^2$ for a fixed constant $C$, so $x$ is bounded. Along every sequence of candidate equilibria with $h,\eta\to0$, any accumulation point therefore satisfies (3) at $\eta=0$, and equals $(x,v)=(0,2)$. Local uniqueness in the implicit function theorem puts each such sequence eventually on the computed branch. For every fixed $0<\lambda<11/4$, the limit $hD_1=(4\lambda-11)/9<0$ there, regardless of whether its calculated odds are positive. The equality expansion handles $\lambda=11/4$. Hence on every exact ray $\eta=\lambda/K$ with $0<\lambda\le11/4$ the proposed reverse calendar cannot be an equilibrium for arbitrarily large $K$.

## Behavioral and horizon quantifiers

By symmetry every player is exactly indifferent on its two scheduled dates and weakly prefers waiting on the remaining dates. Against any unilateral behavior at any reached history, the conditional Bellman inequalities and boundedness telescope up to absorption. Each period includes several positive rival hazards regardless of the deviator's actions. Hence the honest profile and every unilateral deviation have uniformly bounded expected time to absorption for the fixed profile. This both removes the terminal residual in the Bellman comparison and bounds the discrepancy of the finite-horizon average from expected terminal receipt by a constant times $1/N$, simultaneously for every behavioral deviation, for arbitrary bounded live payoffs. Taking the honest terminal vector as target yields the FC quantifiers. Absorbing initial states retain their fixed values.

## Why the direction of rotation matters

If $s$ instead increases by one at each surviving date, the same two owners require $V_3=-x/[2(1+x)]$ and $V_4=x/2$. At phase 2, whose next phase is 3, the inactive wait-minus-quit numerator becomes
$$
 -x/[2(1+x)]-x/2+\eta y/2+(\eta-1)xy/6 .
$$
For $0<\eta<1$ its required nonnegativity implies $x<\eta y$ and $x<B=3\eta/(1-\eta)$. At phase 4 the honest recursion uses $V_0=-y/[2(1+y)]$ and gives
$$
 K=\frac{xZ/2-\eta X+y/[2(1+y)]}{Y}
 <\frac{(1+B)(\eta+B)+1}{2}.
$$
Thus this forward rotation cannot be an exact equilibrium at a fixed $\eta<1$ and arbitrarily large $K$. If a constant phase step $+2$ or $-2$ is used instead, the two dates of participation of some player are consecutive. Indifference at the earlier date requires a strictly positive continuation after failure, whereas the mixing value at the next date is strictly negative because its other active player is harmful. These two rotations are therefore also impossible with strictly positive finite odds.

For the original live payoff $-1$, the zero- and unit-hazard boundary cases give no further equilibrium in these exclusions. A unit hazard is a certain first-date quitter after rotating the labels; the certain-exit obstruction for the odd ring applies. If exactly one hazard is positive and below one, precisely one mixed actor is prescribed per date. Its pre- and post-own-slot values must both equal zero. For step $\pm1$ its next actor is strictly favorable, so joining that actor gains a strictly positive conditional payoff over the required post-slot value zero. For step $\pm2$ the actor immediately preceding its own slot is hostile; waiting at that preceding date earns its negative singleton multiplied by its quit probability, while joining halves the loss. Both hazards zero give perpetual payoff $-1$, and a solo quit earns zero.

An independent paper reviewer reconstructed the five phase recursions, the nonscheduled inequalities, the simple limiting root, the joint scaling, and the second-order exclusion on the threshold ray. No computation or Lean build was used. The full ring family for arbitrary $K>2$ and $0<\eta<1$, and broader odd rings, remains open here. The exclusion for small $\lambda$ concerns these specified rotations and does not exclude other behavioral equilibria.
