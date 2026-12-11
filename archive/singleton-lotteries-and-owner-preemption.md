# Singleton lotteries and uniform Nash payoffs with a strategic prize selector

## Result

There is one live state, a set $I$ of $n\ge2$ owners, and one additional player, the selector. Each owner independently chooses to quit or wait and the selector simultaneously chooses a label from a nonempty finite set $A$. Actions and subsequent states are public. A nonempty quitting set $J$ earns the permanent vector $r^J(a)$ beginning on that date. If everyone waits, the live payoff is $g(a)$ and the game repeats. Exogenous draws of a permanent prize can be replaced by their conditional means. If the permanent prize starts one date later, the difference in expected averages is bounded uniformly by a constant divided by the horizon. All arrays are finite and may have either sign.

Write $r_i^j=r_i^{\{j\}}$, $s_i(y)=r_i^i(y)$, and extend all label-dependent rewards linearly to $y\in\Delta(A)$. A lottery $\alpha\in\Delta(I)$ over singleton quits gives owner $i$ the expected payoff $L_i(\alpha,y)=\sum_j\alpha_jr_i^j(y)$.

**Theorem.** Suppose
$$
  \forall y\in\Delta(A),\ \forall\alpha\in\Delta(I),\
  \exists i\in I,\quad L_i(\alpha,y)\le s_i(y). \tag{1}
$$
Then the game admits a uniform Nash equilibrium payoff with independent behavioral strategies. For each $\varepsilon>0$ one profile works from every state against all unilateral behavioral deviations for every sufficiently large horizon. Condition (1) holds, in particular, if one owner weakly prefers its own singleton quit to every other singleton quit under each pure label. There are no restrictions on live rewards, the selector’s rewards, or the rewards for simultaneous quits.

Thus a counterexample in this class requires a common label mixture and a singleton lottery that strictly improve every owner’s payoff relative to that owner's own singleton. This necessary condition for a counterexample is a finite system of real polynomial inequalities when the data are rational. Its feasibility alone gives no conclusion about existence. The theorem includes the three-owner, two-label class subject to (1).

## An auxiliary stationary fixed point

Set $b_i(y)=s_i(y)-\min_{j\ne i}r_i^j(y)$. For each $(\alpha,y)$ there is a witness in (1) with $b_i(y)\ge0$. For full-support $\alpha$, a nonpositive weighted sum of the differences $r_i^j(y)-s_i(y)$, with zero own term, requires some rival term to be nonpositive. Approximate a boundary $\alpha$ by full-support lotteries at the same $y$. A subsequence uses one witness $i$, and both inequalities pass to the limit.

For $\eta>0$ let $w_i^\eta(y)=\max(0,\min(1,1+b_i(y)/\eta))$, and put
$$
 t_i^\eta(y)=w_i^\eta(y)(s_i(y)-1)+(1-w_i^\eta(y))g_i(y).
$$
Use discount weight $\lambda\in(0,1)$ for the current stage. At stationary owner quitting probabilities $x=(x_i)$ let $P_x(J)$ be the independent product probability of the quitting set $J$, $S=P_x(\varnothing)$, and $h=1-S$. For a stationary profile $(x,y)$ assign owners the auxiliary live reward $t_i=t_i^\eta(y)$ and the selector its actual live reward $t_0=g_0(y)$. Define the stationary discounted values by
$$
 V_i(x,y)=\frac{\lambda S t_i+\sum_{J\ne\varnothing}P_x(J)r_i^J(y)}
                    {\lambda S+h}. \tag{2}
$$

A stationary best-response fixed point exists. For an owner facing stationary opponents and fixed $y$, the numerator and strictly positive denominator in (2) are affine in its own quitting probability. The maximizers are nonempty and convex, since each upper level set is an interval. For the selector the payoff is affine in its own mixture, as $h$ is independent of its choice and $t_0=g_0(y)$. Continuity of all objectives gives closed graphs of the best-response correspondences on compact simplexes. Kakutani's fixed-point theorem applies to their product. This argument defines a fixed point for continuous auxiliary objectives in stationary strategies. It does not require $t_i^\eta$ to be an expected stage payoff under a pure-label payoff array.

At the fixed point let $Q_i$ be owner $i$'s expected permanent reward from quitting immediately against the fixed rivals. It is also its value from the stationary choice to quit surely, so $Q_i\le V_i$. If $x_i>0$, then $Q_i=V_i$: an affine numerator minus $V_i$ times its affine denominator is nonpositive everywhere and is zero at the optimizer; its value at 1 is zero when the optimizing $x_i>0$. The analogous comparison with always waiting also holds, including when no rival quit is possible. For $h>0$ write $F_i=h^{-1}\sum_{J\ne\varnothing}P_x(J)r_i^J(y)$ and $\theta=\lambda S/(\lambda S+h)$. Then $V_i=\theta t_i+(1-\theta)F_i$. A fixed point cannot have $h=0$, since the witness with $b_i(y)\ge0$ obtains $s_i(y)$ by quitting and only $s_i(y)-1$ by waiting at that profile.

Choose fixed points along any $\eta,\lambda\downarrow0$. Pass to a subsequence on which owner probabilities and label mixtures converge. Denote the limiting label mixture by $y$. All auxiliary live rewards are bounded uniformly in the parameters. Two cases exhaust the sequence after taking further subsequences.

### A positive limiting hazard

If $x$ is the limit owner profile with $h(x)>0$, then $\theta\to0$ and $V_i\to F_i(x,y)$ for each player. Write $u_i=F_i(x,y)$. Each owner’s immediate-quit payoff is at most $u_i$ in the limit. Whenever there is a positive rival hazard in $x$, its payoff conditional on a rival exit when it always waits is also at most $u_i$. This follows from its stationary always-wait comparison in (2), since the limiting rival hazard is positive and the auxiliary live rewards are bounded. The selector's limiting $y$ maximizes $F_0(x,a)$ over pure labels $a$ by its own fixed-point comparison. If $k$ is the sole owner active in $x$, its target is $u_k=s_k(y)$.

### A vanishing hazard

Suppose all owner probabilities converge to zero. Normalize them at each fixed point as $\alpha_i=x_i/\sum_jx_j$, and pass to a subsequence on which $\alpha$ converges, to $\alpha^*$. The conditional law of the quitting set given exit differs by $O_n(\max_i x_i)$ in total variation from the singleton lottery $\alpha$. Indeed $h=\sum_i x_i+O_n((\sum_i x_i)^2)$, and the probability of at least two quits is $O_n((\sum_i x_i)^2)$. Also $Q_i=s_i(y_{\lambda,\eta})+O(\max_j x_j)$, uniformly in $i$, where $y_{\lambda,\eta}$ is the current label mixture.

At each fixed point choose a witness for its current $(\alpha,y_{\lambda,\eta})$ with $b_i\ge0$. For that owner $t_i=s_i-1$, $F_i\le s_i+O(\max_j x_j)$ and $V_i\ge Q_i\ge s_i-O(\max_j x_j)$, with all quantities evaluated at the current point. The convex combination formula forces $\theta=O(\max_j x_j)\to0$. Thus every player's value converges to $u_i=L_i(\alpha^*,y)$ and
$$
 s_i(y)\le u_i\quad(i\in I),\qquad
 s_i(y)=u_i\quad(\alpha_i^*>0),\qquad
 y\in\arg\max_{z\in\Delta(A)}L_0(\alpha^*,z). \tag{3}
$$
The equality uses $x_i>0$ eventually if $\alpha_i^*>0$; the selector comparison is uniform over the finite label set.

To implement this branch take the physical stationary owner probabilities $p_i=\rho\alpha_i^*$ and label law $y$, then let $\rho\downarrow0$. Their conditional terminal rewards tend to $u$. For any owner with a positive rival probability, the immediate-quit payoff tends to $s_i(y)\le u_i$. Its payoff conditional on a rival exit when it always waits tends to
$$
 \frac{\sum_{j\ne i}\alpha_j^*r_i^j(y)}{1-\alpha_i^*}=u_i .
$$
Here $\alpha_i^*<1$, and the equality follows from (3) if $\alpha_i^*>0$ and directly from the definition if $\alpha_i^*=0$. The selector's best conditional exit payoff tends to $u_0$ by (3). If just one owner $k$ has positive $\alpha_k^*$, its target is again $s_k(y)$.

## Credibility of a sole active owner

In either limiting branch, if $k$ is the sole owner indicated above, then
$$
  g_k(y)\le s_k(y)\quad\text{or}\quad
  r_k^j(y)\le s_k(y)\ \text{for some }j\ne k. \tag{4}
$$
Suppose both alternatives fail. All rival singleton payoffs and the live reward exceed $s_k(y)$ by a common positive margin. Then $b_k(y)<0$. Along the fixed-point sequence, eventually $b_k(y_{\lambda,\eta})<-\eta$, so $t_k=g_k(y_{\lambda,\eta})$. All rivals' probabilities tend to zero in either branch. Against these rivals, always waiting pays a convex combination of the actual live reward and, if rival exit is possible, the conditional rival exit reward. This latter mean is at least the minimum rival singleton reward minus $o(1)$: conditional on a rival exit, the probability of two or more rival quits is $O_n(\max_{j\ne k}x_j)$. If there is no rival hazard, only the live reward is paid. Always waiting therefore pays strictly above $s_k(y)$ by a fixed margin, while $k$ has positive quitting probability and its immediate-quit payoff tends to $s_k(y)$. This contradicts its fixed-point best response.

Under the first alternative in (4), all rivals can wait forever while the selector draws iid from $y$. Every deviation by $k$ then earns an expected average at most $s_k(y)$ at every horizon. The current label is independent of the action selected by $k$ from past public observations, and each conditional live or terminal reward is at most $s_k(y)$. Under the second alternative, fix a rival $j$ witnessing (4) and a small $\kappa>0$. This rival quits independently with probability $\kappa$ on each live date, all other rivals wait, and the selector draws iid from $y$. Whatever $k$ does, the expected time to exit is at most $1/\kappa$. The probability of a simultaneous $k,j$ quit is at most $\kappa$: conditional on a live history and $k$ choosing to quit, $j$ has fresh probability $\kappa$, and $k$ chooses quit at most once. Thus the expected eventual reward is at most $s_k(y)+2B\kappa$, where $B$ bounds the absolute physical rewards. At horizon $N$ the expected average differs from this terminal expectation by at most $2B/(\kappa N)$. These public-history strategies punish a refusal by $k$ uniformly, to any prescribed tolerance.

## Transfer to all large finite horizons

In a stationary physical profile with positive rival hazard $h_{-i}$, every behavioral deviation by owner $i$ leads to expected time to exit at most $1/h_{-i}$. Conditional on reaching a live date and choosing quit, its expected terminal payoff at that date is the immediate-quit mean. Conditional on waiting and a rival exit at that date, its mean is the conditional rival-exit mean above. The independent stationary rivals and label draws make both means independent of the past. Summing these disjoint events shows that every deviation's eventual mean is at most the larger of the two means. For the selector, an arbitrary label choice has conditional terminal mean no greater than the best pure-label mean; the exit hazard remains $h>0$ under every deviation. The expected difference between the finite average and the eventual reward is at most $2B/(Nh_{-i})$ for an owner with positive rival hazard and $2B/(Nh)$ for the selector or honest play. The stationary profile therefore suffices whenever two or more owners are active, using the positive limiting profile in the first branch and sufficiently small fixed $\rho>0$ in the second.

With one active owner $k$, fix its indicated positive probability $p$ (the limiting one, or small fixed $\rho$). Repeat this physical profile for $T$ dates. If still live, instruct $k$ to quit surely on date $T+1$ with the other owners waiting and selector law $y$. Public refusal by $k$ while play is still live triggers the punishment in (4). Honest absorption occurs by $T+1$ and its expected terminal reward is exactly $r^k(y)$, the target in this case. For a deviation by any player other than $k$, the probability of surviving the first $T$ dates is at most $(1-p)^T$. Couple its strategy to a deviation in the indefinitely repeated stationary profile through date $T$, then use any extension there. Its finite-average payoff increases by at most $2B(1-p)^T$ relative to this comparison. For these players the comparison profile has an independent owner hazard at least $p$, so the preceding bounds apply.

For a deviation by $k$, a quit by the deadline always has expected permanent reward $s_k(y)$, since its current choice is independent of the fresh label. If it refuses, its continuation is bounded by the punishment above. For $N>T+1$, the contributions from all predeadline live dates differ from using the target on these dates by at most $2B(T+1)/N$; the same bound covers the honest finite-average discrepancy. In the rare-rival punishment the additional uniform error is at most $2B\kappa+2B/(\kappa N)$, by weighting the continuation estimate by its fraction of the full horizon. These estimates allow unrestricted history-dependent deviations, including deliberate waiting through the entire prescribed prefix.

In each branch $u$ is fixed independently of accuracy. Choose the physical hazards if necessary, then $T$ and $\kappa$ if required, then a common horizon threshold so that the total approximation and incentive errors are at most the given $\varepsilon$. Each profile works at all horizons beyond that threshold. At an initially absorbing state the payoff is its permanent vector and no deviation can change it. This proves the stated all-state Nash assertion.

## Why a discounted contact alone cannot be transferred

Two interchangeable owners get 1 when they quit alone, 2 when their rival quits alone, and $-2$ if both quit together. Their physical live payoff is zero. To embed into three owners plus a selector, give both first owners 2 whenever the third owner quits and give the third owner and selector zero for all outcomes. Labels have no effect. The uniform punishment level of each first owner is 1: everyone waiting caps it by 1, while quitting independently with a small constant rate $\kappa$ earns at least $1-3\kappa-O(1/(\kappa N))$ against arbitrary rivals. For the latter bound, the only bad event is a collision with the other first owner, without the third. At each live date where that rival quits, the first owner's fresh quit probability is $\kappa$; the rival quits at most once. The first owner's expected duration is at most $1/\kappa$.

Give the first owners auxiliary live reward $1-\delta$, with $0<\delta<1$. Keep the third waiting. At symmetric stationary quitting probability $q$, pure quitting pays $1-3q$. Equating this with a one-date wait followed by the same continuation gives exactly
$$
 q(1+3q)=\lambda(1-q)(\delta-3q).
$$
A root lies in $(0,\delta/3)$ by continuity and gives a stationary discounted equilibrium: both owner actions have equal Bellman value, and the other two players are indifferent. For fixed $\delta$, $q\to0$ and $q/\lambda\to\delta$ as $\lambda\downarrow0$. The honest conditional terminal reward converges to $3/2$. In the physical game either owner can wait forever and obtain 2 against the other's positive stationary rate. Hence transplanting the probabilities leaves a gain tending to $1/2$. This pinpoints the need to control the discounted live weight or find another physical construction. This game itself has equilibria and supplies no counterexample to the main conjecture.

## Dependencies and scope

Kakutani proved the finite-dimensional fixed-point theorem used in the stationary construction. The product of owner intervals and the selector simplex is a compact convex polytope. [Kakutani, *A generalization of Brouwer’s fixed point theorem* (1941)](https://doi.org/10.1215/S0012-7094-41-00838-4)

The proof uses Kakutani's finite-dimensional fixed-point theorem, compactness of finite simplexes, and the displayed elementary probability estimates. The fixed points are auxiliary; only the final constructed independent profiles are used in the original game. The proof is on paper. There is no Lean verification of this theorem here. The remaining three-owner, two-label class includes matrices admitting some $y,\alpha$ with $L_i(\alpha,y)>s_i(y)$ for every owner. Settling that class, and then general finite public stochastic games, requires additional arguments.
