# Limits of approximate equilibria in Simon’s four-player quitting game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

In Simon’s cyclic order, a sole quitter earns $1$. A player who continues earns $100$ if her opposite player quits, and zero otherwise. A quitter earns $-1$ if her successor quits. If her successor continues and her predecessor or opposite player quits, she earns $99$. Perpetual continuation pays zero. The results below are necessary conditions on the limit of any sequence of ordinary terminal Nash profiles whose regret tends to zero. The proof starts from deviations at the initial date. [Simon (2012), introduction](https://doi.org/10.1287/moor.1110.0524)

## 1. Incentives at a reached date

Until absorption the only public history at date $n$ is that all four players have continued. A behavioral profile is therefore equivalent to independent planned quitting dates $D_i\in\mathbb N\cup\{\infty\}$. Write $S_n=\Pr(\min_iD_i\ge n)$, $x_n=1-S_n$, and $p_i(n)$ for the prescribed conditional probability of quitting. At a date with $S_n>0$, let $V_i(n)$ denote the expected terminal payoff conditional on reaching it. Write $Q_i(n)$ and $C_i(n)$ for the payoffs from quitting immediately or continuing once and then returning to the prescription. All payoffs lie in $[-1,100]$.

If the profile has root regret at most $\varepsilon$, following it up to $n$ and then changing the action gives
$$
 0\le \max(Q_i(n),C_i(n))-V_i(n)\le \varepsilon/S_n,\qquad
 V_i(n)=p_i(n)Q_i(n)+(1-p_i(n))C_i(n).
 \tag{1}
$$
The deviation that continues forever from $n$ gives $V_i(n)\ge-\varepsilon/S_n$. The successor is the only player whose quitting can reduce an immediate quitter’s payoff below $1$, so
$$
 V_i(n)\ \ge\ Q_i(n)-\varepsilon/S_n
 \ \ge\ 1-2p_{i+1}(n)-\varepsilon/S_n.                    \tag{2}
$$
These estimates concern reached dates. When $S_{n+1}=0$, calculate $C_i(n)$ by using the opponents’ prescribed strategies on any continuation made reachable by $i$’s deviation. Equation (1) remains valid by the same deviation. It needs no conditional expectation on an event of probability zero.

Nonabsorption has probability at most $\varepsilon$. Indeed, let $L_i(n)$ be the root payoff from the pure date $n$, and $B_i=\sup_{n\in\mathbb N\cup\{\infty\}}L_i(n)$. Then
$$
 \lim_{n\to\infty}\big(L_i(n)-L_i(\infty)\big)
   =\Pr(D_j=\infty\text{ for every }j\ne i).
$$
On the event that an opponent has a finite planned date, the two outcomes eventually agree. When all opponents plan $\infty$, the difference is one. Bounded convergence proves the formula. Since root regret equals $\mathbb E[B_i-L_i(D_i)]$, the contribution of the event $D_i=\infty$ alone bounds the probability that all four dates are infinite.

## 2. A reached limiting atom cannot have a sure quitter

Consider any sequence $\varepsilon_k\to0$ and dates $n_k$ of those profiles with $\liminf_k S_{n_k}>0$. Pass to a subsequence on which the four hazards converge. Suppose $p_a(n_k)\to1$ for some $a$. The following comparisons in (1) are at $n_k$.

* The partner $a+2$ obtains $100$ by continuing on the event that $a$ quits. On its complement her payoff is bounded below by $-1$. Her quitting payoff is at most $99$. Thus $C_{a+2}-Q_{a+2}$ is bounded below by a positive constant for all sufficiently large $k$. Equation (1) forces $p_{a+2}\to0$.
* The predecessor $a-1$ obtains $-1$ by quitting when $a$ quits. Continuing then pays at least zero. The complementary event has probability tending to zero. Again (1) forces $p_{a-1}\to0$.
* Player $a+1$ now faces her predecessor $a$ quitting, her successor $a+2$ continuing, and her partner $a-1$ continuing, jointly with probability tending to one. Her quit payoff tends to $99$ and her continue payoff to zero. Equation (1) forces $p_{a+1}\to1$.
* With her successor quitting with probability tending to one, player $a$ meets the same comparison proved for $a-1$. It forces $p_a\to0$, a contradiction.

Consequently no limiting action vector at positive survival has a coordinate equal to one. The proof remains valid if survival *after* $n_k$ tends to zero. In particular a jump absorbing the entire remaining mass cannot occur as the last atom of such a limit. This conclusion comes from (1). In the published absorption-path definition the discrete incentive test (SP.1) is phrased for jumps whose postjump mass is strictly below one, so that test in isolation does not settle this endpoint. [Ashkenazi-Golan, Krasikov, Rainer and Solan, Definitions 4.3 and 4.13 and Remark 4.10](https://doi.org/10.1007/s10107-022-01807-6)

## 3. Continuation values on the absorption-mass clock

For profile $k$, use the interval $[x_n,x_{n+1}]$ to record date $n$. Its length is the unconditional mass absorbed at that date. On it, increase each coalition's cumulative mass linearly in proportion to its share of this absorption. A zero-length interval contributes no mass. Append an interval for the perpetual outcome of length $\Pr_k(\min_iD_i=\infty)$. Let $F^k_A$ be the resulting cumulative function for coalition $A$, including the perpetual outcome as the empty coalition. Each coordinate is 1-Lipschitz and their sum is the identity. The interval for the perpetual outcome has length tending to zero by Section 1.

Let $E_k$ be the closure of all date-start cuts together with $1$. By compactness of bounded equicontinuous functions and of the nonempty closed subsets of $[0,1]$ for the Hausdorff metric, take a subsequence on which all $F^k_A$ converge uniformly to $F_A$ and $E_k$ converges to a closed set $E$ containing $0,1$. Define
$$
 Y^k(x)=\frac{\sum_A u(A)(F_A^k(1)-F_A^k(x))}{1-x},
 \qquad
 Y(x)=\frac{\sum_A u(A)(F_A(1)-F_A(x))}{1-x}
 \quad(0\le x<1).
$$
The convergence $Y^k\to Y$ is uniform on every $[0,1-\kappa]$, $\kappa>0$. At an actual date start $x_n<1$, $Y^k(x_n)=V(n)$. Points inside a date interval are solely an interpolation of the absorbed mass. The limiting set $E$ identifies the cuts at which continuation play can be considered.

Each component $(x,y)$ of $[0,1]\setminus E$ comes from one date cell with endpoints $x_{n_k}\to x,\ x_{n_k+1}\to y$. To see this, use the cell containing the midpoint. Hausdorff convergence excludes a cut on every compact subinterval of $(x,y)$ for large $k$ and supplies cuts arbitrarily near both endpoints. The appended interval for the perpetual outcome cannot account for a gap of positive limiting length. Along any convergent subsequence of the date hazards with limit $p$, the conditional probabilities of nonempty outcomes are the product probabilities from $p$, and
$$
 \frac{y-x}{1-x}=1-\prod_j(1-p_j).
$$
Section 2 implies $y<1$. For this atom, use continuation $Y(y)$ on joint continuation. The stage payoffs of quitting and continuing then converge by continuity of the finite payoff table. Equation (1) implies that $p$ is a product Nash action profile for that one-stage game, with expected payoff $Y(x)$. All these pre- and post-values are tails of the *same* limiting measures $F_A$.

## 4. A strict deficit forces the next atom

Fix $x\in E$, $x<1$, and suppose $Y_i(x)=1-\delta$ with $\delta>0$. There are actual date starts $x_{n_k}\to x$, since the residual perpetual interval tends to zero. At any such sequence, (2) gives
$$
 \liminf_k p_{i+1}(n_k)\ge\delta/2,\qquad
 \liminf_k(x_{n_k+1}-x_{n_k})
 \ge (1-x)\delta/2.                                      \tag{3}
$$
The second inequality holds because the total absorption hazard is at least that player's hazard. There can be no limiting cut strictly between $x$ and $x+(1-x)\delta/2$. Such a cut would, by Hausdorff convergence, be approximated by date cuts strictly inside the consecutive cells from (3). Hence there is a next cut $y>x$ and $y-x\ge(1-x)\delta/2$. The atom at $x$ has successor quit probability at least $\delta/2$. On the original calendar, a stage with zero total hazard has $Q_i=1$, and (2) excludes even one such stage when the conditional error is smaller than the deficit. On the absorption clock the gap $(x,y)$ represents the *same* atom already taken at $x$.

There is no accumulation of decision cuts at a strict deficit with positive survival. Indeed $Y_i$ is continuous on $[0,1)$. In a sufficiently small neighborhood of $x$, the deficit at any cut is at least $\delta/2$, and its pre-survival is at least $(1-x)/2$. By (3) the distance from each such cut to the next one is at least $(1-x)\delta/8$. This also excludes a sequence of cuts accumulating at $x$ from the left. Thus at any nonisolated cut below one all four coordinates of $Y$ are at least one. An infinite chain of decreasing deficits can still accumulate where all four coordinates reach or exceed one. A claim excluding such a chain needs a bound that persists at the proposed accumulation point.

## 5. Continuous mass and the limits of local tests

On $E$, almost everywhere with respect to Lebesgue measure, only singleton coordinates have positive density. To verify this, work on $[0,1-\kappa]$. In an original date cell of length at most $\theta$ with start in this range, its conditional absorption hazard $h$ is at most $\theta/\kappa$. By independence the conditional probability of simultaneous quits is at most $6h^2$, by summing the six pair probabilities. Thus the density of all multiple quits in such cells is at most $6\theta/\kappa$. For fixed $\theta>0$ there are at most $1/\theta$ larger cells. On a further subsequence each has limiting endpoints, and every positive-length interior lies in the complement of $E$. Their bounded densities give no limiting mass on $E$, including their finitely many endpoints. Letting $\theta\downarrow0$ proves the claim.

At almost every $x\in E$, $F'_{\{i\}}(x)>0$ implies $Y_i(x)=1$. Section 4 gives the lower bound at every nonisolated cut. For the upper bound, an alternative root plan can wait to $n$ and then use the prescribed continuation. Compare it with quitting at $n$. When $S_n>0$, the comparison gives
$$
 B_i-L_i(n)\ \ge\ \Pr(D_j\ge n\text{ for all }j\ne i)\,[V_i(n)-Q_i(n)] .
$$
Since $\mathbb E[B_i-L_i(D_i)]\le\varepsilon$, on dates where $V_i(n)-Q_i(n)\ge b>0$ the total probability of $i$ belonging to the terminal coalition is at most $\varepsilon/b$. This follows by multiplying by $\Pr(D_i=n)$, summing, and using independence. On a compact subset of $\{Y_i>1+2b\}\cap[0,1-\kappa]$, sufficiently short cells intersecting it have $V_i(n)>1+3b/2$, by uniform convergence and continuity. In those cells $|Q_i(n)-1|\le 100h\le100\theta/\kappa$, since the probability of any opponent quitting at $n$ is at most $h$. Choose $\theta< b\kappa/200$. The preceding bound sends the mass of $i$'s quits on these short cells to zero. Formally one may take a continuous cutoff supported in the same open neighborhood and equal to one on the compact subset. The finitely many longer cells contribute in limiting gap interiors only, as above. Exhaustion by compact subsets and $b\downarrow0$ give the assertion on $E$.

Put $z_i=F'_{\{i\}}$ and $R_{ij}=u_i(\{j\})-1$. Even on a hybrid path, at almost every point of $E$ the definition of $Y$ gives
$$
 \sum_i z_i=1,\qquad (1-x)Y'=Y-\mathbf1-Rz,\qquad
 z_i(Y_i-1)=0.
$$
Indeed $\sum_A F'_A=1$, all nonsingleton densities vanish there, and differentiating the reward-tail formula gives the middle equality.

There is a quadratic identity on the continuous part even when future atoms are present. The constant vector, the alternating vector, and the two-dimensional subspace of vectors antisymmetric within each opposite pair are eigenspaces of $R$ with eigenvalues $97,101,-99$, respectively. Set $H=(Y-\mathbf1)^\top R^{-1}(Y-\mathbf1)$. Symmetry, the differential equation, and $z^\top(Y-\mathbf1)=0$ give $(1-x)H'=2H$ almost everywhere on $E$. Hence $(1-x)^2H$ is constant on each continuous interval. Its change across a discrete atom requires the actual joint-quitting rewards.

If all the mass is continuous, $E=[0,1]$. Let $\mu_i=(F_{\{i\}}(1)-F_{\{i\}}(x))/(1-x)$. In time $s=-\log(1-x)$, these locally absolutely continuous functions obey
$$
 \mu'=\mu-z,\qquad R\mu=Y-\mathbf 1\ge0,\qquad z^\top R\mu=0 .
$$
Here $R$ is symmetric with diagonal zero, neighboring entries $-1$, and opposite entries $99$. Hence $(\mu^\top R\mu)'=2\mu^\top R\mu$ almost everywhere. Boundedness on the entire half-line forces $\mu^\top R\mu=0$. Since $R\mu\ge0$, each positive coordinate of $\mu$ must have zero corresponding coordinate in $R\mu$. Singleton support gives a negative neighboring row. Two-point support gives a nonzero active row in either geometry. For three-point support the player opposite the missing player has an active row equal to minus the sum of its two positive neighboring weights. Full support would give $R\mu=0$, impossible since the column sums are $97$ and $\sum_i\mu_i=1$. This proves that every such limit has at least one atom. The same proof excludes an entirely continuous tail after any reached cut, by rescaling its remaining mass.

In fact the atom starts must approach $1$. If their supremum were $s<1$, at most one gap starting at or before $s$ could cross $s$. Its right endpoint would be below one by Section 2. Beyond that endpoint, or beyond $s$ if there is no such gap, the remaining interval would be a purely continuous tail of positive mass. The preceding argument excludes it.

These conclusions are necessary for a sequence of root approximate equilibria. Excluding every single path satisfying them would imply a strictly positive infimum of root regret by contraposition. Admissible atoms with unrelated continuation promises do not construct such a path. In a hybrid path the eventual tail law may include multiple-quitter outcomes, so the final singleton-only identity $R\mu=Y-\mathbf1$ cannot be used across an arbitrary continuous interval followed by an atom. None of the arguments here excludes all hybrid paths.
