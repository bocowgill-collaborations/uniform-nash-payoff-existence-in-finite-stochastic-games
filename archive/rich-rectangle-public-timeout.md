# A physical implementation of a geometric timeout in a rich safe rectangle

Consider a finite one-live-state recursive game with public actions and independent behavioral randomization. Write $h(a)$ for the probability of absorption and $R_i(a)$ for the unconditional absorbing receipt (zero on survival). The same notation denotes mixed-action expectations. Fix a maximal rectangular component $C=\prod_i C_i$ of safe cells. At least two distinct players have at least two actions in their respective $C_i$. An outside action of $i$ against any pure $C_{-i}$ has positive hazard: a safe such cell would be Hamming-adjacent to $C$. For any product $y$ on $C$, let $\rho_i(y)$ be the maximum conditional absorbing receipt over these outside actions, with value $-\infty$ if there are none. Finite nonempty maxima are continuous throughout the compact face, since their denominators are bounded away from zero. Let $m_i$ be the physical upper minmax.

## Conditions on the analytical block

Fix a terminal price $w$. Assume there are $\lambda\downarrow0$, actual products $x_\lambda\to x^0\in C$, and prices $z_\lambda\to z$ satisfying, with $b_\lambda=(1-\lambda)z_\lambda+\lambda w$,

$$
 z_{\lambda,i}=R_i(x_\lambda)+(1-h(x_\lambda))b_{\lambda,i}
 \ \geq\ R_i(d,x_{\lambda,-i})+(1-h(d,x_{\lambda,-i}))b_{\lambda,i}
$$

for every player and pure action $d$. Thus in the analytical experiment an action trial precedes the timeout coin. Assume, after subselection,

$$
 \mu_\lambda=\frac{h(x_\lambda)}{h(x_\lambda)+(1-h(x_\lambda))\lambda}
 \longrightarrow\mu>0.
$$

Assume $z_i,w_i\geq\rho_i(x^0)$ and $z_i,w_i\geq m_i-\varepsilon$. The common error $\varepsilon\geq0$ is permitted only in the floor comparison, since an outside action can absorb before a live punishment. A price or product satisfying these properties is a hypothesis of this lemma.

For every $\eta>0$ there is a bounded public physical block with timeout payment $w$. Honest absorption probability and expected payment differ from $\mu,z$ by at most $\eta$. No honest player raises an alarm. For a unilateral behavioral deviation, count actual absorbing rewards including a reward at the alarm date, pay $m_i$ on a live alarm identifying the deviator and pay $w_i$ at every other live end. The expected payment is at most

$$
 z_i+\eta+\varepsilon\Pr(\text{live alarm}).
$$

## Drawing the timeout under arbitrary behavior

Choose a fully supported product $y$ in $C$ arbitrarily near $x^0$. Two signalers have public binary action indicators $a,b$, with honest probabilities $p,r\in(0,1)$. At a sampling date, use $y$. As long as all actions are in $C$, update the current probability $q$ by

$$
 q'=q+c(q)Z,\qquad Z=(a-p)(b-r),\qquad
 c(q)=\min\{q/(-\min Z),(1-q)/\max Z\}.
$$

Minima and maxima here range over the four indicator pairs. The update stays in $[0,1]$. Conditional on any one player's admitted current action, $E[Z]=0$. Its conditional second moment is bounded below by a constant $k(y)>0$: for a signaler it is at least $\min(p,1-p)^2r(1-r)$ or its symmetric counterpart, and for a nonsignaler it is $p(1-p)r(1-r)$. These facts hold after every public history and also for private behavioral mixtures.

Start every clock at $q=\lambda$ and choose $0<\zeta<\min(\lambda/2,(1-\lambda)/2)$. Stop on entering $[0,\zeta]$ or $[1-\zeta,1]$. The lower endpoint returns to another action trial, and the upper endpoint selects the timeout. If a player goes outside $C$, the clock ends immediately. The game absorbs according to the actual action cell; on survival the public action identifies that player and ends the block with an alarm. Multiple outside actions have zero probability under honesty or any unilateral deviation and may be labeled by any fixed convention. For the probability accounting on that move set $q'=q$. The stopped $q$ is still a martingale.

While the clock runs, $c(q)\geq\zeta$ since $|Z|\leq1$. Summing expected squared increments up to a deterministic truncation and using $0\leq q\leq1$ bounds the expected number of admitted sampling dates by $1/(k(y)\zeta^2)$, uniformly across deviations. There can be one extra outside date. This proves that the untruncated clock ends almost surely against every deviation. If $P_0$ is the probability of returning to an action trial, optional stopping gives $\lambda=E[q_{\rm end}]\leq\zeta P_0+1-P_0$, so

$$
 P_0\leq\alpha=\frac{1-\lambda}{1-\zeta}<1.
$$

Under honesty, only the two rounded outcomes can occur, so the upper endpoint probability $\lambda'$ differs from $\lambda$ by at most $\zeta$. This clock uses jointly observed physical actions only.

## Incentives, truncation and honest absorption

An action trial uses $x_\lambda$. On absorption pay the actual prize; on survival start the clock. The reference values are $z_\lambda$ at an action trial and $V(q)=(1-q)z_\lambda+qw$ in a clock. The analytical Bellman inequalities give the exact upper comparison for any action at a trial. Every admitted sampling action preserves $V(q)$ in conditional mean. Rounding at either endpoint changes it by at most $M\zeta$, where $M$ bounds all payoff-vector differences under consideration.

Let $d>0$ be an accuracy parameter. Take $\lambda,y$ so that $|z_\lambda-z|\leq d$, $|\mu_\lambda-\mu|\leq d$, and $\rho_i(y)\leq\rho_i(x^0)+d$ for all nonempty maxima. Then at every posterior $V_i(q)\geq\rho_i(y)-2d$ and $V_i(q)\geq m_i-\varepsilon-d$. An outside action with hazard $a$ therefore has expected terminal-or-alarm payment at most $V_i(q)+2d+\varepsilon(1-a)$. This cost is incurred only once per block. In particular the floor allowance is charged only on a surviving, correctly identified deviation.

The chance of starting at least $j+1$ trials is at most $\alpha^j$, conditionally under any deviation: each return requires surviving an action trial and reaching the lower end of its clock. Expected round count is at most $1/(1-\alpha)$, so expected accumulated rounding error is at most $M\zeta/(1-\alpha)$. For fixed $\lambda$ this tends to zero with $\zeta$. The expected physical duration before absorption, a live alarm or a normal timeout is at most

$$
 L=\frac{2+1/(k(y)\zeta^2)}{1-\alpha}
$$

under every deviation, by conditional summation. At physical date $T$, end any still-running experiment with timeout price $w$. Its probability is at most $L/T$ under every deviation. Hence truncation costs at most $ML/T$. This cap needs no identification test.

To fill the time from an early normal timeout to the fixed date $T$, play $y$ in the safe rectangle with constant reference $w$. Honest play cannot absorb. Any first outside action has the preceding one-time comparison and live label; no earlier outside action has occurred on this path. A random-length concatenation can equivalently omit this padding. Summing the conditional comparisons to time $T$ gives the asserted deviation bound by taking $d$ small first, then $\zeta$ small at fixed $\lambda,y$, and finally $T$ large.

Under honesty the clocks reset and the probability of physical absorption before an untruncated normal timeout is $h/[h+(1-h)\lambda']$, for $h=h(x_\lambda)$. This tends to $\mu_\lambda$ as $\zeta\downarrow0$ for fixed $\lambda$. The analytical equality also gives
$z_\lambda=\mu_\lambda R(x_\lambda)/h+(1-\mu_\lambda)w$
when $h>0$, which holds eventually since $\mu>0$. The physical honest terminal law uses the same conditional terminal vector. Choosing the same parameters and accounting for the cap bounds the honest errors by $\eta$. Thus $z=(1-\mu)w+\mu r$ for some $r$ in the compact convex hull of actual conditional cell means. This formula is for $r=\lim R(x_\lambda)/h(x_\lambda)$ after subselection.

## Concatenation and remaining obligation

In the finite-orbit construction use the fixed $f(w)=z$ and $\mu(w)=\mu$, which are independent of the block accuracy. After choosing a finite orbit, choose the block accuracies to have arbitrarily small sum and to be at most $\mu(w)/2$ at each of its finitely many prices. Then every conditional honest absorption chance is at least $\mu(w)/2$; summing these hazards makes honest final survival small. Honest payoff perturbations and price mismatches telescope with their sums. In the deviation ceiling the additive errors likewise sum, and the total extra floor allowance is at most $\varepsilon$, since the first live alarm starts punishment and the alarm events at distinct blocks are disjoint. An independent-randomization uniform upper minmax continuation realizes the cap to any further positive tolerance; alarms close to the eventual evaluation horizon are dealt with by choosing that horizon large compared with the fixed total block duration. The final surviving deadline can use the identification and minmax step of [the mixed-component argument](mixed-components-price-index.md).

This is a variant of the finite-block input to [Solan and Vieille, Lemma 4.1 and §4.4](https://arxiv.org/html/2512.04306v1). Their literal lemma specifies a stationary block and exact honest summary identities. The implemented block is history-dependent and has arbitrarily accurate honest identities. The preceding finite-orbit estimates justify using it. The open selection problem is to supply a proper analytical branch satisfying the displayed assumptions at each remaining price, or another usable physical block. The construction does not establish that branch. The earlier [public lottery](adaptive-public-lottery.md) handles a mean that covers deviation caps with children that can fall below them. Here both endpoints cover the exit caps, permitting the entire posterior interval and a duration bound valid even under adaptive deviations. Paper proof only.
