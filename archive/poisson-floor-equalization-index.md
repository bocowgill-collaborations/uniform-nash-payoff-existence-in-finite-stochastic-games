# A complementarity-degree obstruction to allocating forced quits by genuine gains from waiting

Consider a finite ordinary binary quitting game with $n\ge2$, live rewards zero and positive bounded absorbing rewards $r_i(S)$, where $S$ is the nonempty quit set. Let $s_i=r_i(\{i\})$, $A_{ij}=r_i(\{j\})-s_i$, so $A_{ii}=0$. Only the singleton table enters the local topological hypothesis. All collision rewards are unrestricted within the stated bounds.

We examine a controller that allocates a small mandatory quitting budget across players. It assigns budget to the players with the smallest measured incentive to suppress **all** their future quits, after dividing by chosen positive weights. Such a controller would yield an ordinary stationary approximate equilibrium if it could bring its common residual to zero. The controller is only an analytical selection device. The prospective physical strategies use independent coins.

## Exact stationary comparisons

For stationary quit probabilities $0<p_i<1$, write $h=1-\prod_j(1-p_j)$, $a_i=1-\prod_{j\ne i}(1-p_j)$. Let $Q_i$ be the true expected receipt from quitting immediately, $W_i$ the true expected receipt conditional on a rival exit when $i$ always waits, and $V_i$ the honest infinite terminal value. Then
$$
 V_i=\frac{p_i}{h}Q_i+\left(1-\frac{p_i}{h}\right)W_i,\qquad
 d_i:=W_i-V_i=\frac{p_i}{h}(W_i-Q_i).
$$
The formula uses stationarity and independence. The best response against fixed rivals has value $\max\{Q_i,W_i\}$ even among arbitrary behavioral strategies: the larger value is a one-step upper bound with that same continuation, and perpetual waiting faces a geometrically bounded rival absorption time. These formulas also apply at $p_i=1$ when rival hazard is positive. Thus $d_i$ is an actual infinite-horizon deviation gain, with a sign, rather than a local payoff perturbation.

Use odds $x_i=\eta\nu_i$, with $\nu$ in the probability simplex and $\eta>0$ small. A quiet phase occurs with probability $\prod_i(1+\eta\nu_i)^{-1}$. Equivalently each independent binary action can be generated from a Poisson clock of one-step intensity $\log(1+\eta\nu_i)$. Let $P=\prod_j(1+x_j)$ and $P_{-i}=\prod_{j\ne i}(1+x_j)$. With $x_J=\prod_{j\in J}x_j$,
$$
 Q_i=\frac{\sum_{J\subseteq -i}r_i(J\cup\{i\})x_J}{P_{-i}},\qquad
 W_i-Q_i=\frac{\sum_{\emptyset\ne J\subseteq -i}(r_i(J)-Q_i)x_J}
                    {P_{-i}-1}.
$$
The numerator in the second expression is $\eta (A\nu)_i+\eta^2 C_i(\eta,\nu)$, with $C_i$ bounded and continuous uniformly as $\eta\downarrow0$ on the entire simplex. This follows by expanding the finite products and the positive-denominator rational function $Q_i=s_i+O(\eta)$. In the interior,
$$
 d_i=\frac{\nu_i}{1-\nu_i}\,k_i^\eta(\nu)\big[(A\nu)_i+\eta C_i(\eta,\nu)\big],
 \quad
 k_i^\eta=\frac{\eta}{P-1}\frac{\eta(1-\nu_i)}{P_{-i}-1}\,P_{-i}.       \tag{1}
$$
The second quotient has continuous extension one at $\nu_i=1$, since $P_{-i}-1=\eta(1-\nu_i)+O(\eta^2(1-\nu_i)^2)$. The factors $k_i^\eta=1+O(\eta)$ are uniformly positive and bounded.

## What a responsive floor selector actually guarantees

Fix a continuous vector of relative weights $w(\nu)$ of sum one with $w_i\ge\kappa>0$, throughout the simplex. It may equivalently be chosen as any continuous function of the observed candidate rates (or statistics continuously computed from them), with this lower bound. For budget shares $\alpha\in\Delta$, constrain the *odds* of player $i$'s quit probability to be at least $\eta[(1-\eta)\alpha_i+\eta/n]$. The corresponding probability floor is the lower odds divided by one plus those odds. This baseline keeps every rival hazard positive. Let actors best-respond to the stationary comparisons with their own floor imposed. Let the analytical selector assign its new shares to the minimizers of $[d_i]_+/w_i$, evaluated at the incumbent profile. For example, on all candidate probabilities one can evaluate weights at their normalized vector $p/\sum p_i$, or at any continuous extension agreeing with $w(\nu)$ on the all-at-floor profiles. One such extension for the latter choice is to normalize the inferred odds after capping $p_i$ at a fixed upper value below one, chosen above all possible probability floors.

There is a fixed point of these simultaneous correspondences. On a product of the budget simplex and the cube of probabilities bounded below by the common baseline, the action response is the interval between its current floor and one whenever $Q_i=W_i$, and the appropriate singleton endpoint otherwise. It is upper hemicontinuous with convex nonempty compact values; $Q_i,W_i,d_i$ are continuous on that cube. The budget best response has the same properties because it minimizes an incumbent linear objective over the simplex. Apply Kakutani.

If any charge $[d_i]_+/w_i$ vanishes, all budgeted actors have zero positive waiting gain. Any other actor with $W_i>Q_i$ plays only the baseline, so its $d_i=O(\eta)$: $p_i=O(\eta^2)$ and $h\ge c_n\eta$. If the smallest charge is positive but an actor has zero share, that actor plays its baseline and has charge $O(\eta/\kappa)$; all funded actors have at most that charge and every unfunded actor has $d_i=O(\eta)$. A profitable immediate quit never needs to be subsidized: $Q_i>W_i$ makes its actor quit surely. Consequently either branch gives physical stationary regret $O(\eta/\kappa)$.

In the remaining branch every actor strictly prefers to wait and receives positive budget. Everyone is exactly at its floor, with $\nu_i=(1-\eta)\alpha_i+\eta/n$, and
$$
                          d_i=\lambda w_i\quad\text{for all }i             \tag{2}
$$
for some $\lambda>0$. Thus patient selection would follow if, along some $\eta\downarrow0$, every such equalizer had $\lambda\to0$. One elementary sufficient check is absence of an interior $\nu$ and $c>0$ satisfying
$$
             \nu_i(A\nu)_i=c(1-\nu_i)w_i(\nu)\quad\text{for all }i.       \tag{3}
$$
Indeed a nonvanishing limit of $\lambda$ would force each $\nu_i$ bounded away from zero: $d_i=(p_i/h)(W_i-Q_i)$, $h\ge c_n\eta$, all receipts are bounded, and $w_i\ge\kappa$. Compactness then gives (3) from (1). Any sequence with vanishing physical stationary regret has a convergent subsequence of honest payoffs, and each profile's honest averages converge for all sufficiently long horizons. Every horizon-specific deviation's expected average is bounded by its terminal best-response value here by positivity. These statements give the ordinary all-horizons quantifiers whenever the sufficient check is met.

## Why all positive regret weights can balance at the wrong price

**Theorem.** Suppose $A$ has no nonzero complementary vector $\nu\ge0,\ A\nu\ge0,\ \nu_i(A\nu)_i=0$ and that its homogeneous orthant normal map
$$
                F_A(u)=u-u^++Au^+
$$
has nonzero Brouwer degree. For every sufficiently small $\eta>0$ there is an interior $\nu$ solving (2) with $\lambda$ bounded away from zero. The bound is uniform over the continuous weight profile provided $w_i\ge\kappa$ throughout. The rates can be bounded below uniformly in those same parameters, so they come from strictly positive budget shares. As a result this adaptive controller admits an adverse fixed point even when its feedback prices the actual gains from infinite delay at the physical collision table.

**Proof.** Homogeneous complementarity isolation is equivalent to $F_A(u)=0\Rightarrow u=0$; compactness of the unit sphere gives $\|F_A(u)\|\ge c_A\|u\|$. Work on a product of a large open ball in $\mathbb R^n$ and the relative interior of the simplex. For $0<\tau\le1$ put
$$
 t_i(\nu)=\frac{(1-\nu_i+\tau)w_i(\nu)}{k_i^\eta(\nu)},\qquad
 z_i=\frac{u_i+\sqrt{u_i^2+4t_i(\nu)}}{2},\qquad s=\sum_i z_i .
$$
All $z_i>0$, $s>0$, $z_i(z_i-u_i)=t_i$, and $z-u^+$ is uniformly bounded since the $t_i$'s are bounded. Consider the zero equations
$$
 u-z+Az+\eta s C(\eta,\nu)=0,\qquad \nu-z/s=0.                         \tag{4}
$$
The last residual takes values in the tangent hyperplane of the simplex; use affine coordinates for it. Homotope the last target $z/s$ to the constant interior vector $\mathbf1/n$, while reducing the coefficient of $\eta s C$ to zero. No solution can enter through a simplex face because every convex combination of the two targets is strictly interior. The norm of the first residual is at least $c_A\|u\|-C'-\eta C''(1+\|u\|)$, uniformly throughout the homotopy and over all weights under consideration, by boundedness of $z-u^+$ and $C$. For small $\eta$, no solution meets the boundary of a sufficiently large common ball. With the constant second target fixed, continuously reduce all smoothing parameters $t_i$ to zero in the first equation. The same bound remains valid and the terminal equations are $F_A(u)=0,\ \nu=\mathbf1/n$. Their Brouwer degree is the nonzero degree of $F_A$. Homotopy invariance therefore gives a root of (4).

Let $\tau\downarrow0$ and extract a convergent subsequence. At the roots $z_i[(Az)_i+\eta s C_i]=t_i$. The sum of the right-hand sides is bounded below uniformly by $\kappa(n-1)/\max k_i^\eta$; the sum of the absolute values on the left is at most a constant times $s^2$. Thus $s$ stays bounded away from zero, and the limit satisfies $\nu=z/s$. If $\nu_i=0$, then $z_i=0$ while $t_i\ge\kappa/\max k_i^\eta>0$, a contradiction. Quantitatively, whenever $\nu_i\le1/2$, the lower bound $t_i\ge\kappa/(2\max k_i^\eta)$ and the upper bounds on $s,|(Az)_i+\eta s C_i|$ bound $\nu_i$ away from zero uniformly. Consequently $\alpha_i=(\nu_i-\eta/n)/(1-\eta)>0$ for all sufficiently small $\eta$. At the limit the first equation is exactly (1) with $d_i=s^{-2}w_i$ for every $i$. Uniform boundedness of $s$ proves the claimed positive lower bound on $\lambda=s^{-2}$. All players are strictly better off actually waiting forever than following these honest rates; each is best-responding only under its assigned floor. This proves the theorem. $\square$

## Weights approaching the boundary and a concrete quitting table

If $A^{-1}$ has every entry strictly positive, the adverse fixed point persists for continuous simplex-valued weights without a uniform lower bound, even as positive weights approach zero at rates depending on $\eta$. Choose $a>0$ sufficiently small that every nonnegative unit-sum combination of the columns of $A^{-1}$, after normalization to coordinate sum one, has all coordinates at least $2a$. Work on the compact simplex truncated by $\nu_i\ge a$; there $\gamma_i=\nu_i k_i^\eta/(1-\nu_i)$ are bounded above and below. For each $\nu$ choose $\lambda$ so that
$$
        \nu'=A^{-1}\big[\lambda(w_i/\gamma_i)_i-\eta C(\eta,\nu)\big]
$$
has sum one. Its denominator in solving for $\lambda$ is $\mathbf1^\top A^{-1}(w_i/\gamma_i)_i$, bounded above and below by positive constants, and its numerator is $1+\eta\mathbf1^\top A^{-1}C$. Uniformly on the truncated simplex this map differs by $O(\eta)$ from the normalized positive-column combination. It maps the simplex into itself for small $\eta$; Brouwer gives a fixed point and (2), with uniformly positive $\lambda$. Zero individual weight is meaningful for the algebraic balance equation ($d_i=0$); the allocator using division by $w_i$ requires positive individual weights.

For a positive example take four players in two partner pairs. Each quitter earns two alone, its partner receives six, and the two others receive one each. Give everyone two on every multiple-quitter terminal. Here $A^{-1}$ has entries $1/24$ on the diagonal, $7/24$ at the partner and $2/24$ at each nonpartner, as direct multiplication verifies. With equal weights, choose $\nu_i=1/4$. All true gains match by symmetry and tend to $(1/4)(1/2)/(1-1/4)=1/6$ per player, so the total residual tends to $2/3$. Immediate joint quitting by all four is a different, exact physical equilibrium of this same game. Thus the obstruction concerns a branch allowed by the selector. It does not prove failure of all selections or physical nonexistence. The inverse-positive proof equally applies after arbitrary bounded changes in the multiple-quitter terminal rewards.

**Relation to the small-absorption auxiliary game.** Solan and Vieille construct short blocks using a one-stage equilibrium comparison at a chosen continuation payoff $w$, and add a rare designated quit in their proof of Proposition 2.2 under its stated premises. Their block compares waiting against the *actual subsequent continuation* of the final profile. The controller here instead repeats the same stationary product and uses $W_i-V_i$, the full gain from suppressing one owner's entire infinite sequence of attempts. The matrix $A$ coincides with the usual own-solo-centered complementarity matrix. Solan and Solan's non-$Q$ branch already gives stationary approximate equilibria under its normal-player reduction. No claim that the simple exclusion (3) enlarges that known class is made. The nonzero-degree obstruction does not cover schemes with a genuinely different physical continuation after each phase. [Solan and Vieille, *Quitting Games*, §§2.2–2.5](https://www.math.tau.ac.il/~eilons/quitting19.pdf#page=6) · [Solan and Solan, Theorem 2.11 and §3.2](https://arxiv.org/pdf/1707.02598#page=10)

An independent reader reconstructed the odds identity, the regularized normal-map degree and the uniform bounds needed to recover positive budget shares. The allocator compares scores at the incumbent physical product; a controller optimizing over entire new response equilibria would face a different problem. The remaining question is how to select an alternative physical branch or use achievable nonstationary continuation payoffs when the common residual in (2) stays positive. No build or solver experiment was used.
