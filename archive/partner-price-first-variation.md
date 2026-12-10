# The full first variation of a four-player quitting-game barrier

## Result and hypotheses

Consider the four-player quitting game with two pairs of partners. A solo quitter earns zero, its partner earns four, and its two nonpartners earn minus one. Assume all four physical upper minmaxs are zero. Multiple-quitter rewards can be arbitrary bounded entries subject to that assumption. Let $A$ be the four singleton columns, $K=[0,H]^4$ the live ceiling box with $H>\max|r|$, and $F:K\to(0,\infty)$ a smooth candidate for the full [one-live Bellman inequality](absorbing-game-polynomial-barrier.md). In any one-step assignment the surviving child $z\in K$ is unique: every player waited. The parent $w\in K$ must cover all unilateral expected child ceilings, with the absorbing ceilings at least the actual prizes.

The **entire family of first-order small-hazard constraints** has a strictly positive smooth solution on $K$. In fact, after scaling down, one function satisfies the exact Bellman inequality for every feasible one-step assignment for which at most one individual quit probability exceeds a fixed small threshold. This includes arbitrarily unequal small rates, all solo probabilities up to one, and large price differences at either endpoint. Some multiple-quitting completions are known to have uniform equilibria, so this does not give a global counterexample. What remains for this function is the compact region with at least two quit probabilities bounded away from zero.

## The exact limit inequalities

Write $p_i$ for player $i$'s quit probability, $h=1-\prod_i(1-p_i)$. Let $a_{ij}=A_{ij}$ and $a_{ii}=0$. For the unit vector $e_k$ put
$$
 b_i^k(y)={\bf1}_{i\ne k}(y_i-a_{ik}).
$$
Then the differential conditions are
$$
 \partial_i F(y)\le1,\qquad
 F(y)\le y_k+\nabla F(y)\cdot b^k(y)\ \ \ (k=1,2,3,4;\ y\in K).
 \tag{1}
$$
In particular for arbitrary intensity $\lambda_i\ge0$, $L=\sum\lambda_i$, the right side of the second set of inequalities sums to
$$
 L F(y)\ \le\ \lambda\cdot y+
 \sum_i\partial_iF(y)\big[(L-\lambda_i)y_i-(A\lambda)_i\big].
 \tag{2}
$$
Thus testing mixtures of *different* infinitesimal intensities adds no directional constraint beyond the four columns at each price.

To derive it choose an *interior* $y=z$ and $p_i=\epsilon\lambda_i$. Write $Q_i$ for the conditional receipt if $i$ quits now, $B_i^C$ for the unconditional prize contribution on its choice Wait, and $d_i=\prod_{j\ne i}(1-p_j)$. With truthful absorbing ceilings the conditional wait cap is $w_i^C=B_i^C+d_i z_i$. Every $Q_i\to0$, whereas $w_i^C\to y_i>0$. For small enough $\epsilon$, set $w_i=w_i^C$ simultaneously, satisfying the pure caps and both box boundaries. More generally any first-order nonnegative parent slack $s_i=w_i-w_i^C$ is possible. Put $R=\sum_i p_i$; then $h=R+O(R^2)$. Uniformly for all such unequal rates and $z\in K$,
$$
 w_i^C-z_i=\sum_{j\ne i}p_j(a_{ij}-z_i)+O(R^2),\qquad
 Q_i=O(R),\qquad
 \ell+E_A t=\sum_i s_i+\sum_i p_i z_i+O(R^2).
 \tag{3}
$$
Indeed the first expansion follows by separating the other players' solo and multiple quits; the probability of at least two such quits is $O(R^2)$. For the last assertion **any allowed absorbing ceilings** give exactly
$$
 \ell+E_A t=\sum_i\{w_i-(1-h)z_i-B_i(x)\}
 =\sum_i\{s_i+p_i(w_i^C-Q_i)\},
$$
where $B_i(x)$ uses the true prizes. The pure wait comparisons imply $s_i\ge0$ even with inflated absorbing ceilings.

Expand $F(w)\le\ell+E_At+(1-h)F(z)$ at the interior point with $s=0$, divide by $\epsilon$, and let $\epsilon\to0$ to obtain (2). By continuity this holds on the entire closed box. With all players waiting and $w\ge z$ the same test gives the first part of (1), by interior differentiation and continuity. For general first-order shifts $z=y+\epsilon v+o(\epsilon)$, $s=\epsilon d+o(\epsilon)$, the derivative term involving $v$ cancels identically and the right-hand slack is increased by $\sum_i(1-\partial_iF(y))d_i$. Boundary constraints or positive quit payoffs at order $\epsilon$ can force additional $d_i$ but cannot decrease it. Estimate (5) also treats $s$ much larger than the aggregate hazard without linearizing it.

At the origin, choose intensities with $A\lambda=2e_k$, $\sum\lambda_i=1$. They are the $k$-th column of $2A^{-1}$; in own/partner/nonpartner order these rates are $1/12,7/12,2/12,2/12$. This gives $\partial_k F(0)\le-F(0)/2$ for each $k$, recovering the full-coordinate forced-player test. At any smooth relative minimum with $y_k=0$, (1) imposes $\nabla F(y)\cdot b^k(y)\ge F(y)$. This is compatible with the boundary geometry and does not force a vanishing minimum.

## A positive smooth solution

There is a quantitative curvature consequence. For every nonzero direction $d\in\mathbb R^4_+$, let $a=\sum_i d_i$. The four separate origin bounds give $\nabla F(0)\cdot d\le-aF(0)/2$. The point $4d/a$ is in $K$ because every coordinate is at most $4<H$. Strict positivity of $F$ at that point and one-dimensional Taylor's theorem along $td$ imply the existence of $0<t<4/a$ with
$$
               d^\top D^2 F(td)d>\frac{F(0)}8\,a^2 .
$$
Indeed the zeroth and first order terms in that Taylor expansion sum to at most $-F(0)$. In particular each coordinate direction somewhere has second derivative strictly greater than $F(0)/8$; for the diagonal direction the lower bound is $2F(0)$. This rules out an affine or concave positive barrier, including coordinatewise concavity along even one entire such coordinate segment. It leaves the positive curved witness below available.

Let $B=A^{-1}$, which has entries $1/24$ on the diagonal, $7/24$ at partners and $2/24$ otherwise. Put
$$
 G(y)=y^\top B y-\tfrac16\sum_i y_i,\qquad \phi(y)=\exp(8G(y)).
$$
At $y_k=0$ one has $b^k(y)=y-Ae_k$ because $a_{kk}=0$. Since $B$ is symmetric and $BAe_k=e_k$,
$$
 \nabla G(y)\cdot b^k(y)
 =2y^\top B y-\tfrac16\big(\textstyle\sum_i y_i-2\big)
 \ \ge\ (\textstyle\sum_i y_i-1)^2/12+1/4 .
$$
Here $y\ge0$ and all entries of $B$ are at least $1/24$. This uses the [existing partner quadratic](partner-polynomial-mode-obstruction.md). In particular $\nabla\phi(y)\cdot b^k(y)\ge2\phi(y)$ on the whole face, without restricting the price to the attainable hull. By compactness, on a common fixed neighborhood $0\le y_k\le\delta$, $\nabla\phi(y)\cdot b^k(y)-\phi(y)\ge c_0>0$. Away from that neighborhood $y_k\ge\delta$. Choose $c>0$ small enough that $c\sup_{y,k}|\phi(y)-\nabla\phi(y)\cdot b^k(y)|\le\delta/2$. Decrease it also so $F=c\phi\le1$ on $K$ and $|\partial_iF|\le1/2$ on a fixed slight enlargement. Then uniformly on $K$,
$$
                 y_k+\nabla F(y)\cdot b^k(y)-F(y)\ge d_0>0 .
 \tag{4}
$$
It suffices to take $d_0=\min\{cc_0,\delta/2\}$. Positivity and the immediate-timeout comparison $F(y)\le1+\sum_i y_i$ are automatic. The choice of $c$ below can be made smaller while retaining all strict inequalities, with a correspondingly smaller $d_0$. In particular the unscaled shape has the required face directions; arbitrarily flattening the function there would spoil the comparison.

## Exact finite inequalities near all rare rates

For every feasible assignment $s=w-w^C\ge0$, with $w^C$ in the fixed slight enlargement for all sufficiently small $R$. Along the segment from $w^C$ to $w$, the gradient bound gives $F(w)\le F(w^C)+\frac12\sum_i s_i$, independently of the size of $s$. Taylor expand at $z$; its bounded second derivatives and (3) give a uniform $O(R^2)$ remainder. The exact Bellman slack is consequently at least
$$
 \tfrac12\sum_i s_i+
 \sum_k p_k\big[z_k+\nabla F(z)\cdot b^k(z)-F(z)\big]-C R^2
 \ \ge\ \tfrac12\sum_i s_i+ d_0 R-C R^2 .
 \tag{5}
$$
Choosing $R$ sufficiently small proves the exact inequality, including $R=0$. This proves that no singular anisotropic scaling, acceptance of off-support ceilings, or order-one shift of the parent price produces a contradiction from near-zero rates. Constants can depend on the fixed table and price box.

## Extending to every single active actor

One can choose the same shape to cover all products sufficiently close to the union of the four single-active-actor lines, including large solo rates. To avoid circularity in shrinking $c$ and the small-rate cutoff, first choose $c=c_1>0$ as above and a resulting $r>0$ for (5). If $c$ is later reduced to any $c'\le c_1$, every exact Bellman inequality already proved remains true: $\ell+E_A t\ge0$, so scaling both occurrences of $F$ by $c'/c_1\le1$ preserves the inequality. At $R\ge r/2$, restrict first to the compact set of feasible assignments in which only player $k$ quits, with probability $p$. Write $C_{\rm tree}=\ell+E_A t$.

Consider its zero-cost subset. Then every honest own supported action's pure ceiling constraint is tight, and all honestly reached absorbing ceilings equal the corresponding true rewards. If $p=1$, each waiting nonpartner's actual receipt is $-1$; zero slack in that coordinate would give $w_i=-1$, impossible. For $0<p<1$,
$$
 w_k=z_k=0,\qquad w=(1-p)z+pAe_k .
$$
Indeed $k$ uses both actions, while every other actor has its honest waiting cap tight. For $0\le u\le-\log(1-p)$ the path $Y(u)=Ae_k+e^u(w-Ae_k)$ traces the straight segment from $w$ to $z$, lying in $K$ with $Y_k=0$. Since $Y'=b^k(Y)$ throughout and $\nabla\phi\cdot b^k\ge2\phi$, it follows that
$$
 (1-p)\phi(z)\ge (1-p)^{-1}\phi(w)>\phi(w).
$$
Thus at every zero-cost one-actor assignment in this compact band the unscaled Bellman continuation gain is strictly positive. By compactness it remains positive in a relatively open neighborhood of these assignments. On the remaining compact feasible one-actor set $C_{\rm tree}$ has a positive lower bound, and the two $\phi$-terms are bounded. Reducing $c$ once gives a **strict** Bellman inequality across that whole one-actor band. If the zero-cost subset was empty just use the positive minimum cost.

Finally, parameters, all parent and child boxes, the unilateral constraints and the expression for the Bellman slack form a compact closed feasible graph. (Define terminal ceilings for every possible underlying pure joint action and chance realization, even if it has zero incumbent probability.) The strictly positive margin at $R\ge r/2$ therefore persists for every feasible assignment with $R\ge r$ and second-largest individual quit probability sufficiently small. Otherwise a subsequential limit would contradict the strict one-actor margin. Equation (5) covers the remaining $R\le r$ even after rescaling. This proves the claim.

An independent paper reviewer reconstructed the first-order signs and exact unilateral-cap cost cancellation, the forced endpoints on every zero-cost solo line, and compactness across all feasible off-support ceilings. No solver or Lean build was used. The one-step test at two or more simultaneous macroscopic rates is not implied; in several known completions genuine such moves are indispensable for equilibrium. The next substantive test for a proposed negative completion is the continuum of zero-cost assignments in that compact multi-actor region. These include the arbitrary feasible parent and child prices of the full ceiling test.

## A rational quadratic and the sharp degree

The exponential witness above can be replaced by a rational polynomial of **degree two**, and none of smaller degree works even near zero hazard. Take any rational $0<e<1/6$, write $u=\sum_i y_i$, $Q(y)=y^\top A^{-1}y$, and set
$$
                    P(y)=\tfrac16+e-u/6+Q(y).
$$
On the full nonnegative box, $Q(y)\ge u^2/24$ by the entrywise lower bound on $A^{-1}$. Thus $P(y)\ge e+(u-2)^2/24>0$. At $y_k=0$, using $y^\top A^{-1}Ae_k=0$, $\sum_i a_{ik}=2$ and $b^k=y-Ae_k$ gives
$$
             \nabla P(y)\cdot b^k(y)-P(y)=Q(y)+\tfrac16-e>0 .
$$
The unscaled face margin is at least $1/6-e$. By compactness it stays strictly positive on a common neighborhood $0\le y_k\le\delta$ for every $k$. On the rest of $K$ the honest first-order cost $y_k\ge\delta$ covers the deficit in (4) after replacing $F$ by $cP$ with sufficiently small positive *rational* $c$. Choose $c$ small enough also that $cP\le1$ on $K$ and $\|\nabla(cP)\|_\infty\le1/2$ on the fixed enlarged box used in (5). These choices give (4) with a strict uniform margin and then (5) verbatim for every sufficiently small total rate and arbitrary feasible parent, live-child and absorbing-child ceilings.

On a zero-cost one-active-actor assignment of rate $0<p<1$, the derivation above gives $w=(1-p)z+pAe_k$, $w_k=z_k=0$. Both mixed terms of the quadratic vanish: $z^\top A^{-1}Ae_k=z_k=0$, and $(Ae_k)^\top A^{-1}Ae_k=a_{kk}=0$. Therefore $Q(w)=(1-p)^2Q(z)$ and $\sum_iw_i=(1-p)\sum_i z_i+2p$. Direct substitution yields the strict margin
$$
       (1-p)P(z)-P(w)=p\big[\tfrac16-e+(1-p)Q(z)\big]\ge p(\tfrac16-e)>0 .
$$
A rate-one solo assignment cannot have zero cost, since the two nonpartners each receive $-1$ at honest absorption and their live parent prices must be nonnegative. The compactness proof above therefore gives a strict margin for the polynomial on every positive-rate band of the one-active-actor lines after, if needed, reducing $c$ rationally. All small-rate inequalities previously proved survive this reduction since the honest tree cost is nonnegative. The joint compactness argument extends the same single $cP$ to every assignment for which the second-largest rate is small enough. The threshold and $c$ may depend on the fixed bounded multiple-quitter rewards and the price box; no rationality of those physical rewards is used. The entries of $A^{-1}$, $e$, and $c$ are rational.

For sharpness suppose an affine $F(y)=F(0)+a\cdot y$ were strictly positive throughout $K$ and obeyed the full one-step inequalities on any neighborhood of the zero product. The four origin tests following (2) give $a_k\le-F(0)/2$ for all $k$. But the price $y=(1,1,1,1)$ is allowed, so $F(y)\le F(0)-2F(0)<0$. This includes constant polynomials. Thus two is the exact minimum degree on this restricted family of **action probabilities**, while all live prices and all feasible child assignments are still quantified. The compact set of multiple macroscopic rates remains unverified.

The clipping-audit reviewer independently derived the quadratic drift and cancellation identities, the scale and boundary arguments and the affine impossibility on the full box. This is a paper calculation.

## A macroscopic nonpartner pair and an exact alternating equilibrium

Partition the four players into two sets $D,E$, each consisting of two **nonpartners**. Thus each outsider to a chosen pair has one partner and one nonpartner in that pair. Suppose initially that every exact pair pays the zero vector. At one stage let only the members of $D=\{i,j\}$ quit with independent probability $p\in(0,1)$. Set $x=p/(1-p)$ and take the unanimous-wait successor $z=x{\bf1}_D$. For an active player the two own pure returns are $0$ upon quitting and $-p+(1-p)x=0$ upon waiting. An outsider's waiting return is $3p(1-p)$, the net effect of its partner's four and its nonpartner's minus one in the single-quit outcomes; its live continuation and its pair receipt are zero. Its quitting return is $p^2 r_\ell(\{i,j,\ell\})$. Consequently whenever both outsiders satisfy
$$
                 r_\ell(\{i,j,\ell\})\le 3(1-p)/p,\qquad \ell\notin D ,
 \tag{6}
$$
all own cap comparisons hold, with zero honest cost, at $w=3p(1-p){\bf1}_E$. Truthful absorbing ceilings suffice. These prices meet the live price box in the test below, where the floors are zero and $H>4$.

At $p=1/2$, (6) requires only that the two indicated receipts are at most three. Now $z={\bf1}_D$, $w=(3/4){\bf1}_E$, $1-h=1/4$. The inverse singleton matrix gives $Q(z)=1/4,\ Q(w)=9/64$, whence
$$
                (1-h)P(z)-P(w)=-7/192-3e/4<0
$$
for the sharp-degree small-rate witness above. A positive scale cannot change this sign.

For a more general obstruction take
$$
                 p_*=1-1/\sqrt3,\qquad x_*=\sqrt3-1.
$$
The equality $3p_*(1-p_*)=x_*$ follows by cancelling $p_*>0$ from $p_*/(1-p_*)=3p_*(1-p_*)$. The total survival probability is $1/3$. Thus a **single** eligible pair gives the exact Bellman requirement
$$
                  F(x_*{\bf1}_E)\ \le\ \tfrac13F(x_*{\bf1}_D).
$$
It contradicts strict positivity for every candidate invariant under a permutation interchanging $D$ and $E$, regardless of its degree, smoothness or other coefficients. In particular this includes the previously proposed $c-d\sum y_i+eQ(y)$ family. One directional inequality by itself leaves asymmetric candidate walls possible.

If (6) holds for both pairs at $p=p_*$, the complementary pair yields the reversed inequality on the same two prices. Composing makes *every* strictly positive wall impossible. More directly, begin with $D$, alternate $D,E,D,E,\ldots$ on each physical survival, and have the two players of the named pair independently quit with probability $p_*$. The exact conditional honest terminal payoff in the $D$ phase is $x_*{\bf1}_E$ and after survival is $x_*{\bf1}_D$; the roles reverse in the $E$ phase. The displayed recursions identify these prices with the honest expectations by geometric absorption. They give full one-step best-response inequalities for both supported and unsupported pure moves. Even after any unilateral behavioral deviation, at least one rival uses the fixed quit probability $p_*$ on every date. Thus the expected number of active dates is at most $1/p_*$ uniformly over all such deviations. Iterating the one-step comparisons yields exact optimality for terminal payoffs. Bounded physical stage rewards differ in expected average from the terminal evaluation by $O(1/(Np_*))$ uniformly over deviations. Consequently this single ordinary strategy profile is a uniform Nash equilibrium at all sufficiently large horizons for each tolerance. The initial live-state payoff is $x_*{\bf1}_E$ for the specified starting phase, and the absorbing initial states pay their genuine prizes. This positive construction does not need the zero-minmax assumption used when discussing the price box.

For zero pair rewards, the four inequalities (6), two for each phase, are **necessary and sufficient for this particular calendar**. If any one fails, that outsider profits by quitting at its first reached phase, which occurs with positive honest probability from either initial phase. The exact common cutoff is $3/(\sqrt3-1)$; the four receipts need not equal each other. All other triple coordinates, the entire all-four reward, and the bounded live flow are unrestricted. The same explicit result allows arbitrary off-path exact-pair data: it suffices to retain the zero reward vectors at the two honestly played doubles $D,E$. For an outsider $\ell$ to the current pair $\{i,j\}$, the exact joining return then becomes
$$
 p_*(1-p_*)[r_\ell(\{\ell,i\})+r_\ell(\{\ell,j\})]
       +p_*^2r_\ell(\{i,j,\ell\}) .
$$
Hence the four corresponding necessary and sufficient tests have right side
$(1-p_*)[3-r_\ell(\{\ell,i\})-r_\ell(\{\ell,j\})]/p_*$ as the ceiling on that triple payoff. No symmetric completion is presumed.

The alternating-pair mechanism and the active indifference recursions already appear in [the earlier period-two construction](generic-partner-pair-cycle.md). Its explicit table has active pair receipt $c=1/10$, outsider receipt $B=1$, and further specific rewards, and its open-neighborhood result treats perturbations near that table. The present closed form solves the same indifference equation at $c=B=0$. The exact four asymmetric outsider thresholds cover a separately specified family with arbitrarily chosen unused triple and quadruple rewards. The stationary-regret and degree-count conclusions in the earlier example need not transfer to this family.
