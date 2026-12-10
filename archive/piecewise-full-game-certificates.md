# Piecewise polynomial certificates for the full uniform Nash question

Fix one finite stochastic game and one public initial state $s_0$. Use the [finite-tree and smooth certificate theorem](full-game-ceiling-certificates.md). Its good options $(b,d)$ at state $s$ are physical closed occupations implementable there with honest reward $b$ and deviation caps $d$. One can use its diagonal good menus for the existence test. A bad timeout at $s$ pays the physical uniform upper minmax $m(s)$ and incurs a unit charge. Let $K=[-M,M]^n$ be a rational box with all physical payoffs strictly inside it, and $K_s=\{w\in K:w\ge m(s)\}$.

A feasible step at $(s,w)$ is a physical product $x$ with a vector $Z(a,t)\in K_t$ for every legal joint action and successor, satisfying $E_{d_i,x_{-i}}Z_i\le w_i$ for every unilateral pure action. With expectation under the honest law put $l=\sum_i(w_i-EZ_i)\ge0$ and $B=E\|Z-w\|^2$. Physical absorbing states may simply be states with an absorbing loop and their permanent payoff among the good options. All transitions in the following argument use this one convention.

**Theorem.** There is no uniform Nash payoff from $s_0$ precisely if there exist finitely described rational piecewise polynomials $p_s$ on $K$ with all of these properties:
$$
 \inf_{w\in K_{s_0}}p_{s_0}(w)>0,\qquad
 p_s(w)\le l+E p_t(Z)
 \quad\hbox{at every feasible step},
$$
$$
 p_s(w)\le 1+\sum_i(w_i-m_i(s)),\qquad
 p_s(w)\le\sum_i(w_i-b_i)
 \quad\hbox{at every good option with }w\ge d .
$$
The polynomials can be $C^2$ splines on a common rational rectangular grid. The statement also holds for failure of a prescribed target $v$ if the first bound is replaced by $\inf_{K_{s_0}}[p_{s_0}(w)+\|w-v\|_\infty]>0$.

A positive certificate bounds the cost of every finite public tree from below by its root value, by telescoping the inequalities. The finite-tree theorem makes this a statement about all initial-state-$s_0$ behavioral strategies, including horizon-dependent deviations. The other direction requires construction of the splines, since an error of fixed size per state switch cannot be summed over arbitrary depths. An [explicit finite game](multistate-polynomial-obstruction.md) demonstrates the problem with approximation by separate global polynomials.

## Separation of physical states within a price neighborhood

Suppose there is a positive gap. The smooth certificate theorem gives state functions $U_s$ satisfying the exact Bellman and leaf inequalities with a strict root margin. Specifically, up to a constant adjustment they are common positive-translation convolutions of the finite-tree values $V_s$. Take the shift density supported in $(\delta,2\delta)^n$ for a fixed small $\delta>0$. Then $U_s$ is defined wherever $w_i>m_i(s)-\delta$. We may extend it smoothly to all of $K$ and slightly beyond, agreeing with this formula whenever $w_i\ge m_i(s)-\delta/2$ for all $i$. For example, smoothly truncate each input coordinate below $m_i(s)-\delta/2$, with output strictly above $m_i(s)-\delta$. Denote the extension by the same symbol.

Choose a rational scale $\rho>0$ with $10\rho<\delta/2$. Cover $K$ with a finite $C^2$ partition of unity $\chi_c\ge0$ supported on rational boxes of sup radius at most $\rho$ about centers $a_c$. Tensor products of rational-grid translates of the cardinal cubic B-spline provide one choice, taking all translates meeting a neighborhood of $K$. Their restrictions to the grid cells are rational polynomials. There is a fixed constant $C$ with $\|\nabla\chi_c\|\le C\sqrt{\chi_c}$ on $K$. This follows from the global nonnegativity of the untruncated translate and the bound on its Hessian, by Taylor's inequality along steepest descent. Take all constants and covers below before setting approximation accuracy $\eta$.

For each patch use a finite auxiliary decision process. Eligible states satisfy $m(s)\le a_c+4\rho\mathbf1$. At such a state take a sufficiently fine rational triangulation grid in every player's action simplex. Allow each grid product $y$ whose entire unilateral successor-minmax cap is at most $a_c+2\rho\mathbf1$. Transitions are the physical honest transitions under $y$ until entry into an ineligible state, at which point use a cemetery state. At a state without an allowed move add a forced move to the cemetery. The grid is chosen so that any genuine feasible product $x$ at any eligible parent $w$ in this patch decomposes into a mixture of allowed grid products with **exactly its honest transition law**. Indeed its cap against every unilateral action is at most $w$ since $Z_i(a,t)\ge m_i(t)$. Decompose each marginal into barycentric coordinates on nearby grid vertices, independently between players. Uniform continuity of the finitely many cap functions gives the extra $\rho$ buffer. Multiaffinity gives equality of transition laws. These latent choices are used only to prove inequalities about the actual single product.

Take the maximal end components of this finite decision process on eligible states. An end component admits internal moves whose union of positive transition edges communicates and remains in the component. Distinct maximal ones are disjoint. Give all remaining eligible states separate singleton classes. Count a unit when a transition leaves its starting class, including into the cemetery. Let $K_{cs}$ be the supremum of the expected undiscounted total count, from eligible $s$, over arbitrary policies. Set it to zero in ineligible states. It is finite. Under any stationary deterministic policy a finite chain eventually enters a recurrent class with finite expected transient time. A live recurrent class belongs to one maximal end component, and a cemetery loop contributes zero. There are only finitely many such policies. For each discount a stationary deterministic policy attains the optimal expected discounted count, so the undiscounted expected count of every policy is bounded by the same finite maximum by monotone convergence. The finite count values satisfy the one-step maximizing Bellman inequality. They are constant on each maximal end component because under an internal irreducible policy they are superharmonic with zero running count. Round these constants to nonnegative rationals, using the same value per class with error at most $1/8$. Since the rounding error cancels within each class, the resulting $K_{cs}$ satisfy, under the physical $x$ at any actual parent of the patch,
$$
 K_{cs}-E K_{ct}\ \ge\ \tfrac12\Pr(\text{class change for }c).       \tag{1}
$$
Reaching an ineligible state counts as a change. Extend the equivalence relation outside eligibility by singleton classes. Its values there are immaterial to (1).

There is a second reason to keep these classes. For $z\ge a_c+4\rho\mathbf1$, all $V_s(z)$ are equal among states in each maximal end component. To see this, use any internal grid product and assign all honest next outcomes the common ceiling $z$. A supported pure action sees only these honest successors. For every unsupported own action, all its joint moves are unsupported, so assign the physical floor $m(t)$ to those outcomes. Their known cap is at most $a_c+2\rho\mathbf1\le z$. No conflict arises from outcomes involving multiple unsupported actions. This yields a feasible exact zero-cost step from price $z$. Thus the functions $s\mapsto V_s(z)$ are subharmonic under an internal irreducible policy and hence constant. This uses the extended orthant for $V$, so no upper box interferes with the price shift. Integrating over the common positive shifts proves that $U_s$ and $U_t$ coincide on a neighborhood of the whole patch whenever $s,t$ are in the same class. Indeed the eligible-state floors are at most its center plus $4\rho$, and after a shift all prices there clear that bound. The cutoff in the smooth extensions does not change them there. There is nothing to check for the other singleton classes.

## Patching the Bellman inequalities

For each patch approximate $U_s$ on a slightly larger rectangle in the $C^2$ norm to error $\eta$ by a rational polynomial $q_{cs}$. This is possible by multivariate Bernstein approximation followed by rational coefficient approximation. Use identical polynomials for identical functions on a patch class. Put
$$
      Q_s=\sum_c\chi_c q_{cs},\qquad K_s^*=\sum_c\chi_c K_{cs}.
$$
The global $C^2$ error $Q_s-U_s$ is at most a constant times $\eta$. The constants can depend on the frozen patches and the game. At an actual parent $w$, put $H=\sum_c\chi_c(w)\Pr(s,t\text{ in different patch-}c\text{ classes})$. For parameters $0<a<1$ and $b>0$ let
$$
 R_s=(1-a)(Q_s-U_s)-bK_s^* .
$$
Its derivatives through order two are bounded by $C(\eta+b)$ uniformly. By (1) and equality of the local residuals $q_{cs}-U_s$ within classes,
$$
 R_s(w)-E R_t(w)\ \le\ (2\eta-b/2)H .
$$
Within the same class the derivatives of those residuals agree as well. Each gradient disagreement on another class is bounded in patch $c$ by $C(\eta+b)\sqrt{\chi_c(w)}$, since both $\chi_c$ and $\|\nabla\chi_c\|$ obey that bound. With $\Delta=Z-w$, Cauchy–Schwarz over outcomes and the finite patches gives
$$
 E\left|(\nabla R_s(w)-\nabla R_t(w))\cdot\Delta\right|
       \le C(\eta+b)\sqrt{HB}.
$$
The factor depending on the finite number of patches is included in $C$. Taylor expansion of $R_t(Z)$ about $w$ is legitimate even when $w\notin K_t$ by the extension above. The common-gradient term is bounded by $C(\eta+b)l$ because $w-EZ$ is coordinatewise nonnegative. Using Young's inequality to pay at most $(b/4)H$ for the gradient disagreement, we obtain
$$
 R_s(w)-E R_t(Z)
 \le (2\eta-b/4)H+C(\eta+b)l+
 C\big(\eta+b+(\eta+b)^2/b\big)B .
$$
Choose $b=16\eta$. This controls every local excess by $C'\eta(l+B)$. In particular arbitrarily frequent state switches at unchanged prices incur no accumulated error.

Let $H_0(w)=\|w\|^2-C_0\le0$ throughout the box, with $C_0$ rational. Then $H_0(w)-E H_0(Z)\le 2Ml-B$. Set
$$
             p_s=(1-a)Q_s-bK_s^*+kH_0-c .
$$
Choose small rational $\eta>0$, $k>C'\eta$, then $a>C'\eta+2Mk$ and below 1, and $c$ larger than the uniform approximation error of $Q_s$. Choose all of $k,a,c$ of order $\eta$ with constants fixed in advance. Scaling the exact Bellman inequality for $U$ leaves $a l$ as slack. The preceding bounds prove the required local inequalities. The leaf bounds hold because their right sides are nonnegative, $H_0\le0$ and $K_s^*\ge0$. Uniform errors tend to zero and preserve the root margin, also with the prescribed-target distance. All spline coefficients and knots can be rational. No numerical value of the minmax or equilibrium payoff is used as a coefficient.

## Logical scope

For rational game data a fixed finite spline certificate is verified by a first-order sentence over the real closed field. The uniform minmax is the limit of the finite-dimensional discounted Bellman solution as the discount vanishes. Each good option is in a finite union of closures of semialgebraic sets defined by balanced occupations, cap bounds, and finitely many communicating cut witnesses. Thus both are first-order definable, with no finite-horizon cutoff hidden in the verifier.

Even when the game data are allowed to range over **all real numbers**, one can enumerate dimensions and finite rational spline templates and ask the real-closed-field decision procedure whether there are physical game data and a designated initial state passing the certificate. Therefore, if #7957 is false, this search eventually finds an algebraic-data counterexample with a finite checkable certificate. The assertion about algebraic data follows from transfer for real closed fields, not from continuity under perturbation of recurrent transition probabilities. The procedure has no known useful degree, mesh, or runtime bound and gives no conclusion after a finite unsuccessful search. An argument ruling out all certificates, or a single game and a certificate satisfying the inequalities, would resolve the original problem. Neither has been obtained.

The grid classes, rank estimate, equality after positive translation, and Taylor correction were each reconstructed independently on paper. [A related Lean result](AbsorbingBarrierCorrection.lean) checks the last scalar curvature correction for one live state. The multistate theorem, the equilibrium equivalence and the real-algebraic search argument have no complete Lean formalization.
