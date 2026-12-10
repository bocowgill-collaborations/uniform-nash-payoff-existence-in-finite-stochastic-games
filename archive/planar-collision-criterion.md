# Equilibria with vanishing simultaneous quitting in the planar square

Consider the [four-player square game](square-quitting-atoms.md). Write $R(J)$ for the vector paid forever after the first nonempty quitting coalition $J$, $R(j)=R(\{j\})$, $s_i=R_i(i)$, and $c$ for the payoff to perpetual continuation. The four singleton vectors are the images of the points $r_L=(0,-2)$, $r_R=(1,3)$, $r_B=(-1,0)$, $r_T=(2,1)$ under $\ell(x,y)=(x,-x,y,-y)$. Joint quitting rewards may be any bounded vectors, including points outside this plane. Every probability below concerns ordinary independent behavioral strategies.

**Theorem.** Suppose at least one player satisfies $s_i>c_i$. The following conditions are equivalent.

1. There exist profiles with accuracy tending to zero that meet the uniform Nash and payoff inequalities from the live start, whose honest probability of a simultaneous first quit tends to zero. Allowing their target vectors to vary does not affect the equivalence.
2. A player $j$ and a number $p\in(0,1]$ satisfy
$$
        (1-p)s_i+pR_i(\{i,j\})\ \le\ R_i(j)
        \qquad\text{for every }i\ne j .
$$

When condition 2 holds, $R(j)$ is a uniform payoff obtainable with vanishing honest probability of a simultaneous quit. With some freedom in the specification of punishment after an honest timeout, that probability can be made arbitrarily small. If $c_i\ge s_i$ for all players, perpetual continuation already gives a collision-free equilibrium.

The condition in 2 is a finite collection of linear inequalities in one variable for each of the four choices of $j$. For example, if $R_i(J)=s_i$ for all $i$ and every $|J|\ge2$, it fails for every $j$, because its southwest or northeast partner $i$ has $R_i(j)<s_i$. All four quitting immediately is an exact equilibrium in this example. Every sufficiently accurate uniform equilibrium must assign a fixed positive probability to simultaneous quitting, for *any* off-path specification or history dependence, provided $s_i>c_i$ for some player. The positive constant can depend on the reward table. This example separates an enforced feature of all approximate equilibria from a failure of existence.

## 1. A compact limit from arbitrary behavioral equilibria

At a live date $t$, previous public history records only unanimous continuation. Let $H_t$ denote the honest probability of reaching that date, with $H_1=1$, and $p_{it}$ the conditional probability of quitting. Actions at this history are independent. The probability $d=\lim_t H_t$ of no quit and the probability $J$ of a first quit by two or more players concern the entire infinite play. Let $V(t)$ be the honest expected terminal reward conditional on this history when reached. Fixed profiles and fixed unilateral deviations have stage averages converging to their terminal reward on every path. Hence each fixed $\varepsilon$-uniform Nash profile is $\varepsilon$-Nash for this terminal evaluation. If $s_l>c_l$, truncating player $l$'s honest quitting date at a deterministic $k$, then sending $k$ to infinity, improves payoff by $d(s_l-c_l)$. On each path with finite honest absorption the outcome is eventually unchanged, and on no-quit paths the forced quit is alone. Independent private deadlines can be coupled on the unique survival history. Therefore $d\le\varepsilon/(s_l-c_l)$.

Fix a constant $M$ bounding the absolute value of every coordinate of every reward and enlarge constants below as necessary. For a fixed player $i$, let $B_i(t)$ be the exact supremum of their terminal payoff against the honest rivals starting at $t$. Let $Q_i(t)$ be the payoff from quitting immediately against the current rival product. Public conditioning gives $H_t(B_i(t)-V_i(t))\le\varepsilon$. The nonnegative expected losses from choosing an action below the best-response value also satisfy
$$
      \sum_t H_t p_{it}(B_i(t)-Q_i(t))\le\varepsilon .
$$
Indeed, over a finite prefix telescope the best-response continuation values, using the one-step upper bound on the value of continuing. The residual best-response value dominates honest continuation, so the sum of nonnegative losses on that prefix cannot exceed the initial regret. Increase the prefix length. Also
$$
 \sum_t H_t p_{it}|Q_i(t)-s_i|\le 2M J
$$
by independence and disjointness over the first quitting date.

Place the pre-action totals $F(H_t)=H_t V(t)$ in order of residual mass $h$, interpolate linearly between consecutive endpoints, and put $F(h)=h c$ for $0\le h\le d$. Repeated endpoints have identical totals. For each player $i$, distribute the honest mass $u_{it}$ of a first solo quit by $i$ at $t$ uniformly on $[H_{t+1},H_t]$, and denote its cumulative amount up to $h$ by $X_i(h)$. Zero-length intervals make no contribution. These functions are uniformly Lipschitz: the slope of $F$ is a mean of bounded exit rewards and $0\le X_i'\le1$.

The measures $dX_i$ satisfy
$$
      \int_0^1 |F_i(h)-s_i h|\,dX_i(h)
                     \ \le\ C_M(\varepsilon+J).
$$
For the upper endpoint of each interval, the positive part of $V_i(t)-s_i$ is bounded by $B_i(t)-Q_i(t)+|Q_i(t)-s_i|$. The opposite part, multiplied by $H_t$, is at most $\varepsilon+H_t|Q_i(t)-s_i|$. Weight these endpoint estimates by $u_{it}\le H_t p_{it}$ and sum. Between endpoints the total $F_i-s_i h$ varies by at most $2M(\sum_{k\ne i}u_{kt}+J_t)$, where $J_t$ is the honest simultaneous mass at $t$, because player $i$'s singleton contributes exactly zero to the centered total. In the resulting error, $\sum_t u_{it}J_t\le J$. Also $u_{it}\sum_{k\ne i}u_{kt}\le H_t p_{it}\Pr(\text{some rival quits at }t\mid\text{alive})$, whose sum is at most $J$. The estimate follows.

On a hypothetical sequence with $\varepsilon,J\to0$, pass to uniform limits of $F,X_i$. Continue to use the same letters for the limits. Then $\sum_i X_i(h)=h$ and $F(h)=\sum_i R(i)X_i(h)$, since $d+J\to0$. Uniform convergence of the monotone $X_i$ gives weak convergence of $dX_i$. The integral estimate therefore shows
$$
 dX_i\text{ is supported on }\{h:F_i(h)=s_i h\}.
$$
These identities include macroscopic, single-player quitting atoms. They do not require the continuation values to stay in the individually rational square or the physical-time hazards to tend uniformly to zero.

## 2. A solo vertex must be approached

Define the planar point $v(h)=\sum_i r_i X_i(h)/h$, for $h>0$, so that the limiting continuation vector is $F(h)/h=\ell(v(h))$. The point lies in the convex hull of the four solo points. In backward log time $\tau=\log h$, at almost every date
$$
 \frac{dv}{d\tau}=\sum_i x_i(r_i-v),\qquad
 x_i=X_i'(h)\ge0,\quad \sum_i x_i=1,\quad
 x_i>0\ \Longrightarrow\ \ell_i(v)=s_i .
$$
Use $\Phi(x,y)=(x-\frac12)(y-\frac12)$. At each active player $i$,
$$
       \nabla\Phi(v)\cdot(r_i-v)=\tfrac12\|r_i-v\|.
$$
For instance on the left line this is $(2+y)/2$, which is nonnegative throughout the singleton hull. On the right, bottom and top lines the values are respectively $(3-y)/2,(1+x)/2,(2-x)/2$. Consequently $\Phi'\ge\|v'\|/2$ and $\Phi'\ge\min_i\|r_i-v\|/2$. Since $\Phi$ is bounded, $v$ has finite variation on the whole negative half-line and tends to a point $r_j$ as $h\downarrow0$. Indeed a limit different from all four points would force $\Phi'$ to be bounded below by a strictly positive constant for an infinite interval.

This limit can be realized at actual pre-action histories. Here is a precise endpoint argument. Take a subsequence for which the compact sets $E_n=\{H_{n,t}:t\ge1\}\cup\{d_n,0\}$ converge in Hausdorff distance to a closed subset $E$ of $[0,1]$. If $E$ has positive points tending to zero, choose these points and approximate each by actual endpoints, first with $n$ large at a fixed positive point and then diagonally. If zero is isolated in $E$, let $b$ be the least positive point of $E$. All functions $F_n$ are eventually affine on each compact subinterval of $(0,b)$; they have no breakpoints there. The limit $F$ is affine on $[0,b]$, and $F(0)=0$, so $F(b)/b=\ell(r_j)$. Approximate $b$ by pre-action endpoints. In both cases we obtain histories with $V_n(t_n)\to R(j)$ and $(\varepsilon_n+J_n)/H_{n,t_n}\to0$. Points $0,d_n$ cannot be the chosen approximants to a fixed positive point for all sufficiently large $n$.

At these histories take a subsequence where the current product converges. At most one player has a positive limiting quitting probability, since conditional simultaneous mass is at most $J_n/H_{n,t_n}$. If player $k$ has positive limiting quitting probability, all rivals' hazards vanish. Hence $Q_k(t_n)\to s_k$, and the loss estimates imply $V_{n,k}(t_n)\to s_k$. The square data satisfy $R_k(j)\ne s_k$ for $k\ne j$, so only $j$ can have a positive limiting probability. If every probability went to zero, each rival could quit immediately for a payoff tending to its own solo prize. This is inconsistent with the player $i$ harmed by $j$'s solo outcome, since $R_i(j)<s_i$ in that coordinate. Thus $p_j\to p>0$. The immediate-quit comparison for every other player at this history gives condition 2.

## 3. Implementation against all deviations and horizons

For every square player $j$, there is another player $k$ with $R_j(k)<s_j$. The full uniform upper minmax of $j$ is at most $s_j$: let only $k$ quit with a fixed small independent hazard $t$ each live date. Conditional on reaching a date, quitting yields $(1-t)s_j+tR_j(\{j,k\})$; waiting until $k$'s quit yields $R_j(k)$. Any strategy against this fixed schedule is a mixture of deterministic own deadlines, whose expected terminal payoffs are convex combinations of these two quantities. The expected physical duration against any such deviation is at most $1/t$, so the same upper bound holds at every sufficiently large horizon, up to $O(1/(Nt))$. Then let $t\downarrow0$. This explicitly supplies upper punishments at $s_j$, with arbitrary small slack.

Now suppose condition 2 holds. Let only $j$ quit with probability $p$ at each live date through $H$. If no one has quit at the deadline, switch to the preceding punishment of $j$. Under honest play reach probability is $(1-p)^H$, and the honest payoff is within $O((1-p)^H+H/N)$ of $R(j)$ at horizon $N$. Player $j$ earns $s_j$ when quitting before timeout, and can be capped at $s_j+\xi$ at timeout for every sufficiently long remaining horizon. A rival $i$ who quits before timeout receives the left side of condition 2 at that date; if $j$ quits alone it receives $R_i(j)$. Equivalently, extend the pre-timeout hazards forever: against the unchanged $j$ each pure deadline has terminal payoff a convex combination of these same two quantities. Replacing this continuation with arbitrary bounded play after $H$ costs this rival at most $2M(1-p)^H$, uniformly over deviations. Errors for the first $H$ physical rewards are $O(MH/N)$. Choose the punishment slack, then $H$, then one common horizon threshold. This proves both FC inequalities with target $R(j)$. Any honest collision probability is bounded by $(1-p)^H$. Absorbing initial states have their prescribed payoff. No public random signal is used.

## A geometric extension

Let finitely many singleton payoff vectors be affine images $\ell(r_j)$ of points $r_j$ in a finite-dimensional space. The argument in Section 1 applies verbatim. Suppose a continuously differentiable function on a neighborhood of their compact convex hull satisfies
$$
 \nabla\Phi(v)\cdot(r_j-v)\ge0\quad\text{when }\ell_j(v)=s_j,
 \qquad
 \nabla\Phi(v)\cdot(r_j-v)>0\quad\text{there if }v\ne r_j .
$$
Then the backward limit of $v(h)$ is again one of the finitely many solo points. On each compact subset bounded away from these points, the finitely many closed active faces give a strictly positive common lower bound on $\Phi'$. The field for $v$ is uniformly bounded, so infinitely many visits a fixed distance away from the solo points would require an infinite increase in $\Phi$ (use disjoint time intervals of uniformly positive width). The cluster set at negative infinite time is connected by continuity, hence is a single point from the finite vertex set. For affine maps use $\sum X_i(h)=h$ to interpret the centered totals. If $\ell$ is not injective, apply the endpoint argument also to the uniformly convergent totals $\sum_j r_jX_{n,j}$; these are affine on each interpolation interval as well.

If each $r_j$ lies on no other player's equality hyperplane, the only possible positive hazard at the corresponding extracted histories is $j$'s. If $R_i(j)<s_i$ for some rival, its limiting probability $p$ must be positive. Without that condition one may have $p=0$, in which case $R_i(j)\ge s_i$ for all rivals and the same implementation uses a small positive hazard tending to zero. In the general game the extra requirement for implementation is that $j$ can be capped at $s_j$. This follows automatically for a vertex extracted from uniform equilibria. At each fixed positive-reach history, choose a best response against its fixed opponents for the actual $N-t+1$ residual stages. The root uniform regret implies $H_t(V_j(t)-m_j)\ge-\varepsilon$ after sending $N\to\infty$, by convergence of the finite-horizon upper minmax to its uniform limit $m_j$. Thus $m_j\le s_j$ at the extracted vertex, and an ordinary upper-minmax punishment suffices. [Neyman, §1 and Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf)

This criterion applies to collision-vanishing sequences. General existence for the square can be approached separately using nonvanishing simultaneous hazards, as in the [square's degree computation](square-quitting-atoms.md).
