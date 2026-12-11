# Prize selectors who steer state visits

At a finite live site $s$, let $h_s$ be the action-dependent probability of permanent absorption, $Q_s$ the substochastic row of surviving transitions, $g_s$ a stage payoff and $B_s$ the expected permanent receipt times absorption. Fix a player $k$ who can change $Q,g,B$ but cannot change $h$ holding the controllers' actions fixed. Conditional terminal rewards are bounded in absolute value by $M$. Every site has a zero-hazard pure tuple and every stationary joint choice of such tuples induces an irreducible chain. Let $c=\min_s m_k(s)$, with $m_k(s)$ the physical uniform upper minmax. We show that the stationarity constraints on the selector still permit the calibration of rare exits.

## Occupation and reweighting

Fix any probability $\pi_0$ strictly positive at every site and define the stochastic restart kernel, for stage discount $\beta\in[0,1)$, by

$$
K_\beta(s,a,t)=(1-\beta)Q_s(a,t)+[\beta+(1-\beta)h_s(a)]\pi_0(t).
$$

Each fixed stationary joint profile induces an irreducible $K_\beta$. At $\beta=0$ any proper closed class would have zero hazard and every supported joint tuple within that class would stay there; selecting one such tuple per site of the class and safe tuples elsewhere contradicts the hypothesis. For $\beta>0$ restart gives positivity. Consequently its stationary probability $\nu$ is unique, jointly continuous in profile and $\beta$ including at zero, and every coordinate is bounded below on compact parameter subsets. Write $u$ for the selector's stationary rivals and $z$ for its own stationary policy. Define

$$
\xi_{\beta,u}^z(s,a)=\nu_{\beta,u,z}(s)z(a\mid s).
$$

For fixed $\beta,u$ the attainable set $X_{\beta,u}$ is exactly the nonnegative arrays with total mass one satisfying the linear stationarity equations

$$
\sum_a \xi(t,a)=\sum_{s,a}\xi(s,a)K_\beta(s,a,u_s,t).
$$

Each feasible state mass is positive: conditionalize on all states of positive mass and fill in a policy arbitrarily at any remaining sites, so the state marginal is stationary for the resulting irreducible kernel. Thus conditionalization in fact recovers a policy everywhere and proves the equality of the two descriptions. The polytope is compact convex; joint continuity in $(\beta,u,z)$ and compactness of the stationary policy simplex imply Hausdorff continuity of $X_{\beta,u}$. First-order reward and hazard scores are affine on this space even when state visits change under a selector's own action.

For fixed stationary $u,z$ the true discounted payoff starting with state law $\pi_0$ is

$$
\frac{\beta\,\xi g+(1-\beta)\xi B}
     {\beta+(1-\beta)\xi h},\qquad \xi=\xi_{\beta,u}^z.
$$

This follows by multiplying the physical discounted value equations by the invariant law of $K_\beta$. Against each fixed independent rival product a single stationary deterministic policy is a best reply from all sites, by discounted dynamic programming. Its value is at least $m_k^\beta(s)$ at each site, so its displayed ratio is at least $c-o(1)$ uniformly over rivals as $\beta\downarrow0$, by physical discounted upper-minmax convergence. No pooling of the independent rivals is required. [Neyman, Corollary 1(a)](https://ratio.huji.ac.il/files/dp295.pdf#page=38)

## Two controllers with arbitrary menus

Let $\lambda_n\downarrow0$ be the fixed-point discounts. Consider any convergent sequence of rival policies $u_n\to u$ with $H_n=\lambda_n^2+\sum_s h_s(u_n)\to0$. The selector does not enter $H_n$. At each site mark a fraction $w_n(p)$ of a label of probability $p$, where $w_n=1$ below $H_n^{2/3}$, $w_n=0$ above $2H_n^{2/3}$, linearly interpolated. The two controllers' draws then partition into a residual pair of unmarked draws, a marked label against the other controller's residual draw, and two marked draws. Keep a single residual basket $0$ across all sites and one basket $j$ for each site-specific marked label against the other controller's residual part. Double-mark mass, hence its receipt, is $O(H_n^{4/3})$ summed over sites. This partition is accounting on product probabilities.

Write $h_{nj}(s)$ for a kept basket's local hazard, and $B_{nj}(s,a)$ for its local receipt if the selector plays $a$. These unconditioned quantities include their probability in the partition. Let

$$
f_n(s,a)=g(s,a,u_{n,s})-c,\qquad
e_{nj}(s,a)=\big[B_{nj}(s,a)-c\,h_{nj}(s)\big]/H_n .
$$

The hazard terms do not depend on $a$. The arrays are uniformly bounded, since $\sum_jh_{nj}(s)\le h_s(u_n)\le H_n$. The actual finite-$n$ protective optimization is

$$
\min_{\xi\in X_{\lambda_n,u_n}}\max(0,-\xi f_n,\max_j -\xi e_{nj}).
$$

It has convex nonempty minimizers and closed graph for fixed $\lambda>0$ by the continuous coefficient map and Hausdorff continuity. **The minimum tends to zero.** To prove this, extract limits $f,e_j$ from any subsequence and let $X=X_{0,u}$. The exact finite-dimensional test is existence of $\xi\in X$ in the linear halfspaces $\xi f\ge0,\ \xi e_j\ge0$. By finite-dimensional bilinear minimax it suffices, for every probability vector $(v_f,v_0,(v_j)_{j\ne0})$, that some $\xi\in X$ have

$$
\xi\left(v_f f+\sum_j v_j e_j\right)\ge0 .
$$

First take all weights strictly positive. Leave the unmarked portions of labels unchanged, multiply each marked portion $j$ by $v_j/v_0$, and renormalize each owner's distribution at its site. All its normalizers converge to one, because the total marked probability is $O(H_n^{2/3})$. The resulting physical independent opponents $u'_n$ converge to $u$. At a fixed site the product normalizer multiplies every kept term by $1+o(1)$, uniformly on this finite site set. After reweighting, and uniformly in the selector's pure action, one has

$$
\frac{B'_n-c h'_n}{H_n}
=e_{n0}+\sum_{j\ne0}(v_j/v_0)e_{nj}+o(1),\qquad
g'_n-c=f_n+o(1).
$$

Indeed unmarked pairs receive multiplier one, each single-mark basket its designated multiplier, and the omitted double-mark mass is still $o(H_n)$ for these fixed weights. Choose the evaluation discount $\beta_n/(1-\beta_n)=H_n v_f/v_0$. The physical best reply to $u'_n$ has some occupation $\xi'_n\in X_{\beta_n,u'_n}$ attaining at least $c-o(1)$ in the true discounted ratio. Subtract the denominator times $c$, multiply by $v_0/[H_n(1-\beta_n)]$, and use $\max_s h'_n(s)=O(H_n)$ to get the required weighted inequality up to $o(1)$. Any limit of $\xi'_n$ belongs to the same $X$, independently of the weights. This gives the scalar test. Weights with zero entries follow by continuity and boundedness. Minimax now gives a *single* common $\xi$ for all baskets and live flow. Hausdorff continuity lifts it to $X_{\lambda_n,u_n}$ with $o(1)$ loss and proves the claim for the original sequence.

At an all-player fixed point the selector's actual occupancy, computed against its actual rivals, has the same invariant state marginal as every other player's actual occupancy. Hence its constraints refer to the actual limiting ratios with this common state law. Each positive-mass unary row has its own basket (its label probability is $O(H_n)$). The extra mass where another disappearing label is also chosen is $o(H_n)$ because the unary label already has mass $O(H_n)$. The sum of constraints on the remaining baskets protects the conditional mean of the joint exits, using their *actual* common state weights whenever $\sum_s h_s/H_n$ has positive limit. A selector need not secure each joint row separately. At intermediate interpolation between protected occupation and discounted best-response occupation, take the convex combination in $X_{\lambda,u}$ before conditionalizing; this keeps unnormalized basket and aggregate inequalities affine. All corresponding state masses are uniformly bounded below, so whenever $\sum_s h_s/\lambda\to\infty$ the ordinary best-response ratio supplies the same aggregate floor in the limit.

## Three binary controllers

At a prescribed safe stationary rival product $u$, write $\mathcal E_s$ for the local minimal nonempty sets of departing literals. Let $b_{sE}>0$ be the physical absorption probability after forcing the literals in $E$, retaining all unforced controllers' baseline marginals. Write $R_{sE}(a)$ for the conditional receipt of the selector playing $a$. The remaining selectors keep their prescribed marginals. The constraints on $X=X_{0,u}$ are

$$
\xi(g-c)\ge0,\qquad
\sum_a\xi(s,a)[R_{sE}(a)-c]\ge0 \quad(s\in S,E\in\mathcal E_s).
$$

The second inequality is equivalent to a floor on the conditional receipt under the selector's actual policy at $s$, since $\sum_a\xi(s,a)>0$. To prove feasibility, give the live row and every site-exit row strictly positive weights $v_f,v_{sE}$ in the scalar minimax test. At each site independently choose rare literal probabilities using odds $d_{s\ell}\eta^{p_{s\ell}}$ with every appearing exponent positive, with exponent sums one on every local minimal exit $E$, and $b_{sE}\prod_{\ell\in E}d_{s\ell}=v_{sE}$. These linear exponent equations and the full row rank of the incidence matrix follow from the elementary classification of antichains on at most three distinct literals: the possibilities with multiple rows are disjoint singletons, a singleton and a disjoint pair, subsets of the three pairs, and subsets of three singletons. Single rows cause no constraint issue. For the triangle of pairs the $3\times3$ matrix is invertible and exponents $1/2$ work; two intersecting pairs also admit all exponents $1/2$. Unused absent literals may be given probability zero. Existing baseline support is scaled by the normalizers tending to one. Supersets of minimal events add a vanishing factor. With evaluation discount odds $\beta/(1-\beta)=\eta v_f$ we therefore have

$$
\frac{B'_s(a)-c h'_s}{\eta}
\longrightarrow\sum_{E\in\mathcal E_s}v_{sE}[R_{sE}(a)-c].
$$

Against these independent opponents a physical best response's discounted ratio is at least $c-o(1)$. Divide the associated unnormalized score by $(1-\beta)\eta$ and pass to a limiting occupation in $X$. This gives every positive scalar test. Boundary weights follow by taking limits, and bilinear minimax gives the common feasible occupation. The state masses may depend on the chosen response; they are already present in these linear constraints. Omitting them from the flow constraint would give a different test.

For the fixed-point construction at accuracy $\varepsilon>0$, an admissible continuous protective occupation section can be built near the compact set of safe rival profiles. At each safe point choose a feasible occupation and extract its policy $z$. For nearby parameters use the continuous section $\xi_{\lambda,u'}^z$. Safe and $\lambda$-small parameters near the original point satisfy the flow inequality to within $\varepsilon$ by continuity. The local primitive conditional rows against $z$ remain protected to the same error by the primitive-row limit lemma, applied separately at each site. It follows by expanding the probability of each exact tuple outside the limiting support. A nonminimal term contains an additional vanishing factor compared with some positive minimal subtuple, and every minimal surviving subtuple of a nearby primitive row includes all of that row's forced departures. The identical local expansion for the actual conditional prize of an approaching unsafe product puts it in the convex hull of the old site's primitive rows whenever it has positive hazard there. Finite-site compactness thus gives a neighborhood where aggregate terminal reward under this section covers $c-\varepsilon$ at small positive risk. Take a finite cover and a partition of unity, also including the complement of a closed neighborhood of the safe set with any default policy there. Combine the *sections as occupations* against the current rivals. Each section lies in their same current occupation polytope; flow, local receipt deficits multiplied by local state mass, and aggregate hazard deficits are affine there. Consequently the combined section retains all local inequalities at safe points and the required terminal aggregate bound near safety. Conditionalize only after this combination. When a selector's protective and best-response proposals are interpolated, use the same occupation-space mixture as in the two-controller case.

This argument concerns stationary calibration and leaves physical punishments and the controllers' geometric exit choice to separate lemmas. No computational search was used.
