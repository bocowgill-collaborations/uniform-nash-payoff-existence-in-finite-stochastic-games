# A two-discount test for the uniform Nash payoff problem

## Statement

For an ordinary stationary product profile $x$, write $P_x$ for its stochastic state-transition matrix, $g_x$ for its matrix of expected one-stage rewards, and
$$
 D_r(P)=r[I-(1-r)P]^{-1},\qquad u_r(x)=D_r(P_x)g_x .
$$
The maximum norm below is over **all** players and initial states. Let $B_{i,r}(x_{-i})(s)$ be player $i$'s best discounted value against the stationary rivals, over all behavioral responses. This is a finite discounted Markov decision problem. In the following test $x$ is held fixed when changing $r$.

**Theorem.** Suppose there are rates $\lambda\downarrow0$ and corresponding stationary product profiles such that
$$
   \|B_\lambda(x)-u_\lambda(x)\|_\infty+
   \|u_{2\lambda}(x)-u_\lambda(x)\|_\infty\longrightarrow0. \tag{1}
$$
The game has a uniform Nash payoff in the sense of FC #7957. Any subsequential limit $v$ of these $u_\lambda(x)$ can be implemented. Moreover one can implement a common limit of all on-path expected empirical state-action frequencies, even when additional players with singleton action sets have arbitrary bounded payoffs. The latter players need not satisfy the second term of (1).

This gives a sufficient test for the original game even when its finite state space contains several live states. For algebraic data (1) is decidable as a sentence over the real closed field: for every positive tolerance there exist a smaller positive discount and a stationary product profile with total error below that tolerance. The equations for $D_r$ are linear conditional on the profile; $B$ is characterized by the finite discounted Bellman maximum. The test can fail while the full target holds.

**Selection.** Choosing the limiting payoff $v$ as an extra parameter, apply semialgebraic curve selection at any limit point of $(\lambda,x,u_\lambda,B_\lambda)$. Reparameterize by its strictly increasing discount coordinate in a small interval. All functions along the selected branch are semialgebraic, admit eventual one-sided monotonicity coordinatewise, and a vanishing scalar defect in (1) is $O(\lambda^\kappa)$ for some $\kappa>0$. Existence of stationary discounted equilibria alone only forces the first term to vanish. For background on semialgebraic selection of multiplayer stationary Nash equilibria see [Solan, Corollary 8.14](https://www.math.tau.ac.il/~eilons/book.pdf).

## Resolvents and the honest law

Write $u_r,R_r,P,g$ for $u_r(x),[I-(1-r)P]^{-1},P_x,g_x$ on a fixed branch point. The resolvent identity gives
$$
 u_r-u_\lambda=\frac{r-\lambda}{s-\lambda}
 [I+(s-r)R_rP](u_s-u_\lambda).
$$
For $r\ge s=2\lambda$ the bracket has norm at most $1+(r-s)/r\le2$. Hence for every rational $\theta<1$ sufficiently close to 1,
$\|u_{\lambda^\theta}-u_\lambda\|=O(\lambda^{\theta-1+\kappa})=o(1)$. Conversely, when $\lambda<r<s$, the whole operator has maximum row sum $s(r-\lambda)/(r(s-\lambda))\le1$. Calibration at a single faster power on all states implies the twofold test. This algebra re-evaluates the very same policy.

Every entry of $D_\mu(P_\lambda)$ is a quotient of finite polynomials in $\mu$ with semialgebraic coefficients in $\lambda$. Discard identically vanishing coefficients; the rest have leading nonzero Puiseux monomials. Excluding finitely many slopes $\theta$, the leading exponent in each polynomial at $\mu=\lambda^\theta$ is attained uniquely. In an open interval immediately to the left of 1, all leading numerator and denominator indices are fixed. Shrink the interval at any zero of the exponent difference of a quotient. All entries are bounded, so each entry's limit is either zero or the fixed ratio of two leading coefficients. Thus the occupation matrices have a common stochastic limit $E$ for all rational powers in this interval. The zero numerator gives the zero entry. This is the precritical occupation limit for the branch. In the regular-chain literature it is also described by instantaneous mixing before the critical time scale. [Jaffuel and Oliu-Barton, Definition 3 and Theorem 3.1](https://arxiv.org/pdf/2003.02487)

Choose two such rational exponents $0<\theta_0<\theta_1<1$ also satisfying the preceding calibration estimate. Set $\rho_j=\lambda^{\theta_j}$. For each passive observable $f(s,a)$ use the honest promise $w_\lambda=D_{\rho_1}f_x$; for active rewards use $v_\lambda=u_\lambda$. For either kind of coordinate, denote its promise by $b_\lambda$, its one-stage expected reward by $g_\lambda$, and let
$$
 h_\lambda=(1-\rho_0)D_{\rho_0}g_\lambda/\rho_0.
$$
The two faster occupation matrices have the same limit in operator norm. Consequently
$$
  g_\lambda-b_\lambda=(I-P_\lambda)h_\lambda+o(1),
  \qquad \|h_\lambda\|=O(\lambda^{-\theta_0}). \tag{2}
$$
For passive observables the limit of $w_\lambda$ is $E f_{x_0}$. In particular the occupation target from state $s$ at $(k,a)$ is $E(s,k)x_0(k,a)$. All coordinates can be treated at once by taking finitely many indicator observables.

Use at time $t\ge1$ the product $x(\lambda_t)$, where $\lambda_t=(t+t_0)^{-a}$ and $1/\theta_1<a<1/\theta_0$. All active and passive honest promises have total absolute *conditional expected* drift, summed uniformly over states and dates, tending to zero as $t_0\to\infty$. Indeed the Bellman reward equation bounds $\|(P-I)b_\lambda\|$ by $2M r/(1-r)$ with $r=\lambda$ or $\rho_1$, for rewards bounded by $M$. The rates along the schedule are summable, and the variation of the bounded semialgebraic promises on the remaining tail tends to zero. Thus $\mathbb E b_t(S_t)$ stays arbitrarily close to the initial limiting promise.

Here is the pathwise estimate needed for monitoring. Put $d=a\theta_0<1$. For fixed $t_0$, the size of $h_t=h_{\lambda_t}$ up to time $N$ is $O(N^d)$; its cumulative temporal variation in maximum norm is also $O(N^d)$, by eventual monotonicity coordinate by coordinate in a finite state set. The expected conditional quadratic variation of the martingale with differences $h_t(S_{t+1})-P_t h_t(S_t)$ is $O(N^{2d}+N^{1+d})$. Indeed conditionally the variance is
$$
 P_t h_t^2-h_t^2+(h_t-P_t h_t)(h_t+P_t h_t),
$$
and (2) bounds $h_t-P_t h_t=g_\lambda-D_{\rho_0}g_\lambda$ uniformly. Summing expectations telescopes the first two squares up to $O(N^{2d})$ by coordinatewise variation. Doob's maximal inequality at $N=2^j$ and Borel–Cantelli give $M_N/N\to0$ almost surely, since the dyadic upper bounds are summable. The sum of $h_t(S_t)-h_t(S_{t+1})$ is $O(N^d)$ by temporal variation. The realized reward minus $g_{\lambda_t}(S_t)$ is a bounded martingale difference. Formula (2) therefore implies, under honest play, for every coordinate,
$$
          N^{-1}\sum_{t\le N}(g(s_t,a_t)-b_t(S_t))\to0
              \quad\text{almost surely}. \tag{3}
$$
Constants in this law may depend on the chosen start offset; the alarm threshold below is chosen afterwards. No uniform-in-offset strong law is needed.

## Incentives and a single horizon threshold

Use the discounted best-response account $D^i_t(s)=B_{i,\lambda_t}(x_{-i}(\lambda_t))(s)$. It is bounded and semialgebraic, with limit $v_i$ by (1). Its one-stage Bellman inequalities give, for every unilateral action before an alarm,
$$
  E[D^i_{t+1}(S_{t+1})\mid{\cal F}_t]
  \le D^i_t(S_t)+2M\lambda_t/(1-\lambda_t)+\|D^i_{t+1}-D^i_t\|_\infty .
$$
The total positive error is arbitrarily small for $t_0$ sufficiently large. This step works for approximate stationary equilibria in (1): it does not sum their one-shot regrets. All $D_t^i(s)$ are at least the discounted independent-opponent upper minmax, hence at least $m_i(s)-o(1)$, uniformly on the selected tail. Here $m_i(s)$ is the uniform upper minmax and the error uses convergence of discounted upper minmax to it. [Neyman, uniform minmax and discounted limits](https://ratio.huji.ac.il/files/dp295.pdf)

Fix a slack $h>0$. Choose the offset so total account drift, variance-free honest promise drift, the errors in the initial promises, and $\sup_{i,t,s}|D_t^i(s)-v_{\lambda_t,i}(s)|$ are each at most $h$. By (3) there is a finite $C$ such that the honest probability of some active coordinate's cumulative realized surplus above $D_t^i$ exceeding $C+2ht$ at any time $t$ is below $h$. On the first such prefix use deterministic deviator identification and, starting from the actual successor state, punish the identified player with a uniform $h$-minmax profile. The incorrect-identification event has probability at most $2\sqrt{nh}$ under every unilateral deviation, using the first-trigger prefix formulation, and representing chance by a public half-stage after the strategic move. Use a slightly larger $h$ if a strict honest probability bound is required. [Alon et al., Theorem 2.6 and §4](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf)

Under a unilateral deviation freeze $D_t^i(S_t)$ at the state immediately after the triggering stage. At each deterministic date its expected frozen value is at most the initial promise plus $O(h)$ by the summed drift bound. Up to the alarm the cumulative payoff exceeds the running account by at most $C+2hN+2M$, allowing one overshoot. After correct identification, for the remaining $L$ stages the expected total payoff is at most $L(D_\mathrm{frozen}+2h)+2MH_h$, where $H_h$ is the common uniform punishment threshold. Wrong identification costs at most $2MN$ times its indicator. Adding the estimates, every deviating $N$-stage average is at most
$$
      v_i(s)+O(h+M\sqrt{nh})+(C+2M+2MH_h)/N .
$$
This argument compares the **unconditional** expected stopped account at deterministic dates and allows deviations to know $N$. Under honest play the change to the scheduled profile costs at most $2Mh$ in every horizon, by coupling up to the alarm. Equations (2)–(3) and the honest drift bound give its expected average within $O(h)+o_N(1)$ of the initial limit, including every passive coordinate. Taking $h$ small, then one common threshold over all finitely many states and coordinates, proves both inequalities in the question. ∎

## Exact boundary and examples

For two active zero-sum players, constant payoff for a stationary saddle-point branch implies (1). In detail, let $F_\lambda(n)$ be the expected normalized discounted payoff accumulated through $n$ stages under that branch and $q=(1-2\lambda)/(1-\lambda)$. Summation by parts gives $u_{2\lambda}=2(1-q)\sum_{n\ge1}q^{n-1}F_\lambda(n)$. Replacing $F_\lambda(n)$ by $[1-(1-\lambda)^n]v$ gives exactly $v$. The constant-payoff theorem makes the replacement error $o(1)$ uniformly in $n$, using bounded-reward equicontinuity in cumulative discount mass. Thus adding arbitrary passive recorders preserves existence. The published almost-stationary uniform equilibria also give some occupation target by coupling; the argument here identifies a target from the chosen discounted branch. [Catoni, Oliu-Barton and Ziliotto, Theorems 2.3 and 3.1](https://arxiv.org/abs/1811.04518) · [Flesch, Thuijsman and Vrieze, Theorem 2.1 and §3](https://dke.maastrichtuniversity.nl/f.thuijsman/almost%20stationary%20epsilon.pdf)

In the Big Match add an observer paid one on and after absorption and zero before. The unique stationary discounted saddle has stop probability $\lambda/(1+\lambda)$ and fair columns. At evaluation $r$ the observer receives $\lambda/(\lambda+r)$. Its target from the theorem is zero at the live state, although its rewards at $\lambda$ and $2\lambda$ are $1/2$ and $1/3$. Requiring (1) on incentive-free coordinates would discard this application.

For a contrasting **two-active-player** example, Sorin's absorbing top row pays $(1,0),(0,2)$, and its live bottom row pays $(0,1),(1,0)$. A stationary probability $p$ of playing top and $q$ of left define $z=p/[\lambda+(1-\lambda)p]$. Against the stationary rivals the row best payoff is $\max(q,1-q)$ and the column best payoff is $\max(2z,1-z)$. The two stationary payoffs are $zq+(1-z)(1-q)$ and $2z(1-q)+(1-z)q$. They form the mixed-payoff equations of a fixed $2\times2$ game with unique Nash mixture $z=1/3,q=1/2$. Hence even arbitrary vanishing stationary discounted regret forces $p/\lambda\to1/2,\ q\to1/2$. At $2\lambda$ the column payoff tends to $3/5$, against $2/3$ at $\lambda$. No possible choice of approximate stationary Nash branch meets (1), although the unrestricted game has uniform equilibria. This excludes an unconditional proof by this selection criterion, even with vanishing uniform perturbations of the discounted payoff functions. [Sorin, Theorems 1–2](https://perso.imj-prg.fr/sylvain-sorin/wp-content/uploads/sorin-pub/Asymptotic%20Properties%20of%20a%20Non-Zero%20Sum%20Stochastic%20Game.pdf)

A sufficient general-sum condition is that each player, against *every* stationary opponent profile, can steer from each state to each other in expected time at most a universal $K$. Following that steering policy and then reverting to an exact stationary discounted equilibrium gives oscillation over states of each equilibrium payoff at most $2M\lambda K$, by the stopping-time discount bound $1-(1-\lambda)^T\le\lambda T$. For $r=2\lambda$, the resolvent identity $u_r-v_\lambda=((r/\lambda)-1)(I-D_r)v_\lambda/(1-r)$ forces a vanishing defect. The steering condition is unilateral, and cooperative communication is insufficient.

The resolvent and martingale arguments, including the uniformity in deviations and the spectator extension, were reconstructed independently. No novelty or general nonexistence claim is made. The failure of (1) identifies precisely where a stationary branch proof ends. The unresolved task is a selection of sufficiently calibrated **history-dependent** plans or an unrestricted positive lower bound on regret.

Allowing the two players separate positive discount rates in Sorin's example does not change the indifference mechanism. Row's two pure long-run options against stationary column still pay $q$ and $1-q$, independently of row's own rate. Column's options still pay $2z$ and $1-z$, with $z=p/[\lambda_2+(1-\lambda_2)p]$ determined by column's rate $\lambda_2$. Boundary profiles cannot be equilibria: if row never stops, column chooses left and row prefers to stop, while if row always stops, column chooses right and row prefers to wait. Thus the interior stationary equilibrium has $q=1/2$ and $p=\lambda_2/(2+\lambda_2)$. Varying row's discount leaves the same column calibration failure when this fixed profile is tested at $\lambda_2$ and $2\lambda_2$. This calculation concerns stationary discount selection. The unrestricted game has uniform payoffs.
