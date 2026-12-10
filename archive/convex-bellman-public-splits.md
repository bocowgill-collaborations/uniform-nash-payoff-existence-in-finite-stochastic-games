# Convex Bellman certificates when public draws are free

Consider the finite ceiling trees, physical action inequalities, diagonal regional leaves and timeout leaves of the [finite-tree certificate](full-game-ceiling-certificates.md). Let \(I\) have \(n\) players and \(K=[-M,M]^n\), with rational \(M\) strictly larger than every absolute physical stage payoff. A price at state \(s\) belongs to the box \(K_s=K\cap(m(s)+\mathbb R_+^n)\), where \(m\) is the original uniform upper minmax vector. The cost of an ordinary internal node is \(l=\sum_i(w_i-EZ_i)\), with \(w\) its ceiling and \(Z\) the random child ceiling under honest play. The physical unilateral comparisons imply \(w\ge EZ\).

Add one permitted node at any depth. At this node an independent public draw chooses one of finitely many children with positive probabilities \(\theta_j\), all at the same state \(s\), with ceilings \(z_j\in K_s\). Require \(w\ge\bar z=\sum_j\theta_jz_j\); charge \(l=\sum_i(w_i-\bar z_i)\). A one-child draw is permitted. Root costs are expected total charges, including the original leaf charges. For a specified payoff add the single root term \(\|w-v\|_\infty\). No penalty is added at a child for that target.

**Tree theorem.** The infimum of these costs from state \(s_0\) is positive if and only if there are rational \(C^2\) piecewise-polynomial splines \(p_s\) on a common finite rational rectangular grid such that:

- The physical Bellman inequalities and both leaf inequalities of the [spline theorem](piecewise-full-game-certificates.md) hold.
- Each \(p_s\) is convex on \(K_s\) and satisfies \(p_s(w)-p_s(y)\le\sum_i(w_i-y_i)\) for \(w\ge y\) in \(K_s\).
- \(\inf_{K_{s_0}}p_{s_0}>0\), or \(\inf_{w\in K_{s_0}}(p_{s_0}(w)+\|w-v\|_\infty)>0\) in the specified-payoff version.

The second condition is exactly the Bellman inequality at the new nodes. Equality of the parent with the mean gives Jensen convexity, and a one-child node gives the coordinatewise increment bound. Conversely apply the increment bound from the mean to the parent, then Jensen at the mean. For smooth functions the increment bound is equivalent to \(\partial_i p_s\le1\) on the box, by integration along coordinate segments and continuity from the interior. Each \(m_i(s)<M\) by the payoff bound. Iterating the inequalities over any finite tree proves sufficiency, including with the fixed root penalty.

## Completeness and rational approximation

Allow ceilings in the entire upper orthants and let \(V_s(w)\) be the infimum of the expected charges without the root penalty. All costs telescope to the timeout probability plus the sum of the root ceilings minus the honest comparison payoff. For any fixed tree and its end choices, replace leaf ceilings by their raw upper bounds, physical parent ceilings by the coordinatewise maxima over the player's one-action deviations with the canonical children, and draw-node ceilings by the expected canonical children. The canonical ceilings dominate the state floors, by the original physical induction and because draw children share a state. Each is in \(K\), by backward induction. The replacement decreases the root ceiling coordinatewise and reduces the cost by precisely the sum of the reductions. For a specified target the increase in the norm penalty is at most that sum. Hence a strict positive lower bound \(d_*\) for the bounded problem still bounds all unbounded root costs (including the root penalty if applicable).

Concatenating finitely many nearly optimal child trees proves the physical and split Bellman inequalities for \(V\). In particular \(V_s\) is convex on the upper orthant and obeys the increment bound there. It is locally bounded by zero below and by the immediate timeout cost above. On each orthant interior it is continuous by finite convexity and local boundedness. A bounded-depth semialgebraic description also gives Borel measurability if needed: take the countable union over finite tree shapes, including all finite draw arities.

Use the same smooth probability density supported in \((\delta,2\delta)^n\) for every state and put \(U_s(w)=\int(V_s(w+y)-\sum_i y_i)k(y)\,dy\). The convolution is smooth wherever \(w_i>m_i(s)-\delta\). Integrating the convexity and increment inequalities preserves both on this larger orthant. Common translation preserves every physical and split comparison and every internal charge. Leaf costs increase by precisely \(\sum_i y_i\) at translated ceilings. Thus \(U\) satisfies all the required inequalities on the physical boxes. The free root margin is at least \(d_*-2n\delta\); the specified root margin is at least \(d_*-(2n+2)\delta\) by the Lipschitz bound on the target penalty.

For clarity, the patch construction in the [multistate rational approximation proof](piecewise-full-game-certificates.md#patching-the-bellman-inequalities) needs two properties of \(U\). It must satisfy the physical Bellman inequality, and its statewise functions must agree locally on each recurrent class of the patch's auxiliary transition problem. That agreement is obtained by keeping the honest child at the same ceiling and using the original floors on unsupported outcomes. Those physical zero-charge steps are still admissible in the tree with public draws. They imply that the enlarged \(V_s\) agree on the same classes; the common positive translations give the required local agreement for \(U_s\). Smooth global extensions used for patch estimates need agree with \(U_s\) only near \(K_s\), where the convolution is already convex.

Write \(Q_s\) for the rational approximant on the common spline grid and \(K_s^*\) for the nonnegative spline counting possible changes of patch class, with rational coefficients. The symbol \(K_s^*\) here denotes a function, distinct from the domain \(K_s\). For \(0<a<1\), \(b=16\eta\), and approximation accuracy \(\eta\), the cited estimates give
\[
 R_s=(1-a)(Q_s-U_s)-bK_s^*,\qquad
 \|R_s\|_{C^2}\le C\eta,\qquad
 R_s(w)-E R_t(Z)\le C\eta(l+B),
 \qquad B=E\|Z-w\|^2.
\]
The last inequality concerns every *physical* step. Enlarge the common constant to bound the Hessian operator norm and every partial derivative of \(R_s\), on all boxes. It depends on the frozen patches and game and may be chosen independently of \(a,\eta\). Put \(H_0(w)=\|w\|^2-C_0\), with rational \(C_0\ge nM^2\). The identity for the squared norm gives \(H_0(w)-E H_0(Z)\le 2Ml-B\). Use the rational spline
\[
 p_s=(1-a)Q_s-bK_s^*+kH_0-c=(1-a)U_s+R_s+kH_0-c .
\]
Choose positive rational parameters with \(k>C\eta\), \(a>C\eta+2Mk\), and \(c\) above the uniform approximation error in \(Q\), all small compared with the root margin. The physical excess is bounded by
\((1-a)l+C\eta(l+B)+k(2Ml-B)\le l\).
The nonnegative leaf upper bounds persist because \(H_0\le0\), \(K_s^*\ge0\), and \(c\) pays for the approximation error.

On each \(K_s\), \(D^2U_s\succeq0\) and \(\partial_i U_s\le1\). The same choices ensure
\[
 D^2p_s\succeq(2k-C\eta)\operatorname{Id},\qquad
 \partial_i p_s\le1-a+C\eta+2Mk\le1.
\]
Consequently every free public split also satisfies its exact inequality, independently of its arity or its depth. All corrections tend uniformly to zero with \(\eta\), keeping the strict free or specified root margin. This proves the tree theorem. In particular the convexity can be strict, with a uniform positive Hessian lower bound on each \(K_s\). All rationality requirements concern the written splines and their knots; the game and its minmax parameters may be real.

## Where an ordinary obstruction must lose its inequality

Let \(p_s\) be any spline certificate for the *ordinary* physical trees with strict free or specified root margin \(\Delta\). Suppose a tree using public draws has canonical ceilings and cost \(e\), including the target penalty if tested. At a draw node \(h\) put
\[
 J_h=p_s(\bar z)-\sum_j\theta_jp_s(z_j),\qquad
 V_h=\sum_j\theta_j\|z_j-\bar z\|^2 .
\]
Its canonical ceiling is exactly \(\bar z\). Telescoping over the whole tree gives
\[
 \Delta-e\ \le\sum_{h\ {\rm draw}}\Pr(h)J_h
 \ \le\sum_{h\ {\rm draw}}\Pr(h)\max(J_h,0).
\]
This identifies a split at which Jensen fails whenever \(e<\Delta\). If \(D^2p_s\succeq-\kappa\operatorname{Id}\) on the state boxes, convexity of \(p_s+\kappa\|\cdot\|^2/2\) gives \(J_h\le\kappa V_h/2\). In particular a tree of cost \(e<\Delta\) needs total expected draw variance at least \(2(\Delta-e)/\kappa\), if \(\kappa>0\). The total squared ceiling jump across *all* internal steps is at most \(nM^2+2Me\): expand \(E\|Z-w\|^2\) as \(E\|Z\|^2-\|w\|^2+2w\cdot(w-EZ)\), use \(w-EZ\ge0\), and telescope. The charged drifts sum in expectation to at most \(e\). Bounds are independent of the number of draws and physical moves.

**Exact test for the original ordinary equilibrium.** Write \(D\) for the infimum of the ordinary physical tree costs, including the specified target penalty if relevant. Write \(V_{\rm draw}\) for the total expected conditional squared jump at the free public draws in a canonical split tree. Then the original game has the requested ordinary uniform payoff precisely when
\[
                 \inf_{\rm canonical\ split\ trees}(e+V_{\rm draw})=0 .
\]
Indeed, a cheap ordinary tree gives a cheap canonical tree with no draws. If ordinary existence fails, the original spline theorem supplies \(\Delta>0\) and finite \(\kappa\) as above, so every split tree has \(\Delta\le e+\kappa V_{\rm draw}/2\). Thus an arbitrarily complicated public signal can be admitted in this test if its cumulative effect on the conditional deviation ceilings vanishes. This condition concerns actual finite programs, and it gives the original all-large-horizon conclusion through the ordinary tree theorem.

More generally the ordinary cost itself is recovered by the monotone limit
\[
 D=\lim_{L\to\infty}\inf_{\rm canonical\ split\ trees}(e+L V_{\rm draw}).
\]
Ordinary canonical trees give the upper bound for every \(L\). If \(D>0\), the one-sided smoothing and rational approximation in the ordinary certificate proof give a smooth spline root margin at least \(D-\epsilon\) for each \(0<\epsilon<D\). Its negative curvature bound \(\kappa_\epsilon\) is finite. The telescope gives the reverse bound \(D-\epsilon\) whenever \(L\ge\kappa_\epsilon/2\). The case \(D=0\) follows directly from nonnegativity.

The dual theorem above concerns a specified family of finite trees. Interpreting unrestricted free splitting as equivalence with physical equilibria receiving a continuum of public signals requires a separate extraction and implementation. The variance-penalized characterization of the *ordinary* game needs no such equivalence. This extension has a paper proof; no Lean verification of the convexity or variance conclusions is claimed here.
