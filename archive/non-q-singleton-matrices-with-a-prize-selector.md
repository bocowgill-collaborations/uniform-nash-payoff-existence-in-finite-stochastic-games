# Non-Q singleton matrices with a strategic prize selector

Consider the [one-live-state model with binary exercise owners and one strategic selector](three-exercise-owners-and-one-strategic-selector.md), now with any finite number of owners. The selector chooses a public label simultaneously with the owners' exercise decisions. Its label can affect every player's live, singleton, and simultaneous-exercise rewards. Write $m_i$ for each player's physical uniform upper minmax, $s_i(w)=r_i^i(w)$ for owner $i$'s own solo prize at label mixture $w$, and $0$ for the selector. Fix a label mixture $y^\dagger$ giving the selector at least $m_0$ on the live row and on every singleton row. Such a mixture always exists by [discounted rare hazards and finite matrix minimax](freezing-a-strategic-prize-selector.md#the-selectors-security-calculation).

Let $U=\{i:s_i(y^\dagger)\ge m_i\}$ and define the centered square matrix
$$
 A_{ij}=r_i^j(y^\dagger)-s_i(y^\dagger),\qquad i,j\in U .
$$
The row is the receiving owner and the column the exercising owner. In particular $A_{ii}=0$. Here a **Q-matrix** means a matrix for which the standard linear complementarity problem has a solution for every $q\in\mathbb R^U$:
$$
 x\ge0,\qquad q+Ax\ge0,\qquad x_i(q+Ax)_i=0\quad(i\in U). \tag{1}
$$

**Theorem.** If some protective mixture $y^\dagger$ has a matrix $A$ which is not a Q-matrix in this convention, then the original game admits a uniform Nash equilibrium payoff. At each accuracy one independent behavioral strategy profile works at every sufficiently large horizon, from every initial state and against arbitrary unilateral behavioral deviations.

## A modification of the calibrated fixed point

Choose a fixed $q$ for which (1) is insoluble and extend it by zero outside $U$. Some component of $q$ in $U$ is negative because $x=0$ solves (1) for $q\ge0$. For discount weight $\lambda>0$ and owner hazards $p$, let $e$ be one-date exit probability and $S=1-e$. Use the [calibrated fixed point](three-exercise-owners-and-one-strategic-selector.md#physical-bounds-and-the-calibrated-fixed-point), replacing its artificial live flows by
$$
 b_i^\eta(w)=c_i^\eta(w)[s_i(w)+q_i]+[1-c_i^\eta(w)]g_i(w),\qquad
 c_i^\eta(w)=\max(0,\min(1,1+(s_i(w)-m_i)/\eta)).
$$
The label law for all owners on every coalition is $w=t_\lambda(e)y^\dagger+(1-t_\lambda(e))y$, with $t_\lambda=1$ for $e\le\sqrt\lambda$, $t_\lambda=0$ for $e\ge2\sqrt\lambda$, and continuous affine interpolation. Each owner maximizes its stationary discounted payoff holding $w$ fixed in that response. The selector proposal $y$ maximizes its physical discounted payoff numerator against $p$. A separate coordinate updates $w$ by the calibration formula. The modified flow is continuous and uniformly bounded; owner payoffs remain affine ratios in their own hazard with positive denominator, and the selector's proposal objective remains affine. Kakutani therefore gives the same closed-graph, convex-valued fixed point construction. This procedure changes only an auxiliary calculation.

At $e=0$, $w=y^\dagger$ and an owner with $q_i<0$ strictly prefers solo exercise to its artificial live receipt, ruling out such a fixed point. Choose fixed points for $\lambda,\eta\downarrow0$ and pass to convergent subsequences of the probabilities and calibration weights.

If the limiting exit probability is positive, eventually $w=y$. The stationary terminal Bellman comparisons are physical because the bounded artificial live term vanishes. When exactly one owner $j$ has positive limiting hazard, its solo payoff covers its physical floor. Otherwise $s_j(w^*)<m_j$, so its artificial live flow is eventually physical, and its discounted best response against the fixed physical opponents is at least the physical discounted upper minmax converging to $m_j$, contradicting its limiting solo payoff. The limiting stationary plan with two or more active owners, or its finite prefix followed by a punishment of the sole volunteer, yields the [uniform transfer](three-exercise-owners-and-one-strategic-selector.md#if-the-limiting-hazard-is-positive).

## A bounded ratio would solve the excluded LCP

Suppose $e\to0$ and $e/\lambda$ is bounded. Eventually $w=y^\dagger$ exactly. Since $p_i\le e$ for each owner, on a subsequence $p_i/\lambda\to x_i\ge0$. Every owner outside $U$ has a strict gap $s_i(y^\dagger)<m_i$, so eventually its artificial live flow is the physical live flow. Its discounted optimum against the fixed opponents is at least its physical discounted upper minmax, which tends to $m_i$. Exercising immediately pays $s_i(y^\dagger)+O(e)$ and is strictly suboptimal. Thus its hazard is zero eventually. The independent-opponents' convergence used here follows from Neyman's finite-game theorem. [Corollary 1(a) and the preceding paragraph](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

For $i\in U$, suppress the fixed label argument. Let $P_{-i}(J)$ be the probabilities of the rival exercising set, $S_{-i}=P_{-i}(\varnothing)$, $e_{-i}=1-S_{-i}$, and $Q_i=\sum_JP_{-i}(J)r_i^{J\cup\{i\}}$ the cash-now prize. The scalar
$$
 D_i=\lambda S_{-i}(b_i^\eta-Q_i)
     +\sum_{J\ne\varnothing}P_{-i}(J)(r_i^J-Q_i)
$$
is the always-wait discounted payoff minus $Q_i$, multiplied by the positive denominator $\lambda S_{-i}+e_{-i}$. Every $p_i<1$ at these small-hazard points. Thus $D_i\ge0$, and $D_i=0$ whenever $p_i>0$. Indeed the ratio objective in $p_i$ attains its maximum at 0 if a best response assigns positive weight to wait, and also at 1 if it mixes. These two endpoints are always-wait and cash-now.

For each $i\in U$, $b_i^\eta=s_i+q_i$ exactly, including when $s_i=m_i$. Also $Q_i=s_i+O(e)$. The sums of rival multiple-exercise probabilities are $O(e^2)$ and $P_{-i}(\{j\})=p_j+O(e^2)$ for $j\ne i$. Consequently
$$
 \frac{D_i}{\lambda}
 \ \longrightarrow\ q_i+\sum_{j\in U}A_{ij}x_j .
$$
Indeed the errors from replacing $Q_i$ in the exit terms are $O(e^2/\lambda)=o(1)$, and the omitted own term is zero. If $x_i>0$, then $p_i>0$ eventually, so this limit is zero. All limits are nonnegative. The extracted $x$ solves (1), a contradiction.

## The unbounded-ratio branch has physical incentives

It remains to consider $e\to0$ with $e/\lambda\to\infty$ on a subsequence. Conditional on an exit, multiple quits have probability $O(e)$. Extract the limiting singleton identity lottery $\theta$ and $w^*=\lim w$. Since $\lambda/e\to0$ and the live flows are bounded, every owner's discounted receipt tends to its actual conditional mean
$$
 u_i=\sum_j\theta_jr_i^j(w^*).
$$
Comparison to immediate cash gives $u_i\ge s_i(w^*)$, with equality for every $\theta_i>0$, because positive limiting share requires a supported cash action eventually. The same physical discounted minmax argument as above rules out positive shares from owners with $s_i(w^*)<m_i$.

The limiting selector proposal maximizes its actual singleton-lottery receipt: divide its fixed-point comparison by $e$ and let the live term vanish. Both that proposal and $y^\dagger$ therefore give at least $m_0$ under $\theta$. Affinity in the selector's own marginal gives $u_0=\sum_j\theta_jr_0^j(w^*)\ge m_0$ at the actual limiting mixture as well. This includes the case $t_\lambda(e)\to1$.

These are exactly the hypotheses of the [constant-lottery physical implementation](three-exercise-owners-and-one-strategic-selector.md#if-the-calibration-stays-away-from-one). Its proof uses their conclusions regardless of the limiting calibration weight. Repeated short cells assign the exact exit shares $\theta$, and the same fresh $w^*$ is used on all trials. At cell boundaries the continuation prices are $u$, and within a cell they differ by $O(h)$ when its operational length is $h$. Monitoring deters a selector who changes its labels. Owner cash and refusal comparisons use $u_i\ge s_i(w^*)$ and equality on active owners. Multiple active owners ensure a vanishing survival tail even after one player's refusal; a sole active owner can instead be punished upon refusing the final cash offer, since its solo covers $m_i$. Choose the finite calendar and punishments at the given tolerance before the common horizon threshold. This proves the theorem. The argument does not assert stationarity of the physical profile.

## Relation to the ordinary quitting-game theorem

Solan and Solan proved a non-Q-matrix sufficient condition for ordinary uniform approximate equilibrium in quitting games. Their normalized own solo rewards are zero; their May 1, 2018 manuscript projects to players whose ordinary quitting-game minmax is at most zero. Its Theorem 2.13(1) treats the non-Q branch when this projection is nonempty and there is no nontrivial homogeneous complementary solution; Lemma 2.12 handles the latter solutions separately. Its Q branch gives a sunspot equilibrium. The 2017 arXiv manuscript has a different normal-player projection and numbers its non-Q theorem 2.11. These versions should be distinguished when quoting theorem numbers. [May 2018 manuscript, §§2.3–2.4](https://econ.biu.ac.il/sites/econ/files/seminars/sunspot11.pdf#page=7) · [2017 arXiv manuscript, Theorem 2.11](https://arxiv.org/pdf/1707.02598v1#page=10) · [2020 journal publication](https://doi.org/10.1287/moor.2019.0996)

Their compactified formulation gives nonnegative simplex weights $z_0,z_1,\ldots,z_n$ and a slack $z_0q+Az_{\{1,\ldots,n\}}$. For $z_0>0$, division by $z_0$ gives (1). At $z_0=0$ the remaining normalized vector instead solves the homogeneous complementary problem independently of $q$. Thus a standard non-Q witness need not exclude solutions in their compactified convention. Here bounded $e/\lambda$ gives the finite vector $x$ in (1); unbounded $e/\lambda$ supplies the physical complementary lottery directly. The projection $U$ is formed from the actual game with a simultaneous strategic selector, and the centered entries use the protective label mixture. Freezing the selector and applying the ordinary theorem alone would leave its deviations unchecked. [Solan and Solan, Remark 2.9 and Definition 2.10](https://econ.biu.ac.il/sites/econ/files/seminars/sunspot11.pdf#page=9)

This is a paper proof. No Lean formalization of this criterion is claimed. If the standard matrix is Q at every protective mixture, this exclusion argument supplies no insoluble driving vector. FC #7957 remains open.
