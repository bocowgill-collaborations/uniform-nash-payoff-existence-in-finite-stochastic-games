# Minmax and selector protection when safe actions control travel

Fix a finite stochastic game with live sites $S$, permanent terminal states, and rewards bounded by $K$. Write $g_s$ for a player's current reward, $h_s$ for the probability of absorption, $B_s$ for the unconditional permanent receipt on absorption, and $Q_s$ for the substochastic row to live sites. All four quantities are evaluated at the actual joint action distribution. Fix a full-support law $\nu$ on $S$. Assume that the completed matrix
$$
 T_0(x)=Q(x)+h(x)\nu
$$
is irreducible for every stationary product $x$. This holds if each site has at least one safe pure tuple and every stationary choice of one safe pure tuple per site gives an irreducible chain. Indeed a proper closed class of $T_0(x)$ cannot contain any positive-hazard row because of $\nu$. In each row of such a class every supported tuple is safe and stays in the class. Selecting one and completing outside the class with arbitrary safe tuples would contradict the assumption.

## A common occupation space for the true discounted problem and the clipped problem

For a restart weight $0\le\ell<1$, write
$$
 T_\ell(x)=(1-\ell)Q(x)+[\ell\mathbf1+(1-\ell)h(x)]\nu
          =(1-\ell)T_0(x)+\ell\mathbf1\nu .
$$
Let $\mu_\ell(x)$ be its invariant probability. It is continuous in the policy and in $\ell$, including at zero, since every convergent subsequence of invariant laws has the unique invariant probability of its limit. On the compact domain of stationary products and $\ell\in[0,1/2]$, every site has mass at least a common $\eta>0$.

For fixed opponents $y$, player $i$ can choose a nonnegative array $z(s,a)$ summing to one and satisfying the linear flow equations
$$
 \sum_a z(u,a)=\sum_{s,a}z(s,a)T_\ell(s,a,y_s;u).
$$
Its realized policy is $d_s(a)=z(s,a)/\sum_b z(s,b)$. The denominator is at least $\eta$: at a zero-mass site fill in an arbitrary policy first, then the marginal would be an invariant law of the resulting chain and would have full support. Conversely every stationary $d$ corresponds to precisely $z(s,a)=\mu_\ell(d,y)(s)d_s(a)$. Accordingly the three averages $\mu_\ell g,\mu_\ell B,\mu_\ell h$ are affine in $z$ with rivals fixed. These polytopes vary continuously with the rivals and the restart weight. Closedness follows from the equations. Any given feasible point varies continuously along a changing rival sequence by keeping its normalized policy fixed and computing its new invariant law.

For positive test discount $\delta$, define
$$
 R_{\delta,\ell}(d,y)=
  \frac{\delta\,\mu_\ell g+(1-\delta)\mu_\ell B}
       {\delta+(1-\delta)\mu_\ell h}.
 \tag{1}
$$
The averages use the invariant law of $(d,y)$ at restart $\ell$. Let $V_\delta$ solve the actual physical discounted equation $V_\delta=\delta g+(1-\delta)(B+QV_\delta)$. Multiplication by $\mu_\delta$ proves the *exact* identity $\nu V_\delta=R_{\delta,\delta}$. Thus for $\ell=\delta$ the ordinary ratio is a true discounted objective, and every maximizing stationary policy is optimal from every site by full support of $\nu$ and existence of a common all-starts stationary best reply.

**Uniform change of restart weight.** If $\ell,\delta\to0$, then
$$
 \sup_{(d,y)} |R_{\delta,\ell}(d,y)-R_{\delta,\delta}(d,y)|\longrightarrow0.
 \tag{2}
$$
Indeed, uniformly over policies, $\Delta=\|\mu_\ell-\mu_\delta\|_1=o(1)$ by uniform continuity on the compact parameter space. Relative to $\mu_\delta$, the live numerator changes by at most $K\delta\Delta$, the terminal numerator by at most $K(1-\delta)\Delta\max_s h_s$, and the denominator by at most $(1-\delta)\Delta\max_s h_s$. Its denominator is at least $\delta+(1-\delta)\eta\max_s h_s$, with the same bound for $\mu_\ell$. Both ratios are bounded by $K$, yielding (2) including $\max_s h_s=0$. The bound does not require $\ell/\delta$ to remain bounded.

## The maximum physical minmax across starting sites

Write $M=\max_{s\in S}m_i(s)$, where $m_i(s)$ is the physical uniform upper minmax for independently randomizing opponents. Suppose stationary opponents $y_n\to y^*$ admit some site's own policy $c_s$ at each $s$ such that $h_s(c_s,y_s^*)=0$. For any $\delta_n\downarrow0$, $\ell_n\to0$ we have
$$
 \liminf_n\max_d R_{\delta_n,\ell_n}(d,y_n)\ \ge\ M.               \tag{3}
$$
The maximum may be taken over stationary pure tables for this statement. For each $n$ take an all-starts optimal pure stationary reply in the physical MDP against $y_n$ at discount $\delta_n$. Along any subsequence, pass to a common table $d$. At a site $s_0$ attaining $M$, the physical value is at least $M-o(1)$ by convergence of the physical discounted upper minmax. [Neyman, Corollary 1(a) and preceding paragraph](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

If $\max_s h_s(d,y_n)\to0$, every limit of the bounded vector $V_{\delta_n}(d,y_n)$ is constant: its limiting equation is $V=T_0(d,y^*)V$ and the matrix is irreducible. Therefore $\nu V_{\delta_n}\ge M-o(1)$, and (1)–(2) give (3) using $d$.

Otherwise choose a further limit with some positive-hazard site. The limiting physical substochastic matrix $Q$ has spectral radius strictly below one. A closed recurrent class with no absorption would be closed under $T_0$ too and would exclude every positive-hazard site. By continuity of matrix inversion, the physical value at $s_0$ tends to $e_{s_0}^{\mathsf T}(I-Q)^{-1}B$. It is a convex combination of conditional prizes $B_s/h_s$ at positive-hazard sites with weights equal to expected visits times local hazard. At some site $u$ that prize is at least $M$. Use $d_u$ there and a pure action from the support of $c_s$ at every other site. The resulting limiting policy absorbs only at $u$, and its killed matrix is transient by the same argument. From every starting site the prelimit value of this policy tends to $B_u/h_u$. Its $\nu$-mean and then (2) give (3).

**Scalar clipping.** Take $\lambda_n\to0$ and $\ell_n\to0$, without a restriction on their ratio. In (1) with $\delta=\lambda_n$, replace $\mu_{\ell_n}g$ in the numerator by $\min(\mu_{\ell_n}g,M)$. The maximum over mixed own policies still has lower limit at least $M$. Fix $L=M-\varepsilon$. Equation (3) by subsequence selection gives ordinary optimal value at least $L$ for every $0<\delta\le\lambda_n$ at each sufficiently large $n$, with the *same* restart weight $\ell_n$ and same rivals. In its occupation polytope put $X=\mu_\ell g-L$ and $Y=\mu_\ell B-L\mu_\ell h$. For $0<t\le1$ use discount odds $\delta/(1-\delta)=t\lambda_n/(1-\lambda_n)$. This gives $\max_z[(1-\lambda_n)Y+t\lambda_nX]\ge0$, also at $t=0$ by continuity. The finite two-column minimax theorem (using the vertices of the compact occupation polytope) supplies a single $z$ obtaining at least zero in both endpoint columns. It attains at least $L$ with clipped live reward $\min(\mu_\ell g,L)$. Raising the cap to $M$ and letting $\varepsilon\downarrow0$ proves the result. All mixing here is in the convex occupation coordinates. The physical actor uses the normalized policy, independently at each visited site.

## Selector protection with policy-dependent occupation

Assume a finite set of controllers determines each site's hazard. Other players may influence live rewards, terminal receipts, and the survivor transitions, including those on safe actions. Fix one such selector with benchmark $M$ as above, stationary rivals $y_n$, $\lambda_n\downarrow0$, and $\ell_n\to0$. Set $E_n=\max_s h_s(y_n)$ and $H_n=E_n+\lambda_n^2$. Assume $E_n\to0$. The hazard is common to every policy of the selector at a given site. Write $\mu^d_n=\mu_{\ell_n}(d,y_n)$. The frequencies of sites need not agree between policies.

At each site use the known rare-label splitting rule. A controller label with marginal $p$ has mark weight $w=1$ for $p\le H_n^{2/3}$, $w=0$ for $p\ge 2H_n^{2/3}$, and the linear interpolation in between. Expand the product over controllers of $[w+(1-w)]$. Retain one residual class $0$ with no marked labels, pooled over sites, and one class per site, controller and its label with exactly that label marked. For class $j$ let $b^j_{s,n}(a),h^j_{s,n}$ be the expectations of $B_s$ and $h_s$ times the class weight, conditional on selector action $a$ under the original opposing product. Here $h^j_{s,n}$ does not depend on $a$. Define the row functions on the original occupation polytope by
$$
 L_n(z)=\sum_{s,a}z(s,a)[g_{s,n}(a)-M],\qquad
 C_{j,n}(z)=\sum_{s,a}z(s,a)[b^j_{s,n}(a)-M h^j_{s,n}]/H_n .
 \tag{4}
$$
Each function is affine and uniformly bounded. Some $z_n$ satisfies $L_n(z_n)\ge-o(1)$ and $C_{j,n}(z_n)\ge-o(1)$ for every retained class simultaneously.

To prove this, choose any subsequence and extract limits of the vectors of all rows (4) evaluated at each of the finitely many pure policies $d$, using $z^d_n(s,a)=\mu^d_n(s)\mathbf1_{\{a=d_s\}}$. Also take limits of the stationary rivals. For any strictly positive lottery $\gamma$ on the live row and the retained rows, multiply each single-marked part belonging to class $j\ne0$ by $t_j=\gamma_j/\gamma_0$, leaving its unmarked part unchanged. This changes each factor $p$ at its site to a probability proportional to $p[(1-w)+t_j w]$. Choose evaluation discount $\delta_n$ with odds $\delta_n/(1-\delta_n)=H_n\gamma_{\rm live}/\gamma_0$. Products remain independent. The sitewise normalizers tend to one at rate $O(H_n^{2/3})$. Terms with at least two marks have total probability $O(H_n^{4/3})$ by independence of the controllers conditional on the site, uniformly in the site. The fixed multipliers preserve this bound. Hence the new sitewise terminal contribution $B_s-Mh_s$, divided by $H_n$, equals its residual row plus the separately multiplied single-marked rows, up to $o(1)$ uniformly over sites and all selector actions. Renormalizing changes this scaled expression by $o(1)$ since each site's original hazard is at most $H_n$. The sitewise live rewards change by $o(1)$ as the altered controller policies converge to the original policies.

Denote the altered rivals by $y'_n$. For each $d$ the occupations used in the pre-draw ratio against $y'_n$ may now be different. Nevertheless
$$
 \|\mu_{\delta_n}(d,y'_n)-\mu^d_n\|_1=o(1)
$$
uniformly over the finite pure tables, by uniform continuity and the vanishing perturbations of opponents and restart weights. Each row in (4) remains uniformly bounded *after* division by $H_n$, so replacing the modified invariant law by the original one causes an $o(1)$ error in the weighted sum. Since $E_n\to0$ and the selector does not affect hazards, all own actions are safe against the limiting rivals at every site. Apply (3) to $y'_n$ and the new discount. Its best pure table has ratio at least $M-o(1)$. The denominator divided by $H_n$ is bounded above, since $\delta_n=O(H_n)$ and the perturbed hazards satisfy $\max_s h_s(y'_n)=O(H_n)$. Subtract $M$ times that denominator, divide by $(1-\delta_n)H_n$ and multiply by $\gamma_0$. We obtain
$$
 \max_d \left[\gamma_{\rm live} L_n(z^d_n)+\sum_j\gamma_j C_{j,n}(z^d_n)\right]\ge-o(1).
$$
Passing to the already selected limits gives the inequality with zero on the right for every strictly positive lottery, hence also at its boundary. Finite minimax supplies a distribution over pure policies attaining at least zero on every limiting row. Use these weights to mix the original occupation arrays $z^d_n$, which are feasible for the *same* original rivals at each $n$. The resulting normalized stationary policies satisfy (4) up to $o(1)$ on this subsequence. Subsequence selection proves the assertion. This covers $E_n/H_n\to0$ and also classes with identically zero limiting mass without dividing by a class weight.

A finite-parameter selector can therefore minimize the maximum deficit in (4) on its occupation polytope. Its nonempty compact convex argmin set has closed graph at positive $\lambda$ by continuity of the finite inputs and of the feasible polytope. At fixed rivals any interpolation between this action and an ordinary best response should be made between *occupation arrays*. Normalization within each public site converts the result to a behavioral response, keeping (4) affine. Taking one common invariant law across all tested policies, or averaging already normalized policies across sites, would lose this property.

These are paper lemmas. They concern the stationary calibration used in the multistate construction. History-dependent deviations in the final uniform equilibrium require the physical monitoring argument separately.

## Safe-only transient sites

The proof also permits transient sites. Suppose each site admits a safe pure tuple. Let $J$ be the nonempty set of exercise sites, meaning sites where some pure tuple has positive hazard. Assume every stationary selection of safe pure tuples has a unique recurrent class containing every site in $J$. Every all-safe stationary product has the same property in this sense: in any of its closed recurrent classes, selecting any supported pure tuple in each row preserves closedness. Complete the selection by safe tuples elsewhere. The resulting finite chain has a recurrent class inside the given closed class and that recurrent class contains $J$. Thus every original recurrent class contains $J$, so only one exists. For a product with positive hazard somewhere, a live recurrent class of its killed chain would consist entirely of zero-hazard rows; the same selection argument would force it to contain every exercise site, including the positive-hazard one. Hence every live site can reach a positive-hazard move. Restarting at $\nu$ on that move allows every site to reach every other site in the completed chain.

Consequently, for every policy, $T_0$ has a unique invariant law assigning positive mass to all of $J$, and its harmonic functions are constant. Compactness gives a uniform positive lower bound on $\mu_\ell(s)$ for $s\in J$. For $\ell>0$, every site, including the safe-only ones, has $\mu_\ell(s)\ge\ell\nu(s)>0$, so the occupation parametrization and normalization remain valid at every positive restart parameter. Take $\ell_n>0$ for the polytope and fixed-point uses. In (2) the state maximizing $h_s$ lies in $J$ whenever that maximum is positive. Thus the uniform lower bound on $J$ suffices. The remainder of (3) uses only constant harmonic functions in the zero-hazard case and transience in the positive-hazard case. All class functions in the terminal comparisons vanish off $J$ and the live row remains uniformly bounded on all sites. This proves the clipping and selector conclusions under the weaker condition. An independent reader reconstructed the clipped scalar and the selector minimax arguments, including the normalization of each site and the need to interpolate in occupation coordinates. No Lean replay is claimed.
