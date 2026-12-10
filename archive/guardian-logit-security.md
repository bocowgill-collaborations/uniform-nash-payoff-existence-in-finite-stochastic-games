# Relative tangency when the two guardians' live rewards vary

Consider a one-live-state finite public stochastic game with two unrestricted donors and two guardians. Center the latter's live-stage and absorbing receipts at constants $b_1,b_2$. Assume that the centered sum of the two guardian receipts is nonpositive in expected current reward at every pure live-state action tuple and in absorbing reward at every reachable absorbing outcome. Each guardian has physical independent-opponent upper minmax at least its centering constant. The live receipts of both guardians can depend on the entire joint action. Exact opposite payoffs throughout are included.

**Conclusion.** There is a uniform Nash payoff under the full behavioral and horizon quantifiers. The donors may have finite action sets and arbitrary bounded live and terminal rewards. For constant donor live flows one can use flat clipped live prices. For arbitrary donor flows the individual capped-payoff argument cited below supplies the same physical floors. No time clock, perturbation or correlation signal is added in the implemented physical game.

**Discount and security.** For the remainder of this note the centered guardian targets are zero. For a pure live-state tuple let $e$ be the probability of absorption after the tuple, $g_k$ its expected centered current reward to guardian $k$, and $A_k$ the unconditioned contribution of its centered absorbing receipt on that transition. Let
$$
 H_k=\delta g_k+(1-\delta)A_k,\qquad D=\delta+(1-\delta)e .
$$
Extend these arrays multilinearly to products. With stationary play, each guardian's actual normalized discounted payoff is $H_k/D$. Pointwise $D>0,\ H_1+H_2\le0,\ |H_k|\le C D$ with a constant independent of discount. For donor product $z$ write $H_k(z),D(z)$ as matrices in the two guardian actions.

There are numbers $\kappa=\kappa_\delta\to0$, independent of $z$, such that both sets
$$
 X_\kappa(z)=\{p:p(H_1(z)+\kappa D(z))\ge0\},\qquad
 Y_\kappa(z)=\{q:(H_2(z)+\kappa D(z))q\ge0\}
$$
are nonempty, with inequalities against every pure opposing guardian move. Indeed the physical discounted independent-opponent upper minmax converges to the uniform upper minmax by Neyman's theorem. Against any fixed stationary donor product and opposing guardian mixture, some pure move repeated at the live state attains at least minus $\kappa$ for the responding guardian by discounted one-player optimality. Multiplication by its positive $D$, followed by minimax on the resulting ordinary bilinear inequality, yields the claimed single mixed guardian move against all opposing guardian actions. The sum bound gives the corresponding *upper* bound for a guardian facing a securing rival, so the two physical upper minmaxes are in fact equal to the centering constants. The proof does not assume the discounted minmax is exactly its limit.

**Relative derivative estimate.** Index a donor's individual pure-action labels by $a$. For a bounded direction vector $d=(d_{ia})$ with Euclidean norm at most one, tilt independently by
$$
       z^t_i(a)=\frac{z_i(a)\exp(td_{ia})}
                        {\sum_b z_i(b)\exp(td_{ib})} .
$$
This is defined even on boundary simplexes, since existing zero probabilities stay zero. Write $\partial_d F$ for the derivative at $t=0$ of $F(z^t)$. At most finitely many donor factors are present, and the log likelihood ratio of every positively weighted tuple has first and second derivatives bounded independently of $z,d$, for $0\le t\le1$. Specifically the first derivative is the sum of $d_{ia_i}-E_{z_i^t}d_i$ and the second is minus the sum of their variances. Thus a tilted tuple probability differs from its original by a factor $1+O(t)$ and its error beyond first order is bounded by its original probability times $Ct^2$. Since $|H_k|\le C D$ rowwise, for any guardian product $p,q$
$$
 \begin{split}
 pD(z^t)q&=(1+O(t))pD(z)q,\\
 |p[H_k(z^t)-H_k(z)-t\partial_d H_k(z)]q|&\le Ct^2 pD(z)q,\\
 |p[H_k(z^t)-H_k(z)]q|&\le Ct pD(z)q .
 \end{split}
$$
All estimates are uniform also for a pure guardian alternative.

Fix $p\in X_\kappa(z)$. For each direction $d$ choose $q_t\in Y_\kappa(z^t)$. By the estimates, $q_t\in Y_\eta(z)$ where $\eta=C(\kappa+t)$ for a fixed sufficiently large $C$. Moreover
$$
       pH_1(z^t)q_t\le\kappa pD(z^t)q_t,\qquad
       pH_1(z)q_t\ge-\kappa pD(z)q_t .
$$
Taylor expansion gives $p(\partial_d H_1)q_t/(pDq_t)\le C(\kappa/t+t)$. Over the convex polytope $Y_\eta(z)$ the vector of all derivatives $p(\partial_{ia}H_1)q/(pDq)$ has compact convex image: the numerator is a vector of affine functions of $q$, and the positive common affine denominator only reparametrizes each line segment between image points. Here $\partial_{ia}$ uses a unit tilt on the specified action label. For every unit direction its minimum scalar product on that image is at most $\xi=C(\kappa/t+t)$. The separating hyperplane given by a closest point to zero implies that this image meets the closed ball of radius $\xi$. Thus a *single* $q\in Y_\eta(z)$ has
$$
        |p(\partial_{ia} H_1)q|\le \xi\, pDq
        \quad\text{for every donor action label.}
$$
Take $t=\sqrt{\kappa+\delta}$; both $\eta,\xi$ vanish. The estimate compares errors to $\delta+e$, not to one. The scale is essential on branches where honest absorption in one stage has probability of order $\delta$.

**Selection jointly with the donors.** Use the ordinary stationary capped-payoff best-response update for each donor at positive $\delta$, from [the equal-floor derivation](equal-floor-terminal-teams.md), individually with $h_i(z,p,q)=\min(g_i(z,p,q),m_i)$ (its parameter $t=1$, unrelated to the tilt above). The capped payoff is concave in an alternative own distribution with the other choices fixed, and the stationary continuation value at the incumbent full product is continuous. For constant donor flow use $l_i=\min(g_i,m_i)$. For guardian 1 minimize over its full simplex the sum of the positive parts of all violations of its finitely many affine constraints defining $X_\kappa(z)$. For guardian 2 minimize over its full simplex the sum of the positive parts of all violations of its affine constraints defining $Y_\eta(z)$, together with
$$
     \sum_{i,a}\left[ |p(\partial_{ia}H_1(z))q|-\xi\,pD(z)q\right]_+ .
$$
The tilt derivative is a polynomial in the marginal probabilities $z_i(a)$. These objectives are convex in the corresponding guardian's own alternative move, continuous in all parameters, and defined even for parameters $p\notin X_\kappa(z)$. The ordinary product best-response correspondence therefore has compact nonempty convex values and closed graph. At its Kakutani fixed point all guardian penalties vanish, by the preceding feasibility lemma. The honest discounted guardian values lie in $[-\eta,\kappa]$ or $[-\kappa,\eta]$, and each unilateral guardian deviation against the stationary rivals is capped by the corresponding security slack via its one-player Bellman inequality. Donor security floors are met up to the discrepancy of the physical discounted upper minmax, tending to zero by the cited capped-flow lemma.

**Actual marks.** On any vanishing positive-exit branch for which $e\gtrsim\delta$, a rare donor action $a$ has probability $z_i(a)\to0$. Its individual tilt derivative is exactly $z_i(a)(H_{1,a}-H_1)$, where the subscript denotes forcing that action against all the prescribed rivals. Therefore
$$
 \frac{|z_i(a)A_{1,a}|}{e}
 \le C\left(\xi\frac{D}{e}
        +z_i(a)\frac{D}{e}+z_i(a)\frac{\delta}{e}\right)\longrightarrow0 .
$$
Here the product $H_1$ and $D$ in the scalar estimate include both incumbent guardians; $D/e$ is bounded on this branch. Since each centered terminal sum is nonpositive and the honest normalized discounted sum loss is $O(\eta+\kappa)$, the honest sum loss due to terminal payoffs alone is $O((\eta+\kappa)D)$ before dividing by $e$. (Any live-flow sum loss has the same sign.) Its restriction to an event marked by any given donor action can only be smaller. Thus the analogous rare-action slice for guardian 2 also vanishes. For an exactly zero-sum game this follows directly by changing sign.

For a guardian-1 own action $a$ with probability $x_a$, its row satisfies $H_{1,a}\le\eta D_a$ by the opposing guardian's security and the sum cap. The honest mean satisfies $H_1\ge-\kappa D$ by its own security. Subtracting all other weighted upper bounds from this lower bound and using $x_aD_a\le D$ gives
$$
          -(\kappa+\eta)D\le x_a H_{1,a}\le \eta D .
$$
If the action is rare, subtracting its current-flow term $O(\delta x_a)$ and dividing by $e\gtrsim\delta$ proves zero limiting centered absorption surplus on its rare-action slice. Interchange the guardians for the other owner's slice. The same terminal loss estimate supplies the other guardian's zero there. These estimates do not require exact support indifference of either guardian at a positive discount.

Use the [physical primitive-exit mark disintegration](three-terminal-teams.md). The split coefficient of an action is constant on all incident exits. The preceding slice identities imply that *each positive marked mean* pays both guardians their centered zero. For donor-owned marks, ordinary donor fixed-point optimality and the capped flow give their own limiting tie: the supported pure-action terminal excess differs from the mixed mean by $O(\delta)$, whose product with a rare-action probability divided by $e$ vanishes. Every donor limiting promise is covered by the mean terminal reward whenever the honest discounted exit share is bounded below, since its capped current payoff is at most its minmax. The two guardians' terminal mean, in particular, is zero by recombining their marked means. This yields three effective interests as in [the preceding compatible-response audit](guardian-tangent-audit.md), and the three-interest geometry and physical cutoff calendar implement the full comparisons. One-step physical minmax caps for a guardian hold at the limiting base because every unilateral row satisfies $H_{k,a}\le(\eta+\kappa)D_a$ and its original minmax is zero. The same caps for donors follow from their individual best-response inequalities.

**Remaining rate regimes.** For $e/\delta\to0$, the honest discounted guardian payoff and the actual current guardian reward differ by $O(e/\delta+\delta)$. Hence both expected current guardian rewards at the limiting all-live product are their targets exactly. Donor capped rewards tend to their promises; they must equal their floors, forcing the true current rewards to cover them. The one-action physical successor-minmax caps just proved still hold. The monitored all-live implementation (Solan's Lemma 5.1) now applies even when a guardian's supported change of action can raise its immediate expected live reward. Monitoring on-support behavior matters when live receipts vary. Zero exit is included. If the live discounted mass tends to zero, choose a physical horizon $T$ with $\delta T\to0$ and honest survival to $T$ tending to zero. The selected stationary auxiliary profile has vanishing regret (for guardians by the above security defect), and every player's best response continuation covers the true minmax up to $o(1)$. Applying [the physical finite-prefix transfer](fast-exit.md) implements the true targets against unrestricted deviations. This includes $e$ bounded away from zero. Together with the intermediate branch these cover every subsequence, after extracting the stationary product, payoff values and branch proportions.

The argument uses no regularity of a selected donor-dependent discounted value $z\mapsto v_\delta(z)$. It only needs the full-game uniform upper-minmax limit to bound its magnitude relative to the physical price. The full unrestricted FC question remains open.


**Several disjoint pairs.** The same argument permits any finite number of disjoint guardian pairs and at most two unrestricted players. Each pair has its own centering constants, the two sum bounds and the physical security floors. Apply the two guardian updates for a given pair using all remaining players' product as its $z$, including members of the other pairs. The constants in the tilt estimates can depend on the finite action table and number of players. Each player's individual update still has nonempty compact convex values and a closed graph on the whole product, giving one simultaneous Kakutani fixed point. For each pair separately all external rare-action slices and both own slices are guardian-balanced. Thus every marked terminal mean pays every guardian its own centered zero, and all guardians belong to one effective family in the virtual marked game. The two unrestricted individuals supply at most two additional interests. The original all-live flow comparisons and physical monitoring are applied separately to each physical player.
