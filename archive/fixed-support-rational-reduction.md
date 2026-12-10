# Rational data suffice for a counterexample

Fix finite sets of states, players and available actions, and fix which successors have positive probability for each state and action profile. On this set of games, failure of uniform Nash payoff existence from a given state is relatively open in the stage rewards and transition probabilities. In particular, if a finite real-data counterexample to FC #7957 exists, there is one with **rational** transition probabilities and rewards, with the same dimensions and transition supports. The argument gives no counterexample. It also gives no continuity statement across changing supports.

The result uses the [finite-tree characterization](full-game-ceiling-certificates.md) and the finite patch ranks and equality of the smoothed tree values on each patch class from the [piecewise certificate proof](piecewise-full-game-certificates.md). The certificate below is smooth. Rational splines for the resulting rational game are supplied separately by that proof.

## Two continuity statements for the physical game

Let games with data $(g',P')$ approach $(g,P)$ on the fixed support. Write $\theta=\max_{s,a,t:P(t\mid s,a)>0}|P'(t\mid s,a)/P(t\mid s,a)-1|$. The honest state kernel under any stationary product and its counterpart in the perturbed game obey the same multiplicative bounds $1\pm\theta$. Choose $M>1$ larger by at least one than every absolute reward under consideration.

The independent upper minmax $m'$ converges to $m$. For a discount-stage weight $0<\lambda<1$, the discounted minimizing opponents can use one stationary product of marginals in every state, and the maximizing player has a pure stationary best response to any such fixed opponent prescription. Indeed the operator taking the minimum over opponent marginals of the maximum over pure own actions in the discounted one-stage recursion is a contraction. A minimizing selector keeps the discounted continuation below its fixed point against every deviation. Against any history-dependent independent opponents, a player choosing a maximizing one-stage response to the actual opponents' marginals with that same continuation value guarantees the reverse inequality, by iteration of discounted expectations. For a fixed stationary opponent, the ordinary single-agent discounted maximization recursion gives a pure stationary optimum. Consequently the discounted upper minmax is the min over stationary opponent products of the max over pure stationary responses, both in the original and perturbed game.

For any such pair of stationary policies write $L,L'$ for the induced kernels. From initial state $s$, the discounted occupation is the invariant distribution of $(1-\lambda)L+\lambda\mathbf1\delta_s$ on the states reachable from $s$. This chain is irreducible on that set, since every state can reset to $s$. The comparison chain has the same reachable set. Its entire entries are within the factors $1\pm\theta$ of the original entries, including the reset terms. By the finite Markov chain tree formula, each unnormalized stationary coordinate is a sum of products of $d-1$ entries, where $d\le |S|$ is the number of reachable states. Hence every stationary probability ratio lies between $((1-\theta)/(1+\theta))^{d-1}$ and its reciprocal. This gives a bound tending to zero on the difference in the two discounted expected rewards, uniformly in all stationary policies and in $\lambda$; the direct contribution of reward perturbation is at most $\|g'-g\|_\infty$. Taking the max and the min preserves the bound. Passing to the vanishing-discount limit gives uniform convergence of the physical upper minmax over all states and players. The minmax convergence theorem concerns independent behavioral opponents. [Aldous and Fill, Corollary 9.11](https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch9.S2.html) · [Neyman, §1.1 and Corollary 1](https://ratio.huji.ac.il/files/dp295.pdf)

The closed occupation menu $G_s$ has a closed graph relative to this support stratum, and so does its diagonal menu $H_s$. To see this, take converging pairs $(b_j,d_j)$ in the varying fixed-compact-box menus, allow a vanishing error to replace them by represented pairs, and pass to a common regional set $C$. The balanced occupations of state and prescription have a weakly convergent subsequence on the compact union of product simplices. The limiting measure is balanced and has reward $b$. Every product in its support is closed on $C$ and respects the cap $d$, by uniform convergence of transition rewards, successor probabilities and successor-minmax cap functions. At each finite index the bridge product across a given cut is exactly closed and has strictly positive crossing. Its closure and strictly positive crossing persist when evaluated with the old $P$, because the support of every pure transition law is unchanged. Its cap in the old game is bounded by $d+o(1)$ uniformly, even if its crossing probability tends to zero. Thus the limiting balanced measure and sufficiently late crossing witnesses represent $(b,d+e\mathbf1)$ for every $e>0$ small, with coordinates capped at $M$ if necessary. All true caps are uniformly below $M$. Taking the closure proves $(b,d)\in G_s$. Diagonal limits are diagonal. In particular each member of every nearby $H'_s$ is within distance $\omega\to0$ of an old member of $H_s$. If the latter is empty, nearby menus there are empty. This follows by sequential compactness, also uniformly over the finite state set.

## Transport without first-order price error

Assume there is no uniform Nash payoff from $s_0$ in the original game. Let $U_s$ be its positive-translation convolution of the extended tree values. It is an exact smooth lower certificate, with margin $d>0$ at $s_0$ over the entire upper orthant $w\ge m(s_0)$, by the free-target proof. Choose the convolution shift and its smooth extensions and patch classes once, as in the piecewise certificate proof, on an enlarged box $[-M-1,M+1]^n$. All norms through order two of these finitely many functions and of their patch partitions are bounded on this box. At any old feasible parent $(s,W)$ in a patch $c$ and old physical product $x$, the rounded rank satisfies
$$
 K_{cs}-E_PK_{ct}\ge\tfrac12\Pr_P(J_c),
$$
where $J_c$ is the event that the physical successor belongs to another patch-$c$ class. If $\chi_c(W)>0$ and $J_c$ fails, then $U_s(W)=U_t(W)$. These facts include successors classified as ineligible in the old patch. Write $K_s^*(w)=\sum_c\chi_c(w)K_{cs}$ and $K^*\ge0$.

At an arbitrary feasible step of the perturbed game write $w$ for the ceiling, $Z(a,t)$ for the child ceilings, $x$ for the prescribed independent product, and $\Delta=Z-w$. Put $l=\sum_i(w_i-E_{P'}Z_i)\ge0$, $B=E_{P'}\|\Delta\|^2$. The expectations include the honest physical product unless an own action is specified. Put $r(a,t)=P'(t\mid s,a)/P(t\mid s,a)$ at every legal successor. Choose a common shift
$$
 \delta\ge \|m'-m\|_\infty+2M\theta+\omega,
 \qquad \delta\longrightarrow0.
$$
Transport the step to the old game by
$$
 W=w+\delta\mathbf1,\qquad Z^*=W+r\Delta .
$$
Then $W\ge m(s)$ and $Z^*\ge m(t)$ for each action and successor. For each own action $a_i$, its old conditional expectation of $Z_i^*$ is exactly the new conditional expectation of $Z_i$ plus $\delta$. The full set of deviation inequalities holds, and the old running charge is exactly $l$. All prices in this calculation lie in the enlarged box once perturbations are sufficiently small. Every feasible assignment in the perturbed game has thus given an old feasible step, including outcomes of zero honest probability.

Write $H=\sum_c\chi_c(W)\Pr_P(J_c)$. Old Bellman and Taylor's theorem imply
$$
 U_s(W)-E_{P'} U_t(Z+\delta\mathbf1)\le l+C\theta(H+B).                    \tag{1}
$$
In detail, for a fixed outcome the quantity
$$
 U_t(W+r\Delta)-r U_t(W+\Delta)-(1-r)U_t(W)
$$
is zero at $r=1$. Its derivative in $r$ is $\nabla U_t(W+r\Delta)\cdot\Delta-[U_t(W+\Delta)-U_t(W)]$, bounded by $C\|\Delta\|^2$ for $1/2<r<3/2$. Integrating gives $C\theta\|\Delta\|^2$. The old second moment is at most $2B$. The remaining expectation of $(1-r)U_t(W)$ equals that of $(1-r)(U_t(W)-U_s(W))$ because $E_P r=1$. For every active patch this summand vanishes within classes, so averaging its absolute bound over the patch weights gives $C\theta H$. No estimate accumulates a constant per step.

The rank under $P'$ satisfies
$$
 K_s^*(W)-E_{P'} K_t^*(Z+\delta\mathbf1)
 \ge \kappa H-C(l+B)                                                       \tag{2}
$$
for fixed $\kappa>0$, uniformly over sufficiently small perturbations. At the base price $W$, the comparison $K_{cs}-E_{P'}K_{ct}$ is at least $(1/2-C\theta)\Pr_P(J_c)$: the kernel error only sees interclass transitions since $K$ agrees inside each class. For the Taylor expansion from $W$ to $W+\Delta$, the common derivative $\nabla K_s^*(W)$ contributes at most $C l$ in magnitude since $w-E_{P'} Z$ is coordinatewise nonnegative. The derivative disagreement at the reached state satisfies
$$
 E_{P'} |(\nabla K_s^*(W)-\nabla K_t^*(W))\cdot\Delta|
 \le C\sqrt{HB}.
$$
Indeed $|\nabla\chi_c|\le C\sqrt{\chi_c}$, class ranks agree off $J_c$, and $\Pr_{P'}(J_c)\le(1+\theta)\Pr_P(J_c)$. Sum Cauchy–Schwarz over the finitely many patches. The second-order remainder is bounded by $CB$. Absorb the square-root term using Young's inequality with a fixed small part of the old rank margin. This proves (2).

## A certificate in the perturbed game

Let $H_0(w)=\|w\|^2-C_0\le0$ on the physical box. Its one-step difference is bounded by $2Ml-B$. For a small parameter $e>0$ bounding $\theta$, take
$$
 p'_s(w)=(1-a)U_s(w+\delta\mathbf1)-bK_s^*(w+\delta\mathbf1)+kH_0(w)-c .
$$
For fixed sufficiently large constants choose $b$ of order $e$ so that $b\kappa>C\theta$, $k$ of order $e$ so that $k>C\theta+Cb$, and $a$ of order $e$ so that $a>Cb+2Mk$. Equations (1) and (2) then give $p'_s(w)\le l+E_{P'}p'_t(Z)$ for every feasible step. The whole proof works with $e\to0$ and $\delta\to0$.

At a good option $b'\in H'_s$ with $w\ge b'$, choose $b_0\in H_s$ within $\omega$ in the sup norm. Then $W\ge b_0$, so old leaf feasibility bounds $U_s(W)$ above by $\sum_i(w_i-b'_i)+n(\delta+\omega)$. The analogous old timeout bound gives the new timeout bound plus at most $n(\delta+\|m'-m\|_\infty)$. Both new leaf bounds are nonnegative, the rank and quadratic corrections above are nonpositive, and subtracting $c=n(\delta+\omega+\|m'-m\|_\infty)$ enforces both leaf inequalities after scaling. Finally $W\ge m(s_0)$ at the new root, so $U_{s_0}(W)\ge d$. All corrections converge uniformly to zero, hence the new certificate still has a strictly positive root margin. Telescoping and the finite-tree characterization rule out uniform Nash payoff existence from this state in the perturbed game.

Every fixed-support simplex has a dense set of probability vectors that are strictly positive on that support and have dyadic rational entries, and dyadic reward tables are dense. In particular, all the rational data may be chosen dyadic. Choosing such data in the neighborhood just proved gives the rational-counterexample reduction. The same argument carries prescribed-target nonattainment to nearby games and nearby targets: use $U_{s_0}(W)+\|W-v\|_\infty\ge d$, and absorb the uniform changes of the target distance and of the scaled bounded functions. Therefore the statewise set of uniform Nash payoff vectors has a relatively closed graph on each fixed-support stratum. Empty player and state sets give vacuous FC witnesses and never produce counterexamples.

This reduction concerns unrestricted behavioral profiles throughout and preserves the common payoff and all-sufficiently-large-horizons quantifiers. It does not give a degree bound, a stopping rule for positive instances, or a proof of #7957.
