# Curvature required of a barrier in a one-live-state absorbing game

Use the physical game, independent-opponents' upper minmax $m$, compact box $K$, live ceiling region $K_L$, and ceiling assignments of the [polynomial alternative](absorbing-game-polynomial-barrier.md). The box contains all physical rewards in its interior. Write $h(x)$ for the absorption probability at a product $x$, $D_i(x)$ for its unconditional absorbing payoff contribution, and $u_i(x)=D_i(x)/h(x)$ when $h(x)>0$. The physical live-stage reward is $a_i(x)$, including the decision date of an exit. Absorbing rewards start on the next date. A change of the payoff on that one date has $O(1/N)$ effect on horizon averages. Multiple absorbing labels with different rewards are allowed; all expectations over them are taken using their actual transition law.

**Theorem.** For any finite number of players with finite actions in this one-live-state model, the occupation test succeeds, or every $C^2$ positive barrier in the polynomial alternative has the following property. There exist $g,\bar R\in K_L$, independent of the choice of barrier, with $d=\bar R-g\ge0$ nonzero, such that

$$
              p(g)+\nabla p(g)\cdot d\le0. \tag{1}
$$

More precisely, the other possible branch has no positive barrier at all. Along the chord from $g$ to $\bar R$, the initial derivative in (1) is negative. Positivity at $\bar R$ forces strictly positive second directional derivative somewhere along that chord by Taylor's formula. In particular neither a concave polynomial nor a coordinatewise nondecreasing polynomial can certify failure of ordinary uniform Nash existence. Concavity just along the comparable pairs in $K_L$ is already excluded. No correlated equilibrium assumption is used.

## Selecting the comparison payoffs

For $\lambda\in(0,1)$ set $\beta=1-\lambda$, $f_i(x)=\min(a_i(x),m_i)$, and consider the auxiliary normal-form payoffs

$$
             V_i^\lambda(x)=\frac{\lambda f_i(x)+\beta D_i(x)}{\lambda+\beta h(x)}.
$$

Each is continuous and quasiconcave in the player's own mix, since a superlevel condition is a concave numerator inequality after multiplying by a positive affine denominator. Kakutani gives a product $x^\lambda$ at which each player's own mix maximizes its auxiliary payoff. This is Solan's minmax clipping construction. The proof below spells out the only minmax and action-comparison facts needed. The independent-opponents' physical discounted upper minmax converges to $m_i$ as the discount rate tends to zero. [Solan, *Three-Player Absorbing Games*](https://doi.org/10.1287/moor.24.3.669) · [Solan and Vohra, §§5–6, independent minmax and clipping](https://www.kellogg.northwestern.edu/research/math/papers/1272.pdf) · [Uniform upper minmax](https://ratio.huji.ac.il/files/dp295.pdf)

Fix $i$ and $c<m_i$. If some stationary rival products at arbitrarily small $\lambda$ made every own mixed action's auxiliary payoff strictly less than $c$, then each own mix $y$ would satisfy $\min(A(y),B(y))<0$, where, with those rivals fixed,

$$
A(y)=\lambda(a_i(y)-c)+\beta(D_i(y)-ch(y)),\quad
B(y)=\lambda(m_i-c)+\beta(D_i(y)-ch(y)).
$$

Both are affine in $y$. Compactness and finite minimax give $t\in[0,1]$ with $tA(y)+(1-t)B(y)<0$ for all $y$. The strict uniform margin permits $t>0$. Dropping the nonnegative term $\lambda(1-t)(m_i-c)$ leaves

$$
             \lambda t(a_i(y)-c)+\beta(D_i(y)-ch(y))<0.
$$

At physical discount rate $\lambda'=\lambda t/(\beta+\lambda t)\le\lambda$, those fixed stationary opponents thus hold every physical stationary response below $c$. Against them the discounted one-state decision problem has a pure stationary best reply even among arbitrary behavioral strategies, by the discounted Bellman contraction. The physical discounted upper minmax would be below $c$ along rates tending to zero. This contradicts convergence to $m_i$. Hence every subsequential limit $g_i$ of the auxiliary equilibrium values is at least $m_i$.

Take a common subsequence along which $x^\lambda\to x$, $V^\lambda(x^\lambda)\to g$ and $q_\lambda=\lambda/(\lambda+\beta h(x^\lambda))\to q$. For **every** pure action $b$ of $i$ with $h(b,x_{-i})>0$, its auxiliary stationary payoff against $x^\lambda_{-i}$ tends to $u_i(b,x_{-i})$. Optimality therefore gives $u_i(b,x_{-i})\le g_i$, regardless of its support probability. For zero hazard its physical one-step minimum-payoff continuation gives $m_i\le g_i$. In particular all physical one-step deviations with floor continuation are bounded by $g_i$ at $x$.

If $h(x)>0$, then $u(x)=g$. Give every live child ceiling $g$ and every absorbing label its actual payoff. Every pure action with positive hazard has one-step payoff at most $g_i$ by the preceding bound, and zero-hazard actions give $g_i$. Honest payoffs equal $g$. Thus there is a zero-slack feasible assignment with $p(g)\le(1-h(x))p(g)$, precluding any positive barrier. If $h(x)=0$ and $q=1$, then $g=f(x)\le a(x)$. The one-step floor bounds show that the single feasible product $x$ gives a cooperative occupation with reward $a(x)$. This includes the case of a game with no absorbing move.

It remains to consider $h(x)=0$ and $q<1$. On a tail $h(x^\lambda)>0$. A *minimal exit* $e=(L,b_L)$ from $x$ specifies a nonempty set of changed actions outside the respective supports. With the other players at $x$, these changes give positive hazard, and no proper subset of them does. Let $R_e=u(b_L,x_{-L})$. After a further subsequence the conditional exit payoff $u(x^\lambda)$ tends to a convex combination $\bar R=\sum_e\mu_e R_e$ of minimal exits. Here is the finite-product argument. For a prescribed minimal exit the product of the probabilities of its rare actions is $O(h(x^\lambda))$, since the remaining support actions can complete it to a positive-hazard move with probability bounded below. Additional outside-support changes cost a further factor tending to zero. Every absorbing move contains a minimal subset among its marked changes. Thus conditional mass on supersets with additional changes vanishes. When exactly the minimal set occurs, the other players' support probabilities converge to $x_{-L}$; conditioning on absorption gives $R_e$. This argument also handles random absorption conditional on a pure move.

Taking limits gives $g=q f(x)+(1-q)\bar R$. Consequently $\bar R\ge g$ since $f\le m\le g$. For a positive-mass singleton exit $e=(\{i\},b)$ one has the additional own-payoff equality $(R_e)_i=g_i$. To verify it, write $U_i^\lambda=V_i^\lambda(x^\lambda)$ and $H_i^\lambda(b)=\beta[D_i(b,x^\lambda_{-i})-U_i^\lambda h(b,x^\lambda_{-i})]$. The selected own mix maximizes $\lambda f_i(y,x^\lambda_{-i})+H_i^\lambda(y)$. Uniform Lipschitz continuity of $f_i$ in $y$ and transfers in both directions between supported actions bound their pairwise $H_i^\lambda$ differences by $C\lambda$. Their weighted mean equals $\lambda(U_i^\lambda-f_i(x^\lambda))=O(\lambda)$. Thus every supported $b$, even with vanishing weight, satisfies $H_i^\lambda(b)=O(\lambda)$. For a positive-mass singleton, $b$ is eventually supported and $h(b,x_{-i})>0$, proving the equality in the limit. This is the singleton tie in Solan's construction. No restriction on the payoff dimension or number of players enters. [Solan and Vohra, Lemmas 6.4–6.9](https://www.kellogg.northwestern.edu/research/math/papers/1272.pdf) · [Earlier local reconstruction of the clipping argument](one-team-clipping.md)

## One feasible trial for each selected exit

Fix a positive-mass exit $e=(L,b_L)$. Each member of $L$ independently uses its changed action with probability $\varepsilon$ and otherwise plays its baseline mix. Others play $x_j$. The resulting product has $h=\varepsilon^{|L|}h(b_L,x_{-L})$, with conditional reward exactly $R_e$ by minimality. For a player's supported action $b$ write $H_{jb}$ for its conditional hazard, and $U_{jb}$ for that player's conditional absorbing mean when the hazard is positive. If $|L|\ge2$, every $H_{jb}=O(\varepsilon)$ since at least one *other* change is needed unless the current action prevents absorption altogether. If $|L|=1$ the same estimate applies to every player other than its sole actor. All constants below may depend on the frozen game and the exit.

For the coordinates just covered take parent ceiling $w_j=g_j+C\varepsilon$. If $|L|=1$, take the singleton actor's coordinate $w_i=g_i$. Choose absorbing ceilings equal to the true payoffs. For an honest live child, meaning that the realized joint action lies in the support of this trial, set its $j$th ceiling for a realized supported own action $b$ to

$$
 z_{jb}=\frac{w_j-H_{jb}U_{jb}}{1-H_{jb}}
$$

in the $O(\varepsilon)$ cases, using zero for $H_{jb}U_{jb}$ at zero hazard. This ensures each supported action gives exactly $w_j$. The singleton actor instead gets live ceiling $g_i$ for all its supported actions. Its changed action gives exactly $g_i$ whether it absorbs surely or partially, by the singleton tie. Its baseline actions have zero hazard. After an off-support joint action assign all live coordinates their respective physical floors.

Choose $C$ larger than a uniform bound on $|z_{jb}-w_j|/\varepsilon$ for the $O(\varepsilon)$ coordinates, which is possible with a bound independent of $C$ for all small enough $\varepsilon$, since $g$ is interior to $K$ and we may fix $C\varepsilon<1$. Then these ceilings exceed their floors and stay in the box. At the original product $x$, each off-support floor-continuation deviation has value at most $g_j$. As the tested opponents change by $O(\varepsilon)$, that value changes by $O(\varepsilon)$ uniformly, by multilinearity of the floor-continuation payoff. Increase $C$ once to cover this bound. A singleton actor faces unchanged opponents, so it needs no buffer even at a tied off-support action. All ceiling inequalities now hold with honest slack zero and zero terminal excess. Unobserved or privately recommended actions are unnecessary. The assignment uses the publicly recorded action after survival.

For each nonexceptional coordinate $|z_{jb}-w_j|\le C' H_{jb}$, $\max_b H_{jb}=O(\varepsilon)$ on its support, and $\sum_b x_j^\varepsilon(b) H_{jb}=h$. The exceptional singleton coordinate never changes on survival. Hence

$$
 E_L\|Z-w\|^2 = O(\varepsilon h).
$$

Expand the ceiling inequality $p(w)\le E_L p(Z)$ at $w$. Since $E_L(Z-w)=h(w-R_e)$ exactly, the bounded second derivatives on the live box give

$$
       p(w)+\nabla p(w)\cdot(R_e-w)\le O(\varepsilon).
$$

All roots tend to the *same* $g$ despite different exit-specific buffers. Take $\varepsilon\downarrow0$ and average by $\mu$ to obtain (1). If $\bar R=g$, (1) directly contradicts positivity, including the residual case $q=0$. Thus any barrier requires $0<q<1$ and $\bar R\ne g$. If $p$ is concave along that chord, its value at $\bar R$ is at most the left side of (1). For a coordinatewise nondecreasing $p$, its one-sided derivative in direction $d\ge0$ is nonnegative. Each property contradicts positivity.

## Slack at larger common ceilings

The test also restricts every common trial center $y\ge g$ inside the upper boundary of $K$. For a minimal exit with at least two actors repeat the construction at $y$ in place of $g$, with the same buffers. For a singleton exit of $i$, set $w_i=y_i$ and set every supported live child coordinate of $i$ to $y_i$. Its changed action now earns at most $y_i$, and its other actions obey the same upper comparisons. In that coordinate there is honest slack exactly $h(y_i-g_i)$, while all other coordinates have zero honest slack. The normalized live variance still tends to zero. With $e_i$ a unit coordinate, $E_L(Z-w)=h(w-R_e)-h(y_i-g_i)e_i$ in this singleton trial. The Taylor comparison at $y$ yields

$$
 p(y)+\nabla p(y)\cdot(R_e-y)\le
 \begin{cases}(1-\partial_i p(y))(y_i-g_i),& e\text{ is a singleton of }i,\\
 0,&e\text{ requires at least two actors}.\end{cases}
$$

Write $s_i$ for the total $\mu$-mass of singleton exits of $i$. Averaging therefore gives $p(y)+\nabla p(y)\cdot[\bar R-y+s\odot(y-g)]\le s\cdot(y-g)$, where $\odot$ is coordinatewise multiplication. In particular take $y_i=g_i+(\bar R_i-g_i)/(1-s_i)$ when $s_i<1$, and $y_i=g_i$ otherwise. This $y_i$ is the average terminal receipt conditional on an exit other than a singleton of $i$ when that event has positive probability. Each coordinate is in the physical reward range. If $s_i=1$, the singleton tie gives $\bar R_i=g_i$. The resulting right side is $\sum_{i:s_i<1}s_i(\bar R_i-g_i)/(1-s_i)$. A zero sum excludes all positive barriers. A positive sum measures the residual left by this calculation.

## Exact affine test using all one-step assignments

There is an independent geometric characterization for affine barriers. For any feasible assignment with $h>0$ put $R=E_A r/h$ and

$$
       b_i=(w_i-E_L Z_i-E_A r_i)/h\ \ge0.
$$

Let $S_0$ be the compact set of all limit points of $R$ along sequences of such assignments with $\sum_i b_i\to0$. It is closed by a diagonal choice, and bounded by the physical reward box. Allow $S_0$ to be empty. A positive affine barrier exists exactly when $\operatorname{conv}(S_0)\cap K_L=\varnothing$.

Indeed for $p=a+\beta\cdot w$ its Bellman inequality at $h>0$ is exactly $p(R)\le(\mathbf1-\beta)\cdot b$. Taking limits gives necessity. Conversely, strictly separate the two compact convex sets by an affine $q$ positive on $K_L$ and negative on $S_0$ (take $q=1$ for empty $S_0$). On all assignments with $q(R)\ge0$, the nonnegative sum $\sum b_i$ has a uniform positive lower bound $\kappa$, if this collection is nonempty, by compactness of possible $R$ and the definition of $S_0$. Scale $q$ by a small positive number so that $|\beta_i|\le1/2$, $p(R)\le\kappa/2$ on physical conditional rewards and $p\le1$ on $K_L$. This proves all inequalities with $h>0$, the timeout bound, and also the $h=0$ inequality since each unnormalized slack is nonnegative. Strict separation allows rational coefficients and scaling. The preceding rare trials have $b=0$ and put $\bar R\in\operatorname{conv}(S_0)\cap K_L$ in the residual case. The positive-hazard clipped limit puts $g$ there directly.

## Physical implementation in a partial-absorption family

A [publicly verifiable calendar of partially absorbing attempts](observable-partial-exit-calendar.md) realizes actual successor values in a four-player positive-partner game, where every choice of eligible singleton weights still leaves an essential actor with a strict payoff surplus.

**Status and remaining gap.** These are paper results. In general the free ceilings of different trials need not be actual successor payoffs, compatible across time, or cheap to deliver. Equation (1) permits polynomials with positive curvature and negative directional derivative on an increasing payoff chord. Outside the stated physical-calendar criterion, a proof in the residual case must exclude such barriers or link the trial continuations at vanishing total cost. No numerical or Lean verification was used.
