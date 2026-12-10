# Uniform equilibria on arbitrarily long odd proportional-winner rings

**Theorem.** For every odd $n\ge5$ there exists $K_0(n)<\infty$ such that, for every $K\ge K_0(n)$ and every $0\le\eta\le1$, the following game has an exact periodic equilibrium for terminal payoffs. Player indices are cyclic. Unanimous continuation leaves one live state with arbitrary bounded live rewards. A nonempty quitting set absorbs at the arithmetic mean of the singleton payoff vectors. The singleton receipts are
$$
 A_{ii}=0,\qquad A_{i,i+1}=K,\qquad A_{i,i-1}=\eta,\qquad
 A_{ij}=-1\quad (j\notin\{i-1,i,i+1\}).
$$
The periodic profile gives a uniform Nash payoff at every sufficiently long Cesàro horizon and permits arbitrary independent behavioral deviations. For strictly positive $\eta$ and centered live rewards minus one, the [odd-ring obstruction](luce-odd-reciprocal-ring.md) excludes every sequence of stationary witnesses. The present theorem constructs time-dependent profiles. The constants $K_0(n)$ and the horizon thresholds may depend on $n$. There is no numerical bound here.

The five-player case has a [separate proof](luce-five-ring-three-active-rotation.md). From now on assume $n\ge7$. In each phase designate a primary actor $d$, measuring player $i$'s position by $k=d-i\bmod n$, with representatives $0,\dots,n-1$. After unanimous continuation the next primary actor is $d-1$, so the same player's position becomes $k-1$. Its strongly favorable successor is at position $k-1$, its weakly favorable predecessor at $k+1$. Position 0 acts with odds $Y/h$ where $h=1/K$ and $Y>0$. Positions $1,n-1$ wait. Write $r=n-3$, $m=n-4$.

## Payoffs of a finite rotating prescription

Let $\xi_k$ denote the quit probability at position $k$, and $s=\prod_k(1-\xi_k)$ the common probability of surviving a phase. Let $G_k$ be the unconditioned current terminal payoff contribution to player $k$, assigning zero for no quit. With $V_k$ its honest terminal payoff,
$$
 V_k=G_k+sV_{k-1}=
       \frac{\sum_{\ell=0}^{n-1}s^\ell G_{k-\ell}}{1-s^n}.
$$
These are the actual values of the proposed calendar. Let $J$ be the current set of rivals quitting and $t_k=\Pr(J=\varnothing)$. For a nonempty $J$, waiting pays the average of $A_{ij}$ over $j\in J$, while joining dilutes its numerator by the additional denominator unit. Therefore the gain of waiting once over quitting immediately is
$$
 D_k=\mathbb E\!\left[\mathbf1_{J\ne\varnothing}
          \frac{\sum_{j\in J} A_{ij}}{|J|(|J|+1)}\right]+t_k V_{k-1}.       \tag{1}
$$
The equilibrium conditions are $D_k=0$ at each actual mixer and $D_k\ge0$ at every prescribed waiter. All the expressions are rational functions of the probabilities, $h,\eta$, with $K=1/h$. We use two overlapping scalings for these same finite formulas.

## Bounded values of $K\eta$

Set $\eta=\lambda h$. Give $k=2,\ldots,r$ odds $hX_k$. Give position $r+1=n-2$ odds $h^2 Z$, including the possibility $Z=0$. Write $X=X_r$ and $T=\sum_{k=2}^r X_k$. In the limits below all scaled variables remain bounded with $Y>0$. The equations and tests extend smoothly to $h=0$, allowing signed parameters temporarily for the implicit function theorem.

For $2\le k\le r+1$, (1) gives at $h=0$
$$
 D_2=-\tfrac12+1/Y,\qquad
 D_k=-\tfrac12+X_{k-1}/6\quad(3\le k\le r+1).                 \tag{2}
$$
To verify (2), the primary actor quits with probability tending to one and gives each of these players $-1$, contributing $-1/2$ to the immediate comparison. A strongly favorable rival joining the primary with odds $hX_{k-1}$ adds $X_{k-1}/6$, the two-rival coefficient in (1). There is no such contributor when $k=2$, because position 1 waits. At $k=2$, the post-price $V_1\sim1/h$, and $t_2/h\to1/Y$. All the other post-prices in (2) are bounded.

The primary actor faces $m$ potential hostile rivals of odds $hX_k$ and one of odds $h^2Z$. Its immediate waiting advantage divided by $h$ tends to $-T/2$. Its post-price is $V_{n-1}$, the weak neighbor's value. That neighbor's current waiting receipt divided by $h$ tends to $\lambda-T/2+Z/2$: position 0 alone pays $\eta$, any one regular co-quitter introduces a hostile mark divided by two, and the rare mark at $r+1$ has value $K$. Its post-price $V_{r+1}$ tends to $-1+X/2$, since it usually waits, the primary is hostile, and its strongly favorable successor has odds $hX$. Using $s/h\to1/Y$ gives
$$
 D_0/h\longrightarrow \lambda-T+Z/2+(-1+X/2)/Y.            \tag{3}
$$
These calculations justify smooth extension of the scaled residuals: the survival $s$ has a factor $h$, every favorable receipt $1/h$ outside position 1 has a matching rival probability $O(h)$, and the weak neighbor's strong rival probability has two factors of $h$. The finite rational formula for $V$ then cancels the displayed powers of $h$, with remaining denominators nonzero near $Y>0$.

Solving $D_2=\cdots=D_r=D_0/h=0$ at $h=0$ gives
$$
 Y=2,\qquad X_2=\cdots=X_{r-1}=3,\qquad
 X=\frac{4\lambda+2Z-2-12(m-1)}{3}.
$$
The Jacobian in the order $Y,X_2,\ldots,X_{r-1},X$ is triangular with nonzero diagonal, the last derivative being $-3/4$. Thus these equations prescribe smooth functions near any such limiting solution, taking $h,\lambda,Z$ as parameters. The remaining complementary test for $r+1$ is
$$
 Z\ge0,\qquad D_{r+1}\ge0,\qquad ZD_{r+1}=0.
$$
After the substitution, its $h=0$ margin is $(X-3)/6$, strictly increasing in $Z$ with derivative $1/9$. Put $\lambda_c=3m-1/4$. If $0\le\lambda<\lambda_c$, the limiting solution is $X=3$, $Z=6m-1/2-2\lambda>0$. Solve $D_{r+1}=0$ smoothly near it. If $\lambda>\lambda_c$, set $Z=0$; the limiting $X>3$ makes the margin strictly positive. Around $\lambda_c$, first solve $D_{r+1}=0$ for its smooth signed root $Z_*(h,\lambda)$ and choose $Z=\max(0,Z_*)$. Strict increase on that neighborhood ensures the required sign at zero whenever the root is negative. The other residuals are solved at the chosen $Z$.

The strong neighbor at position 1 satisfies $hD_1\to1/2$. At position $n-1$, the immediate quitting receipt divided by $h$ tends to $\lambda/2-T/3+Z/3$. On the solved system its waiting receipt divided by $h$ tends to $T/2$ by primary indifference. Thus its margin divided by $h$ tends to $5T/6-\lambda/2-Z/3$. On the positive-$Z$ branch this equals $m/2+(1+\lambda)/6$. On the $Z=0$ branch it equals $(11\lambda+5-15m)/18$, strictly positive for $\lambda\ge\lambda_c$. Both scaled margins are continuous at the crossover. This verifies every action inequality on a neighborhood of each finite $\lambda\ge0$.

## Fixed positive $\eta$ and unbounded $K\eta$

Use a different local parametrization. Positions $2,\ldots,r-1$ have odds $hX_k$, position $r$ has actual quit probability $p$, position $r+1$ waits, and positions $0,1,n-1$ are as before. Put $q=1-p$. The extra $O(1)$-probability actor at position $r$ is hostile to the primary; all three positions $0,1,n-1$ are distinct from $r,r+1$. Let $u_k$ be the value to position $k$ of a winner at $r$; $u_k=-1$ for $2\le k\le r-2$ and $u_{r-1}=\eta$. In particular $u_2=-1$ because $n\ge7$.

The $h=0$ limits of (1) for positions $2,\ldots,r$ are
$$
\begin{aligned}
 D_2&=-(3-p)/6+q(1-p/2)/Y,\\
 D_k&=-q/2+p(u_k-1)/6+(2-p)X_{k-1}/12
                        &&(3\le k\le r-1),\\
 D_r&=-1/2+X_{r-1}/6 .
\end{aligned}                                                   \tag{4}
$$
For $D_2$ and the middle rows, conditioning on whether position $r$ quits gives respectively one or two significant opponents. When the regular strongly favorable rival joins them, its coefficient from (1) is $1/6$ or $1/12$, giving $(2-p)/12$. In $D_r$ the actor at $r$ is herself the tested player. The $V_1$ term in $D_2$ satisfies $hV_1\to1-p/2$, since the strong singleton at 0 is diluted on its tie with $r$. The extra survival factor for position 2 is $t_2/h\to q/Y$. All post-prices in the remaining rows are bounded. Therefore the core equations (4) prescribe $Y=6q(1-p/2)/(3-p)$, then the regular $X_k$'s uniquely. They are strictly positive for $0\le p<1,\ 0\le\eta\le1$, as the constant term in each middle row is strictly negative and the $X$ coefficient is positive.

In the primary comparison the current numerator term in (1) tends to $-p/2$, while the rivals' waiting chance tends to $q$. Its required weak-neighbor post-price is therefore $p/(2q)$. The actual weak neighbor at $n-1$ earns $\eta$ when the primary is alone and $(\eta-1)/2$ when the primary and position $r$ both quit. In the following phase $r+1$ this same owner values participant $r$ strongly, giving $hV_{r+1}\to p/2$. Since $s/h\to q/Y$,
$$
 V_{n-1}\longrightarrow \eta(1-p/2)-p/2+pq/(2Y).
$$
After inserting $Y$, the equality $D_0=0$ becomes
$$
 \eta=\frac{p}{2-p}
           \left[\frac1{1-p}+1-\frac{3-p}{6-3p}\right].       \tag{5}
$$
The bracket is positive and has derivative $(1-p)^{-2}-3/(6-3p)^2>0$. Hence the right side increases strictly from zero to infinity, with strictly positive derivative throughout and derivative $3/4$ at zero. Each $\eta\in[0,1]$ gives a simple solution $p_*(\eta)\in[0,1)$, positive if $\eta>0$.

The system comprised of $D_2,\ldots,D_r,D_0$ is smooth at $h=0$ near every solution just obtained. For example the only $\Theta(1/h)$ honest prices can occur at 1 and $r+1$, the two players who value one of the two nonvanishing quitters strongly. Multiplication by the $O(h)$ phase survival cancels these poles. Neither unscaled strong receipt appears directly in the immediate portion of any of the solved rows without an $O(h)$ regular-rival probability. The finite formula for $V_k$ consequently extends those residuals smoothly, including at $p=0,\eta=0$. At fixed $p,\eta$, (4) has nonzero triangular Jacobian in $Y,X_2,\ldots,X_{r-1}$. The derivative of the last reduced scalar equation is nonzero by (5), since its multiplicative denominators are positive. The implicit function theorem gives an actual solution for small $h>0$ near each fixed $\eta>0$, and a smooth signed solution at the origin.

There are three inactive players. At positions 1 and $r+1$, the respective scaled waiting margins are
$$
                  hD_1\to 1/2-p/3,\qquad hD_{r+1}\to p/6 .
$$
For position 1 the strong winner is the primary and ties with the extra actor of probability $p$. For $r+1$ the strong winner is precisely that extra actor, sharing the award with the primary. At the weak position $n-1$, immediate joining pays $\eta(1/2-p/6)-p/3$ in the limit; waiting pays $p/(2q)$. This is strictly better at $p>0$ since (5), or equivalently the original primary equation, gives $\eta<p/q$. Indeed $p/q+p-pq/Y < (2-p)p/q$. The strict limits verify all three inequalities for each fixed positive $\eta$.

For sequences $\eta\to0$ with $\eta/h\to\infty$, use the smooth solution at the origin. Equation (5) gives $p_*(\eta)=4\eta/3+O(\eta^2)$, and the solution at $h>0$ satisfies $p=p_*(\eta)+O(h)>0$. Each scaled margin above differs from its value at $h=0$, evaluated on the limiting solution at the same $\eta$, by $O(h)$, uniformly near the origin, by smoothness. In particular $hD_{r+1}\sim p_*(\eta)/6>0$, and the strong-neighbor bound stays away from zero. The weak neighbor's unscaled gap is $11\eta/18+O(\eta^2+h)>0$: substitute $p_*(\eta)\sim4\eta/3$ into $p/(2q)-\eta(1/2-p/6)+p/3$. The regular $X$'s and $Y$ remain positive as well. This covers the unbounded-ratio region tending to the singular corner.

## Uniformity and scope

If the theorem failed arbitrarily high on $K$, take a countersequence and pass to a subsequence on which $\eta$ has a limit in $[0,1]$. A positive limit is covered locally by (4)–(5). At a zero limit take a further subsequence with $K\eta$ converging in $[0,\infty]$. Every finite limit is covered by the first scaling, including its complementary crossover; infinity is covered by the last paragraph. This proves the claimed single threshold for the fixed ring length.

At every phase the primary and at least one other player have strictly positive finite odds or probability below one. Against a unilateral behavioral deviation some fixed positive rival hazard therefore remains at every step, uniformly over phases of the chosen finite period. Absorption has bounded mean time under honesty and every deviation. The Bellman sign tests telescope through any finite prefix and the uniformly vanishing survival tail gives exact terminal Nash. The difference between any horizon-$N$ average and the corresponding terminal expectation is bounded by a reward-range constant times the expected time to absorption divided by $N$. The same honest profile applies to every sufficiently large horizon and to every absorbing start with its fixed payoff.

This argument uses finite coalition sums, the ordinary implicit function theorem and the five-player result. An independent reviewer reconstructed both systems, their nondegenerate equations, the complementary change of support, each unused action's inequality and the unbounded-ratio survival estimates. It uses no numerical search for strategies or Lean build. It proves a positive class with unboundedly many players, and gives no bound independent of the number of players on the required dominant reward. The full finite stochastic-game question remains open here.
