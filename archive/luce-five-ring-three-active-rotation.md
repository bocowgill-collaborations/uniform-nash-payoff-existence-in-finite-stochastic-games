# Exact equilibria on the five-player reciprocal ring with a large successor reward

**Theorem.** There is a finite $K_0$ such that for every $K\ge K_0$ and every $0\le\eta\le1$, the five-player proportional-winner quitting game with equal weights and singleton receipts
$$
 A_{ii}=0,\qquad A_{i,i+1}=K,\qquad A_{i,i-1}=\eta,\qquad
 A_{i,i+2}=A_{i,i-2}=-1
$$
has an exact periodic Nash equilibrium for terminal payoffs. The same profile yields an ordinary uniform Nash payoff for all sufficiently large Cesàro horizons, for arbitrary bounded live rewards and either convention at the single transition stage. For $0<\eta\le1$ the proof permits just two or three scheduled actors at each phase. The payoff of a nonempty quitting coalition is the arithmetic mean of its singleton vectors. The losing player in the [two-actor construction](luce-five-ring-reverse-rotation.md) is exactly the additional actor in the construction below.

## Three scheduled players per phase

Indices are modulo five. At phase $s$, independently prescribe quit odds $x>0$ for $s$, $y>0$ for $s+2$, and $z\ge0$ for $s-1$. All remaining players wait; after unanimity go to $s-1$. We may check player 0 by cyclic symmetry. Write $V_s$ for this player's proposed value before phase $s$.

For two rival quit odds $u,v$ whose singleton receipts are $a,b$, put
$$
 Q(a,b;u,v)=\frac{au/2+bv/2+(a+b)uv/3}{(1+u)(1+v)},\qquad
 E(a,b;u,v)=-au/2-bv/2-(a+b)uv/6.
$$
Here $Q$ is the receipt from quitting immediately. A player is indifferent between quitting now and waiting with post-survival price $E$. This follows by expanding the all-wait, two sole-quit and one double-quit cases. For any list of rival marks and odds write
$$
 B(\boldsymbol a;\boldsymbol u)=
 \sum_{\varnothing\ne J\subseteq [m]}
       \left(\prod_{j\in J}u_j\right)\frac{\sum_{j\in J}a_j}{|J|}.
$$
Her waiting receipt with post-price $w$ is $(B+w)/\prod(1+u_j)$. Her immediate quit receipt with this list is $\sum_{\varnothing\ne J}(\prod_{j\in J}u_j)(\sum_{j\in J}a_j)/(|J|+1)$ divided by that same denominator.

Use abbreviations $Q_0,E_0$ for $Q,E$ with arguments $(-1,\eta;y,z)$, $Q_3,E_3$ with $(-1,-1;x,z)$, and $Q_1$ with $(K,-1;x,y)$. Prescribe
$$
 V_0=Q_0,\quad V_4=E_0,\quad V_3=Q_3,\quad V_2=E_3,\quad
 V_1=\frac{B((K,-1);(x,y))+V_0}{(1+x)(1+y)}.
$$
These equations make player 0 indifferent in phases 0 and 3. They prescribe its waiting value in phase 1 even when it will be allowed to mix in that phase. Let $H=(1+x)(1+y)(1+z)$ and denote
$$
 B_4=B((\eta,K,-1);(x,y,z)),\qquad B_2=B((-1,\eta,K);(x,y,z)).
$$
The two remaining waiting recursions are
$$
 H E_0=B_4+Q_3,\qquad H E_3=B_2+V_1. \tag{1}
$$
The extra actor's complementary condition and the two outsiders' tests are
$$
 \Delta=V_1-Q_1\ge0,\qquad z\Delta=0,\qquad
 V_4\ge Q^{\rm out}_4,\qquad V_2\ge Q^{\rm out}_2. \tag{2}
$$
Here the two three-rival quit receipts $Q^{\rm out}$ use the same lists as $B_4,B_2$. In particular, a positive $z$ is used only when that owner's additional move is indifferent.

## The previously missing finite ratios

Put $h=1/K,\ \lambda=\eta/h$, and seek
$$
 x=Xh,\qquad y=Y/h,\qquad z=Zh^2.
$$
For local smooth extensions at $h=0$, allow real $h,Z$ of either sign. Only solutions with $h>0$, $X,Y>0$, $Z\ge0$ represent probabilities. Multiply the first residual in (1) by $h^2$ and retain the second residual as given. Both residuals and $\Delta$ extend smoothly near $h=0,\ Y>0$, by canceling the factor $h$ in $1+y=(h+Y)/h$. At $h=0$ the two residuals and $\Delta$ are
$$
 Y^2/2-Y,\qquad XY-\lambda Y-YZ/2+1-X/2,\qquad (X-3)/6 . \tag{3}
$$
Indeed $hE_0\to Y/2,\ E_3/h\to X/2,\ h^2 B_4\to Y$, and
$$
 B_2\to\lambda Y-XY/2+YZ/2,\qquad V_1\to-1+X/2,\qquad Q_1\to-1/2+X/3.
$$
These last additions include the change from a two-way to a three-way payout if the tested player joins both rival quitters.

At $Y=2$ the first residual has derivative one in $Y$, and the second has derivative $3/2$ in $X$. The two recursions therefore determine $X,Y$ smoothly near each such limiting solution, as functions of $h,\lambda,Z$. At $h=0$,
$$
 Y=2,\qquad X=(4\lambda+2Z-2)/3.
$$
With these functions substituted in $\Delta$, its derivative in $Z$ is $1/9$ at $h=0$. A third use of the implicit function theorem gives a smooth root $Z_*(h,\lambda)$ of $\Delta=0$ near any finite $\lambda$ with base solution
$$
 Z_*(0,\lambda)=11/2-2\lambda,\qquad X=3,\quad Y=2.
$$
For every fixed $0\le\lambda<11/4$ this solution has positive $X,Y,Z$ for all sufficiently small positive $h$, also for $\lambda'$ in a neighborhood of the specified $\lambda$. The two nonparticipants strictly prefer waiting. In fact
$$
 \begin{aligned}
 h(V_4-Q^{\rm out}_4)&\longrightarrow 1/2,\\
 \frac{V_2-Q^{\rm out}_2}{h}&\longrightarrow
       \frac32-\left(\frac{\lambda}{2}-1+\frac{11/2-2\lambda}{3}\right)
        =\frac23+\frac{\lambda}{6}.
 \end{aligned}
$$
For the second display, $Q^{\rm out}_2/h$ at bounded $X,Y,Z$ converges to $\lambda/2-X/3+Z/3$. The singleton of the near-certain actor pays the outsider $\eta/2$ upon joining. The events including an additional actor of odds $Xh$ and $Zh^2$ respectively contribute $-X/3$ and $Z/3$ after scaling. Equivalently the expression follows directly from the finite sum above. Both scaled margins extend continuously to $h=0$.

## The boundary between the two supports

At $(h,\lambda,Z)=(0,11/4,0)$, the limiting $X,Y$ equal $3,2$. In a neighborhood of this point solve the first two recursions as above. The remaining gap $\Delta$, after this substitution, is strictly increasing in $Z$, with a unique nearby root $Z_*(h,\lambda)$. Choose
$$
 Z=\max(0,Z_*(h,\lambda)).
$$
If the root is nonnegative, all positive-probability participants are indifferent. If it is negative, set $Z=0$; strict increase makes $\Delta>0$, so player $s-1$ strictly prefers waiting in phase $s$. The first two recursions still hold because they were solved at the chosen value of $Z$. The scaled outsider margins remain strictly positive by continuity of the preceding displays at $\lambda=11/4$. Thus one construction covers *all* sequences approaching this boundary, including $K\eta=11/4$ and approaches at an unknown smaller scale.

To see the uniformity in parameters in the theorem, suppose a contrary sequence $K\to\infty,\ 0\le\eta\le1$. After subselection $\lambda=K\eta$ has a finite limit or tends to infinity. Each limit in $[0,11/4)$ is covered by its fixed local implicit neighborhood. The limit $11/4$ is covered by the preceding scalar choice. A larger finite limit or infinity is covered by the [two-actor theorem](luce-five-ring-reverse-rotation.md), which holds uniformly for $K\eta\ge\lambda_0$ for each fixed $\lambda_0>11/4$. This proves the existence of a single finite $K_0$ for the entire range. The argument does not compute its numerical value.

## Arbitrary behavior and the common horizon threshold

For fixed feasible odds, (1)–(2) are exactly the Bellman equalities for all prescribed actions and inequalities for every unused action at every phase. The value is unique, since a period has survival probability below one. At each date at least two distinct players have positive finite quit odds. Under any unilateral behavioral deviation a remaining rival therefore quits with probability at least $\delta=\min\{x/(1+x),y/(1+y)\}>0$. The probabilities of survival on every path satisfy the geometric upper bound $(1-\delta)^t$. Telescope the Bellman inequalities on all reached histories and let the terminal tail vanish to obtain exact terminal Nash against every unilateral deviation. The expected time to absorption is at most $1/\delta$ uniformly over deviations. Bounded live and transition-stage receipts therefore make every $N$-stage average differ from its expected terminal receipt by $O((N\delta)^{-1})$, also for each horizon-aware behavioral deviation. Fixing the profile before the common horizon threshold yields the asserted uniform Nash payoff. Absorbing starts retain their prescribed permanent payoffs.

This is a paper proof, with no strategy search or Lean build. An independent reader reconstructed the limiting residuals, both unused-action margins, the nonsingular root and the common boundary of the two supports. Its dependencies are elementary coalition-payoff expansions, the ordinary implicit function theorem, and the previously checked two-actor theorem in the large-ratio region. It settles this nonstationary five-player family in the stated parameter range. Smaller $K$ and the unrestricted finite stochastic-game conjecture remain open here.
