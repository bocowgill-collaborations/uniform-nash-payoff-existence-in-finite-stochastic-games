# Cumulative absorption on a semialgebraic continuation branch

In an ordinary quitting game a finite, nonempty set $I$ of players chooses independently between quitting and continuing at each live date. The first nonempty quitting coalition $S$ fixes $r(S)\in\mathbb R^I$ from that date onward. Every live date of unanimous continuation pays $c\in\mathbb R^I$. Write $\Gamma(b)$ for the one-stage game with the same quitting payoffs and payoff $b$ at unanimous continuation.

## An order test

**Theorem.** Fix $x_0>0$. Let $w:[0,x_0]\to\mathbb R^I$, $f:(0,x_0]\to(0,x_0]$, and $p:(0,x_0]\to[0,1]^I$ be continuous semialgebraic functions. For each $x>0$ assume $f(x)<x$ and assume that the independent mixed actions with quitting probabilities $p_i(x)$ form a Nash equilibrium of $\Gamma(w(x))$, with expected payoff vector $w(f(x))$. Define
$$
 h_{-i}(x)=1-\prod_{j\ne i}(1-p_j(x)).
$$
Write $x-f(x)\sim a x^\alpha$ as $x\downarrow0$, with $a>0$. For each $i$, write $h_{-i}(x)\sim b_i x^{\beta_i}$ with $b_i>0$, or set $\beta_i=+\infty$ if $h_{-i}$ is zero near zero. These leading terms exist by the one-variable Puiseux expansion for semialgebraic functions. The proof also applies to any continuous branch with the displayed leading terms.

If $\beta_i\le\alpha-1$ for every $i$, then $w(0)$ is a uniform Nash payoff from the live state. Specifically, for every $\varepsilon>0$ there exist an independent behavioral profile and an integer $N$ such that for every $n\ge N$, every player's expected $n$-stage average is within $\varepsilon$ of $w_i(0)$, and no unilateral behavioral deviation increases that average by more than $\varepsilon$. Absorbing initial states have their fixed payoffs.

**Proof.** Put $x_j=f^j(x_0)$. The sequence decreases to zero, since a positive limit would be a fixed point of the continuous map $f$. Since $0<x-f(x)<x$, we have $\alpha\ge1$.

1. **Cumulative rival hazard.** If $\alpha>1$, then $x_{j+1}/x_j\to1$. Applying the mean value theorem to $y^{1-\alpha}$ gives
   $$
   x_{j+1}^{1-\alpha}-x_j^{1-\alpha}
       \longrightarrow a(\alpha-1),\qquad
   x_j\sim [a(\alpha-1)j]^{-1/(\alpha-1)}.
   $$
   Thus $\sum_j h_{-i}(x_j)$ diverges precisely when $\beta_i\le\alpha-1$, including equality. If $\alpha=1$, then $0<a\le1$ and $x_{j+1}/x_j\to1-a<1$. The iterates eventually decay at least geometrically, including when $a=1$. Every positive $\beta_i$ gives a summable hazard, while $\beta_i=0$ gives an eventually positive lower bound. In both cases the stated order condition implies
   $$
   q_{-i,k}=\prod_{j=0}^{k-1}(1-h_{-i}(x_j))\longrightarrow0
   $$
   by $1-h\le e^{-h}$. A rival certain to quit at an earlier iterate also makes the product zero, irrespective of the asymptotic test.

2. **Finite equilibrium.** In a $k$-date auxiliary game play $p(x_{k-1}),p(x_{k-2}),\ldots,p(x_0)$ in this chronological order while live. The auxiliary evaluation pays the first quitting reward, or $w(x_0)$ if everyone continues through date $k$. Backward induction gives an exact subgame-perfect Nash equilibrium for this evaluation, with initial payoff $w(x_k)$. At the last date the continuation after unanimous continuation is $w(x_0)$, and each preceding date has the continuation used in its one-stage Nash condition. Under any deviation by $i$, timeout requires every rival to continue on the unique surviving history throughout the block. Its probability is at most $q_{-i,k}$, regardless of the deviator's choices. The honest timeout probability $q_k$ is at most every $q_{-i,k}$.

3. **Long Cesàro horizons.** Extend the block by any fixed behavioral profile after timeout. Let $D$ bound the range of each coordinate over $c,w(x_0)$, and all $r(S)$. Couple the auxiliary and extended plays through the block. On absorption by date $k$, at most $k$ stage rewards differ from the auxiliary terminal reward. On timeout the average and auxiliary reward differ by at most $D$. For $n\ge k$, the honest expected average therefore differs from $w_i(x_k)$ by at most $D(k/n+q_k)$. Any deviator's expected average is at most its auxiliary payoff plus $D(k/n+q_{-i,k})$. Exact finite optimality bounds the latter auxiliary payoff by $w_i(x_k)$. Take $k$ large enough that $w(x_k)$ is close to $w(0)$ and all timeout errors are small, then take $N$ large enough that $2Dk/N$ fits the remaining error. The same extension works for all $n\ge N$. $\square$

**One exceptional player.** Suppose the honest timeout still tends to zero and $q_{-j,k}\to0$ for all $j\ne i$. The conclusion also holds if $m_i\le w_i(x_0)$, where $m_i$ is the infimum over independent rival profiles of $i$'s best terminal payoff, paying $c_i$ on perpetual survival. After timeout prescribe a rival profile capping $i$'s terminal payoff at $m_i+\eta$. Its expected Cesàro bound is at most $m_i+2\eta$ at all sufficiently long horizons, uniformly over deviations. Indeed, the extra error in the stage-$t$ upper bound is at most $D\Pr(t<T_{-i}<\infty)$, where $T_{-i}$ is the first rival quit date in that continuation. A deviation that waits past $t$ can be compared with never quitting, and a deviation that quits by $t$ already realizes its terminal payoff by then. Independent planned dates extend the comparison to every behavioral deviation. The error tends to zero in Cesàro mean. Applying this bound conditionally on timeout gives the exceptional deviator an upper bound of $w_i(x_k)+Dk/n+2\eta$ for large $n$. The estimates for honest play and deviations by every other player apply as in step 3. Let $\eta$ be smaller than the desired slack. [Terminal deviation bounds](finite-certificates.md) and [minmax bounds on timeout](minmax-timeout.md)

## A branch with harmonic cumulative hazard

Take two players with opposite payoffs. Both solo quits pay player 1 zero, a joint quit pays one, and perpetual continuation pays one. For $w(x)=(x,-x)$, $0<x\le1$, player 1's matrix in $(Q,C)$ order is
$$
 \begin{pmatrix}1&0\\0&x\end{pmatrix}.
$$
The mixing conditions $p=x(1-p)$ for each opponent give the unique Nash profile $p_1=p_2=x/(1+x)$ and the preceding promise $w(x/(1+x))$. Each pure action has a strict best reply to it, and the best replies cycle, excluding a pure or partly pure equilibrium for $x>0$. Here $\alpha=2$ and both $\beta_i=1$. In fact,
$$
 x_k=\frac{x_0}{1+kx_0},\qquad
 q_{-i,k}=\frac1{1+kx_0},\qquad
 q_k=\frac1{(1+kx_0)^2}.
$$
The product for one rival telescopes because its survival factor at $x_j$ is $(1+jx_0)/(1+(j+1)x_0)$. Every finite step has positive hazard, and the strict decrease of $x$ excludes a cycle on the positive part of the branch. The total one-stage absorption probability summed along its iterates diverges like $2\log k$, although its mean tends to zero. Even in the closure of this selected branch, every invariant probability is concentrated at zero because invariance gives $\int x\,d\mu=\int f^k(x)\,d\mu\to0$ by bounded convergence.

At the limiting promise $w(0)$, the one-stage equilibria are exactly $p_2=0$, $0\le p_1\le1$, so other selections at the endpoint can have positive hazard. In the actual game with $c=(1,-1)$, player 1's terminal reward is $\mathbf1_{\{D_1=D_2\}}$, including equality at infinity, for the two independently planned quit dates. Against any law of $D_2$, some date has positive mass and player 1 can choose it. Against any law of $D_1$, player 2 can choose finite dates with arbitrarily small mass. An exact terminal Nash equilibrium would therefore have payoff both strictly positive and at most zero. The order test yields the uniform approximate payoff $(0,0)$. Stationary approximations also exist. If both players quit at a constant rate $\delta\in(0,1)$, each planned-date atom has mass at most $\delta$, so every unilateral terminal gain is at most $\delta$. The rival has geometric survival against any deviation, which gives the same bound up to vanishing error at long Cesàro horizons. The existence of appropriate branches for arbitrary quitting games remains open.
