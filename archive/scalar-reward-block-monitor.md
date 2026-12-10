# Uniform Nash equilibrium when all physical stage payoffs lie on one affine line

**Theorem.** Suppose all stage payoff vectors of a finite stochastic game lie on an affine line. Then it has a uniform Nash payoff from all states, for unrestricted behavioral strategies with independent randomization, publicly observed states and actions and simultaneous moves. The arena and number of players are arbitrary. The same argument applies if any player with constant stage payoff is first assigned an artificial scalar preference. This result does not settle FC #7957 for higher-dimensional payoffs.

Normalize the nonconstant coordinates by individual positive affine transformations. Every player now receives either the bounded scalar stage reward $g(s,a)$, normalized to $[-1,1]$, or its negative. Write $s_i\in\{+1,-1\}$ for the sign. Give each truly constant player an arbitrary sign in the auxiliary game; its true incentives and target are automatic. With no nonconstant player, every profile suffices. Denote by $m_i(s)$ the physical uniform upper minmax of a nonconstant player in these units.

## Common discounted Nash payoffs and a derivative identity

For every current-date discount $\lambda\in(0,1)$ choose a stationary discounted Nash product $x^\lambda$, simultaneously optimal from all states given the other players. Such a product exists by the usual compact convex one-step stationary best-response fixed point. The graph is semialgebraic: the value vector $v^\lambda$ and the product solve the stationwise honest Bellman equation and finitely many pure unilateral inequalities with each player's sign. Select a semialgebraic branch, so on some $(0,\lambda_0)$ its support is constant and all its coordinates are differentiable. There is no assumption of a distinguished equilibrium-payoff selector on stage games. Let $P=P_\lambda$ and $G=G_\lambda$ be the induced stochastic matrix and expected scalar current reward.

At each state the signed expected payoff of every unilateral move with continuation $v^\lambda$ is at most $s_i v^\lambda(s)$; it equals this on the support. On differentiating the honest equation

$$
 v^\lambda=\lambda G+(1-\lambda)Pv^\lambda,
$$

the change of each player's own prescription has zero contribution to $\lambda G+(1-\lambda)Pv^\lambda$ when $v^\lambda$ is held fixed. Indeed all supported actions have the same scalar score, their probability derivatives sum to zero, and probabilities off support vanish throughout the interval. Collinearity is what makes this cancellation valid for the entire scalar value regardless of the sign of the actor. With $b=(v^\lambda)'$ we obtain

$$
 G-Pv^\lambda=b-(1-\lambda)Pb,\qquad
 G-v^\lambda=(1-\lambda)(b-Pb+\lambda Pb). \tag{1}
$$

The bounded semialgebraic vector $v^\lambda$ has a limit $v$, has finite total variation near zero, and there are $a>0,C<\infty$ with $B=\max(1,\|b\|_\infty)\le C\lambda^{-1+a}$. For example each nonconstant component admits a convergent Puiseux expansion around zero with positive leading exponent after subtracting its limit. Reduce $a$ to at most one if necessary. Consequently $\lambda B\to0$ and $\|b-Pb\|_\infty\le 2+\lambda B\le3$ throughout a sufficiently short interval. Discounted Nash inequalities imply $s_i v^\lambda(s)\ge m_i^\lambda(s)$. Independent-opponent upper-minmax convergence and uniform punishments therefore give $s_i v(s)\ge m_i(s)$ and physical uniform punishment from every possible state. [Neyman, Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

## The short blocks

Repeat the stationary product for $T$ dates. Under honesty and every initial state the sum of conditional variances of $b(S_{t+1})$ in expectation is at most $B^2+6TB$. To see this telescope the expected difference of the two squared endpoint values and use $|b^2-(Pb)^2|\le2B\|b-Pb\|_\infty$ on each date. Thus the martingale $\sum_t [b(S_{t+1})-(Pb)(S_t)]$ has second moment at most $B^2+6TB$. Also $\sum_t[g(S_t,A_t)-G(S_t)]$ has second moment at most $4T$. Independence between these two martingales is unnecessary. Telescoping (1) leaves the endpoints of a coboundary of magnitude at most $2B$, and a remaining term of magnitude at most $\lambda BT$. It follows from Chebyshev's inequality, uniformly over starts, that for any fixed $\kappa>0$ and $2B/T+\lambda B\le\kappa/2$,

$$
 \Pr\left(\left|T^{-1}\sum_{t=1}^T[g(S_t,A_t)-v^\lambda(S_t)]\right|>\kappa\right)
 \le C_0\kappa^{-2}(T^{-1}+B^2/T^2+B/T). \tag{2}
$$

At the very same product, against any unilateral behavior of a player of sign $s_i$, the discounted one-action inequalities give

$$
  {\mathbb E}[s_i v^\lambda(S_{t+1})\mid h_t]\le s_i v^\lambda(S_t)+2\lambda/(1-\lambda). \tag{3}
$$

The honest conditional drift in absolute value has the same bound from the honest equation. Both claims hold at every public history of the block, including a history reached only because of a deviation.

Choose integer $p$ sufficiently large that $pa-3(1-a)>12$. Index successive blocks by $j=J,J+1,\ldots$; set $T_j=j^p$ and $\lambda_j=j^{-p-3}$. Then $\lambda_j T_j=j^{-3}$, $B_j/T_j=O(j^{-12})$ and $\lambda_j B_j\to0$. Denote the right side of (2) by $q_j$. For fixed $\kappa$, increase $J$ as needed. The sums $\sum_{j\ge J}\sqrt{q_j}$, $\sum_{j\ge J}\lambda_jT_j$, and $\sum_{j\ge J}\|v^{\lambda_{j+1}}-v^{\lambda_j}\|_\infty$ all tend to zero. Although the early blocks can be very long, for fixed $J$ the largest length of a block started by date $N$, divided by $N$, tends to zero, by comparison with $\sum_{j=J}^k j^p$.

## Public monitoring and arbitrary deviations

Before any alarm, play $x^{\lambda_j}$ in block $j$. Sound an alarm at the *end* of the first block violating the comparison in (2). At each possible starting state apply the finite-tree public attribution theorem to that block's stationary strategy and the alarm event. It supplies a deterministic public label for alarm histories, with probability $O_n(\sqrt{q_j})$ of an alarm wrongly attributed to some other player under *any* unilateral behavior by player $i$. Arbitrarily small slack, if needed, can be chosen summably. Transition randomness can be modeled as a further participant acting after the joint tuple, with its label reassigned. The estimate is conditional on each completed public history before the block, since its prescription uses only the current state. Hence the probability of ever issuing a wrong label is $O_n(\sum_{j\ge J}\sqrt{q_j})$, uniformly over all deviations. Honest alarm probability is at most $\sum_{j\ge J}q_j$. After an alarm punish the attributed player at the actual successor state with tolerance $\kappa$ and a fixed horizon threshold $H_\kappa$ common over states and labels. [Alon et al., Theorem 2.6](https://web.math.princeton.edu/~nalon/PDFS/blamej.pdf) · [Physical minmax timeout implementation](minmax-timeout.md)

For analysis attach a public scalar price $Z_t=v^{\lambda_j}(S_t)$ on each pre-alarm date. At the post-alarm state $S_*$, put $Z_t=v(S_*)$ and hold this scalar fixed on all later dates. Under a deviation by $i$, (3) through the alarm boundary, including its last prescribed date, yields for every $t$

$$
\mathbb E s_i Z_t \le s_i v(S_1)+
2\sup_{j\ge J}\|v^{\lambda_j}-v\|_\infty+
\sum_{j\ge J}\left(2T_j\lambda_j/(1-\lambda_j)
+\|v^{\lambda_{j+1}}-v^{\lambda_j}\|_\infty\right). \tag{4}
$$

The change from the last within-block price to the frozen limit is charged once on each play, and conditional drift bounds may be stopped just before each next move. Under honesty the absolute difference in (4) obeys the same estimate. This argument compares expected prices for *every* date, including when a deviator alters which states become frequent or prevents every exit.

Pathwise on all completed blocks before the alarm, total signed reward exceeds total signed prices by at most $\kappa$ per date, with the same lower estimate. For a fixed horizon, at most one exceptional block before punishment contributes a bounded payoff range times its length. This is either the alarm block or the current incomplete block. The contribution divided by $N$ tends to zero uniformly over all deviators. After a correctly attributed alarm the conditional expected signed payoff on a suffix of length $L\ge H_\kappa$ is at most $s_i v(S_*)+\kappa$. Short suffixes cost at most $2H_\kappa/N$ in the overall comparison. Wrong attribution costs at most twice its probability. Together with (4) this bounds each player's full average under any unilateral behavioral deviation from above by $s_i v(S_1)+O_n(\kappa)$ when $J$ is sufficiently large and subsequently $N$ is sufficiently large. Under honesty post-alarm rewards may be arbitrary, but their total contribution relative to prices is at most twice the honest alarm probability. Equations (2) and (4) therefore give honest average within $O_n(\kappa)$ of the same target from both sides. All thresholds are uniform over the finitely many starts. Taking $\kappa$ sufficiently small for the requested $\varepsilon$ gives both original FC inequalities using one profile across all sufficiently large horizons.

## Why two one-sided clocks do not suffice

In one live state let X be high, Y low and Z high. X and Y select bits, and $F=+1$ if either bit is one and $-1$ otherwise. Z continues, paying $F$ and returning live, or stops, paying $-F$ now and forever. At every common discount $\lambda$ there is a discounted stationary equilibrium with scalar payoff zero. Choose Z's stop probability $\lambda/(1+\lambda)$, and an independent bit product with mean $F=0$. The sign actors' two moves then tie and Z is indifferent. At unequal clocks, the high player's option to force $F=1$ requires $\lambda_H-(1+\lambda_H)q\le0$ for a cap at zero, while the low player's ability to force $F=1$ requires $\lambda_L-(1+\lambda_L)q\ge0$. These cannot both hold when $\lambda_H>\lambda_L$. This is a failure of off-diagonal comparisons for this particular branch. The game also has a stationary equilibrium with payoff $+1$. The monitored construction relies only on common-discount comparisons.

## Vector comparison and a sharp failure of the stationary route

The block argument itself still works with unrelated payoffs whenever there is a semialgebraic stationary discounted Nash branch and, for each coordinate, state potentials $b_i^\lambda$ of size $O(\lambda^{-1+a})$ satisfying $G_i^\lambda-v_i^\lambda=(I-P_\lambda)b_i^\lambda+o(1)$ uniformly. The coordinatewise honest martingales and the union of the players' alarm events satisfy the same estimates, since the potential drifts are bounded. Bounds on each player's deviations in (3) remain the standard discounted Nash inequalities. This is a sufficient test only.

There is also a direct extension recognizable from the raw payoff table. Suppose $g_i(s,a)=c_i+d_i g(s,a)+h_i(s)-\mathbb E[h_i(S')\mid s,a]$ for player-specific bounded state functions $h_i$ and arbitrary real $d_i$. Under every profile and deviation the sum of the last two terms over $N$ dates has expectation $h_i(S_1)-\mathbb E h_i(S_{N+1})$. It alters averages uniformly by at most $2\|h_i\|_\infty/N$, so the same physical profile gives the theorem with target $c_i+d_i v(s)$, even when the unadjusted stage rewards are noncollinear.

In Sorin's two-player example the upper row absorbs at $(1,0)$ or $(0,2)$; the lower row returns live at $(0,1)$ or $(1,0)$. Every discounted equilibrium has live price $(1/2,2/3)$; its stationary row plays Top with probability $\lambda/(2+\lambda)$ and the column is fair. On every block with $\lambda T\to0$, absorption has probability at most $T\lambda/(2+\lambda)$, so the second coordinate's mean tends to $1/2$ instead of $2/3$. Thus a fixed $1/6$ mismatch obstructs the vector potential test already in a solved two-player game. Indeed the paper proves the discounted target and all uniform payoffs are disjoint. Merely granting the stationary branch arbitrary auxiliary memory with no strategic change cannot ensure its original target is uniform. [Sorin (1986), Theorems 1 and 2](https://perso.imj-prg.fr/sylvain-sorin/wp-content/uploads/sorin-pub/Asymptotic%20Properties%20of%20a%20Non-Zero%20Sum%20Stochastic%20Game.pdf)

The constant-payoff theorem of Catoni, Oliu-Barton and Ziliotto treats the original two-player zero-sum setting at time scales proportional to inverse discount. Here the needed estimate is honest concentration on shorter blocks for a chosen stationary Nash branch, with any finite number of individual actors on either side. This comparison makes no priority claim. [Catoni, Oliu-Barton and Ziliotto](https://ocatoni.perso.math.cnrs.fr/AIHP1911-019R2A0-1.pdf)

This is a paper proof. The general FC question remains open.
